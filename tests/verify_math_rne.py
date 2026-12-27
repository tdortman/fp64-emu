#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["mpmath"]
# ///
"""Verify all 33 public ufp64 math functions (36 entry points) for 0-ULP IEEE-754 RNE against mpmath
and verify Tier 1 fast-path hit rate (>99.8%) on GPU."""

from __future__ import annotations

import math
import random
import struct
import subprocess
import sys
from pathlib import Path

import mpmath as mp

FUNCS = [
    (0, "exp", 1), (1, "exp2", 1), (2, "expm1", 1), (3, "log", 1),
    (4, "log2", 1), (5, "log10", 1), (6, "log1p", 1), (7, "pow", 2),
    (8, "sin", 1), (9, "cos", 1), (10, "tan", 1), (11, "sinpi", 1),
    (12, "cospi", 1), (13, "atan", 1), (14, "atan2", 2), (15, "asin", 1),
    (16, "acos", 1), (17, "hypot", 2), (18, "cbrt", 1), (19, "sinh", 1),
    (20, "cosh", 1), (21, "tanh", 1), (22, "asinh", 1), (23, "acosh", 1),
    (24, "atanh", 1), (25, "erf", 1), (26, "erfc", 1), (27, "normcdf", 1),
    (28, "erfinv", 1), (29, "erfcinv", 1), (30, "lgamma", 1), (31, "tgamma", 1),
    (32, "sincos_s", 1), (33, "sincos_c", 1), (34, "sincospi_s", 1), (35, "sincospi_c", 1),
]

NAN_BITS = 0x7FF8000000000000
PINF_BITS = 0x7FF0000000000000
NINF_BITS = 0xFFF0000000000000
PZERO_BITS = 0x0000000000000000
NZERO_BITS = 0x8000000000000000


def f64_to_u64(x: float) -> int:
    return struct.unpack(">Q", struct.pack(">d", x))[0]


def u64_to_f64(u: int) -> float:
    return struct.unpack(">d", struct.pack(">Q", u))[0]


def is_nan_bits(u: int) -> bool:
    return ((u & 0x7FF0000000000000) == 0x7FF0000000000000) and ((u & 0xFFFFFFFFFFFFF) != 0)


def mp_to_f64_bits_rne(v: mp.mpf, neg_zero: bool = False) -> int:
    if mp.isnan(v):
        return NAN_BITS
    if mp.isinf(v):
        return NINF_BITS if v < 0 else PINF_BITS
    if v == 0:
        return NZERO_BITS if neg_zero else PZERO_BITS
    neg = v < 0
    a = abs(v)
    e = int(mp.floor(mp.log(a, 2)))
    if e > 1023:
        return NINF_BITS if neg else PINF_BITS
    if e < -1075:
        return NZERO_BITS if neg else PZERO_BITS
    if e >= -1022:
        scaled = a * mp.mpf(2) ** (52 - e)
        fl = int(mp.floor(scaled))
        rem = scaled - fl
        if rem > mp.mpf("0.5") or (rem == mp.mpf("0.5") and (fl & 1)):
            fl += 1
        if fl == (1 << 53):
            fl >>= 1
            e += 1
        if e > 1023:
            return NINF_BITS if neg else PINF_BITS
        bits = ((e + 1023) << 52) | (fl & ((1 << 52) - 1))
    else:
        scaled = a * mp.mpf(2) ** 1074
        fl = int(mp.floor(scaled))
        rem = scaled - fl
        if rem > mp.mpf("0.5") or (rem == mp.mpf("0.5") and (fl & 1)):
            fl += 1
        bits = fl
    return ((1 << 63) if neg else 0) | bits


