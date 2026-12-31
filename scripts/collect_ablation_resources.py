#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer"]
# ///
"""Extract per-kernel register, memory, SASS count, FP64 opcode, and occupancy stats via cuobjdump."""

from __future__ import annotations

import math
import re
import subprocess
from dataclasses import dataclass
from pathlib import Path
from typing import Annotated

import typer

# SM hardware limits used for theoretical warp occupancy:
# (threads/SM, warps/SM, regs/SM, reg allocation granularity, max CTAs/SM, max SMEM/SM bytes).
# Values from NVIDIA CUDA Programming Guide Table 33 & Table 34 (Compute Capabilities).
SM_LIMITS: dict[str, tuple[int, int, int, int, int, int]] = {
    "sm_80": (2048, 64, 65536, 256, 32, 164 * 1024),
    "sm_86": (1536, 48, 65536, 256, 16, 100 * 1024),
    "sm_89": (1536, 48, 65536, 256, 24, 100 * 1024),
    "sm_90": (2048, 64, 65536, 256, 32, 228 * 1024),
    "sm_100": (2048, 64, 65536, 256, 32, 228 * 1024),
    "sm_103": (2048, 64, 65536, 256, 32, 228 * 1024),
    "sm_120": (1536, 48, 65536, 256, 24, 100 * 1024),
}

# Hardware FP64 opcodes (prefix match after opcode stripping of modifiers).
FP64_OPCODE_RE = re.compile(
    r"^(?:DADD|DMUL|DFMA|DMAD|DSETP|DMNMX|DSQRT|D2F|D2I|F2D|I2D|D2D|DSWIZZLE|DABS|DNEG)(?:\.|$)"
)
INSTR_RE = re.compile(
    r"^\s*(?:@!?U?P\d+\s+)?/\*[0-9a-fA-F]+\*/\s+(?:@!?U?P\d+\s+)?([A-Z][A-Z0-9_.]*)"
)
RES_LINE_RE = re.compile(
    r"REG:(\d+)\s+STACK:(\d+)\s+SHARED:(\d+)\s+LOCAL:(\d+)\s+CONSTANT\[0\]:(\d+)"
)


@dataclass
class KernelInfo:
    mangled: str
    demangled: str
    workload: str
    policy: str
    block_size: int
    regs: int
    stack: int
    shared: int
    local: int
    cmem0: int
    sass_count: int = 0
    fp64_count: int = 0


def demangle_all(names: list[str]) -> dict[str, str]:
    if not names:
        return {}
    proc = subprocess.run(
        ["c++filt"],
        input="\n".join(names) + "\n",
        text=True,
        capture_output=True,
        check=True,
    )
    out_lines = proc.stdout.splitlines()
    return dict(zip(names, out_lines, strict=True))


def classify_kernel(demangled: str) -> tuple[str, str, int] | None:
    if "nvbench::" in demangled or "cub::" in demangled:
        return None

    # Policy extraction
    if "PackedUfp64Cancelling" in demangled or "PackedUfp64" in demangled:
        policy = "uFP64_Packed"
    elif "aos_array" in demangled and "basic_ufp64" in demangled:
        policy = "uFP64_AoS"
    elif "UnpackedCancelling" in demangled or "basic_ufp64" in demangled:
        policy = "uFP64"
    elif "SoftFloatInline" in demangled:
        policy = "SoftFloat_Inline"
    elif "SoftFloat" in demangled:
        policy = "SoftFloat"
    elif "fpemu" in demangled:
        policy = "CCCL_fp64emu_high"
    elif "policies::Native" in demangled:
        policy = "Native_FP64"
    else:
        return None

    # Workload & launch block size extraction matching actual kernel launch configs.
    bool_tail = re.search(r",\s*(true|false)(?:,\s*(true|false))?>\(", demangled)
    if "k_force_lj" in demangled:
        ev = 1 if (bool_tail and bool_tail.group(1) == "true") else 0
        gs = 1 if (bool_tail and bool_tail.group(2) == "true") else 0
        tag = f"ev={ev}" + (",gs=1" if gs else "")
        return (f"miniMD_k_force_lj[{tag}]", policy, 64)
    if "k_force_eam_rho" in demangled:
        ev = 1 if (bool_tail and bool_tail.group(1) == "true") else 0
        gs = 1 if (bool_tail and bool_tail.group(2) == "true") else 0
        tag = f"ev={ev}" + (",gs=1" if gs else "")
        return (f"miniMD_k_force_eam_rho[{tag}]", policy, 64)
    if "k_force_eam_force" in demangled:
        ev = 1 if (bool_tail and bool_tail.group(1) == "true") else 0
        gs = 1 if (bool_tail and bool_tail.group(2) == "true") else 0
        tag = f"ev={ev}" + (",gs=1" if gs else "")
        return (f"miniMD_k_force_eam_force[{tag}]", policy, 64)
    if "k_build_neighbors" in demangled:
        gs = 1 if (bool_tail and bool_tail.group(1) == "true") else 0
        tag = "[gs=1]" if gs else "[gs=0]"
        return (f"miniMD_k_build_neighbors{tag}", policy, 64)
    if "k_threebody_yoshida4" in demangled:
        return ("Burrau_Yoshida4", policy, 128)
    if "k_ep<" in demangled:
        return ("NPB_EP_B", policy, 256)
    if "k_stiff_ode<" in demangled:
        if "RobertsonProblem" in demangled:
            return ("StiffODE_Robertson", policy, 32)
        if "E5Problem" in demangled:
            return ("StiffODE_E5", policy, 32)
    if "k_orient2d<" in demangled:
        return ("orient2d_inline", policy, 256)
    if "minimd" in demangled:
        base = demangled.split("<")[0].rsplit("::", 1)[-1]
        return (f"miniMD_{base}", policy, 256)
    return None


