#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = [
#   "typer>=0.12",
# ]
# ///
"""Download and export official VNN-COMP nn4sys (mscn_2048d) benchmark data.

Fetches the official VNN-COMP 2025 `nn4sys/mscn_2048d.onnx.gz` (25.2M-parameter
SQL cardinality estimator, Kipf et al. CIDR'19) and its official VNN-LIB
specification instances (`cardinality_0_500_2048.vnnlib.gz` and
`cardinality_0_2120_2048.vnnlib.gz`), verifies SHA-256 digests, and packs them
into a compact binary file `benchmarks/data/vnncomp/mscn_2048d.bin` for
`bench-nn-verify` (including offline cluster nodes such as MOGON-NHR).
"""

from __future__ import annotations

import array
import gzip
import hashlib
import math
import re
import struct
import subprocess
from pathlib import Path
from typing import Annotated

import typer

VNNCOMP_BASE = "https://raw.githubusercontent.com/VNN-COMP/vnncomp2025_benchmarks/main/benchmarks/nn4sys"

ARTIFACTS: dict[str, tuple[str, str]] = {
    "mscn_2048d.onnx.gz": (
        f"{VNNCOMP_BASE}/onnx/mscn_2048d.onnx.gz",
        "c87c573c6718ea693de3fb5e2bb77040cb3bfcbd844fd180b44fa785b8422d87",
    ),
    "cardinality_0_500_2048.vnnlib.gz": (
        f"{VNNCOMP_BASE}/vnnlib/cardinality_0_500_2048.vnnlib.gz",
        "62e303181afcf15273af48363b0d626144d0fa43c9b7d12c5ff4a0b76987fd75",
    ),
    "cardinality_0_2120_2048.vnnlib.gz": (
        f"{VNNCOMP_BASE}/vnnlib/cardinality_0_2120_2048.vnnlib.gz",
        "469c0a254f72c861a5253f1ddaebad8c68446a8fff0db08260bb3ee9ebeb639e",
    ),
}

MAGIC = b"MSCN2048"
FORMAT_VERSION = 1
INPUT_DIM = 154  # 11 x 14
HIDDEN_DIM = 2048
ONNX_FLOAT = 1  # TensorProto.DataType.FLOAT

PAIR_RE = re.compile(
    r"\(>=\s+X_(\d+)\s+([0-9.eE+-]+)\)\s+\(<=\s+X_\1\s+([0-9.eE+-]+)\)"
)
Y_RE = re.compile(r"\((<=|>=)\s+Y_0\s+([0-9.eE+-]+)\)")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def ensure_artifact(data_dir: Path, filename: str, url: str, expected_sha: str) -> Path:
    dest = data_dir / filename
    if dest.exists():
        actual = sha256_file(dest)
        if actual == expected_sha:
            return dest
        typer.echo(f"Checksum mismatch for {dest} ({actual}); re-downloading...")
        dest.unlink()

    tmp = dest.with_suffix(dest.suffix + ".part")
    typer.echo(f"Downloading {url} -> {dest}")
    subprocess.run(
        ["curl", "--http1.1", "--retry", "3", "-fsSL", url, "-o", str(tmp)],
        check=True,
    )
    actual = sha256_file(tmp)
    if actual != expected_sha:
        tmp.unlink(missing_ok=True)
        raise RuntimeError(
            f"SHA-256 mismatch for {filename}: expected {expected_sha}, got {actual}"
        )
    tmp.replace(dest)
    return dest


# Minimal protobuf wire decoder for ONNX ModelProto -> GraphProto -> TensorProto initializers.
def _read_varint(buf: memoryview, pos: int) -> tuple[int, int]:
    val = 0
    shift = 0
    while True:
        b = buf[pos]
        pos += 1
        val |= (b & 0x7F) << shift
        if (b & 0x80) == 0:
            return val, pos
        shift += 7


def _iter_proto_fields(buf: memoryview):
    pos = 0
    end = len(buf)
    while pos < end:
        tag, pos = _read_varint(buf, pos)
        field_num = tag >> 3
        wire_type = tag & 7
        if wire_type == 0:
            val, pos = _read_varint(buf, pos)
            yield field_num, wire_type, val
        elif wire_type == 1:
            yield field_num, wire_type, buf[pos : pos + 8]
            pos += 8
        elif wire_type == 2:
            length, pos = _read_varint(buf, pos)
            yield field_num, wire_type, buf[pos : pos + length]
            pos += length
        elif wire_type == 5:
            yield field_num, wire_type, buf[pos : pos + 4]
            pos += 4
        else:
            raise ValueError(f"Unsupported protobuf wire type {wire_type}")


