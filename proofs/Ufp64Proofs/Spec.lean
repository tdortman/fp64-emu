import IEEEFloat
import Ufp64Proofs.Ptx

/-!
# IEEE-754 binary64 specification (via `IEEEFloat`) and `ufp64` representation contract

Uses `kim-em/lean-hardware-float` (`IEEEFloat`) as the authoritative IEEE-754
binary64 specification:
- `F64Bits := BitVec 64` (definitionally `IEEEFloat.Bits IEEEFloat.Format.binary64`)
- `bitsEq`: bit-for-bit equality of binary64 encodings up to NaN payload
- `StdPolicy P`: any lawful non-flushing IEEE-754 policy (covers CUDA PTX, x86-64, AArch64),
  witnessed by `cudaPolicy`
- `Exp`, `Ufp64`, `Ufp64.Valid`
- Exact models `ufp64FromDouble` and `ufp64ToDouble` matching `include/fp64_emu/ufp64.cuh`
- Proofs of `ufp64FromDouble_valid`, `ufp64ToDouble_fromDouble`, `ufp64ToDouble_finite_decode`,
  `ufp64ToDouble_rat`, and unified nearest-even rounding bridge lemmas using
  `IEEEFloat.RoundInterval.roundBits_ne_eq_iff`.
-/

namespace Ufp64Proofs.Spec

open IEEEFloat
open Ufp64Proofs.Ptx

/-! ## Binary64 aliases and standard non-flushing IEEE-754 policies -/

abbrev F64Bits := BitVec 64

def b64QNaN : F64Bits := 0x7FF8000000000000#64

/-- Bit-for-bit equality of IEEE-754 binary64 encodings, ignoring NaN payloads. -/
def bitsEq (x y : F64Bits) : Prop :=
  (Bits.isNaN (f := Format.binary64) x = true ∧ Bits.isNaN (f := Format.binary64) y = true) ∨ x = y

theorem bitsEq_refl (x : F64Bits) : bitsEq x x := Or.inr rfl

theorem bitsEq_symm {x y : F64Bits} (h : bitsEq x y) : bitsEq y x := by
  rcases h with ⟨hx, hy⟩ | rfl
  · exact Or.inl ⟨hy, hx⟩
  · exact Or.inr rfl

theorem bitsEq_trans {x y z : F64Bits} (h1 : bitsEq x y) (h2 : bitsEq y z) : bitsEq x z := by
  rcases h1 with ⟨hx, hy⟩ | rfl
  · rcases h2 with ⟨_, hz⟩ | rfl
    · exact Or.inl ⟨hx, hz⟩
    · exact Or.inl ⟨hx, hy⟩
  · exact h2

theorem bitsEq_of_isNaN {x y : F64Bits}
    (hx : Bits.isNaN (f := Format.binary64) x = true)
    (hy : Bits.isNaN (f := Format.binary64) y = true) : bitsEq x y :=
  Or.inl ⟨hx, hy⟩

theorem b64QNaN_isNaN : Bits.isNaN (f := Format.binary64) b64QNaN = true := by decide

/-- Standard IEEE-754 binary64 policy: lawful NaN propagation (propagating any NaN input
to a NaN output, and returning `none` when no input is NaN), with neither input nor output
subnormal flushing on `binary64`. Holds for CUDA PTX FP64, x86-64 SSE/AVX (unflushed),
and AArch64 (FZ=0). -/
structure StdPolicy (P : Policy) : Prop where
  nan_lawful : P.nan.Lawful
  nan1_some : ∀ (a : Bits Format.binary64), a.isNaN = true →
    ∃ r, P.nan.nan1 a = some r ∧ r.1.isNaN = true
  nan2_some : ∀ (a b : Bits Format.binary64), (a.isNaN = true ∨ b.isNaN = true) →
    ∃ r, P.nan.nan2 a b = some r ∧ r.1.isNaN = true
  nan3_some : ∀ (x y z : Bits Format.binary64),
    (x.isNaN = true ∨ y.isNaN = true ∨ z.isNaN = true) →
    ∃ r, P.nan.nan3 x y z = some r ∧ r.1.isNaN = true
  no_flush_in : P.flushInput Format.binary64 = none
  no_flush_out : P.flushOutput Format.binary64 = none

/-- Concrete CUDA PTX canonical-NaN policy witnessing that `StdPolicy` is inhabited. -/
def cudaNaNRules : NaNRules where
  nan1 {f} a :=
    if a.isNaN then some (encode (Value.nan false (Value.quietBit f)), { invalid := a.isSNaN })
    else none
  nan2 {f} a b :=
    if a.isNaN || b.isNaN then
      some (encode (Value.nan false (Value.quietBit f)), { invalid := a.isSNaN || b.isSNaN })
    else none
  nan3 {f} x y z :=
    if x.isNaN || y.isNaN || z.isNaN then
      some (encode (Value.nan false (Value.quietBit f)),
            { invalid := x.isSNaN || y.isSNaN || z.isSNaN })
    else none
  defaultNaN f := encode (Value.nan false (Value.quietBit f))
  convert _ dst a := (encode (Value.nan false (Value.quietBit dst)), { invalid := a.isSNaN })

def cudaPolicy : Policy where
  nan := cudaNaNRules
  fmaZeroInfQNaN := true
  tininess := .afterRounding
  denormalOperand := false
  flushInput _ := none
  flushOutput _ := none
  exactTinyUnderflow := false
  convertHook _ _ _ _ := none
  intInvalid _ _ _ := (0, { invalid := true })

private theorem cuda_defaultNaN_isNaN (f : Format) (hf : f.WF) :
    (encode (Value.nan false (Value.quietBit f)) : Bits f).isNaN = true := by
  have hqb_pos : 0 < Value.quietBit f := Nat.two_pow_pos _
  have hqb_lt : Value.quietBit f < 2 ^ f.fracBits := by
    unfold Value.quietBit Format.fracBits
    have := hf.2
    exact Nat.pow_lt_pow_right (by decide) (by lia)
  have hv : (Value.nan false (Value.quietBit f) : Value f).Valid := ⟨hqb_pos, hqb_lt⟩
  show (decode (encode (Value.nan false (Value.quietBit f) : Value f))).isNaN = true
  rw [decode_encode hv]; rfl

theorem cudaPolicy_std : StdPolicy cudaPolicy where
  nan_lawful := {
    nan1_none := fun a ha => by simp [cudaPolicy, cudaNaNRules, ha]
    nan2_none := fun a b ha hb => by simp [cudaPolicy, cudaNaNRules, ha, hb]
    nan3_none := fun x y z hx hy hz => by simp [cudaPolicy, cudaNaNRules, hx, hy, hz]
    defaultNaN_isNaN := cuda_defaultNaN_isNaN
  }
  nan1_some := fun a ha => by
    refine ⟨(encode (Value.nan false (Value.quietBit Format.binary64)), { invalid := a.isSNaN }),
            ?_, cuda_defaultNaN_isNaN Format.binary64 Format.binary64_wf⟩
    simp [cudaPolicy, cudaNaNRules, ha]
  nan2_some := fun a b hab => by
    refine ⟨(encode (Value.nan false (Value.quietBit Format.binary64)),
             { invalid := a.isSNaN || b.isSNaN }),
            ?_, cuda_defaultNaN_isNaN Format.binary64 Format.binary64_wf⟩
    rcases hab with ha | hb
    · simp [cudaPolicy, cudaNaNRules, ha]
    · simp [cudaPolicy, cudaNaNRules, hb]
  nan3_some := fun x y z hxyz => by
    refine ⟨(encode (Value.nan false (Value.quietBit Format.binary64)),
             { invalid := x.isSNaN || y.isSNaN || z.isSNaN }),
            ?_, cuda_defaultNaN_isNaN Format.binary64 Format.binary64_wf⟩
    rcases hxyz with hx | hy | hz
    · simp [cudaPolicy, cudaNaNRules, hx]
    · simp [cudaPolicy, cudaNaNRules, hy]
    · simp [cudaPolicy, cudaNaNRules, hz]
  no_flush_in := rfl
  no_flush_out := rfl

/-! ## `StdPolicy` simplification lemmas for `IEEEFloat` operations -/

theorem roundWith_fst_indep (t : Tininess) (f : Format) (rm : RoundingMode) (q : Rat) :
    (roundWith t f rm q).1 = (round f rm q).1 := by
  unfold round roundWith
  by_cases h0 : q = 0
  · simp [h0]
  · simp only [h0, ↓reduceIte, apply_ite Prod.fst]