def theoretical_occupancy_warps(
    arch: str, regs: int, shared: int, block_size: int
) -> tuple[int, int]:
    base_arch = arch.rstrip("af")
    max_threads, max_warps, max_regs, reg_gran, max_ctas, smem_per_sm = SM_LIMITS.get(
        base_arch, SM_LIMITS["sm_120"]
    )
    warps_per_cta = math.ceil(block_size / 32)
    if regs <= 0:
        regs_cta_limit = max_ctas
    else:
        # Per-warp register allocation rounded up to reg_gran (256 regs/warp granularity on SM 8+).
        regs_per_warp = math.ceil((regs * 32) / reg_gran) * reg_gran
        max_warps_by_reg = max_regs // regs_per_warp
        # Round down to whole warps_per_cta blocks.
        regs_cta_limit = max_warps_by_reg // warps_per_cta

    smem_cta_limit = max_ctas if shared <= 0 else smem_per_sm // shared
    thread_cta_limit = max_threads // block_size
    ctas = max(0, min(max_ctas, thread_cta_limit, regs_cta_limit, smem_cta_limit))
    return ctas * warps_per_cta, max_warps


def parse_resources(text: str, target_arch: str) -> dict[str, dict[str, int]]:
    out: dict[str, dict[str, int]] = {}
    in_arch = False
    cur_fn: str | None = None
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("arch = "):
            in_arch = s == f"arch = {target_arch}"
            cur_fn = None
            continue
        if not in_arch:
            continue
        if s.startswith("Function "):
            cur_fn = s[len("Function ") :].rstrip(":")
            continue
        if cur_fn is not None:
            m = RES_LINE_RE.search(s)
            if m:
                out[cur_fn] = {
                    "regs": int(m.group(1)),
                    "stack": int(m.group(2)),
                    "shared": int(m.group(3)),
                    "local": int(m.group(4)),
                    "cmem0": int(m.group(5)),
                }
                cur_fn = None
    return out


def parse_sass(text: str, target_arch: str) -> dict[str, tuple[int, int]]:
    counts: dict[str, tuple[int, int]] = {}
    in_arch = False
    cur_fn: str | None = None
    total = 0
    fp64 = 0
    seen_self_bra = False

    def flush() -> None:
        if cur_fn is not None:
            counts[cur_fn] = (total, fp64)

    for line in text.splitlines():
        s = line.strip()
        if s.startswith("arch = "):
            flush()
            cur_fn = None
            in_arch = s == f"arch = {target_arch}"
            continue
        if not in_arch:
            continue
        if s.startswith("Function : "):
            flush()
            cur_fn = s[len("Function : ") :].strip()
            total = 0
            fp64 = 0
            seen_self_bra = False
            continue
        if cur_fn is None:
            continue
        m = INSTR_RE.match(line)
        if not m:
            continue
        op = m.group(1)
        if op == "NOP" and seen_self_bra:
            continue
        if op == "BRA":
            # Stop counting trailing padding NOPs after compiler-inserted self-branch epilogue.
            addr_m = re.search(r"/\*([0-9a-fA-F]+)\*/", line)
            tgt_m = re.search(r"BRA\s+0x([0-9a-fA-F]+)", line)
            if addr_m and tgt_m and int(addr_m.group(1), 16) == int(tgt_m.group(1), 16):
                seen_self_bra = True
                continue
        if op == "NOP":
            continue
        total += 1
        if FP64_OPCODE_RE.match(op):
            fp64 += 1
    flush()
    return counts


