#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer"]
# ///
"""Run the full benchmark suite across repeated passes with varied Method order and 1 s GPU telemetry."""

from __future__ import annotations

import datetime
import os
import platform
import random
import re
import socket
import subprocess
import threading
import time
from pathlib import Path
from typing import Annotated

import typer

NVBENCH_SUITES: tuple[tuple[str, str], ...] = (
    ("bench-dgemm", "bench_dgemm"),
    ("bench-nn-verify", "bench_nn_verify"),
    ("bench-ops", "bench_ops"),
    ("bench-minimd", "bench_minimd"),
    ("bench-npb-ep", "bench_npb_ep"),
    ("bench-chaotic-ode", "bench_chaotic_ode"),
    ("bench-stiff-ode", "bench_stiff_ode"),
    ("bench-orient2d", "bench_orient2d"),
    ("bench-workloads", "bench_workloads"),
    ("bench-cccl-lib", "bench_cccl_lib"),
    ("bench-ablation", "bench_ablation"),
)


def _capture(cmd: list[str], *, check: bool = True) -> str:
    proc = subprocess.run(cmd, text=True, capture_output=True, check=check)
    return proc.stdout


def _try_capture(cmd: list[str], default: str = "unknown") -> str:
    try:
        out = _capture(cmd).strip()
        return out or default
    except (OSError, subprocess.CalledProcessError):
        return default


def _read_cccl_metadata() -> tuple[str, str]:
    cccl_ver = "unknown"
    meson_file = Path("subprojects/cccl/meson.build")
    if meson_file.is_file():
        m = re.search(r"version:\s*'([^']*)'", meson_file.read_text(encoding="utf-8"))
        if m:
            cccl_ver = m.group(1)

    cccl_rev = "unknown"
    wrap_file = Path("subprojects/cccl.wrap")
    if wrap_file.is_file():
        m = re.search(
            r"^revision\s*=\s*(\S+)",
            wrap_file.read_text(encoding="utf-8"),
            re.MULTILINE,
        )
        if m:
            cccl_rev = m.group(1)

    if Path("subprojects/cccl/.git").exists():
        cccl_head = _try_capture(
            ["git", "-C", "subprojects/cccl", "rev-parse", "HEAD"], cccl_rev
        )
    else:
        cccl_head = cccl_rev
    return cccl_ver, cccl_head


def _telemetry_loop(device: str, out_path: Path, stop_event: threading.Event) -> None:
    next_t = time.monotonic()
    with out_path.open("a", encoding="utf-8") as fh:
        while not stop_event.is_set():
            ts = datetime.datetime.now(datetime.UTC).strftime("%Y-%m-%dT%H:%M:%SZ")
            gpu = _capture(
                [
                    "nvidia-smi",
                    "-i",
                    device,
                    "--query-gpu=clocks.sm,clocks.mem,temperature.gpu,power.draw,utilization.gpu",
                    "--format=csv,noheader",
                ]
            ).strip()
            apps = _capture(
                [
                    "nvidia-smi",
                    "-i",
                    device,
                    "--query-compute-apps=pid,process_name,used_memory",
                    "--format=csv,noheader",
                ]
            ).replace("\n", ";")
            fh.write(f"{ts} | {gpu} | apps=[{apps}]\n")
            fh.flush()
            next_t += 1.0
            now = time.monotonic()
            next_t = max(next_t, now)
            rem = next_t - time.monotonic()
            if rem > 0:
                stop_event.wait(rem)


def _build_nvbench_axis_args(
    bin_path: Path, bin_name: str, run_idx: int, order_file: Path
) -> list[str]:
    text = _capture([str(bin_path), "--list"])
    benches: list[tuple[str, list[str]]] = []
    cur_bench: tuple[str, list[str]] | None = None
    in_method = False
    for raw in text.splitlines():
        m_bench = re.match(r"^## \[\d+\] `([^`]+)` \(\d+ configurations?\)", raw)
        if m_bench:
            cur_bench = (m_bench.group(1), [])
            benches.append(cur_bench)
            in_method = False
            continue
        if cur_bench is None:
            continue
        m_axis = re.match(r"^\* `([^`]+)` :", raw)
        if m_axis:
            in_method = m_axis.group(1) == "Method"
            continue
        if in_method:
            m_val = re.match(r"^  \* `([^`]+)`", raw)
            if m_val:
                cur_bench[1].append(m_val.group(1))

    args: list[str] = []
    with order_file.open("a", encoding="utf-8") as fh:
        for bench_name, methods in benches:
            args.extend(["--benchmark", bench_name])
            if methods:
                ordered = list(methods)
                if run_idx == 2:
                    ordered.reverse()
                elif run_idx >= 3:
                    rng = random.Random(f"{bin_name}:{bench_name}:{run_idx}")
                    rng.shuffle(ordered)
                args.extend(["--axis", "Method=[" + ",".join(ordered) + "]"])
                fh.write(f"{bin_name} run{run_idx} {bench_name}: {','.join(ordered)}\n")
            else:
                fh.write(f"{bin_name} run{run_idx} {bench_name}: (no Method axis)\n")
    return args


