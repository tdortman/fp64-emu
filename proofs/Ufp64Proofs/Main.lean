import Ufp64Proofs

/-!
# Executable model-vs-GPU verification driver (`ufp64-verify`)

Reads test vectors emitted by the CUDA GPU harness (containing raw IEEE-754
binary64 inputs, actual `sm_120` hardware MUFU seeds `r0_q30` / `y0_q23` /
`s0_q23` / `second` / `d2`, and actual GPU `ufp64.cuh` outputs) and verifies:

1. Every `sm_120` MUFU seed satisfies the exact proved seed precondition
   (`RcpSeedValid`, `SqrtSeedValid`, `RsqrtSeedValid`).
2. Every Lean executable model (`ufp64FromDouble`, `ufp64ToDouble`, `ufp64Add`,
   `ufp64Sub`, `ufp64AddCancelling`, `ufp64Mul`, `ufp64Sqr`, `ufp64Fma`,
   `ufp64Rcp`, `ufp64Div`, `ufp64Sqrt`, `ufp64Rsqrt`, and multi-op `evalUfp64`
   chains) matches the GPU's `ufp64.cuh` output bit-for-bit on `(m, exp)` (for
   non-NaN results) and on `ufp64_to_double` (modulo NaN payload).
-/

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul
open Ufp64Proofs.Add
open Ufp64Proofs.Fma
open Ufp64Proofs.DivSqrt
open Ufp64Proofs.Sqrt
open Ufp64Proofs.Chain
open Ufp64Proofs.PureFma
open Ufp64Proofs.Cmp
open Ufp64Proofs.Round
open Ufp64Proofs.Cvt

namespace Ufp64Verify

def parseHexNat (s : String) : Except String Nat := do
  let s : String := if s.startsWith "0x" || s.startsWith "0X" then (s.drop 2).toString else s
  if s.isEmpty then throw "empty hex string"
  let mut acc : Nat := 0
  for c in s.toList do
    let d ←
      if '0' ≤ c && c ≤ '9' then pure (c.toNat - '0'.toNat)
      else if 'a' ≤ c && c ≤ 'f' then pure (c.toNat - 'a'.toNat + 10)
      else if 'A' ≤ c && c ≤ 'F' then pure (c.toNat - 'A'.toNat + 10)
      else throw s!"invalid hex char '{c}' in '{s}'"
    acc := acc * 16 + d
  pure acc

def parseHexBV64 (s : String) : Except String (BitVec 64) :=
  BitVec.ofNat 64 <$> parseHexNat s

def parseHexBV32 (s : String) : Except String (BitVec 32) :=
  BitVec.ofNat 32 <$> parseHexNat s

def parseIntStr (s : String) : Except String Int :=
  match s.toInt? with
  | some v => pure v
  | none => throw s!"invalid int '{s}'"

def parseNatStr (s : String) : Except String Nat :=
  match s.toNat? with
  | some v => pure v
  | none => throw s!"invalid nat '{s}'"

def parseBoolStr (s : String) : Except String Bool :=
  if s == "0" then pure false
  else if s == "1" then pure true
  else throw s!"invalid bool '{s}'"

def f32BitsToExp (bits : BitVec 32) : Except String Exp := do
  let u := bits.toNat
  if u == 0xFF800000 then pure .negInf
  else if u == 0x7F800000 then pure .posInf
  else if (u &&& 0x7F800000) == 0x7F800000 then pure .nan
  else if (u &&& 0x7FFFFFFF) == 0 then pure (.finite 0)
  else
    let sign := u >>> 31
    let be := (u >>> 23) &&& 0xFF
    let frac := u &&& 0x7FFFFF
    if be < 127 then
      throw s!"non-integer f32 exponent bits 0x{Nat.toDigits 16 u |> String.ofList}"
    let e := be - 127
    let mant := (1 <<< 23) ||| frac
    let mag : Nat :=
      if e ≥ 23 then mant <<< (e - 23)
      else mant >>> (23 - e)
    let v : Int := if sign == 1 then -(mag : Int) else (mag : Int)
    pure (.finite v)