def _parse_tensor_proto(buf: memoryview) -> tuple[str, tuple[int, ...], bytes]:
    dims: list[int] = []
    data_type = 0
    name = ""
    raw_data = b""
    float_chunks: list[bytes] = []

    for fnum, wtype, val in _iter_proto_fields(buf):
        if fnum == 1:  # dims (repeated int64, packed or unpacked)
            if wtype == 0:
                assert isinstance(val, int)
                dims.append(val)
            elif wtype == 2:
                assert isinstance(val, memoryview)
                p = 0
                while p < len(val):
                    d, p = _read_varint(val, p)
                    dims.append(d)
        elif fnum == 2 and wtype == 0:  # data_type
            assert isinstance(val, int)
            data_type = val
        elif fnum == 4:  # float_data (repeated float, packed or unpacked)
            assert isinstance(val, memoryview)
            float_chunks.append(val.tobytes())
        elif fnum == 8 and wtype == 2:  # name
            assert isinstance(val, memoryview)
            name = val.tobytes().decode("utf-8")
        elif fnum == 9 and wtype == 2:  # raw_data
            assert isinstance(val, memoryview)
            raw_data = val.tobytes()

    if data_type != ONNX_FLOAT:
        return name, tuple(dims), b""
    data = raw_data if raw_data else b"".join(float_chunks)
    return name, tuple(dims), data


def load_onnx_f32_initializers(
    gz_path: Path,
) -> dict[str, tuple[tuple[int, ...], bytes]]:
    with gzip.open(gz_path, "rb") as f:
        model_bytes = f.read()

    graph_buf: memoryview | None = None
    for fnum, wtype, val in _iter_proto_fields(memoryview(model_bytes)):
        if fnum == 7 and wtype == 2:  # ModelProto.graph
            assert isinstance(val, memoryview)
            graph_buf = val
            break
    if graph_buf is None:
        raise ValueError(f"{gz_path.name}: missing GraphProto")

    inits: dict[str, tuple[tuple[int, ...], bytes]] = {}
    for fnum, wtype, val in _iter_proto_fields(graph_buf):
        if fnum == 5 and wtype == 2:  # GraphProto.initializer
            assert isinstance(val, memoryview)
            name, shape, data = _parse_tensor_proto(val)
            if name and data:
                inits[name] = (shape, data)
    return inits


def parse_vnnlib_queries(
    gz_path: Path,
) -> tuple[int, bytes, bytes, bytes, bytes]:
    """Parse VNN-LIB cardinality disjuncts into packed little-endian f64 arrays."""
    with gzip.open(gz_path, "rt", encoding="utf-8") as f:
        txt = f.read()
    lines = [
        line.strip() for line in txt.splitlines() if line.strip().startswith("(and ")
    ]

    queries: dict[bytes, tuple[array.array, array.array, list[float]]] = {}
    order: list[bytes] = []
    for line in lines:
        pairs = PAIR_RE.findall(line)
        if len(pairs) != INPUT_DIM:
            raise ValueError(
                f"{gz_path.name}: expected {INPUT_DIM} X bounds, found {len(pairs)}"
            )
        lo = array.array("d", [0.0]) * INPUT_DIM
        hi = array.array("d", [0.0]) * INPUT_DIM
        for idx_s, lo_s, hi_s in pairs:
            idx = int(idx_s)
            lo[idx] = float(lo_s)
            hi[idx] = float(hi_s)
        ym = Y_RE.search(line)
        if ym is None:
            raise ValueError(f"{gz_path.name}: missing Y_0 clause in disjunct")
        op, val_s = ym.group(1), ym.group(2)
        val = float(val_s)

        key = lo.tobytes() + hi.tobytes()
        if key not in queries:
            queries[key] = (lo, hi, [math.nan, math.nan])
            order.append(key)
        ys = queries[key][2]
        if op == "<=":
            ys[0] = val
        else:
            ys[1] = val

    x_lo_all = array.array("d")
    x_hi_all = array.array("d")
    y_lo_all = array.array("d")
    y_hi_all = array.array("d")
    for i, key in enumerate(order):
        lo_arr, hi_arr, ys = queries[key]
        yl, yh = ys[0], ys[1]
        if not (math.isfinite(yl) and math.isfinite(yh) and yl < yh):
            raise ValueError(
                f"{gz_path.name}: query {i} has invalid Y bounds [{yl}, {yh}]"
            )
        x_lo_all.extend(lo_arr)
        x_hi_all.extend(hi_arr)
        y_lo_all.append(yl)
        y_hi_all.append(yh)
    return (
        len(order),
        x_lo_all.tobytes(),
        x_hi_all.tobytes(),
        y_lo_all.tobytes(),
        y_hi_all.tobytes(),
    )


