#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["mpmath", "typer"]
# ///
"""Verify all 50 public ufp64 math entry points for 0-ULP IEEE-754 RNE against an independent
oracle (MPFR when --mpfr-oracle is provided, else mpmath) and verify Tier 1 fast-path acceptance
on GPU."""

from __future__ import annotations

import math
import random
import struct
import subprocess
import sys
from fractions import Fraction
from pathlib import Path
from typing import Annotated, Any

import mpmath as mp
import typer

FUNCS = [
    (0, "exp", 1),
    (1, "exp2", 1),
    (2, "expm1", 1),
    (3, "log", 1),
    (4, "log2", 1),
    (5, "log10", 1),
    (6, "log1p", 1),
    (7, "pow", 2),
    (8, "sin", 1),
    (9, "cos", 1),
    (10, "tan", 1),
    (11, "sinpi", 1),
    (12, "cospi", 1),
    (13, "atan", 1),
    (14, "atan2", 2),
    (15, "asin", 1),
    (16, "acos", 1),
    (17, "hypot", 2),
    (18, "cbrt", 1),
    (19, "sinh", 1),
    (20, "cosh", 1),
    (21, "tanh", 1),
    (22, "asinh", 1),
    (23, "acosh", 1),
    (24, "atanh", 1),
    (25, "erf", 1),
    (26, "erfc", 1),
    (27, "normcdf", 1),
    (28, "erfinv", 1),
    (29, "erfcinv", 1),
    (30, "lgamma", 1),
    (31, "tgamma", 1),
    (32, "sincos_s", 1),
    (33, "sincos_c", 1),
    (34, "sincospi_s", 1),
    (35, "sincospi_c", 1),
    (36, "exp10", 1),
    (37, "rcbrt", 1),
    (38, "erfcx", 1),
    (39, "normcdfinv", 1),
    (40, "rhypot", 2),
    (41, "powi", 2),
    (42, "cyl_bessel_i0", 1),
    (43, "cyl_bessel_i1", 1),
    (44, "j0", 1),
    (45, "j1", 1),
    (46, "y0", 1),
    (47, "y1", 1),
    (48, "jn", 2),
    (49, "yn", 2),
]
FUNC_NAMES = {fid: name for fid, name, _ in FUNCS}

NAN_BITS = 0x7FF8000000000000
PINF_BITS = 0x7FF0000000000000
NINF_BITS = 0xFFF0000000000000
PZERO_BITS = 0x0000000000000000
NZERO_BITS = 0x8000000000000000

# All 27 regression inputs from the second audit (A1 + A2) plus both sides of the exact
# binary64 lgamma overflow boundary (0x7f5754d9278b51a7 finite, 0x7f5754d9278b51a8 +Inf).
AUDIT_REGRESSIONS: list[tuple[int, int, int]] = [
    (2, 0x3F9E4EBB518947EE, 0),
    (3, 0x3FEF48C208107D67, 0),
    (4, 0x3FEF5CC976B4B522, 0),
    (5, 0x3FEF676CF0185C0D, 0),
    (6, 0x3F7F9798803FB4C8, 0),
    (7, 0x3FEFFFF4B9F9EE34, 0xC18F7ACB6183F507),
    (8, 0x4009381FDB8D9EEC, 0),
    (9, 0x3FF858EB79A20B49, 0),
    (10, 0x4009867FE5C2B954, 0),
    (11, 0xC00862666FB5BE20, 0),
    (12, 0x400477ED68781804, 0),
    (13, 0x3F91EF117F638CC0, 0),
    (14, 0x3B58000000000000, 0x7E70000000000000),
    (14, 0xBB58000000000000, 0x7E70000000000000),
    (15, 0x3F922DA49B9F1580, 0),
    (16, 0x3FEFF2EB78E78E10, 0),
    (19, 0xBFAEAE922CF7262A, 0),
    (22, 0x41B00005AC392C8C, 0),
    (23, 0x41B002D415EA4142, 0),
    (24, 0x3F6E10D0F7103CAE, 0),
    (30, 0xC02E000000001AE0, 0),
    (30, 0x7F50000019673572, 0),
    (30, 0x7F574C5DE97BB94B, 0),
    (30, 0x7F5754D9278B51A7, 0),
    (30, 0x7F5754D9278B51A8, 0),
    (32, 0x4009806FA67660E8, 0),
    (33, 0xC0F2579A7FFBFBD8, 0),
    (34, 0xBFAA51CE156DAC00, 0),
    (35, 0x3FE1911CDEBBEA28, 0),
]

