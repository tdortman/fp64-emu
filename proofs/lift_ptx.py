#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["typer"]
# ///
"""Mechanically lift nvcc-emitted PTX for core `ufp64` probe entries into Lean 4."""

from __future__ import annotations

import re
import subprocess
from dataclasses import dataclass, field
from pathlib import Path
from typing import Annotated

import typer

app = typer.Typer(add_completion=False)


# ABI descriptions: (input_params_types, output_params_types, has_fallback_arity)
# Types: "b64", "b32"
ENTRY_SPECS: dict[str, tuple[list[tuple[str, str]], list[str], int]] = {
    "ptx_ufp64_from_double": ([("x", "b64")], ["b64", "b32"], 0),
    "ptx_ufp64_to_double": ([("am", "b64"), ("ae", "b32")], ["b64"], 0),
    "ptx_ufp64_mul": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b64", "b32"],
        2,
    ),
    "ptx_ufp64_sqr": ([("am", "b64"), ("ae", "b32")], ["b64", "b32"], 2),
    "ptx_ufp64_mul_rz": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b64", "b32"],
        2,
    ),
    "ptx_ufp64_mul_rd": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b64", "b32"],
        2,
    ),
    "ptx_ufp64_mul_ru": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b64", "b32"],
        2,
    ),
    "ptx_ufp64_add": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b64", "b32"],
        2,
    ),
    "ptx_ufp64_sub": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b64", "b32"],
        2,
    ),
    "ptx_ufp64_lt": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b32"],
        0,
    ),
    "ptx_ufp64_eq": (
        [("am", "b64"), ("ae", "b32"), ("bm", "b64"), ("be", "b32")],
        ["b32"],
        0,
    ),
}

LEAN_TYPE = {"b64": "BitVec 64", "b32": "BitVec 32", "pred": "Bool"}


def reg_lean(name: str) -> str:
    return name.replace("%", "r_")


def parse_imm(tok: str, width: int) -> str:
    tok = tok.strip()
    if tok.startswith(("0f", "0F")):
        val = int(tok[2:], 16)  # noqa: FURB166 - PTX 0f hex-float prefix is not Python 0x
        return f"0x{val:08X}#32"
    if tok.startswith(("0d", "0D")):
        val = int(tok[2:], 16)  # noqa: FURB166 - PTX 0d hex-double prefix is not Python 0x
        return f"0x{val:016X}#64"
    if tok.startswith(("0x", "0X")):
        val = int(tok, 16) & ((1 << width) - 1)
        return f"0x{val:X}#{width}"
    val = int(tok) & ((1 << width) - 1)
    return f"0x{val:X}#{width}"


def is_reg(tok: str) -> bool:
    return tok.startswith("%") or bool(re.fullmatch(r"asm_\d+_\w+", tok))


@dataclass
class Inst:
    kind: str  # "op", "call", "branch", "jump", "ret", "store"
    defs: list[tuple[str, str]] = field(default_factory=list)  # (reg, type)
    uses: list[str] = field(default_factory=list)
    expr: str = ""
    pred: str = ""
    neg_pred: bool = False
    target: str = ""
    store_slot: int = -1
    store_reg: str = ""


@dataclass
class Block:
    label: str
    insts: list[Inst] = field(default_factory=list)
    succs: list[str] = field(default_factory=list)


def strip_comments(body: str) -> list[str]:
    out: list[str] = []
    for raw in body.splitlines():
        line = re.sub(r"//.*", "", raw).strip()
        if line:
            out.append(line)
    return out


