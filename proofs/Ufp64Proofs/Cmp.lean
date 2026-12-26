import Ufp64Proofs.Spec

/-!
# Formal proof of `detail/ufp64/cmp.cuh`

Models and verifies predicates (`isnan`, `iszero`, `isinf`, `isfinite`, `signbit`,
`sign`), `exact_ord_key` / `make_exact_ord_key`, comparisons (`eq`, `lt`, `le`),
`abs`, `copysign`, and `fmin`/`fmax` against `IEEEFloat.Spec` for every `StdPolicy P`
and valid exact `Ufp64`.
-/

namespace Ufp64Proofs.Cmp

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec

/-! ## Small `Format.binary64` and `Rat` helpers -/

def ratAbs (q : Rat) : Rat := if q < 0 then -q else q

theorem rat_mul_neg_of_neg_of_pos {a b : Rat} (ha : a < 0) (hb : 0 < b) : a * b < 0 := by
  have : 0 < (-a) * b := Rat.mul_pos (by grind) hb
  rw [Rat.neg_mul] at this; grind

theorem rat_mul_lt_mul_right {a b c : Rat} (hab : a < b) (hc : 0 < c) : a * c < b * c := by
  have h1 : 0 < (b - a) * c := Rat.mul_pos (by grind) hc
  have h2 : (b - a) * c = b * c - a * c := by grind
  rw [h2] at h1; grind

theorem rat_mul_le_mul_right {a b c : Rat} (hab : a ≤ b) (hc : 0 ≤ c) : a * c ≤ b * c := by
  have h1 : 0 ≤ (b - a) * c := Rat.mul_nonneg (by grind) hc
  have h2 : (b - a) * c = b * c - a * c := by grind
  rw [h2] at h1; grind

theorem rat_cast_abs (n : Int) : ratAbs (n : Rat) = ((n.natAbs : Nat) : Rat) := by
  unfold ratAbs
  by_cases h : n < 0
  · have hr : (n : Rat) < 0 := by exact_mod_cast h
    simp only [hr, ↓reduceIte]
    have : -n = (n.natAbs : Int) := by omega
    rw [← Rat.intCast_neg, this]; rfl
  · have hr : ¬((n : Rat) < 0) := by exact_mod_cast h
    simp only [hr, ↓reduceIte]
    have : n = (n.natAbs : Int) := by omega
    exact congrArg (fun k : Int => (k : Rat)) this

theorem ratAbs_of_pos {q : Rat} (h : 0 < q) : ratAbs q = q := by
  unfold ratAbs; simp [Rat.not_lt.mpr (Rat.le_of_lt h)]

theorem ratAbs_of_neg {q : Rat} (h : q < 0) : ratAbs q = -q := by
  unfold ratAbs; simp [h]

theorem decode_b64QNaN_isNaN :
    (decode (f := Format.binary64) (b64QNaN : Bits Format.binary64)).isNaN = true := by
  have := b64QNaN_isNaN; simpa [Bits.isNaN] using this

theorem decode_b64_zero (s : Bool) :
    decode (f := Format.binary64) (Spec.zero Format.binary64 s) = .finite s 0 0 := by
  unfold Spec.zero
  exact decode_encode (f := Format.binary64) (v := .finite s 0 0) ⟨by decide, by decide⟩

theorem decode_b64_inf (s : Bool) :
    decode (f := Format.binary64) (Spec.inf Format.binary64 s) = .inf s := by
  unfold Spec.inf
  exact decode_encode (f := Format.binary64) (v := .inf s) (by cases s <;> decide)

theorem ufp64_m_msb_iff (m : BitVec 64) : m.msb = true ↔ m.toInt < 0 := by
  rw [BitVec.msb_eq_toInt]; simp

theorem ufp64_m_msb_false_iff (m : BitVec 64) : m.msb = false ↔ 0 ≤ m.toInt := by
  rw [BitVec.msb_eq_toInt]; simp

/-! ## Exact models of `detail/ufp64/cmp.cuh` -/

def ufp64IsNaN (a : Ufp64) : Bool :=
  match a.exp with
  | .nan => true
  | _ => false

def ufp64IsZero (a : Ufp64) : Bool :=
  match a.exp with
  | .negInf => true
  | _ => false

def ufp64IsInf (a : Ufp64) : Bool :=
  match a.exp with
  | .posInf => true
  | _ => false

def ufp64IsFinite (a : Ufp64) : Bool :=
  match a.exp with
  | .finite _ | .negInf => true
  | .posInf | .nan => false

def ufp64Signbit (a : Ufp64) : Bool := a.m.msb

def ufp64Sign (a : Ufp64) : BitVec 32 :=
  if ufp64IsNaN a || ufp64IsZero a then 0#32
  else if ufp64IsInf a then if a.m.msb then BitVec.ofInt 32 (-2147483648) else 2147483647#32
  else if a.m.msb then BitVec.ofInt 32 (-1) else 1#32

def ufp64Abs (a : Ufp64) : Ufp64 :=
  ⟨if a.m.toInt < 0 then -a.m else a.m, a.exp⟩

def ufp64Copysign (mag sgn : Ufp64) : Ufp64 :=
  let m := if mag.m.toInt < 0 then -mag.m else mag.m
  ⟨if sgn.m.toInt < 0 then -m else m, mag.exp⟩

/-- Exact model of `detail::unpacked::exact_ord_key` (`cmp.cuh:105-108`). -/
structure ExactOrdKey where
  se : Exp
  m : BitVec 64
  deriving DecidableEq, Repr

/-- Exact model of `detail::unpacked::make_exact_ord_key` (`cmp.cuh:111-125`). -/
def makeExactOrdKey (a : Ufp64) : ExactOrdKey :=
  let hi := hi32 a.m
  let lo := lo32 a.m
  let carry : Bool := ((hi &&& 0x1FFFFFFF#32) ||| lo) == 0#32
  let cm : BitVec 64 := if carry then makeI64 lo (hi.sshiftRight 1) else a.m
  let ce : Exp := if carry then a.exp.add (.finite 1) else a.exp
  let ep : Exp := (ce.add (.finite 2048)).maxNaN (.finite 0)
  let se : Exp :=
    if hi.msb then
      match ep with
      | .finite e => .finite (-e)
      | .negInf => .posInf
      | .posInf => .negInf
      | .nan => .nan
    else ep
  ⟨se, cm⟩

def ufp64Eq (a b : Ufp64) : Bool :=
  let ka := makeExactOrdKey a
  let kb := makeExactOrdKey b
  ka.se.eq kb.se && (ka.se.eq (.finite 0) || (ka.m == kb.m))

def ufp64Lt (a b : Ufp64) : Bool :=
  let ka := makeExactOrdKey a
  let kb := makeExactOrdKey b
  ka.se.lt kb.se || (ka.se.eq kb.se && !ka.se.eq (.finite 0) && ka.m.slt kb.m)

def ufp64Le (a b : Ufp64) : Bool :=
  let ka := makeExactOrdKey a
  let kb := makeExactOrdKey b
  ka.se.lt kb.se || (ka.se.eq kb.se && (ka.se.eq (.finite 0) || ka.m.sle kb.m))

def ufp64Fmin (a b : Ufp64) : Ufp64 :=
  if ufp64IsNaN a then b
  else if ufp64IsNaN b then a
  else if ufp64IsZero a && ufp64IsZero b then if a.m.msb then a else b
  else if ufp64Lt a b then a else b

def ufp64Fmax (a b : Ufp64) : Ufp64 :=
  if ufp64IsNaN a then b
  else if ufp64IsNaN b then a
  else if ufp64IsZero a && ufp64IsZero b then if !a.m.msb then a else b
  else if ufp64Lt b a then a else b

/-! ## Predicate correctness -/

theorem ufp64IsNaN_correct {a : Ufp64} (ha : a.Valid) :
    ufp64IsNaN a = Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) := by
  cases he : a.exp with
  | nan => simp [ufp64IsNaN, he, ufp64ToDouble_nan he, b64QNaN_isNaN]
  | negInf =>
    rw [ufp64ToDouble_negInf ha he]
    simp [ufp64IsNaN, he, Bits.isNaN, decode_b64_zero, Value.isNaN]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he]
    simp [ufp64IsNaN, he, Bits.isNaN, decode_b64_inf, Value.isNaN]
  | finite e =>
    have hf := (ufp64ToDouble_finite_isFinite ha he).1
    simp only [ufp64IsNaN, he]
    unfold Bits.isFinite at hf; unfold Bits.isNaN
    cases hd : decode (f := Format.binary64) (ufp64ToDouble a) <;>
      simp [hd, Value.isFinite, Value.isNaN] at hf ⊢

theorem ufp64IsZero_correct {a : Ufp64} (ha : a.Valid) :
    ufp64IsZero a = Bits.isZero (f := Format.binary64) (ufp64ToDouble a) := by
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]; simp only [ufp64IsZero, he]
    have h := decode_b64QNaN_isNaN
    unfold Bits.isZero
    cases hd : decode (f := Format.binary64) (b64QNaN : Bits Format.binary64) <;>
      simp_all [Value.isNaN, Value.isZero, Value.cls]
    split <;> decide
  | negInf =>
    rw [ufp64ToDouble_negInf ha he]
    simp [ufp64IsZero, he, Bits.isZero, decode_b64_zero, Value.isZero, Value.cls]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he]
    simp [ufp64IsZero, he, Bits.isZero, decode_b64_inf, Value.isZero, Value.cls]
  | finite e =>
    simp [ufp64IsZero, he, (ufp64ToDouble_finite_isFinite ha he).2.1]

theorem ufp64IsInf_correct {a : Ufp64} (ha : a.Valid) :
    ufp64IsInf a = Bits.isInf (f := Format.binary64) (ufp64ToDouble a) := by
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]; simp only [ufp64IsInf, he]
    have h := decode_b64QNaN_isNaN
    unfold Bits.isInf
    cases hd : decode (f := Format.binary64) (b64QNaN : Bits Format.binary64) <;>
      simp_all [Value.isNaN, Value.isInf]
  | negInf =>
    rw [ufp64ToDouble_negInf ha he]
    simp [ufp64IsInf, he, Bits.isInf, decode_b64_zero, Value.isInf]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he]
    simp [ufp64IsInf, he, Bits.isInf, decode_b64_inf, Value.isInf]
  | finite e =>
    have hf := (ufp64ToDouble_finite_isFinite ha he).1
    simp only [ufp64IsInf, he]
    unfold Bits.isFinite at hf; unfold Bits.isInf
    cases hd : decode (f := Format.binary64) (ufp64ToDouble a) <;>
      simp [hd, Value.isFinite, Value.isInf] at hf ⊢

theorem ufp64IsFinite_correct {a : Ufp64} (ha : a.Valid) :
    ufp64IsFinite a = Bits.isFinite (f := Format.binary64) (ufp64ToDouble a) := by
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]; simp only [ufp64IsFinite, he]
    have h := decode_b64QNaN_isNaN
    unfold Bits.isFinite
    cases hd : decode (f := Format.binary64) (b64QNaN : Bits Format.binary64) <;>
      simp_all [Value.isNaN, Value.isFinite]
  | negInf =>
    rw [ufp64ToDouble_negInf ha he]
    simp [ufp64IsFinite, he, Bits.isFinite, decode_b64_zero, Value.isFinite]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he]
    simp [ufp64IsFinite, he, Bits.isFinite, decode_b64_inf, Value.isFinite]
  | finite e =>
    simp [ufp64IsFinite, he, (ufp64ToDouble_finite_isFinite ha he).1]