# Exact atan2 midpoint cases where y/x is halfway between two subnormals: |atan(q)| < |q|
# forces rounding toward zero, which fixed-precision mpmath would misround.
HARDCODED_EXPECTED: dict[tuple[int, int, int], int] = {
    (14, 0x3B58000000000000, 0x7E70000000000000): 0x0000000000000001,
    (14, 0xBB58000000000000, 0x7E70000000000000): 0x8000000000000001,
    (30, 0x7F5754D9278B51A7, 0): 0x7FEFFFFFFFFFFFFF,
    (30, 0x7F5754D9278B51A8, 0): PINF_BITS,
}


def f64_to_u64(x: float) -> int:
    return struct.unpack(">Q", struct.pack(">d", x))[0]


def u64_to_f64(u: int) -> float:
    return struct.unpack(">d", struct.pack(">Q", u))[0]


def is_nan_bits(u: int) -> bool:
    return ((u & 0x7FF0000000000000) == 0x7FF0000000000000) and (
        (u & 0xFFFFFFFFFFFFF) != 0
    )


def mp_to_f64_bits_rne(v: Any, neg_zero: bool = False) -> int:
    if mp.isnan(v):
        return NAN_BITS
    if mp.isinf(v):
        return NINF_BITS if v < 0 else PINF_BITS
    if v == 0:
        return NZERO_BITS if neg_zero else PZERO_BITS
    sign = 1 if v < 0 else 0
    av = -v if sign else v
    sbit = sign << 63
    e = int(mp.floor(mp.log(av, 2)))
    if e > 1023:
        return sbit | PINF_BITS
    if e >= -1022:
        scaled = mp.ldexp(av, 52 - e)
        fl = int(mp.floor(scaled))
        rem = scaled - fl
        if rem > mp.mpf("0.5") or (rem == mp.mpf("0.5") and (fl & 1)):
            fl += 1
        if fl == (1 << 53):
            fl >>= 1
            e += 1
            if e > 1023:
                return sbit | PINF_BITS
        return sbit | ((e + 1023) << 52) | (fl & 0xFFFFFFFFFFFFF)
    else:
        scaled = mp.ldexp(av, 1074)
        fl = int(mp.floor(scaled))
        rem = scaled - fl
        if rem > mp.mpf("0.5") or (rem == mp.mpf("0.5") and (fl & 1)):
            fl += 1
        if fl == 0:
            return sbit
        if fl >= (1 << 52):
            return sbit | (1 << 52)
        return sbit | fl


