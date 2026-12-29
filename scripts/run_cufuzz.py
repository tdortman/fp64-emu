#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer"]
# ///
"""Build and run GPU coverage-guided fuzzing via NVlabs/cuFuzz (NVBit + AFL++)."""

from __future__ import annotations

import enum
import os
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Annotated

import typer


class Mode(str, enum.Enum):
    auto = "auto"
    persistent = "persistent"
    verify = "verify"
    sand = "sand"
    sanitize = "sanitize"


def _run(cmd: list[str], *, env: dict[str, str] | None = None) -> None:
    subprocess.run(cmd, env=env, check=True)


def _exec(cmd: list[str], *, env: dict[str, str]) -> None:
    os.execvpe(cmd[0], cmd, env)


def _ensure_exists(path: Path, hint: str) -> None:
    if not path.exists():
        typer.echo(f"ERROR: missing {path} — {hint}", err=True)
        raise typer.Exit(1)


def _resolve_cufuzz_dir(explicit: Path | None) -> Path | None:
    if explicit is not None:
        return explicit.resolve()
    env_dir = os.environ.get("CUFUZZ_DIR")
    if env_dir:
        return Path(env_dir).resolve()
    default_dir = Path("subprojects/cufuzz")
    if default_dir.is_dir():
        return default_dir.resolve()
    return None


def _build_afl_driver(
    afl_cc: Path, kernels_lib: Path, out_bin: Path, extra_flags: list[str]
) -> None:
    cuda_root = Path(
        os.environ.get("CUDA_PATH") or os.environ.get("CUDA_HOME") or "/usr/local/cuda"
    )
    if not kernels_lib.is_file():
        typer.echo(f"Building {kernels_lib} via meson...")
        _run(["meson", "compile", "-C", "build", "tests/libfuzz_cufuzz_kernels.a"])
    lib_flags: list[str] = []
    for lib_dir in (cuda_root / "lib", cuda_root / "lib64"):
        if lib_dir.is_dir():
            lib_flags.extend([f"-L{lib_dir}", f"-Wl,-rpath,{lib_dir}"])
    _run(
        [
            str(afl_cc),
            "-std=c++20",
            "-O2",
            "-g",
            *extra_flags,
            "-Itests",
            "tests/fuzz_cufuzz_gpu.cpp",
            str(kernels_lib),
            *lib_flags,
            "-lcublas",
            "-lcudart",
            "-lmpfr",
            "-lgmp",
            "-lpthread",
            "-o",
            str(out_bin),
        ]
    )


