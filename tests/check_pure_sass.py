#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer", "rich"]
# ///
"""Verify that default pure-emulation kernels (ufp64, dgemm_tc) emit zero FP64 SASS instructions."""

import re
import subprocess
from pathlib import Path
from typing import Annotated

import typer
from rich.console import Console
from rich.table import Table

FP64_OP = re.compile(
    r"\b(DADD|DMUL|DFMA|DMNMX|DSET|DSETP|DSQRT|DDIV|"
    r"FRND\.(?:[A-Z0-9_]+\.)*F64|"
    r"MUFU\.(?:RCP64H|RSQ64H)|"
    r"F2F\.(?:[A-Z0-9_]+\.)*F64|F2F\.F64|"
    r"I2F\.(?:[A-Z0-9_]+\.)*F64|"
    r"F2I\.(?:[A-Z0-9_]+\.)*F64)\b"
)

# Functions whose names must have zero FP64 SASS instructions.
PURE_FUNC = re.compile(
    r"(ufp64_modeE0|"  # ufp64 (default pure mode, enum value 0)
    r"dgemm_tc6detail|"  # all dgemm_tc kernels
    r"k_pure_sass_probe|"  # dedicated full public-API SASS probe
    r"pure_mul_fallback|pure_add_fallback|pure_fma_fallback|pure_div_fallback|"
    r"pure_add_sf|pure_fma_sf|fma_exact_int)"
)

# Exclude test harness kernels that evaluate native double reference expressions inline.
EXCLUDE_FUNC = re.compile(
    r"(k_fuzz_ufp64_ops|k_fuzz_ufp64_pure|k_test_ops_and_arith|k_test_ergonomics_ops|"
    r"k_ufp64_adversarial_ops|k_ufp64_closure|ref_)"
)


def audit_binary(path: Path) -> tuple[int, dict[str, list[str]]]:
    proc = subprocess.run(
        ["cuobjdump", "--dump-sass", str(path)],
        check=True,
        capture_output=True,
        text=True,
    )
    checked = 0
    violations: dict[str, list[str]] = {}
    current_func: str | None = None
    current_is_pure = False
    for line in proc.stdout.splitlines():
        match = re.match(r"\s*Function\s*:\s*(\S+)", line)
        if match:
            current_func = match.group(1)
            current_is_pure = bool(PURE_FUNC.search(current_func)) and not bool(
                EXCLUDE_FUNC.search(current_func)
            )
            if current_is_pure:
                checked += 1
            continue
        if current_is_pure and current_func is not None and FP64_OP.search(line):
            violations.setdefault(current_func, []).append(line.strip())
    return checked, violations


def main(
    binaries: Annotated[
        list[Path],
        typer.Argument(
            exists=True,
            dir_okay=False,
            help="Compiled CUDA binaries to audit via cuobjdump.",
        ),
    ],
) -> None:
    console = Console()
    err_console = Console(stderr=True)
    table = Table(title="Pure-Emulation FP64 SASS Audit")
    table.add_column("Binary", style="cyan")
    table.add_column("Pure Functions", justify="right")
    table.add_column("FP64 Violations", justify="right")
    table.add_column("Status")

    total_checked = 0
    all_violations: dict[str, list[str]] = {}
    for binary in binaries:
        checked, violations = audit_binary(binary)
        total_checked += checked
        for func_name, ops in violations.items():
            all_violations[f"{binary}:{func_name}"] = ops
        status = (
            "[green]PASS[/green]" if not violations else "[bold red]FAIL[/bold red]"
        )
        table.add_row(str(binary), str(checked), str(len(violations)), status)

    console.print(table)
    if total_checked == 0:
        err_console.print(
            "[bold red]FAIL:[/bold red] zero pure functions found to audit"
        )
        raise typer.Exit(code=1)
    if all_violations:
        for func_name, ops in all_violations.items():
            err_console.print(
                f"[bold red]FAIL:[/bold red] FP64 SASS in {func_name}: {ops[:5]}"
            )
        raise typer.Exit(code=1)
    console.print(
        f"[bold green]PASS:[/bold green] 0 FP64 SASS instructions across {total_checked} pure functions"
    )


if __name__ == "__main__":
    typer.run(main)
