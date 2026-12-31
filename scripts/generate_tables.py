#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer", "rich"]
# ///
"""Generate README performance tables directly from saved benchmark Markdown logs.

Parses NVBench markdown outputs (bench_dgemm, bench_ops, bench_minimd, bench_npb_ep,
bench_chaotic_ode, bench_stiff_ode, bench_orient2d, bench_workloads, bench_cccl_lib)
and bench_ipm, supporting both single-run files (<stem>.md) and repeated runs
(runs/<stem>.run*.md) with median and half-range spread aggregation.
"""

import itertools
import math
import re
import statistics
from pathlib import Path
from typing import Annotated

import typer
from rich.console import Console
from rich.table import Table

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

TIME_COLUMNS = {"GPU Time", "DGEMM ms", "Total ms"}
INVARIANT_BOOL_COLUMNS = {
    "ExactMatch",
    "KOrderExact",
    "Bit-Exact",
    "Exact",
    "Verdict",
    "Status",
}


def parse_markdown_tables(path: Path) -> dict[str, list[dict[str, str]]]:
    """Return {section_name: [row_dict, ...]} for Markdown tables in path."""
    sections: dict[str, list[dict[str, str]]] = {}
    current_section = "default"
    headers: list[str] = []
    header_raw = ""
    for raw in path.read_text().splitlines():
        line = raw.strip()
        if line.startswith("## "):
            current_section = line[3:].strip()
            headers = []
            header_raw = ""
            continue
        if not line.startswith("|"):
            headers = []
            header_raw = ""
            continue
        inner = line[1:-1] if line.endswith("|") else line[1:]
        cells = [cell.strip() for cell in inner.split("|")]
        if not headers:
            headers = cells
            header_raw = line
            sections.setdefault(current_section, [])
            continue
        if all(re.fullmatch(r"[-: ]*", cell) for cell in cells):
            if len(cells) < len(headers) and len(header_raw) == len(line):
                pipes = [i for i, ch in enumerate(line) if ch == "|"]
                headers = [
                    header_raw[a + 1 : b].strip() for a, b in itertools.pairwise(pipes)
                ]
            continue
        if len(cells) >= len(headers):
            row = {headers[i]: cells[i] for i in range(len(headers))}
            sections[current_section].append(row)
    return sections


_FLOAT_RE = r"[+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?"


def parse_rate_gops(val: str) -> float:
    match = re.match(rf"({_FLOAT_RE})\s*([TGMk]?)", val.strip())
    if not match:
        return float("nan")
    num = float(match.group(1))
    unit = match.group(2)
    mult = {"T": 1000.0, "G": 1.0, "M": 1e-3, "k": 1e-6, "": 1e-9}[unit]
    return num * mult


def parse_time_ms(val: str) -> float:
    match = re.match(rf"({_FLOAT_RE})\s*(ms|us|ns|s)\b", val.strip())
    if not match:
        return float("nan")
    num = float(match.group(1))
    unit = match.group(2)
    mult = {"s": 1000.0, "ms": 1.0, "us": 1e-3, "ns": 1e-6}[unit]
    return num * mult


def parse_plain_float(val: str) -> float:
    match = re.match(rf"({_FLOAT_RE})", val.strip())
    return float(match.group(1)) if match else float("nan")


def format_time_with_spread(values_ms: list[float], unit_hint: str) -> str:
    med = statistics.median(values_ms)
    half = 0.5 * (max(values_ms) - min(values_ms))
    if unit_hint == "us" or (unit_hint == "" and med < 1.0):
        return f"{med * 1e3:.2f} us (±{half * 1e3:.2f})"
    return f"{med:.3f} ms (±{half:.3f})"


def find_log_paths(results_dir: Path, stem: str) -> list[Path]:
    run_paths = sorted((results_dir / "runs").glob(f"{stem}.run*.md"))
    if run_paths:
        return run_paths
    flat_runs = sorted(results_dir.glob(f"{stem}.run*.md"))
    if flat_runs:
        return flat_runs
    single = results_dir / f"{stem}.md"
    return [single] if single.exists() else []


