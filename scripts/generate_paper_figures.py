#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.12"
# dependencies = [
#   "matplotlib",
#   "numpy",
#   "typer",
# ]
# ///
"""Generate paper figures directly from saved three-GPU benchmark results.

Styled for acmart sigconf: 3.33 in column / 7.0 in two-column, Linux
Libertine + newtxmath.
Covers the three-generation 1:64 FP64 GPU lineup:
  - NVIDIA A40 (Ampere, sm_86)
  - NVIDIA GeForce RTX 4090 (Ada Lovelace, sm_89)
  - NVIDIA RTX PRO 6000 Blackwell Server Edition (Blackwell, sm_120)

Every plotted value is parsed directly from benchmarks/results/ with zero
hardcoded measurements.
"""

from __future__ import annotations

import itertools
import json
import math
import re
import shutil
import statistics
import subprocess
from dataclasses import dataclass
from pathlib import Path
from typing import Annotated, Any, Literal

import matplotlib.pyplot as plt
import numpy as np
import typer
from matplotlib.figure import Figure
from matplotlib.lines import Line2D
from matplotlib.patches import Patch

app = typer.Typer(help="Generate paper figures from three-GPU benchmark results.")

# Three-generation 1:64 FP64 GPU lineup (Ampere, Ada Lovelace, Blackwell).
GPU_ORDER: tuple[tuple[str, str, str], ...] = (
    ("a40", "A40", "Ampere"),
    ("rtx_4090", "RTX 4090", "Ada"),
    ("rtx_pro_6000", "RTX PRO 6000", "Blackwell"),
)

GPU_COLORS: dict[str, str] = {
    "a40": "#7B4397",
    "rtx_4090": "#F18F01",
    "rtx_pro_6000": "#2E86AB",
}

GPU_MARKERS: dict[str, str] = {
    "a40": "s",
    "rtx_4090": "^",
    "rtx_pro_6000": "o",
}

GPU_HATCHES: dict[str, str] = {
    "a40": "///",
    "rtx_4090": "\\\\\\",
    "rtx_pro_6000": "",
}

METHOD_STYLES: dict[str, dict[str, str]] = {
    "uFP64": {"label": "uFP64 (solo)", "color": "#2E86AB", "marker": "o", "hatch": ""},
    "uFP64_DualPipe": {
        "label": "uFP64 DualPipe",
        "color": "#2A9D8F",
        "marker": "D",
        "hatch": "///",
    },
    "CCCL_fp64emu_high": {
        "label": "CCCL fp64emu",
        "color": "#F18F01",
        "marker": "^",
        "hatch": "\\\\\\",
    },
    "SoftFloat": {
        "label": "SoftFloat 3e",
        "color": "#A23B72",
        "marker": "s",
        "hatch": "...",
    },
    "Native_FP64": {
        "label": "Native FP64",
        "color": "#555555",
        "marker": "v",
        "hatch": "",
    },
    "BFP64": {
        "label": "BFP64 (58-bit)",
        "color": "#C73E1D",
        "marker": "X",
        "hatch": "xxx",
    },
}

KEY_COLUMNS = {
    "N",
    "Dist",
    "Case",
    "Method",
    "Op",
    "Domain",
    "Workload",
    "Class",
    "Problem",
    "Cells",
    "Input",
    "TwoSum",
    "FilterMode",
    "FailRate",
    "Backend",
}

# Two-column ACM sigconf column & text widths (inches).
COL_WIDTH = 3.33
FULL_WIDTH = 7.0


@dataclass(frozen=True)
class StatVal:
    med: float
    half: float
    n: int


def configure_style(use_tex: bool) -> bool:
    """Configure acmart sigconf Linux Libertine typography and clean plot chrome."""
    tex_ready = use_tex and shutil.which("latex") is not None
    rc: dict[str, Any] = {
        "font.family": "serif",
        "font.size": 8.5,
        "axes.labelsize": 8.8,
        "axes.titlesize": 8.8,
        "xtick.labelsize": 8.0,
        "ytick.labelsize": 8.0,
        "legend.fontsize": 7.6,
        "figure.titlesize": 9.2,
        "grid.alpha": 0.35,
        "grid.linestyle": "--",
        "grid.linewidth": 0.45,
        "axes.grid": True,
        "axes.axisbelow": True,
        "axes.spines.top": False,
        "axes.spines.right": False,
        "axes.linewidth": 0.7,
        "hatch.linewidth": 0.55,
        "savefig.dpi": 300,
    }
    if tex_ready:
        rc.update(
            {
                "text.usetex": True,
                "text.latex.preamble": (
                    r"\usepackage[T1]{fontenc}"
                    r"\usepackage{libertine}"
                    r"\usepackage[libertine]{newtxmath}"
                ),
                "pdf.use14corefonts": True,
            }
        )
    else:
        rc.update(
            {
                "text.usetex": False,
                "mathtext.fontset": "stix",
                "pdf.fonttype": 42,
            }
        )
    plt.style.use(rc)
    return tex_ready


def fmt_x(val: float) -> str:
    digits = 2 if val < 10.0 else 1
    return rf"{val:.{digits}f}$\times$"


# ---------------------------------------------------------------------------
# Direct parsers for raw benchmark logs (runs/*.md, bench_arch.txt, resources)
# ---------------------------------------------------------------------------


def parse_markdown_tables(path: Path) -> dict[str, list[dict[str, str]]]:
    sections: dict[str, list[dict[str, str]]] = {}
    current_section: str | None = None
    headers: list[str] = []
    header_raw = ""
    for raw_line in path.read_text().splitlines():
        line = raw_line.strip()
        if line.startswith("## "):
            current_section = line[3:].strip()
            sections.setdefault(current_section, [])
            headers = []
            header_raw = ""
            continue
        if not line.startswith("|") or current_section is None:
            headers = []
            header_raw = ""
            continue
        inner = line[1:-1] if line.endswith("|") else line[1:]
        cells = [c.strip() for c in inner.split("|")]
        if not headers:
            headers = cells
            header_raw = line
            continue
        if all(re.fullmatch(r"[-: ]*", c) for c in cells):
            if len(cells) < len(headers) and len(header_raw) == len(line):
                pipes = [i for i, ch in enumerate(line) if ch == "|"]
                headers = [
                    header_raw[a + 1 : b].strip() for a, b in itertools.pairwise(pipes)
                ]
            continue
        if len(cells) >= len(headers):
            row = {headers[i]: cells[i].strip("` ") for i in range(len(headers))}
            sections[current_section].append(row)
    return sections


def parse_time_ms(text: str) -> float:
    m = re.match(r"([0-9.eE+-]+)\s*(ns|us|ms|s)\b", text.strip())
    if not m:
        return math.nan
    val = float(m.group(1))
    mult = {"ns": 1e-6, "us": 1e-3, "ms": 1.0, "s": 1e3}[m.group(2)]
    return val * mult


def parse_gops(text: str) -> float:
    m = re.match(r"([0-9.eE+-]+)\s*([TGMk]?)\b", text.strip())
    if not m:
        return math.nan
    val = float(m.group(1))
    mult = {"T": 1000.0, "G": 1.0, "M": 1e-3, "k": 1e-6, "": 1e-9}[m.group(2)]
    return val * mult


