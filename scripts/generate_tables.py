#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer", "rich"]
# ///
"""Generate README performance tables directly from saved benchmark Markdown logs.

Parses NVBench markdown outputs (bench_dgemm.md, bench_ops.md, bench_minimd.md,
bench_npb_ep.md, bench_chaotic_ode.md, bench_stiff_ode.md, bench_orient2d.md,
bench_workloads.md) and bench_ipm.md, rendering Markdown or Rich terminal tables.
"""

import re
from pathlib import Path
from typing import Annotated

import typer
from rich.console import Console
from rich.table import Table


def parse_markdown_tables(path: Path) -> dict[str, list[dict[str, str]]]:
    """Return {section_name: [row_dict, ...]} for Markdown tables in path."""
    sections: dict[str, list[dict[str, str]]] = {}
    current_section = "default"
    headers: list[str] = []
    for raw in path.read_text().splitlines():
        line = raw.strip()
        if line.startswith("## "):
            current_section = line[3:].strip()
            headers = []
            continue
        if not line.startswith("|"):
            headers = []
            continue
        inner = line[1:-1] if line.endswith("|") else line[1:]
        cells = [cell.strip() for cell in inner.split("|")]
        if not headers:
            headers = cells
            sections.setdefault(current_section, [])
            continue
        if all(re.fullmatch(r"[-: ]*", cell) for cell in cells):
            continue
        if len(cells) >= len(headers):
            row = {headers[i]: cells[i] for i in range(len(headers))}
            sections[current_section].append(row)
    return sections


def parse_rate_gops(val: str) -> float:
    match = re.match(r"([0-9.eE+-]+)\s*([TGMk]?)", val.strip())
    if not match:
        return float("nan")
    num = float(match.group(1))
    unit = match.group(2)
    mult = {"T": 1000.0, "G": 1.0, "M": 1e-3, "k": 1e-6, "": 1e-9}[unit]
    return num * mult