def bitsEqB (x y : F64Bits) : Bool :=
  (Bits.isNaN (f := Format.binary64) x && Bits.isNaN (f := Format.binary64) y) || (x == y)

def bitsEq32B (x y : F32Bits) : Bool :=
  (Bits.isNaN (f := Format.binary32) x && Bits.isNaN (f := Format.binary32) y) || (x == y)

def hex32 (x : BitVec 32) : String :=
  let d := Nat.toDigits 16 x.toNat
  let pad := List.replicate (8 - d.length) '0'
  "0x" ++ String.ofList (pad ++ d)

def ufp64EqB (u v : Ufp64) : Bool :=
  match u.exp, v.exp with
  | .nan, .nan => true
  | _, _ => u.exp == v.exp && u.m == v.m

/-- Decidable checker mirroring `RcpSeedValid`. -/
def checkRcpSeed (bm : BitVec 64) (r0 : BitVec 32) : Bool :=
  let b := bm.toInt
  let r := r0.toInt
  (2 ^ 29 ≤ r.natAbs) && (r.natAbs ≤ 2 ^ 30) &&
  ((2 ^ 90 - b * r).natAbs ≤ 2 ^ 69)

/-- Decidable checker mirroring `SqrtSeedValid`. -/
def checkSqrtSeed (am : BitVec 64) (odd y0_q23 s0_q23 : Nat) (second : Int) : Bool :=
  let X : Int := am.toInt * (2 ^ odd : Int)
  let S0 : Int := (s0_q23 : Int) * 128
  let Y0 : Int := (y0_q23 : Int) * 128
  let R : Int := X - S0 * S0
  let s : Rat := (S0 : Rat) / ((2 ^ 30 : Nat) : Rat)
  let y : Rat := (Y0 : Rat) / ((2 ^ 30 : Nat) : Rat)
  let r : Rat := (R : Rat) / ((2 ^ 60 : Nat) : Rat)
  let t : Rat := r * y / 2
  let eps : Rat := s * y - 1
  let c_ex : Rat := -(t * (eps + t * y / 2)) * ((2 ^ 60 : Nat) : Rat)
  (2 ^ 22 ≤ y0_q23) && (y0_q23 ≤ 2 ^ 23) &&
  (2 ^ 23 ≤ s0_q23) && (s0_q23 ≤ 2 ^ 24) &&
  (R.natAbs ≤ 2 ^ 43) &&
  ((S0 * Y0 - 2 ^ 60).natAbs ≤ 2 ^ 40) &&
  decide (c_ex - 16 ≤ (second : Rat)) &&
  decide ((second : Rat) ≤ c_ex + 16)

/-- Decidable checker mirroring `RsqrtSeedValid`. -/
def checkRsqrtSeed (am : BitVec 64) (odd y0_q23 : Nat) (d2 : Int) : Bool :=
  let X : Int := am.toInt * (2 ^ odd : Int)
  let e_q106 : Int := 2 ^ 106 - X * (y0_q23 : Int) * (y0_q23 : Int)
  let e_ex : Rat := (e_q106 : Rat) / ((2 ^ 106 : Nat) : Rat)
  let d2_ex : Rat := (3 : Rat) / 8 * (e_ex * e_ex) * ((2 ^ 61 : Nat) : Rat)
  (2 ^ 22 ≤ y0_q23) && (y0_q23 ≤ 2 ^ 23) &&
  ((y0_q23 * y0_q23) * 2 ^ (17 + odd) < 2 ^ 64) &&
  (e_q106.natAbs ≤ 2 ^ 87) &&
  decide (d2_ex - 16 ≤ (d2 : Rat)) &&
  decide ((d2 : Rat) ≤ d2_ex + 16)