def load_sections(
    results_dir: Path, stem: str
) -> tuple[dict[str, list[dict[str, str]]], int]:
    """Load and aggregate sections across all repeat logs for stem."""
    paths = find_log_paths(results_dir, stem)
    if not paths:
        return {}, 0
    if len(paths) == 1:
        return parse_markdown_tables(paths[0]), 1

    per_run = [parse_markdown_tables(p) for p in paths]
    out: dict[str, list[dict[str, str]]] = {}
    for sec_name in per_run[0]:
        first_rows = per_run[0][sec_name]
        if not first_rows:
            out[sec_name] = []
            continue
        all_cols = list(first_rows[0].keys())
        key_cols = [c for c in all_cols if c in KEY_COLUMNS]
        grouped: dict[tuple[str, ...], list[dict[str, str]]] = {}
        key_order: list[tuple[str, ...]] = []
        for run_secs in per_run:
            for row in run_secs.get(sec_name, []):
                key = tuple(row.get(c, "") for c in key_cols)
                if key not in grouped:
                    grouped[key] = []
                    key_order.append(key)
                grouped[key].append(row)

        agg_rows: list[dict[str, str]] = []
        for key in key_order:
            group = grouped[key]
            agg = dict(group[0])
            for col in all_cols:
                vals = [r.get(col, "") for r in group]
                if col in INVARIANT_BOOL_COLUMNS and len(set(vals)) > 1:
                    raise typer.BadParameter(
                        f"{stem}/{sec_name} key={key} inconsistent {col} across runs: {vals}"
                    )
                if col in TIME_COLUMNS:
                    ms_vals = [parse_time_ms(v) for v in vals]
                    if all(math.isfinite(v) for v in ms_vals):
                        unit_hint = "us" if "us" in vals[0] else "ms"
                        agg[col] = format_time_with_spread(ms_vals, unit_hint)
                    else:
                        plain_vals = [parse_plain_float(v) for v in vals]
                        if all(math.isfinite(v) for v in plain_vals):
                            med = statistics.median(plain_vals)
                            half = 0.5 * (max(plain_vals) - min(plain_vals))
                            agg[col] = f"{med:.2f} (±{half:.2f})"
                elif col == "Elem/s":
                    gops = [parse_rate_gops(v) for v in vals]
                    if all(math.isfinite(v) for v in gops):
                        med = statistics.median(gops)
                        half = 0.5 * (max(gops) - min(gops))
                        agg[col] = f"{med:.1f} G (±{half:.1f})"
                elif col == "Speedup":
                    nums = [parse_plain_float(v) for v in vals]
                    if all(math.isfinite(v) for v in nums):
                        med = statistics.median(nums)
                        half = 0.5 * (max(nums) - min(nums))
                        agg[col] = f"{med:.2f}x (±{half:.2f})"
            agg_rows.append(agg)
        out[sec_name] = agg_rows
    return out, len(paths)


def format_gops_cell(raw: str, n_runs: int) -> str:
    if n_runs > 1 and "(±" in raw:
        m = re.match(r"([0-9.]+)\s*G\s*\(±([0-9.]+)\)", raw.strip())
        if m:
            return f"{float(m.group(1)):.0f} (±{float(m.group(2)):.0f})"
    val = parse_rate_gops(raw)
    return f"{val:.0f}" if math.isfinite(val) else "-"


def emit_table(
    console: Console,
    title: str,
    columns: list[tuple[str, str]],
    rows: list[list[str]],
    markdown: bool,
) -> None:
    if not rows:
        return
    if markdown:
        typer.echo(f"### {title}\n")
        typer.echo("| " + " | ".join(col for col, _ in columns) + " |")
        typer.echo(
            "| "
            + " | ".join("---:" if align == "right" else "---" for _, align in columns)
            + " |"
        )
        for row in rows:
            typer.echo("| " + " | ".join(row) + " |")
        typer.echo("")
        return

    table = Table(title=title)
    for col, align in columns:
        table.add_column(col, justify="right" if align == "right" else "left")
    for row in rows:
        table.add_row(*row)
    console.print(table)


def fmt_code(text: str, markdown: bool) -> str:
    return f"`{text}`" if markdown else text


def run_suffix(n_runs: int) -> str:
    return f", median ± half-range over {n_runs} runs" if n_runs > 1 else ""