theorem stdPolicy_roundBits_fst {P : Policy} (hP : StdPolicy P) (q : Rat) :
    (P.roundBits Format.binary64 .nearestEven q).1 =
    (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 := by
  unfold Policy.roundBits Policy.round
  rw [hP.no_flush_out, RoundInterval.roundBits_fst]
  dsimp only
  cases (P.exactTinyUnderflow && P.isTiny Format.binary64 .nearestEven q) <;>
    simp only [Bool.cond_false, Bool.cond_true, roundWith_fst_indep]

theorem stdPolicy_finite_fst {P : Policy} (hP : StdPolicy P) (q : Rat) (zs : Bool) :
    (P.finite Format.binary64 .nearestEven q zs).1 =
    if q = 0 then Spec.zero Format.binary64 zs
    else (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 := by
  unfold Policy.finite Spec.zero
  split
  · rfl
  · exact stdPolicy_roundBits_fst hP q

theorem stdPolicy_invalid_isNaN {P : Policy} (hP : StdPolicy P) :
    (P.invalid Format.binary64).1.isNaN = true :=
  hP.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf

/-! ## Binary64 bit-field helpers -/

theorem b64_sign_eq_msb (x : F64Bits) : Bits.sign (f := Format.binary64) x = x.msb := by
  unfold Bits.sign
  have h1 : Format.binary64.e + Format.binary64.fracBits = 63 := by decide
  rw [h1, BitVec.msb_eq_toInt]
  have hx : x.toNat < 2 ^ 64 := x.isLt
  have hxi := BitVec.toInt_eq_toNat_cond x
  change (x.toNat / 2 ^ 63 % 2 == 1) = decide (x.toInt < 0)
  by_cases h : x.toInt < 0
  · simp only [h, decide_true, beq_iff_eq]
    split at hxi <;> omega
  · simp only [h, decide_false, beq_eq_false_iff_ne]
    split at hxi <;> omega

theorem b64_bexp_eq (x : F64Bits) :
    Bits.bexp (f := Format.binary64) x = ((hi32 x >>> 20) &&& 0x7FF#32).toNat := by
  unfold Bits.bexp
  have he : Format.binary64.e = 11 := rfl
  have hf : Format.binary64.fracBits = 52 := rfl
  rw [he, hf, BitVec.toNat_and, BitVec.toNat_ushiftRight, hi32_toNat, Nat.shiftRight_eq_div_pow]
  have hmask : (0x7FF#32).toNat = 2 ^ 11 - 1 := by decide
  rw [hmask, Nat.and_two_pow_sub_one_eq_mod]
  change x.toNat / 2 ^ 52 % 2 ^ 11 = x.toNat / 2 ^ 32 / 2 ^ 20 % 2 ^ 11
  have hx : x.toNat < 2 ^ 64 := x.isLt
  omega

theorem b64_frac_eq (x : F64Bits) :
    Bits.frac (f := Format.binary64) x = (x &&& 0x000FFFFFFFFFFFFF#64).toNat := by
  unfold Bits.frac
  have hf : Format.binary64.fracBits = 52 := rfl
  rw [hf, BitVec.toNat_and]
  have hmask : (0x000FFFFFFFFFFFFF#64).toNat = 2 ^ 52 - 1 := by decide
  rw [hmask, Nat.and_two_pow_sub_one_eq_mod]
  rfl

theorem b64_hi_msb_eq_sign (x : F64Bits) : (hi32 x).msb = Bits.sign (f := Format.binary64) x := by
  rw [b64_sign_eq_msb, BitVec.msb_eq_toInt, BitVec.msb_eq_toInt]
  have h1 := BitVec.toInt_eq_toNat_cond (hi32 x)
  have h2 := BitVec.toInt_eq_toNat_cond x
  rw [hi32_toNat] at h1
  have hx : x.toNat < 2 ^ 64 := x.isLt
  split at h1 <;> split at h2 <;> simp <;> omega

theorem b64_zero_bits (s : Bool) :
    (Spec.zero Format.binary64 s : F64Bits) =
      if s then 0x8000000000000000#64 else 0#64 := by
  apply BitVec.eq_of_toNat_eq
  unfold Spec.zero Value.zero
  rw [encode_eq_encodeFields, encodeFields, Bits.toNat_ofFields (by decide) (by decide)]
  cases s <;> decide

theorem b64_inf_bits (s : Bool) :
    (Spec.inf Format.binary64 s : F64Bits) =
      if s then 0xFFF0000000000000#64 else 0x7FF0000000000000#64 := by
  apply BitVec.eq_of_toNat_eq
  unfold Spec.inf
  rw [encode_eq_encodeFields, encodeFields, Bits.toNat_ofFields (by decide) (by decide)]
  cases s <;> decide

private theorem bv64_or_sign_eq_add (y : BitVec 64)
    (hy : BitVec.ult y 0x8000000000000000#64 = true) :
    (0x8000000000000000#64 ||| y) = 0x8000000000000000#64 + y := by
  bv_decide

theorem b64_finite_bits (s : Bool) (be m : Nat) (hbe : be < 2047) (hm : m < 2 ^ 52) :
    (encode (Value.finite s be m : Value Format.binary64) : F64Bits) =
      (if s then 0x8000000000000000#64 else 0#64) |||
      BitVec.ofNat 64 (be * 2 ^ 52 + m) := by
  apply BitVec.eq_of_toNat_eq
  have hbe' : be < 2 ^ Format.binary64.e := by change be < 2048; omega
  have hm' : m < 2 ^ Format.binary64.fracBits := hm
  rw [encode_eq_encodeFields, encodeFields, Bits.toNat_ofFields hbe' hm']
  have hlt : be * 2 ^ 52 + m < 2 ^ 63 := by omega
  have hbf : Format.binary64.e + Format.binary64.fracBits = 63 := rfl
  have hff : Format.binary64.fracBits = 52 := rfl
  rw [hbf, hff]
  let y : BitVec 64 := BitVec.ofNat 64 (be * 2 ^ 52 + m)
  have hy_nat : y.toNat = be * 2 ^ 52 + m := by
    simp only [y, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega : be * 2 ^ 52 + m < 2 ^ 64)]
  cases s
  · simp only [Bool.false_eq_true, ↓reduceIte, Nat.zero_add]
    change be * 2 ^ 52 + m = (0#64 ||| y).toNat
    rw [BitVec.toNat_or, hy_nat]
    have h0 : (0#64).toNat = 0 := by decide
    rw [h0, Nat.zero_or]
  · simp only [↓reduceIte]
    have hult : BitVec.ult y 0x8000000000000000#64 = true := by
      simp only [BitVec.ult, decide_eq_true_eq, hy_nat]
      have h8 : (0x8000000000000000#64).toNat = 2 ^ 63 := by decide
      rw [h8]; exact hlt
    change 2 ^ 63 + be * 2 ^ 52 + m = (0x8000000000000000#64 ||| y).toNat
    rw [bv64_or_sign_eq_add y hult, BitVec.toNat_add, hy_nat]
    have h8 : (0x8000000000000000#64).toNat = 2 ^ 63 := by decide
    rw [h8]; omega

/-! ## `Exp` and `Ufp64` representation and contract -/

/-- Extended integer exponent held in an FP32 register in `ufp64.cuh`. -/
inductive Exp where
  | finite (e : Int)
  | negInf
  | posInf
  | nan
  deriving DecidableEq, Repr

def Exp.add : Exp → Exp → Exp
  | .nan, _ | _, .nan => .nan
  | .negInf, .posInf | .posInf, .negInf => .nan
  | .negInf, _ | _, .negInf => .negInf
  | .posInf, _ | _, .posInf => .posInf
  | .finite a, .finite b => .finite (a + b)

def Exp.sub : Exp → Exp → Exp
  | .nan, _ | _, .nan => .nan
  | .posInf, .posInf | .negInf, .negInf => .nan
  | .posInf, _ | _, .negInf => .posInf
  | .negInf, _ | _, .posInf => .negInf
  | .finite a, .finite b => .finite (a - b)

def Exp.maxNaN : Exp → Exp → Exp
  | .nan, _ | _, .nan => .nan
  | .posInf, _ | _, .posInf => .posInf
  | .negInf, b => b
  | a, .negInf => a
  | .finite a, .finite b => .finite (max a b)

def Exp.lt : Exp → Exp → Bool
  | .nan, _ | _, .nan => false
  | .negInf, .negInf | .posInf, .posInf => false
  | .negInf, _ | _, .posInf => true
  | .posInf, _ | _, .negInf => false
  | .finite a, .finite b => decide (a < b)

def Exp.eq : Exp → Exp → Bool
  | .negInf, .negInf => true
  | .posInf, .posInf => true
  | .finite a, .finite b => decide (a = b)
  | _, _ => false

def Exp.shiftCount : Exp → Nat
  | .finite d => d.natAbs
  | _ => 0x7F800000

def Exp.absLt (e : Exp) (bound : Int) : Bool :=
  match e with
  | .finite v => decide (-bound < v ∧ v < bound)
  | _ => false

def Exp.absLtInf : Exp → Bool
  | .finite _ => true
  | _ => false

def Exp.gtNegInf : Exp → Bool
  | .finite _ | .posInf => true
  | _ => false

structure Ufp64 where
  m : BitVec 64
  exp : Exp
  deriving DecidableEq, Repr

def kUfp64One : BitVec 64 := 0x1000000000000000#64 -- 2^60

/-- Exact `ufp64` representation invariant:
- For `finite`, `negInf`, `posInf`: `|m| ∈ [2^60, 2^61]` and low 8 bits of `m` are zero.
- For `finite e`: `e ∈ [-1075, 1023]`, value `< 2^1024`, and subnormals (`e < -1022`)
  are exact multiples of `2^(-1074)` (i.e. `2^(-1014 - e) ∣ |m|`; for `e = -1075` this forces
  `|m| = 2^61`, representing `±DBL_TRUE_MIN = ±2^(-1074)` as produced by `ufp64_add_cancelling`).
- For `nan`: `m` is unconstrained (ignored). -/
def Ufp64.Valid (u : Ufp64) : Prop :=
  match u.exp with
  | .nan => True
  | .negInf | .posInf =>
      2 ^ 60 ≤ u.m.toInt.natAbs ∧ u.m.toInt.natAbs ≤ 2 ^ 61 ∧ (u.m &&& 0xFF#64) = 0#64
  | .finite e =>
      2 ^ 60 ≤ u.m.toInt.natAbs ∧ u.m.toInt.natAbs ≤ 2 ^ 61 ∧ (u.m &&& 0xFF#64) = 0#64 ∧
      -1075 ≤ e ∧ e ≤ 1023 ∧
      (e = 1023 → u.m.toInt.natAbs < 2 ^ 61) ∧
      (e < -1022 → (2 ^ (-1014 - e).toNat : Nat) ∣ u.m.toInt.natAbs)

theorem ufp64_low8_zero_iff (m : BitVec 64) :
    (m &&& 0xFF#64) = 0#64 ↔ 256 ∣ m.toInt.natAbs := by
  have hm := BitVec.toInt_eq_toNat_cond m
  have hml := m.isLt
  have hmask : (m &&& 0xFF#64).toNat = m.toNat % 256 := by
    rw [BitVec.toNat_and]
    have hff : (0xFF#64).toNat = 2 ^ 8 - 1 := by decide
    rw [hff, Nat.and_two_pow_sub_one_eq_mod]
  constructor
  · intro h
    have h0 : m.toNat % 256 = 0 := by
      have := congrArg BitVec.toNat h
      rw [hmask] at this; exact this
    split at hm <;> omega
  · intro h
    apply BitVec.eq_of_toNat_eq
    rw [hmask]
    change m.toNat % 256 = 0
    split at hm <;> omega

theorem ufp64_abs_eq (m : BitVec 64) (hlo : -(2 ^ 63 : Int) < m.toInt) :
    let s64 : BitVec 64 := m.sshiftRight 63
    let mag : BitVec 64 := (m ^^^ s64) - s64
    mag.toNat = m.toInt.natAbs ∧
    (s64 &&& 0x8000000000000000#64) = (if m.msb then 0x8000000000000000#64 else 0#64) := by
  intro s64 mag
  have hs_toInt : s64.toInt = m.toInt / (2 ^ 63 : Int) := by
    change (m.sshiftRight 63).toInt = _
    rw [BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow, Int.natCast_pow]; rfl
  have ⟨_, hm_hi⟩ := bv64_toInt_bounds m
  have hmsb := BitVec.msb_eq_toInt (x := m)
  by_cases hneg : m.toInt < 0
  · have hs : s64 = -1#64 := by
      apply BitVec.eq_of_toInt_eq
      rw [hs_toInt]
      change m.toInt / (2 ^ 63 : Int) = -1
      omega
    have hmag_eq : mag = -m := by dsimp [mag]; rw [hs]; bv_decide
    have hm_nat : m.toNat = (m.toInt + 2 ^ 64).toNat := by
      have := BitVec.toInt_eq_toNat_cond m; split at this <;> omega
    have hmag_nat : mag.toNat = m.toInt.natAbs := by
      rw [hmag_eq, BitVec.toNat_neg]; omega
    refine ⟨hmag_nat, ?_⟩
    rw [hs, hmsb]; simp only [hneg, decide_true, ↓reduceIte]; bv_decide
  · have hs : s64 = 0#64 := by
      apply BitVec.eq_of_toInt_eq
      rw [hs_toInt]
      change m.toInt / (2 ^ 63 : Int) = 0
      omega
    have hmag_eq : mag = m := by dsimp [mag]; rw [hs]; bv_decide
    have hmag_nat : mag.toNat = m.toInt.natAbs := by
      rw [hmag_eq]
      have := BitVec.toInt_eq_toNat_cond m; split at this <;> omega
    refine ⟨hmag_nat, ?_⟩
    rw [hs, hmsb]; simp only [hneg, decide_false, Bool.false_eq_true, ↓reduceIte]; bv_decide

/-! ## Exact models of `ufp64_from_double` and `ufp64_to_double` -/

def ufp64FromDouble (x : F64Bits) : Ufp64 :=
  let hi := hi32 x
  let lo := lo32 x
  let rawE := (hi >>> 20) &&& 0x7FF#32
  let neg := hi.msb
  let mHi := (((hi &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo >>> 24)
  let mLo := lo <<< 8
  let magNorm := makeI64 mLo mHi
  if rawE.toNat - 1 < 0x7FE ∧ rawE.toNat ≥ 1 then
    let m := if neg then -magNorm else magNorm
    ⟨m, .finite ((rawE.toNat : Int) - 1023)⟩
  else
    let frac := x &&& 0x000FFFFFFFFFFFFF#64
    if rawE ≠ 0#32 then
      let exp := if frac ≠ 0#64 then Exp.nan else Exp.posInf
      ⟨if neg then -magNorm else magNorm, exp⟩
    else if frac = 0#64 then
      ⟨if neg then -magNorm else magNorm, .negInf⟩
    else
      let lz := clz64 frac
      let magSub := frac <<< (lz - 3)
      ⟨if neg then -magSub else magSub, .finite (-1011 - (lz : Int))⟩

def ufp64ToDouble (u : Ufp64) : F64Bits :=
  let s64 : BitVec 64 := u.m.sshiftRight 63
  let mag : BitVec 64 := (u.m ^^^ s64) - s64
  let signBit : BitVec 64 := s64 &&& 0x8000000000000000#64
  match u.exp with
  | .nan => b64QNaN
  | .posInf => signBit ||| 0x7FF0000000000000#64
  | .negInf => signBit
  | .finite e =>
      let biased : BitVec 32 := BitVec.ofInt 32 (e + 1023)
      if (biased - 1#32).toNat < 2046 then
        let bits := ((BitVec.setWidth 64 (biased - 1#32)) <<< 52) + (mag >>> 8)
        signBit ||| bits
      else if e > 0 then
        signBit ||| 0x7FF0000000000000#64
      else
        signBit ||| (mag >>> (-1014 - e).toNat)

theorem ufp64FromDouble_magNorm_eq (x : F64Bits) :
    let hi := hi32 x
    let lo := lo32 x
    let mHi := (((hi &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo >>> 24)
    let mLo := lo <<< 8
    (makeI64 mLo mHi).toNat = (2 ^ 52 + Bits.frac (f := Format.binary64) x) * 256 := by
  intro hi lo mHi mLo
  have hm := makeI64_toNat mLo mHi
  have hmlo : mLo.toNat = (lo.toNat % 2 ^ 24) * 256 := by
    simp only [mLo, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
    have := lo.isLt; omega
  have hmhi_add : mHi = (((hi &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) + (lo >>> 24) := by
    dsimp [mHi]; bv_decide
  have hhi_mask : ((hi &&& 0x000FFFFF#32) ||| 0x00100000#32).toNat = 2 ^ 20 + hi.toNat % 2 ^ 20 := by
    have h_and : (hi &&& 0x000FFFFF#32).toNat = hi.toNat % 2 ^ 20 := by
      rw [BitVec.toNat_and]
      have hff : (0x000FFFFF#32).toNat = 2 ^ 20 - 1 := by decide
      rw [hff, Nat.and_two_pow_sub_one_eq_mod]
    have h_add : ((hi &&& 0x000FFFFF#32) ||| 0x00100000#32) =
        (hi &&& 0x000FFFFF#32) + 0x00100000#32 := by bv_decide
    rw [h_add, BitVec.toNat_add, h_and]
    have h10 : (0x00100000#32).toNat = 2 ^ 20 := by decide
    rw [h10]; omega
  have hmhi : mHi.toNat = (2 ^ 20 + hi.toNat % 2 ^ 20) * 256 + lo.toNat / 2 ^ 24 := by
    rw [hmhi_add, BitVec.toNat_add, BitVec.toNat_shiftLeft, BitVec.toNat_ushiftRight,
        Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, hhi_mask]
    have := lo.isLt; omega
  have hfx : hi.toNat % 2 ^ 20 * 2 ^ 32 + lo.toNat = Bits.frac (f := Format.binary64) x := by
    rw [b64_frac_eq, BitVec.toNat_and]
    have hff : (0x000FFFFFFFFFFFFF#64).toNat = 2 ^ 52 - 1 := by decide
    rw [hff, Nat.and_two_pow_sub_one_eq_mod]
    dsimp [hi, lo]
    rw [hi32_toNat, lo32_toNat_mod]
    have := x.isLt; omega
  rw [hm, hmhi, hmlo, ← hfx]
  have := lo.isLt
  lia

private theorem neg_mag_props (mag : BitVec 64) (neg : Bool)
    (hlo : 2 ^ 60 ≤ mag.toNat) (hhi : mag.toNat < 2 ^ 61) (h256 : 256 ∣ mag.toNat) :
    let m := if neg then -mag else mag
    m.toInt = (if neg then -(mag.toNat : Int) else (mag.toNat : Int)) ∧
    m.toInt.natAbs = mag.toNat ∧
    m.msb = neg ∧
    (m &&& 0xFF#64) = 0#64 := by
  intro m
  have hint : m.toInt = if neg then -(mag.toNat : Int) else (mag.toNat : Int) := by
    cases neg
    · simp only [m, Bool.false_eq_true, ↓reduceIte]
      have := BitVec.toInt_eq_toNat_cond mag; split at this <;> omega
    · simp only [m, ↓reduceIte]
      rw [BitVec.toInt_eq_toNat_cond, BitVec.toNat_neg]; split <;> omega
  have habs : m.toInt.natAbs = mag.toNat := by
    rw [hint]; cases neg <;> simp <;> omega
  have hmsb : m.msb = neg := by
    rw [BitVec.msb_eq_toInt, hint]
    cases neg <;> simp <;> omega
  have hlow : (m &&& 0xFF#64) = 0#64 := (ufp64_low8_zero_iff m).mpr (by rw [habs]; exact h256)
  exact ⟨hint, habs, hmsb, hlow⟩

theorem ufp64FromDouble_valid (x : F64Bits) : (ufp64FromDouble x).Valid := by
  unfold ufp64FromDouble
  dsimp only
  have hmag := ufp64FromDouble_magNorm_eq x
  have hfrac_lt : Bits.frac (f := Format.binary64) x < 2 ^ 52 := Nat.mod_lt _ (Nat.two_pow_pos 52)
  let mHi := (((hi32 x &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo32 x >>> 24)
  let mLo := lo32 x <<< 8
  let magNorm := makeI64 mLo mHi
  have hmn_lo : 2 ^ 60 ≤ magNorm.toNat := by dsimp [magNorm, mHi, mLo]; rw [hmag]; omega
  have hmn_hi : magNorm.toNat < 2 ^ 61 := by dsimp [magNorm, mHi, mLo]; rw [hmag]; omega
  have hmn_256 : 256 ∣ magNorm.toNat := by
    dsimp [magNorm, mHi, mLo]; rw [hmag]
    exact ⟨2 ^ 52 + Bits.frac (f := Format.binary64) x, by omega⟩
  have hn := neg_mag_props magNorm (hi32 x).msb hmn_lo hmn_hi hmn_256
  have hn_abs : (if (hi32 x).msb = true then -magNorm else magNorm).toInt.natAbs = magNorm.toNat := hn.2.1
  have hn_low : ((if (hi32 x).msb = true then -magNorm else magNorm) &&& 0xFF#64) = 0#64 := hn.2.2.2
  by_cases hnorm :
      ((hi32 x >>> 20) &&& 0x7FF#32).toNat - 1 < 0x7FE ∧
      ((hi32 x >>> 20) &&& 0x7FF#32).toNat ≥ 1
  · rw [ite_eq_left hnorm]
    unfold Ufp64.Valid
    rw [hn_abs]
    exact ⟨hmn_lo, by omega, hn_low, by omega, by omega, fun _ => hmn_hi, fun h => by omega⟩
  · rw [ite_eq_right hnorm]
    by_cases hraw_ne : ((hi32 x >>> 20) &&& 0x7FF#32) ≠ 0#32
    · rw [ite_eq_left hraw_ne]
      by_cases hfnz : (x &&& 0x000FFFFFFFFFFFFF#64) ≠ 0#64
      · rw [ite_eq_left hfnz]; unfold Ufp64.Valid; trivial
      · rw [ite_eq_right hfnz]; unfold Ufp64.Valid; rw [hn_abs]
        exact ⟨hmn_lo, by omega, hn_low⟩
    · rw [ite_eq_right hraw_ne]
      by_cases hfz : (x &&& 0x000FFFFFFFFFFFFF#64) = 0#64
      · rw [ite_eq_left hfz]; unfold Ufp64.Valid; rw [hn_abs]
        exact ⟨hmn_lo, by omega, hn_low⟩
      · rw [ite_eq_right hfz]
        let frac := x &&& 0x000FFFFFFFFFFFFF#64
        have hfrac_nat : frac.toNat = Bits.frac (f := Format.binary64) x := (b64_frac_eq x).symm
        have ⟨hlz_lo, hlz_hi, hf_lo, hf_hi⟩ := clz64_spec frac hfz (by rw [hfrac_nat]; exact hfrac_lt)
        let lz := clz64 frac
        let magSub := frac <<< (lz - 3)
        have hmag_lt61 : frac.toNat * 2 ^ (lz - 3) < 2 ^ 61 := by
          have hpow : 2 ^ (64 - lz) * 2 ^ (lz - 3) = 2 ^ 61 := by
            rw [← Nat.pow_add]; congr 1; omega
          calc frac.toNat * 2 ^ (lz - 3)
              < 2 ^ (64 - lz) * 2 ^ (lz - 3) :=
                Nat.mul_lt_mul_of_pos_right hf_hi (Nat.two_pow_pos _)
            _ = 2 ^ 61 := hpow
        have hmag_nat : magSub.toNat = frac.toNat * 2 ^ (lz - 3) := by
          simp only [magSub, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
          exact Nat.mod_eq_of_lt (by omega)
        have hmag_lo : 2 ^ 60 ≤ magSub.toNat := by
          rw [hmag_nat]
          have hpow : 2 ^ (63 - lz) * 2 ^ (lz - 3) = 2 ^ 60 := by
            rw [← Nat.pow_add]; congr 1; omega
          calc 2 ^ 60 = 2 ^ (63 - lz) * 2 ^ (lz - 3) := hpow.symm
            _ ≤ frac.toNat * 2 ^ (lz - 3) := Nat.mul_le_mul_right _ hf_lo
        have hmag_hi : magSub.toNat < 2 ^ 61 := by rw [hmag_nat]; exact hmag_lt61
        have hdvd_nat : 2 ^ (lz - 3) ∣ magSub.toNat := ⟨frac.toNat, by rw [hmag_nat, Nat.mul_comm]⟩
        have h256 : 256 ∣ magSub.toNat :=
          Nat.dvd_trans (show 2 ^ 8 ∣ 2 ^ (lz - 3) from Nat.pow_dvd_pow 2 (by omega)) hdvd_nat
        have hsub := neg_mag_props magSub (hi32 x).msb hmag_lo hmag_hi h256
        unfold Ufp64.Valid
        have hsub_abs : (if (hi32 x).msb = true then -magSub else magSub).toInt.natAbs = magSub.toNat :=
          hsub.2.1
        rw [hsub_abs]
        have hlz_lo' : 12 ≤ clz64 (x &&& 0x000FFFFFFFFFFFFF#64) := hlz_lo
        have hlz_hi' : clz64 (x &&& 0x000FFFFFFFFFFFFF#64) ≤ 63 := hlz_hi
        refine ⟨hmag_lo, by omega, hsub.2.2.2, by omega, by omega, fun h => by omega, fun _ => ?_⟩
        rw [show (-1014 - (-1011 - (clz64 (x &&& 0x000FFFFFFFFFFFFF#64) : Int))).toNat =
            lz - 3 by dsimp only [lz, frac]; omega]
        exact hdvd_nat

/-! ## Decoded value specifications of `ufp64ToDouble` -/

private theorem ufp64ToDouble_finite_raw {u : Ufp64} {e : Int} (hv : u.Valid) (he : u.exp = .finite e) :
    let mg := (u.m ^^^ u.m.sshiftRight 63) - u.m.sshiftRight 63
    let signBit : BitVec 64 := if u.m.msb then 0x8000000000000000#64 else 0#64
    mg.toNat = u.m.toInt.natAbs ∧
    ufp64ToDouble u =
      if -1022 ≤ e then
        signBit ||| BitVec.ofNat 64 ((e + 1022).toNat * 2 ^ 52 + u.m.toInt.natAbs / 256)
      else
        signBit ||| BitVec.ofNat 64 (u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat) := by
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have habs := ufp64_abs_eq u.m (by omega)
  have hrange := fp32_to_double_exp_range e helo hehi
  intro mg signBit
  refine ⟨habs.1, ?_⟩
  have hTo : ufp64ToDouble u =
      let biased : BitVec 32 := BitVec.ofInt 32 (e + 1023)
      if (biased - 1#32).toNat < 2046 then
        signBit ||| (((BitVec.setWidth 64 (biased - 1#32)) <<< 52) + (mg >>> 8))
      else if e > 0 then
        signBit ||| 0x7FF0000000000000#64
      else
        signBit ||| (mg >>> (-1014 - e).toNat) := by
    unfold ufp64ToDouble; rw [he]; dsimp only
    rw [habs.2]
  rw [hTo]
  by_cases hnorm : -1022 ≤ e
  · have hlt2046 : (BitVec.ofInt 32 (e + 1023) - 1#32).toNat < 2046 := hrange.mpr hnorm
    simp only [hnorm, hlt2046, ↓reduceIte]
    apply congrArg (signBit ||| ·)
    apply BitVec.eq_of_toNat_eq
    have hbm1 : (BitVec.ofInt 32 (e + 1023) - 1#32).toNat = (e + 1022).toNat := by
      simp only [BitVec.toNat_sub, BitVec.toNat_ofInt, BitVec.toNat_ofNat]
      omega
    rw [BitVec.toNat_add, BitVec.toNat_shiftLeft, BitVec.toNat_setWidth,
        BitVec.toNat_ushiftRight, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow,
        hbm1, habs.1, BitVec.toNat_ofNat]
    have h1 : (e + 1022).toNat % 2 ^ 64 = (e + 1022).toNat := Nat.mod_eq_of_lt (by omega)
    have h2 : (e + 1022).toNat * 2 ^ 52 % 2 ^ 64 = (e + 1022).toNat * 2 ^ 52 :=
      Nat.mod_eq_of_lt (by omega)
    have h256 : (2 ^ 8 : Nat) = 256 := by decide
    have h3 : ((e + 1022).toNat * 2 ^ 52 + u.m.toInt.natAbs / 256) % 2 ^ 64 =
        (e + 1022).toNat * 2 ^ 52 + u.m.toInt.natAbs / 256 := Nat.mod_eq_of_lt (by omega)
    rw [h1, h2, h256, h3]
  · have hge2046 : ¬((BitVec.ofInt 32 (e + 1023) - 1#32).toNat < 2046) := fun h => hnorm (hrange.mp h)
    have hng : ¬(e > 0) := by omega
    simp only [hnorm, hge2046, hng, ↓reduceIte]
    apply congrArg (signBit ||| ·)
    apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, habs.1, BitVec.toNat_ofNat]
    have hle : u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat ≤ u.m.toInt.natAbs := Nat.div_le_self _ _
    exact (Nat.mod_eq_of_lt (by omega)).symm

theorem ufp64ToDouble_normal_lt61 {u : Ufp64} {e : Int} (hv : u.Valid) (he : u.exp = .finite e)
    (hnorm : -1022 ≤ e) (hlt : u.m.toInt.natAbs < 2 ^ 61) :
    decode (f := Format.binary64) (ufp64ToDouble u) =
      .finite u.m.msb (e + 1023).toNat (u.m.toInt.natAbs / 256 - 2 ^ 52) := by
  have hraw := (ufp64ToDouble_finite_raw hv he).2
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  simp only [hnorm, ↓reduceIte] at hraw
  have hsum : (e + 1022).toNat * 2 ^ 52 + u.m.toInt.natAbs / 256 =
      (e + 1023).toNat * 2 ^ 52 + (u.m.toInt.natAbs / 256 - 2 ^ 52) := by omega
  rw [hraw, hsum, ← b64_finite_bits u.m.msb (e + 1023).toNat (u.m.toInt.natAbs / 256 - 2 ^ 52)
        (by omega) (by omega)]
  have hval : (Value.finite u.m.msb (e + 1023).toNat (u.m.toInt.natAbs / 256 - 2 ^ 52) :
      Value Format.binary64).Valid :=
    ⟨by show (e + 1023).toNat < 2047; omega, by show u.m.toInt.natAbs / 256 - 2 ^ 52 < 2 ^ 52; omega⟩
  exact decode_encode (f := Format.binary64) hval

theorem ufp64ToDouble_normal_eq61 {u : Ufp64} {e : Int} (hv : u.Valid) (he : u.exp = .finite e)
    (hnorm : -1022 ≤ e) (heq : u.m.toInt.natAbs = 2 ^ 61) :
    decode (f := Format.binary64) (ufp64ToDouble u) = .finite u.m.msb (e + 1024).toNat 0 := by
  have hraw := (ufp64ToDouble_finite_raw hv he).2
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have he_lt : e < 1023 := Classical.byContradiction fun hge => by have := h1023 (by omega); omega
  simp only [hnorm, ↓reduceIte] at hraw
  have hsum : (e + 1022).toNat * 2 ^ 52 + u.m.toInt.natAbs / 256 = (e + 1024).toNat * 2 ^ 52 + 0 := by
    rw [heq]; omega
  rw [hraw, hsum, ← b64_finite_bits u.m.msb (e + 1024).toNat 0 (by omega) (by decide)]
  have hval : (Value.finite u.m.msb (e + 1024).toNat 0 : Value Format.binary64).Valid :=
    ⟨by show (e + 1024).toNat < 2047; omega, by decide⟩
  exact decode_encode (f := Format.binary64) hval

theorem ufp64ToDouble_subnormal_min {u : Ufp64} (hv : u.Valid) (he : u.exp = .finite (-1023))
    (heq : u.m.toInt.natAbs = 2 ^ 61) :
    decode (f := Format.binary64) (ufp64ToDouble u) = .finite u.m.msb 1 0 := by
  have hraw := (ufp64ToDouble_finite_raw hv he).2
  simp only [show ¬(-1022 ≤ (-1023 : Int)) by decide, ↓reduceIte, heq] at hraw
  have hdiv : 2 ^ 61 / 2 ^ (-1014 - (-1023 : Int)).toNat = 1 * 2 ^ 52 + 0 := by decide
  rw [hraw, hdiv, ← b64_finite_bits u.m.msb 1 0 (by decide) (by decide)]
  have hval : (Value.finite u.m.msb 1 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
  exact decode_encode (f := Format.binary64) hval

theorem ufp64ToDouble_subnormal_lt {u : Ufp64} {e : Int} (hv : u.Valid) (he : u.exp = .finite e)
    (hsub_e : e < -1022) (hnmin : ¬(e = -1023 ∧ u.m.toInt.natAbs = 2 ^ 61)) :
    decode (f := Format.binary64) (ufp64ToDouble u) =
      .finite u.m.msb 0 (u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat) := by
  have hraw := (ufp64ToDouble_finite_raw hv he).2
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  simp only [show ¬(-1022 ≤ e) by omega, ↓reduceIte] at hraw
  have hlt52 : u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat < 2 ^ 52 := by
    by_cases he1023 : e = -1023
    · have hlt61 : u.m.toInt.natAbs < 2 ^ 61 := by omega
      rw [he1023]; change u.m.toInt.natAbs / 512 < 2 ^ 52; omega
    · have hge10 : 10 ≤ (-1014 - e).toNat := by omega
      have hpow : 2 ^ 10 ≤ 2 ^ (-1014 - e).toNat := Nat.pow_le_pow_right (by decide) hge10
      exact Nat.div_lt_of_lt_mul (by
        have : 2 ^ 52 * 2 ^ 10 ≤ 2 ^ 52 * 2 ^ (-1014 - e).toNat := Nat.mul_le_mul_left _ hpow
        omega)
  have h0 : u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat =
      0 * 2 ^ 52 + u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat := by omega
  rw [hraw]
  rw [h0, ← b64_finite_bits u.m.msb 0 (u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat) (by decide) hlt52]
  have hval : (Value.finite u.m.msb 0 (u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat) :
      Value Format.binary64).Valid := ⟨by decide, hlt52⟩
  simpa [← h0] using decode_encode (f := Format.binary64) hval

theorem ufp64ToDouble_negInf {u : Ufp64} (hv : u.Valid) (he : u.exp = .negInf) :
    ufp64ToDouble u = Spec.zero Format.binary64 u.m.msb := by
  unfold Ufp64.Valid at hv; rw [he] at hv
  have habs := ufp64_abs_eq u.m (by omega)
  unfold ufp64ToDouble; rw [he, b64_zero_bits]
  exact habs.2

theorem ufp64ToDouble_posInf {u : Ufp64} (hv : u.Valid) (he : u.exp = .posInf) :
    ufp64ToDouble u = Spec.inf Format.binary64 u.m.msb := by
  unfold Ufp64.Valid at hv; rw [he] at hv
  have habs := ufp64_abs_eq u.m (by omega)
  unfold ufp64ToDouble; rw [he, b64_inf_bits]
  dsimp only
  rw [habs.2]
  cases u.m.msb <;> bv_decide

theorem ufp64ToDouble_nan {u : Ufp64} (he : u.exp = .nan) :
    ufp64ToDouble u = b64QNaN := by
  unfold ufp64ToDouble; rw [he]

/-- Exact rational value of `ufp64ToDouble u` for every valid finite `u`:
`(decode (ufp64ToDouble u)).rat = u.m.toInt * 2^(e - 60)`. -/
theorem ufp64ToDouble_rat {u : Ufp64} {e : Int} (hv : u.Valid) (he : u.exp = .finite e) :
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat =
    (u.m.toInt : Rat) * (2 : Rat) ^ (e - 60) := by
  have hv' := hv
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have h256 : 256 ∣ u.m.toInt.natAbs := (ufp64_low8_zero_iff u.m).mp hlow
  have hm_sign : (Value.signRat u.m.msb) * (u.m.toInt.natAbs : Rat) = (u.m.toInt : Rat) := by
    rw [BitVec.msb_eq_toInt]
    unfold Value.signRat
    by_cases hneg : u.m.toInt < 0
    · simp only [hneg, decide_true, ↓reduceIte]
      have : ((u.m.toInt.natAbs : Nat) : Int) = -u.m.toInt := by omega
      have hcast : (u.m.toInt.natAbs : Rat) = -(u.m.toInt : Rat) := by
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      rw [hcast]; grind
    · simp only [hneg, decide_false, Bool.false_eq_true, ↓reduceIte]
      have : ((u.m.toInt.natAbs : Nat) : Int) = u.m.toInt := by omega
      have hcast : (u.m.toInt.natAbs : Rat) = (u.m.toInt : Rat) := by
        rw [← Rat.intCast_natCast, this]
      rw [hcast]; grind
  have h256_rat : ((u.m.toInt.natAbs / 256 : Nat) : Rat) * 256 = (u.m.toInt.natAbs : Rat) := by
    have hmul : (u.m.toInt.natAbs / 256) * 256 = u.m.toInt.natAbs := by omega
    have h256c : ((256 : Nat) : Rat) = 256 := rfl
    rw [← h256c, ← Rat.natCast_mul, hmul]
  by_cases hnorm : -1022 ≤ e
  · by_cases hlt61 : u.m.toInt.natAbs < 2 ^ 61
    · have hdec := ufp64ToDouble_normal_lt61 hv' he hnorm hlt61
      unfold Value.rat Value.toRat?
      rw [hdec]
      simp only [Option.getD_some, Value.sig, Value.qexp]
      have hbe0 : (e + 1023).toNat ≠ 0 := by omega
      simp only [hbe0, ↓reduceIte]
      have hsig : 2 ^ Format.binary64.fracBits + (u.m.toInt.natAbs / 256 - 2 ^ 52) =
          u.m.toInt.natAbs / 256 := by
        change 2 ^ 52 + (u.m.toInt.natAbs / 256 - 2 ^ 52) = u.m.toInt.natAbs / 256
        omega
      have hqe : ((max (e + 1023).toNat 1 : Nat) : Int) - Format.binary64.bias - Format.binary64.fracBits =
          e - 52 := by
        change ((max (e + 1023).toNat 1 : Nat) : Int) - 1023 - 52 = e - 52
        omega
      rw [hsig, hqe]
      have hpow : (2 : Rat) ^ (e - 52) = 256 * (2 : Rat) ^ (e - 60) := by
        have : e - 52 = (8 : Int) + (e - 60) := by omega
        rw [this, RoundInterval.zpow_add' (by decide)]
        have : (2 : Rat) ^ (8 : Int) = 256 := by decide
        rw [this]
      rw [hpow, ← hm_sign]
      grind
    · have hmag_eq : u.m.toInt.natAbs = 2 ^ 61 := by omega
      have hdec := ufp64ToDouble_normal_eq61 hv' he hnorm hmag_eq
      unfold Value.rat Value.toRat?
      rw [hdec]
      simp only [Option.getD_some, Value.sig, Value.qexp]
      have hbe0 : (e + 1024).toNat ≠ 0 := by omega
      simp only [hbe0, ↓reduceIte]
      have hsig : 2 ^ Format.binary64.fracBits + 0 = 2 ^ 52 := rfl
      have hqe : ((max (e + 1024).toNat 1 : Nat) : Int) - Format.binary64.bias - Format.binary64.fracBits =
          e - 51 := by
        change ((max (e + 1024).toNat 1 : Nat) : Int) - 1023 - 52 = e - 51
        omega
      rw [hsig, hqe, ← hm_sign, hmag_eq]
      have hpow : (2 : Rat) ^ (e - 51) = 512 * (2 : Rat) ^ (e - 60) := by
        have : e - 51 = (9 : Int) + (e - 60) := by omega
        rw [this, RoundInterval.zpow_add' (by decide)]
        have : (2 : Rat) ^ (9 : Int) = 512 := by decide
        rw [this]
      have h261 : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 52 : Nat) : Rat) * 512 := by
        have h512 : ((512 : Nat) : Rat) = 512 := rfl
        rw [← h512, ← Rat.natCast_mul]
      rw [hpow, h261]; grind
  · by_cases hmin : e = -1023 ∧ u.m.toInt.natAbs = 2 ^ 61
    · have hdec := ufp64ToDouble_subnormal_min hv' (by rw [he, hmin.1]) hmin.2
      unfold Value.rat Value.toRat?
      rw [hdec]
      simp only [Option.getD_some, Value.sig, Value.qexp]
      rw [← hm_sign, hmin.1, hmin.2]
      have h1 : (1 : Nat) ≠ 0 := by decide
      simp only [h1, ↓reduceIte]
      have hqe : ((max 1 1 : Nat) : Int) - Format.binary64.bias - Format.binary64.fracBits = -1074 := by decide
      rw [hqe]
      have hpow : (2 : Rat) ^ (-1074 : Int) = 512 * (2 : Rat) ^ ((-1023 : Int) - 60) := by
        have : (-1074 : Int) = (9 : Int) + ((-1023 : Int) - 60) := by omega
        rw [this, RoundInterval.zpow_add' (by decide)]
        have : (2 : Rat) ^ (9 : Int) = 512 := by decide
        rw [this]
      have h261 : ((2 ^ 61 : Nat) : Rat) = ((2 ^ Format.binary64.fracBits + 0 : Nat) : Rat) * 512 := by
        have h512 : ((512 : Nat) : Rat) = 512 := rfl
        rw [← h512, ← Rat.natCast_mul]; rfl
      rw [hpow, h261]; grind
    · have hdec := ufp64ToDouble_subnormal_lt hv' he (by omega) hmin
      unfold Value.rat Value.toRat?
      rw [hdec]
      simp only [Option.getD_some, Value.sig, Value.qexp, ↓reduceIte]
      have hqe : ((max 0 1 : Nat) : Int) - Format.binary64.bias - Format.binary64.fracBits = -1074 := by decide
      rw [hqe, ← hm_sign]
      let k := (-1014 - e).toNat
      have hk_dvd : 2 ^ k ∣ u.m.toInt.natAbs := hsub (by omega)
      have hmul_k : (u.m.toInt.natAbs / 2 ^ k) * 2 ^ k = u.m.toInt.natAbs :=
        Nat.div_mul_cancel hk_dvd
      have hpow : (2 : Rat) ^ (-1074 : Int) = ((2 ^ k : Nat) : Rat) * (2 : Rat) ^ (e - 60) := by
        have heq : (-1074 : Int) = (k : Int) + (e - 60) := by dsimp [k]; omega
        rw [heq, RoundInterval.zpow_add' (by decide), show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
            RoundInterval.zpow_natCast']
      have hrat_k : ((u.m.toInt.natAbs / 2 ^ k : Nat) : Rat) * ((2 ^ k : Nat) : Rat) =
          (u.m.toInt.natAbs : Rat) := by
        rw [← Rat.natCast_mul, hmul_k]
      change Value.signRat u.m.msb * ((u.m.toInt.natAbs / 2 ^ k : Nat) : Rat) * (2 : Rat) ^ (-1074 : Int) = _
      rw [hpow]
      calc Value.signRat u.m.msb * ((u.m.toInt.natAbs / 2 ^ k : Nat) : Rat) *
              (((2 ^ k : Nat) : Rat) * (2 : Rat) ^ (e - 60))
          = Value.signRat u.m.msb * (((u.m.toInt.natAbs / 2 ^ k : Nat) : Rat) * ((2 ^ k : Nat) : Rat)) *
              (2 : Rat) ^ (e - 60) := by grind
        _ = Value.signRat u.m.msb * (u.m.toInt.natAbs : Rat) * (2 : Rat) ^ (e - 60) := by rw [hrat_k]

theorem ufp64ToDouble_finite_isFinite {u : Ufp64} {e : Int} (hv : u.Valid) (he : u.exp = .finite e) :
    Bits.isFinite (f := Format.binary64) (ufp64ToDouble u) = true ∧
    Bits.isZero (f := Format.binary64) (ufp64ToDouble u) = false ∧
    Bits.sign (f := Format.binary64) (ufp64ToDouble u) = u.m.msb := by
  have hv' := hv
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have hsign : ∀ s be m, decode (f := Format.binary64) (ufp64ToDouble u) = .finite s be m →
      Bits.sign (f := Format.binary64) (ufp64ToDouble u) = s := by
    intro s be m h
    have h1 := congrArg Value.sign h
    have h2 : (decode (f := Format.binary64) (ufp64ToDouble u)).sign =
        Bits.sign (f := Format.binary64) (ufp64ToDouble u) := by
      rw [decode_eq_decodeFields]; unfold decodeFields
      split
      · split <;> rfl
      · rfl
    rw [h2] at h1; exact h1
  by_cases hnorm : -1022 ≤ e
  · by_cases hlt61 : u.m.toInt.natAbs < 2 ^ 61
    · have hdec := ufp64ToDouble_normal_lt61 hv' he hnorm hlt61
      refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_, hsign _ _ _ hdec⟩
      unfold Bits.isZero Value.isZero Value.cls; rw [hdec]
      have : (e + 1023).toNat ≠ 0 := by omega
      simp [this]
    · have hdec := ufp64ToDouble_normal_eq61 hv' he hnorm (by omega)
      refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_, hsign _ _ _ hdec⟩
      unfold Bits.isZero Value.isZero Value.cls; rw [hdec]
      have : (e + 1024).toNat ≠ 0 := by omega
      simp [this]
  · by_cases hmin : e = -1023 ∧ u.m.toInt.natAbs = 2 ^ 61
    · have hdec := ufp64ToDouble_subnormal_min hv' (by rw [he, hmin.1]) hmin.2
      refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_, hsign _ _ _ hdec⟩
      unfold Bits.isZero Value.isZero Value.cls; rw [hdec]; simp
    · have hdec := ufp64ToDouble_subnormal_lt hv' he (by omega) hmin
      refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_, hsign _ _ _ hdec⟩
      unfold Bits.isZero Value.isZero Value.cls; rw [hdec]
      have hpos : u.m.toInt.natAbs / 2 ^ (-1014 - e).toNat ≠ 0 :=
        Nat.ne_of_gt (Nat.div_pos (Nat.le_of_dvd (by omega) (hsub (by omega))) (Nat.two_pow_pos _))
      simp [hpos]

theorem ufp64ToDouble_fromDouble (x : F64Bits) :
    bitsEq (ufp64ToDouble (ufp64FromDouble x)) x := by
  have hv := ufp64FromDouble_valid x
  unfold ufp64FromDouble at hv ⊢
  dsimp only at hv ⊢
  have hraw : ((hi32 x >>> 20) &&& 0x7FF#32).toNat = Bits.bexp (f := Format.binary64) x :=
    (b64_bexp_eq x).symm
  have hfrac : (x &&& 0x000FFFFFFFFFFFFF#64).toNat = Bits.frac (f := Format.binary64) x :=
    (b64_frac_eq x).symm
  have hsgn : (hi32 x).msb = Bits.sign (f := Format.binary64) x := b64_hi_msb_eq_sign x
  have hmag := ufp64FromDouble_magNorm_eq x
  have hfrac_lt : Bits.frac (f := Format.binary64) x < 2 ^ 52 := Nat.mod_lt _ (Nat.two_pow_pos 52)
  let mHi := (((hi32 x &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo32 x >>> 24)
  let mLo := lo32 x <<< 8
  let magNorm := makeI64 mLo mHi
  have hmn_lo : 2 ^ 60 ≤ magNorm.toNat := by dsimp [magNorm, mHi, mLo]; rw [hmag]; omega
  have hmn_hi : magNorm.toNat < 2 ^ 61 := by dsimp [magNorm, mHi, mLo]; rw [hmag]; omega
  have hmn_256 : 256 ∣ magNorm.toNat := by
    dsimp [magNorm, mHi, mLo]; rw [hmag]
    exact ⟨2 ^ 52 + Bits.frac (f := Format.binary64) x, by omega⟩
  have hn := neg_mag_props magNorm (hi32 x).msb hmn_lo hmn_hi hmn_256
  have hn_abs : (if (hi32 x).msb = true then -magNorm else magNorm).toInt.natAbs = magNorm.toNat := hn.2.1
  have hn_msb : (if (hi32 x).msb = true then -magNorm else magNorm).msb = (hi32 x).msb := hn.2.2.1
  by_cases hnorm :
      ((hi32 x >>> 20) &&& 0x7FF#32).toNat - 1 < 0x7FE ∧
      ((hi32 x >>> 20) &&& 0x7FF#32).toNat ≥ 1
  · rw [ite_eq_left hnorm] at hv ⊢
    apply Or.inr
    apply decode_injective (f := Format.binary64)
    have hge : -1022 ≤ (((hi32 x >>> 20) &&& 0x7FF#32).toNat : Int) - 1023 := by omega
    have hdec := ufp64ToDouble_normal_lt61 hv rfl hge (by change (if (hi32 x).msb = true then -magNorm else magNorm).toInt.natAbs < 2 ^ 61; rw [hn_abs]; exact hmn_hi)
    rw [hdec, hn_msb, hn_abs, hsgn]
    have hbe_eq : (((hi32 x >>> 20) &&& 0x7FF#32).toNat - 1023 + 1023 : Int).toNat =
        Bits.bexp (f := Format.binary64) x := by rw [hraw]; omega
    have hfr_eq : magNorm.toNat / 256 - 2 ^ 52 = Bits.frac (f := Format.binary64) x := by
      dsimp [magNorm, mHi, mLo]; rw [hmag]; omega
    rw [hbe_eq, hfr_eq, decode_eq_decodeFields]; unfold decodeFields
    have hne : Bits.bexp (f := Format.binary64) x ≠ Format.binary64.maxBExp := by
      change Bits.bexp (f := Format.binary64) x ≠ 2047; omega
    rw [ite_eq_right hne]
  · rw [ite_eq_right hnorm] at hv ⊢
    by_cases hraw_ne : ((hi32 x >>> 20) &&& 0x7FF#32) ≠ 0#32
    · rw [ite_eq_left hraw_ne] at hv ⊢
      have hraw2047 : Bits.bexp (f := Format.binary64) x = 2047 := by
        have hlt : Bits.bexp (f := Format.binary64) x < 2048 := Nat.mod_lt _ (Nat.two_pow_pos 11)
        have hnz : ((hi32 x >>> 20) &&& 0x7FF#32).toNat ≠ 0 := by
          intro h; apply hraw_ne; exact BitVec.eq_of_toNat_eq (by simpa using h)
        omega
      by_cases hfnz : (x &&& 0x000FFFFFFFFFFFFF#64) ≠ 0#64
      · rw [ite_eq_left hfnz] at hv ⊢
        have hfnz' : Bits.frac (f := Format.binary64) x ≠ 0 := by
          intro h; apply hfnz; apply BitVec.eq_of_toNat_eq; rw [hfrac, h]; rfl
        apply bitsEq_of_isNaN
        · rw [ufp64ToDouble_nan rfl]; exact b64QNaN_isNaN
        · unfold Bits.isNaN; rw [decode_eq_decodeFields]; unfold decodeFields
          have hmb : Format.binary64.maxBExp = 2047 := rfl
          simp [hmb, hraw2047, hfnz', Value.isNaN]
      · rw [ite_eq_right hfnz] at hv ⊢
        have hfz : (x &&& 0x000FFFFFFFFFFFFF#64) = 0#64 := Classical.byContradiction hfnz
        have hfz' : Bits.frac (f := Format.binary64) x = 0 := by
          have := congrArg BitVec.toNat hfz; rw [hfrac] at this; exact this
        apply Or.inr
        rw [ufp64ToDouble_posInf hv rfl, hn_msb, hsgn]
        apply decode_injective (f := Format.binary64)
        unfold Spec.inf
        have hiv : (Value.inf (Bits.sign (f := Format.binary64) x) : Value Format.binary64).Valid := trivial
        rw [decode_encode (f := Format.binary64) hiv, decode_eq_decodeFields]; unfold decodeFields
        have hmb : Format.binary64.maxBExp = 2047 := rfl
        simp [hmb, hraw2047, hfz']
    · rw [ite_eq_right hraw_ne] at hv ⊢
      have hraw_z : ((hi32 x >>> 20) &&& 0x7FF#32) = 0#32 := Classical.byContradiction hraw_ne
      have hraw0 : Bits.bexp (f := Format.binary64) x = 0 := by
        have := congrArg BitVec.toNat hraw_z; rw [hraw] at this; exact this
      by_cases hfz : (x &&& 0x000FFFFFFFFFFFFF#64) = 0#64
      · rw [ite_eq_left hfz] at hv ⊢
        have hfz' : Bits.frac (f := Format.binary64) x = 0 := by
          have := congrArg BitVec.toNat hfz; rw [hfrac] at this; exact this
        apply Or.inr
        rw [ufp64ToDouble_negInf hv rfl, hn_msb, hsgn]
        apply decode_injective (f := Format.binary64)
        unfold Spec.zero Value.zero
        have hzv : (Value.finite (Bits.sign (f := Format.binary64) x) 0 0 : Value Format.binary64).Valid :=
          ⟨by decide, by decide⟩
        rw [decode_encode (f := Format.binary64) hzv, decode_eq_decodeFields]; unfold decodeFields
        have hmb : Format.binary64.maxBExp = 2047 := rfl
        simp [hmb, hraw0, hfz']
      · rw [ite_eq_right hfz] at hv ⊢
        apply Or.inr
        apply decode_injective (f := Format.binary64)
        let frac := x &&& 0x000FFFFFFFFFFFFF#64
        have ⟨hlz_lo, hlz_hi, hf_lo, hf_hi⟩ := clz64_spec frac hfz (by rw [hfrac]; exact hfrac_lt)
        let lz := clz64 frac
        let magSub := frac <<< (lz - 3)
        have hmag_lt61 : frac.toNat * 2 ^ (lz - 3) < 2 ^ 61 := by
          have hpow : 2 ^ (64 - lz) * 2 ^ (lz - 3) = 2 ^ 61 := by
            rw [← Nat.pow_add]; congr 1; omega
          calc frac.toNat * 2 ^ (lz - 3)
              < 2 ^ (64 - lz) * 2 ^ (lz - 3) :=
                Nat.mul_lt_mul_of_pos_right hf_hi (Nat.two_pow_pos _)
            _ = 2 ^ 61 := hpow
        have hmag_nat : magSub.toNat = frac.toNat * 2 ^ (lz - 3) := by
          simp only [magSub, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
          exact Nat.mod_eq_of_lt (by omega)
        have hmag_lo : 2 ^ 60 ≤ magSub.toNat := by
          rw [hmag_nat]
          have hpow : 2 ^ (63 - lz) * 2 ^ (lz - 3) = 2 ^ 60 := by
            rw [← Nat.pow_add]; congr 1; omega
          calc 2 ^ 60 = 2 ^ (63 - lz) * 2 ^ (lz - 3) := hpow.symm
            _ ≤ frac.toNat * 2 ^ (lz - 3) := Nat.mul_le_mul_right _ hf_lo
        have hmag_hi : magSub.toNat < 2 ^ 61 := by rw [hmag_nat]; exact hmag_lt61
        have h256 : 256 ∣ magSub.toNat :=
          Nat.dvd_trans (show 2 ^ 8 ∣ 2 ^ (lz - 3) from Nat.pow_dvd_pow 2 (by omega))
            ⟨frac.toNat, by rw [hmag_nat, Nat.mul_comm]⟩
        have hsub := neg_mag_props magSub (hi32 x).msb hmag_lo hmag_hi h256
        have hsub_abs : (if (hi32 x).msb = true then -magSub else magSub).toInt.natAbs = magSub.toNat :=
          hsub.2.1
        have hsub_msb : (if (hi32 x).msb = true then -magSub else magSub).msb = (hi32 x).msb :=
          hsub.2.2.1
        have hlz_lo' : 12 ≤ clz64 (x &&& 0x000FFFFFFFFFFFFF#64) := hlz_lo
        have hdec := ufp64ToDouble_subnormal_lt hv rfl (by omega)
          (by change ¬(-1011 - (clz64 (x &&& 0x000FFFFFFFFFFFFF#64) : Int) = -1023 ∧
                (if (hi32 x).msb = true then -magSub else magSub).toInt.natAbs = 2 ^ 61)
              rw [hsub_abs]; omega)
        rw [hdec, hsub_msb, hsub_abs, hsgn]
        have hdiv : magSub.toNat / 2 ^ (-1014 - (-1011 - (clz64 (x &&& 0x000FFFFFFFFFFFFF#64) : Int))).toNat =
            Bits.frac (f := Format.binary64) x := by
          rw [show (-1014 - (-1011 - (clz64 (x &&& 0x000FFFFFFFFFFFFF#64) : Int))).toNat = lz - 3 by
                dsimp only [lz, frac]; omega, hmag_nat,
              Nat.mul_div_cancel _ (Nat.two_pow_pos _), hfrac]
        rw [hdiv, decode_eq_decodeFields]; unfold decodeFields
        have hmb : Format.binary64.maxBExp = 2047 := rfl
        simp [hmb, hraw0]

/-! ## Unified nearest-even rounding bridge into `IEEEFloat.roundBits` -/

/-- Positive-value nearest-even rounding bridge for normal `ufp64` results (`-1022 ≤ e ≤ 1022`).
Uses `IEEEFloat.RoundInterval.roundBits_ne_eq_iff` directly. -/
theorem roundBits_ufp64_pos {m : BitVec 64} {e : Int} {q : Rat}
    (hm_pos : 0 < m.toInt) (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61)
    (hlow : (m &&& 0xFF#64) = 0#64) (he_lo : -1022 ≤ e) (he_hi : e ≤ 1022)
    (_hq_pos : 0 < q)
    (hS : let S := m.toInt.natAbs / 256
          let x := q / (2 : Rat) ^ (e - 52)
          if S < 2 ^ 53 then
            RoundInterval.NearEven x S ∧ (S = 2 ^ 52 → ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x)
          else
            ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤ x ∧ x ≤ ((2 ^ 53 : Nat) : Rat) + 1) :
    (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble ⟨m, .finite e⟩ := by
  have hv : (⟨m, .finite e⟩ : Ufp64).Valid := by
    unfold Ufp64.Valid
    exact ⟨hlo, hhi, hlow, by omega, by omega, fun h => by omega, fun h => by omega⟩
  have hmsb : m.msb = false := by rw [BitVec.msb_eq_toInt]; simp [show ¬(m.toInt < 0) by omega]
  let S := m.toInt.natAbs / 256
  let x := q / (2 : Rat) ^ (e - 52)
  have hqx : q = x * (2 : Rat) ^ (e - 52) :=
    (Rat.div_mul_cancel (Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide) _))).symm
  dsimp only at hS
  by_cases hlt : m.toInt.natAbs < 2 ^ 61
  · have hSlt : S < 2 ^ 53 := by dsimp [S]; omega
    have hSge : 2 ^ 52 ≤ S := by dsimp [S]; omega
    have hdec := ufp64ToDouble_normal_lt61 hv rfl he_lo hlt
    rw [hmsb] at hdec
    have hS' : RoundInterval.NearEven x S ∧ (S = 2 ^ 52 → ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x) := by
      rwa [ite_eq_left hSlt] at hS
    rcases hS' with ⟨hne, hbot⟩
    have hnz : (e + 1023).toNat ≠ 0 ∨ S - 2 ^ 52 ≠ 0 := Or.inl (by omega)
    rw [RoundInterval.roundBits_ne_eq_iff Format.binary64_wf hdec hnz q]
    rw [hdec]
    have hsig : (Value.finite false (e + 1023).toNat (S - 2 ^ 52) : Value Format.binary64).sig = S := by
      simp only [Value.sig, show (e + 1023).toNat ≠ 0 by omega, ↓reduceIte]
      change 2 ^ 52 + (S - 2 ^ 52) = S; omega
    have hqe : (Value.finite false (e + 1023).toNat (S - 2 ^ 52) : Value Format.binary64).qexp = e - 52 := by
      simp only [Value.qexp]
      change ((max (e + 1023).toNat 1 : Nat) : Int) - 1023 - 52 = e - 52; omega
    rw [hqx]
    unfold Value.roundLo Value.roundHi Value.roundClosed Value.lowerGapHalf
    rw [hsig, hqe, RoundInterval.inInterval_scale]
    unfold inInterval
    by_cases hS52 : S = 2 ^ 52
    · have hev : S % 2 = 0 := by rw [hS52]
      have hbot' := hbot hS52
      simp only [hev, beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq]
      have hlo_ne : (S : Rat) - 1 / 2 ≤ x := hne.sub_half_le
      have hhi_ne : x ≤ (S : Rat) + 1 / 2 := hne.le_add_half
      rw [hS52] at hlo_ne hhi_ne ⊢
      split
      · exact ⟨hbot', hhi_ne⟩
      · exact ⟨hlo_ne, hhi_ne⟩
    · have hm0 : (m.toInt.natAbs / 256 - 2 ^ 52 == 0) = false := by
        simp [show m.toInt.natAbs / 256 - 2 ^ 52 ≠ 0 by dsimp [S] at hS52 hSge; omega]
      simp only [hm0, Bool.and_false, Bool.false_eq_true, ↓reduceIte]
      by_cases hev : S % 2 = 0
      · simp only [hev, beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨hne.sub_half_le, hne.le_add_half⟩
      · simp only [show (S % 2 == 0) = false by simp [hev], Bool.false_eq_true, ↓reduceIte,
                   Bool.and_eq_true, decide_eq_true_eq]
        unfold RoundInterval.NearEven at hne
        rcases hne with ⟨h1, h2⟩ | ⟨_, h2⟩
        · exact ⟨h1, h2⟩
        · exact absurd h2 hev
  · have hmag_eq : m.toInt.natAbs = 2 ^ 61 := by omega
    have hSge : ¬(S < 2 ^ 53) := by dsimp [S]; omega
    have hdec := ufp64ToDouble_normal_eq61 hv rfl he_lo hmag_eq
    rw [hmsb] at hdec
    have hS' : ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤ x ∧ x ≤ ((2 ^ 53 : Nat) : Rat) + 1 := by
      rwa [ite_eq_right hSge] at hS
    have hnz : (e + 1024).toNat ≠ 0 ∨ 0 ≠ 0 := Or.inl (by omega)
    rw [RoundInterval.roundBits_ne_eq_iff Format.binary64_wf hdec hnz q]
    rw [hdec]
    have hsig : (Value.finite false (e + 1024).toNat 0 : Value Format.binary64).sig = 2 ^ 52 := by
      simp only [Value.sig, show (e + 1024).toNat ≠ 0 by omega, ↓reduceIte]; rfl
    have hqe : (Value.finite false (e + 1024).toNat 0 : Value Format.binary64).qexp = e - 51 := by
      simp only [Value.qexp]
      change ((max (e + 1024).toNat 1 : Nat) : Int) - 1023 - 52 = e - 51; omega
    have hq2 : q = (x / 2) * (2 : Rat) ^ (e - 51) := by
      rw [hqx]
      have : (2 : Rat) ^ (e - 51) = 2 * (2 : Rat) ^ (e - 52) := by
        have heq : e - 51 = (1 : Int) + (e - 52) := by omega
        rw [heq, RoundInterval.zpow_add' (by decide)]; rfl
      rw [this]; grind
    rw [hq2]
    unfold Value.roundLo Value.roundHi Value.roundClosed Value.lowerGapHalf
    rw [hsig, hqe, RoundInterval.inInterval_scale]
    unfold inInterval
    have hge2 : 2 ≤ (e + 1024).toNat := by omega
    have hev : (2 ^ 52 : Nat) % 2 = 0 := by decide
    simp only [hge2, decide_true, beq_self_eq_true, Bool.and_self, ↓reduceIte, hev,
               Bool.and_eq_true, decide_eq_true_eq]
    have h253 : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by
      have h2c : ((2 : Nat) : Rat) = 2 := rfl
      rw [← h2c, ← Rat.natCast_mul]
    rw [h253] at hS'
    grind

/-- Signed nearest-even rounding bridge for normal `ufp64` results (`-1022 ≤ e ≤ 1022`).
Handles both positive and negative results uniformly by symmetry of nearest-even rounding. -/
theorem roundBits_ufp64 {m : BitVec 64} {e : Int} {q : Rat}
    (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61)
    (hlow : (m &&& 0xFF#64) = 0#64) (he_lo : -1022 ≤ e) (he_hi : e ≤ 1022)
    (hsign : (m.toInt > 0 ∧ 0 < q) ∨ (m.toInt < 0 ∧ q < 0))
    (hS : let S := m.toInt.natAbs / 256
          let x := (if q < 0 then -q else q) / (2 : Rat) ^ (e - 52)
          if S < 2 ^ 53 then
            RoundInterval.NearEven x S ∧ (S = 2 ^ 52 → ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x)
          else
            ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤ x ∧ x ≤ ((2 ^ 53 : Nat) : Rat) + 1) :
    (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble ⟨m, .finite e⟩ := by
  rcases hsign with ⟨hm_pos, hq_pos⟩ | ⟨hm_neg, hq_neg⟩
  · have hq_nneg : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hq_pos)
    simp only [hq_nneg, ↓reduceIte] at hS
    exact roundBits_ufp64_pos hm_pos hlo hhi hlow he_lo he_hi hq_pos hS
  · simp only [hq_neg, ↓reduceIte] at hS
    have hm_neg_pos : 0 < (-m).toInt := by
      have := BitVec.toInt_eq_toNat_cond m
      have := BitVec.toInt_eq_toNat_cond (-m)
      rw [BitVec.toNat_neg] at *
      have := m.isLt
      split at * <;> omega
    have hm_abs : (-m).toInt.natAbs = m.toInt.natAbs := by
      have := BitVec.toInt_eq_toNat_cond m
      have := BitVec.toInt_eq_toNat_cond (-m)
      rw [BitVec.toNat_neg] at *
      have := m.isLt
      split at * <;> omega
    have hlow_neg : (-m &&& 0xFF#64) = 0#64 :=
      (ufp64_low8_zero_iff (-m)).mpr (by rw [hm_abs]; exact (ufp64_low8_zero_iff m).mp hlow)
    have hpos := roundBits_ufp64_pos hm_neg_pos (by rw [hm_abs]; exact hlo)
      (by rw [hm_abs]; exact hhi) hlow_neg he_lo he_hi (by grind : 0 < -q)
      (by simpa [hm_abs] using hS)
    have hq_ne : -q ≠ 0 := by grind
    have hneg_rb := RoundInterval.roundBits_ne_neg Format.binary64_wf hq_ne
    rw [Rat.neg_neg] at hneg_rb
    rw [hneg_rb, hpos]
    apply decode_injective (f := Format.binary64)
    have hdn := RoundInterval.decode_neg (f := Format.binary64) (ufp64ToDouble ⟨-m, .finite e⟩)
    rw [hdn]
    have hv1 : (⟨-m, .finite e⟩ : Ufp64).Valid := by
      unfold Ufp64.Valid
      exact ⟨by rw [hm_abs]; exact hlo, by rw [hm_abs]; exact hhi, hlow_neg,
             by omega, by omega, fun h => by omega, fun h => by omega⟩
    have hv2 : (⟨m, .finite e⟩ : Ufp64).Valid := by
      unfold Ufp64.Valid
      exact ⟨hlo, hhi, hlow, by omega, by omega, fun h => by omega, fun h => by omega⟩
    have hmsb1 : (-m).msb = false := by rw [BitVec.msb_eq_toInt]; simp [show ¬((-m).toInt < 0) by omega]
    have hmsb2 : m.msb = true := by rw [BitVec.msb_eq_toInt]; simp [hm_neg]
    by_cases hlt : m.toInt.natAbs < 2 ^ 61
    · have hd1 := ufp64ToDouble_normal_lt61 hv1 rfl he_lo (by rw [hm_abs]; exact hlt)
      have hd2 := ufp64ToDouble_normal_lt61 hv2 rfl he_lo hlt
      rw [hd1, hd2, hmsb1, hmsb2, hm_abs]; rfl
    · have hd1 := ufp64ToDouble_normal_eq61 hv1 rfl he_lo (by dsimp only; rw [hm_abs]; omega)
      have hd2 := ufp64ToDouble_normal_eq61 hv2 rfl he_lo (by dsimp only; omega)
      rw [hd1, hd2, hmsb1, hmsb2]; rfl

end Ufp64Proofs.Spec