def parse_entry(name: str, body: str) -> tuple[dict[str, str], list[Block]]:
    in_params, out_types, fb_arity = ENTRY_SPECS[name]
    n_in = len(in_params)
    lines = strip_comments(body)

    # First pass: rename local inline-asm `.reg` blocks and collapse callseq blocks.
    reg_types: dict[str, str] = {}
    flat: list[str | tuple[str, list[str]]] = []
    i = 0
    asm_scope_id = 0
    while i < len(lines):
        line = lines[i]
        if line.startswith(".reg "):
            m = re.match(r"\.reg\s+\.(\w+)\s+(%\w+)<(\d+)>;", line)
            if m:
                ptx_ty, base, cnt = m.group(1), m.group(2), int(m.group(3))
                lty = (
                    "pred"
                    if ptx_ty == "pred"
                    else ("b64" if ptx_ty in ("b64", "u64", "s64", "f64") else "b32")
                )
                for k in range(cnt):
                    reg_types[f"{base}{k}"] = lty
            i += 1
            continue
        if line == "{":
            # Check if callseq or inline asm scope
            block_lines: list[str] = []
            depth = 1
            i += 1
            while i < len(lines) and depth > 0:
                if lines[i] == "{":
                    depth += 1
                elif lines[i] == "}":
                    depth -= 1
                    if depth == 0:
                        i += 1
                        break
                block_lines.append(lines[i])
                i += 1
            if any("call.uni" in bl for bl in block_lines):
                flat.append(("CALLSEQ", block_lines))
            else:
                # Inline asm local scope
                asm_scope_id += 1
                local_map: dict[str, str] = {}
                for bl in block_lines:
                    mr = re.match(r"\.reg\s+\.(\w+)\s+([^;]+);", bl)
                    if mr:
                        ptx_ty = mr.group(1)
                        lty = (
                            "pred"
                            if ptx_ty == "pred"
                            else (
                                "b64"
                                if ptx_ty in ("b64", "u64", "s64", "f64")
                                else "b32"
                            )
                        )
                        for v in mr.group(2).split(","):
                            v = v.strip()
                            fresh = f"asm_{asm_scope_id}_{v}"
                            local_map[v] = fresh
                            reg_types[fresh] = lty
                    else:
                        rewritten = bl
                        for orig, fresh in local_map.items():
                            rewritten = re.sub(
                                rf"(?<![%\w]){re.escape(orig)}(?!\w)", fresh, rewritten
                            )
                        flat.append(rewritten)
            continue
        flat.append(line)
        i += 1

    # Track param pointer provenance: param_k -> ptr reg -> cvta ptr reg
    param_of_ptr: dict[str, int] = {}

    # Split into basic blocks
    blocks: list[Block] = []
    cur = Block(label="__entry__")
    blocks.append(cur)

    def ensure_reg_type(r: str, default: str) -> str:
        if r not in reg_types:
            reg_types[r] = default
        return reg_types[r]

    def op_val(tok: str, width: int) -> tuple[str, list[str]]:
        tok = tok.strip()
        if is_reg(tok):
            return reg_lean(tok), [tok]
        return parse_imm(tok, width), []

    def translate_inst(raw: str) -> Inst | None:
        raw = raw.rstrip(";").strip()
        if not raw:
            return None

        # Predicated branch / jump / ret
        m_bra = re.match(r"^(@(!?)(%?\w+)\s+)?bra(?:\.uni)?\s+(\$\w+)$", raw)
        if m_bra:
            if m_bra.group(1):
                return Inst(
                    kind="branch",
                    pred=m_bra.group(3),
                    neg_pred=(m_bra.group(2) == "!"),
                    target=m_bra.group(4),
                    uses=[m_bra.group(3)],
                )
            return Inst(kind="jump", target=m_bra.group(4))

        if raw == "ret":
            return Inst(kind="ret")

        # Predicated non-branch instruction (e.g. @%p mov... or @asm_2_p and.b32 ...)
        pred_prefix = None
        m_pred = re.match(r"^@(!?)(%?\w+)\s+(.*)$", raw)
        if m_pred:
            pred_prefix = (m_pred.group(2), m_pred.group(1) == "!")
            raw = m_pred.group(3).strip()

        parts = raw.split(None, 1)
        opcode = parts[0]
        rest = parts[1] if len(parts) > 1 else ""

        # Handle vector mov: mov.b64 {_, %r15}, %rd1  or mov.b64 {%r1, %r2}, %rd1
        m_vmov = re.match(r"^\{([^}]+)\},\s*(\S+)$", rest)
        if opcode == "mov.b64" and m_vmov:
            dsts = [d.strip() for d in m_vmov.group(1).split(",")]
            src = m_vmov.group(2).strip()
            assert len(dsts) == 2
            defs: list[tuple[str, str]] = []
            exprs: list[str] = []
            if dsts[0] != "_":
                ensure_reg_type(dsts[0], "b32")
                defs.append((dsts[0], "b32"))
                exprs.append(f"ptxMov64Lo {reg_lean(src)}")
            if dsts[1] != "_":
                ensure_reg_type(dsts[1], "b32")
                defs.append((dsts[1], "b32"))
                exprs.append(f"ptxMov64Hi {reg_lean(src)}")
            if len(defs) == 1:
                return Inst(kind="op", defs=defs, uses=[src], expr=exprs[0])
            return Inst(
                kind="op", defs=defs, uses=[src], expr=f"({exprs[0]}, {exprs[1]})"
            )

        args = [a.strip() for a in rest.split(",")] if rest else []

        # Memory / param plumbing
        if opcode in ("ld.param.b64", "ld.param.u64"):
            dst = args[0]
            m_p = re.search(r"_param_(\d+)\]", args[1])
            if m_p:
                param_of_ptr[dst] = int(m_p.group(1))
            return None
        if opcode == "cvta.to.global.u64":
            dst, src = args[0], args[1]
            if src in param_of_ptr:
                param_of_ptr[dst] = param_of_ptr[src]
            return None
        if opcode in (
            "ld.global.b64",
            "ld.global.u64",
            "ld.global.s64",
            "ld.global.f64",
            "ld.global.b32",
            "ld.global.u32",
            "ld.global.s32",
            "ld.global.f32",
        ):
            dst = args[0]
            src_ptr = args[1].strip("[]")
            pidx = param_of_ptr[src_ptr]
            pname, pty = in_params[pidx]
            ensure_reg_type(dst, pty)
            return Inst(kind="op", defs=[(dst, pty)], uses=[], expr=pname)
        if opcode in (
            "st.global.b64",
            "st.global.u64",
            "st.global.s64",
            "st.global.f64",
            "st.global.b32",
            "st.global.u32",
            "st.global.s32",
            "st.global.f32",
        ):
            dst_ptr = args[0].strip("[]")
            src = args[1]
            pidx = param_of_ptr[dst_ptr]
            slot = pidx - n_in
            assert 0 <= slot < len(out_types)
            return Inst(kind="store", store_slot=slot, store_reg=src, uses=[src])

        # Helper for applying optional guard predicate
        def wrap_pred(dst: str, lty: str, expr: str, uses: list[str]) -> Inst:
            if pred_prefix is None:
                return Inst(kind="op", defs=[(dst, lty)], uses=uses, expr=expr)
            preg, neg = pred_prefix
            cond = f"!{reg_lean(preg)}" if neg else reg_lean(preg)
            return Inst(
                kind="op",
                defs=[(dst, lty)],
                uses=uses + [preg, dst],
                expr=f"if {cond} then ({expr}) else {reg_lean(dst)}",
            )

        dst = args[0]
        # Mov
        if opcode in ("mov.b32", "mov.u32", "mov.s32", "mov.f32"):
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", e, u)
        if opcode in ("mov.b64", "mov.u64", "mov.s64", "mov.f64"):
            e, u = op_val(args[1], 64)
            return wrap_pred(dst, "b64", e, u)
        if opcode == "mov.pred":
            if is_reg(args[1]):
                return wrap_pred(dst, "pred", reg_lean(args[1]), [args[1]])
            return wrap_pred(dst, "pred", "true" if int(args[1]) != 0 else "false", [])

        # Unary / conversion ops
        if opcode == "cvt.u32.u64":
            e, u = op_val(args[1], 64)
            return wrap_pred(dst, "b32", f"ptxCvtU32U64 ({e})", u)
        if opcode == "cvt.u64.u32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b64", f"ptxCvtU64U32 ({e})", u)
        if opcode == "cvt.s64.s32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b64", f"ptxCvtS64S32 ({e})", u)
        if opcode == "cvt.rzi.s32.f32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"ptxCvtRziS32F32 ({e})", u)
        if opcode == "cvt.rn.f32.s32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"ptxCvtRnF32S32 ({e})", u)
        if opcode == "neg.s64":
            e, u = op_val(args[1], 64)
            return wrap_pred(dst, "b64", f"-({e})", u)
        if opcode == "neg.s32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"-({e})", u)
        if opcode == "neg.f32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"ptxNegF32 ({e})", u)
        if opcode == "abs.f32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"ptxAbsF32 ({e})", u)
        if opcode == "abs.s32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"ptxAbsS32 ({e})", u)
        if opcode == "abs.s64":
            e, u = op_val(args[1], 64)
            return wrap_pred(dst, "b64", f"ptxAbsS64 ({e})", u)
        if opcode == "not.pred":
            return wrap_pred(dst, "pred", f"!{reg_lean(args[1])}", [args[1]])
        if opcode == "clz.b64":
            e, u = op_val(args[1], 64)
            return wrap_pred(dst, "b32", f"ptxClz64 ({e})", u)
        if opcode == "bfind.shiftamt.s32":
            e, u = op_val(args[1], 32)
            return wrap_pred(dst, "b32", f"ptxBfindShiftamtS32 ({e})", u)

        # Binary 32-bit integer/bitwise
        bin32_infix = {
            "add.s32": "+",
            "add.u32": "+",
            "sub.s32": "-",
            "sub.u32": "-",
            "and.b32": "&&&",
            "or.b32": "|||",
            "xor.b32": "^^^",
        }
        if opcode in bin32_infix:
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            return wrap_pred(
                dst, "b32", f"({e1}) {bin32_infix[opcode]} ({e2})", u1 + u2
            )

        bin64_infix = {
            "add.s64": "+",
            "add.u64": "+",
            "sub.s64": "-",
            "sub.u64": "-",
            "and.b64": "&&&",
            "or.b64": "|||",
            "xor.b64": "^^^",
        }
        if opcode in bin64_infix:
            e1, u1 = op_val(args[1], 64)
            e2, u2 = op_val(args[2], 64)
            return wrap_pred(
                dst, "b64", f"({e1}) {bin64_infix[opcode]} ({e2})", u1 + u2
            )

        # Shifts
        shift_map = {
            "shl.b32": ("b32", 32, "ptxShl32"),
            "shr.u32": ("b32", 32, "ptxShrU32"),
            "shr.s32": ("b32", 32, "ptxShrS32'"),
            "shl.b64": ("b64", 64, "ptxShl64"),
            "shr.u64": ("b64", 64, "ptxShrU64"),
            "shr.s64": ("b64", 64, "ptxShrS64'"),
        }
        if opcode in shift_map:
            lty, w, fn = shift_map[opcode]
            e1, u1 = op_val(args[1], w)
            e2, u2 = op_val(args[2], 32)
            return wrap_pred(dst, lty, f"{fn} ({e1}) ({e2})", u1 + u2)

        # Funnel shifts & prmt & wide mul/mad & max
        if opcode == "shf.l.clamp.b32":
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            e3, u3 = op_val(args[3], 32)
            return wrap_pred(
                dst, "b32", f"ptxShfLClamp ({e1}) ({e2}) ({e3})", u1 + u2 + u3
            )
        if opcode == "shf.r.clamp.b32":
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            e3, u3 = op_val(args[3], 32)
            return wrap_pred(
                dst, "b32", f"ptxShfRClamp ({e1}) ({e2}) ({e3})", u1 + u2 + u3
            )
        if opcode == "prmt.b32":
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            e3, u3 = op_val(args[3], 32)
            return wrap_pred(dst, "b32", f"ptxPrmt ({e1}) ({e2}) ({e3})", u1 + u2 + u3)
        if opcode == "mul.wide.s32":
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            return wrap_pred(dst, "b64", f"ptxMulWideS32 ({e1}) ({e2})", u1 + u2)
        if opcode == "mad.wide.s32":
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            e3, u3 = op_val(args[3], 64)
            return wrap_pred(
                dst, "b64", f"ptxMadWideS32 ({e1}) ({e2}) ({e3})", u1 + u2 + u3
            )
        if opcode == "max.s64":
            e1, u1 = op_val(args[1], 64)
            e2, u2 = op_val(args[2], 64)
            return wrap_pred(dst, "b64", f"ptxMaxS64 ({e1}) ({e2})", u1 + u2)

        # FP32 binary ops
        f32_bin = {
            "add.rn.f32": "ptxAddF32",
            "sub.rn.f32": "ptxSubF32",
            "mul.rn.f32": "ptxMulF32",
            "max.f32": "ptxMaxF32",
            "max.NaN.f32": "ptxMaxNaNF32",
            "min.f32": "ptxMinF32",
        }
        if opcode in f32_bin:
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            return wrap_pred(dst, "b32", f"{f32_bin[opcode]} ({e1}) ({e2})", u1 + u2)

        # Predicates
        if opcode == "and.pred":
            return wrap_pred(
                dst,
                "pred",
                f"({reg_lean(args[1])} && {reg_lean(args[2])})",
                [args[1], args[2]],
            )
        if opcode == "or.pred":
            return wrap_pred(
                dst,
                "pred",
                f"({reg_lean(args[1])} || {reg_lean(args[2])})",
                [args[1], args[2]],
            )

        # selp
        if opcode in ("selp.b32", "selp.u32", "selp.s32", "selp.f32"):
            e1, u1 = op_val(args[1], 32)
            e2, u2 = op_val(args[2], 32)
            p = args[3]
            return wrap_pred(
                dst, "b32", f"if {reg_lean(p)} then ({e1}) else ({e2})", u1 + u2 + [p]
            )
        if opcode in ("selp.b64", "selp.u64", "selp.s64", "selp.f64"):
            e1, u1 = op_val(args[1], 64)
            e2, u2 = op_val(args[2], 64)
            p = args[3]
            return wrap_pred(
                dst, "b64", f"if {reg_lean(p)} then ({e1}) else ({e2})", u1 + u2 + [p]
            )

        # setp
        setp_map = {
            "setp.eq.b32": (32, "ptxSetpEq32"),
            "setp.eq.u32": (32, "ptxSetpEq32"),
            "setp.eq.s32": (32, "ptxSetpEq32"),
            "setp.ne.b32": (32, "ptxSetpNe32"),
            "setp.ne.u32": (32, "ptxSetpNe32"),
            "setp.ne.s32": (32, "ptxSetpNe32"),
            "setp.lt.u32": (32, "ptxSetpLtU32"),
            "setp.gt.u32": (32, "ptxSetpGtU32"),
            "setp.le.u32": (32, "ptxSetpLeU32"),
            "setp.ge.u32": (32, "ptxSetpGeU32"),
            "setp.lt.s32": (32, "ptxSetpLtS32"),
            "setp.gt.s32": (32, "ptxSetpGtS32"),
            "setp.eq.b64": (64, "ptxSetpEq64"),
            "setp.eq.u64": (64, "ptxSetpEq64"),
            "setp.eq.s64": (64, "ptxSetpEq64"),
            "setp.ne.b64": (64, "ptxSetpNe64"),
            "setp.ne.u64": (64, "ptxSetpNe64"),
            "setp.ne.s64": (64, "ptxSetpNe64"),
            "setp.lt.s64": (64, "ptxSetpLtS64"),
            "setp.gt.s64": (64, "ptxSetpGtS64"),
            "setp.lt.u64": (64, "ptxSetpLtU64"),
            "setp.gt.u64": (64, "ptxSetpGtU64"),
            "setp.eq.f32": (32, "ptxSetpEqF32"),
            "setp.ne.f32": (32, "ptxSetpNeF32"),
            "setp.neu.f32": (32, "ptxSetpNeuF32"),
            "setp.lt.f32": (32, "ptxSetpLtF32"),
            "setp.le.f32": (32, "ptxSetpLeF32"),
            "setp.gt.f32": (32, "ptxSetpGtF32"),
            "setp.ge.f32": (32, "ptxSetpGeF32"),
            "setp.geu.f32": (32, "ptxSetpGeuF32"),
            "setp.nan.f32": (32, "ptxSetpNanF32"),
        }
        if opcode in setp_map:
            w, fn = setp_map[opcode]
            e1, u1 = op_val(args[1], w)
            e2, u2 = op_val(args[2], w)
            return wrap_pred(dst, "pred", f"{fn} ({e1}) ({e2})", u1 + u2)

        if opcode == "bfi.b64":
            e1, u1 = op_val(args[1], 64)
            e2, u2 = op_val(args[2], 64)
            e3, u3 = op_val(args[3], 32)
            e4, u4 = op_val(args[4], 32)
            return wrap_pred(
                dst,
                "b64",
                f"ptxBfi64 ({e1}) ({e2}) ({e3}) ({e4})",
                u1 + u2 + u3 + u4,
            )

        raise RuntimeError(f"Unsupported PTX instruction in {name}: {raw}")

    def translate_callseq(blines: list[str]) -> Inst:
        # Parse st.param.{b,u,s,f}{64,32} [paramK], reg and [paramK+8], reg
        call_args: dict[tuple[int, int], str] = {}
        ret_m = ""
        ret_e = ""
        for bl in blines:
            bl = bl.rstrip(";").strip()
            ms = re.match(
                r"st\.param\.[busf](64|32)\s+\[param(\d+)(?:\+(\d+))?\],\s*(\S+)", bl
            )
            if ms:
                pnum = int(ms.group(2))
                off = int(ms.group(3) or "0")
                call_args[(pnum, off)] = ms.group(4)
            ml = re.match(
                r"ld\.param\.[busf](64|32)\s+(\S+),\s*\[retval0(?:\+(\d+))?\]", bl
            )
            if ml:
                off = int(ml.group(3) or "0")
                if off == 0:
                    ret_m = ml.group(2)
                else:
                    ret_e = ml.group(2)
        assert ret_m and ret_e, f"Unexpected callseq return in {name}: {blines}"
        uses: list[str] = []
        arg_exprs: list[str] = []
        for k in range(fb_arity):
            rm = call_args[(k, 0)]
            re_ = call_args[(k, 8)]
            uses.extend([rm, re_])
            arg_exprs.extend([reg_lean(rm), reg_lean(re_)])
        return Inst(
            kind="call",
            defs=[(ret_m, "b64"), (ret_e, "b32")],
            uses=uses,
            expr=f"fb {' '.join(arg_exprs)}",
        )

    # Build basic blocks
    fallthrough_idx = 0
    for item in flat:
        if isinstance(item, tuple) and item[0] == "CALLSEQ":
            cur.insts.append(translate_callseq(item[1]))
            continue
        assert isinstance(item, str)
        m_lbl = re.match(r"^(\$\w+):$", item)
        if m_lbl:
            lbl = m_lbl.group(1)
            if cur.insts or cur.label != lbl:
                # Fallthrough from previous block if it didn't end with jump/ret
                if not cur.insts or cur.insts[-1].kind not in ("jump", "ret"):
                    cur.succs.append(lbl)
                cur = Block(label=lbl)
                blocks.append(cur)
            continue
        inst = translate_inst(item)
        if inst is None:
            continue
        cur.insts.append(inst)
        if inst.kind == "branch":
            fallthrough_idx += 1
            ft_lbl = f"__ft_{fallthrough_idx}"
            cur.succs.append(inst.target)
            cur.succs.append(ft_lbl)
            cur = Block(label=ft_lbl)
            blocks.append(cur)
        elif inst.kind == "jump":
            cur.succs.append(inst.target)
            fallthrough_idx += 1
            cur = Block(label=f"__dead_{fallthrough_idx}")
            blocks.append(cur)
        elif inst.kind == "ret":
            pass

    # Drop unreachable empty dead blocks
    block_map = {b.label: b for b in blocks}
    reachable: list[str] = []
    seen: set[str] = set()

    def dfs(lbl: str) -> None:
        if lbl in seen:
            return
        seen.add(lbl)
        for s in block_map[lbl].succs:
            dfs(s)
        reachable.append(lbl)

    dfs("__entry__")
    # reachable is already in reverse topological order (post-order)!
    # Verify DAG (no cycle)
    pos = {lbl: idx for idx, lbl in enumerate(reachable)}
    for lbl in reachable:
        for s in block_map[lbl].succs:
            if pos[s] >= pos[lbl]:
                raise RuntimeError(f"Non-DAG cycle in {name}: {lbl} -> {s}")

    return reg_types, [block_map[lbl] for lbl in reachable]