def main(
    results_dir: Annotated[
        Path,
        typer.Argument(
            exists=True,
            file_okay=False,
            help="Directory with saved benchmark logs, e.g. benchmarks/results/rtx_5090.",
        ),
    ],
    markdown: Annotated[
        bool,
        typer.Option(
            "--markdown/--rich",
            help="Emit raw Markdown tables or Rich terminal tables.",
        ),
    ] = True,
) -> None:
    console = Console()

    # 1) DGEMM (N=4096, Demmel 2b/2c at N=1024, and B3 sweep)
    dgemm_secs, dgemm_runs = load_sections(results_dir, "bench_dgemm")
    if dgemm_secs:
        all_rows = dgemm_secs.get("bench_dgemm", [])
        has_fb = any("FallbackCells" in row for row in all_rows)
        cols_4096 = [
            ("Method", "left"),
            ("Dist", "left"),
            ("GPU Time", "right"),
            ("ExactMatch", "left"),
            ("ExactULP", "right"),
            ("ExactFrobErr", "right"),
            ("GradeARatio", "right"),
            ("KOrderExact", "left"),
        ]
        if has_fb:
            cols_4096.append(("FallbackCells", "right"))
        rows_4096 = [
            [
                fmt_code(row.get("Method", ""), markdown),
                row.get("Dist", ""),
                row.get("GPU Time", ""),
                row.get("ExactMatch", ""),
                row.get("ExactULP", ""),
                row.get("ExactFrobErr", ""),
                row.get("GradeARatio", ""),
                row.get("KOrderExact", ""),
            ]
            + ([row.get("FallbackCells", "-")] if has_fb else [])
            for row in all_rows
            if row.get("N") == "4096"
        ]
        emit_table(
            console,
            f"DGEMM (N = 4096, from bench_dgemm{run_suffix(dgemm_runs)})",
            cols_4096,
            rows_4096,
            markdown,
        )
        cols_demmel = [
            ("Method", "left"),
            ("Dist", "left"),
            ("GPU Time", "right"),
            ("ExactMatch", "left"),
            ("ExactULP", "right"),
            ("GradeARatio", "right"),
        ]
        if has_fb:
            cols_demmel.append(("FallbackCells", "right"))
        rows_demmel = [
            [
                fmt_code(row.get("Method", ""), markdown),
                row.get("Dist", ""),
                row.get("GPU Time", ""),
                row.get("ExactMatch", ""),
                row.get("ExactULP", ""),
                row.get("GradeARatio", ""),
            ]
            + ([row.get("FallbackCells", "-")] if has_fb else [])
            for row in all_rows
            if row.get("N") == "1024" and row.get("Dist") in ("Demmel_2b", "Demmel_2c")
        ]
        emit_table(
            console,
            f"DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm{run_suffix(dgemm_runs)})",
            cols_demmel,
            rows_demmel,
            markdown,
        )
        sweep_rows = dgemm_secs.get("bench_dgemm_sweep", [])
        if sweep_rows:
            emit_table(
                console,
                f"DGEMM outlier/band/K sweep (from bench_dgemm{run_suffix(dgemm_runs)})",
                [
                    ("Case", "left"),
                    ("Method", "left"),
                    ("GPU Time", "right"),
                    ("FallbackCells", "right"),
                ],
                [
                    [
                        row.get("Case", ""),
                        fmt_code(row.get("Method", ""), markdown),
                        row.get("GPU Time", ""),
                        row.get("FallbackCells", "-"),
                    ]
                    for row in sweep_rows
                ],
                markdown,
            )

    # 2) IPM stress test
    ipm_secs, ipm_runs = load_sections(results_dir, "bench_ipm")
    if ipm_secs:
        ipm_rows = ipm_secs.get("default", [])
        rows = [
            [
                fmt_code(row.get("Backend", ""), markdown),
                row.get("Status", ""),
                row.get("Iters", ""),
                row.get("PrimalRes", ""),
                row.get("DGEMM ms", ""),
                row.get("Total ms", ""),
                row.get("Speedup", ""),
            ]
            for row in ipm_rows
        ]
        emit_table(
            console,
            f"Synthetic 3-band IPM LP (from bench_ipm{run_suffix(ipm_runs)})",
            [
                ("Backend", "left"),
                ("Status", "left"),
                ("Iters", "right"),
                ("PrimalRes", "right"),
                ("DGEMM ms", "right"),
                ("Total ms", "right"),
                ("Speedup", "right"),
            ],
            rows,
            markdown,
        )

    # 3) Scalar ops and math Narrow/Wide summary + per-op breakdown
    ops_secs, ops_runs = load_sections(results_dir, "bench_ops")
    if ops_secs:
        ops_map: dict[str, dict[str, str]] = {}
        for sec_name, op_label in [
            ("bench_add", "add"),
            ("bench_mul", "mul"),
            ("bench_fma", "fma"),
        ]:
            for row in ops_secs.get(sec_name, []):
                method_name = row.get("Method", "")
                ops_map.setdefault(method_name, {})[op_label] = format_gops_cell(
                    row.get("Elem/s", ""), ops_runs
                )
        for row in ops_secs.get("bench_div_sqrt", []):
            method_name = row.get("Method", "")
            op_label = row.get("Op", "")
            ops_map.setdefault(method_name, {})[op_label] = format_gops_cell(
                row.get("Elem/s", ""), ops_runs
            )
        rows = [
            [fmt_code(method_name, markdown)]
            + [
                vals.get(op_key, "-")
                for op_key in ("add", "mul", "fma", "div", "sqrt", "rsqrt")
            ]
            for method_name, vals in ops_map.items()
        ]
        emit_table(
            console,
            f"Scalar ops (Gop/s, from bench_ops{run_suffix(ops_runs)})",
            [
                ("Method", "left"),
                (fmt_code("add", markdown), "right"),
                (fmt_code("mul", markdown), "right"),
                (fmt_code("fma", markdown), "right"),
                (fmt_code("div", markdown), "right"),
                (fmt_code("sqrt", markdown), "right"),
                (fmt_code("rsqrt", markdown), "right"),
            ],
            rows,
            markdown,
        )

        math_rows = ops_secs.get("bench_math", [])
        if math_rows:
            times: dict[tuple[str, str, str], float] = {}
            time_strs: dict[tuple[str, str, str], str] = {}
            slowpaths: dict[tuple[str, str, str], str] = {}
            domains: set[str] = set()
            ops: list[str] = []
            for row in math_rows:
                op_name = row.get("Op", "")
                domain = row.get("Domain", "Narrow")
                method_name = row.get("Method", "")
                times[(op_name, domain, method_name)] = parse_time_ms(
                    row.get("GPU Time", "")
                )
                time_strs[(op_name, domain, method_name)] = row.get("GPU Time", "")
                if "SlowPath" in row:
                    slowpaths[(op_name, domain, method_name)] = row.get("SlowPath", "-")
                domains.add(domain)
                if op_name and op_name not in ops:
                    ops.append(op_name)
            expected_methods = {
                "Native_FP64",
                "uFP64_Exact",
                "uFP64_Exact_Native",
                "uFP64_Fast",
            }
            seen_methods = {row.get("Method", "") for row in math_rows}
            unknown_methods = sorted(seen_methods - expected_methods)
            missing_methods = sorted(expected_methods - seen_methods)
            if unknown_methods or missing_methods:
                raise typer.BadParameter(
                    f"bench_math method mismatch: unknown={unknown_methods}, missing={missing_methods}"
                )
            summary_rows: list[list[str]] = []
            for domain in sorted(domains):
                for method_name in ("uFP64_Exact", "uFP64_Exact_Native", "uFP64_Fast"):
                    ratios: list[tuple[float, str]] = []
                    for op_name in ops:
                        nat = times.get((op_name, domain, "Native_FP64"), float("nan"))
                        cur = times.get((op_name, domain, method_name), float("nan"))
                        if math.isfinite(nat) and math.isfinite(cur) and cur > 0.0:
                            ratios.append((nat / cur, op_name))
                    if ratios:
                        min_r, min_op = min(ratios)
                        max_r, max_op = max(ratios)
                        summary_rows.append(
                            [
                                domain,
                                fmt_code(method_name, markdown),
                                str(len(ratios)),
                                f"{min_r:.2f}x ({min_op})",
                                f"{max_r:.2f}x ({max_op})",
                            ]
                        )
            emit_table(
                console,
                f"Transcendentals vs Native_FP64 (from bench_ops{run_suffix(ops_runs)})",
                [
                    ("Domain", "left"),
                    ("Method", "left"),
                    ("Ops", "right"),
                    ("Min Speedup", "right"),
                    ("Max Speedup", "right"),
                ],
                summary_rows,
                markdown,
            )

            has_slowpath = bool(slowpaths)
            per_op_rows: list[list[str]] = []
            for domain in sorted(domains):
                for op_name in ops:
                    nat = times.get((op_name, domain, "Native_FP64"), float("nan"))
                    cur = times.get((op_name, domain, "uFP64_Exact"), float("nan"))
                    sp = (
                        f"{nat / cur:.2f}x"
                        if (math.isfinite(nat) and math.isfinite(cur) and cur > 0.0)
                        else "-"
                    )
                    row_out = [
                        domain,
                        fmt_code(op_name, markdown),
                        time_strs.get((op_name, domain, "Native_FP64"), "-"),
                        time_strs.get((op_name, domain, "uFP64_Exact"), "-"),
                        sp,
                    ]
                    if has_slowpath:
                        row_out.append(
                            slowpaths.get((op_name, domain, "uFP64_Exact"), "-")
                        )
                    per_op_rows.append(row_out)
            per_op_cols = [
                ("Domain", "left"),
                ("Op", "left"),
                ("Native_FP64", "right"),
                ("uFP64_Exact", "right"),
                ("Speedup", "right"),
            ]
            if has_slowpath:
                per_op_cols.append(("SlowPath", "right"))
            emit_table(
                console,
                f"Transcendentals per-op (uFP64_Exact vs Native_FP64{run_suffix(ops_runs)})",
                per_op_cols,
                per_op_rows,
                markdown,
            )

    # 4) GPU applications summary
    app_files: list[tuple[str, str, str]] = [
        ("miniMD", "bench_minimd", "bench_minimd"),
        ("NPB EP", "bench_npb_ep", "bench_npb_ep"),
        ("Burrau ODE", "bench_chaotic_ode", "bench_chaotic_ode"),
        ("Stiff ODE", "bench_stiff_ode", "bench_stiff_ode"),
    ]
    for label, stem, sec_name in app_files:
        secs, n_runs = load_sections(results_dir, stem)
        sec_rows = secs.get(sec_name, [])
        if not sec_rows:
            continue
        cols = list(sec_rows[0].keys())
        keep = [
            col
            for col in (
                "Workload",
                "Problem",
                "Class",
                "Case",
                "Cells",
                "Method",
                "GPU Time",
                "Max Tol Err",
                "Native Share",
                "Pos RMSD",
                "Sum Err",
                "Bit-Exact",
                "Exact",
                "Verdict",
            )
            if col in cols
        ]
        rows = [[row.get(col, "") for col in keep] for row in sec_rows]
        emit_table(
            console,
            f"{label} (from {stem}{run_suffix(n_runs)})",
            [
                (
                    col,
                    "right"
                    if col
                    in (
                        "GPU Time",
                        "Cells",
                        "Max Tol Err",
                        "Native Share",
                        "Pos RMSD",
                        "Sum Err",
                    )
                    else "left",
                )
                for col in keep
            ],
            rows,
            markdown,
        )

    # 5) orient2d NearCollinear & WideNearCollinear
    o2d_secs, o2d_runs = load_sections(results_dir, "bench_orient2d")
    if o2d_secs:
        rows = [
            [
                row.get("Input", ""),
                row.get("TwoSum", ""),
                fmt_code(row.get("Method", ""), markdown),
                row.get("GPU Time", ""),
                row.get("Wrong Signs", ""),
                row.get("Verdict", ""),
            ]
            for row in o2d_secs.get("bench_orient2d", [])
            if row.get("Input") in ("NearCollinear", "WideNearCollinear")
        ]
        emit_table(
            console,
            f"orient2d (from bench_orient2d{run_suffix(o2d_runs)})",
            [
                ("Input", "left"),
                ("TwoSum", "left"),
                ("Method", "left"),
                ("GPU Time", "right"),
                ("Wrong Signs", "right"),
                ("Verdict", "left"),
            ],
            rows,
            markdown,
        )

    # 6) Workloads
    wl_secs, wl_runs = load_sections(results_dir, "bench_workloads")
    if wl_secs:
        for sec_name, sec_rows in wl_secs.items():
            if not sec_rows:
                continue
            cols = list(sec_rows[0].keys())
            keep = [
                col
                for col in (
                    "Input",
                    "Dist",
                    "Method",
                    "GPU Time",
                    "Max Rel Err",
                    "Max Hybrid Err",
                    "Max ULP",
                    "Verdict",
                )
                if col in cols
            ]
            if not keep:
                continue
            rows = [[row.get(col, "") for col in keep] for row in sec_rows]
            emit_table(
                console,
                f"Workloads {sec_name} (from bench_workloads{run_suffix(wl_runs)})",
                [
                    (
                        col,
                        "right"
                        if col
                        in ("GPU Time", "Max Rel Err", "Max Hybrid Err", "Max ULP")
                        else "left",
                    )
                    for col in keep
                ],
                rows,
                markdown,
            )

    # 7) CCCL library mode
    cccl_secs, cccl_runs = load_sections(results_dir, "bench_cccl_lib")
    if cccl_secs:
        for sec_name, sec_rows in cccl_secs.items():
            if not sec_rows:
                continue
            cols = list(sec_rows[0].keys())
            keep = [
                col
                for col in (
                    "Op",
                    "Workload",
                    "Class",
                    "Problem",
                    "Cells",
                    "Input",
                    "TwoSum",
                    "GPU Time",
                    "Elem/s",
                    "Wrong Signs",
                    "Verdict",
                )
                if col in cols
            ]
            if not keep:
                continue
            rows = [[row.get(col, "") for col in keep] for row in sec_rows]
            emit_table(
                console,
                f"CCCL lib {sec_name} (from bench_cccl_lib{run_suffix(cccl_runs)})",
                [
                    (
                        col,
                        "right"
                        if col in ("GPU Time", "Elem/s", "Cells", "Wrong Signs")
                        else "left",
                    )
                    for col in keep
                ],
                rows,
                markdown,
            )

    # 8) Data-layout, pack/unpack & register-pressure ablation
    abl_secs, abl_runs = load_sections(results_dir, "bench_ablation")
    if abl_secs:
        for sec_name, sec_rows in abl_secs.items():
            if not sec_rows:
                continue
            cols = list(sec_rows[0].keys())
            group_cols = [c for c in ("Workload", "Problem") if c in cols]
            ufp64_ms: dict[tuple[str, ...], float] = {}
            for row in sec_rows:
                if row.get("Method", "").strip("`") == "uFP64":
                    gkey = tuple(row.get(c, "") for c in group_cols)
                    ufp64_ms[gkey] = parse_time_ms(row.get("GPU Time", ""))
            keep = [
                col
                for col in (
                    "Workload",
                    "Problem",
                    "Method",
                    "GPU Time",
                    "Exact",
                    "Sum Err",
                    "Wrong",
                    "Bit-Exact",
                )
                if col in cols
            ]
            if not keep:
                continue
            rows = []
            for row in sec_rows:
                gkey = tuple(row.get(c, "") for c in group_cols)
                base = ufp64_ms.get(gkey, float("nan"))
                cur = parse_time_ms(row.get("GPU Time", ""))
                ratio = (
                    f"{cur / base:.2f}x"
                    if math.isfinite(base) and math.isfinite(cur) and base > 0.0
                    else "-"
                )
                out_row = [
                    fmt_code(row.get(col, ""), markdown)
                    if col == "Method"
                    else row.get(col, "")
                    for col in keep
                ]
                out_row.insert(keep.index("GPU Time") + 1, ratio)
                rows.append(out_row)
            col_specs = [
                (
                    col,
                    "right"
                    if col in ("GPU Time", "Exact", "Sum Err", "Wrong")
                    else "left",
                )
                for col in keep
            ]
            col_specs.insert(keep.index("GPU Time") + 1, ("vs uFP64", "right"))
            emit_table(
                console,
                f"Ablation {sec_name} (from bench_ablation{run_suffix(abl_runs)})",
                col_specs,
                rows,
                markdown,
            )

    res_path = results_dir / "ablation_resources.md"
    if res_path.is_file():
        res_secs = parse_markdown_tables(res_path)
        res_rows = next(iter(res_secs.values()), [])
        if res_rows:
            cols = list(res_rows[0].keys())
            right_cols = {
                "Block",
                "Regs",
                "Stack (B)",
                "Local (B)",
                "SMEM (B)",
                "CMEM[0] (B)",
                "SASS Insn",
                "FP64 Opc",
                "Theo Occ (warps)",
            }
            emit_table(
                console,
                "Ablation kernel resources (from ablation_resources.md)",
                [(c, "right" if c in right_cols else "left") for c in cols],
                [
                    [
                        fmt_code(r.get(c, ""), markdown)
                        if c == "Policy"
                        else r.get(c, "")
                        for c in cols
                    ]
                    for r in res_rows
                ],
                markdown,
            )

    # 9) Sound neural network verification (DeepPoly / GPUPoly back-substitution)
    nnv_secs, nnv_runs = load_sections(results_dir, "bench_nn_verify")
    nnv_rows = nnv_secs.get("bench_nn_verify", [])
    if nnv_rows:
        cols = list(nnv_rows[0].keys())
        group_cols = [
            c for c in ("Workload", "Width", "Queries", "Scenario") if c in cols
        ]
        gpupoly_ms: dict[tuple[str, ...], float] = {}
        rump_ms: dict[tuple[str, ...], float] = {}
        unsound_ms: dict[tuple[str, ...], float] = {}
        for row in nnv_rows:
            gkey = tuple(row.get(c, "") for c in group_cols)
            ms = parse_time_ms(row.get("GPU Time", ""))
            if row.get("Method") == "GPUPoly_Scalar_FP64":
                gpupoly_ms[gkey] = ms
            elif row.get("Method") == "Rump_cuBLAS_FP64":
                rump_ms[gkey] = ms
            elif row.get("Method") == "cuBLAS_FP64_Unsound":
                unsound_ms[gkey] = ms
        keep = [
            c
            for c in (
                "Workload",
                "Width",
                "Queries",
                "Scenario",
                "Method",
                "GPU Time",
                "Verified",
                "FalseVerif",
                "SoundViol",
                "MeanGap",
            )
            if c in cols
        ]

        def fmt_sp(
            ref: dict[tuple[str, ...], float],
            key: tuple[str, ...],
            cur_ms: float,
        ) -> str:
            if (
                key in ref
                and math.isfinite(ref[key])
                and math.isfinite(cur_ms)
                and cur_ms > 0.0
            ):
                return f"{ref[key] / cur_ms:.2f}x"
            return "-"

        def fmt_ver(row: dict[str, str]) -> str:
            v_str = row.get("Verified", "")
            t_str = row.get("Total", "")
            if v_str and t_str:
                try:
                    v_i = int(float(v_str))
                    t_i = int(float(t_str))
                    if t_i > 0:
                        return f"{v_i}/{t_i} ({100.0 * v_i / t_i:.1f}%)"
                except ValueError:
                    pass
            return v_str

        out_rows: list[list[str]] = []
        for row in nnv_rows:
            gkey = tuple(row.get(c, "") for c in group_cols)
            cur = parse_time_ms(row.get("GPU Time", ""))
            out_row = [
                fmt_code(row.get(c, ""), markdown)
                if c == "Method"
                else (fmt_ver(row) if c == "Verified" else row.get(c, ""))
                for c in keep
            ]
            t_idx = keep.index("GPU Time") + 1
            out_row.insert(t_idx, fmt_sp(gpupoly_ms, gkey, cur))
            out_row.insert(t_idx + 1, fmt_sp(rump_ms, gkey, cur))
            out_row.insert(t_idx + 2, fmt_sp(unsound_ms, gkey, cur))
            out_rows.append(out_row)
        right_cols = {
            "Width",
            "Queries",
            "GPU Time",
            "Verified",
            "FalseVerif",
            "SoundViol",
            "MeanGap",
        }
        col_specs = [(c, "right" if c in right_cols else "left") for c in keep]
        t_idx = keep.index("GPU Time") + 1
        col_specs.insert(t_idx, ("vs GPUPoly", "right"))
        col_specs.insert(t_idx + 1, ("vs Rump", "right"))
        col_specs.insert(t_idx + 2, ("vs Unsound", "right"))
        emit_table(
            console,
            f"Sound Neural Network Verification (from bench_nn_verify{run_suffix(nnv_runs)})",
            col_specs,
            out_rows,
            markdown,
        )


if __name__ == "__main__":
    typer.run(main)