def main(
    mode: Annotated[
        Mode,
        typer.Option(
            help="Execution mode: auto, persistent, verify, sand, or sanitize."
        ),
    ] = Mode.auto,
    out: Annotated[
        Path,
        typer.Option(
            help="Output directory for seeds, instrumented binaries, and AFL++ findings."
        ),
    ] = Path("build/cufuzz-out"),
    seconds: Annotated[
        int | None,
        typer.Option(
            min=1, help="Optional AFL++ campaign duration limit in seconds (-V)."
        ),
    ] = None,
    cufuzz_dir: Annotated[
        Path | None,
        typer.Option(envvar="CUFUZZ_DIR", help="Path to built NVlabs/cuFuzz tree."),
    ] = None,
    vanilla_bin: Annotated[
        Path,
        typer.Option(
            envvar="VANILLA_BIN", help="Path to Meson-built fuzz-cufuzz-gpu binary."
        ),
    ] = Path("build/tests/fuzz-cufuzz-gpu"),
) -> None:
    """Run NVlabs/cuFuzz GPU fuzzing, verify NVBit coverage, or run compute-sanitizer."""
    if not (vanilla_bin.is_file() and os.access(vanilla_bin, os.X_OK)):
        typer.echo(f"Building {vanilla_bin} via meson...")
        _run(["meson", "compile", "-C", "build", "tests/fuzz-cufuzz-gpu"])

    seeds_dir = out / "seeds"
    out.mkdir(parents=True, exist_ok=True)
    _run([str(vanilla_bin), "--write-seeds", str(seeds_dir)])

    resolved_cufuzz = _resolve_cufuzz_dir(cufuzz_dir)
    active_mode = (
        (Mode.persistent if resolved_cufuzz is not None else Mode.sanitize)
        if mode is Mode.auto
        else mode
    )

    if active_mode is Mode.sanitize:
        cs_bin = shutil.which("compute-sanitizer")
        if cs_bin is None:
            typer.echo("ERROR: compute-sanitizer not found on PATH.", err=True)
            raise typer.Exit(1)
        for tool in ("memcheck", "racecheck", "initcheck", "synccheck"):
            typer.echo(
                f"=== compute-sanitizer --tool={tool} ({vanilla_bin} --self-test) ==="
            )
            _run(
                [
                    cs_bin,
                    f"--tool={tool}",
                    "--error-exitcode",
                    "1",
                    str(vanilla_bin),
                    "--self-test",
                ]
            )
        typer.echo(f"PASS: all 4 compute-sanitizer tools clean on {vanilla_bin}")
        return

    subproject_hint = (
        "run: meson configure build -Dcufuzz=enabled && meson compile -C build"
    )
    if resolved_cufuzz is None or not resolved_cufuzz.is_dir():
        typer.echo(
            f"ERROR: cuFuzz directory not found — {subproject_hint} or pass --cufuzz-dir.",
            err=True,
        )
        raise typer.Exit(1)

    if shutil.which("nvdisasm") is None:
        typer.echo(
            "ERROR: nvdisasm not on PATH (NVBit requires nvdisasm to instrument kernels).",
            err=True,
        )
        raise typer.Exit(1)

    afl_fuzz = resolved_cufuzz / "Tools/AFLplusplus/afl-fuzz"
    afl_showmap = resolved_cufuzz / "Tools/AFLplusplus/afl-showmap"
    afl_cc = resolved_cufuzz / "Tools/AFLplusplus/afl-clang-fast++"
    cov_so = resolved_cufuzz / "src/cufuzz_cov_nvbit/cufuzz_cov.so"
    sand_wrapper = resolved_cufuzz / "src/cufuzz_sand/wrapper_memcheck.out"

    _ensure_exists(afl_fuzz, subproject_hint)
    _ensure_exists(cov_so, subproject_hint)

    afl_extra = ["-V", str(seconds)] if seconds is not None else []
    base_env = {
        **os.environ,
        "CUFUZZ_MAP_SIZE": "65536",
        "AFL_SKIP_CPUFREQ": "1",
        "AFL_NO_AFFINITY": "1",
    }

    if active_mode is Mode.sand:
        _ensure_exists(sand_wrapper, subproject_hint)
        cs_bin = shutil.which("compute-sanitizer")
        if cs_bin is None:
            typer.echo("ERROR: compute-sanitizer not found on PATH.", err=True)
            raise typer.Exit(1)
        typer.echo(f"=== Running cuFuzz SAND (memcheck) -> {out / 'findings'} ===")
        sand_env = {
            **base_env,
            "ORIGINAL_APP": str(vanilla_bin.resolve()),
            "SANITIZER_PATH": cs_bin,
            "SANITIZER_ARG": "--tool=memcheck --report-api-errors=no --error-exitcode 99",
        }
        _exec(
            [
                str(afl_fuzz),
                "-i",
                str(seeds_dir),
                "-o",
                str(out / "findings"),
                "-t",
                "1000000",
                *afl_extra,
                "--",
                str(sand_wrapper),
                "@@",
            ],
            env=sand_env,
        )

    _ensure_exists(afl_cc, subproject_hint)
    kernels_lib = Path("build/tests/libfuzz_cufuzz_kernels.a")

    if active_mode is Mode.verify:
        _ensure_exists(afl_showmap, subproject_hint)
        showmap_bin = out / "fuzz-cufuzz-gpu-forksrv"
        typer.echo(f"=== Building cuFuzz forkserver GPU target -> {showmap_bin} ===")
        _build_afl_driver(afl_cc, kernels_lib, showmap_bin, [])
        seed = seeds_dir / "seed_03_math_pow_a1.bin"
        typer.echo(f"=== Verifying NVBit GPU coverage oracle on {seed} ===")
        host_map = out / "map.host"
        nvbit_map = out / "map.nvbit"
        nvbit_log = out / "nvbit.log"
        _run(
            [
                str(afl_showmap),
                "-t",
                "60000",
                "-o",
                str(host_map),
                "--",
                str(showmap_bin),
                str(seed),
            ],
            env=base_env,
        )
        with nvbit_log.open("wb") as log_file:
            subprocess.run(
                [
                    str(afl_showmap),
                    "-t",
                    "60000",
                    "-o",
                    str(nvbit_map),
                    "--",
                    str(showmap_bin),
                    str(seed),
                ],
                env={**base_env, "TOOL_VERBOSE": "1", "AFL_PRELOAD": str(cov_so)},
                stdout=log_file,
                stderr=subprocess.STDOUT,
                check=True,
            )
        host_tuples = len(host_map.read_text().splitlines())
        nvbit_tuples = len(nvbit_map.read_text().splitlines())
        typer.echo(
            f"CUFUZZ_VERIFY host_tuples={host_tuples} nvbit_tuples={nvbit_tuples}"
        )
        if nvbit_tuples <= host_tuples:
            typer.echo(
                f"ERROR: NVBit did not add device coverage tuples (see {nvbit_log})",
                err=True,
            )
            tail = nvbit_log.read_text(errors="replace").splitlines()[-40:]
            sys.stderr.write("\n".join(tail) + "\n")
            raise typer.Exit(1)
        typer.echo(
            f"PASS: NVBit GPU coverage verified (+{nvbit_tuples - host_tuples} device tuples)"
        )
        return

    persistent_bin = out / "fuzz-cufuzz-gpu-persistent"
    typer.echo(f"=== Building persistent cuFuzz GPU target -> {persistent_bin} ===")
    _build_afl_driver(
        afl_cc, kernels_lib, persistent_bin, ["-DFUZZ_CUFUZZ_PERSISTENT=1"]
    )
    typer.echo(f"=== Launching cuFuzz persistent GPU fuzzer -> {out / 'findings'} ===")
    _exec(
        [
            str(afl_fuzz),
            "-i",
            str(seeds_dir),
            "-o",
            str(out / "findings"),
            "-t",
            "1000000",
            *afl_extra,
            "--",
            str(persistent_bin),
        ],
        env={**base_env, "COV_PERSISTENT": "1", "AFL_PRELOAD": str(cov_so)},
    )


if __name__ == "__main__":
    typer.run(main)