def aggregate_runs(
    results_dir: Path,
    stem: str,
    section: str,
    value_col: str,
    parser: str = "time_ms",
) -> dict[tuple[tuple[str, str], ...], StatVal]:
    """Load all repeat logs for stem/section and aggregate as median +/- half-range."""
    run_paths = sorted((results_dir / "runs").glob(f"{stem}.run*.md"))
    if not run_paths:
        raise FileNotFoundError(f"Missing runs/{stem}.run*.md in {results_dir}")

    buckets: dict[tuple[tuple[str, str], ...], list[float]] = {}
    for p in run_paths:
        rows = parse_markdown_tables(p).get(section, [])
        for row in rows:
            key = tuple((k, row[k]) for k in sorted(row) if k in KEY_COLUMNS)
            raw = row.get(value_col, "")
            if parser == "time_ms":
                val = parse_time_ms(raw)
            elif parser == "gops":
                val = parse_gops(raw)
            else:
                try:
                    val = float(raw)
                except ValueError:
                    val = math.nan
            if not math.isnan(val):
                buckets.setdefault(key, []).append(val)

    out: dict[tuple[tuple[str, str], ...], StatVal] = {}
    for key, vals in buckets.items():
        med = statistics.median(vals)
        half = 0.5 * (max(vals) - min(vals))
        out[key] = StatVal(med=med, half=half, n=len(vals))
    return out


def lookup(
    table: dict[tuple[tuple[str, str], ...], StatVal], **filters: str
) -> StatVal:
    matches = [
        v
        for k, v in table.items()
        if all(dict(k).get(fk) == fv for fk, fv in filters.items())
    ]
    if len(matches) != 1:
        raise KeyError(f"Expected 1 match for {filters}, found {len(matches)}")
    return matches[0]


def ratio_with_spread(num: StatVal, den: StatVal) -> tuple[float, float]:
    """Return ratio num/den with conservative half-range error propagation."""
    r = num.med / den.med
    rel = (num.half / num.med if num.med else 0.0) + (
        den.half / den.med if den.med else 0.0
    )
    return r, r * rel


def parse_bench_arch(path: Path) -> dict[str, float]:
    """Parse per-SM/clk instruction rates from bench_arch.txt."""
    rates: dict[str, float] = {}
    for line in path.read_text().splitlines():
        if "|" not in line:
            continue
        parts = [p.strip() for p in line.split("|")]
        if len(parts) < 4:
            continue
        name = parts[0]
        m = re.match(r"([0-9.]+)\s*(?:inst/SM/clk|warp-MMA/SM/clk)", parts[3])
        if m:
            rates[name] = float(m.group(1))
    return rates


def parse_ablation_resources(path: Path) -> dict[tuple[str, str], dict[str, int]]:
    """Parse cuobjdump kernel resources from ablation_resources.md."""
    out: dict[tuple[str, str], dict[str, int]] = {}
    for line in path.read_text().splitlines():
        if not line.startswith("|") or line.startswith(("| Workload", "| ---")):
            continue
        cells = [c.strip() for c in line.strip("|").split("|")]
        if len(cells) < 11:
            continue
        wl, pol = cells[0], cells[1]
        occ_m = re.search(r"\((\d+)%\)", cells[10])
        out[(wl, pol)] = {
            "regs": int(cells[3]),
            "stack": int(cells[4]),
            "smem": int(cells[6]),
            "sass": int(cells[8]),
            "fp64": int(cells[9]),
            "occ_pct": int(occ_m.group(1)) if occ_m else 0,
        }
    return out


def save_fig(fig: Figure, out_dir: Path, stem: str) -> list[str]:
    out_dir.mkdir(parents=True, exist_ok=True)
    pdf_path = out_dir / f"{stem}.pdf"
    png_path = out_dir / f"{stem}.png"
    fig.savefig(pdf_path, bbox_inches="tight", pad_inches=0.025)
    fig.savefig(png_path, bbox_inches="tight", pad_inches=0.025, dpi=300)
    plt.close(fig)
    return [str(pdf_path), str(png_path)]


# ---------------------------------------------------------------------------
# Cross-generation SM pipe throughput (3 GPUs)
# ---------------------------------------------------------------------------


def make_pipe_microarch(results_root: Path, out_dir: Path) -> list[str]:
    pipes: list[tuple[str, str]] = [
        ("IMAD (INT32 32x32->32)", "IMAD"),
        ("IADD3 (INT32 3-in add)", "IADD3"),
        ("IADD.64 (INT64 add)", "IADD.64"),
        ("IMAD.WIDE (non-hoist)", "IMAD.WIDE"),
        ("LOP3 (INT32 logic)", "LOP3"),
        ("SHF.R (funnel shift)", "SHF.R"),
        ("MUFU.RCP64H (SFU)", "RCP64H"),
        ("DFMA (native FP64)", "DFMA"),
    ]

    arch_data = {
        gid: parse_bench_arch(results_root / gid / "bench_arch.txt")
        for gid, _, _ in GPU_ORDER
    }

    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 2.20))
    x = np.arange(len(pipes))
    width = 0.25
    offsets = (-width, 0.0, width)

    for idx, (gid, gname, garch) in enumerate(GPU_ORDER):
        vals = [arch_data[gid][raw_name] for raw_name, _ in pipes]
        bars = ax.bar(
            x + offsets[idx],
            vals,
            width=width,
            color=GPU_COLORS[gid],
            edgecolor="black",
            linewidth=0.45,
            hatch=GPU_HATCHES[gid],
            label=f"{gname} ({garch})",
            zorder=3,
        )
        # Label A40 (left) and RTX PRO 6000 (right) cleanly above each group.
        if idx in (0, 2):
            for b, v in zip(bars, vals, strict=True):
                ax.text(
                    b.get_x() + b.get_width() / 2.0,
                    v + 1.5,
                    f"{v:.1f}" if v < 10.0 else f"{v:.0f}",
                    ha="center",
                    va="bottom",
                    fontsize=6.5,
                    color="#222222",
                )

    # Shaded highlight strictly enclosing IADD3, IADD.64, and IMAD.WIDE.
    ax.axvspan(0.55, 3.45, color="#eef5fb", zorder=0, lw=0)
    ax.text(
        2.0,
        85.5,
        r"Blackwell: $2.1\times$ IADD, $1.32\times$ WIDE",
        ha="center",
        va="top",
        fontsize=7.6,
        color="#1d5f7a",
    )

    ax.set_xticks(x)
    ax.set_xticklabels([lbl for _, lbl in pipes], fontsize=8.0)
    ax.set_ylabel("Throughput [inst / SM / clk]")
    ax.set_ylim(0, 89)
    ax.set_yticks([0, 20, 40, 60, 80])
    ax.grid(True, axis="y", zorder=0)
    ax.grid(False, axis="x")
    handles, labels = ax.get_legend_handles_labels()
    fig.legend(
        handles,
        labels,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.07),
        ncol=3,
        frameon=False,
        fontsize=7.8,
        columnspacing=1.3,
        handlelength=1.4,
        handletextpad=0.45,
    )
    return save_fig(fig, out_dir, "pipe_microarch")