def emit_lean_function(
    name: str, reg_types: dict[str, str], rtopo_blocks: list[Block]
) -> str:
    in_params, out_types, fb_arity = ENTRY_SPECS[name]
    ret_ty = " × ".join(LEAN_TYPE[t] for t in out_types)

    # Compute live-in registers per block (backward over DAG; rtopo_blocks is already sinks-first)
    live_in: dict[str, set[str]] = {}
    for b in rtopo_blocks:
        live: set[str] = set()
        for s in b.succs:
            live |= live_in[s]
        for inst in reversed(b.insts):
            for d, _ in inst.defs:
                live.discard(d)
            for u in inst.uses:
                if is_reg(u):
                    live.add(u)
        live_in[b.label] = live

    # Check entry live-ins must be empty (all registers defined before use)
    if live_in["__entry__"]:
        raise RuntimeError(
            f"Undefined registers live at entry of {name}: {sorted(live_in['__entry__'])}"
        )

    def bb_fn_name(lbl: str) -> str:
        return "bb_" + lbl.lstrip("$").lstrip("_")

    def sorted_live(lbl: str) -> list[str]:
        return sorted(live_in[lbl])

    sig_parts = [f"({p} : {LEAN_TYPE[t]})" for p, t in in_params]
    if fb_arity == 2:
        sig_parts.append(
            "(fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)"
        )

    out_lines: list[str] = []
    out_lines.append(f"def {name} {' '.join(sig_parts)} : {ret_ty} :=")

    # Emit helper `let bb_k ...` for all non-entry blocks in reverse topological order
    def emit_block_body(b: Block, indent: str) -> list[str]:
        blines: list[str] = []
        stored: dict[int, str] = {}
        for inst in b.insts:
            if inst.kind == "op":
                if len(inst.defs) == 1:
                    d, _ = inst.defs[0]
                    blines.append(f"{indent}let {reg_lean(d)} := {inst.expr}")
                else:
                    lhs = ", ".join(reg_lean(d) for d, _ in inst.defs)
                    blines.append(f"{indent}let ({lhs}) := {inst.expr}")
            elif inst.kind == "call":
                (dm, _), (de, _) = inst.defs
                blines.append(
                    f"{indent}let ({reg_lean(dm)}, {reg_lean(de)}) := {inst.expr}"
                )
            elif inst.kind == "store":
                stored[inst.store_slot] = reg_lean(inst.store_reg)
            elif inst.kind == "branch":
                cond = (
                    f"!{reg_lean(inst.pred)}" if inst.neg_pred else reg_lean(inst.pred)
                )
                t_args = " ".join(reg_lean(r) for r in sorted_live(inst.target))
                ft_lbl = b.succs[1]
                f_args = " ".join(reg_lean(r) for r in sorted_live(ft_lbl))
                t_call = f"{bb_fn_name(inst.target)} {t_args}".strip()
                f_call = f"{bb_fn_name(ft_lbl)} {f_args}".strip()
                blines.append(f"{indent}if {cond} then {t_call} else {f_call}")
                return blines
            elif inst.kind == "jump":
                t_args = " ".join(reg_lean(r) for r in sorted_live(inst.target))
                call = f"{bb_fn_name(inst.target)} {t_args}".strip()
                blines.append(f"{indent}{call}")
                return blines
            elif inst.kind == "ret":
                vals = [stored[k] for k in range(len(out_types))]
                ret_expr = vals[0] if len(vals) == 1 else "(" + ", ".join(vals) + ")"
                blines.append(f"{indent}{ret_expr}")
                return blines
        # Fallthrough to sole successor
        assert len(b.succs) == 1, (
            f"Block {b.label} in {name} missing terminator (succs={b.succs})"
        )
        nxt = b.succs[0]
        n_args = " ".join(reg_lean(r) for r in sorted_live(nxt))
        call = f"{bb_fn_name(nxt)} {n_args}".strip()
        blines.append(f"{indent}{call}")
        return blines

    for b in rtopo_blocks:
        if b.label == "__entry__":
            continue
        params = [
            f"({reg_lean(r)} : {LEAN_TYPE[reg_types[r]]})" for r in sorted_live(b.label)
        ]
        pstr = (" " + " ".join(params)) if params else ""
        out_lines.append(f"  let {bb_fn_name(b.label)}{pstr} : {ret_ty} :=")
        out_lines.extend(emit_block_body(b, "    "))

    entry_block = next(b for b in rtopo_blocks if b.label == "__entry__")
    out_lines.extend(emit_block_body(entry_block, "  "))
    return "\n".join(out_lines)