def oracle_bits_mpmath(fid: int, name: str, bx: int, by: int) -> int:
    if (fid, bx, by) in HARDCODED_EXPECTED:
        return HARDCODED_EXPECTED[(fid, bx, by)]
    x = u64_to_f64(bx)
    y = u64_to_f64(by)
    nx = (bx >> 63) != 0
    ny = (by >> 63) != 0
    if is_nan_bits(bx) or (
        name in ("pow", "atan2", "hypot", "rhypot") and is_nan_bits(by)
    ):
        if name == "pow":
            if y == 0.0:
                return f64_to_u64(1.0)
            if x == 1.0 and not nx:
                return f64_to_u64(1.0)
        if name == "hypot" and (math.isinf(x) or math.isinf(y)):
            return PINF_BITS
        return NAN_BITS

    if name in ("exp", "exp2", "exp10"):
        if math.isinf(x):
            return PZERO_BITS if nx else PINF_BITS
        if x == 0.0:
            return f64_to_u64(1.0)
    elif name == "rcbrt":
        if x == 0.0:
            return NINF_BITS if nx else PINF_BITS
        if math.isinf(x):
            return NZERO_BITS if nx else PZERO_BITS
    elif name == "erfcx":
        if x == 0.0:
            return f64_to_u64(1.0)
        if math.isinf(x):
            return PINF_BITS if nx else PZERO_BITS
    elif name == "normcdfinv":
        if x < 0.0 or x > 1.0:
            return NAN_BITS
        if x == 0.0:
            return NINF_BITS
        if x == 1.0:
            return PINF_BITS
        if x == 0.5:
            return PZERO_BITS
    elif name == "rhypot":
        if math.isinf(x) or math.isinf(y):
            return PZERO_BITS
        if x == 0.0 and y == 0.0:
            return PINF_BITS
    elif name == "powi":
        n = int(y)
        if n == 0:
            return f64_to_u64(1.0)
        odd_neg = nx and ((n & 1) != 0)
        if x == 0.0:
            return (
                (NINF_BITS if odd_neg else PINF_BITS)
                if n < 0
                else (NZERO_BITS if odd_neg else PZERO_BITS)
            )
        if math.isinf(x):
            return (
                (NINF_BITS if odd_neg else PINF_BITS)
                if n > 0
                else (NZERO_BITS if odd_neg else PZERO_BITS)
            )
    elif name in ("cyl_bessel_i0", "cyl_bessel_i1"):
        if x == 0.0:
            return f64_to_u64(1.0) if name == "cyl_bessel_i0" else bx
        if math.isinf(x):
            return NINF_BITS if (name == "cyl_bessel_i1" and nx) else PINF_BITS
    elif name in ("j0", "j1", "jn"):
        if math.isinf(x):
            return PZERO_BITS
        if x == 0.0:
            if name == "j0":
                return f64_to_u64(1.0)
            if name == "j1":
                return bx
            n = int(y)
            if n == 0:
                return f64_to_u64(1.0)
            flip_sign = ((abs(n) & 1) != 0) and ((n < 0) != nx)
            return NZERO_BITS if flip_sign else PZERO_BITS
    elif name in ("y0", "y1", "yn"):
        if x < 0.0:
            return NAN_BITS
        if x == 0.0:
            n = 0 if name == "y0" else 1 if name == "y1" else int(y)
            return PINF_BITS if (n < 0 and ((-n) & 1) != 0) else NINF_BITS
        if math.isinf(x):
            return PZERO_BITS
    elif name == "expm1":
        if math.isinf(x):
            return f64_to_u64(-1.0) if nx else PINF_BITS
        if x == 0.0:
            return bx
    elif name in ("log", "log2", "log10"):
        if x == 0.0:
            return NINF_BITS
        if x < 0.0:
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
        if math.isinf(x):
            return PINF_BITS
        if x == 0.0:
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
        ax = abs(x)
        if ax >= 2.0**52 or ax == math.trunc(ax):
            if name in ("sinpi", "sincospi_s"):
                return NZERO_BITS if nx else PZERO_BITS
            if ax >= 2.0**53:
                return f64_to_u64(1.0)
            return f64_to_u64(-1.0 if (int(ax) & 1) else 1.0)
        if 2.0 * ax == math.trunc(2.0 * ax) and name in ("cospi", "sincospi_c"):
            return PZERO_BITS
    elif name == "atan":
        if x == 0.0:
            return bx
        if math.isinf(x):
            with mp.workprec(256):
                return mp_to_f64_bits_rne((-mp.pi if nx else mp.pi) / 2)
    elif name == "atan2":
        if x == 0.0:
            if ny:
                with mp.workprec(256):
                    return mp_to_f64_bits_rne(-mp.pi if nx else mp.pi)
            return NZERO_BITS if nx else PZERO_BITS
        if math.isinf(x) or math.isinf(y):
            return f64_to_u64(math.atan2(x, y))
    elif name in ("asin", "acos"):
        if abs(x) > 1.0:
            return NAN_BITS
        if name == "asin" and x == 0.0:
            return bx
        if name == "acos" and x == 1.0:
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
        if (
            x == 0.0
            or math.isinf(x)
            or math.isinf(y)
            or (x < 0.0 and y != math.trunc(y))
        ):
            if (
                x < 0.0
                and not math.isinf(y)
                and y != math.trunc(y)
                and x != 0.0
                and not math.isinf(x)
            ):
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
            or (name == "normcdfinv" and (x < 1e-50 or x > 1.0 - 1e-50))
            or (name == "lgamma" and abs(x) > 1e6)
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
            v = mp.log(mx) / mp.log(2)
        elif name == "log10":
            v = mp.log(mx) / mp.log(10)
        elif name == "log1p":
            v = mp.log1p(mx)
        elif name == "pow":
            if y == math.trunc(y) and abs(y) <= 2000:
                iv = int(y)
                try:
                    return f64_to_u64(float(Fraction(x) ** iv))
                except OverflowError:
                    return NINF_BITS if (nx and (iv & 1)) else PINF_BITS
            if mx < 0:
                iv = int(y)
                v = mp.power(-mx, iv)
                if iv & 1:
                    v = -v
            else:
                v = mp.exp(my * mp.log(mx))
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
            v = mp.loggamma(mx) if abs(x) >= 1e6 else mp.log(abs(mp.gamma(mx)))
        elif name == "tgamma":
            v = mp.gamma(mx)
        elif name == "exp10":
            v = mp.power(10, mx)
        elif name == "rcbrt":
            v = -mp.mpf(1) / mp.cbrt(-mx) if mx < 0 else mp.mpf(1) / mp.cbrt(mx)
        elif name == "erfcx":
            if x > 1e8:
                inv2 = mp.mpf(1) / (2 * mx * mx)
                s = mp.mpf(1)
                term = mp.mpf(1)
                for k in range(1, 9):
                    term = -term * (2 * k - 1) * inv2
                    s += term
                v = s / (mp.sqrt(mp.pi) * mx)
            else:
                v = mp.exp(mx * mx) * mp.erfc(mx)
        elif name == "normcdfinv":
            v = (
                -mp.sqrt(2) * mp.erfinv(mp.mpf(1) - 2 * mx)
                if x < 0.5
                else mp.sqrt(2) * mp.erfinv(2 * mx - 1)
            )
        elif name == "rhypot":
            v = mp.mpf(1) / mp.hypot(mx, my)
        elif name == "powi":
            v = mp.power(mx, int(y))
        elif name == "cyl_bessel_i0":
            v = mp.besseli(0, mx)
        elif name == "cyl_bessel_i1":
            v = mp.besseli(1, mx)
        elif name == "j0":
            v = mp.besselj(0, mx)
        elif name == "j1":
            v = mp.besselj(1, mx)
        elif name == "y0":
            v = mp.bessely(0, mx)
        elif name == "y1":
            v = mp.bessely(1, mx)
        elif name == "jn":
            v = mp.besselj(int(y), mx)
        elif name == "yn":
            v = mp.bessely(int(y), mx)
        else:
            raise ValueError(name)
        return mp_to_f64_bits_rne(v)


