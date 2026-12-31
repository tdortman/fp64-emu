#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# ///
"""Independent big-integer differential oracle for gemm_exact_tc & gemm_exact_kulisch_ref.

Usage: verify_dgemm_oracle.py <path/to/dgemm-oracle-harness> [seed]
Verifies bit-exact fl(A * B) (including sign of zero and canonical NaN) against Python exact
arbitrary-precision integer arithmetic, independent of the Kulisch accumulator implementation.
"""

import math
import random
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

INF = float("inf")
NAN = float("nan")
MAXF = sys.float_info.max


def to_fixed(x: float) -> int:
    """Exact integer m with x == m * 2**-1074."""
    n, d = x.as_integer_ratio()
    return n << (1074 - (d.bit_length() - 1))


def round_fixed(s: int) -> float:
    """fl(s * 2**-2148), nearest-even, via CPython's correctly rounded int division."""
    if s == 0:
        return 0.0
    try:
        return s / (1 << 2148)
    except OverflowError:
        return INF if s > 0 else -INF


def exact_dot(a: list[float], b: list[float]) -> float:
    s = 0
    pinf = False
    ninf = False
    for x, y in zip(a, b):
        if math.isfinite(x) and math.isfinite(y):
            if x and y:
                s += to_fixed(x) * to_fixed(y)
            continue
        if math.isnan(x) or math.isnan(y) or x == 0.0 or y == 0.0:
            return NAN
        if (x > 0.0) == (y > 0.0):
            pinf = True
        else:
            ninf = True
    if pinf and ninf:
        return NAN
    if pinf:
        return INF
    if ninf:
        return -INF
    return round_fixed(s)


def bit_equal(x: float, y: float) -> bool:
    if math.isnan(x) or math.isnan(y):
        return math.isnan(x) and math.isnan(y)
    return struct.pack(">d", x) == struct.pack(">d", y)


def rnd(rng: random.Random, lo: int, hi: int) -> float:
    e = rng.randint(lo, hi)
    m = (1 << 52) | rng.getrandbits(52)
    v = math.ldexp(m, e - 52)
    return v if rng.random() < 0.5 else -v


class Case:
    def __init__(self, family: str, M: int, N: int, K: int, A, B, mode: int = 0):
        self.family = family
        self.M, self.N, self.K, self.mode = M, N, K, mode
        self.A, self.B = A, B

    def pack(self) -> bytes:
        M, N, K = self.M, self.N, self.K
        a = [v for row in self.A for v in row]
        if self.mode == 0:
            b = [self.B[j][k] for k in range(K) for j in range(N)]
        else:
            b = [v for col in self.B for v in col]
        head = struct.pack("<4i2d", M, N, K, self.mode, 1.0, 0.0)
        return head + struct.pack(
            f"<{len(a) + len(b) + M * N}d", *a, *b, *([0.0] * (M * N))
        )


def gen(rng: random.Random, rows: int, K: int, fn):
    return [[fn(rng, i, k) for k in range(K)] for i in range(rows)]


def make(rng: random.Random, name: str, M: int, N: int, K: int, fa, fb) -> Case:
    return Case(
        name, M, N, K, gen(rng, M, K, fa), gen(rng, N, K, fb), mode=rng.randint(0, 1)
    )


def cert_attack_cases() -> list[Case]:
    cases = []
    for K in (2500, 4096):
        for s in (1.0, -1.0):
            row0 = [s * math.ldexp(1.0, 100)]
            row1 = [0.0]
            for k in range(1, K):
                if k <= 1024:
                    v = math.ldexp(1.0, 30)
                elif k <= 2048:
                    v = math.ldexp(1.0, -13)
                elif k == 2049:
                    v = math.ldexp(1.0, -13) - math.ldexp(1.0, -50)
                else:
                    v = math.ldexp(1.0, -57)
                row0.append(s * v)
                row1.append(math.ldexp(1.0, 30))
            col = [0.0] + [1.0] * (K - 1)
            cases.append(Case("cert_attack", 2, 1, K, [row0, row1], [col], mode=0))
    return cases


def family_cases(rng: random.Random) -> list[Case]:
    cases = []

    def dims():
        return (
            rng.choice([1, 3, 8, 17]),
            rng.choice([1, 5, 16]),
            rng.choice([1, 2, 7, 33, 64, 129, 257]),
        )

    def add(name, fa, fb, count):
        for _ in range(count):
            cases.append(make(rng, name, *dims(), fa, fb))

    def span(s):
        return lambda r, i, k: rnd(r, -s, s)

    add("narrow", span(3), span(3), 12)
    for s in (8, 20, 60, 300, 1000):
        add(f"wide{s}", span(s), span(s), 6)
    for name, lim, balanced in (
        ("colscale", 400, True),
        ("multiband", 60, False),
        ("multiband_far", 450, False),
    ):
        for _ in range(10):
            M, N, K = dims()
            s = [rng.randint(-lim, lim) for _ in range(K)]
            cases.append(
                make(
                    rng,
                    name,
                    M,
                    N,
                    K,
                    lambda r, i, k, s=s: math.ldexp(rnd(r, -5, 5), s[k]),
                    lambda r, i, k, s=s, b=balanced: math.ldexp(
                        rnd(r, -5, 5), -s[k] if b else 0
                    ),
                )
            )
    specials = [
        0.0,
        -0.0,
        INF,
        -INF,
        NAN,
        MAXF,
        -MAXF,
        5e-324,
        -5e-324,
        2.2250738585072014e-308,
    ]
    for p in (0.05, 0.3, 0.7):

        def sp(r, i, k, p=p):
            return r.choice(specials) if r.random() < p else rnd(r, -3, 3)

        add("special", sp, sp, 8)
    add(
        "b_outliers",
        span(3),
        lambda r, i, k: rnd(r, -80, -40) if r.random() < 0.5 else rnd(r, -3, 3),
        10,
    )
    add(
        "subnormal_out",
        lambda r, i, k: rnd(r, -560, -520),
        lambda r, i, k: rnd(r, -560, -505),
        10,
    )
    add(
        "subnormal_in",
        lambda r, i, k: math.ldexp(r.getrandbits(r.randint(1, 52)), -1074),
        lambda r, i, k: rnd(r, -5, 60),
        10,
    )
    add(
        "deep_underflow",
        lambda r, i, k: rnd(r, -600, -530),
        lambda r, i, k: rnd(r, -560, -530),
        8,
    )
    add(
        "overflow",
        lambda r, i, k: rnd(r, 505, 515),
        lambda r, i, k: rnd(r, 505, 512),
        10,
    )
    add(
        "integers",
        lambda r, i, k: float(r.randint(-3, 3)),
        lambda r, i, k: float(r.randint(-3, 3)),
        10,
    )
    return cases