def oracle_bits(name: str, bx: int, by: int) -> int:
    x = u64_to_f64(bx)
    y = u64_to_f64(by)
    nx = (bx >> 63) != 0
    ny = (by >> 63) != 0
    if is_nan_bits(bx) or (name in ("pow", "atan2", "hypot") and is_nan_bits(by)):
        if name == "pow":
            if y == 0.0:
                return f64_to_u64(1.0)
            if x == 1.0 and not nx:
                return f64_to_u64(1.0)
        if name == "hypot" and (math.isinf(x) or math.isinf(y)):
            return PINF_BITS
        return NAN_BITS

    # Handle exact IEEE special values
    if name in ("exp", "exp2"):
        if math.isinf(x):
            return PZERO_BITS if nx else PINF_BITS
        if x == 0.0:
            return f64_to_u64(1.0)
    elif name == "expm1":
        if math.isinf(x):
            return f64_to_u64(-1.0) if nx else PINF_BITS
        if x == 0.0:
            return bx
    elif name in ("log", "log2", "log10"):
        if x == 0.0:
            return NINF_BITS
        if nx:
            return NAN_BITS
        if math.isinf(x):
            return PINF_BITS
        if x == 1.0:
            return PZERO_BITS
    elif name == "log1p":
        if x == -1.0:
            return NINF_BITS
        if x < -1.0:
            return NAN_BITS
        if math.isinf(x) or x == 0.0:
            return bx
    elif name in ("sin", "cos", "tan", "sincos_s", "sincos_c"):
        if math.isinf(x):
            return NAN_BITS
        if x == 0.0:
            return f64_to_u64(1.0) if name in ("cos", "sincos_c") else bx
    elif name in ("sinpi", "cospi", "sincospi_s", "sincospi_c"):
        if math.isinf(x):
            return NAN_BITS
        if x == 0.0:
            return f64_to_u64(1.0) if name in ("cospi", "sincospi_c") else bx
        if x == math.trunc(x):
            if name in ("sinpi", "sincospi_s"):
                return NZERO_BITS if nx else PZERO_BITS
            odd = (int(abs(x)) & 1) == 1
            return f64_to_u64(-1.0 if odd else 1.0)
        if 2.0 * x == math.trunc(2.0 * x):
            if name in ("cospi", "sincospi_c"):
                return PZERO_BITS
            q = int(abs(2.0 * x)) & 3
            s = -1.0 if q == 3 else 1.0
            return f64_to_u64(-s if nx else s)
    elif name == "atan":
        if x == 0.0:
            return bx
        if math.isinf(x):
            with mp.workprec(256):
                return mp_to_f64_bits_rne((-mp.pi if nx else mp.pi) / 2)
    elif name == "atan2":
        if x == 0.0 and y == 0.0:
            if ny:
                with mp.workprec(256):
                    return mp_to_f64_bits_rne(-mp.pi if nx else mp.pi)
            return NZERO_BITS if nx else PZERO_BITS
        if math.isinf(x) or math.isinf(y) or x == 0.0 or y == 0.0:
            return f64_to_u64(math.atan2(x, y))
    elif name in ("asin", "acos"):
        if abs(x) > 1.0:
            return NAN_BITS
        if x == 0.0 and name == "asin":
            return bx
        if x == 1.0 and name == "acos":
            return PZERO_BITS
    elif name == "hypot":
        if math.isinf(x) or math.isinf(y):
            return PINF_BITS
        if x == 0.0 and y == 0.0:
            return PZERO_BITS
    elif name in ("cbrt", "sinh", "tanh", "asinh", "erf"):
        if x == 0.0:
            return bx
        if math.isinf(x):
            if name in ("tanh", "erf"):
                return f64_to_u64(-1.0 if nx else 1.0)
            return bx
    elif name == "cosh":
        if math.isinf(x):
            return PINF_BITS
        if x == 0.0:
            return f64_to_u64(1.0)
    elif name == "acosh":
        if x < 1.0:
            return NAN_BITS
        if x == 1.0:
            return PZERO_BITS
        if math.isinf(x):
            return PINF_BITS
    elif name == "atanh":
        if abs(x) > 1.0:
            return NAN_BITS
        if abs(x) == 1.0:
            return NINF_BITS if nx else PINF_BITS
        if x == 0.0:
            return bx
    elif name == "erfc":
        if math.isinf(x):
            return f64_to_u64(2.0) if nx else PZERO_BITS
        if x == 0.0:
            return f64_to_u64(1.0)
    elif name == "normcdf":
        if math.isinf(x):
            return PZERO_BITS if nx else f64_to_u64(1.0)
    elif name == "erfinv":
        if abs(x) > 1.0:
            return NAN_BITS
        if abs(x) == 1.0:
            return NINF_BITS if nx else PINF_BITS
        if x == 0.0:
            return bx
    elif name == "erfcinv":
        if x < 0.0 or x > 2.0:
            return NAN_BITS
        if x == 0.0:
            return PINF_BITS
        if x == 2.0:
            return NINF_BITS
        if x == 1.0:
            return PZERO_BITS
    elif name == "lgamma":
        if math.isinf(x):
            return PINF_BITS
        if x <= 0.0 and x == math.trunc(x):
            return PINF_BITS
        if x in (1.0, 2.0):
            return PZERO_BITS
    elif name == "tgamma":
        if x == 0.0:
            return NINF_BITS if nx else PINF_BITS
        if math.isinf(x):
            return NAN_BITS if nx else PINF_BITS
        if x < 0.0 and x == math.trunc(x):
            return NAN_BITS
    elif name == "pow":
        if y == 0.0 or (x == 1.0 and not nx):
            return f64_to_u64(1.0)
        if x == 0.0 or math.isinf(x) or math.isinf(y) or (x < 0.0 and y != math.trunc(y)):
            if x < 0.0 and not math.isinf(y) and y != math.trunc(y) and x != 0.0 and not math.isinf(x):
                return NAN_BITS
            try:
                return f64_to_u64(math.pow(x, y))
            except ValueError:
                return NAN_BITS
            except OverflowError:
                return PINF_BITS

    prec = (
        1500
        if (
            (name in ("sin", "cos", "tan", "sincos_s", "sincos_c") and abs(x) > 1e10)
            or (name == "erfcinv" and 0.0 < x < 1e-50)
        )
        else 450
    )
    with mp.workprec(prec):
        mx = mp.mpf(x)
        my = mp.mpf(y)
        if name == "exp":
            v = mp.exp(mx)
        elif name == "exp2":
            v = mp.power(2, mx)
        elif name == "expm1":
            v = mp.expm1(mx)
        elif name == "log":
            v = mp.log(mx)
        elif name == "log2":
            v = mp.log(mx, 2)
        elif name == "log10":
            v = mp.log10(mx)
        elif name == "log1p":
            v = mp.log1p(mx)
        elif name == "pow":
            if x < 0.0:
                odd = (int(abs(y)) & 1) == 1
                v = mp.power(abs(mx), my)
                if odd:
                    v = -v
            else:
                v = mp.power(mx, my)
        elif name in ("sin", "sincos_s"):
            v = mp.sin(mx)
        elif name in ("cos", "sincos_c"):
            v = mp.cos(mx)
        elif name == "tan":
            v = mp.tan(mx)
        elif name in ("sinpi", "sincospi_s"):
            v = mp.sinpi(mx)
        elif name in ("cospi", "sincospi_c"):
            v = mp.cospi(mx)
        elif name == "atan":
            v = mp.atan(mx)
        elif name == "atan2":
            v = mp.atan2(mx, my)
        elif name == "asin":
            v = mp.asin(mx)
        elif name == "acos":
            v = mp.acos(mx)
        elif name == "hypot":
            v = mp.hypot(mx, my)
        elif name == "cbrt":
            v = -mp.cbrt(-mx) if mx < 0 else mp.cbrt(mx)
        elif name == "sinh":
            v = mp.sinh(mx)
        elif name == "cosh":
            v = mp.cosh(mx)
        elif name == "tanh":
            v = mp.tanh(mx)
        elif name == "asinh":
            v = mp.asinh(mx)
        elif name == "acosh":
            v = mp.acosh(mx)
        elif name == "atanh":
            v = mp.atanh(mx)
        elif name == "erf":
            v = mp.erf(mx)
        elif name == "erfc":
            v = mp.erfc(mx)
        elif name == "normcdf":
            v = mp.mpf("0.5") * mp.erfc(-mx / mp.sqrt(2))
        elif name == "erfinv":
            v = mp.erfinv(mx)
        elif name == "erfcinv":
            v = mp.erfinv(mp.mpf(1) - mx)
        elif name == "lgamma":
            v = mp.log(abs(mp.gamma(mx)))
        elif name == "tgamma":
            v = mp.gamma(mx)
        else:
            raise ValueError(name)
        return mp_to_f64_bits_rne(v)