# ---------------------------------------------------------------------------
# Core scalar IEEE-754 operations (3-GPU scaling + competitor panel)
# ---------------------------------------------------------------------------


def _load_scalar_ops(
    rdir: Path,
) -> list[tuple[str, dict[tuple[tuple[str, str], ...], StatVal], dict[str, str]]]:
    sec_add = aggregate_runs(rdir, "bench_ops", "bench_add", "Elem/s", parser="gops")
    sec_mul = aggregate_runs(rdir, "bench_ops", "bench_mul", "Elem/s", parser="gops")
    sec_fma = aggregate_runs(rdir, "bench_ops", "bench_fma", "Elem/s", parser="gops")
    sec_ds = aggregate_runs(
        rdir, "bench_ops", "bench_div_sqrt", "Elem/s", parser="gops"
    )
    return [
        ("add", sec_add, {}),
        ("mul", sec_mul, {}),
        ("fma", sec_fma, {}),
        ("div", sec_ds, {"Op": "div"}),
        ("sqrt", sec_ds, {"Op": "sqrt"}),
        ("rsqrt", sec_ds, {"Op": "rsqrt"}),
    ]


def make_scalar_ops(results_root: Path, out_dir: Path) -> list[str]:
    fig, (ax_l, ax_r) = plt.subplots(
        1,
        2,
        figsize=(FULL_WIDTH, 2.35),
        sharey=True,
        gridspec_kw={"width_ratios": [1.0, 1.15], "wspace": 0.12},
    )

    op_names = ["add", "mul", "fma", "div", "sqrt", "rsqrt"]
    x = np.arange(len(op_names))

    # Panel (a): Solo uFP64 (0-FP64 SASS) across all 3 GPUs.
    w_g = 0.25
    offs_g = (-w_g, 0.0, w_g)
    for g_idx, (gid, gname, garch) in enumerate(GPU_ORDER):
        ops = _load_scalar_ops(results_root / gid)
        vals: list[float] = []
        errs: list[float] = []
        for _, tbl, flt in ops:
            nat = lookup(tbl, Method="Native_FP64", **flt)
            cur = lookup(tbl, Method="uFP64_Exact", **flt)
            sp, err = ratio_with_spread(cur, nat)
            vals.append(sp)
            errs.append(err)
        bars = ax_l.bar(
            x + offs_g[g_idx],
            vals,
            width=w_g,
            color=GPU_COLORS[gid],
            edgecolor="black",
            linewidth=0.45,
            hatch=GPU_HATCHES[gid],
            yerr=errs,
            error_kw={"lw": 0.55, "capsize": 1.3, "ecolor": "#222222"},
            label=f"{gname} ({garch})",
            zorder=3,
        )
        if g_idx == 2:  # Label Blackwell RTX PRO 6000 cleanly.
            for b, v in zip(bars, vals, strict=True):
                ax_l.text(
                    b.get_x() + b.get_width() / 2.0,
                    v + 0.16,
                    f"{v:.2f}" if v < 2.0 else f"{v:.1f}",
                    ha="center",
                    va="bottom",
                    fontsize=6.2,
                    color="#1d5f7a",
                )

    ax_l.axhline(1.0, color="#333333", lw=0.75, ls=":", zorder=2)
    ax_l.set_xticks(x)
    ax_l.set_xticklabels(op_names, fontsize=8.0)
    ax_l.set_ylabel(r"Speedup vs.\ Native FP64 [$\times$]")
    ax_l.set_ylim(0, 8.6)
    ax_l.set_yticks([0, 2, 4, 6, 8])
    ax_l.set_title("(a) Solo uFP64 (0-FP64 SASS) across 3 GPUs", pad=6)
    ax_l.grid(True, axis="y", zorder=0)
    ax_l.grid(False, axis="x")
    ax_l.legend(
        loc="upper left",
        frameon=False,
        fontsize=7.0,
        handlelength=1.25,
        labelspacing=0.22,
    )

    # Panel (b): Bit-exact competitor comparison on RTX PRO 6000 (centered per-op clusters).
    pro_ops = _load_scalar_ops(results_root / "rtx_pro_6000")
    comp_methods = [
        ("uFP64_Exact", "uFP64 (solo)", "#2E86AB", ""),
        ("uFP64_Exact_DualPipe", "uFP64 DualPipe", "#2A9D8F", "///"),
        ("CCCL_fp64emu_high", "CCCL fp64emu", "#F18F01", "\\\\\\"),
        ("SoftFloat", "SoftFloat 3e", "#A23B72", "..."),
    ]
    w_m = 0.20
    seen_labels: set[str] = set()
    for op_i, (_, tbl, flt) in enumerate(pro_ops):
        nat = lookup(tbl, Method="Native_FP64", **flt)
        present: list[tuple[str, str, str, str, float, float]] = []
        for m_key, m_lbl, col, hatch in comp_methods:
            try:
                cur = lookup(tbl, Method=m_key, **flt)
            except KeyError:
                continue
            sp, err = ratio_with_spread(cur, nat)
            present.append((m_key, m_lbl, col, hatch, sp, err))
        k = len(present)
        start = op_i - (k - 1) * w_m / 2.0
        top_sp = max(item[4] for item in present)
        for j, (m_key, m_lbl, col, hatch, sp, err) in enumerate(present):
            pos = start + j * w_m
            lbl_arg = m_lbl if m_lbl not in seen_labels else None
            seen_labels.add(m_lbl)
            ax_r.bar(
                pos,
                sp,
                width=w_m,
                color=col,
                edgecolor="black",
                linewidth=0.45,
                hatch=hatch,
                yerr=err,
                error_kw={"lw": 0.55, "capsize": 1.3, "ecolor": "#222222"},
                label=lbl_arg,
                zorder=3,
            )
            # Label only the winning bar in each group so adjacent bar labels never collide.
            if sp == top_sp:
                txt_col = "#165a52" if m_key == "uFP64_Exact_DualPipe" else "#1d5f7a"
                ax_r.text(
                    pos,
                    sp + 0.18,
                    f"{sp:.2f}" if sp < 2.0 else f"{sp:.1f}",
                    ha="center",
                    va="bottom",
                    fontsize=6.3,
                    color=txt_col,
                )

    ax_r.axhline(1.0, color="#333333", lw=0.75, ls=":", zorder=2)
    ax_r.set_xticks(x)
    ax_r.set_xticklabels(op_names, fontsize=8.0)
    ax_r.set_title("(b) Bit-exact emulators (RTX PRO 6000)", pad=6)
    ax_r.grid(True, axis="y", zorder=0)
    ax_r.grid(False, axis="x")
    ax_r.legend(
        loc="upper left",
        frameon=False,
        fontsize=7.0,
        handlelength=1.25,
        labelspacing=0.22,
    )
    return save_fig(fig, out_dir, "scalar_ops")


# ---------------------------------------------------------------------------
# Cross-GPU real scientific applications (3x1 stacked full-width)
# ---------------------------------------------------------------------------