def tie_cases(rng: random.Random, count: int = 120) -> list[Case]:
    cases = []
    for _ in range(count):
        base = rng.choice([0, 0, 40, -40, 500, -500, -1030, -1060, 1000])
        big = rng.choice([1, 1, 3, 2**52 + 1])
        head = math.ldexp(big, base - (52 if big > 3 else 0))
        terms = [head, math.ulp(head) / 2]
        sign = rng.choice([-1, 0, 1])
        if sign:
            terms.append(
                sign * math.ldexp(head, -rng.choice([54, 60, 80, 106, 107, 130, 200]))
            )
        for _ in range(rng.randint(0, 2)):
            x = math.ldexp(rnd(rng, -3, 3), min(1019, base + rng.randint(-20, 30)))
            terms += [x, -x]
        if rng.random() < 0.5:
            terms = [-v for v in terms]
        terms += [0.0, -0.0]
        rng.shuffle(terms)
        row, col = [], []
        for v in terms:
            s = rng.choice([0, 0, 7, -7, 30, -30, 200, -200])
            w = math.ldexp(v, s) if v == 0.0 or math.frexp(v)[1] + s < 1020 else INF
            if math.isfinite(w) and math.ldexp(w, -s) == v:
                row.append(w)
                col.append(math.ldexp(1.0, -s))
            else:
                row.append(v)
                col.append(1.0)
        K = len(row)
        M = rng.choice([1, 2, 5])
        A = [row] + gen(rng, M - 1, K, lambda r, i, k: rnd(r, -3, 3))
        cases.append(Case("tie", M, 1, K, A, [col], mode=rng.randint(0, 1)))
    return cases


def big_cases(rng: random.Random) -> list[Case]:
    cases = []
    for K in (4095, 4096, 4097, 5000):
        for s in (0, 40):
            cases.append(
                make(
                    rng,
                    f"largeK{s}",
                    2,
                    3,
                    K,
                    lambda r, i, k, s=s: rnd(r, -s, s),
                    lambda r, i, k, s=s: rnd(r, -s, s),
                )
            )
    cases.append(
        make(
            rng,
            "bigM",
            4100,
            2,
            32,
            lambda r, i, k: rnd(r, -30, 30),
            lambda r, i, k: rnd(r, -30, 30),
        )
    )
    for _ in range(12):
        M, K = rng.choice([2, 9, 33]), rng.choice([3, 64, 200])
        s = rng.choice([2, 30, 400])
        A = gen(rng, M, K, lambda r, i, k, s=s: rnd(r, -s, s))
        cases.append(Case("aat", M, M, K, A, A, mode=2))
    return cases


def main() -> int:
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <harness> [seed]", file=sys.stderr)
        return 2
    harness = sys.argv[1]
    seed = int(sys.argv[2]) if len(sys.argv) >= 3 else 20261227
    rng = random.Random(seed)
    cases = cert_attack_cases() + family_cases(rng) + tie_cases(rng) + big_cases(rng)

    with tempfile.TemporaryDirectory() as td:
        inp = Path(td) / "in.bin"
        outp = Path(td) / "out.bin"
        with inp.open("wb") as f:
            f.write(struct.pack("<i", len(cases)))
            for c in cases:
                f.write(c.pack())
        subprocess.run([harness, str(inp), str(outp)], check=True)
        out = outp.read_bytes()

    off = 0
    total_cells = 0
    tc_bad = 0
    ref_bad = 0
    for c in cases:
        n = c.M * c.N
        rc = struct.unpack_from(f"<{n}d", out, off)
        rr = struct.unpack_from(f"<{n}d", out, off + 8 * n)
        off += 16 * n
        for i in range(c.M):
            for j in range(c.N):
                want = exact_dot(c.A[i], c.B[j])
                idx = i * c.N + j
                total_cells += 1
                b_tc = not bit_equal(rc[idx], want)
                b_ref = not bit_equal(rr[idx], want)
                if b_tc:
                    tc_bad += 1
                if b_ref:
                    ref_bad += 1
                if (b_tc or b_ref) and (tc_bad + ref_bad) <= 15:
                    print(
                        f"MISMATCH {c.family} M={c.M} N={c.N} K={c.K} mode={c.mode} "
                        f"cell=({i},{j}) want={float(want).hex()} tc={rc[idx].hex()} ref={rr[idx].hex()}",
                        file=sys.stderr,
                    )
    print(
        f"verify-dgemm-oracle: seed={seed} cases={len(cases)} cells={total_cells} tc_bad={tc_bad} ref_bad={ref_bad}"
    )
    return 0 if (tc_bad == 0 and ref_bad == 0) else 1


if __name__ == "__main__":
    raise SystemExit(main())