def detect_arch(resource_text: str) -> str:
    arches = re.findall(r"^arch = (sm_\d+[a-z]?)$", resource_text, flags=re.MULTILINE)
    if not arches:
        raise RuntimeError("No sm_* fatbin architectures found in cuobjdump output")
    return max(arches, key=lambda a: (int(re.sub(r"\D", "", a)), a))


def main(
    binary: Annotated[
        Path,
        typer.Argument(help="Path to bench-ablation binary (or build dir)."),
    ],
    arch: Annotated[
        str | None,
        typer.Option("--arch", help="Target SM arch (default: highest in fatbin)."),
    ] = None,
    check_zero_fp64: Annotated[
        bool,
        typer.Option(
            "--check-zero-fp64",
            help="Exit non-zero if any uFP64* kernel emits FP64 SASS instructions.",
        ),
    ] = False,
) -> None:
    if binary.is_dir():
        binary = binary / "benchmarks" / "bench-ablation"
    if not binary.is_file():
        typer.echo(f"error: binary not found: {binary}", err=True)
        raise typer.Exit(code=1)

    res_out = subprocess.run(
        ["cuobjdump", "--dump-resource-usage", str(binary)],
        text=True,
        capture_output=True,
        check=True,
    ).stdout
    target_arch = arch or detect_arch(res_out)
    res_map = parse_resources(res_out, target_arch)

    sass_out = subprocess.run(
        ["cuobjdump", "--dump-sass", "--gpu-architecture", target_arch, str(binary)],
        text=True,
        capture_output=True,
        check=True,
    ).stdout
    sass_map = parse_sass(sass_out, target_arch)

    demangled = demangle_all(list(res_map.keys()))
    rows: list[KernelInfo] = []
    for mangled, r in res_map.items():
        dm = demangled[mangled]
        cls = classify_kernel(dm)
        if cls is None:
            continue
        workload, policy, block_size = cls
        sc, fc = sass_map.get(mangled, (0, 0))
        rows.append(
            KernelInfo(
                mangled=mangled,
                demangled=dm,
                workload=workload,
                policy=policy,
                block_size=block_size,
                regs=r["regs"],
                stack=r["stack"],
                shared=r["shared"],
                local=r["local"],
                cmem0=r["cmem0"],
                sass_count=sc,
                fp64_count=fc,
            )
        )

    policy_order = {
        "Native_FP64": 0,
        "uFP64": 1,
        "uFP64_AoS": 2,
        "uFP64_Packed": 3,
        "CCCL_fp64emu_high": 4,
        "SoftFloat": 5,
        "SoftFloat_Inline": 6,
    }
    rows.sort(key=lambda k: (k.workload, policy_order.get(k.policy, 99)))

    typer.echo(f"Architecture: `{target_arch}` | Binary: `{binary}`\n")
    typer.echo(
        "| Workload | Policy | Block | Regs | Stack (B) | Local (B) | SMEM (B) | CMEM[0] (B) | "
        "SASS Insn | FP64 Opc | Theo Occ (warps) |"
    )
    typer.echo(
        "| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |"
    )
    bad_fp64: list[KernelInfo] = []
    for k in rows:
        occ, max_w = theoretical_occupancy_warps(
            target_arch, k.regs, k.shared, k.block_size
        )
        pct = 100.0 * occ / max_w if max_w else 0.0
        typer.echo(
            f"| {k.workload} | {k.policy} | {k.block_size} | {k.regs} | {k.stack} | {k.local} | "
            f"{k.shared} | {k.cmem0} | {k.sass_count} | {k.fp64_count} | {occ}/{max_w} ({pct:.0f}%) |"
        )
        if k.policy.startswith("uFP64") and k.fp64_count > 0:
            bad_fp64.append(k)

    if bad_fp64:
        typer.echo("\nWARNING: FP64 opcodes detected in uFP64 kernels:", err=True)
        for k in bad_fp64:
            typer.echo(
                f"  - {k.workload} / {k.policy}: {k.fp64_count} FP64 ops", err=True
            )
        if check_zero_fp64:
            raise typer.Exit(code=2)


if __name__ == "__main__":
    typer.run(main)