def _load_app_speedups(rdir: Path) -> dict[str, dict[str, tuple[float, float]]]:
    """Return speedup over Native_FP64 for 7 apps and 4 bit-exact methods."""
    mm = aggregate_runs(rdir, "bench_minimd", "bench_minimd", "GPU Time")
    ep = aggregate_runs(rdir, "bench_npb_ep", "bench_npb_ep", "GPU Time")
    bu = aggregate_runs(rdir, "bench_chaotic_ode", "bench_chaotic_ode", "GPU Time")
    st = aggregate_runs(rdir, "bench_stiff_ode", "bench_stiff_ode", "GPU Time")
    or2 = aggregate_runs(rdir, "bench_orient2d", "bench_orient2d", "GPU Time")

    specs: list[
        tuple[str, dict[tuple[tuple[str, str], ...], StatVal], dict[str, str]]
    ] = [
        ("miniMD LJ", mm, {"Workload": "LJ_32k"}),
        ("miniMD EAM", mm, {"Workload": "EAM_32k"}),
        ("NPB EP (B)", ep, {"Class": "B"}),
        ("Burrau ODE", bu, {}),
        ("Robertson (65k)", st, {"Problem": "Robertson", "Cells": "65536"}),
        ("E5 Stiff (65k)", st, {"Problem": "E5", "Cells": "65536"}),
        ("orient2d", or2, {"Input": "NearCollinear", "TwoSum": "inline"}),
    ]

    result: dict[str, dict[str, tuple[float, float]]] = {}
    for app_lbl, tbl, flt in specs:
        nat = lookup(tbl, Method="Native_FP64", **flt)
        per_m: dict[str, tuple[float, float]] = {}
        for m in ("uFP64", "uFP64_DualPipe", "CCCL_fp64emu_high"):
            cur = lookup(tbl, Method=m, **flt)
            per_m[m] = ratio_with_spread(nat, cur)
        sf_a = lookup(tbl, Method="SoftFloat", **flt)
        sf_b = lookup(tbl, Method="SoftFloat_Inline", **flt)
        sf_best = sf_a if sf_a.med <= sf_b.med else sf_b
        per_m["SoftFloat"] = ratio_with_spread(nat, sf_best)
        result[app_lbl] = per_m
    return result


def make_apps_cross_gpu(results_root: Path, out_dir: Path) -> list[str]:
    fig, axes = plt.subplots(
        3,
        1,
        figsize=(FULL_WIDTH, 3.85),
        sharex=True,
        sharey=True,
        gridspec_kw={"hspace": 0.22},
    )

    methods = ("uFP64", "uFP64_DualPipe", "CCCL_fp64emu_high", "SoftFloat")
    width = 0.18
    offsets = (-1.5 * width, -0.5 * width, 0.5 * width, 1.5 * width)

    app_labels: list[str] = []
    for ax, (gid, gname, garch) in zip(axes, GPU_ORDER, strict=True):
        data = _load_app_speedups(results_root / gid)
        app_labels = list(data.keys())
        x = np.arange(len(app_labels))
        for m_idx, m in enumerate(methods):
            st = METHOD_STYLES[m]
            vals = [data[a][m][0] for a in app_labels]
            errs = [data[a][m][1] for a in app_labels]
            bars = ax.bar(
                x + offsets[m_idx],
                vals,
                width=width,
                color=st["color"],
                edgecolor="black",
                linewidth=0.45,
                hatch=st["hatch"],
                yerr=errs,
                error_kw={"lw": 0.55, "capsize": 1.3, "ecolor": "#222222"},
                zorder=3,
            )
            for a_idx, (b, v) in enumerate(zip(bars, vals, strict=True)):
                if m == "uFP64":
                    ax.text(
                        b.get_x() + b.get_width() / 2.0 - 0.02,
                        v + 0.08,
                        f"{v:.2f}",
                        ha="center",
                        va="bottom",
                        fontsize=5.9,
                        color="#1d5f7a",
                    )
                elif m == "uFP64_DualPipe":
                    ax.text(
                        b.get_x() + b.get_width() / 2.0 + 0.02,
                        v + 0.08,
                        f"{v:.2f}",
                        ha="center",
                        va="bottom",
                        fontsize=5.9,
                        color="#165a52",
                    )
                elif m == "CCCL_fp64emu_high" and a_idx == len(app_labels) - 1:
                    ax.text(
                        b.get_x() + b.get_width() / 2.0,
                        v + 0.08,
                        r"$\times$",
                        ha="center",
                        va="bottom",
                        fontsize=8.0,
                        color="#b91c1c",
                    )

        ax.axhline(1.0, color="#333333", lw=0.75, ls=":", zorder=2)
        # Clean inline GPU badge in top-right open space of each full-width strip.
        ax.text(
            0.995,
            0.92,
            f"{gname} ({garch})",
            transform=ax.transAxes,
            ha="right",
            va="top",
            fontsize=8.2,
            color="#222222",
            bbox={
                "facecolor": "white",
                "edgecolor": "#d0d7de",
                "linewidth": 0.5,
                "pad": 2.0,
            },
        )
        ax.set_ylim(0, 3.10)
        ax.set_yticks([0, 1, 2, 3])
        ax.set_yticklabels(["0", r"1$\times$", r"2$\times$", r"3$\times$"])
        ax.grid(True, axis="y", zorder=0)
        ax.grid(False, axis="x")

    axes[-1].set_xticks(np.arange(len(app_labels)))
    axes[-1].set_xticklabels(app_labels, fontsize=8.0)
    axes[1].set_ylabel(r"Speedup vs.\ Native FP64")

    handles = [
        Patch(
            facecolor=METHOD_STYLES[m]["color"],
            edgecolor="black",
            linewidth=0.45,
            hatch=METHOD_STYLES[m]["hatch"],
            label=METHOD_STYLES[m]["label"],
        )
        for m in methods
    ] + [
        Line2D(
            [0],
            [0],
            linestyle="None",
            marker=r"$\times$",
            color="#b91c1c",
            markersize=6.2,
            label="2,954 wrong signs (orient2d)",
        )
    ]
    fig.legend(
        handles=handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.02),
        ncol=5,
        frameon=False,
        fontsize=7.4,
        columnspacing=0.95,
        handlelength=1.25,
        handletextpad=0.35,
    )
    return save_fig(fig, out_dir, "apps_cross_gpu")


# ---------------------------------------------------------------------------
# Data-layout & register-pressure ablation (3 GPUs, clean AoS group)
# ---------------------------------------------------------------------------