def parse_time_ms(val: str) -> float:
    match = re.match(r"([0-9.eE+-]+)\s*(ms|us|ns|s)", val.strip())
    if not match:
        return float("nan")
    num = float(match.group(1))
    unit = match.group(2)
    mult = {"s": 1000.0, "ms": 1.0, "us": 1e-3, "ns": 1e-6}[unit]
    return num * mult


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

    # 1) DGEMM (N=4096 and Demmel 2b/2c at N=1024)
    dgemm_path = results_dir / "bench_dgemm.md"
    if dgemm_path.exists():
        all_rows = parse_markdown_tables(dgemm_path).get("bench_dgemm", [])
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
            for row in all_rows
            if row.get("N") == "4096"
        ]
        emit_table(
            console,
            "DGEMM (N = 4096, from bench_dgemm.md)",
            [
                ("Method", "left"),
                ("Dist", "left"),
                ("GPU Time", "right"),
                ("ExactMatch", "left"),
                ("ExactULP", "right"),
                ("ExactFrobErr", "right"),
                ("GradeARatio", "right"),
                ("KOrderExact", "left"),
            ],
            rows_4096,
            markdown,
        )
        rows_demmel = [
            [
                fmt_code(row.get("Method", ""), markdown),
                row.get("Dist", ""),
                row.get("GPU Time", ""),
                row.get("ExactMatch", ""),
                row.get("ExactULP", ""),
                row.get("GradeARatio", ""),
            ]
            for row in all_rows
            if row.get("N") == "1024" and row.get("Dist") in ("Demmel_2b", "Demmel_2c")
        ]
        emit_table(
            console,
            "DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm.md)",
            [
                ("Method", "left"),
                ("Dist", "left"),
                ("GPU Time", "right"),
                ("ExactMatch", "left"),
                ("ExactULP", "right"),
                ("GradeARatio", "right"),
            ],
            rows_demmel,
            markdown,
        )

    # 2) IPM stress test
    ipm_path = results_dir / "bench_ipm.md"
    if ipm_path.exists():
        ipm_rows = parse_markdown_tables(ipm_path).get("default", [])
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
            "Synthetic 3-band IPM LP (from bench_ipm.md)",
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

    # 3) Scalar ops and math Narrow/Wide summary
    ops_path = results_dir / "bench_ops.md"
    if ops_path.exists():
        secs = parse_markdown_tables(ops_path)
        ops_map: dict[str, dict[str, str]] = {}
        for sec_name, op_label in [
            ("bench_add", "add"),
            ("bench_mul", "mul"),
            ("bench_fma", "fma"),
        ]:
            for row in secs.get(sec_name, []):
                method_name = row.get("Method", "")
                ops_map.setdefault(method_name, {})[op_label] = (
                    f"{parse_rate_gops(row.get('Elem/s', '')):.0f}"
                )
        for row in secs.get("bench_div_sqrt", []):
            method_name = row.get("Method", "")
            op_label = row.get("Op", "")
            ops_map.setdefault(method_name, {})[op_label] = (
                f"{parse_rate_gops(row.get('Elem/s', '')):.0f}"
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
            "Scalar ops (Gop/s, from bench_ops.md)",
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

        math_rows = secs.get("bench_math", [])
        if math_rows:
            times: dict[tuple[str, str, str], float] = {}
            domains: set[str] = set()
            ops: list[str] = []
            for row in math_rows:
                op_name = row.get("Op", "")
                domain = row.get("Domain", "Narrow")
                method_name = row.get("Method", "")
                times[(op_name, domain, method_name)] = parse_time_ms(
                    row.get("GPU Time", "")
                )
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
                        if nat == nat and cur == cur and cur > 0.0:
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
                "Transcendentals vs Native_FP64 (from bench_ops.md)",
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

    # 4) GPU applications summary
    app_files: list[tuple[str, Path, str]] = [
        ("miniMD", results_dir / "bench_minimd.md", "bench_minimd"),
        ("NPB EP", results_dir / "bench_npb_ep.md", "bench_npb_ep"),
        ("Burrau ODE", results_dir / "bench_chaotic_ode.md", "bench_chaotic_ode"),
        ("Stiff ODE", results_dir / "bench_stiff_ode.md", "bench_stiff_ode"),
    ]
    for label, path, sec_name in app_files:
        if not path.exists():
            continue
        sec_rows = parse_markdown_tables(path).get(sec_name, [])
        if not sec_rows:
            continue
        cols = list(sec_rows[0].keys())
        keep = [
            col
            for col in (
                "Problem",
                "Case",
                "Cells",
                "Method",
                "GPU Time",
                "Max Tol Err",
                "Native Share",
                "PosRMSD",
                "Exact",
                "Verdict",
            )
            if col in cols
        ]
        rows = [[row.get(col, "") for col in keep] for row in sec_rows]
        emit_table(
            console,
            f"{label} (from {path.name})",
            [
                (
                    col,
                    "right"
                    if col
                    in ("GPU Time", "Cells", "Max Tol Err", "Native Share", "PosRMSD")
                    else "left",
                )
                for col in keep
            ],
            rows,
            markdown,
        )

    # 5) orient2d NearCollinear & WideNearCollinear
    o2d_path = results_dir / "bench_orient2d.md"
    if o2d_path.exists():
        secs = parse_markdown_tables(o2d_path)
        rows = [
            [
                row.get("Input", ""),
                row.get("TwoSum", ""),
                fmt_code(row.get("Method", ""), markdown),
                row.get("GPU Time", ""),
                row.get("Wrong Signs", ""),
                row.get("Verdict", ""),
            ]
            for row in secs.get("bench_orient2d", [])
            if row.get("Input") in ("NearCollinear", "WideNearCollinear")
        ]
        emit_table(
            console,
            "orient2d (from bench_orient2d.md)",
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
    wl_path = results_dir / "bench_workloads.md"
    if wl_path.exists():
        secs = parse_markdown_tables(wl_path)
        for sec_name, sec_rows in secs.items():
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
                f"Workloads {sec_name} (from bench_workloads.md)",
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


if __name__ == "__main__":
    typer.run(main)