def generate_vectors() -> list[tuple[int, str, int, int]]:
    rng = random.Random(0x20261227)
    vecs: list[tuple[int, str, int, int]] = []

    def add(fid: int, name: str, x: float, y: float = 0.0) -> None:
        vecs.append((fid, name, f64_to_u64(x), f64_to_u64(y)))

    for fid, name, arity in FUNCS:
        # Specials
        for sx in (0.0, -0.0, 1.0, -1.0, 0.5, -0.5, float("inf"), float("-inf"), float("nan")):
            add(fid, name, sx, 1.37 if arity == 2 else 0.0)
        # Domain-specific boundary + random normal coverage (64 samples per function)
        if name in ("exp", "expm1"):
            for x in (709.78, -745.0, -708.4, 56.0, 44.0, 1e-16, -1e-16, 2**-54):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-20.0, 20.0))
        elif name == "exp2":
            for x in (1023.9, -1074.0, -1022.5, 0.5, -0.5, 2**-54):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-50.0, 50.0))
        elif name in ("log", "log2", "log10"):
            for x in (2**-1074, 2**-1022, 1.0 + 2**-52, 1.0 - 2**-53, 1e300, 10.0, 100.0):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, 2.0 ** rng.uniform(-50.0, 50.0))
        elif name == "log1p":
            for x in (-1.0 + 2**-52, -0.5, -1e-9, 1e-9, 1e-16, 1e20, 1e-2):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-0.99, 10.0))
        elif name == "pow":
            for x, y in ((3.0, 34.0), (9.0, 17.5), (1.0 + 2**-20, 2**20), (-2.0, 3.0), (2.0, -1074.0)):
                add(fid, name, x, y)
            for _ in range(48):
                add(fid, name, rng.uniform(0.1, 20.0), rng.uniform(-20.0, 20.0))
        elif name in ("sin", "cos", "tan", "sincos_s", "sincos_c"):
            for x in (math.pi, math.pi / 2, 1e6, 2.0**1000, 1e-9, 3.1883182199813547, 9.486828445867253):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-100.0, 100.0))
        elif name in ("sinpi", "cospi", "sincospi_s", "sincospi_c"):
            for x in (0.25, 0.5, 1.5, 2.0, 1e-9, 2.0**52, 2.0**52 + 1.0, 12345.6789):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-20.0, 20.0))
        elif name == "atan":
            for x in (0.4375, 1.0, 2498.941379756346, 1e20, 1e-9):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-10.0, 10.0))
        elif name == "atan2":
            for y, x in ((0.0, -0.0), (-0.0, -0.0), (1e-300, 1e300), (1.0, 1.0), (-2.3, 1.7)):
                add(fid, name, y, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-10.0, 10.0), rng.uniform(-10.0, 10.0))
        elif name in ("asin", "acos"):
            for x in (0.5, -0.5, 1.0 - 2**-53, -1.0 + 2**-53, 1e-9):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-0.9999, 0.9999))
        elif name == "hypot":
            for x, y in ((3e-324, 4e-324), (1e308, 1e308), (1.0, 2**-55)):
                add(fid, name, x, y)
            for _ in range(48):
                add(fid, name, rng.uniform(-1e5, 1e5), rng.uniform(-1e5, 1e5))
        elif name == "cbrt":
            for x in (8.0, -27.0, 2**-1074, 1e300, -1326.7475941437297):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-1e4, 1e4))
        elif name in ("sinh", "cosh", "tanh"):
            for x in (0.01, 0.5, 22.0, 28.0, 710.0, -710.0, 1e-9):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-25.0, 25.0))
        elif name == "asinh":
            for x in (1e-9, 0.05, 1.0, 1e10, 1e100):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-50.0, 50.0))
        elif name == "acosh":
            for x in (1.0 + 2**-52, 1.01, 2.0, 1e10, 1e100):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, 1.0 + 2.0 ** rng.uniform(-20.0, 20.0))
        elif name == "atanh":
            for x in (1e-9, 0.005, 0.5, 1.0 - 2**-53, -0.999):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-0.999, 0.999))
        elif name in ("erf", "erfc"):
            for x in (0.84375, 1.2454594477248189, 1.25, 2.5, 5.92, 6.0, 22.94866201256518, 27.0, -5.0):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-6.0, 26.0))
        elif name == "normcdf":
            for x in (-38.45, -37.0, -8.0, -1.2, 0.0, 1.2, 8.5):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-35.0, 8.0))
        elif name == "erfinv":
            for x in (1e-8, -1e-8, 0.5, 0.75, 0.999999, -0.999999):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-0.999, 0.999))
        elif name == "erfcinv":
            for x in (2**-1074, 1e-100, 0.25, 0.5, 1.5, 1.999):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(1e-6, 1.999))
        elif name == "lgamma":
            for x in (-3.141592653589793, -0.5, 0.5, 1.5, 2.5, 12.0, 100.0):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-20.0, 50.0))
        elif name == "tgamma":
            for x in (-10.970643559927456, -0.5, 0.5, 5.0, 12.0, 171.5):
                add(fid, name, x)
            for _ in range(48):
                add(fid, name, rng.uniform(-20.0, 100.0))

    return vecs