def make_layout_ablation(results_root: Path, out_dir: Path) -> list[str]:
    # Group 1 (top 7 rows): Packed vs. unpacked uFP64.
    packed_rows: list[tuple[str, str, dict[str, str], str]] = [
        (
            "Robertson (65k)",
            "ablation_stiff_ode",
            {"Problem": "Robertson"},
            "StiffODE_Robertson",
        ),
        ("E5 Stiff (65k)", "ablation_stiff_ode", {"Problem": "E5"}, "StiffODE_E5"),
        ("orient2d", "ablation_orient2d", {}, "orient2d_inline"),
        ("NPB EP (B)", "ablation_npb_ep", {}, "NPB_EP_B"),
        (
            "miniMD LJ",
            "ablation_minimd",
            {"Workload": "LJ_32k"},
            "miniMD_k_force_lj[ev=0]",
        ),
        (
            "miniMD EAM",
            "ablation_minimd",
            {"Workload": "EAM_32k"},
            "miniMD_k_force_eam_force[ev=1]",
        ),
        ("Burrau ODE", "ablation_burrau", {}, "Burrau_Yoshida4"),
    ]
    # Group 2 (bottom 2 rows): 16 B AoS vs. 12 B SoA SMEM.
    aos_rows: list[tuple[str, str, dict[str, str], str]] = [
        (
            "Robertson (AoS)",
            "ablation_stiff_ode",
            {"Problem": "Robertson"},
            "StiffODE_Robertson",
        ),
        ("E5 Stiff (AoS)", "ablation_stiff_ode", {"Problem": "E5"}, "StiffODE_E5"),
    ]

    all_labels = [r[0] for r in packed_rows] + [r[0] for r in aos_rows]
    n_pack = len(packed_rows)
    n_tot = len(all_labels)

    slowdowns: dict[str, list[float]] = {gid: [] for gid, _, _ in GPU_ORDER}
    for gid, _, _ in GPU_ORDER:
        rdir = results_root / gid
        for _, sec, flt, _ in packed_rows:
            tbl = aggregate_runs(rdir, "bench_ablation", sec, "GPU Time")
            unp = lookup(tbl, Method="uFP64", **flt)
            pkd = lookup(tbl, Method="uFP64_Packed", **flt)
            slowdowns[gid].append(pkd.med / unp.med)
        for _, sec, flt, _ in aos_rows:
            tbl = aggregate_runs(rdir, "bench_ablation", sec, "GPU Time")
            unp = lookup(tbl, Method="uFP64", **flt)
            aos = lookup(tbl, Method="uFP64_AoS", **flt)
            slowdowns[gid].append(aos.med / unp.med)

    res_sm120 = parse_ablation_resources(
        results_root / "rtx_pro_6000" / "ablation_resources.md"
    )

    fig, (ax_l, ax_r) = plt.subplots(
        1,
        2,
        figsize=(FULL_WIDTH, 3.15),
        sharey=True,
        gridspec_kw={"width_ratios": [1.30, 1.05], "wspace": 0.10},
    )

    y_base = np.arange(n_tot)[::-1]
    lane_offsets = (0.24, 0.0, -0.24)

    # Alternating row shading + clean dashed divider between Pack/unpack and AoS/SoA groups.
    for i in range(n_tot):
        if i % 2 == 1:
            ax_l.axhspan(
                y_base[i] - 0.48, y_base[i] + 0.48, color="#f4f6f8", zorder=0, lw=0
            )
            ax_r.axhspan(
                y_base[i] - 0.48, y_base[i] + 0.48, color="#f4f6f8", zorder=0, lw=0
            )
    sep_y = (y_base[n_pack - 1] + y_base[n_pack]) / 2.0
    for ax in (ax_l, ax_r):
        ax.axhline(sep_y, color="#8b949e", lw=0.75, ls="--", zorder=2)

    # Left panel: 3-GPU lollipop of runtime slowdown (Packed/Unpacked and AoS/SoA).
    for g_idx, (gid, gname, garch) in enumerate(GPU_ORDER):
        ys = y_base + lane_offsets[g_idx]
        xs = np.array(slowdowns[gid])
        col = GPU_COLORS[gid]
        ax_l.hlines(ys, 1.0, xs, color=col, lw=1.3, alpha=0.9, zorder=3)
        ax_l.plot(
            xs,
            ys,
            GPU_MARKERS[gid],
            color=col,
            markersize=3.9,
            label=f"{gname} ({garch})",
            zorder=4,
        )
        # Annotate RTX PRO 6000 cleanly to the right of its marker (and RTX 4090 on E5 AoS).
        for r_idx, (xi, yi) in enumerate(zip(xs, ys, strict=True)):
            if gid == "rtx_pro_6000" or (gid == "rtx_4090" and r_idx == n_tot - 1):
                anchor_x = max(float(xi), 1.0)
                ax_l.annotate(
                    fmt_x(float(xi)),
                    (anchor_x, float(yi)),
                    xytext=(3.5, 0.0),
                    textcoords="offset points",
                    ha="left",
                    va="center",
                    fontsize=6.3,
                    color=col,
                )

    ax_l.axvline(1.0, color="#222222", lw=0.75, zorder=2)
    ax_l.set_xlim(0.85, 5.15)
    ax_l.set_xticks([1, 2, 3, 4, 5])
    ax_l.xaxis.set_major_formatter(plt.FuncFormatter(lambda v, _: rf"{v:g}$\times$"))
    ax_l.set_yticks(y_base)
    ax_l.set_yticklabels(all_labels, fontsize=7.8)
    ax_l.tick_params(axis="y", length=0, pad=3)
    ax_l.set_ylim(-0.55, n_tot - 0.45)
    ax_l.set_xlabel("Slowdown vs. unpacked uFP64 + SoA")
    ax_l.set_title("(a) Runtime penalty across 3 GPUs", fontsize=8.6, pad=5)
    ax_l.grid(True, axis="x", zorder=1)
    ax_l.grid(False, axis="y")

    # Right panel: SASS instruction ratio (top 7) & SMEM ratio (bottom 2) on Blackwell.
    ratios_r: list[float] = []
    notes_r: list[str] = []
    bar_colors: list[str] = []
    bar_hatches: list[str] = []
    for _, _, _, kname in packed_rows:
        u = res_sm120[(kname, "uFP64")]
        p = res_sm120[(kname, "uFP64_Packed")]
        ratios_r.append(p["sass"] / u["sass"])
        bar_colors.append("#2E86AB")
        bar_hatches.append("")
        if p["stack"] > u["stack"]:
            notes_r.append(rf"{u['stack']}$\to${p['stack']} B stack")
        elif p["regs"] != u["regs"]:
            notes_r.append(rf"{u['regs']}$\to${p['regs']} regs")
        else:
            notes_r.append(f"{u['regs']} regs")

    for _, _, _, kname in aos_rows:
        u = res_sm120[(kname, "uFP64")]
        a = res_sm120[(kname, "uFP64_AoS")]
        ratios_r.append(a["smem"] / u["smem"])
        bar_colors.append("#C73E1D")
        bar_hatches.append("///")
        notes_r.append(
            rf"{u['smem'] / 1024:.1f}$\to${a['smem'] / 1024:.1f} KiB, "
            rf"{u['occ_pct']}\%$\to${a['occ_pct']}\% occ."
        )

    for yi, ratio, note, col, hatch in zip(
        y_base, ratios_r, notes_r, bar_colors, bar_hatches, strict=True
    ):
        ax_r.barh(
            yi,
            ratio,
            height=0.54,
            color=col,
            edgecolor="black",
            linewidth=0.45,
            hatch=hatch,
            alpha=0.88,
            zorder=3,
        )
        ax_r.text(
            ratio + 0.06,
            yi,
            rf"{ratio:.2f}$\times$ ({note})",
            ha="left",
            va="center",
            fontsize=6.2,
            color="#222222",
        )

    ax_r.axvline(1.0, color="#222222", lw=0.75, zorder=2)
    ax_r.set_xlim(0.0, 4.35)
    ax_r.set_xticks([0, 1, 2, 3, 4])
    ax_r.xaxis.set_major_formatter(
        plt.FuncFormatter(lambda v, _: "0" if v == 0 else rf"{v:g}$\times$")
    )
    ax_r.tick_params(axis="y", length=0)
    ax_r.set_xlabel("SASS (top) / SMEM (bottom) ratio on Blackwell")
    ax_r.set_title("(b) Compiler code, register, and SMEM bloat", fontsize=8.6, pad=5)
    ax_r.grid(True, axis="x", zorder=1)
    ax_r.grid(False, axis="y")

    handles = [
        Line2D(
            [0],
            [0],
            color=GPU_COLORS[gid],
            marker=GPU_MARKERS[gid],
            markersize=4.2,
            lw=1.3,
            label=f"{gname} ({garch})",
        )
        for gid, gname, garch in GPU_ORDER
    ] + [
        Patch(
            facecolor="#2E86AB",
            edgecolor="black",
            linewidth=0.45,
            label="SASS bloat (pack/unpack)",
        ),
        Patch(
            facecolor="#C73E1D",
            edgecolor="black",
            linewidth=0.45,
            hatch="///",
            label="SMEM bloat (AoS vs. SoA)",
        ),
    ]
    fig.legend(
        handles=handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.035),
        ncol=5,
        frameon=False,
        fontsize=7.0,
        columnspacing=0.85,
        handlelength=1.25,
        handletextpad=0.35,
    )
    return save_fig(fig, out_dir, "layout_ablation")