def main(
    data_dir: Annotated[
        Path,
        typer.Option(
            help="Directory where downloaded VNN-COMP files and packed .bin are stored."
        ),
    ] = Path("benchmarks/data/vnncomp"),
    keep_raw: Annotated[
        bool,
        typer.Option(help="Keep downloaded .onnx.gz and .vnnlib.gz archives."),
    ] = True,
) -> None:
    data_dir.mkdir(parents=True, exist_ok=True)
    paths: dict[str, Path] = {}
    for fname, (url, sha) in ARTIFACTS.items():
        paths[fname] = ensure_artifact(data_dir, fname, url, sha)

    inits = load_onnx_f32_initializers(paths["mscn_2048d.onnx.gz"])

    expected_tensors: list[tuple[str, tuple[int, ...]]] = [
        ("94", (6, HIDDEN_DIM)),  # W_s1
        ("sample_mlp1.bias", (HIDDEN_DIM,)),
        ("95", (HIDDEN_DIM, HIDDEN_DIM)),  # W_s2
        ("sample_mlp2.bias", (HIDDEN_DIM,)),
        ("96", (13, HIDDEN_DIM)),  # W_p1
        ("predicate_mlp1.bias", (HIDDEN_DIM,)),
        ("97", (HIDDEN_DIM, HIDDEN_DIM)),  # W_p2
        ("predicate_mlp2.bias", (HIDDEN_DIM,)),
        ("98", (6, HIDDEN_DIM)),  # W_j1
        ("join_mlp1.bias", (HIDDEN_DIM,)),
        ("99", (HIDDEN_DIM, HIDDEN_DIM)),  # W_j2
        ("join_mlp2.bias", (HIDDEN_DIM,)),
        ("out_mlp1.weight", (HIDDEN_DIM, 3 * HIDDEN_DIM)),
        ("out_mlp1.bias", (HIDDEN_DIM,)),
        ("out_mlp2.weight", (1, HIDDEN_DIM)),
        ("out_mlp2.bias", (1,)),
    ]
    for name, shape in expected_tensors:
        entry = inits.get(name)
        expected_bytes = math.prod(shape) * 4
        if entry is None or entry[0] != shape or len(entry[1]) != expected_bytes:
            got_shape = entry[0] if entry is not None else None
            raise ValueError(
                f"Unexpected tensor {name}: got {got_shape}, expected {shape}"
            )

    q500 = parse_vnnlib_queries(paths["cardinality_0_500_2048.vnnlib.gz"])
    q2120 = parse_vnnlib_queries(paths["cardinality_0_2120_2048.vnnlib.gz"])

    out_bin = data_dir / "mscn_2048d.bin"
    tmp_bin = out_bin.with_suffix(".bin.part")
    with tmp_bin.open("wb") as f:
        f.write(
            struct.pack(
                "<8sIIII",
                MAGIC,
                FORMAT_VERSION,
                HIDDEN_DIM,
                q500[0],
                q2120[0],
            )
        )
        for name, _ in expected_tensors:
            f.write(inits[name][1])
        for _, x_lo_b, x_hi_b, y_lo_b, y_hi_b in (q500, q2120):
            f.write(x_lo_b)
            f.write(x_hi_b)
            f.write(y_lo_b)
            f.write(y_hi_b)
    tmp_bin.replace(out_bin)

    if not keep_raw:
        for p in paths.values():
            p.unlink(missing_ok=True)

    typer.echo(
        f"Wrote {out_bin} ({out_bin.stat().st_size / (1 << 20):.2f} MiB): "
        f"16 ONNX tensors (25,233,409 params), "
        f"{q500[0]} queries (cardinality_0_500_2048), "
        f"{q2120[0]} queries (cardinality_0_2120_2048)."
    )


if __name__ == "__main__":
    typer.run(main)