def main() -> int:
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <path/to/verify-math-rne>", file=sys.stderr)
        return 2
    exe = Path(sys.argv[1])

    # 1. Tier 1 fast-path hit-rate check (guards against silent perf regressions into mpf)
    t1 = subprocess.run([str(exe), "--check-tier1"], text=True, capture_output=True)
    if t1.stderr:
        print(t1.stderr.strip())
    if t1.returncode != 0:
        print("FAIL: Tier 1 fast-path miss rate exceeded 0.2% threshold!", file=sys.stderr)
        return 1

    # 2. Full 36-entry-point 0-ULP RNE check against mpmath (Host == GPU == mpmath)
    vecs = generate_vectors()
    stdin_text = "".join(f"{fid} {bx:016x} {by:016x}\n" for fid, _, bx, by in vecs)
    proc = subprocess.run([str(exe)], input=stdin_text, text=True, capture_output=True)
    if proc.stderr:
        print(proc.stderr.strip())
    if proc.returncode != 0:
        print("FAIL: Host != GPU mismatch detected!", file=sys.stderr)
        return 1

    lines = proc.stdout.strip().splitlines()
    if len(lines) != len(vecs):
        print(f"FAIL: Expected {len(vecs)} lines, got {len(lines)}", file=sys.stderr)
        return 1

    mismatches = 0
    for (fid, name, bx, by), line in zip(vecs, lines):
        g_hex, h_hex = line.split()
        g_bits = int(g_hex, 16)
        h_bits = int(h_hex, 16)
        ref_bits = oracle_bits(name, bx, by)
        if is_nan_bits(ref_bits):
            ok = is_nan_bits(g_bits) and is_nan_bits(h_bits)
        else:
            ok = (g_bits == ref_bits) and (h_bits == ref_bits)
        if not ok:
            mismatches += 1
            if mismatches <= 10:
                print(
                    f"MISMATCH {name}(0x{bx:016x}, 0x{by:016x}): "
                    f"gpu=0x{g_bits:016x} host=0x{h_bits:016x} ref=0x{ref_bits:016x}",
                    file=sys.stderr,
                )

    if mismatches == 0:
        print(f"PASS: {len(vecs)}/{len(vecs)} vectors across 36 public ufp64 entry points are 0-ULP RNE (Host == GPU == mpmath).")
        return 0
    print(f"FAIL: {mismatches}/{len(vecs)} mismatches!", file=sys.stderr)
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