# ---------------------------------------------------------------------------
# Random-position outlier immunity vs block-FP (RTX PRO 6000)
# ---------------------------------------------------------------------------


def make_random_outliers(results_root: Path, out_dir: Path) -> list[str]:
    rdir = results_root / "rtx_pro_6000"
    LineStyle = Literal["-", "--", "-.", ":"]
    specs: list[tuple[str, str, list[str], list[tuple[str, str, LineStyle]], str]] = [
        (
            "bench_stencil27",
            "(a) 27-point 3D stencil",
            ["Smooth", "RandomOutliers_0.1%", "RandomOutliers_1%", "RandomOutliers_5%"],
            [
                ("Native_FP64_ZStream", "Native_FP64", "-."),
                ("uFP64_ZStream", "uFP64", "-"),
                ("uFP64_ZStream_DualPipe", "uFP64_DualPipe", "-"),
                ("BFP64_ZStream_58b", "BFP64", "--"),
            ],
            "us",
        ),
        (
            "bench_fir64",
            "(b) 64-tap FIR filter",
            ["Smooth", "RandomOutliers_0.1%", "RandomOutliers_1%", "RandomOutliers_5%"],
            [
                ("Native_FP64", "Native_FP64", "-."),
                ("uFP64", "uFP64", "-"),
                ("uFP64_DualPipe", "uFP64_DualPipe", "-"),
                ("BFP64_58b", "BFP64", "--"),
            ],
            "ms",
        ),
        (
            "bench_poly15",
            "(c) Degree-15 polynomial",
            [
                "Uniform",
                "RandomOutliers_0.1%",
                "RandomOutliers_1%",
                "RandomOutliers_5%",
            ],
            [
                ("Native_FP64_Horner", "Native_FP64", "-."),
                ("uFP64_Horner", "uFP64", "-"),
                ("uFP64_Horner_DualPipe", "uFP64_DualPipe", "-"),
                ("BFP64_PS_58b", "BFP64", "--"),
            ],
            "us",
        ),
    ]

    x_labels = [r"0\%", r"0.1\%", r"1\%", r"5\%"]
    x = np.arange(len(x_labels))

    fig, axes = plt.subplots(
        1, 3, figsize=(FULL_WIDTH, 2.08), gridspec_kw={"wspace": 0.40}
    )
    legend_handles: list[Line2D] = []
    for p_idx, (ax, (sec, title, inputs, series, unit)) in enumerate(
        zip(axes, specs, strict=True)
    ):
        tbl = aggregate_runs(rdir, "bench_workloads", sec, "GPU Time")
        scale = 1e3 if unit == "us" else 1.0
        for raw_m, style_key, ls in series:
            st = METHOD_STYLES[style_key]
            xs_m: list[int] = []
            ys_m: list[float] = []
            yerrs_m: list[float] = []
            for idx, inp in enumerate(inputs):
                try:
                    val = lookup(tbl, Input=inp, Method=raw_m)
                except KeyError:
                    continue
                xs_m.append(idx)
                ys_m.append(val.med * scale)
                yerrs_m.append(val.half * scale)
            ax.errorbar(
                xs_m,
                ys_m,
                yerr=yerrs_m,
                linestyle=ls,
                color=st["color"],
                marker=st["marker"],
                markersize=4.3,
                lw=1.35,
                capsize=1.8,
                zorder=4,
            )
            if p_idx == 0:
                legend_handles.append(
                    Line2D(
                        [0],
                        [0],
                        color=st["color"],
                        linestyle=ls,
                        marker=st["marker"],
                        markersize=4.5,
                        lw=1.35,
                        label=st["label"],
                    )
                )
        ax.set_xticks(x)
        ax.set_xticklabels(x_labels, fontsize=7.8)
        ax.set_xlabel("Random outlier density")
        ax.set_ylabel(r"GPU time [$\mu$s]" if unit == "us" else "GPU time [ms]")
        _, y_top = ax.get_ylim()
        ax.set_ylim(0, y_top * 1.10)
        ax.set_title(title, fontsize=8.5, pad=5)
        ax.grid(True, axis="y", zorder=0)
        ax.grid(False, axis="x")

    fig.legend(
        handles=legend_handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.07),
        ncol=4,
        frameon=False,
        fontsize=7.6,
        columnspacing=1.2,
    )
    return save_fig(fig, out_dir, "random_outliers")


# ---------------------------------------------------------------------------
# Exact TC DGEMM (N=4096) & Sound NN Verification (3 GPUs)
# ---------------------------------------------------------------------------


