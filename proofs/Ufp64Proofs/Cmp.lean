import Ufp64Proofs.Spec

/-!
# Formal proof of `detail/ufp64/cmp.cuh`

Models and verifies predicates (`isnan`, `iszero`, `isinf`, `isfinite`, `signbit`,
`sign`), `exact_mag_key`, comparisons (`eq`, `lt`, `le`), `abs`, `copysign`, and
`fmin`/`fmax` against `IEEEFloat.Spec` for every `StdPolicy P` and valid exact
`Ufp64`.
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

/-- Exact model of `detail::unpacked::exact_mag_key` (mod `2^64`). -/
def exactMagKey (a : Ufp64) : BitVec 64 :=
  let mag := if a.m.toInt < 0 then 0#64 - a.m else a.m
  match a.exp with
  | .negInf => 0#64
  | .posInf => BitVec.ofNat 64 (2099 * 2 ^ 52)
  | .nan => 0#64
  | .finite e =>
      ((BitVec.ofInt 32 (e + 1074)).setWidth 64 <<< 52) + (mag >>> 8)

def ufp64Eq (a b : Ufp64) : Bool :=
  if ufp64IsNaN a || ufp64IsNaN b then false
  else
    let ua := exactMagKey a
    let ub := exactMagKey b
    let na := a.m.msb && (ua != 0#64)
    let nb := b.m.msb && (ub != 0#64)
    (na == nb) && (ua == ub)

def ufp64Lt (a b : Ufp64) : Bool :=
  if ufp64IsNaN a || ufp64IsNaN b then false
  else
    let ua := exactMagKey a
    let ub := exactMagKey b
    let na := a.m.msb && (ua != 0#64)
    let nb := b.m.msb && (ub != 0#64)
    if na != nb then na
    else if na then ub.ult ua
    else ua.ult ub

def ufp64Le (a b : Ufp64) : Bool :=
  if ufp64IsNaN a || ufp64IsNaN b then false
  else
    let ua := exactMagKey a
    let ub := exactMagKey b
    let na := a.m.msb && (ua != 0#64)
    let nb := b.m.msb && (ub != 0#64)
    if na != nb then na
    else if na then ub.ule ua
    else ua.ule ub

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

/-! ## `exactMagKey` algebraic characterization -/

theorem exactMagKey_finite_toNat {a : Ufp64} {e : Int} (hv : a.Valid) (he : a.exp = .finite e) :
    (exactMagKey a).toNat = ((e + 1074) * 2 ^ 52 + (a.m.toInt.natAbs / 256 : Int)).toNat := by
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have h256 := (ufp64_low8_zero_iff a.m).mp hlow
  unfold exactMagKey; simp only [he]
  have hm_eq : (if a.m.toInt < 0 then 0#64 - a.m else a.m).toNat = a.m.toInt.natAbs := by
    have hti := BitVec.toInt_eq_toNat_cond a.m
    split <;> (try rw [BitVec.toNat_sub]) <;> simp_all <;> omega
  have hsh : ((if a.m.toInt < 0 then 0#64 - a.m else a.m) >>> 8).toNat = a.m.toInt.natAbs / 256 := by
    rw [BitVec.toNat_ushiftRight, hm_eq, Nat.shiftRight_eq_div_pow]
  rw [BitVec.toNat_add, BitVec.toNat_shiftLeft, BitVec.toNat_setWidth, BitVec.toNat_ofInt, hsh]
  by_cases hneg1 : e = -1075
  · subst hneg1
    have hdiv := hsub (by omega)
    have h61 : 2 ^ 61 ∣ a.m.toInt.natAbs := by
      simpa [show (-1014 - (-1075 : Int)).toNat = 61 by decide] using hdiv
    have hm61 : a.m.toInt.natAbs = 2 ^ 61 := by omega
    rw [hm61]; decide
  · have hmod : ((e + 1074) % ((2 ^ 32 : Nat) : Int)).toNat = (e + 1074).toNat := by omega
    rw [hmod, Nat.mod_eq_of_lt (by omega : (e + 1074).toNat < 2 ^ 64), Nat.shiftLeft_eq,
        Nat.mod_eq_of_lt (by omega : (e + 1074).toNat * 2 ^ 52 < 2 ^ 64),
        Nat.mod_eq_of_lt (by omega : (e + 1074).toNat * 2 ^ 52 + a.m.toInt.natAbs / 256 < 2 ^ 64)]
    omega

theorem exactMagKey_finite_bounds {a : Ufp64} {e : Int} (hv : a.Valid) (he : a.exp = .finite e) :
    2 ^ 52 ≤ (exactMagKey a).toNat ∧ (exactMagKey a).toNat < 2099 * 2 ^ 52 := by
  rw [exactMagKey_finite_toNat hv he]
  unfold Ufp64.Valid at hv; rw [he] at hv
  rcases hv with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  by_cases hneg1 : e = -1075
  · subst hneg1
    have hdiv := hsub (by omega)
    have h61 : 2 ^ 61 ∣ a.m.toInt.natAbs := by
      simpa [show (-1014 - (-1075 : Int)).toNat = 61 by decide] using hdiv
    have hm61 : a.m.toInt.natAbs = 2 ^ 61 := by omega
    rw [hm61]; omega
  · by_cases htop : e = 1023
    · subst htop; have := h1023 rfl; omega
    · omega

theorem exactMagKey_zero_iff {a : Ufp64} (hv : a.Valid) (hnn : ufp64IsNaN a = false) :
    exactMagKey a = 0#64 ↔ ufp64IsZero a = true := by
  cases he : a.exp with
  | nan => simp [ufp64IsNaN, he] at hnn
  | negInf => simp [exactMagKey, ufp64IsZero, he]
  | posInf => simp [exactMagKey, ufp64IsZero, he]
  | finite e =>
    have hb := (exactMagKey_finite_bounds hv he).1
    simp only [ufp64IsZero, he, Bool.false_eq_true, iff_false]
    intro h0; rw [h0] at hb; simp at hb

theorem exactMagKey_inf_iff {a : Ufp64} (hv : a.Valid) (hnn : ufp64IsNaN a = false) :
    (exactMagKey a).toNat = 2099 * 2 ^ 52 ↔ ufp64IsInf a = true := by
  cases he : a.exp with
  | nan => simp [ufp64IsNaN, he] at hnn
  | negInf => simp [exactMagKey, ufp64IsInf, he]
  | posInf => simp [exactMagKey, ufp64IsInf, he]
  | finite e =>
    have hb := (exactMagKey_finite_bounds hv he).2
    simp only [ufp64IsInf, he, Bool.false_eq_true, iff_false]
    omega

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

theorem exactMagKey_finite_cmp {a b : Ufp64} {ea eb : Int}
    (ha : a.Valid) (hb : b.Valid) (hea : a.exp = .finite ea) (heb : b.exp = .finite eb) :
    let ra := ratAbs (decode (f := Format.binary64) (ufp64ToDouble a)).rat
    let rb := ratAbs (decode (f := Format.binary64) (ufp64ToDouble b)).rat
    ((exactMagKey a).toNat < (exactMagKey b).toNat ↔ ra < rb) ∧
    ((exactMagKey a).toNat = (exactMagKey b).toNat ↔ ra = rb) := by
  have hba := sig_div256_bounds ha hea
  have hbb := sig_div256_bounds hb heb
  have hva := ha; have hvb := hb
  unfold Ufp64.Valid at ha hb; rw [hea] at ha; rw [heb] at hb
  rw [finite_abs_rat hva hea, finite_abs_rat hvb heb,
      exactMagKey_finite_toNat hva hea, exactMagKey_finite_toNat hvb heb]
  rw [show (256 : Int) = ((256 : Nat) : Int) from rfl, ← Int.natCast_ediv, ← Int.natCast_ediv]
  rw [canonSig_key ea _ ha.2.2.2.1 hba.1 hba.2.1 hba.2.2,
      canonSig_key eb _ hb.2.2.2.1 hbb.1 hbb.2.1 hbb.2.2,
      canonSig_rat ea _, canonSig_rat eb _]
  let ca := canonSig ea (a.m.toInt.natAbs / 256)
  let cb := canonSig eb (b.m.toInt.natAbs / 256)
  have hca_e : -1074 ≤ ca.1 := by dsimp [ca, canonSig]; split <;> (try rename_i h) <;> omega
  have hcb_e : -1074 ≤ cb.1 := by dsimp [cb, canonSig]; split <;> (try rename_i h) <;> omega
  have hca_q1 : 2 ^ 52 ≤ ca.2 := by dsimp [ca, canonSig]; split <;> omega
  have hca_q2 : ca.2 < 2 ^ 53 := by dsimp [ca, canonSig]; split <;> omega
  have hcb_q1 : 2 ^ 52 ≤ cb.2 := by dsimp [cb, canonSig]; split <;> omega
  have hcb_q2 : cb.2 < 2 ^ 53 := by dsimp [cb, canonSig]; split <;> omega
  have h253 : 2 ^ 53 = 2 ^ 52 + 2 ^ 52 := by rw [Nat.pow_succ, Nat.mul_two]
  have hmul_lt : ∀ {q1 q2 : Nat} {e : Int},
      q1 < q2 → (q1 : Rat) * (2 : Rat) ^ (e - 52) < (q2 : Rat) * (2 : Rat) ^ (e - 52) := fun h =>
    rat_mul_lt_mul_right (by exact_mod_cast h) (RoundInterval.zpow_pos' (by decide) _)
  have hlt_iff : ((ca.1 + 1075).toNat * 2 ^ 52 + (ca.2 - 2 ^ 52) <
      (cb.1 + 1075).toNat * 2 ^ 52 + (cb.2 - 2 ^ 52)) ↔ ca.1 < cb.1 ∨ (ca.1 = cb.1 ∧ ca.2 < cb.2) := by
    rw [lex_nat_lt (by omega) (by omega)]; omega
  have heq_iff : ((ca.1 + 1075).toNat * 2 ^ 52 + (ca.2 - 2 ^ 52) =
      (cb.1 + 1075).toNat * 2 ^ 52 + (cb.2 - 2 ^ 52)) ↔ ca.1 = cb.1 ∧ ca.2 = cb.2 := by
    constructor
    · intro h
      have hnl1 : ¬ (ca.1 < cb.1 ∨ (ca.1 = cb.1 ∧ ca.2 < cb.2)) := by
        intro hc; have := hlt_iff.mpr hc; omega
      have hnl2 : ¬ (cb.1 < ca.1 ∨ (cb.1 = ca.1 ∧ cb.2 < ca.2)) := by
        have hlt2 : ((cb.1 + 1075).toNat * 2 ^ 52 + (cb.2 - 2 ^ 52) <
            (ca.1 + 1075).toNat * 2 ^ 52 + (ca.2 - 2 ^ 52)) ↔ cb.1 < ca.1 ∨ (cb.1 = ca.1 ∧ cb.2 < ca.2) := by
          rw [lex_nat_lt (by omega) (by omega)]; omega
        intro hc; have := hlt2.mpr hc; omega
      omega
    · rintro ⟨heq, hqq⟩; rw [heq, hqq]
  rw [hlt_iff, heq_iff]
  constructor
  · constructor
    · rintro (he | ⟨heq, hqlt⟩)
      · exact rat_binade_lt hca_q2 hcb_q1 he
      · rw [heq]; exact hmul_lt hqlt
    · intro hrl
      by_cases he : ca.1 < cb.1
      · exact Or.inl he
      · by_cases he2 : cb.1 < ca.1
        · exfalso; have := rat_binade_lt hcb_q2 hca_q1 he2
          exact Rat.not_lt.mpr (Rat.le_of_lt hrl) this
        · have heq : ca.1 = cb.1 := by omega
          rw [heq] at hrl
          refine Or.inr ⟨heq, ?_⟩
          by_cases h : ca.2 < cb.2
          · exact h
          · exfalso
            have hge : ((cb.2 : Nat) : Rat) ≤ ((ca.2 : Nat) : Rat) := by
              exact_mod_cast (by omega : cb.2 ≤ ca.2)
            have hp := RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (cb.1 - 52)
            exact Rat.not_lt.mpr (rat_mul_le_mul_right hge (Rat.le_of_lt hp)) hrl
  · constructor
    · rintro ⟨heq, hqeq⟩; rw [heq, hqeq]
    · intro hrq
      by_cases he : ca.1 < cb.1
      · exfalso; have := rat_binade_lt hca_q2 hcb_q1 he; grind
      · by_cases he2 : cb.1 < ca.1
        · exfalso; have := rat_binade_lt hcb_q2 hca_q1 he2; grind
        · have heq : ca.1 = cb.1 := by omega
          rw [heq] at hrq
          refine ⟨heq, ?_⟩
          by_cases h1 : ca.2 < cb.2
          · exfalso; have := hmul_lt (e := cb.1) h1; grind
          · by_cases h2 : cb.2 < ca.2
            · exfalso; have := hmul_lt (e := cb.1) h2; grind
            · omega

/-! ## IEEE-754 comparison correctness -/

private theorem ufp64_cmp_equiv {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) :
    let c := Spec.cmp Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)
    ufp64Eq a b = (c == .eq) ∧
    ufp64Lt a b = (c == .lt) ∧
    ufp64Le a b = (c == .lt || c == .eq) := by
  have hna := ufp64IsNaN_correct ha
  have hnb := ufp64IsNaN_correct hb
  unfold ufp64Eq ufp64Lt ufp64Le Spec.cmp
  by_cases han : ufp64IsNaN a = true
  · have hdn : (decode (f := Format.binary64) (ufp64ToDouble a)).isNaN = true := by
      have := hna; rw [han] at this; simpa [Bits.isNaN] using this.symm
    simp [han, hdn]
  by_cases hbn : ufp64IsNaN b = true
  · have hdn : (decode (f := Format.binary64) (ufp64ToDouble b)).isNaN = true := by
      have := hnb; rw [hbn] at this; simpa [Bits.isNaN] using this.symm
    simp [han, hbn, hdn]
  have hanf : ufp64IsNaN a = false := Bool.eq_false_iff.mpr han
  have hbnf : ufp64IsNaN b = false := Bool.eq_false_iff.mpr hbn
  have hdn_a : (decode (f := Format.binary64) (ufp64ToDouble a)).isNaN = false := by
    have := hna; rw [hanf] at this; simpa [Bits.isNaN] using this.symm
  have hdn_b : (decode (f := Format.binary64) (ufp64ToDouble b)).isNaN = false := by
    have := hnb; rw [hbnf] at this; simpa [Bits.isNaN] using this.symm
  simp only [hanf, hbnf, hdn_a, hdn_b, Bool.false_or, Bool.false_eq_true, ↓reduceIte]
  have hkey_a_nz : (exactMagKey a != 0#64) = !ufp64IsZero a := by
    have := exactMagKey_zero_iff ha hanf
    cases h : exactMagKey a == 0#64 <;> simp_all
  have hkey_b_nz : (exactMagKey b != 0#64) = !ufp64IsZero b := by
    have := exactMagKey_zero_iff hb hbnf
    cases h : exactMagKey b == 0#64 <;> simp_all
  simp only [hkey_a_nz, hkey_b_nz]
  have hbeq : ∀ x y : BitVec 64, (x == y) = decide (x.toNat = y.toNat) := fun x y => by
    apply Bool.eq_iff_iff.mpr
    simp [BitVec.toNat_eq]
  have hbeq_eq : ∀ x y : BitVec 64, (x == y) = true ↔ x.toNat = y.toNat := fun x y => by
    simp [BitVec.toNat_eq]
  have hbeq_c : (Spec.Cmp.eq == Spec.Cmp.eq) = true ∧ (Spec.Cmp.lt == Spec.Cmp.lt) = true ∧
      (Spec.Cmp.lt == Spec.Cmp.eq) = false ∧ (Spec.Cmp.gt == Spec.Cmp.eq) = false ∧
      (Spec.Cmp.gt == Spec.Cmp.lt) = false ∧ (Spec.Cmp.eq == Spec.Cmp.lt) = false := by decide
  cases hea : a.exp with
  | nan => simp [ufp64IsNaN, hea] at hanf
  | finite ea =>
    cases heb : b.exp with
    | nan => simp [ufp64IsNaN, heb] at hbnf
    | finite eb =>
      have hda_fin := (ufp64ToDouble_finite_isFinite ha hea).1
      have hdb_fin := (ufp64ToDouble_finite_isFinite hb heb).1
      have hcmp := exactMagKey_finite_cmp ha hb hea heb
      have hcmp_r := exactMagKey_finite_cmp hb ha heb hea
      have hneg_a := finite_neg_iff ha hea
      have hneg_b := finite_neg_iff hb heb
      have hnz_a := finite_rat_ne_zero ha hea
      have hnz_b := finite_rat_ne_zero hb heb
      cases hda : decode (f := Format.binary64) (ufp64ToDouble a) with
      | inf _ => simp [Bits.isFinite, hda, Value.isFinite] at hda_fin
      | nan _ _ => simp [Bits.isFinite, hda, Value.isFinite] at hda_fin
      | finite sa bea ma =>
        cases hdb : decode (f := Format.binary64) (ufp64ToDouble b) with
        | inf _ => simp [Bits.isFinite, hdb, Value.isFinite] at hdb_fin
        | nan _ _ => simp [Bits.isFinite, hdb, Value.isFinite] at hdb_fin
        | finite sb beb mb =>
          rw [hda] at hcmp hcmp_r hneg_a hnz_a
          rw [hdb] at hcmp hcmp_r hneg_b hnz_b
          dsimp only at hcmp hcmp_r
          simp only [ufp64IsZero, hea, heb, BitVec.ult, BitVec.ule, hbeq]
          let ra := (Value.finite sa bea ma : Value Format.binary64).rat
          let rb := (Value.finite sb beb mb : Value Format.binary64).rat
          cases ha_s : a.m.msb <;> cases hb_s : b.m.msb
          · have hpa : 0 < ra := by have := mt hneg_a.mp (by simp [ha_s]); grind
            have hpb : 0 < rb := by have := mt hneg_b.mp (by simp [hb_s]); grind
            rw [ratAbs_of_pos hpa, ratAbs_of_pos hpb] at hcmp hcmp_r
            by_cases h1 : (exactMagKey a).toNat < (exactMagKey b).toNat
            · have hr := hcmp.1.mp h1
              have hne : (exactMagKey a).toNat ≠ (exactMagKey b).toNat := Nat.ne_of_lt h1
              simp only [ra, rb] at hr
              simp [h1, hr, Nat.le_of_lt h1, hne, hbeq_c]
            · by_cases h2 : (exactMagKey b).toNat < (exactMagKey a).toNat
              · have hr := hcmp_r.1.mp h2
                have hne : (exactMagKey a).toNat ≠ (exactMagKey b).toNat := Nat.ne_of_gt h2
                have hnr : ¬ ra < rb := Rat.not_lt.mpr (Rat.le_of_lt hr)
                simp only [ra, rb] at hr hnr
                simp [h1, hr, hnr, Nat.not_le_of_gt h2, hne, hbeq_c]
              · have heq : (exactMagKey a).toNat = (exactMagKey b).toNat := by omega
                have hre := hcmp.2.mp heq
                simp only [ra, rb] at hre
                simp [heq, hre, hbeq_c]
          · have hpa : 0 < ra := by have := mt hneg_a.mp (by simp [ha_s]); grind
            have hnb := hneg_b.mpr hb_s
            have hlt' : rb < ra := by grind
            have hnr : ¬ ra < rb := Rat.not_lt.mpr (Rat.le_of_lt hlt')
            simp only [ra, rb] at hlt' hnr
            simp [hlt', hnr, hbeq_c]
          · have hna := hneg_a.mpr ha_s
            have hpb : 0 < rb := by have := mt hneg_b.mp (by simp [hb_s]); grind
            have hlt' : ra < rb := by grind
            simp only [ra, rb] at hlt'
            simp [hlt', hbeq_c]
          · have hna := hneg_a.mpr ha_s
            have hnb := hneg_b.mpr hb_s
            rw [ratAbs_of_neg hna, ratAbs_of_neg hnb] at hcmp hcmp_r
            by_cases h1 : (exactMagKey b).toNat < (exactMagKey a).toNat
            · have hr : ra < rb := by have := hcmp_r.1.mp h1; grind
              have hne : (exactMagKey a).toNat ≠ (exactMagKey b).toNat := Nat.ne_of_gt h1
              simp only [ra, rb] at hr
              simp [h1, hr, Nat.le_of_lt h1, hne, hbeq_c]
            · by_cases h2 : (exactMagKey a).toNat < (exactMagKey b).toNat
              · have hr : rb < ra := by have := hcmp.1.mp h2; grind
                have hne : (exactMagKey a).toNat ≠ (exactMagKey b).toNat := Nat.ne_of_lt h2
                have hnr : ¬ ra < rb := Rat.not_lt.mpr (Rat.le_of_lt hr)
                simp only [ra, rb] at hr hnr
                simp [h1, hr, hnr, Nat.not_le_of_gt h2, hne, hbeq_c]
              · have heq : (exactMagKey a).toNat = (exactMagKey b).toNat := by omega
                have hre : ra = rb := by have := hcmp.2.mp heq; grind
                simp only [ra, rb] at hre
                simp [heq, hre, hbeq_c]
    | negInf =>
      have hda_fin := (ufp64ToDouble_finite_isFinite ha hea).1
      have hka := exactMagKey_finite_bounds ha hea
      have hneg_a := finite_neg_iff ha hea
      have hnz_a := finite_rat_ne_zero ha hea
      rw [ufp64ToDouble_negInf hb heb, decode_b64_zero]
      cases hda : decode (f := Format.binary64) (ufp64ToDouble a) with
      | inf _ => simp [Bits.isFinite, hda, Value.isFinite] at hda_fin
      | nan _ _ => simp [Bits.isFinite, hda, Value.isFinite] at hda_fin
      | finite sa bea ma =>
        rw [hda] at hneg_a hnz_a
        have hkb0 : (exactMagKey b).toNat = 0 := by simp [exactMagKey, heb]
        have hka_pos : 0 < (exactMagKey a).toNat := by omega
        have hne : (exactMagKey a).toNat ≠ 0 := Nat.ne_of_gt hka_pos
        have hz0 : (Value.finite b.m.msb 0 0 : Value Format.binary64).rat = 0 := by
          simp [Value.rat, Value.toRat?, Value.sig]
        simp only [ufp64IsZero, hea, heb, BitVec.ult, BitVec.ule, hz0, hbeq]
        cases hm : a.m.msb
        · have hp : (0 : Rat) < (Value.finite sa bea ma : Value Format.binary64).rat := by
            have := mt hneg_a.mp (by simp [hm]); grind
          simp [hkb0, hne, hp, Rat.not_lt.mpr (Rat.le_of_lt hp), hbeq_c]
        · have hn := hneg_a.mpr hm
          simp [hkb0, hne, hn, hbeq_c]
    | posInf =>
      have hda_fin := (ufp64ToDouble_finite_isFinite ha hea).1
      have hka := exactMagKey_finite_bounds ha hea
      rw [ufp64ToDouble_posInf hb heb, decode_b64_inf]
      cases hda : decode (f := Format.binary64) (ufp64ToDouble a) with
      | inf _ => simp [Bits.isFinite, hda, Value.isFinite] at hda_fin
      | nan _ _ => simp [Bits.isFinite, hda, Value.isFinite] at hda_fin
      | finite _ _ _ =>
        have hkb_eq : (exactMagKey b).toNat = 9453055617850671104 := by simp [exactMagKey, heb]
        have hka_lt : (exactMagKey a).toNat < 9453055617850671104 := by
          have : 2099 * 2 ^ 52 = 9453055617850671104 := by decide
          omega
        have hne : (exactMagKey a).toNat ≠ 9453055617850671104 := Nat.ne_of_lt hka_lt
        simp only [ufp64IsZero, hea, heb, BitVec.ult, BitVec.ule, hbeq]
        cases a.m.msb <;> cases b.m.msb <;>
          simp [hkb_eq, hka_lt, Nat.le_of_lt hka_lt, Nat.not_le_of_gt hka_lt, hne, hbeq_c]
  | negInf =>
    cases heb : b.exp with
    | nan => simp [ufp64IsNaN, heb] at hbnf
    | negInf =>
      have hz1 : (Value.finite a.m.msb 0 0 : Value Format.binary64).rat = 0 := by
        simp [Value.rat, Value.toRat?, Value.sig]
      have hz2 : (Value.finite b.m.msb 0 0 : Value Format.binary64).rat = 0 := by
        simp [Value.rat, Value.toRat?, Value.sig]
      rw [ufp64ToDouble_negInf ha hea, ufp64ToDouble_negInf hb heb, decode_b64_zero, decode_b64_zero]
      simp [ufp64IsZero, hea, heb, exactMagKey, hz1, hz2, BitVec.ult, BitVec.ule, hbeq_c]
    | posInf =>
      rw [ufp64ToDouble_negInf ha hea, ufp64ToDouble_posInf hb heb, decode_b64_zero, decode_b64_inf]
      simp [ufp64IsZero, hea, heb, exactMagKey, BitVec.ult, BitVec.ule]
      cases b.m.msb <;> simp [hbeq_c]
    | finite eb =>
      have hdb_fin := (ufp64ToDouble_finite_isFinite hb heb).1
      have hkb := exactMagKey_finite_bounds hb heb
      have hneg_b := finite_neg_iff hb heb
      have hnz_b := finite_rat_ne_zero hb heb
      rw [ufp64ToDouble_negInf ha hea, decode_b64_zero]
      cases hdb : decode (f := Format.binary64) (ufp64ToDouble b) with
      | inf _ => simp [Bits.isFinite, hdb, Value.isFinite] at hdb_fin
      | nan _ _ => simp [Bits.isFinite, hdb, Value.isFinite] at hdb_fin
      | finite sb beb mb =>
        rw [hdb] at hneg_b hnz_b
        have hka0 : (exactMagKey a).toNat = 0 := by simp [exactMagKey, hea]
        have hkb_pos : 0 < (exactMagKey b).toNat := by omega
        have hne : 0 ≠ (exactMagKey b).toNat := Nat.ne_of_lt hkb_pos
        have hz0 : (Value.finite a.m.msb 0 0 : Value Format.binary64).rat = 0 := by
          simp [Value.rat, Value.toRat?, Value.sig]
        simp only [ufp64IsZero, hea, heb, BitVec.ult, BitVec.ule, hz0, hbeq]
        cases hm : b.m.msb
        · have hp : (0 : Rat) < (Value.finite sb beb mb : Value Format.binary64).rat := by
            have := mt hneg_b.mp (by simp [hm]); grind
          simp [hka0, hkb_pos, hne, hp, hbeq_c]
        · have hn := hneg_b.mpr hm
          simp [hka0, hne, hn, Rat.not_lt.mpr (Rat.le_of_lt hn), hbeq_c]
  | posInf =>
    cases heb : b.exp with
    | nan => simp [ufp64IsNaN, heb] at hbnf
    | negInf =>
      rw [ufp64ToDouble_posInf ha hea, ufp64ToDouble_negInf hb heb, decode_b64_inf, decode_b64_zero]
      simp [ufp64IsZero, hea, heb, exactMagKey, BitVec.ult, BitVec.ule]
      cases a.m.msb <;> simp [hbeq_c]
    | posInf =>
      rw [ufp64ToDouble_posInf ha hea, ufp64ToDouble_posInf hb heb, decode_b64_inf, decode_b64_inf]
      simp [ufp64IsZero, hea, heb, exactMagKey, BitVec.ult, BitVec.ule]
      cases a.m.msb <;> cases b.m.msb <;> simp [hbeq_c]
    | finite eb =>
      have hdb_fin := (ufp64ToDouble_finite_isFinite hb heb).1
      have hkb := exactMagKey_finite_bounds hb heb
      rw [ufp64ToDouble_posInf ha hea, decode_b64_inf]
      cases hdb : decode (f := Format.binary64) (ufp64ToDouble b) with
      | inf _ => simp [Bits.isFinite, hdb, Value.isFinite] at hdb_fin
      | nan _ _ => simp [Bits.isFinite, hdb, Value.isFinite] at hdb_fin
      | finite _ _ _ =>
        have hka_eq : (exactMagKey a).toNat = 9453055617850671104 := by simp [exactMagKey, hea]
        have hkb_lt : (exactMagKey b).toNat < 9453055617850671104 := by
          have : 2099 * 2 ^ 52 = 9453055617850671104 := by decide
          omega
        have hne : 9453055617850671104 ≠ (exactMagKey b).toNat := Nat.ne_of_gt hkb_lt
        simp only [ufp64IsZero, hea, heb, BitVec.ult, BitVec.ule, hbeq]
        cases a.m.msb <;> cases b.m.msb <;>
          simp [hka_eq, hkb_lt, Nat.le_of_lt hkb_lt, Nat.not_le_of_gt hkb_lt, Nat.not_lt_of_gt hkb_lt, hne, hbeq_c]

theorem ufp64Eq_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) :
    ufp64Eq a b = (Spec.eq P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.eq Spec.compare Policy.unpack2
  rw [hP.no_flush_in]; exact (ufp64_cmp_equiv ha hb).1

theorem ufp64Lt_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) :
    ufp64Lt a b = (Spec.lt P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.lt Spec.compare Policy.unpack2
  rw [hP.no_flush_in]; exact (ufp64_cmp_equiv ha hb).2.1

theorem ufp64Le_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) :
    ufp64Le a b = (Spec.le P Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  unfold Spec.le Spec.compare Policy.unpack2
  rw [hP.no_flush_in]; exact (ufp64_cmp_equiv ha hb).2.2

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

theorem ufp64Fmin_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) :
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
        have hlt := (ufp64_cmp_equiv ha hb).2.1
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

theorem ufp64Fmax_correct {P : Policy} (hP : StdPolicy P) {a b : Ufp64} (ha : a.Valid) (hb : b.Valid) :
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
        have hlt_r := (ufp64_cmp_equiv hb ha).2.1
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