def hex64 (v : BitVec 64) : String :=
  let d := Nat.toDigits 16 v.toNat
  let pad := List.replicate (16 - d.length) '0'
  "0x" ++ String.ofList (pad ++ d)

def checkOutput (tag : String) (leanU : Ufp64) (gpuM : BitVec 64) (gpuExp : Exp)
    (gpuDbl : F64Bits) : Except String Unit := do
  let gpuU : Ufp64 := ⟨gpuM, gpuExp⟩
  let leanDbl := ufp64ToDouble leanU
  if !ufp64EqB leanU gpuU then
    throw s!"{tag}: Ufp64 mismatch: lean=({hex64 leanU.m}, {repr leanU.exp}) gpu=({hex64 gpuU.m}, {repr gpuU.exp})"
  if !bitsEqB leanDbl gpuDbl then
    throw s!"{tag}: double mismatch: lean={hex64 leanDbl} gpu={hex64 gpuDbl}"
  pure ()

structure Stats where
  total : Nat := 0
  seedsChecked : Nat := 0
  chainsChecked : Nat := 0

def processLine (lineNo : Nat) (line : String) (st : Stats) : Except String Stats := do
  let parts := line.splitOn " " |>.filter (· != "")
  if parts.isEmpty then return st
  let op := parts[0]!
  match op with
  | "UNPACK" =>
    -- UNPACK a_hex gpu_m gpu_exp_hex gpu_to_dbl
    let a ← parseHexBV64 parts[1]!
    let gm ← parseHexBV64 parts[2]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[3]!)
    let gd ← parseHexBV64 parts[4]!
    let u := ufp64FromDouble a
    checkOutput s!"L{lineNo} UNPACK({hex64 a})" u gm ge gd
    return { st with total := st.total + 1 }
  | "ADD" | "SUB" | "ADDC" | "MUL" =>
    -- OP a b wc1 wc2 gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let b ← parseHexBV64 parts[2]!
    let wc1 ← parseBoolStr parts[3]!
    let wc2 ← parseBoolStr parts[4]!
    let gm ← parseHexBV64 parts[5]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[6]!)
    let gd ← parseHexBV64 parts[7]!
    let ua := ufp64FromDouble a
    let ub := ufp64FromDouble b
    let res :=
      match op with
      | "ADD"  => ufp64PureAdd cudaPolicy ua ub wc1 wc2
      | "SUB"  => ufp64PureSub cudaPolicy ua ub wc1 wc2
      | "ADDC" => ufp64AddCancelling cudaPolicy ua ub wc1 wc2
      | _      => ufp64Mul cudaPolicy ua ub wc1 wc2
    checkOutput s!"L{lineNo} {op}({hex64 a},{hex64 b})" res gm ge gd
    return { st with total := st.total + 1 }
  | "SQR" =>
    -- SQR a wc1 wc2 gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let wc1 ← parseBoolStr parts[2]!
    let wc2 ← parseBoolStr parts[3]!
    let gm ← parseHexBV64 parts[4]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[5]!)
    let gd ← parseHexBV64 parts[6]!
    let res := ufp64Sqr cudaPolicy (ufp64FromDouble a) wc1 wc2
    checkOutput s!"L{lineNo} SQR({hex64 a})" res gm ge gd
    return { st with total := st.total + 1 }
  | "FMA" =>
    -- FMA a b c wc1 wc2 gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let b ← parseHexBV64 parts[2]!
    let c ← parseHexBV64 parts[3]!
    let wc1 ← parseBoolStr parts[4]!
    let _ ← parseBoolStr parts[5]!
    let gm ← parseHexBV64 parts[6]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[7]!)
    let gd ← parseHexBV64 parts[8]!
    let res := ufp64PureFma cudaPolicy (ufp64FromDouble a) (ufp64FromDouble b) (ufp64FromDouble c) wc1
    checkOutput s!"L{lineNo} FMA({hex64 a},{hex64 b},{hex64 c})" res gm ge gd
    return { st with total := st.total + 1 }
  | "PURE_FMA" =>
    -- PURE_FMA a b c wc1 gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let b ← parseHexBV64 parts[2]!
    let c ← parseHexBV64 parts[3]!
    let wc1 ← parseBoolStr parts[4]!
    let gm ← parseHexBV64 parts[5]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[6]!)
    let gd ← parseHexBV64 parts[7]!
    let res := ufp64PureFma cudaPolicy (ufp64FromDouble a) (ufp64FromDouble b) (ufp64FromDouble c) wc1
    checkOutput s!"L{lineNo} PURE_FMA({hex64 a},{hex64 b},{hex64 c})" res gm ge gd
    return { st with total := st.total + 1 }
  | "FMA_EXACT_INT" =>
    -- FMA_EXACT_INT a b c gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let b ← parseHexBV64 parts[2]!
    let c ← parseHexBV64 parts[3]!
    let gm ← parseHexBV64 parts[4]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[5]!)
    let gd ← parseHexBV64 parts[6]!
    let res := ufp64FmaExactInt cudaPolicy (ufp64FromDouble a) (ufp64FromDouble b) (ufp64FromDouble c)
    checkOutput s!"L{lineNo} FMA_EXACT_INT({hex64 a},{hex64 b},{hex64 c})" res gm ge gd
    return { st with total := st.total + 1 }
  | "RCP" =>
    -- RCP b r0_hex wc gpu_m gpu_exp gpu_dbl
    let b ← parseHexBV64 parts[1]!
    let r0 ← parseHexBV32 parts[2]!
    let wc ← parseBoolStr parts[3]!
    let gm ← parseHexBV64 parts[4]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[5]!)
    let gd ← parseHexBV64 parts[6]!
    let ub := ufp64FromDouble b
    let mut seeds := st.seedsChecked
    if let .finite _ := ub.exp then
      if !checkRcpSeed ub.m r0 then
        throw s!"L{lineNo} RCP({hex64 b}): RcpSeedValid FAILED for r0={r0.toInt}"
      seeds := seeds + 1
    let res := ufp64Rcp cudaPolicy ub r0 wc
    checkOutput s!"L{lineNo} RCP({hex64 b})" res gm ge gd
    return { st with total := st.total + 1, seedsChecked := seeds }
  | "DIV" =>
    -- DIV a b r0_hex wc gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let b ← parseHexBV64 parts[2]!
    let r0 ← parseHexBV32 parts[3]!
    let wc ← parseBoolStr parts[4]!
    let gm ← parseHexBV64 parts[5]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[6]!)
    let gd ← parseHexBV64 parts[7]!
    let ua := ufp64FromDouble a
    let ub := ufp64FromDouble b
    let mut seeds := st.seedsChecked
    if let .finite _ := ub.exp then
      if !checkRcpSeed ub.m r0 then
        throw s!"L{lineNo} DIV({hex64 a},{hex64 b}): RcpSeedValid FAILED for r0={r0.toInt}"
      seeds := seeds + 1
    let res := ufp64Div cudaPolicy ua ub r0 wc
    checkOutput s!"L{lineNo} DIV({hex64 a},{hex64 b})" res gm ge gd
    return { st with total := st.total + 1, seedsChecked := seeds }
  | "SQRT" =>
    -- SQRT a y0 s0 second gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let y0 ← parseNatStr parts[2]!
    let s0 ← parseNatStr parts[3]!
    let sec ← parseIntStr parts[4]!
    let gm ← parseHexBV64 parts[5]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[6]!)
    let gd ← parseHexBV64 parts[7]!
    let ua := ufp64FromDouble a
    let mut seeds := st.seedsChecked
    if let .finite _ := ua.exp then
      if 0 < ua.m.toInt then
        if !checkSqrtSeed ua.m (expOdd ua.exp) y0 s0 sec then
          throw s!"L{lineNo} SQRT({hex64 a}): SqrtSeedValid FAILED"
        seeds := seeds + 1
    let res := ufp64Sqrt ua y0 s0 sec
    checkOutput s!"L{lineNo} SQRT({hex64 a})" res gm ge gd
    return { st with total := st.total + 1, seedsChecked := seeds }
  | "RSQRT" =>
    -- RSQRT a y0 d2 gpu_m gpu_exp gpu_dbl
    let a ← parseHexBV64 parts[1]!
    let y0 ← parseNatStr parts[2]!
    let d2 ← parseIntStr parts[3]!
    let gm ← parseHexBV64 parts[4]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[5]!)
    let gd ← parseHexBV64 parts[6]!
    let ua := ufp64FromDouble a
    let mut seeds := st.seedsChecked
    if ua.exp != .nan && 0 < ua.m.toInt then
      if !checkRsqrtSeed ua.m (expOdd ua.exp) y0 d2 then
        throw s!"L{lineNo} RSQRT({hex64 a}): RsqrtSeedValid FAILED"
      seeds := seeds + 1
    let res := ufp64Rsqrt ua y0 d2
    checkOutput s!"L{lineNo} RSQRT({hex64 a})" res gm ge gd
    return { st with total := st.total + 1, seedsChecked := seeds }
  | "CHAIN" =>
    -- CHAIN a b c d e f wc_add1 wc_add2 wc_mul1 wc_mul2 y0 s0 sec r0 wc_div wc_fma1 wc_fma2 gpu_m gpu_exp gpu_dbl nat_dbl
    -- Evaluates: fma(add_cancelling(a, b), mul(c, d), div(e, sqrt(f)))
    let a ← parseHexBV64 parts[1]!
    let b ← parseHexBV64 parts[2]!
    let c ← parseHexBV64 parts[3]!
    let d ← parseHexBV64 parts[4]!
    let e ← parseHexBV64 parts[5]!
    let f ← parseHexBV64 parts[6]!
    let wca1 ← parseBoolStr parts[7]!
    let wca2 ← parseBoolStr parts[8]!
    let wcm1 ← parseBoolStr parts[9]!
    let wcm2 ← parseBoolStr parts[10]!
    let y0 ← parseNatStr parts[11]!
    let s0 ← parseNatStr parts[12]!
    let sec ← parseIntStr parts[13]!
    let r0 ← parseHexBV32 parts[14]!
    let wcd ← parseBoolStr parts[15]!
    let wcf1 ← parseBoolStr parts[16]!
    let wcf2 ← parseBoolStr parts[17]!
    let gm ← parseHexBV64 parts[18]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[19]!)
    let gd ← parseHexBV64 parts[20]!
    let nd ← parseHexBV64 parts[21]!
    let expr : Ufp64Expr :=
      .fma (.addCancelling (.val a) (.val b) wca1 wca2)
           (.mul (.val c) (.val d) wcm1 wcm2)
           (.div (.val e) (.sqrt (.val f) y0 s0 sec) r0 wcd)
           wcf1 wcf2
    let res := evalUfp64 cudaPolicy expr
    let ieee := evalIEEE cudaPolicy expr
    checkOutput s!"L{lineNo} CHAIN" res gm ge gd
    if !bitsEqB ieee nd then
      throw s!"L{lineNo} CHAIN: IEEEFloat.Spec vs GPU native double mismatch: spec={hex64 ieee} nat={hex64 nd}"
    if !bitsEqB (ufp64ToDouble res) ieee then
      throw s!"L{lineNo} CHAIN: Lean ufp64 vs IEEEFloat.Spec mismatch"
    return { st with total := st.total + 1, chainsChecked := st.chainsChecked + 1 }
  | "CMP_RAW" =>
    -- CMP_RAW am ae bm be flags fmin_m fmin_exp fmin_dbl fmax_m fmax_exp fmax_dbl
    let am ← parseHexBV64 parts[1]!
    let ae ← f32BitsToExp (← parseHexBV32 parts[2]!)
    let bm ← parseHexBV64 parts[3]!
    let be ← f32BitsToExp (← parseHexBV32 parts[4]!)
    let gflags ← parseNatStr parts[5]!
    let fmnM ← parseHexBV64 parts[6]!
    let fmnE ← f32BitsToExp (← parseHexBV32 parts[7]!)
    let fmnD ← parseHexBV64 parts[8]!
    let fmxM ← parseHexBV64 parts[9]!
    let fmxE ← f32BitsToExp (← parseHexBV32 parts[10]!)
    let fmxD ← parseHexBV64 parts[11]!
    let a : Ufp64 := ⟨am, ae⟩
    let b : Ufp64 := ⟨bm, be⟩
    let lflags : Nat :=
      (if ufp64IsNaN a then 1 else 0) +
      (if ufp64IsZero a then 2 else 0) +
      (if ufp64IsInf a then 4 else 0) +
      (if ufp64IsFinite a then 8 else 0) +
      (if ufp64Signbit a then 16 else 0) +
      (if ufp64Eq a b then 32 else 0) +
      (if ufp64Lt a b then 64 else 0) +
      (if ufp64Le a b then 128 else 0)
    if lflags != gflags then
      throw s!"L{lineNo} CMP_RAW({hex64 am},{repr ae},{hex64 bm},{repr be}): flags mismatch lean={lflags} gpu={gflags}"
    checkOutput s!"L{lineNo} CMP_RAW fmin({hex64 am},{repr ae},{hex64 bm},{repr be})" (ufp64Fmin a b) fmnM fmnE fmnD
    checkOutput s!"L{lineNo} CMP_RAW fmax({hex64 am},{repr ae},{hex64 bm},{repr be})" (ufp64Fmax a b) fmxM fmxE fmxD
    return { st with total := st.total + 1 }
  | "ROUND_RAW" =>
    -- ROUND_RAW am ae n tr_m tr_exp tr_dbl fl_m fl_exp fl_dbl ce_m ce_exp ce_dbl ld_m ld_exp ld_dbl
    let am ← parseHexBV64 parts[1]!
    let ae ← f32BitsToExp (← parseHexBV32 parts[2]!)
    let nInt ← parseIntStr parts[3]!
    let trM ← parseHexBV64 parts[4]!
    let trE ← f32BitsToExp (← parseHexBV32 parts[5]!)
    let trD ← parseHexBV64 parts[6]!
    let flM ← parseHexBV64 parts[7]!
    let flE ← f32BitsToExp (← parseHexBV32 parts[8]!)
    let flD ← parseHexBV64 parts[9]!
    let ceM ← parseHexBV64 parts[10]!
    let ceE ← f32BitsToExp (← parseHexBV32 parts[11]!)
    let ceD ← parseHexBV64 parts[12]!
    let ldM ← parseHexBV64 parts[13]!
    let ldE ← f32BitsToExp (← parseHexBV32 parts[14]!)
    let ldD ← parseHexBV64 parts[15]!
    let a : Ufp64 := ⟨am, ae⟩
    let nBV := BitVec.ofInt 32 nInt
    checkOutput s!"L{lineNo} ROUND_RAW trunc({hex64 am},{repr ae})" (ufp64Trunc a) trM trE trD
    checkOutput s!"L{lineNo} ROUND_RAW floor({hex64 am},{repr ae})" (ufp64Floor a) flM flE flD
    checkOutput s!"L{lineNo} ROUND_RAW ceil({hex64 am},{repr ae})" (ufp64Ceil a) ceM ceE ceD
    checkOutput s!"L{lineNo} ROUND_RAW ldexp({hex64 am},{repr ae},{nInt})" (ufp64Ldexp a nBV) ldM ldE ldD
    return { st with total := st.total + 1 }
  | "CVT_FROM_I32" | "CVT_FROM_U32" | "CVT_FROM_F32" =>
    let k ← parseHexBV32 parts[1]!
    let gm ← parseHexBV64 parts[2]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[3]!)
    let gd ← parseHexBV64 parts[4]!
    let res :=
      match op with
      | "CVT_FROM_I32" => ufp64FromInt k
      | "CVT_FROM_U32" => ufp64FromUint k
      | _              => ufp64FromFloat k
    checkOutput s!"L{lineNo} {op}({hex32 k})" res gm ge gd
    return { st with total := st.total + 1 }
  | "CVT_FROM_I64" | "CVT_FROM_U64" =>
    let k ← parseHexBV64 parts[1]!
    let gm ← parseHexBV64 parts[2]!
    let ge ← f32BitsToExp (← parseHexBV32 parts[3]!)
    let gd ← parseHexBV64 parts[4]!
    let res :=
      match op with
      | "CVT_FROM_I64" => ufp64FromInt64 k
      | _              => ufp64FromUint64 k false
    checkOutput s!"L{lineNo} {op}({hex64 k})" res gm ge gd
    return { st with total := st.total + 1 }
  | "CVT_TO_RAW" =>
    -- CVT_TO_RAW am ae i32 u32 i64 u64 f32
    let am ← parseHexBV64 parts[1]!
    let ae ← f32BitsToExp (← parseHexBV32 parts[2]!)
    let gi32 ← parseHexBV32 parts[3]!
    let gu32 ← parseHexBV32 parts[4]!
    let gi64 ← parseHexBV64 parts[5]!
    let gu64 ← parseHexBV64 parts[6]!
    let gf32 ← parseHexBV32 parts[7]!
    let a : Ufp64 := ⟨am, ae⟩
    let li32 := ufp64ToIntTrunc a
    let lu32 := ufp64ToUintTrunc a
    let li64 := ufp64ToInt64Trunc a
    let lu64 := ufp64ToUint64Trunc a
    let lf32 := ufp64ToFloat a
    if li32 != gi32 then
      throw s!"L{lineNo} CVT_TO_RAW({hex64 am},{repr ae}) i32: lean={hex32 li32} gpu={hex32 gi32}"
    if lu32 != gu32 then
      throw s!"L{lineNo} CVT_TO_RAW({hex64 am},{repr ae}) u32: lean={hex32 lu32} gpu={hex32 gu32}"
    if li64 != gi64 then
      throw s!"L{lineNo} CVT_TO_RAW({hex64 am},{repr ae}) i64: lean={hex64 li64} gpu={hex64 gi64}"
    if lu64 != gu64 then
      throw s!"L{lineNo} CVT_TO_RAW({hex64 am},{repr ae}) u64: lean={hex64 lu64} gpu={hex64 gu64}"
    if !bitsEq32B lf32 gf32 then
      throw s!"L{lineNo} CVT_TO_RAW({hex64 am},{repr ae}) f32: lean={hex32 lf32} gpu={hex32 gf32}"
    return { st with total := st.total + 1 }
  | _ => throw s!"L{lineNo}: unknown op '{op}'"

end Ufp64Verify

def main (args : List String) : IO UInt32 := do
  let content ←
    match args with
    | [path] => IO.FS.readFile path
    | _ =>
      let stdin ← IO.getStdin
      stdin.readToEnd
  let lines := content.splitOn "\n"
  let mut st : Ufp64Verify.Stats := {}
  let mut lineNo : Nat := 0
  for line in lines do
    lineNo := lineNo + 1
    let trimmed := line.trimAscii.toString
    if trimmed.isEmpty || trimmed.startsWith "#" then continue
    match Ufp64Verify.processLine lineNo trimmed st with
    | .ok st' => st := st'
    | .error err =>
      IO.eprintln s!"FAIL: {err}"
      return 1
  if st.total == 0 then
    IO.eprintln "FAIL: no vectors in input"
    return 1
  IO.println s!"PASS: {st.total} vectors verified ({st.seedsChecked} MUFU seeds checked, {st.chainsChecked} unpacked chains checked)"
  return 0