@app.command()
def main(
    ptx_file: Annotated[
        Path, typer.Argument(help="Input .ptx file emitted by nvcc --ptx")
    ],
    output: Annotated[
        Path, typer.Option("-o", "--output", help="Output Lean 4 file")
    ] = Path("proofs/Ufp64Proofs/PtxLifted.lean"),
    entries: Annotated[
        list[str] | None,
        typer.Option(
            "--entry", help="Specific ptx_ufp64_* entries to lift (defaults to all)"
        ),
    ] = None,
    namespace: Annotated[
        str,
        typer.Option("--namespace", help="Lean 4 namespace for lifted definitions"),
    ] = "Ufp64Proofs.PtxLifted",
) -> None:
    text = ptx_file.read_text(encoding="utf-8")
    wanted = set(entries) if entries else set(ENTRY_SPECS.keys())
    found = re.findall(
        r"\.visible \.entry (ptx_ufp64_\w+)\([^)]*\)\s*\{(.*?)\n\}", text, re.DOTALL
    )
    by_name = dict(found)
    missing = wanted - set(by_name.keys())
    if missing:
        raise typer.BadParameter(
            f"Missing PTX entries in {ptx_file}: {sorted(missing)}"
        )

    nvcc_ver = subprocess.run(
        ["nvcc", "--version"], text=True, capture_output=True, check=False
    ).stdout
    ver_line = next(
        (l.strip() for l in nvcc_ver.splitlines() if "release" in l), "nvcc"
    )

    parts = [
        "import Ufp64Proofs.PtxSem",
        "",
        "/-!",
        "# Mechanically lifted PTX for core `ufp64` operations",
        "",
        f"AUTO-GENERATED by `proofs/lift_ptx.py` from `nvcc -std=c++20 -O3 --ptx proofs/ptx_probe.cu` ({ver_line}).",
        "Do not edit by hand; regenerate via `proofs/verify.sh`.",
        "-/",
        "",
        f"namespace {namespace}",
        "",
        "open Ufp64Proofs.PtxSem",
        "",
    ]

    ordered = [k for k in ENTRY_SPECS if k in wanted]
    for name in ordered:
        reg_types, rtopo = parse_entry(name, by_name[name])
        parts.append(emit_lean_function(name, reg_types, rtopo))
        parts.append("")

    parts.append(f"end {namespace}")
    parts.append("")
    output.write_text("\n".join(parts), encoding="utf-8")
    typer.echo(f"Lifted {len(ordered)} PTX entries -> {output}")


if __name__ == "__main__":
    app()