def generate_vectors(per_func: int) -> list[tuple[int, str, int, int]]:
    rng = random.Random(0x20261227)
    vecs: list[tuple[int, str, int, int]] = []

    def add(fid: int, name: str, x: float, y: float = 0.0) -> None:
        vecs.append((fid, name, f64_to_u64(x), f64_to_u64(y)))

    # Always include every audit regression vector first.
    for fid, bx, by in AUDIT_REGRESSIONS:
        vecs.append((fid, FUNC_NAMES[fid], bx, by))

    for fid, name, arity in FUNCS:
        for sx in (
            0.0,
            -0.0,
            1.0,
            -1.0,
            0.5,
            -0.5,
            float("inf"),
            float("-inf"),
            float("nan"),
        ):
            add(fid, name, sx, 1.37 if arity == 2 else 0.0)
        if name in ("exp", "expm1"):
            for x in (709.78, -745.0, -708.4, 56.0, 44.0, 1e-16, -1e-16, 2**-54):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-20.0, 20.0))
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-0.03125, 0.03125))
        elif name == "exp2":
            for x in (1023.9, -1074.0, -1022.5, 0.5, -0.5, 2**-54):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-50.0, 50.0))
        elif name in ("log", "log2", "log10"):
            for x in (
                2**-1074,
                2**-1022,
                1.0 + 2**-52,
                1.0 - 2**-53,
                1e300,
                10.0,
                100.0,
            ):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, 2.0 ** rng.uniform(-50.0, 50.0))
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(0.95, 1.05))
        elif name == "log1p":
            for x in (-1.0 + 2**-52, -0.5, -1e-9, 1e-9, 1e-16, 1e20, 1e-2):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-0.99, 10.0))
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-0.05, 0.05))
        elif name == "pow":
            for x, y in (
                (3.0, 34.0),
                (9.0, 17.5),
                (1.0 + 2**-20, 2**20),
                (-2.0, 3.0),
                (2.0, -1074.0),
            ):
                add(fid, name, x, y)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(0.1, 20.0), rng.uniform(-20.0, 20.0))
            for _ in range(per_func // 2):
                x = 1.0 + rng.choice((-1.0, 1.0)) * (2.0 ** rng.uniform(-35.0, -4.0))
                lx = math.log2(x)
                y = rng.uniform(-1050.0, 1010.0) / lx
                add(fid, name, x, y)
        elif name in ("sin", "cos", "tan", "sincos_s", "sincos_c"):
            for x in (
                math.pi,
                math.pi / 2,
                1e6,
                2.0**1000,
                1e-9,
                3.1883182199813547,
                9.486828445867253,
            ):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-100.0, 100.0))
            for _ in range(per_func // 2):
                k = rng.randint(-100000, 100000)
                add(fid, name, k * (math.pi / 2.0) + rng.uniform(-1e-6, 1e-6))
        elif name in ("sinpi", "cospi", "sincospi_s", "sincospi_c"):
            for x in (0.25, 0.5, 1.5, 2.0, 1e-9, 2.0**52, 2.0**52 + 1.0, 12345.6789):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-20.0, 20.0))
        elif name == "atan":
            for x in (0.4375, 1.0, 2498.941379756346, 1e20, 1e-9):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(0.0, 3.0))
            for _ in range(per_func // 2):
                add(
                    fid,
                    name,
                    rng.choice((-1.0, 1.0)) * (2.0 ** rng.uniform(-30.0, 90.0)),
                )
        elif name == "atan2":
            for y, x in (
                (0.0, -0.0),
                (-0.0, -0.0),
                (1e-300, 1e300),
                (1.0, 1.0),
                (-2.3, 1.7),
            ):
                add(fid, name, y, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-10.0, 10.0), rng.uniform(-10.0, 10.0))
        elif name in ("asin", "acos"):
            for x in (0.5, -0.5, 1.0 - 2**-53, -1.0 + 2**-53, 1e-9):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-0.9999, 0.9999))
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-0.04, 0.04))
        elif name == "hypot":
            for x, y in ((3e-324, 4e-324), (1e308, 1e308), (1.0, 2**-55)):
                add(fid, name, x, y)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-1e5, 1e5), rng.uniform(-1e5, 1e5))
        elif name == "cbrt":
            for x in (8.0, -27.0, 2**-1074, 1e300, -1326.7475941437297):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-1e4, 1e4))
        elif name in ("sinh", "cosh", "tanh"):
            for x in (0.01, 0.5, 22.0, 28.0, 710.0, -710.0, 1e-9):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-25.0, 25.0))
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-0.1, 0.1))
        elif name == "asinh":
            for x in (1e-9, 0.05, 1.0, 1e10, 1e100):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-50.0, 50.0))
            for _ in range(per_func // 2):
                add(
                    fid,
                    name,
                    rng.choice((-1.0, 1.0)) * (2.0 ** rng.uniform(-10.0, 50.0)),
                )
        elif name == "acosh":
            for x in (1.0 + 2**-52, 1.01, 2.0, 1e10, 1e100):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, 1.0 + 2.0 ** rng.uniform(-20.0, 45.0))
        elif name == "atanh":
            for x in (1e-9, 0.005, 0.5, 1.0 - 2**-53, -0.999):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-0.999, 0.999))
        elif name in ("erf", "erfc"):
            for x in (
                0.84375,
                1.2454594477248189,
                1.25,
                2.5,
                5.92,
                6.0,
                22.94866201256518,
                27.0,
                -5.0,
            ):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-6.0, 26.0))
        elif name == "normcdf":
            for x in (-38.45, -37.0, -8.0, -1.2, 0.0, 1.2, 8.5):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-35.0, 8.0))
        elif name == "erfinv":
            for x in (1e-8, -1e-8, 0.5, 0.75, 0.999999, -0.999999):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-0.999, 0.999))
        elif name == "erfcinv":
            for x in (2**-1074, 1e-100, 0.25, 0.5, 1.5, 1.999):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(1e-6, 1.999))
        elif name == "lgamma":
            for x in (-3.141592653589793, -0.5, 0.5, 1.5, 2.5, 12.0, 100.0):
                add(fid, name, x)
            for _ in range(per_func // 2):
                add(fid, name, rng.uniform(-20.0, 50.0))
            for _ in range(per_func // 2):
                k = rng.randint(1, 30)
                add(
                    fid,
                    name,
                    -k + rng.choice((-1.0, 1.0)) * (2.0 ** rng.uniform(-40.0, -4.0)),
                )
        elif name == "tgamma":
            for x in (-10.970643559927456, -0.5, 0.5, 5.0, 12.0, 171.5):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-20.0, 100.0))
        elif name == "exp10":
            for x in (-323.5, -308.0, -0.5, 0.5, 1.0, 22.0, 308.25):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-307.0, 307.0))
        elif name == "rcbrt":
            for x in (8.0, -27.0, 2**-1074, 1e300, -1e-200):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-1e4, 1e4))
        elif name == "erfcx":
            for x in (-26.5, -5.0, -0.5, 0.5, 1.25, 10.0, 1e4, 1e100):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-25.0, 50.0))
        elif name == "normcdfinv":
            for x in (2**-1074, 1e-100, 0.001, 0.125, 0.5, 0.875, 0.999, 1.0 - 2**-53):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(1e-6, 1.0 - 1e-6))
        elif name == "rhypot":
            for x, y in ((3.0, 4.0), (1e200, 1e200), (1e-200, 1e-200), (1.0, 2**-55)):
                add(fid, name, x, y)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-1e5, 1e5), rng.uniform(-1e5, 1e5))
        elif name == "powi":
            for x, n in (
                (2.0, 0),
                (2.0, 10),
                (2.0, -10),
                (-3.0, 3),
                (-3.0, 4),
                (1.0001, 100),
            ):
                add(fid, name, x, float(n))
            for _ in range(per_func):
                add(fid, name, rng.uniform(-10.0, 10.0), float(rng.randint(-40, 40)))
        elif name in ("cyl_bessel_i0", "cyl_bessel_i1"):
            for x in (-20.0, -0.5, 1e-9, 0.5, 3.75, 7.5, 15.0, 100.0, 700.0):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-50.0, 50.0))
        elif name in ("j0", "j1"):
            for x in (
                -50.0,
                -2.4048255576957729,
                1e-9,
                0.5,
                1.0,
                3.8317059702075125,
                16.0,
                100.0,
            ):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(-50.0, 50.0))
        elif name in ("y0", "y1"):
            for x in (
                1e-9,
                0.25,
                0.8935769662791675,
                1.0,
                2.197141326031017,
                16.0,
                100.0,
            ):
                add(fid, name, x)
            for _ in range(per_func):
                add(fid, name, rng.uniform(1e-4, 50.0))
        elif name in ("jn", "yn"):
            for n in (-3, 0, 1, 2, 5, 7, 12):
                for x in (0.35, 1.5, 7.0, 25.0):
                    add(fid, name, x, float(n))
            for _ in range(per_func // 4):
                x = rng.uniform(0.1, 40.0) if name == "yn" else rng.uniform(-40.0, 40.0)
                add(fid, name, x, float(rng.randint(-4, 15)))

    return vecs


def run(
    exe: Annotated[Path, typer.Argument(help="Path to verify-math-rne binary.")],
    mpfr_oracle: Annotated[
        Path | None,
        typer.Option("--mpfr-oracle", help="Path to mpfr-oracle-cli binary."),
    ] = None,
) -> None:
    mpfr_cli = mpfr_oracle
    if mpfr_cli is None:
        candidate = exe.parent / "mpfr-oracle-cli"
        if candidate.is_file():
            mpfr_cli = candidate

    # 1. Tier 1 fast-path hit-rate check (guards against silent perf regressions into mpf)
    t1 = subprocess.run(
        [str(exe), "--check-tier1"], check=False, text=True, capture_output=True
    )
    if t1.stderr:
        print(t1.stderr.strip())
    if t1.returncode != 0:
        print("FAIL: Tier 1 fast-path miss rate exceeded threshold!", file=sys.stderr)
        raise typer.Exit(code=1)

    # 2. Full 50-entry-point 0-ULP RNE check (high-volume with MPFR, fallback to mpmath)
    per_func = 1024 if mpfr_cli is not None else 64
    vecs = generate_vectors(per_func)
    stdin_text = "".join(f"{fid} {bx:016x} {by:016x}\n" for fid, _, bx, by in vecs)
    proc = subprocess.run(
        [str(exe)], check=False, input=stdin_text, text=True, capture_output=True
    )
    if proc.stderr:
        print(proc.stderr.strip())
    if proc.returncode != 0:
        print("FAIL: Host != GPU mismatch detected!", file=sys.stderr)
        raise typer.Exit(code=1)

    lines = proc.stdout.strip().splitlines()
    if len(lines) != len(vecs):
        print(f"FAIL: expected {len(vecs)} lines, got {len(lines)}", file=sys.stderr)
        raise typer.Exit(code=1)

    if mpfr_cli is not None:
        ref_proc = subprocess.run(
            [str(mpfr_cli)],
            check=False,
            input=stdin_text,
            text=True,
            capture_output=True,
        )
        if ref_proc.returncode != 0:
            print(
                f"FAIL: mpfr-oracle-cli exited {ref_proc.returncode}: {ref_proc.stderr}",
                file=sys.stderr,
            )
            raise typer.Exit(code=1)
        ref_lines = ref_proc.stdout.strip().splitlines()
        if len(ref_lines) != len(vecs):
            print(
                f"FAIL: mpfr-oracle-cli returned {len(ref_lines)} lines, expected {len(vecs)}",
                file=sys.stderr,
            )
            raise typer.Exit(code=1)
        refs = [int(h, 16) for h in ref_lines]
        oracle_label = "MPFR"
    else:
        refs = [oracle_bits_mpmath(fid, name, bx, by) for fid, name, bx, by in vecs]
        oracle_label = "mpmath"

    mismatches = 0
    for (fid, name, bx, by), line, ref_bits in zip(vecs, lines, refs):
        if (fid, bx, by) in HARDCODED_EXPECTED:
            assert ref_bits == HARDCODED_EXPECTED[(fid, bx, by)], (
                f"Oracle sanity check failed for {name}(0x{bx:016x}, 0x{by:016x}): "
                f"oracle=0x{ref_bits:016x} expected=0x{HARDCODED_EXPECTED[(fid, bx, by)]:016x}"
            )
        g_hex, h_hex = line.split()
        g_bits = int(g_hex, 16)
        h_bits = int(h_hex, 16)
        if is_nan_bits(ref_bits):
            ok = is_nan_bits(g_bits) and is_nan_bits(h_bits)
        else:
            ok = (g_bits == ref_bits) and (h_bits == ref_bits)
        if not ok:
            mismatches += 1
            if mismatches <= 20:
                print(
                    f"MISMATCH {name}(0x{bx:016x}, 0x{by:016x}): "
                    f"gpu=0x{g_bits:016x} host=0x{h_bits:016x} ref=0x{ref_bits:016x}",
                    file=sys.stderr,
                )
    if mismatches == 0:
        print(
            f"PASS: {len(vecs)}/{len(vecs)} vectors across {len(FUNCS)} public ufp64 entry points are "
            f"0-ULP RNE (Host == GPU == {oracle_label}, incl. all {len(AUDIT_REGRESSIONS)} audit regressions)."
        )
        return
    print(f"FAIL: {mismatches}/{len(vecs)} mismatches!", file=sys.stderr)
    raise typer.Exit(code=1)


if __name__ == "__main__":
    typer.run(run)