theorem ufp64Signbit_correct {a : Ufp64} (ha : a.Valid) (hnn : ufp64IsNaN a = false) :
    ufp64Signbit a = Bits.sign (f := Format.binary64) (ufp64ToDouble a) := by
  cases he : a.exp with
  | nan => simp [ufp64IsNaN, he] at hnn
  | negInf =>
    rw [ufp64ToDouble_negInf ha he, b64_zero_bits]
    rw [show Bits.sign (f := Format.binary64) _ = BitVec.msb _ from b64_sign_eq_msb _]
    unfold ufp64Signbit; cases a.m.msb <;> decide
  | posInf =>
    rw [ufp64ToDouble_posInf ha he, b64_inf_bits]
    rw [show Bits.sign (f := Format.binary64) _ = BitVec.msb _ from b64_sign_eq_msb _]
    unfold ufp64Signbit; cases a.m.msb <;> decide
  | finite e =>
    exact (ufp64ToDouble_finite_isFinite ha he).2.2.symm

/-! ## `makeExactOrdKey` algebraic characterization -/

private theorem hi32_msb_eq (m : BitVec 64) : (hi32 m).msb = m.msb := by
  simp [hi32, BitVec.msb_eq_getLsbD_last]

private theorem carry_iff_eq_pow61 {m : BitVec 64}
    (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61) :
    (((hi32 m &&& 0x1FFFFFFF#32) ||| lo32 m) == 0#32) = true ↔
      m = 0x2000000000000000#64 ∨ m = 0xE000000000000000#64 := by
  have hti := BitVec.toInt_eq_toNat_cond m
  have hlt := m.isLt
  have hhi_nat : (hi32 m).toNat = m.toNat / 2 ^ 32 := by
    have h1 : (hi32 m).toNat = (m.toNat >>> 32) % 2 ^ 32 := by simp [hi32, BitVec.extractLsb'_toNat]
    rw [h1, Nat.shiftRight_eq_div_pow]
    exact Nat.mod_eq_of_lt (by omega)
  have hlo_nat : (lo32 m).toNat = m.toNat % 2 ^ 32 := by
    simp [lo32, BitVec.extractLsb'_toNat]
  have hand_nat : (hi32 m &&& 0x1FFFFFFF#32).toNat = (hi32 m).toNat % 2 ^ 29 := by
    rw [BitVec.toNat_and]
    simpa [show (0x1FFFFFFF#32).toNat = 2 ^ 29 - 1 by decide] using
      Nat.and_two_pow_sub_one_eq_mod (hi32 m).toNat 29
  have hbv0 : ∀ x : BitVec 32, x = 0#32 ↔ x.toNat = 0 := fun x => by
    constructor
    · intro h; rw [h]; rfl
    · intro h; exact BitVec.eq_of_toNat_eq (by simpa using h)
  rw [beq_iff_eq, hbv0, BitVec.toNat_or, hand_nat, hhi_nat, hlo_nat]
  have hzero : ∀ x y : Nat, (x ||| y) = 0 ↔ x = 0 ∧ y = 0 := fun x y => by
    constructor
    · intro h
      have ht : ∀ i, x.testBit i = false ∧ y.testBit i = false := fun i => by
        have := congrArg (·.testBit i) h
        simp [Nat.testBit_or] at this
        exact this
      constructor
      · exact Nat.eq_of_testBit_eq fun i => by simp [(ht i).1]
      · exact Nat.eq_of_testBit_eq fun i => by simp [(ht i).2]
    · rintro ⟨rfl, rfl⟩; rfl
  rw [hzero]
  constructor
  · rintro ⟨h1, h2⟩
    have hm_div : m.toNat % 2 ^ 61 = 0 := by omega
    by_cases hneg : 2 * m.toNat < 2 ^ 64
    · left; exact BitVec.eq_of_toNat_eq (by
        have : m.toInt = m.toNat := by simp [hneg] at hti; omega
        change m.toNat = 0x2000000000000000; omega)
    · right; exact BitVec.eq_of_toNat_eq (by
        have : m.toInt = m.toNat - 2 ^ 64 := by simp [hneg] at hti; omega
        change m.toNat = 0xE000000000000000; omega)
  · rintro (rfl | rfl) <;> decide

private theorem makeExactOrdKey_carry_cm {m : BitVec 64}
    (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61)
    (hc : (((hi32 m &&& 0x1FFFFFFF#32) ||| lo32 m) == 0#32) = true) :
    makeI64 (lo32 m) ((hi32 m).sshiftRight 1) =
      if m.msb then 0xF000000000000000#64 else 0x1000000000000000#64 := by
  rcases (carry_iff_eq_pow61 hlo hhi).mp hc with rfl | rfl <;> decide

/-- Canonical-mantissa invariant for `±Inf`, required by `make_exact_ord_key`-based
`eq`/`lt`/`le` in `cmp.cuh:128-162` (which only masks `ka.m == kb.m` for `ka.se == 0.0f`).
`ufp64FromDouble` and all arithmetic paths emit `±kUfp64One` (`±2^60`) for `±Inf`;
`make_exact_ord_key` also collapses `±2^61` onto `±2^60`. -/
def CanonicalInf (u : Ufp64) : Prop :=
  u.exp = .posInf → u.m.toInt.natAbs = 2 ^ 60 ∨ u.m.toInt.natAbs = 2 ^ 61

private theorem makeExactOrdKey_posInf_se {a : Ufp64} (he : a.exp = .posInf) :
    (makeExactOrdKey a).se = (if a.m.msb then .negInf else .posInf) := by
  unfold makeExactOrdKey; dsimp only
  rw [hi32_msb_eq, he]
  split <;> (cases a.m.msb <;> simp [Exp.add, Exp.maxNaN])

private theorem makeExactOrdKey_posInf_m {a : Ufp64} (he : a.exp = .posInf)
    (hi : CanonicalInf a) :
    (makeExactOrdKey a).m = if a.m.msb then -kUfp64One else kUfp64One := by
  have hcm := hi he
  have hti := BitVec.toInt_eq_toNat_cond a.m
  have hlt := a.m.isLt
  have hcases : a.m = 0x1000000000000000#64 ∨ a.m = 0xF000000000000000#64 ∨
      a.m = 0x2000000000000000#64 ∨ a.m = 0xE000000000000000#64 := by
    by_cases hneg : 2 * a.m.toNat < 2 ^ 64
    · have : a.m.toInt = a.m.toNat := by simp [hneg] at hti; omega
      rcases hcm with h | h
      · left; exact BitVec.eq_of_toNat_eq (by change a.m.toNat = 0x1000000000000000; omega)
      · right; right; left; exact BitVec.eq_of_toNat_eq (by change a.m.toNat = 0x2000000000000000; omega)
    · have : a.m.toInt = a.m.toNat - 2 ^ 64 := by simp [hneg] at hti; omega
      rcases hcm with h | h
      · right; left; exact BitVec.eq_of_toNat_eq (by change a.m.toNat = 0xF000000000000000; omega)
      · right; right; right; exact BitVec.eq_of_toNat_eq (by change a.m.toNat = 0xE000000000000000; omega)
  unfold makeExactOrdKey; dsimp only
  rcases hcases with hm | hm | hm | hm <;> simp [hm, kUfp64One] <;> decide

theorem makeExactOrdKey_zero_iff {a : Ufp64} (hv : a.Valid) (hnn : ufp64IsNaN a = false) :
    (makeExactOrdKey a).se = .finite 0 ↔ ufp64IsZero a = true := by
  cases he : a.exp with
  | nan => simp [ufp64IsNaN, he] at hnn
  | negInf =>
    unfold makeExactOrdKey ufp64IsZero; dsimp only
    rw [hi32_msb_eq, he]
    split <;> (cases a.m.msb <;> simp [Exp.add, Exp.maxNaN])
  | posInf =>
    have hse := makeExactOrdKey_posInf_se he
    simp only [ufp64IsZero, he, Bool.false_eq_true, iff_false, hse]
    cases a.m.msb <;> decide
  | finite e =>
    unfold Ufp64.Valid at hv; rw [he] at hv
    rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
    unfold makeExactOrdKey ufp64IsZero; dsimp only
    rw [hi32_msb_eq, he]
    simp only [Bool.false_eq_true, iff_false]
    by_cases hc : (((hi32 a.m &&& 0x1FFFFFFF#32) ||| lo32 a.m) == 0#32) = true
    · simp only [hc, ↓reduceIte, Exp.add, Exp.maxNaN]
      rw [show max (e + 1 + 2048) 0 = e + 1 + 2048 by omega]
      cases a.m.msb <;> simp <;> omega
    · have hcf : (((hi32 a.m &&& 0x1FFFFFFF#32) ||| lo32 a.m) == 0#32) = false :=
        Bool.eq_false_iff.mpr hc
      simp only [hcf, Bool.false_eq_true, ↓reduceIte, Exp.add, Exp.maxNaN]
      rw [show max (e + 2048) 0 = e + 2048 by omega]
      cases a.m.msb <;> simp <;> omega

theorem makeExactOrdKey_inf_iff {a : Ufp64} (_hv : a.Valid) (hnn : ufp64IsNaN a = false) :
    ((makeExactOrdKey a).se = .negInf ∨ (makeExactOrdKey a).se = .posInf) ↔
      ufp64IsInf a = true := by
  cases he : a.exp with
  | nan => simp [ufp64IsNaN, he] at hnn
  | negInf =>
    unfold makeExactOrdKey ufp64IsInf; dsimp only
    rw [hi32_msb_eq, he]
    split <;> (cases a.m.msb <;> simp [Exp.add, Exp.maxNaN])
  | posInf =>
    have hse := makeExactOrdKey_posInf_se he
    simp only [ufp64IsInf, he, iff_true, hse]
    cases a.m.msb <;> simp
  | finite e =>
    unfold makeExactOrdKey ufp64IsInf; dsimp only
    rw [hi32_msb_eq, he]
    simp only [Bool.false_eq_true, iff_false]
    cases (((hi32 a.m &&& 0x1FFFFFFF#32) ||| lo32 a.m) == 0#32) <;>
      cases a.m.msb <;> simp [Exp.add, Exp.maxNaN]

private theorem finite_abs_rat {u : Ufp64} {e : Int} (hu : u.Valid) (heu : u.exp = .finite e) :
    ratAbs (decode (f := Format.binary64) (ufp64ToDouble u)).rat =
    ((u.m.toInt.natAbs / 256 : Nat) : Rat) * (2 : Rat) ^ (e - 52) := by
  have hrat := ufp64ToDouble_rat hu heu
  unfold Ufp64.Valid at hu; rw [heu] at hu
  have h256 := (ufp64_low8_zero_iff u.m).mp hu.2.2.1
  have hp : (0 : Rat) < (2 : Rat) ^ (e - 60) := RoundInterval.zpow_pos' (by decide) _
  rw [hrat]
  have habs_m : ratAbs ((u.m.toInt : Rat) * (2 : Rat) ^ (e - 60)) =
      ratAbs (u.m.toInt : Rat) * (2 : Rat) ^ (e - 60) := by
    by_cases hneg : u.m.toInt < 0
    · have hm : (u.m.toInt : Rat) < 0 := by exact_mod_cast hneg
      rw [ratAbs_of_neg (rat_mul_neg_of_neg_of_pos hm hp), ratAbs_of_neg hm, Rat.neg_mul]
    · have hm : (0 : Rat) ≤ (u.m.toInt : Rat) := by exact_mod_cast (by omega : 0 ≤ u.m.toInt)
      have hnn : ¬((u.m.toInt : Rat) * (2 : Rat) ^ (e - 60) < 0) :=
        Rat.not_lt.mpr (Rat.mul_nonneg hm (Rat.le_of_lt hp))
      have hmn : ¬((u.m.toInt : Rat) < 0) := Rat.not_lt.mpr hm
      unfold ratAbs; simp [hnn, hmn]
  rw [habs_m, rat_cast_abs]
  have hmul : u.m.toInt.natAbs = (u.m.toInt.natAbs / 256) * 256 := by omega
  have h256r : ((u.m.toInt.natAbs : Nat) : Rat) =
      ((u.m.toInt.natAbs / 256 : Nat) : Rat) * (2 : Rat) ^ (8 : Int) := by
    have hcast : ((u.m.toInt.natAbs : Nat) : Rat) = (((u.m.toInt.natAbs / 256) * 256 : Nat) : Rat) :=
      congrArg (fun k : Nat => (k : Rat)) hmul
    rw [hcast, Rat.natCast_mul]; rfl
  rw [h256r, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
  congr 2; omega

private theorem finite_neg_iff {u : Ufp64} {e : Int} (hu : u.Valid) (heu : u.exp = .finite e) :
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat < 0 ↔ u.m.msb = true := by
  rw [ufp64ToDouble_rat hu heu, ufp64_m_msb_iff]
  have hp : (0 : Rat) < (2 : Rat) ^ (e - 60) := RoundInterval.zpow_pos' (by decide) _
  constructor
  · intro hlt
    by_cases hmi : u.m.toInt < 0
    · exact hmi
    · exfalso
      have hnn : (0 : Rat) ≤ (u.m.toInt : Rat) := by exact_mod_cast (by omega : 0 ≤ u.m.toInt)
      exact Rat.not_lt.mpr (Rat.mul_nonneg hnn (Rat.le_of_lt hp)) hlt
  · intro hmi
    exact rat_mul_neg_of_neg_of_pos (by exact_mod_cast hmi) hp

private theorem finite_rat_ne_zero {u : Ufp64} {e : Int} (hu : u.Valid) (heu : u.exp = .finite e) :
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat ≠ 0 := by
  rw [ufp64ToDouble_rat hu heu]
  unfold Ufp64.Valid at hu; rw [heu] at hu
  have hp : (0 : Rat) < (2 : Rat) ^ (e - 60) := RoundInterval.zpow_pos' (by decide) _
  intro h
  by_cases hpos : 0 < u.m.toInt
  · have := Rat.mul_pos (by exact_mod_cast hpos : (0 : Rat) < u.m.toInt) hp; grind
  · have hneg : u.m.toInt < 0 := by omega
    have := rat_mul_neg_of_neg_of_pos (by exact_mod_cast hneg : (u.m.toInt : Rat) < 0) hp; grind

private def canonSig (e : Int) (q : Nat) : Int × Nat :=
  if q = 2 ^ 53 then (e + 1, 2 ^ 52) else (e, q)

private theorem canonSig_rat (e : Int) (q : Nat) :
    (q : Rat) * (2 : Rat) ^ (e - 52) =
    ((canonSig e q).2 : Rat) * (2 : Rat) ^ ((canonSig e q).1 - 52) := by
  dsimp [canonSig]; split
  · rename_i hq; subst hq
    have h2 : (2 : Rat) ^ (1 : Int) = ((2 : Nat) : Rat) := by simp
    have hpow : ((2 ^ 53 : Nat) : Rat) = ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (1 : Int) := by
      rw [h2, ← Rat.natCast_mul, ← Nat.pow_succ]
    rw [hpow, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
    congr 2; omega
  · rfl

private theorem canonSig_key_aux (B : Nat) (e : Int) (q : Nat) (he : -1075 ≤ e)
    (hq1 : B ≤ q) (hq2 : q ≤ 2 * B) (hmin : e = -1075 → q = 2 * B) :
    ((e + 1074) * (B : Int) + (q : Int)).toNat =
    ((if q = 2 * B then e + 1 else e) + 1075).toNat * B +
    ((if q = 2 * B then B else q) - B) := by
  have hnn : (0 : Int) ≤ (B : Int) := Int.natCast_nonneg B
  by_cases hq : q = 2 * B
  · subst hq
    simp only [ite_true, Nat.sub_self, Nat.add_zero]
    have h1 : (e + 1074) * (B : Int) + ((2 * B : Nat) : Int) = (e + 1 + 1075) * (B : Int) := by
      rw [Int.natCast_mul, show ((2 : Nat) : Int) = (2 : Int) from rfl, ← Int.add_mul]
      congr 1; omega
    have h2 : 0 ≤ e + 1 + 1075 := by omega
    rw [h1, Int.toNat_mul h2 hnn, Int.toNat_natCast]
  · simp only [hq, ite_false]
    have hne : e ≠ -1075 := fun h => hq (hmin h)
    have h1 : (e + 1074) * (B : Int) + (q : Int) =
        (e + 1075) * (B : Int) + ((q - B : Nat) : Int) := by
      rw [show (q : Int) = (B : Int) + ((q - B : Nat) : Int) by omega,
          ← Int.add_assoc,
          show (e + 1074) * (B : Int) + (B : Int) = (e + 1074 + 1) * (B : Int) by
            rw [Int.add_mul (e + 1074) 1 (B : Int), Int.one_mul]]
      have he' : e + 1074 + 1 = e + 1075 := by omega
      rw [he']
    have h2 : 0 ≤ e + 1075 := by omega
    rw [h1, Int.toNat_add (Int.mul_nonneg h2 hnn) (Int.natCast_nonneg _),
        Int.toNat_mul h2 hnn, Int.toNat_natCast, Int.toNat_natCast]

private theorem canonSig_key (e : Int) (q : Nat) (he : -1075 ≤ e)
    (hq1 : 2 ^ 52 ≤ q) (hq2 : q ≤ 2 ^ 53) (hmin : e = -1075 → q = 2 ^ 53) :
    ((e + 1074) * 2 ^ 52 + (q : Int)).toNat =
    ((canonSig e q).1 + 1075).toNat * 2 ^ 52 + ((canonSig e q).2 - 2 ^ 52) := by
  have h253 : 2 ^ 53 = 2 * 2 ^ 52 := by rw [Nat.pow_succ, Nat.mul_comm]
  have hcast : (2 : Int) ^ 52 = ((2 ^ 52 : Nat) : Int) := (Int.natCast_pow 2 52).symm
  have hres := canonSig_key_aux (2 ^ 52) e q he hq1 (h253 ▸ hq2) (fun h => h253 ▸ hmin h)
  rw [hcast]
  have hc1 : (canonSig e q).1 = if q = 2 * 2 ^ 52 then e + 1 else e := by
    unfold canonSig; rw [h253]; split <;> rfl
  have hc2 : (canonSig e q).2 = if q = 2 * 2 ^ 52 then 2 ^ 52 else q := by
    unfold canonSig; rw [h253]; split <;> rfl
  rw [hc1, hc2]; exact hres

private theorem sig_div256_bounds {u : Ufp64} {e : Int} (hu : u.Valid) (he : u.exp = .finite e) :
    2 ^ 52 ≤ u.m.toInt.natAbs / 256 ∧ u.m.toInt.natAbs / 256 ≤ 2 ^ 53 ∧
    (e = -1075 → u.m.toInt.natAbs / 256 = 2 ^ 53) := by
  unfold Ufp64.Valid at hu; rw [he] at hu
  refine ⟨?_, ?_, ?_⟩
  · have h := Nat.div_le_div_right (c := 2 ^ 8) hu.1
    rw [show (60 : Nat) = 52 + 8 by decide, Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)] at h
    exact h
  · have h := Nat.div_le_div_right (c := 2 ^ 8) hu.2.1
    rw [show (61 : Nat) = 53 + 8 by decide, Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)] at h
    exact h
  · intro heq
    have hdiv := hu.2.2.2.2.2.2 (by omega); rw [heq] at hdiv
    have h61 : (-1014 - (-1075 : Int)).toNat = 61 := by decide
    rw [h61] at hdiv
    rcases hdiv with ⟨k, hk⟩
    have hk_eq : k = 1 := by
      have hlo := hu.1; have hhi := hu.2.1
      rw [hk] at hlo hhi
      have hlt : 2 ^ 60 < 2 ^ 61 := Nat.pow_lt_pow_right (by decide) (by decide)
      cases k with
      | zero => simp at hlo
      | succ k' =>
        cases k' with
        | zero => rfl
        | succ k'' =>
          have : 2 ^ 61 * 2 ≤ 2 ^ 61 * (k'' + 2) := Nat.mul_le_mul_left _ (by omega)
          omega
    have hq61 : 2 ^ 61 / 256 = 2 ^ 53 := by
      rw [show (256 : Nat) = 2 ^ 8 by decide, show (61 : Nat) = 53 + 8 by decide,
          Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)]
    exact Eq.trans (congrArg (· / 256) (hk.trans (by rw [hk_eq, Nat.mul_one]))) hq61

private theorem lex_nat_lt {a b r1 r2 B : Nat} (hr1 : r1 < B) (hr2 : r2 < B) :
    a * B + r1 < b * B + r2 ↔ a < b ∨ (a = b ∧ r1 < r2) := by
  have hstep : ∀ x y r : Nat, x < y → r < B → x * B + r < y * B := by
    intro x y r hxy hr
    have h1 : (x + 1) * B ≤ y * B := Nat.mul_le_mul_right B hxy
    rw [Nat.add_mul, Nat.one_mul] at h1
    omega
  constructor
  · intro h
    by_cases hlt : a < b
    · exact Or.inl hlt
    · by_cases hgt : b < a
      · exfalso; have := hstep b a r2 hgt hr2; omega
      · have heq : a = b := by omega
        subst heq; exact Or.inr ⟨rfl, by omega⟩
  · rintro (hlt | ⟨heq, hr⟩)
    · have := hstep a b r1 hlt hr1; omega
    · subst heq; omega

private theorem rat_binade_lt {e1 e2 : Int} {q1 q2 : Nat}
    (h1 : q1 < 2 ^ 53) (hi2 : 2 ^ 52 ≤ q2) (hlt : e1 < e2) :
    (q1 : Rat) * (2 : Rat) ^ (e1 - 52) < (q2 : Rat) * (2 : Rat) ^ (e2 - 52) := by
  have hp1 := RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (e1 - 52)
  have hp2 := RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (e2 - 52)
  have hq1_lt : (q1 : Rat) < ((2 ^ 53 : Nat) : Rat) := by exact_mod_cast h1
  have hq2_ge : ((2 ^ 52 : Nat) : Rat) ≤ (q2 : Rat) := by exact_mod_cast hi2
  have hs1 : (q1 : Rat) * (2 : Rat) ^ (e1 - 52) < (2 : Rat) ^ (53 : Int) * (2 : Rat) ^ (e1 - 52) := by
    rw [show (2 : Rat) ^ (53 : Int) = ((2 ^ 53 : Nat) : Rat) from RoundInterval.zpow_natCast' 2 53]
    exact rat_mul_lt_mul_right hq1_lt hp1
  have hs2 : (2 : Rat) ^ (53 : Int) * (2 : Rat) ^ (e1 - 52) = (2 : Rat) ^ (e1 + 1) := by
    rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 1; omega
  have hs3 : (2 : Rat) ^ (e1 + 1) ≤ (2 : Rat) ^ e2 :=
    RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
  have hs4 : (2 : Rat) ^ e2 = (2 : Rat) ^ (52 : Int) * (2 : Rat) ^ (e2 - 52) := by
    rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 1; omega
  have hs5 : (2 : Rat) ^ (52 : Int) * (2 : Rat) ^ (e2 - 52) ≤ (q2 : Rat) * (2 : Rat) ^ (e2 - 52) := by
    rw [show (2 : Rat) ^ (52 : Int) = ((2 ^ 52 : Nat) : Rat) from RoundInterval.zpow_natCast' 2 52]
    exact rat_mul_le_mul_right hq2_ge (Rat.le_of_lt hp2)
  rw [hs2] at hs1; rw [hs4] at hs3
  exact Rat.not_le.mp fun h => Rat.not_le.mpr hs1 (Rat.le_trans hs3 (Rat.le_trans hs5 h))

private theorem makeExactOrdKey_finite_spec {a : Ufp64} {e : Int}
    (ha : a.Valid) (hea : a.exp = .finite e) :
    let ca := canonSig e (a.m.toInt.natAbs / 256)
    (makeExactOrdKey a).se = .finite (if a.m.msb then -(ca.1 + 2048) else ca.1 + 2048) ∧
    (makeExactOrdKey a).m.toInt =
      (if a.m.msb then -((ca.2 * 256 : Nat) : Int) else ((ca.2 * 256 : Nat) : Int)) ∧
    974 ≤ ca.1 + 2048 ∧ ca.1 + 2048 ≤ 3071 := by
  have hb := sig_div256_bounds ha hea
  unfold Ufp64.Valid at ha; rw [hea] at ha
  rcases ha with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have h256 := (ufp64_low8_zero_iff a.m).mp hlow
  have hq_iff : (a.m.toInt.natAbs / 256 = 2 ^ 53) ↔ a.m.toInt.natAbs = 2 ^ 61 := by
    have : 2 ^ 53 * 256 = 2 ^ 61 := by decide
    have hmul := Nat.div_mul_cancel h256
    omega
  have hc_iff : (((hi32 a.m &&& 0x1FFFFFFF#32) ||| lo32 a.m) == 0#32) = true ↔
      a.m.toInt.natAbs / 256 = 2 ^ 53 := by
    rw [carry_iff_eq_pow61 hlo hhi, hq_iff]
    constructor
    · rintro (h | h) <;> (rw [h]; decide)
    · intro h2
      have hti := BitVec.toInt_eq_toNat_cond a.m
      have hlt := a.m.isLt
      by_cases hneg : 2 * a.m.toNat < 2 ^ 64
      · left; exact BitVec.eq_of_toNat_eq (by
          have : a.m.toInt = a.m.toNat := by simp [hneg] at hti; omega
          change a.m.toNat = 0x2000000000000000; omega)
      · right; exact BitVec.eq_of_toNat_eq (by
          have : a.m.toInt = a.m.toNat - 2 ^ 64 := by simp [hneg] at hti; omega
          change a.m.toNat = 0xE000000000000000; omega)
  unfold makeExactOrdKey canonSig; dsimp only
  rw [hi32_msb_eq, hea]
  by_cases hq : a.m.toInt.natAbs / 256 = 2 ^ 53
  · have hc : (((hi32 a.m &&& 0x1FFFFFFF#32) ||| lo32 a.m) == 0#32) = true := hc_iff.mpr hq
    have hne1023 : e ≠ 1023 := by
      intro heq; have hlt := h1023 heq; have := hq_iff.mp hq; omega
    have hcm := makeExactOrdKey_carry_cm hlo hhi hc
    simp only [hc, hq, ↓reduceIte, Exp.add, Exp.maxNaN, hcm]
    rw [show max (e + 1 + 2048) 0 = e + 1 + 2048 by omega]
    refine ⟨by cases a.m.msb <;> simp, ?_, by omega, by omega⟩
    cases a.m.msb <;> decide
  · have hcf : (((hi32 a.m &&& 0x1FFFFFFF#32) ||| lo32 a.m) == 0#32) = false :=
      Bool.eq_false_iff.mpr fun hc => hq (hc_iff.mp hc)
    have hne1075 : e ≠ -1075 := fun heq => hq (hb.2.2 heq)
    simp only [hcf, hq, Bool.false_eq_true, ↓reduceIte, Exp.add, Exp.maxNaN]
    rw [show max (e + 2048) 0 = e + 2048 by omega]
    refine ⟨by cases a.m.msb <;> simp, ?_, by omega, by omega⟩
    have hmul : a.m.toInt.natAbs / 256 * 256 = a.m.toInt.natAbs := Nat.div_mul_cancel h256
    rw [hmul]
    cases hs : a.m.msb
    · have hnn := (ufp64_m_msb_false_iff a.m).mp hs; simp; omega
    · have hng := (ufp64_m_msb_iff a.m).mp hs; simp; omega

private theorem rat_binade_cmp {e1 e2 : Int} {q1 q2 : Nat}
    (hq1_lo : 2 ^ 52 ≤ q1) (hq1_hi : q1 < 2 ^ 53)
    (hq2_lo : 2 ^ 52 ≤ q2) (hq2_hi : q2 < 2 ^ 53) :
    let r1 := (q1 : Rat) * (2 : Rat) ^ (e1 - 52)
    let r2 := (q2 : Rat) * (2 : Rat) ^ (e2 - 52)
    (r1 < r2 ↔ e1 < e2 ∨ (e1 = e2 ∧ q1 < q2)) ∧
    (r1 = r2 ↔ e1 = e2 ∧ q1 = q2) := by
  have hmul_lt : ∀ {a b : Nat} {e : Int},
      a < b → (a : Rat) * (2 : Rat) ^ (e - 52) < (b : Rat) * (2 : Rat) ^ (e - 52) := fun h =>
    rat_mul_lt_mul_right (by exact_mod_cast h) (RoundInterval.zpow_pos' (by decide) _)
  constructor
  · constructor
    · intro hrl
      by_cases he : e1 < e2
      · exact Or.inl he
      · by_cases he2 : e2 < e1
        · exfalso; exact Rat.not_lt.mpr (Rat.le_of_lt hrl) (rat_binade_lt hq2_hi hq1_lo he2)
        · have heq : e1 = e2 := by omega
          rw [heq] at hrl; refine Or.inr ⟨heq, ?_⟩
          by_cases h : q1 < q2
          · exact h
          · exfalso
            have hle : ((q2 : Nat) : Rat) ≤ ((q1 : Nat) : Rat) := by exact_mod_cast (by omega : q2 ≤ q1)
            have hp := RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (e2 - 52)
            exact Rat.not_lt.mpr (rat_mul_le_mul_right hle (Rat.le_of_lt hp)) hrl
    · rintro (he | ⟨heq, hqlt⟩)
      · exact rat_binade_lt hq1_hi hq2_lo he
      · rw [heq]; exact hmul_lt hqlt
  · constructor
    · intro hrq
      by_cases he : e1 < e2
      · exfalso; have := rat_binade_lt hq1_hi hq2_lo he; grind
      · by_cases he2 : e2 < e1
        · exfalso; have := rat_binade_lt hq2_hi hq1_lo he2; grind
        · have heq : e1 = e2 := by omega
          rw [heq] at hrq; refine ⟨heq, ?_⟩
          by_cases h1 : q1 < q2
          · exfalso; have := hmul_lt (e := e2) h1; grind
          · by_cases h2 : q2 < q1
            · exfalso; have := hmul_lt (e := e2) h2; grind
            · omega
    · rintro ⟨heq, hqq⟩; rw [heq, hqq]

private theorem finite_decode_isFinite_val {u : Ufp64} {e : Int}
    (hu : u.Valid) (he : u.exp = .finite e) :
    ∃ s be m, decode (f := Format.binary64) (ufp64ToDouble u) = Value.finite s be m := by
  have hf := (ufp64ToDouble_finite_isFinite hu he).1
  unfold Bits.isFinite at hf
  cases hd : decode (f := Format.binary64) (ufp64ToDouble u) with
  | finite s be m => exact ⟨s, be, m, rfl⟩
  | inf _ | nan _ _ => simp [hd, Value.isFinite] at hf

theorem makeExactOrdKey_finite_cmp {a b : Ufp64} {ea eb : Int}
    (ha : a.Valid) (hb : b.Valid) (hea : a.exp = .finite ea) (heb : b.exp = .finite eb) :
    let ka := makeExactOrdKey a
    let kb := makeExactOrdKey b
    let ra := (decode (f := Format.binary64) (ufp64ToDouble a)).rat
    let rb := (decode (f := Format.binary64) (ufp64ToDouble b)).rat
    ((ka.se.eq kb.se && (ka.se.eq (.finite 0) || (ka.m == kb.m))) = true ↔ ra = rb) ∧
    ((ka.se.lt kb.se || (ka.se.eq kb.se && !ka.se.eq (.finite 0) && ka.m.slt kb.m)) = true ↔ ra < rb) ∧
    ((ka.se.lt kb.se || (ka.se.eq kb.se && (ka.se.eq (.finite 0) || ka.m.sle kb.m))) = true ↔ ra ≤ rb) := by
  have hka := makeExactOrdKey_finite_spec ha hea
  have hkb := makeExactOrdKey_finite_spec hb heb
  let ca := canonSig ea (a.m.toInt.natAbs / 256)
  let cb := canonSig eb (b.m.toInt.natAbs / 256)
  have hba := sig_div256_bounds ha hea
  have hbb := sig_div256_bounds hb heb
  have hca_q1 : 2 ^ 52 ≤ ca.2 := by dsimp [ca, canonSig]; split <;> omega
  have hca_q2 : ca.2 < 2 ^ 53 := by dsimp [ca, canonSig]; split <;> omega
  have hcb_q1 : 2 ^ 52 ≤ cb.2 := by dsimp [cb, canonSig]; split <;> omega
  have hcb_q2 : cb.2 < 2 ^ 53 := by dsimp [cb, canonSig]; split <;> omega
  have hra_abs : ratAbs (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
      (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) := by
    rw [finite_abs_rat ha hea]
    have hdiv : ((a.m.toInt.natAbs / 256 : Nat) : Rat) = ((a.m.toInt.natAbs / 256 : Nat) : Rat) := rfl
    exact canonSig_rat ea (a.m.toInt.natAbs / 256)
  have hrb_abs : ratAbs (decode (f := Format.binary64) (ufp64ToDouble b)).rat =
      (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) := by
    rw [finite_abs_rat hb heb]
    exact canonSig_rat eb (b.m.toInt.natAbs / 256)
  have hbc := rat_binade_cmp (e1 := ca.1) (e2 := cb.1) hca_q1 hca_q2 hcb_q1 hcb_q2
  have hra_nz := finite_rat_ne_zero ha hea
  have hrb_nz := finite_rat_ne_zero hb heb
  have hsa := finite_neg_iff ha hea
  have hsb := finite_neg_iff hb heb
  have hka_se : (makeExactOrdKey a).se =
      .finite (if a.m.msb then -(ca.1 + 2048) else ca.1 + 2048) := hka.1
  have hkb_se : (makeExactOrdKey b).se =
      .finite (if b.m.msb then -(cb.1 + 2048) else cb.1 + 2048) := hkb.1
  have hka_m : (makeExactOrdKey a).m.toInt =
      if a.m.msb then -((ca.2 * 256 : Nat) : Int) else ((ca.2 * 256 : Nat) : Int) := hka.2.1
  have hkb_m : (makeExactOrdKey b).m.toInt =
      if b.m.msb then -((cb.2 * 256 : Nat) : Int) else ((cb.2 * 256 : Nat) : Int) := hkb.2.1
  have hka_pos : 974 ≤ ca.1 + 2048 := hka.2.2.1
  have hkb_pos : 974 ≤ cb.1 + 2048 := hkb.2.2.1
  have hbeq_int : ((makeExactOrdKey a).m == (makeExactOrdKey b).m) = true ↔
      (makeExactOrdKey a).m.toInt = (makeExactOrdKey b).m.toInt := by
    rw [beq_iff_eq]; exact ⟨congrArg BitVec.toInt, BitVec.eq_of_toInt_eq⟩
  have hslt_int : (makeExactOrdKey a).m.slt (makeExactOrdKey b).m = true ↔
      (makeExactOrdKey a).m.toInt < (makeExactOrdKey b).m.toInt := by
    simp [BitVec.slt]
  have hsle_int : (makeExactOrdKey a).m.sle (makeExactOrdKey b).m = true ↔
      (makeExactOrdKey a).m.toInt ≤ (makeExactOrdKey b).m.toInt := by
    simp [BitVec.sle]
  have hse_nz : (makeExactOrdKey a).se.eq (.finite 0) = false := by
    rw [hka_se]; unfold Exp.eq; cases a.m.msb <;> simp <;> omega
  dsimp only
  simp only [hse_nz, Bool.not_false, Bool.false_or,
             Bool.or_eq_true, Bool.and_eq_true, hbeq_int, hslt_int, hsle_int]
  rw [hka_se, hkb_se, hka_m, hkb_m]
  cases hma : a.m.msb <;> cases hmb : b.m.msb <;> simp only [↓reduceIte, Bool.false_eq_true, Exp.eq, Exp.lt, decide_eq_true_eq, and_true]
  · have hra_pos : 0 < (decode (f := Format.binary64) (ufp64ToDouble a)).rat := by
      have : ¬ (decode (f := Format.binary64) (ufp64ToDouble a)).rat < 0 := by simp [hma] at hsa; exact hsa
      grind
    have hrb_pos : 0 < (decode (f := Format.binary64) (ufp64ToDouble b)).rat := by
      have : ¬ (decode (f := Format.binary64) (ufp64ToDouble b)).rat < 0 := by simp [hmb] at hsb; exact hsb
      grind
    have heqa : (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
        (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) := by
      rw [← ratAbs_of_pos hra_pos, hra_abs]
    have heqb : (decode (f := Format.binary64) (ufp64ToDouble b)).rat =
        (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) := by
      rw [← ratAbs_of_pos hrb_pos, hrb_abs]
    rw [heqa, heqb]
    have hm_eq : (ca.2 * 256 : Nat) = cb.2 * 256 ↔ ca.2 = cb.2 := by omega
    have hm_lt : (ca.2 * 256 : Nat) < cb.2 * 256 ↔ ca.2 < cb.2 := by omega
    have hm_le : (ca.2 * 256 : Nat) ≤ cb.2 * 256 ↔ ca.2 ≤ cb.2 := by omega
    simp only [Int.ofNat_inj, Int.ofNat_lt, Int.ofNat_le, hm_eq, hm_lt, hm_le]
    refine ⟨?_, ?_, ?_⟩
    · rw [hbc.2]; omega
    · rw [hbc.1]; omega
    · have hle_r : (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) ≤ (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) ↔
          (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) < (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) ∨
          (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) = (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) := by
        grind
      rw [hle_r, hbc.1, hbc.2]; omega
  · have hra_pos : 0 < (decode (f := Format.binary64) (ufp64ToDouble a)).rat := by
      have : ¬ (decode (f := Format.binary64) (ufp64ToDouble a)).rat < 0 := by simp [hma] at hsa; exact hsa
      grind
    have hrb_neg : (decode (f := Format.binary64) (ufp64ToDouble b)).rat < 0 := hsb.mpr hmb
    have hp1 : 974 ≤ ca.1 + 2048 := by dsimp [ca]; exact hka_pos
    have hp2 : 974 ≤ cb.1 + 2048 := by dsimp [cb]; exact hkb_pos
    have hnot_eq : ¬ ca.1 + 2048 = -(cb.1 + 2048) := by omega
    have hnot_lt : ¬ ca.1 + 2048 < -(cb.1 + 2048) := by omega
    refine ⟨⟨fun h => (hnot_eq h.1).elim, by grind⟩,
            ⟨fun hc => by rcases hc with h | ⟨h, _⟩; exact (hnot_lt h).elim; exact (hnot_eq h).elim, by grind⟩,
            ⟨fun hc => by rcases hc with h | ⟨h, _⟩; exact (hnot_lt h).elim; exact (hnot_eq h).elim, by grind⟩⟩
  · have hra_neg : (decode (f := Format.binary64) (ufp64ToDouble a)).rat < 0 := hsa.mpr hma
    have hrb_pos : 0 < (decode (f := Format.binary64) (ufp64ToDouble b)).rat := by
      have : ¬ (decode (f := Format.binary64) (ufp64ToDouble b)).rat < 0 := by simp [hmb] at hsb; exact hsb
      grind
    have hp1 : 974 ≤ ca.1 + 2048 := by dsimp [ca]; exact hka_pos
    have hp2 : 974 ≤ cb.1 + 2048 := by dsimp [cb]; exact hkb_pos
    refine ⟨⟨by intro h; omega, by grind⟩,
            ⟨fun _ => by grind, fun _ => Or.inl (by omega)⟩,
            ⟨fun _ => by grind, fun _ => Or.inl (by omega)⟩⟩
  · have hra_neg : (decode (f := Format.binary64) (ufp64ToDouble a)).rat < 0 := hsa.mpr hma
    have hrb_neg : (decode (f := Format.binary64) (ufp64ToDouble b)).rat < 0 := hsb.mpr hmb
    have heqa : (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
        -((ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52)) := by
      have := ratAbs_of_neg hra_neg; rw [hra_abs] at this; grind
    have heqb : (decode (f := Format.binary64) (ufp64ToDouble b)).rat =
        -((cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52)) := by
      have := ratAbs_of_neg hrb_neg; rw [hrb_abs] at this; grind
    rw [heqa, heqb]
    have hbc_rev := rat_binade_cmp (e1 := cb.1) (e2 := ca.1) hcb_q1 hcb_q2 hca_q1 hca_q2
    simp only [Int.neg_inj, Int.neg_lt_neg_iff, Int.neg_le_neg_iff,
               Int.ofNat_inj, Int.ofNat_lt, Int.ofNat_le]
    have hm_eq : (ca.2 * 256 : Nat) = cb.2 * 256 ↔ ca.2 = cb.2 := by omega
    have hm_lt : (cb.2 * 256 : Nat) < ca.2 * 256 ↔ cb.2 < ca.2 := by omega
    have hm_le : (cb.2 * 256 : Nat) ≤ ca.2 * 256 ↔ cb.2 ≤ ca.2 := by omega
    simp only [hm_eq, hm_lt, hm_le]
    refine ⟨?_, ?_, ?_⟩
    · have : -((ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52)) = -((cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52)) ↔
          (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) = (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) := by grind
      rw [this, hbc.2]; omega
    · have : -((ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52)) < -((cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52)) ↔
          (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) < (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) := by grind
      rw [this, hbc_rev.1]; omega
    · have : -((ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52)) ≤ -((cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52)) ↔
          (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) < (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) ∨
          (ca.2 : Rat) * (2 : Rat) ^ (ca.1 - 52) = (cb.2 : Rat) * (2 : Rat) ^ (cb.1 - 52) := by grind
      have h1 := hbc_rev.1; have h2 := hbc.2; rw [this, h1, h2]; constructor <;> intro h <;> omega

/-! ## IEEE-754 comparison correctness -/

private theorem bool_eq_iff_true {x y : Bool} : x = y ↔ (x = true ↔ y = true) := by
  cases x <;> cases y <;> simp

private theorem zero_rat_val (s : Bool) :
    (Value.finite s 0 0 : Value Format.binary64).rat = 0 := by
  simp [Value.rat, Value.toRat?, Value.sig]

private theorem ufp64_cmp_equiv {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hia : CanonicalInf a) (hib : CanonicalInf b) :
    let c := Spec.cmp Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)
    ufp64Eq a b = (c == .eq) ∧
    ufp64Lt a b = (c == .lt) ∧
    ufp64Le a b = (c == .lt || c == .eq) := by
  have hfin_se : ∀ {u : Ufp64} {e : Int}, u.Valid → u.exp = .finite e →
      ∃ s : Int, (makeExactOrdKey u).se = .finite s ∧ (974 ≤ s ∨ s ≤ -974) := by
    intro u e hu heu
    have hs := makeExactOrdKey_finite_spec hu heu
    refine ⟨if u.m.msb then -((canonSig e (u.m.toInt.natAbs / 256)).1 + 2048)
            else (canonSig e (u.m.toInt.natAbs / 256)).1 + 2048, hs.1, ?_⟩
    cases u.m.msb <;> simp <;> omega
  have hzero_se : ∀ {u : Ufp64}, u.Valid → u.exp = .negInf →
      (makeExactOrdKey u).se = .finite 0 := fun hu heu =>
    (makeExactOrdKey_zero_iff hu (by simp [ufp64IsNaN, heu])).mpr (by simp [ufp64IsZero, heu])
  have hinf_m : ∀ {u : Ufp64}, u.exp = .posInf → CanonicalInf u →
      (makeExactOrdKey u).se = (if u.m.msb then .negInf else .posInf) ∧
      (makeExactOrdKey u).m = if u.m.msb then -kUfp64One else kUfp64One :=
    fun he hi => ⟨makeExactOrdKey_posInf_se he, makeExactOrdKey_posInf_m he hi⟩
  have hnan_se : ∀ {u : Ufp64}, u.exp = .nan → (makeExactOrdKey u).se = .nan := by
    intro u heu; unfold makeExactOrdKey; dsimp only; rw [heu]
    cases (hi32 u.m).msb <;> simp [Exp.add, Exp.maxNaN]
  have hnan_dec : ∀ {u : Ufp64}, u.Valid → u.exp = .nan →
      (decode (f := Format.binary64) (ufp64ToDouble u)).isNaN = true := by
    intro u hu heu
    have h := ufp64IsNaN_correct hu
    simp only [ufp64IsNaN, heu, Bits.isNaN] at h; exact h.symm
  unfold ufp64Eq ufp64Lt ufp64Le Spec.cmp
  dsimp only
  cases hea : a.exp with
  | nan =>
    simp [hnan_se hea, hnan_dec ha hea, Exp.eq, Exp.lt]
  | negInf =>
    have hsea := hzero_se ha hea
    have hda := ufp64ToDouble_negInf ha hea
    cases heb : b.exp with
    | nan =>
      simp [hsea, hnan_se heb, hnan_dec hb heb, Exp.eq, Exp.lt]
    | negInf =>
      have hseb := hzero_se hb heb
      have hdb := ufp64ToDouble_negInf hb heb
      have hd1 : decode (f := Format.binary64) (ufp64ToDouble a) = .finite a.m.msb 0 0 := by
        rw [hda]; exact decode_b64_zero a.m.msb
      have hd2 : decode (f := Format.binary64) (ufp64ToDouble b) = .finite b.m.msb 0 0 := by
        rw [hdb]; exact decode_b64_zero b.m.msb
      rw [hsea, hseb, hd1, hd2]
      simp [Value.isNaN, Exp.eq, Exp.lt, zero_rat_val]
    | posInf =>
      have hseb := (hinf_m heb hib).1
      have hdb := ufp64ToDouble_posInf hb heb
      have hd1 : decode (f := Format.binary64) (ufp64ToDouble a) = .finite a.m.msb 0 0 := by
        rw [hda]; exact decode_b64_zero a.m.msb
      have hd2 : decode (f := Format.binary64) (ufp64ToDouble b) = .inf b.m.msb := by
        rw [hdb]; exact decode_b64_inf b.m.msb
      rw [hsea, hseb, hd1, hd2]
      cases b.m.msb <;> simp [Value.isNaN, Exp.eq, Exp.lt]
    | finite eb =>
      obtain ⟨sb, hseb, _⟩ := hfin_se hb heb
      obtain ⟨s, be, m, hdb⟩ := finite_decode_isFinite_val hb heb
      have hrb_nz := finite_rat_ne_zero hb heb
      have hsb_neg := finite_neg_iff hb heb
      rw [hsea, hseb, hda, decode_b64_zero, hdb]
      rw [hdb] at hrb_nz hsb_neg
      simp only [Value.isNaN, Bool.false_or, Bool.false_eq_true, ↓reduceIte,
                 Exp.eq, Exp.lt, zero_rat_val]
      cases hmb : b.m.msb
      · have hsb_p : 0 < sb := by
          have h1 := (makeExactOrdKey_finite_spec hb heb).1
          have h2 := (makeExactOrdKey_finite_spec hb heb).2.2.1
          rw [hseb, hmb] at h1; simp at h1; omega
        have hrb_nlt : ¬ (Value.finite s be m : Value Format.binary64).rat < 0 := by
          simp [hmb] at hsb_neg; exact hsb_neg
        have hrb_p : 0 < (Value.finite s be m : Value Format.binary64).rat := by grind
        simp [show ¬ (0 : Int) = sb by omega, show (0 : Int) < sb by omega, hrb_p]
      · have hsb_n : sb < 0 := by
          have h1 := (makeExactOrdKey_finite_spec hb heb).1
          have h2 := (makeExactOrdKey_finite_spec hb heb).2.2.1
          rw [hseb, hmb] at h1; simp at h1; omega
        have hrb_n : (Value.finite s be m : Value Format.binary64).rat < 0 := hsb_neg.mpr hmb
        simp [show ¬ (0 : Int) = sb by omega, show ¬ (0 : Int) < sb by omega,
              show ¬ (0 : Rat) < (Value.finite s be m : Value Format.binary64).rat by grind, hrb_n]
  | posInf =>
    obtain ⟨hsea, hma_eq⟩ := hinf_m hea hia
    have hda := ufp64ToDouble_posInf ha hea
    cases heb : b.exp with
    | nan =>
      rw [hsea, hnan_se heb, hnan_dec hb heb]
      cases a.m.msb <;> simp [Exp.eq, Exp.lt]
    | negInf =>
      have hseb := hzero_se hb heb
      have hdb := ufp64ToDouble_negInf hb heb
      have hd1 : decode (f := Format.binary64) (ufp64ToDouble a) = .inf a.m.msb := by
        rw [hda]; exact decode_b64_inf a.m.msb
      have hd2 : decode (f := Format.binary64) (ufp64ToDouble b) = .finite b.m.msb 0 0 := by
        rw [hdb]; exact decode_b64_zero b.m.msb
      rw [hsea, hseb, hd1, hd2]
      cases a.m.msb <;> simp [Value.isNaN, Exp.eq, Exp.lt]
    | posInf =>
      obtain ⟨hseb, hmb_eq⟩ := hinf_m heb hib
      have hdb := ufp64ToDouble_posInf hb heb
      have hd1 : decode (f := Format.binary64) (ufp64ToDouble a) = .inf a.m.msb := by
        rw [hda]; exact decode_b64_inf a.m.msb
      have hd2 : decode (f := Format.binary64) (ufp64ToDouble b) = .inf b.m.msb := by
        rw [hdb]; exact decode_b64_inf b.m.msb
      rw [hsea, hseb, hma_eq, hmb_eq, hd1, hd2]
      cases a.m.msb <;> cases b.m.msb <;> simp [Value.isNaN, Exp.eq, Exp.lt, kUfp64One] <;> decide
    | finite eb =>
      obtain ⟨sb, hseb, _⟩ := hfin_se hb heb
      obtain ⟨s, be, m, hdb⟩ := finite_decode_isFinite_val hb heb
      rw [hsea, hseb, hda, decode_b64_inf, hdb]
      cases a.m.msb <;> simp [Value.isNaN, Exp.eq, Exp.lt]
  | finite ea =>
    obtain ⟨sa, hsea, _⟩ := hfin_se ha hea
    obtain ⟨s1, be1, m1, hda⟩ := finite_decode_isFinite_val ha hea
    have hra_nz := finite_rat_ne_zero ha hea
    have hsa_neg := finite_neg_iff ha hea
    cases heb : b.exp with
    | nan =>
      simp [hsea, hnan_se heb, hnan_dec hb heb, Exp.eq, Exp.lt]
    | negInf =>
      have hseb := hzero_se hb heb
      have hdb := ufp64ToDouble_negInf hb heb
      rw [hsea, hseb, hda, hdb, decode_b64_zero]
      rw [hda] at hra_nz hsa_neg
      simp only [Value.isNaN, Bool.false_or, Bool.false_eq_true, ↓reduceIte,
                 Exp.eq, Exp.lt, zero_rat_val]
      cases hma : a.m.msb
      · have hsa_p : 0 < sa := by
          have h1 := (makeExactOrdKey_finite_spec ha hea).1
          have h2 := (makeExactOrdKey_finite_spec ha hea).2.2.1
          rw [hsea, hma] at h1; simp at h1; omega
        have hra_nlt : ¬ (Value.finite s1 be1 m1 : Value Format.binary64).rat < 0 := by
          simp [hma] at hsa_neg; exact hsa_neg
        have hra_p : 0 < (Value.finite s1 be1 m1 : Value Format.binary64).rat := by grind
        simp [show ¬ sa = 0 by omega, show ¬ sa < 0 by omega, hra_nlt, hra_p]
      · have hsa_n : sa < 0 := by
          have h1 := (makeExactOrdKey_finite_spec ha hea).1
          have h2 := (makeExactOrdKey_finite_spec ha hea).2.2.1
          rw [hsea, hma] at h1; simp at h1; omega
        have hra_n : (Value.finite s1 be1 m1 : Value Format.binary64).rat < 0 := hsa_neg.mpr hma
        simp [show ¬ sa = 0 by omega, hsa_n, hra_n]
    | posInf =>
      have hseb := (hinf_m heb hib).1
      have hdb := ufp64ToDouble_posInf hb heb
      rw [hsea, hseb, hda, hdb, decode_b64_inf]
      cases b.m.msb <;> simp [Value.isNaN, Exp.eq, Exp.lt]
    | finite eb =>
      obtain ⟨s2, be2, m2, hdb⟩ := finite_decode_isFinite_val hb heb
      have hcmp := makeExactOrdKey_finite_cmp ha hb hea heb
      rw [hda, hdb] at hcmp ⊢
      simp only [Value.isNaN, Bool.false_or, Bool.false_eq_true, ↓reduceIte]
      have heq_b : ((makeExactOrdKey a).se.eq (makeExactOrdKey b).se &&
          ((makeExactOrdKey a).se.eq (.finite 0) || ((makeExactOrdKey a).m == (makeExactOrdKey b).m))) =
          ((if (Value.finite s1 be1 m1 : Value Format.binary64).rat <
               (Value.finite s2 be2 m2 : Value Format.binary64).rat then Spec.Cmp.lt
            else if (Value.finite s2 be2 m2 : Value Format.binary64).rat <
               (Value.finite s1 be1 m1 : Value Format.binary64).rat then Spec.Cmp.gt
            else Spec.Cmp.eq) == .eq) := by
        apply bool_eq_iff_true.mpr; rw [hcmp.1]
        by_cases h1 : (Value.finite s1 be1 m1 : Value Format.binary64).rat <
            (Value.finite s2 be2 m2 : Value Format.binary64).rat
        · simp [h1]; grind
        · by_cases h2 : (Value.finite s2 be2 m2 : Value Format.binary64).rat <
              (Value.finite s1 be1 m1 : Value Format.binary64).rat
          · simp [h1, h2]; grind
          · simp [h1, h2]; grind
      have hlt_b : ((makeExactOrdKey a).se.lt (makeExactOrdKey b).se ||
          ((makeExactOrdKey a).se.eq (makeExactOrdKey b).se &&
            !(makeExactOrdKey a).se.eq (.finite 0) &&
            (makeExactOrdKey a).m.slt (makeExactOrdKey b).m)) =
          ((if (Value.finite s1 be1 m1 : Value Format.binary64).rat <
               (Value.finite s2 be2 m2 : Value Format.binary64).rat then Spec.Cmp.lt
            else if (Value.finite s2 be2 m2 : Value Format.binary64).rat <
               (Value.finite s1 be1 m1 : Value Format.binary64).rat then Spec.Cmp.gt
            else Spec.Cmp.eq) == .lt) := by
        apply bool_eq_iff_true.mpr; rw [hcmp.2.1]
        by_cases h1 : (Value.finite s1 be1 m1 : Value Format.binary64).rat <
            (Value.finite s2 be2 m2 : Value Format.binary64).rat
        · simp [h1]
        · by_cases h2 : (Value.finite s2 be2 m2 : Value Format.binary64).rat <
              (Value.finite s1 be1 m1 : Value Format.binary64).rat
          · simp [h1, h2]
          · simp [h1, h2]
      have hle_b : ((makeExactOrdKey a).se.lt (makeExactOrdKey b).se ||
          ((makeExactOrdKey a).se.eq (makeExactOrdKey b).se &&
            ((makeExactOrdKey a).se.eq (.finite 0) ||
              (makeExactOrdKey a).m.sle (makeExactOrdKey b).m))) =
          ((if (Value.finite s1 be1 m1 : Value Format.binary64).rat <
               (Value.finite s2 be2 m2 : Value Format.binary64).rat then Spec.Cmp.lt
            else if (Value.finite s2 be2 m2 : Value Format.binary64).rat <
               (Value.finite s1 be1 m1 : Value Format.binary64).rat then Spec.Cmp.gt
            else Spec.Cmp.eq) == .lt ||
           (if (Value.finite s1 be1 m1 : Value Format.binary64).rat <
               (Value.finite s2 be2 m2 : Value Format.binary64).rat then Spec.Cmp.lt
            else if (Value.finite s2 be2 m2 : Value Format.binary64).rat <
               (Value.finite s1 be1 m1 : Value Format.binary64).rat then Spec.Cmp.gt
            else Spec.Cmp.eq) == .eq) := by
        apply bool_eq_iff_true.mpr; rw [hcmp.2.2]
        by_cases h1 : (Value.finite s1 be1 m1 : Value Format.binary64).rat <
            (Value.finite s2 be2 m2 : Value Format.binary64).rat
        · simp [h1]; grind
        · by_cases h2 : (Value.finite s2 be2 m2 : Value Format.binary64).rat <
              (Value.finite s1 be1 m1 : Value Format.binary64).rat
          · simp [h1, h2]; grind
          · simp [h1, h2]; grind
      exact ⟨heq_b, hlt_b, hle_b⟩

theorem ufp64Eq_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hia : CanonicalInf a) (hib : CanonicalInf b) :
    ufp64Eq a b = (Spec.eq P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.eq Spec.compare Policy.unpack2
  rw [hP.no_flush_in]; exact (ufp64_cmp_equiv ha hb hia hib).1

theorem ufp64Lt_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hia : CanonicalInf a) (hib : CanonicalInf b) :
    ufp64Lt a b = (Spec.lt P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.lt Spec.compare Policy.unpack2
  rw [hP.no_flush_in]; exact (ufp64_cmp_equiv ha hb hia hib).2.1

theorem ufp64Le_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hia : CanonicalInf a) (hib : CanonicalInf b) :
    ufp64Le a b = (Spec.le P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.le Spec.compare Policy.unpack2
  rw [hP.no_flush_in]; exact (ufp64_cmp_equiv ha hb hia hib).2.2

/-! ## `fmin` and `fmax` correctness -/

theorem ufp64Fmin_valid {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) : (ufp64Fmin a b).Valid := by
  unfold ufp64Fmin
  split <;> try assumption
  split <;> try assumption
  split <;> try (split <;> assumption)

theorem ufp64Fmax_valid {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) : (ufp64Fmax a b).Valid := by
  unfold ufp64Fmax
  split <;> try assumption
  split <;> try assumption
  split <;> try (split <;> assumption)

private theorem finite_eq_bits_of_rat_eq {a b : Ufp64} {ea eb : Int}
    (ha : a.Valid) (hb : b.Valid) (hea : a.exp = .finite ea) (heb : b.exp = .finite eb)
    (hr : (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
          (decode (f := Format.binary64) (ufp64ToDouble b)).rat) :
    ufp64ToDouble a = ufp64ToDouble b := by
  have hfa := ufp64ToDouble_finite_isFinite ha hea
  have hfb := ufp64ToDouble_finite_isFinite hb heb
  have hna := finite_neg_iff ha hea
  have hnb := finite_neg_iff hb heb
  have hs_eq : a.m.msb = b.m.msb := by
    cases h1 : a.m.msb <;> cases h2 : b.m.msb <;> try rfl
    · exfalso; have := mt hna.mp (by simp [h1]); have := hnb.mpr h2; grind
    · exfalso; have := hna.mpr h1; have := mt hnb.mp (by simp [h2]); grind
  have hds_eq : Bits.sign (f := Format.binary64) (ufp64ToDouble a) =
                Bits.sign (f := Format.binary64) (ufp64ToDouble b) := by
    rw [hfa.2.2, hfb.2.2, hs_eq]
  apply decode_injective (f := Format.binary64)
  cases hd1 : decode (f := Format.binary64) (ufp64ToDouble a) with
  | inf _ => simp [Bits.isFinite, hd1, Value.isFinite] at hfa
  | nan _ _ => simp [Bits.isFinite, hd1, Value.isFinite] at hfa
  | finite sa bea ma =>
    cases hd2 : decode (f := Format.binary64) (ufp64ToDouble b) with
    | inf _ => simp [Bits.isFinite, hd2, Value.isFinite] at hfb
    | nan _ _ => simp [Bits.isFinite, hd2, Value.isFinite] at hfb
    | finite sb beb mb =>
      have hsa : sa = sb := by
        have h1 := Ref.decode_sign (f := Format.binary64) (ufp64ToDouble a)
        have h2 := Ref.decode_sign (f := Format.binary64) (ufp64ToDouble b)
        rw [hd1] at h1; rw [hd2] at h2
        rw [← h1, ← h2] at hds_eq; exact hds_eq
      subst hsa
      have hrb : (Value.finite sa bea ma : Value Format.binary64).rat =
                 (Value.finite sa beb mb : Value Format.binary64).rat := by
        change (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
               (decode (f := Format.binary64) (ufp64ToDouble b)).rat at hr
        rw [hd1, hd2] at hr; exact hr
      have hv1 := decode_valid (f := Format.binary64) (ufp64ToDouble a); rw [hd1] at hv1
      have hv2 := decode_valid (f := Format.binary64) (ufp64ToDouble b); rw [hd2] at hv2
      have he1 := RoundInterval.roundBits_exact Format.binary64_wf hv1.1 hv1.2 (be := bea) (m := ma)
      have he2 := RoundInterval.roundBits_exact Format.binary64_wf hv2.1 hv2.2 (be := beb) (m := mb)
      have hsig_eq : ((Value.finite false bea ma : Value Format.binary64).sig : Rat) *
                       2 ^ (Value.finite false bea ma : Value Format.binary64).qexp =
                     ((Value.finite false beb mb : Value Format.binary64).sig : Rat) *
                       2 ^ (Value.finite false beb mb : Value Format.binary64).qexp := by
        have hsr : ∀ s : Bool, Value.signRat s = if s then -1 else 1 := fun s => by cases s <;> rfl
        simp only [Value.rat, Value.toRat?, Option.getD_some, hsr] at hrb
        cases sa
        · simpa [Value.sig, Value.qexp] using hrb
        · simp only [ite_true, Rat.neg_mul, Rat.one_mul] at hrb
          have := congrArg Neg.neg hrb
          simpa [Value.sig, Value.qexp] using this
      rw [hsig_eq] at he1
      have hbe_eq : encode (Value.finite false bea ma : Value Format.binary64) =
                    encode (Value.finite false beb mb : Value Format.binary64) := he1.symm.trans he2
      have hvf := congrArg (decode (f := Format.binary64)) hbe_eq
      rw [decode_encode (v := (Value.finite false bea ma : Value Format.binary64)) hv1,
          decode_encode (v := (Value.finite false beb mb : Value Format.binary64)) hv2] at hvf
      cases hvf; rfl

private theorem eq_bits_of_cmp_eq {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (han : ufp64IsNaN a = false) (hbn : ufp64IsNaN b = false)
    (hnz : ¬(ufp64IsZero a = true ∧ ufp64IsZero b = true))
    (hc : Spec.cmp Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b) = .eq) :
    ufp64ToDouble a = ufp64ToDouble b := by
  have hbeq : ∀ x y : BitVec 64, (x == y) = decide (x.toNat = y.toNat) := fun x y => by
    apply Bool.eq_iff_iff.mpr
    simp [BitVec.toNat_eq]
  have hbeq_eq : ∀ x y : BitVec 64, (x == y) = true ↔ x.toNat = y.toNat := fun x y => by
    simp [BitVec.toNat_eq]
  have hbeq_c : (Spec.Cmp.eq == Spec.Cmp.eq) = true ∧ (Spec.Cmp.lt == Spec.Cmp.lt) = true ∧
      (Spec.Cmp.lt == Spec.Cmp.eq) = false ∧ (Spec.Cmp.gt == Spec.Cmp.eq) = false ∧
      (Spec.Cmp.gt == Spec.Cmp.lt) = false ∧ (Spec.Cmp.eq == Spec.Cmp.lt) = false := by decide
  cases hea : a.exp with
  | nan => simp [ufp64IsNaN, hea] at han
  | finite ea =>
    cases heb : b.exp with
    | nan => simp [ufp64IsNaN, heb] at hbn
    | finite eb =>
      have hfa := (ufp64ToDouble_finite_isFinite ha hea).1
      have hfb := (ufp64ToDouble_finite_isFinite hb heb).1
      unfold Spec.cmp at hc
      cases hda : decode (f := Format.binary64) (ufp64ToDouble a) with
      | inf _ => simp [Bits.isFinite, hda, Value.isFinite] at hfa
      | nan _ _ => simp [Bits.isFinite, hda, Value.isFinite] at hfa
      | finite _ _ _ =>
        cases hdb : decode (f := Format.binary64) (ufp64ToDouble b) with
        | inf _ => simp [Bits.isFinite, hdb, Value.isFinite] at hfb
        | nan _ _ => simp [Bits.isFinite, hdb, Value.isFinite] at hfb
        | finite _ _ _ =>
          simp [hda, hdb, Value.isNaN] at hc
          apply finite_eq_bits_of_rat_eq ha hb hea heb
          rw [hda, hdb]; grind
    | negInf =>
      have hfa := (ufp64ToDouble_finite_isFinite ha hea).1
      unfold Spec.cmp at hc
      rw [ufp64ToDouble_negInf hb heb, decode_b64_zero] at hc
      cases hda : decode (f := Format.binary64) (ufp64ToDouble a) with
      | inf _ => simp [Bits.isFinite, hda, Value.isFinite] at hfa
      | nan _ _ => simp [Bits.isFinite, hda, Value.isFinite] at hfa
      | finite _ _ _ =>
        have := finite_rat_ne_zero ha hea; rw [hda] at this
        have hz0 : (Value.finite b.m.msb 0 0 : Value Format.binary64).rat = 0 := by
          simp [Value.rat, Value.toRat?, Value.sig]
        simp only [hda, hz0, Value.isNaN, Bool.or_false, Bool.false_eq_true, ↓reduceIte] at hc
        split at hc
        · cases hc
        · split at hc
          · cases hc
          · exfalso; apply this; grind
    | posInf =>
      have hfa := (ufp64ToDouble_finite_isFinite ha hea).1
      unfold Spec.cmp at hc
      rw [ufp64ToDouble_posInf hb heb, decode_b64_inf] at hc
      cases hda : decode (f := Format.binary64) (ufp64ToDouble a) with
      | inf _ => simp [Bits.isFinite, hda, Value.isFinite] at hfa
      | nan _ _ => simp [Bits.isFinite, hda, Value.isFinite] at hfa
      | finite _ _ _ =>
        cases hb_s : b.m.msb <;> simp [hda, hb_s, Value.isNaN] at hc
  | negInf =>
    cases heb : b.exp with
    | nan => simp [ufp64IsNaN, heb] at hbn
    | negInf => simp [ufp64IsZero, hea, heb] at hnz
    | posInf =>
      unfold Spec.cmp at hc
      rw [ufp64ToDouble_negInf ha hea, ufp64ToDouble_posInf hb heb, decode_b64_zero, decode_b64_inf] at hc
      cases hb_s : b.m.msb <;> simp [hb_s, Value.isNaN] at hc
    | finite eb =>
      have hfb := (ufp64ToDouble_finite_isFinite hb heb).1
      unfold Spec.cmp at hc
      rw [ufp64ToDouble_negInf ha hea, decode_b64_zero] at hc
      cases hdb : decode (f := Format.binary64) (ufp64ToDouble b) with
      | inf _ => simp [Bits.isFinite, hdb, Value.isFinite] at hfb
      | nan _ _ => simp [Bits.isFinite, hdb, Value.isFinite] at hfb
      | finite _ _ _ =>
        have := finite_rat_ne_zero hb heb; rw [hdb] at this
        have hz0 : (Value.finite a.m.msb 0 0 : Value Format.binary64).rat = 0 := by
          simp [Value.rat, Value.toRat?, Value.sig]
        simp only [hdb, hz0, Value.isNaN, Bool.or_false, Bool.false_eq_true, ↓reduceIte] at hc
        split at hc
        · cases hc
        · split at hc
          · cases hc
          · exfalso; apply this; grind
  | posInf =>
    cases heb : b.exp with
    | nan => simp [ufp64IsNaN, heb] at hbn
    | negInf =>
      unfold Spec.cmp at hc
      rw [ufp64ToDouble_posInf ha hea, ufp64ToDouble_negInf hb heb, decode_b64_inf, decode_b64_zero] at hc
      cases ha_s : a.m.msb <;> simp [ha_s, Value.isNaN] at hc
    | posInf =>
      rw [ufp64ToDouble_posInf ha hea, ufp64ToDouble_posInf hb heb] at hc ⊢
      unfold Spec.cmp at hc
      rw [decode_b64_inf, decode_b64_inf] at hc
      cases ha_s : a.m.msb <;> cases hb_s : b.m.msb <;> simp [Value.isNaN, ha_s, hb_s] at hc ⊢
      all_goals rfl
    | finite eb =>
      have hfb := (ufp64ToDouble_finite_isFinite hb heb).1
      unfold Spec.cmp at hc
      rw [ufp64ToDouble_posInf ha hea, decode_b64_inf] at hc
      cases hdb : decode (f := Format.binary64) (ufp64ToDouble b) with
      | inf _ => simp [Bits.isFinite, hdb, Value.isFinite] at hfb
      | nan _ _ => simp [Bits.isFinite, hdb, Value.isFinite] at hfb
      | finite _ _ _ =>
        cases ha_s : a.m.msb <;> simp [hdb, ha_s, Value.isNaN] at hc

theorem ufp64Fmin_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hia : CanonicalInf a) (hib : CanonicalInf b) :
    bitsEq (ufp64ToDouble (ufp64Fmin a b))
      (Spec.minimumNumber P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.minimumNumber Spec.minMaxNumber754 Policy.unpack2 ufp64Fmin
  rw [hP.no_flush_in]
  have hna := ufp64IsNaN_correct ha
  have hnb := ufp64IsNaN_correct hb
  by_cases han : ufp64IsNaN a = true
  · have hda_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = true := by rw [← hna]; exact han
    by_cases hbn : ufp64IsNaN b = true
    · have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = true := by rw [← hnb]; exact hbn
      simp only [han, hda_n, hdb_n, Bool.and_self, ↓reduceIte]
      have ⟨r, hr, hrn⟩ := hP.nan2_some (ufp64ToDouble a) (ufp64ToDouble b) (Or.inl hda_n)
      rw [hr]; exact Or.inl ⟨hdb_n, hrn⟩
    · have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = false := by
        rw [← hnb]; exact Bool.eq_false_iff.mpr hbn
      simp [han, hda_n, hdb_n, bitsEq]
  · have hanf : ufp64IsNaN a = false := Bool.eq_false_iff.mpr han
    have hda_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = false := by rw [← hna]; exact hanf
    by_cases hbn : ufp64IsNaN b = true
    · have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = true := by rw [← hnb]; exact hbn
      simp [hanf, hbn, hda_n, hdb_n, bitsEq]
    · have hbnf : ufp64IsNaN b = false := Bool.eq_false_iff.mpr hbn
      have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = false := by rw [← hnb]; exact hbnf
      have hza := ufp64IsZero_correct ha
      have hzb := ufp64IsZero_correct hb
      simp only [hanf, hbnf, hda_n, hdb_n, Bool.false_and, Bool.false_eq_true, ↓reduceIte,
                 Spec.minMaxSel, ← hza, ← hzb]
      by_cases hz : ufp64IsZero a = true ∧ ufp64IsZero b = true
      · simp only [hz.1, hz.2, Bool.and_self, Bool.bne_false, ↓reduceIte]
        rw [← ufp64Signbit_correct ha hanf]
        cases ha_s : a.m.msb <;> simp [ufp64Signbit, ha_s, bitsEq, cond]
      · have hzf : (ufp64IsZero a && ufp64IsZero b) = false := by
          cases h1 : ufp64IsZero a <;> cases h2 : ufp64IsZero b <;> simp_all
        simp only [hzf, Bool.false_eq_true, ↓reduceIte]
        have hlt := (ufp64_cmp_equiv ha hb hia hib).2.1
        cases hc : Spec.cmp Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b) with
        | lt =>
          have h1 : ufp64Lt a b = true := by rw [hlt, hc]; rfl
          simp [h1, bitsEq, cond]
        | gt =>
          have h1 : ufp64Lt a b = false := by rw [hlt, hc]; rfl
          simp [h1, bitsEq, cond]
        | eq =>
          have h1 : ufp64Lt a b = false := by rw [hlt, hc]; rfl
          have heq := eq_bits_of_cmp_eq ha hb hanf hbnf hz hc
          simp [h1, heq, bitsEq, cond]
        | unordered =>
          exfalso
          have h1 : (decode (f := Format.binary64) (ufp64ToDouble a)).isNaN = false := by
            simpa [Bits.isNaN] using hda_n
          have h2 : (decode (f := Format.binary64) (ufp64ToDouble b)).isNaN = false := by
            simpa [Bits.isNaN] using hdb_n
          have hne : Spec.cmp Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b) ≠ .unordered := by
            unfold Spec.cmp
            simp only [h1, h2, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
            intro h
            have hcmp_ne : ∀ (kx ky : Int) (rx ry : Rat),
                (if kx < ky then Spec.Cmp.lt else if ky < kx then Spec.Cmp.gt
                 else if rx < ry then Spec.Cmp.lt else if ry < rx then Spec.Cmp.gt else Spec.Cmp.eq) ≠
                Spec.Cmp.unordered := by
              intro kx ky rx ry
              by_cases c1 : kx < ky <;> simp [c1]
              by_cases c2 : ky < kx <;> simp [c2]
              by_cases c3 : rx < ry <;> simp [c3]
              by_cases c4 : ry < rx <;> simp [c4]
            exact hcmp_ne _ _ _ _ h
          exact hne hc

theorem ufp64Fmax_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hia : CanonicalInf a) (hib : CanonicalInf b) :
    bitsEq (ufp64ToDouble (ufp64Fmax a b))
      (Spec.maximumNumber P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.maximumNumber Spec.minMaxNumber754 Policy.unpack2 ufp64Fmax
  rw [hP.no_flush_in]
  have hna := ufp64IsNaN_correct ha
  have hnb := ufp64IsNaN_correct hb
  by_cases han : ufp64IsNaN a = true
  · have hda_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = true := by rw [← hna]; exact han
    by_cases hbn : ufp64IsNaN b = true
    · have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = true := by rw [← hnb]; exact hbn
      simp only [han, hda_n, hdb_n, Bool.and_self, ↓reduceIte]
      have ⟨r, hr, hrn⟩ := hP.nan2_some (ufp64ToDouble a) (ufp64ToDouble b) (Or.inl hda_n)
      rw [hr]; exact Or.inl ⟨hdb_n, hrn⟩
    · have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = false := by
        rw [← hnb]; exact Bool.eq_false_iff.mpr hbn
      simp [han, hda_n, hdb_n, bitsEq]
  · have hanf : ufp64IsNaN a = false := Bool.eq_false_iff.mpr han
    have hda_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = false := by rw [← hna]; exact hanf
    by_cases hbn : ufp64IsNaN b = true
    · have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = true := by rw [← hnb]; exact hbn
      simp [hanf, hbn, hda_n, hdb_n, bitsEq]
    · have hbnf : ufp64IsNaN b = false := Bool.eq_false_iff.mpr hbn
      have hdb_n : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = false := by rw [← hnb]; exact hbnf
      have hza := ufp64IsZero_correct ha
      have hzb := ufp64IsZero_correct hb
      simp only [hanf, hbnf, hda_n, hdb_n, Bool.false_and, Bool.false_eq_true, ↓reduceIte,
                 Spec.minMaxSel, ← hza, ← hzb]
      by_cases hz : ufp64IsZero a = true ∧ ufp64IsZero b = true
      · simp only [hz.1, hz.2, Bool.and_self, Bool.bne_true, ↓reduceIte]
        rw [← ufp64Signbit_correct ha hanf]
        cases ha_s : a.m.msb <;> simp [ufp64Signbit, ha_s, bitsEq, cond]
      · have hzf : (ufp64IsZero a && ufp64IsZero b) = false := by
          cases h1 : ufp64IsZero a <;> cases h2 : ufp64IsZero b <;> simp_all
        simp only [hzf, Bool.false_eq_true, ↓reduceIte]
        have hlt_r := (ufp64_cmp_equiv hb ha hib hia).2.1
        have hswap : ∀ c1 c2,
            c1 = Spec.cmp Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b) →
            c2 = Spec.cmp Format.binary64 (ufp64ToDouble b) (ufp64ToDouble a) →
            (c1 == .gt) = (c2 == .lt) := by
          intro c1 c2 h1 h2; subst h1 h2; unfold Spec.cmp
          have hd1 : (decode (f := Format.binary64) (ufp64ToDouble a)).isNaN = false := by
            simpa [Bits.isNaN] using hda_n
          have hd2 : (decode (f := Format.binary64) (ufp64ToDouble b)).isNaN = false := by
            simpa [Bits.isNaN] using hdb_n
          simp [hd1, hd2]
          split <;> (try split) <;> (try split) <;> (try split) <;> simp_all <;> grind
        rw [hswap _ _ rfl rfl, ← hlt_r]
        cases ufp64Lt b a <;> simp [bitsEq, cond]

end Ufp64Proofs.Cmp