def _run_nvbench_repeats(
    build_dir: Path,
    bin_name: str,
    stem: str,
    repeats: int,
    device: str,
    out_dir: Path,
    order_file: Path,
    *,
    resume: bool = False,
) -> None:
    bin_path = build_dir / "benchmarks" / bin_name
    env = {**os.environ, "CUDA_VISIBLE_DEVICES": device}
    for run_idx in range(1, repeats + 1):
        out_file = out_dir / "runs" / f"{stem}.run{run_idx}.md"
        if resume and out_file.is_file() and out_file.stat().st_size > 0:
            typer.echo(f"=== Skipping existing {out_file} ===")
            continue
        tmp_file = out_file.with_suffix(".md.tmp")
        axis_args = _build_nvbench_axis_args(bin_path, bin_name, run_idx, order_file)
        typer.echo(
            f"=== Running {bin_name} (run {run_idx}/{repeats}) -> {out_file} ==="
        )
        subprocess.run(
            [
                str(bin_path),
                "--devices",
                "0",
                "--stopping-criterion",
                "entropy",
                *axis_args,
                "--md",
                str(tmp_file),
            ],
            env=env,
            check=True,
        )
        tmp_file.replace(out_file)


def main(
    out_dir: Annotated[
        Path,
        typer.Argument(
            help="Output directory for benchmark markdown logs, env.txt, and telemetry."
        ),
    ] = Path("benchmarks/results/rtx_5090"),
    device: Annotated[
        str,
        typer.Option(
            envvar="CUDA_VISIBLE_DEVICES", help="GPU index to benchmark and sample."
        ),
    ] = "0",
    repeats: Annotated[
        int,
        typer.Option(
            min=1, envvar="REPEATS", help="Number of passes per benchmark binary."
        ),
    ] = 3,
    allow_dirty: Annotated[
        bool,
        typer.Option(
            "--allow-dirty",
            envvar="ALLOW_DIRTY",
            help="Allow running with uncommitted working-tree changes.",
        ),
    ] = False,
    build_dir: Annotated[
        Path,
        typer.Option(
            help="Meson build directory containing compiled benchmark binaries."
        ),
    ] = Path("build"),
    resume: Annotated[
        bool,
        typer.Option(
            "--resume",
            help="Skip already-completed non-empty run files and append telemetry.",
        ),
    ] = False,
    only: Annotated[
        str | None,
        typer.Option(
            "--only",
            help="Comma-separated subset of benchmark binaries to run (e.g. bench-nn-verify,bench-ipm).",
        ),
    ] = None,
) -> None:
    """Run the full benchmark suite across repeated passes with 1 s GPU telemetry."""
    if not allow_dirty and _capture(["git", "status", "--porcelain"]).strip():
        typer.echo(
            "ERROR: working tree has uncommitted changes. Commit first (or pass --allow-dirty).",
            err=True,
        )
        raise typer.Exit(1)

    selected: set[str] | None = None
    if only is not None:
        selected = {s.strip() for s in only.split(",") if s.strip()}
        valid = {b for b, _ in NVBENCH_SUITES} | {"bench-ipm", "bench-arch"}
        unknown = selected - valid
        if unknown:
            typer.echo(
                f"ERROR: unknown benchmark(s) in --only: {', '.join(sorted(unknown))}",
                err=True,
            )
            raise typer.Exit(1)

    runs_dir = out_dir / "runs"
    runs_dir.mkdir(parents=True, exist_ok=True)
    rev = _capture(["git", "rev-parse", "HEAD"]).strip()
    telemetry_path = out_dir / "telemetry.log"
    env_path = out_dir / "env.txt"
    order_path = runs_dir / "order.txt"

    meson_ver = _try_capture(["meson", "--version"])
    cccl_ver, cccl_head = _read_cccl_metadata()
    date_utc = datetime.datetime.now(datetime.UTC).strftime("%Y-%m-%dT%H:%M:%SZ")
    hostname = socket.gethostname()
    uname = platform.uname()
    kernel = (
        f"{uname.system} {uname.node} {uname.release} {uname.version} {uname.machine}"
    )
    nvcc_ver = _capture(["nvcc", "--version"])
    gxx_ver = _capture(["g++", "--version"]).splitlines()[0]
    lscpu_head = "\n".join(_capture(["lscpu"]).splitlines()[:25])
    smi_env = _capture(
        [
            "nvidia-smi",
            "-i",
            device,
            "--query-gpu=index,name,uuid,driver_version,vbios_version,power.limit,memory.total,clocks.max.sm,clocks.max.mem",
            "--format=csv",
        ]
    )
    smi_tel = _capture(
        [
            "nvidia-smi",
            "-i",
            device,
            "--query-gpu=name,uuid,driver_version,vbios_version,power.limit",
            "--format=csv",
        ]
    )

    header_lines = [
        f"git_rev={rev}",
        f"hostname={hostname}",
        f"date_utc={date_utc}",
        f"cuda_visible_devices={device}",
        f"repeats={repeats}",
        f"meson_version={meson_ver}",
        f"cccl_version={cccl_ver}",
        f"cccl_revision={cccl_head}",
    ]
    env_path.write_text(
        "\n".join(
            [
                header_lines[0],
                header_lines[1],
                header_lines[2],
                f"kernel={kernel}",
                *header_lines[3:],
                "",
                "=== nvidia-smi ===",
                smi_env.rstrip("\n"),
                "",
                "=== nvcc ===",
                nvcc_ver.rstrip("\n"),
                "",
                "=== g++ ===",
                gxx_ver,
                "",
                "=== lscpu ===",
                lscpu_head,
                "",
            ]
        ),
        encoding="utf-8",
    )
    append_mode = resume or selected is not None
    tel_header = "\n".join(
        [
            "# Benchmark capture telemetry" + (" (resumed)" if append_mode else ""),
            *header_lines,
            nvcc_ver.rstrip("\n"),
            smi_tel.rstrip("\n"),
            "",
        ]
    )
    if append_mode and telemetry_path.is_file():
        with telemetry_path.open("a", encoding="utf-8") as fh:
            fh.write("\n" + tel_header)
    else:
        telemetry_path.write_text(tel_header, encoding="utf-8")
    if not (append_mode and order_path.is_file()):
        order_path.write_text("", encoding="utf-8")

    stop_event = threading.Event()
    sampler = threading.Thread(
        target=_telemetry_loop,
        args=(device, telemetry_path, stop_event),
        daemon=True,
    )
    sampler.start()
    gpu_env = {**os.environ, "CUDA_VISIBLE_DEVICES": device}
    try:
        arch_path = out_dir / "bench_arch.txt"
        if (selected is None or "bench-arch" in selected) and not (
            resume and arch_path.is_file() and arch_path.stat().st_size > 0
        ):
            typer.echo("=== Running bench-arch -> bench_arch.txt ===")
            with arch_path.open("w", encoding="utf-8") as fh:
                subprocess.run(
                    [str(build_dir / "benchmarks/bench-arch")],
                    env=gpu_env,
                    stdout=fh,
                    check=True,
                )

        for bin_name, stem in NVBENCH_SUITES:
            if selected is not None and bin_name not in selected:
                continue
            _run_nvbench_repeats(
                build_dir,
                bin_name,
                stem,
                repeats,
                device,
                out_dir,
                order_path,
                resume=resume,
            )

        if selected is None or "bench-ipm" in selected:
            ipm_bin = build_dir / "benchmarks/bench-ipm"
            for run_idx in range(1, repeats + 1):
                out_file = runs_dir / f"bench_ipm.run{run_idx}.md"
                if resume and out_file.is_file() and out_file.stat().st_size > 0:
                    typer.echo(f"=== Skipping existing {out_file} ===")
                    continue
                tmp_file = out_file.with_suffix(".md.tmp")
                typer.echo(
                    f"=== Running bench-ipm (run {run_idx}/{repeats}) -> {out_file} ==="
                )
                with tmp_file.open("w", encoding="utf-8") as fh:
                    subprocess.run(
                        [str(ipm_bin), "--m", "4096", "--n", "16384"],
                        env=gpu_env,
                        stdout=fh,
                        check=True,
                    )
                tmp_file.replace(out_file)
    finally:
        stop_event.set()
        sampler.join(timeout=5.0)

    typer.echo("=== Collecting ablation kernel resources -> ablation_resources.md ===")
    with (out_dir / "ablation_resources.md").open("w", encoding="utf-8") as fh:
        subprocess.run(
            [
                "uv",
                "run",
                "--script",
                "scripts/collect_ablation_resources.py",
                "--check-zero-fp64",
                str(build_dir / "benchmarks/bench-ablation"),
            ],
            stdout=fh,
            check=True,
        )

    typer.echo("=== Generating tables ===")
    with (out_dir / "generated_tables.md").open("w", encoding="utf-8") as fh:
        subprocess.run(
            ["uv", "run", "--script", "scripts/generate_tables.py", str(out_dir)],
            stdout=fh,
            check=True,
        )
    typer.echo(
        f"Done. Revision: {rev}. Repeats: {repeats}. Telemetry: {telemetry_path}"
    )


if __name__ == "__main__":
    typer.run(main)