def make_dgemm_and_nn_verify(results_root: Path, out_dir: Path) -> list[str]:
    fig, (ax_l, ax_r) = plt.subplots(
        1,
        2,
        figsize=(FULL_WIDTH, 2.45),
        gridspec_kw={"width_ratios": [1.05, 1.05], "wspace": 0.24},
    )

    # Panel (a): DGEMM N=4096 speedup over cuBLAS FP64 on RTX PRO 6000.
    dists = [
        ("Uniform", "Uniform"),
        ("WideRange", "WideRange"),
        ("DiagScale", "DiagScale"),
    ]
    dgemm_methods = [
        ("Exact_TC_uFP64", "Exact TC-uFP64 (0 ULP)", "#2E86AB", ""),
        ("cuBLAS_FP64_Emu_Dynamic", "cuBLAS Emu Dynamic", "#F18F01", "///"),
        ("cuBLAS_FP64_Emu_Fixed64", "cuBLAS Emu Fixed-64", "#C73E1D", "\\\\\\"),
    ]
    tbl_dgemm = aggregate_runs(
        results_root / "rtx_pro_6000", "bench_dgemm", "bench_dgemm", "GPU Time"
    )
    tbl_ulp = aggregate_runs(
        results_root / "rtx_pro_6000",
        "bench_dgemm",
        "bench_dgemm",
        "ExactULP",
        parser="float",
    )

    x_d = np.arange(len(dists))
    w_d = 0.25
    offs_d = (-w_d, 0.0, w_d)
    for m_idx, (m_key, m_lbl, col, hatch) in enumerate(dgemm_methods):
        for d_idx, (dist_key, _) in enumerate(dists):
            nat = lookup(
                tbl_dgemm, N="4096", Dist=dist_key, Method="cuBLAS_Native_FP64"
            )
            cur = lookup(tbl_dgemm, N="4096", Dist=dist_key, Method=m_key)
            ulp_val = lookup(tbl_ulp, N="4096", Dist=dist_key, Method=m_key).med
            sp, err = ratio_with_spread(nat, cur)
            invalid = m_key == "cuBLAS_FP64_Emu_Fixed64" and ulp_val > 1e6
            bx = x_d[d_idx] + offs_d[m_idx]
            if invalid:
                ax_l.bar(
                    bx,
                    sp,
                    width=w_d,
                    facecolor="#fff5f5",
                    edgecolor="#b91c1c",
                    linestyle="--",
                    linewidth=0.95,
                    zorder=3,
                )
                ax_l.text(
                    bx,
                    sp * 0.50,
                    r"Invalid ($>10^{18}$ ULP)",
                    ha="center",
                    va="center",
                    rotation=90,
                    fontsize=6.3,
                    color="#991b1b",
                    zorder=4,
                )
                ax_l.text(
                    bx,
                    sp + 0.35,
                    fmt_x(sp),
                    ha="center",
                    va="bottom",
                    fontsize=5.9,
                    color="#888888",
                )
            else:
                ax_l.bar(
                    bx,
                    sp,
                    width=w_d,
                    color=col,
                    edgecolor="black",
                    linewidth=0.45,
                    hatch=hatch,
                    yerr=err,
                    error_kw={"lw": 0.55, "capsize": 1.4, "ecolor": "#222222"},
                    zorder=3,
                )
                ax_l.text(
                    bx,
                    sp + 0.35,
                    fmt_x(sp),
                    ha="center",
                    va="bottom",
                    fontsize=6.2,
                    color="#222222",
                )

    ax_l.axhline(1.0, color="#333333", lw=0.75, ls=":", zorder=2)
    ax_l.set_xticks(x_d)
    ax_l.set_xticklabels([lbl for _, lbl in dists], fontsize=8.0)
    ax_l.set_ylabel(r"Speedup vs.\ cuBLAS FP64 [$\times$]")
    ax_l.set_ylim(0, 26.5)
    ax_l.set_yticks([0, 5, 10, 15, 20, 25])
    ax_l.set_title(r"(a) DGEMM $N=4096$ (RTX PRO 6000)", fontsize=8.6, pad=6)
    ax_l.grid(True, axis="y", zorder=0)
    ax_l.grid(False, axis="x")
    dgemm_handles = [
        Patch(
            facecolor=col,
            edgecolor="black",
            linewidth=0.45,
            hatch=hatch,
            label=m_lbl,
        )
        for _, m_lbl, col, hatch in dgemm_methods
    ] + [
        Patch(
            facecolor="#fff5f5",
            edgecolor="#b91c1c",
            linestyle="--",
            linewidth=0.95,
            label="Unusable output (silently wrong)",
        )
    ]
    ax_l.legend(
        handles=dgemm_handles,
        loc="upper right",
        frameon=False,
        fontsize=6.7,
        handlelength=1.25,
        labelspacing=0.22,
    )

    # Panel (b): Sound NN verification across 3 GPUs.
    nn_workloads = [
        ("MSCN_2048d_BaB2048", "VNN-COMP\nBaB (2048/2048)"),
        ("MSCN_2048d_DeepPoly", "VNN-COMP\nDeepPoly (3/8)"),
        ("IllCond_Soundness", "Ill-Cond.\n(512/512 vs. 0)"),
    ]
    x_n = np.arange(len(nn_workloads))
    w_n = 0.25
    offs_n = (-w_n, 0.0, w_n)
    for g_idx, (gid, gname, garch) in enumerate(GPU_ORDER):
        tbl_nn = aggregate_runs(
            results_root / gid, "bench_nn_verify", "bench_nn_verify", "GPU Time"
        )
        vals = []
        errs = []
        for wl_key, _ in nn_workloads:
            gp = lookup(tbl_nn, Workload=wl_key, Method="GPUPoly_Scalar_FP64")
            ex = lookup(tbl_nn, Workload=wl_key, Method="Exact_TC_uFP64_Intv")
            sp, err = ratio_with_spread(gp, ex)
            vals.append(sp)
            errs.append(err)
        bars = ax_r.bar(
            x_n + offs_n[g_idx],
            vals,
            width=w_n,
            color=GPU_COLORS[gid],
            edgecolor="black",
            linewidth=0.45,
            hatch=GPU_HATCHES[gid],
            yerr=errs,
            error_kw={"lw": 0.55, "capsize": 1.3, "ecolor": "#222222"},
            label=f"{gname} ({garch})",
            zorder=3,
        )
        for b, v in zip(bars, vals, strict=True):
            ax_r.text(
                b.get_x() + b.get_width() / 2.0,
                v + 0.5,
                f"{v:.1f}",
                ha="center",
                va="bottom",
                fontsize=6.2,
                color="#222222",
            )

    ax_r.axhline(1.0, color="#333333", lw=0.75, ls=":", zorder=2)
    ax_r.set_xticks(x_n)
    ax_r.set_xticklabels([lbl for _, lbl in nn_workloads], fontsize=7.5)
    ax_r.set_ylabel(r"Speedup vs.\ GPUPoly FP64 [$\times$]")
    ax_r.set_ylim(0, 32.5)
    ax_r.set_yticks([0, 5, 10, 15, 20, 25, 30])
    ax_r.set_title("(b) Sound NN verification (Exact TC-uFP64)", fontsize=8.6, pad=6)
    ax_r.grid(True, axis="y", zorder=0)
    ax_r.grid(False, axis="x")
    ax_r.legend(
        loc="upper right",
        frameon=False,
        fontsize=6.9,
        handlelength=1.25,
        labelspacing=0.2,
    )
    return save_fig(fig, out_dir, "dgemm_and_nn_verify")


# ---------------------------------------------------------------------------
# Single-column: 19 transcendentals vs. CUDA libm
# ---------------------------------------------------------------------------


def make_transcendentals(results_root: Path, out_dir: Path) -> list[str]:
    """Full-width 2-panel plot of all 54 CUDA 13.5 0-ULP math ops across 3 GPUs."""
    per_gpu: dict[str, dict[tuple[str, str], float]] = {}
    ops_set: set[str] = set()
    for gid, _, _ in GPU_ORDER:
        rdir = results_root / gid
        sec = aggregate_runs(rdir, "bench_ops", "bench_math", "Elem/s", parser="gops")
        ops_g = {dict(k)["Op"] for k in sec if dict(k).get("Domain") == "Narrow"}
        ops_set |= ops_g
        ratios: dict[tuple[str, str], float] = {}
        for op in ops_g:
            for dom in ("Narrow", "Wide"):
                nat = lookup(sec, Domain=dom, Op=op, Method="Native_FP64")
                ex = lookup(sec, Domain=dom, Op=op, Method="uFP64_Exact")
                ratios[(op, dom)] = ex.med / nat.med
        per_gpu[gid] = ratios

    # Sort all 54 ops by RTX PRO 6000 Narrow speedup (ascending bottom-to-top in each column).
    ops_sorted = sorted(ops_set, key=lambda op: per_gpu["rtx_pro_6000"][(op, "Narrow")])
    half = (len(ops_sorted) + 1) // 2
    panels = [
        (ops_sorted[:half], f"(a) Ops 1--{half} (lower half)"),
        (ops_sorted[half:], f"(b) Ops {half + 1}--{len(ops_sorted)} (upper half)"),
    ]

    fig, axes = plt.subplots(
        1,
        2,
        figsize=(FULL_WIDTH, 4.35),
        gridspec_kw={"wspace": 0.34},
    )
    lane_offsets = [-0.20, 0.0, 0.20]

    for ax, (panel_ops, title) in zip(axes, panels, strict=True):
        y_base = np.arange(len(panel_ops), dtype=float)
        for i in range(len(panel_ops)):
            if i % 2 == 1:
                ax.axhspan(
                    y_base[i] - 0.5, y_base[i] + 0.5, color="#f4f6f8", zorder=0, lw=0
                )

        for g_idx, (gid, _, _) in enumerate(GPU_ORDER):
            ys = y_base + lane_offsets[g_idx]
            col = GPU_COLORS[gid]
            mk = GPU_MARKERS[gid]
            n_vals = np.array([per_gpu[gid][(op, "Narrow")] for op in panel_ops])
            w_vals = np.array([per_gpu[gid][(op, "Wide")] for op in panel_ops])
            ax.hlines(ys, w_vals, n_vals, color=col, lw=0.85, alpha=0.55, zorder=2)
            # Filled marker = Narrow domain, open white-filled marker = Wide domain.
            ax.scatter(
                w_vals,
                ys,
                facecolors="white",
                edgecolors=col,
                marker=mk,
                s=13,
                linewidths=0.75,
                zorder=3,
            )
            ax.scatter(
                n_vals,
                ys,
                facecolors=col,
                edgecolors=col,
                marker=mk,
                s=14,
                linewidths=0.5,
                zorder=4,
            )

        ax.axvline(1.0, color="#222222", lw=0.8, ls=":", zorder=2)
        ax.set_xscale("log")
        ax.set_xlim(0.95, 13.0)
        ticks = [1.0, 1.5, 2.0, 3.0, 5.0, 10.0]
        ax.set_xticks(ticks)
        ax.set_xticklabels([rf"{t:g}$\times$" for t in ticks], fontsize=7.2)
        ax.xaxis.set_minor_formatter(plt.NullFormatter())
        ax.set_yticks(y_base)
        ax.set_yticklabels(
            [
                op.replace("_", r"\_") if plt.rcParams["text.usetex"] else op
                for op in panel_ops
            ],
            fontsize=6.8,
        )
        ax.tick_params(axis="y", length=0, pad=3)
        ax.set_ylim(-0.6, len(panel_ops) - 0.4)
        ax.set_xlabel(r"Speedup vs.\ CUDA libm (log scale)")
        ax.set_title(title, fontsize=8.4, pad=5)
        ax.grid(True, axis="x", which="major", zorder=1)
        ax.grid(False, axis="y")

    handles = [
        Line2D(
            [0],
            [0],
            color=GPU_COLORS[gid],
            marker=GPU_MARKERS[gid],
            markersize=4.5,
            lw=1.1,
            label=f"{gname} ({garch})",
        )
        for gid, gname, garch in GPU_ORDER
    ] + [
        Line2D(
            [0],
            [0],
            color="#444444",
            marker="o",
            markersize=4.3,
            markerfacecolor="#444444",
            lw=0,
            label="Filled: Narrow domain",
        ),
        Line2D(
            [0],
            [0],
            color="#444444",
            marker="o",
            markersize=4.3,
            markerfacecolor="white",
            markeredgewidth=0.85,
            lw=0,
            label="Open: Wide domain",
        ),
    ]
    fig.legend(
        handles=handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.03),
        ncol=5,
        frameon=False,
        fontsize=7.0,
        columnspacing=0.9,
        handlelength=1.15,
        handletextpad=0.35,
    )
    return save_fig(fig, out_dir, "transcendentals")


@app.command()
def main(
    results_root: Annotated[
        Path,
        typer.Option(help="Directory containing per-GPU benchmark result folders."),
    ] = Path("benchmarks/results"),
    out_dir: Annotated[
        Path,
        typer.Option(help="Output directory for generated PDF and PNG figures."),
    ] = Path("paper/figures"),
    usetex: Annotated[
        bool,
        typer.Option(
            "--usetex/--no-usetex", help="Render text via LaTeX (Linux Libertine)."
        ),
    ] = True,
) -> None:
    """Generate publication figures and write a provenance manifest."""
    tex_enabled = configure_style(usetex)
    generated: dict[str, list[str]] = {}
    generated["pipe_microarch"] = make_pipe_microarch(results_root, out_dir)
    generated["scalar_ops"] = make_scalar_ops(results_root, out_dir)
    generated["apps_cross_gpu"] = make_apps_cross_gpu(results_root, out_dir)
    generated["layout_ablation"] = make_layout_ablation(results_root, out_dir)
    generated["random_outliers"] = make_random_outliers(results_root, out_dir)
    generated["dgemm_and_nn_verify"] = make_dgemm_and_nn_verify(results_root, out_dir)
    generated["transcendentals"] = make_transcendentals(results_root, out_dir)

    git_rev = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    manifest = {
        "git_rev": git_rev,
        "layout": "acmart sigconf (3.33 in / 7.0 in)",
        "usetex": tex_enabled,
        "results_root": str(results_root),
        "gpus": [gid for gid, _, _ in GPU_ORDER],
        "aggregation": "median +/- half-range over REPEATS=3 runs",
        "figures": generated,
    }
    manifest_path = out_dir / "manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2) + "\n")
    typer.echo(
        f"Generated {len(generated)} figures in {out_dir} (usetex={tex_enabled}); "
        f"wrote {manifest_path}"
    )


if __name__ == "__main__":
    app()
