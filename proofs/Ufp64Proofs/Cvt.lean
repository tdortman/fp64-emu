import Ufp64Proofs.Cmp
import Ufp64Proofs.Round
import Ufp64Proofs.Spec

/-!
# Formal proof of `detail/ufp64/cvt.cuh`

Models and verifies `from_int`, `from_uint`, `from_uint64`, `from_int64`,
`from_float`, `norm_for_cmp`, `to_int_trunc`, `to_uint_trunc`, `to_int64_trunc`,
`to_uint64_trunc`, and `to_float` on valid exact `Ufp64` values against
`IEEEFloat.Spec`.
-/

namespace Ufp64Proofs.Cvt

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Cmp
open Ufp64Proofs.Round

abbrev F32Bits := Bits Format.binary32

def b32QNaN : F32Bits := 0x7FC00000#32

def bitsEq32 (x y : F32Bits) : Prop :=
  (Bits.isNaN (f := Format.binary32) x ∧ Bits.isNaN (f := Format.binary32) y) ∨ x = y

theorem bitsEq32_refl (x : F32Bits) : bitsEq32 x x := Or.inr rfl

/-- Standard IEEE-754 binary32 rounding policy: no conversion hooks and no
input/output subnormal flushing on `binary32` or `binary64`. -/
structure StdF32Policy (P : Policy) : Prop where
  nan_lawful : P.nan.Lawful
  nan_convert_isNaN : ∀ (a : F64Bits), Bits.isNaN (f := Format.binary64) a = true →
    Bits.isNaN (f := Format.binary32) (P.nan.convert Format.binary64 Format.binary32 a).1 = true
  nan_convert_f32_f64_isNaN : ∀ (a : F32Bits), Bits.isNaN (f := Format.binary32) a = true →
    Bits.isNaN (f := Format.binary64) (P.nan.convert Format.binary32 Format.binary64 a).1 = true
  no_convert_hook : ∀ (a : F64Bits), P.convertHook .nearestEven Format.binary64 Format.binary32 a = none
  no_convert_hook_f32_f64 : ∀ (a : F32Bits), P.convertHook .nearestEven Format.binary32 Format.binary64 a = none
  no_flush_in_f64 : P.flushInput Format.binary64 = none
  no_flush_in_f32 : P.flushInput Format.binary32 = none
  no_flush_out_f32 : P.flushOutput Format.binary32 = none

theorem cudaPolicy_stdF32 : StdF32Policy cudaPolicy where
  nan_lawful := cudaPolicy_std.nan_lawful
  nan_convert_isNaN := fun _ _ => by
    show (decode (f := Format.binary32)
      (encode (Value.nan false (Value.quietBit Format.binary32)))).isNaN = true
    have hqb_pos : 0 < Value.quietBit Format.binary32 := Nat.two_pow_pos _
    have hqb_lt : Value.quietBit Format.binary32 < 2 ^ Format.binary32.fracBits := by
      unfold Value.quietBit Format.fracBits Format.binary32; decide
    have hv : (Value.nan false (Value.quietBit Format.binary32) : Value Format.binary32).Valid :=
      ⟨hqb_pos, hqb_lt⟩
    rw [decode_encode hv]; rfl
  nan_convert_f32_f64_isNaN := fun _ _ => by
    show (decode (f := Format.binary64)
      (encode (Value.nan false (Value.quietBit Format.binary64)))).isNaN = true
    have hqb_pos : 0 < Value.quietBit Format.binary64 := Nat.two_pow_pos _
    have hqb_lt : Value.quietBit Format.binary64 < 2 ^ Format.binary64.fracBits := by
      unfold Value.quietBit Format.fracBits Format.binary64
      exact Nat.pow_lt_pow_right (by decide) (by decide)
    have hv : (Value.nan false (Value.quietBit Format.binary64) : Value Format.binary64).Valid :=
      ⟨hqb_pos, hqb_lt⟩
    rw [decode_encode hv]; rfl
  no_convert_hook := fun _ => rfl
  no_convert_hook_f32_f64 := fun _ => rfl
  no_flush_in_f64 := rfl
  no_flush_in_f32 := rfl
  no_flush_out_f32 := rfl

private theorem stdF32_finite_fst {P : Policy} (hP : StdF32Policy P) (q : Rat) (zs : Bool) :
    (P.finite Format.binary32 .nearestEven q zs).1 =
      if q = 0 then Spec.zero Format.binary32 zs
      else (IEEEFloat.roundBits Format.binary32 .nearestEven q).1 := by
  unfold Policy.finite Spec.zero
  split
  · rfl
  · unfold Policy.roundBits Policy.round
    rw [hP.no_flush_out_f32, RoundInterval.roundBits_fst]
    dsimp only
    cases (P.exactTinyUnderflow && P.isTiny Format.binary32 .nearestEven q) <;>
      simp only [Bool.cond_false, Bool.cond_true, roundWith_fst_indep]

/-! ## General `clz32` / `clz64` bounds -/

/-- Exact model of `__clz` on a 32-bit unsigned integer. -/
def clz32 (x : BitVec 32) : Nat :=
  if x = 0#32 then 32 else 31 - Nat.log2 x.toNat

theorem clz32_spec (x : BitVec 32) (hx : x ≠ 0#32) :
    clz32 x ≤ 31 ∧
    2 ^ (31 - clz32 x) ≤ x.toNat ∧ x.toNat < 2 ^ (32 - clz32 x) := by
  simp only [clz32, hx, ite_false]
  have hx_pos : x.toNat ≠ 0 := fun h => hx (BitVec.eq_of_toNat_eq (by simpa using h))
  have hlog_lt : Nat.log2 x.toNat < 32 := (Nat.log2_lt hx_pos).mpr x.isLt
  have hlo : 2 ^ Nat.log2 x.toNat ≤ x.toNat := Nat.log2_self_le hx_pos
  have hhi : x.toNat < 2 ^ (Nat.log2 x.toNat + 1) := (Nat.log2_lt hx_pos).mp (Nat.lt_succ_self _)
  refine ⟨by omega, ?_, ?_⟩
  · rwa [show 31 - (31 - Nat.log2 x.toNat) = Nat.log2 x.toNat by omega]
  · rwa [show 32 - (31 - Nat.log2 x.toNat) = Nat.log2 x.toNat + 1 by omega]

theorem clz64_spec_general (x : BitVec 64) (hx : x ≠ 0#64) :
    clz64 x ≤ 63 ∧
    2 ^ (63 - clz64 x) ≤ x.toNat ∧ x.toNat < 2 ^ (64 - clz64 x) := by
  simp only [clz64, hx, ite_false]
  have hx_pos : x.toNat ≠ 0 := fun h => hx (BitVec.eq_of_toNat_eq (by simpa using h))
  have hlog_lt : Nat.log2 x.toNat < 64 := (Nat.log2_lt hx_pos).mpr x.isLt
  have hlo : 2 ^ Nat.log2 x.toNat ≤ x.toNat := Nat.log2_self_le hx_pos
  have hhi : x.toNat < 2 ^ (Nat.log2 x.toNat + 1) := (Nat.log2_lt hx_pos).mp (Nat.lt_succ_self _)
  refine ⟨by omega, ?_, ?_⟩
  · rwa [show 63 - (63 - Nat.log2 x.toNat) = Nat.log2 x.toNat by omega]
  · rwa [show 64 - (63 - Nat.log2 x.toNat) = Nat.log2 x.toNat + 1 by omega]

/-! ## Local arithmetic helpers -/

private theorem two_zpow_pos (k : Int) : (0 : Rat) < (2 : Rat) ^ k :=
  Rat.zpow_pos (by decide : (0 : Rat) < 2)

private theorem rat_div_pow2_eq (a : Rat) (z : Int) :
    a / (2 : Rat) ^ z = a * (2 : Rat) ^ (-z) := by
  rw [Rat.div_def, Rat.zpow_neg]

private theorem rat_div_mul_eq_div_div (a b c : Rat) (hb : b ≠ 0) (hc : c ≠ 0) :
    a / (b * c) = (a / b) / c := by
  have hbc : b * c ≠ 0 := by
    intro h
    have := congrArg (· * c⁻¹) h
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hc, Rat.mul_one, Rat.zero_mul] at this
    exact hb this
  have h1 : (a / (b * c)) * (b * c) = a := Rat.div_mul_cancel hbc
  have h2 : ((a / b) / c) * (b * c) = a := by
    rw [Rat.mul_comm b c, ← Rat.mul_assoc, Rat.div_mul_cancel hc, Rat.div_mul_cancel hb]
  calc a / (b * c) = (a / (b * c)) * (b * c) * (b * c)⁻¹ := by
          rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hbc, Rat.mul_one]
    _ = ((a / b) / c) * (b * c) * (b * c)⁻¹ := by rw [h1, h2]
    _ = (a / b) / c := by
          rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hbc, Rat.mul_one]

private theorem nat_or_pow2_add {q k r : Nat} (hr : r < 2 ^ k) :
    (q * 2 ^ k) ||| r = q * 2 ^ k + r := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [Nat.testBit_or, Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq,
      Nat.testBit_eq_decide_div_mod_eq]
  by_cases hi : i < k
  · have hpow : 2 ^ k = 2 ^ i * 2 ^ (k - i) := by rw [← Nat.pow_add, show i + (k - i) = k by omega]
    have hdiv1 : q * 2 ^ k / 2 ^ i = q * 2 ^ (k - i) := by
      rw [hpow, Nat.mul_comm (2 ^ i), ← Nat.mul_assoc, Nat.mul_div_cancel _ (Nat.two_pow_pos i)]
    have hdiv2 : (q * 2 ^ k + r) / 2 ^ i = q * 2 ^ (k - i) + r / 2 ^ i := by
      rw [hpow, Nat.mul_comm (2 ^ i), ← Nat.mul_assoc, Nat.mul_comm (q * 2 ^ (k - i)) (2 ^ i)]
      exact Nat.mul_add_div (Nat.two_pow_pos i) (q * 2 ^ (k - i)) r
    have heven : (q * 2 ^ (k - i)) % 2 = 0 := by
      have h2 : 2 ^ (k - i) = 2 ^ (k - i - 1) * 2 := by
        calc 2 ^ (k - i) = 2 ^ ((k - i - 1) + 1) := congrArg (2 ^ ·) (by omega)
          _ = 2 ^ (k - i - 1) * 2 := Nat.pow_succ _ _
      rw [h2, ← Nat.mul_assoc, Nat.mul_mod_left]
    rw [hdiv1, hdiv2, heven]
    simp [Nat.add_mod, heven]
  · have hpow : 2 ^ i = 2 ^ k * 2 ^ (i - k) := by rw [← Nat.pow_add, show k + (i - k) = i by omega]
    have hdiv_r : r / 2 ^ i = 0 :=
      Nat.div_eq_of_lt (Nat.lt_of_lt_of_le hr (Nat.pow_le_pow_right (by decide) (by omega)))
    have hdiv2 : (q * 2 ^ k + r) / 2 ^ i = q * 2 ^ k / 2 ^ i := by
      rw [hpow, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul,
          Nat.mul_comm q (2 ^ k), Nat.mul_add_div (Nat.two_pow_pos k),
          Nat.div_eq_of_lt hr, Nat.add_zero, Nat.mul_div_right _ (Nat.two_pow_pos k)]
    rw [hdiv2, hdiv_r]; simp

private theorem two_zpow_nat (n : Nat) : (2 : Rat) ^ (n : Int) = ((2 ^ n : Nat) : Rat) := by
  rw [Rat.zpow_natCast]
  induction n with
  | zero => rfl
  | succ k ih => rw [Rat.pow_succ, ih, Nat.pow_succ, Rat.natCast_mul]; rfl

private theorem two_zpow_neg_nat (n : Nat) : (2 : Rat) ^ (-(n : Int)) = 1 / ((2 ^ n : Nat) : Rat) := by
  rw [Rat.zpow_neg, two_zpow_nat, Rat.div_def, Rat.one_mul]

private theorem rat_neg_lt_zero {a : Rat} (ha : 0 < a) : -a < 0 := by
  have h := rat_mul_neg_of_neg_of_pos (by decide : (-1 : Rat) < 0) ha
  rwa [Rat.neg_mul, Rat.one_mul] at h

private theorem rat_add_div (a b c : Rat) : (a + b) / c = a / c + b / c := by
  rw [Rat.div_def, Rat.div_def, Rat.div_def, Rat.add_mul]

private theorem rat_mul_div_cancel_pos {a b : Rat} (hb : 0 < b) : (a * b) / b = a := by
  rw [Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]

private theorem rat_div_mul_cancel_pos {a b : Rat} (hb : 0 < b) : (a / b) * b = a := by
  rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]

private theorem rat_div_lt_div_right {a b c : Rat} (hab : a < b) (hc : 0 < c) : a / c < b / c := by
  rw [rat_div_lt_iff hc, rat_div_mul_cancel_pos hc]; exact hab

private theorem bv64_neg_toInt_natAbs {m : BitVec 64} (hlo : 0 < m.toNat) (hhi : m.toNat ≤ 2 ^ 61) :
    (-m).toInt = -(m.toNat : Int) ∧ (-m).toInt.natAbs = m.toNat ∧ (-m).msb = true := by
  have h264 : (-m).toNat = 2 ^ 64 - m.toNat := by
    rw [BitVec.toNat_neg]
    exact Nat.mod_eq_of_lt (by have : 2 ^ 61 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide); omega)
  have htoInt : (-m).toInt = -(m.toNat : Int) := by
    rw [BitVec.toInt_eq_toNat_cond, h264]
    have : 2 * (2 ^ 64 - m.toNat) ≥ 2 ^ 64 := by
      have : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
      have : 2 ^ 61 < 2 ^ 63 := Nat.pow_lt_pow_right (by decide) (by decide)
      omega
    simp; omega
  refine ⟨htoInt, ?_, ?_⟩
  · rw [htoInt]; omega
  · rw [ufp64_m_msb_iff, htoInt]; omega

private theorem bv64_pos_toInt_natAbs {m : BitVec 64} (hhi : m.toNat ≤ 2 ^ 61) :
    m.toInt = (m.toNat : Int) ∧ m.toInt.natAbs = m.toNat ∧ m.msb = false := by
  have hm_lt : m.toNat < 2 ^ 63 := by
    have : 2 ^ 61 < 2 ^ 63 := Nat.pow_lt_pow_right (by decide) (by decide)
    omega
  have htoInt : m.toInt = (m.toNat : Int) := by
    rw [BitVec.toInt_eq_toNat_cond]
    have : ¬ 2 * m.toNat ≥ 2 ^ 64 := by
      have : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
      omega
    simp [this]
  refine ⟨htoInt, ?_, ?_⟩
  · rw [htoInt]; omega
  · rw [ufp64_m_msb_false_iff, htoInt]; exact Int.natCast_nonneg _

private theorem signed_mk_valid {mag : BitVec 64} {neg : Bool} {e : Int}
    (hlo : 2 ^ 60 ≤ mag.toNat) (hhi : mag.toNat ≤ 2 ^ 61)
    (hlow : mag.toNat % 256 = 0)
    (he_lo : -1075 ≤ e) (he_hi : e ≤ 1023)
    (hhi_max : e = 1023 → mag.toNat < 2 ^ 61)
    (hsub : e < -1022 → 2 ^ (-1014 - e).toNat ∣ mag.toNat) :
    let m := if neg then -mag else mag
    (⟨m, .finite e⟩ : Ufp64).Valid ∧ m.msb = neg ∧ m.toInt.natAbs = mag.toNat := by
  have hpos : 0 < mag.toNat := Nat.lt_of_lt_of_le (Nat.two_pow_pos 60) hlo
  have hm_info : (if neg then -mag else mag).toInt.natAbs = mag.toNat ∧
      (if neg then -mag else mag).msb = neg := by
    cases neg
    · simp only [Bool.false_eq_true, ite_false]
      exact ⟨(bv64_pos_toInt_natAbs hhi).2.1, (bv64_pos_toInt_natAbs hhi).2.2⟩
    · simp only [ite_true]
      exact ⟨(bv64_neg_toInt_natAbs hpos hhi).2.1, (bv64_neg_toInt_natAbs hpos hhi).2.2⟩
  refine ⟨⟨?_, ?_, ?_, he_lo, he_hi, ?_, ?_⟩, hm_info.2, hm_info.1⟩
  · rw [hm_info.1]; exact hlo
  · rw [hm_info.1]; exact hhi
  · rw [ufp64_low8_zero_iff, hm_info.1]; exact Nat.dvd_of_mod_eq_zero hlow
  · intro he; rw [hm_info.1]; exact hhi_max he
  · intro hlt; rw [hm_info.1]; exact hsub hlt

private theorem pow2_mod256_zero {k : Nat} (hk : 8 ≤ k) (a : Nat) : (a * 2 ^ k) % 256 = 0 := by
  rcases Nat.pow_dvd_pow 2 hk with ⟨c, hc⟩
  rw [show (2 ^ 8 : Nat) = 256 by decide] at hc
  rw [hc, ← Nat.mul_assoc, Nat.mul_comm a 256, Nat.mul_assoc, Nat.mul_mod_right]

private theorem ufp64_valid_of_zero {neg : Bool} :
    (⟨if neg then -kUfp64One else kUfp64One, .negInf⟩ : Ufp64).Valid ∧
    (if neg then -kUfp64One else kUfp64One).msb = neg := by
  have hk : kUfp64One.toNat = 2 ^ 60 := by decide
  have h261 : 2 ^ 60 ≤ 2 ^ 61 := Nat.pow_le_pow_right (by decide) (by decide)
  have hlow : (if neg then -kUfp64One else kUfp64One) &&& 0xFF#64 = 0#64 := by
    cases neg <;> decide
  cases neg
  · simp only [Bool.false_eq_true, ite_false] at hlow ⊢
    have hb := bv64_pos_toInt_natAbs (m := kUfp64One) (by rw [hk]; exact h261)
    exact ⟨⟨by rw [hb.2.1, hk]; exact Nat.le_refl _, by rw [hb.2.1, hk]; exact h261, hlow⟩, hb.2.2⟩
  · simp only [ite_true] at hlow ⊢
    have hb := bv64_neg_toInt_natAbs (m := kUfp64One) (by rw [hk]; exact Nat.two_pow_pos 60)
      (by rw [hk]; exact h261)
    exact ⟨⟨by rw [hb.2.1, hk]; exact Nat.le_refl _, by rw [hb.2.1, hk]; exact h261, hlow⟩, hb.2.2⟩

private theorem ufp64_valid_of_inf {neg : Bool} :
    (⟨if neg then -kUfp64One else kUfp64One, .posInf⟩ : Ufp64).Valid ∧
    (if neg then -kUfp64One else kUfp64One).msb = neg := by
  have hk : kUfp64One.toNat = 2 ^ 60 := by decide
  have h261 : 2 ^ 60 ≤ 2 ^ 61 := Nat.pow_le_pow_right (by decide) (by decide)
  have hlow : (if neg then -kUfp64One else kUfp64One) &&& 0xFF#64 = 0#64 := by
    cases neg <;> decide
  cases neg
  · simp only [Bool.false_eq_true, ite_false] at hlow ⊢
    have hb := bv64_pos_toInt_natAbs (m := kUfp64One) (by rw [hk]; exact h261)
    exact ⟨⟨by rw [hb.2.1, hk]; exact Nat.le_refl _, by rw [hb.2.1, hk]; exact h261, hlow⟩, hb.2.2⟩
  · simp only [ite_true] at hlow ⊢
    have hb := bv64_neg_toInt_natAbs (m := kUfp64One) (by rw [hk]; exact Nat.two_pow_pos 60)
      (by rw [hk]; exact h261)
    exact ⟨⟨by rw [hb.2.1, hk]; exact Nat.le_refl _, by rw [hb.2.1, hk]; exact h261, hlow⟩, hb.2.2⟩

private theorem bv64_round_ne_decomp {mag : BitVec 64} {shr : Nat}
    (hshr_lo : 1 ≤ shr) (hshr_hi : shr ≤ 63) :
    let half := 1#64 <<< (shr - 1)
    let mask := (1#64 <<< shr) - 1#64
    let rem := mag &&& mask
    let hi0 := mag >>> shr
    let ru := half.ult rem || (rem == half && (hi0 &&& 1#64) != 0#64)
    let hi := if ru then hi0 + 1#64 else hi0
    half.toNat = 2 ^ (shr - 1) ∧
    rem.toNat = mag.toNat % 2 ^ shr ∧
    hi0.toNat = mag.toNat / 2 ^ shr ∧
    (hi.toNat = if (mag.toNat % 2 ^ shr > 2 ^ (shr - 1) ∨
                    (mag.toNat % 2 ^ shr = 2 ^ (shr - 1) ∧ mag.toNat / 2 ^ shr % 2 = 1))
                then mag.toNat / 2 ^ shr + 1 else mag.toNat / 2 ^ shr) := by
  have h2d_lt : 2 ^ shr < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by omega)
  have h2d1_lt : 2 ^ (shr - 1) < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by omega)
  have h1d : (1#64 <<< shr).toNat = 2 ^ shr := by
    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]; simpa using Nat.mod_eq_of_lt h2d_lt
  have hhalf_nat : (1#64 <<< (shr - 1)).toNat = 2 ^ (shr - 1) := by
    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]; simpa using Nat.mod_eq_of_lt h2d1_lt
  have hmask_nat : ((1#64 <<< shr) - 1#64).toNat = 2 ^ shr - 1 := by
    rw [BitVec.toNat_sub, h1d, BitVec.toNat_ofNat]
    have hp : 1 ≤ 2 ^ shr := Nat.two_pow_pos shr
    have hlt : 2 ^ 64 - 1 + 2 ^ shr = 2 ^ 64 + (2 ^ shr - 1) := by omega
    rw [hlt, Nat.add_mod_left]; exact Nat.mod_eq_of_lt (by omega)
  have hrem_nat : (mag &&& ((1#64 <<< shr) - 1#64)).toNat = mag.toNat % 2 ^ shr := by
    rw [BitVec.toNat_and, hmask_nat, Nat.and_two_pow_sub_one_eq_mod]
  have hhi0_nat : (mag >>> shr).toNat = mag.toNat / 2 ^ shr := by
    rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
  have hlsb_nat : ((mag >>> shr) &&& 1#64).toNat = mag.toNat / 2 ^ shr % 2 := by
    rw [BitVec.toNat_and, hhi0_nat, show (1#64).toNat = 2 ^ 1 - 1 by decide,
        Nat.and_two_pow_sub_one_eq_mod, show 2 ^ 1 = 2 by decide]
  have hru_iff :
      ((1#64 <<< (shr - 1)).ult (mag &&& ((1#64 <<< shr) - 1#64)) ||
       ((mag &&& ((1#64 <<< shr) - 1#64)) == (1#64 <<< (shr - 1)) &&
        ((mag >>> shr) &&& 1#64) != 0#64)) =
      decide (mag.toNat % 2 ^ shr > 2 ^ (shr - 1) ∨
        (mag.toNat % 2 ^ shr = 2 ^ (shr - 1) ∧ mag.toNat / 2 ^ shr % 2 = 1)) := by
    have hult : (1#64 <<< (shr - 1)).ult (mag &&& ((1#64 <<< shr) - 1#64)) =
        decide (mag.toNat % 2 ^ shr > 2 ^ (shr - 1)) := by
      rw [BitVec.ult, hhalf_nat, hrem_nat]
    have heq : ((mag &&& ((1#64 <<< shr) - 1#64)) == (1#64 <<< (shr - 1))) =
        decide (mag.toNat % 2 ^ shr = 2 ^ (shr - 1)) := by
      apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq, hrem_nat, hhalf_nat]
    have hodd : (((mag >>> shr) &&& 1#64) != 0#64) =
        decide (mag.toNat / 2 ^ shr % 2 = 1) := by
      apply Bool.eq_iff_iff.mpr
      simp only [bne_iff_ne, ne_eq, decide_eq_true_eq, BitVec.toNat_eq, hlsb_nat]
      change mag.toNat / 2 ^ shr % 2 ≠ 0 ↔ _
      have := Nat.mod_lt (mag.toNat / 2 ^ shr) (by decide : 0 < 2)
      omega
    rw [hult, heq, hodd]
    apply Bool.eq_iff_iff.mpr
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  have hhi0_lt : mag.toNat / 2 ^ shr + 1 < 2 ^ 64 := by
    have hpow : 2 ^ 64 = 2 ^ shr * 2 ^ (64 - shr) := by
      rw [← Nat.pow_add, show shr + (64 - shr) = 64 by omega]
    have hdiv_lt : mag.toNat / 2 ^ shr < 2 ^ (64 - shr) :=
      Nat.div_lt_of_lt_mul (hpow ▸ mag.isLt)
    have hge2 : 2 ≤ 2 ^ shr := by
      calc 2 = 2 ^ 1 := by decide
        _ ≤ 2 ^ shr := Nat.pow_le_pow_right (by decide) hshr_lo
    have hle : 2 ^ (64 - shr) ≤ 2 ^ 63 := Nat.pow_le_pow_right (by decide) (by omega)
    have h264 : 2 ^ 63 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
    omega
  refine ⟨hhalf_nat, hrem_nat, hhi0_nat, ?_⟩
  rw [hru_iff]
  by_cases h : mag.toNat % 2 ^ shr > 2 ^ (shr - 1) ∨
      (mag.toNat % 2 ^ shr = 2 ^ (shr - 1) ∧ mag.toNat / 2 ^ shr % 2 = 1)
  · simp only [h, decide_true, ite_true]
    rw [BitVec.toNat_add, hhi0_nat, BitVec.toNat_ofNat]
    exact Nat.mod_eq_of_lt hhi0_lt
  · simp [h, hhi0_nat]

private theorem near_even_of_roundUp {m d : Nat} (hd : 1 ≤ d) :
    let q := m / 2 ^ d
    let r := m % 2 ^ d
    let ru := r > 2 ^ (d - 1) ∨ (r = 2 ^ (d - 1) ∧ q % 2 = 1)
    let hi := if ru then q + 1 else q
    RoundInterval.NearEven ((m : Rat) / ((2 ^ d : Nat) : Rat)) hi := by
  have hd_pos := Nat.two_pow_pos d
  have hd_r : (0 : Rat) < ((2 ^ d : Nat) : Rat) := Rat.natCast_pos.mpr hd_pos
  have hhalf_eq : ((2 ^ d : Nat) : Rat) = 2 * ((2 ^ (d - 1) : Nat) : Rat) := by
    have hp : 2 ^ d = 2 * 2 ^ (d - 1) := by
      calc 2 ^ d = 2 ^ ((d - 1) + 1) := congrArg (2 ^ ·) (by omega)
        _ = 2 ^ (d - 1) * 2 := Nat.pow_succ _ _
        _ = 2 * 2 ^ (d - 1) := Nat.mul_comm _ _
    rw [hp, Rat.natCast_mul]; rfl
  have hdm : (m : Rat) = (m / 2 ^ d : Nat) * ((2 ^ d : Nat) : Rat) + (m % 2 ^ d : Nat) := by
    have hnat : m = m / 2 ^ d * 2 ^ d + m % 2 ^ d := by
      have := Nat.div_add_mod m (2 ^ d); rw [Nat.mul_comm] at this; exact this.symm
    calc (m : Rat) = ((m / 2 ^ d * 2 ^ d + m % 2 ^ d : Nat) : Rat) := congrArg (fun k : Nat => (k : Rat)) hnat
      _ = (m / 2 ^ d : Nat) * ((2 ^ d : Nat) : Rat) + (m % 2 ^ d : Nat) := by rw [Rat.natCast_add, Rat.natCast_mul]
  have hx_eq : (m : Rat) / ((2 ^ d : Nat) : Rat) =
      (m / 2 ^ d : Nat) + (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) := by
    rw [hdm, rat_add_div, rat_mul_div_cancel_pos hd_r]
  have hr_lt : m % 2 ^ d < 2 ^ d := Nat.mod_lt _ hd_pos
  have hdiv_lt1 : (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) < 1 := by
    rw [rat_div_lt_iff hd_r, Rat.one_mul]; exact_mod_cast hr_lt
  have hdiv_nn : (0 : Rat) ≤ (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) := by
    rw [rat_le_div_iff hd_r, Rat.zero_mul]; exact Rat.natCast_nonneg
  have hhalf_div : ((2 ^ (d - 1) : Nat) : Rat) / ((2 ^ d : Nat) : Rat) = 1 / 2 := by
    rw [rat_div_eq_iff hd_r, hhalf_eq]; grind
  unfold RoundInterval.NearEven
  rw [hx_eq]
  by_cases hgt : m % 2 ^ d > 2 ^ (d - 1)
  · simp only [hgt, true_or, ite_true, Rat.natCast_add, Rat.natCast_ofNat]
    have hf_gt : (1 / 2 : Rat) < (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) := by
      rw [← hhalf_div]; exact rat_div_lt_div_right (by exact_mod_cast hgt) hd_r
    left; constructor <;> grind
  · by_cases heq : m % 2 ^ d = 2 ^ (d - 1)
    · have hf_eq : (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) = 1 / 2 := by rw [heq, hhalf_div]
      by_cases hodd : m / 2 ^ d % 2 = 1
      · simp only [heq, hodd, and_self, or_true, ite_true, Rat.natCast_add, Rat.natCast_ofNat]
        rw [hhalf_div]; right; exact ⟨Or.inl (by grind), by omega⟩
      · simp only [heq, hodd, and_false, Nat.lt_irrefl, or_self, ite_false]
        rw [hhalf_div]; right
        have hlt2 : m / 2 ^ d % 2 = 0 := by
          rcases Nat.mod_two_eq_zero_or_one (m / 2 ^ d) with h0 | h1
          · exact h0
          · exact absurd h1 hodd
        exact ⟨Or.inr (by grind), hlt2⟩
    · simp only [hgt, heq, false_and, or_self, ite_false]
      have hlt : m % 2 ^ d < 2 ^ (d - 1) := by omega
      have hf_lt : (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) < 1 / 2 := by
        rw [← hhalf_div]; exact rat_div_lt_div_right (by exact_mod_cast hlt) hd_r
      left; constructor <;> grind

/-! ## Exact models of `detail/ufp64/cvt.cuh` -/

def ufp64FromInt (k : BitVec 32) : Ufp64 :=
  if k == 0#32 then ⟨kUfp64One, .negInf⟩
  else
    let neg := k.toInt < 0
    let mag := if neg then 0#32 - k else k
    let lz := clz32 mag
    let mu := mag.zeroExtend 64 <<< (29 + lz)
    ⟨if neg then 0#64 - mu else mu, .finite (31 - (lz : Int))⟩

def ufp64FromUint (k : BitVec 32) : Ufp64 :=
  if k == 0#32 then ⟨kUfp64One, .negInf⟩
  else
    let lz := clz32 k
    ⟨k.zeroExtend 64 <<< (29 + lz), .finite (31 - (lz : Int))⟩

def ufp64FromUint64 (k : BitVec 64) (neg : Bool) : Ufp64 :=
  if k == 0#64 then ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
  else
    let lz := clz64 k
    let expI : Int := 63 - (lz : Int)
    let (mag, eOut) :=
      if lz ≥ 11 then (k <<< (lz - 3), expI)
      else
        let shr := 11 - lz
        let top53_0 := k >>> shr
        let half := 1#64 <<< (shr - 1)
        let rem := k &&& ((1#64 <<< shr) - 1#64)
        let ru := half.ult rem || (rem == half && (top53_0 &&& 1#64) != 0#64)
        let top53 := if ru then top53_0 + 1#64 else top53_0
        if top53 == (1#64 <<< 53) then ((top53 >>> 1) <<< 8, expI + 1)
        else (top53 <<< 8, expI)
    ⟨if neg then 0#64 - mag else mag, .finite eOut⟩

def ufp64FromInt64 (k : BitVec 64) : Ufp64 :=
  if k == 0#64 then ⟨kUfp64One, .negInf⟩
  else
    let neg := k.toInt < 0
    let mag := if neg then 0#64 - k else k
    ufp64FromUint64 mag neg

def ufp64FromFloat (x : F32Bits) : Ufp64 :=
  let neg := fp32Sign x
  let rawExp := fp32ExpField x
  let frac := fp32FracField x
  let (mag, exp) :=
    if rawExp == 0xFF then
      (BitVec.ofNat 64 (frac ||| 0x00800000) <<< 37, if frac != 0 then Exp.nan else Exp.posInf)
    else if rawExp == 0 then
      if frac == 0 then
        (BitVec.ofNat 64 0x00800000 <<< 37, Exp.negInf)
      else
        let lz := clz32 (BitVec.ofNat 32 frac)
        (BitVec.ofNat 64 frac <<< (29 + lz), Exp.finite (-118 - (lz : Int)))
    else
      (BitVec.ofNat 64 (frac ||| 0x00800000) <<< 37, Exp.finite ((rawExp : Int) - 127))
  ⟨if neg then 0#64 - mag else mag, exp⟩

/-- Exact model of `detail::unpacked::norm_for_cmp` (`|m| ∈ [2^62, 2^63)`). -/
def normForCmp (a : Ufp64) : Bool × BitVec 64 × Exp :=
  let neg := a.m.toInt < 0
  let mag := if neg then 0#64 - a.m else a.m
  if mag == 0#64 then (neg, 0#64, .negInf)
  else
    match a.exp with
    | .finite e =>
        let lz := clz64 mag
        (neg, mag <<< (lz - 1), .finite (e + (1 - (lz : Int))))
    | _ => (neg, 0#64, .negInf)

def ufp64ToIntTrunc (a : Ufp64) : BitVec 32 :=
  if ufp64IsNaN a || ufp64IsZero a then 0#32
  else if ufp64IsInf a then if a.m.toInt < 0 then BitVec.ofInt 32 (-(2 ^ 31)) else BitVec.ofInt 32 (2 ^ 31 - 1)
  else
    let (neg, magNorm, expNorm) := normForCmp a
    match expNorm with
    | .finite en =>
        if magNorm == 0#64 then 0#32
        else
          let effExp := en + 2
          if effExp < 0 then 0#32
          else if effExp ≥ 31 then
            if neg && effExp == 31 && magNorm == (1#64 <<< 62) then BitVec.ofInt 32 (-(2 ^ 31))
            else if neg then BitVec.ofInt 32 (-(2 ^ 31)) else BitVec.ofInt 32 (2 ^ 31 - 1)
          else
            let v : BitVec 32 := BitVec.ofNat 32 (magNorm >>> (62 - effExp).toNat).toNat
            if neg then 0#32 - v else v
    | _ => 0#32

def ufp64ToUintTrunc (a : Ufp64) : BitVec 32 :=
  if ufp64IsNaN a || ufp64IsZero a then 0#32
  else if ufp64IsInf a then if a.m.toInt < 0 then 0#32 else BitVec.ofNat 32 (2 ^ 32 - 1)
  else
    let (neg, magNorm, expNorm) := normForCmp a
    match expNorm with
    | .finite en =>
        if magNorm == 0#64 || neg then 0#32
        else
          let effExp := en + 2
          if effExp < 0 then 0#32
          else if effExp ≥ 32 then BitVec.ofNat 32 (2 ^ 32 - 1)
          else BitVec.ofNat 32 (magNorm >>> (62 - effExp).toNat).toNat
    | _ => 0#32

def ufp64ToInt64Trunc (a : Ufp64) : BitVec 64 :=
  if ufp64IsNaN a || ufp64IsZero a then 0#64
  else if ufp64IsInf a then if a.m.toInt < 0 then BitVec.ofInt 64 (-(2 ^ 63)) else BitVec.ofInt 64 (2 ^ 63 - 1)
  else
    let (neg, magNorm, expNorm) := normForCmp a
    match expNorm with
    | .finite en =>
        if magNorm == 0#64 then 0#64
        else
          let effExp := en + 2
          if effExp < 0 then 0#64
          else if effExp ≥ 63 then
            if neg && effExp == 63 && magNorm == (1#64 <<< 62) then BitVec.ofInt 64 (-(2 ^ 63))
            else if neg then BitVec.ofInt 64 (-(2 ^ 63)) else BitVec.ofInt 64 (2 ^ 63 - 1)
          else
            let v : BitVec 64 := magNorm >>> (62 - effExp).toNat
            if neg then 0#64 - v else v
    | _ => 0#64

def ufp64ToUint64Trunc (a : Ufp64) : BitVec 64 :=
  if ufp64IsNaN a || ufp64IsZero a then 0#64
  else if ufp64IsInf a then if a.m.toInt < 0 then 0#64 else BitVec.ofNat 64 (2 ^ 64 - 1)
  else
    let (neg, magNorm, expNorm) := normForCmp a
    match expNorm with
    | .finite en =>
        if magNorm == 0#64 || neg then 0#64
        else
          let effExp := en + 2
          if effExp < 0 then 0#64
          else if effExp ≥ 64 then BitVec.ofNat 64 (2 ^ 64 - 1)
          else if effExp == 63 then magNorm <<< 1
          else magNorm >>> (62 - effExp).toNat
    | _ => 0#64

def ufp64ToFloat (a : Ufp64) : BitVec 32 :=
  let sign : BitVec 32 := if a.m.toInt < 0 then 0x80000000#32 else 0#32
  if ufp64IsNaN a then b32QNaN
  else if ufp64IsZero a then sign
  else if ufp64IsInf a then sign ||| 0x7F800000#32
  else
    let (_, magNorm, expNorm) := normForCmp a
    match expNorm with
    | .finite en =>
        if magNorm == 0#64 then sign
        else if en > 125 then sign ||| 0x7F800000#32
        else if en < -152 then sign
        else
          let e := en + 2
          if e > 127 then sign ||| 0x7F800000#32
          else if e ≥ -126 then
            let top24_0 := magNorm >>> 39
            let tail := magNorm &&& ((1#64 <<< 39) - 1#64)
            let kHalf := 1#64 <<< 38
            let ru := kHalf.ult tail || (tail == kHalf && (top24_0 &&& 1#64) != 0#64)
            let top24 := if ru then top24_0 + 1#64 else top24_0
            let top24' := if top24 == (1#64 <<< 24) then top24 >>> 1 else top24
            let e' := if top24 == (1#64 <<< 24) then e + 1 else e
            if e' > 127 then sign ||| 0x7F800000#32
            else
              let be : BitVec 32 := BitVec.ofNat 32 (e' + 127).toNat
              let frac : BitVec 32 := BitVec.ofNat 32 (top24'.toNat &&& 0x007FFFFF)
              sign ||| (be <<< 23) ||| frac
          else if e < -150 then sign
          else
            let shift := (-87 - e).toNat
            let half := 1#64 <<< (shift - 1)
            let rem := magNorm &&& ((1#64 <<< shift) - 1#64)
            let sub0 := magNorm >>> shift
            let ru := half.ult rem || (rem == half && (sub0 &&& 1#64) != 0#64)
            let sub := if ru then sub0 + 1#64 else sub0
            sign ||| BitVec.ofNat 32 sub.toNat
    | _ => sign

/-! ## IEEE specifications for saturating truncation -/

def ieeeToIntSat (w : Nat) (signed : Bool) (x : F64Bits) : BitVec w :=
  let lo : Int := if signed then -(2 ^ (w - 1) : Int) else 0
  let hi : Int := if signed then (2 ^ (w - 1) : Int) - 1 else (2 ^ w : Int) - 1
  let loBits : BitVec w := if signed then BitVec.ofInt w lo else 0#w
  let hiBits : BitVec w := if signed then BitVec.ofInt w hi else BitVec.ofNat w (2 ^ w - 1)
  match decode (f := Format.binary64) x with
  | .nan _ _ => 0#w
  | .inf s => if s then loBits else hiBits
  | .finite s be m =>
      let t := Spec.truncate Format.binary64 (.finite s be m)
      if t < lo then loBits
      else if t > hi then hiBits
      else if signed then BitVec.ofInt w t
      else BitVec.ofNat w t.toNat

theorem ieeeToIntSat_of_toInt?_some {w : Nat} {signed : Bool} {x : F64Bits} {t : Int}
    (h : Spec.toInt? Format.binary64
           (if signed then -(2 ^ (w - 1) : Int) else 0)
           (if signed then (2 ^ (w - 1) : Int) - 1 else (2 ^ w : Int) - 1)
           x = some t) :
    ieeeToIntSat w signed x =
      if signed then BitVec.ofInt w t else BitVec.ofNat w t.toNat := by
  unfold Spec.toInt? at h
  unfold ieeeToIntSat
  cases hd : decode (f := Format.binary64) x with
  | nan _ _ => simp [hd] at h
  | inf _ => simp [hd] at h
  | finite s be m =>
    simp only [hd] at h
    by_cases hrng : (if signed then -(2 ^ (w - 1) : Int) else 0) ≤ Spec.truncate Format.binary64 (.finite s be m) ∧
        Spec.truncate Format.binary64 (.finite s be m) ≤ (if signed then (2 ^ (w - 1) : Int) - 1 else (2 ^ w : Int) - 1)
    · rw [ite_eq_left hrng] at h
      have ht : Spec.truncate Format.binary64 (.finite s be m) = t := by simpa using h
      rw [← ht]
      cases signed <;> simp only [Bool.false_eq_true, ite_false, ite_true] at hrng ⊢
      · simp only [show ¬ (Spec.truncate Format.binary64 (.finite s be m) < 0) by omega,
                   show ¬ (Spec.truncate Format.binary64 (.finite s be m) > (2 ^ w : Int) - 1) by omega,
                   ite_false]
      · simp only [show ¬ (Spec.truncate Format.binary64 (.finite s be m) < -(2 ^ (w - 1) : Int)) by omega,
                   show ¬ (Spec.truncate Format.binary64 (.finite s be m) > (2 ^ (w - 1) : Int) - 1) by omega,
                   ite_false]
    · rw [ite_eq_right hrng] at h; cases h

/-! ## `normForCmp` specification -/

theorem normForCmp_spec {a : Ufp64} {e : Int} (ha : a.Valid) (he : a.exp = .finite e) :
    (normForCmp a).1 = a.m.msb ∧
    ∃ en : Int, (normForCmp a).2.2 = .finite en ∧
      2 ^ 62 ≤ (normForCmp a).2.1.toNat ∧ (normForCmp a).2.1.toNat < 2 ^ 63 ∧
      (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
        (if (normForCmp a).1 then -((normForCmp a).2.1.toNat : Rat) else ((normForCmp a).2.1.toNat : Rat)) *
          (2 : Rat) ^ (en - 60) := by
  have hlo : 2 ^ 60 ≤ a.m.toInt.natAbs := by unfold Ufp64.Valid at ha; rw [he] at ha; exact ha.1
  have hhi : a.m.toInt.natAbs ≤ 2 ^ 61 := by unfold Ufp64.Valid at ha; rw [he] at ha; exact ha.2.1
  let neg := decide (a.m.toInt < 0)
  let mag := if neg then 0#64 - a.m else a.m
  have hneg_msb : neg = a.m.msb := by
    apply Bool.eq_iff_iff.mpr; simp [neg, ufp64_m_msb_iff]
  have hmag_nat : mag.toNat = a.m.toInt.natAbs := by
    dsimp [mag]; cases hms : neg
    · simp only [Bool.false_eq_true, ite_false]
      have hge : 0 ≤ a.m.toInt := by
        have := (ufp64_m_msb_false_iff a.m).mp (hneg_msb ▸ hms); exact this
      have hm_lt : a.m.toNat < 2 ^ 63 := by
        have h261 : 2 ^ 61 < 2 ^ 63 := Nat.pow_lt_pow_right (by decide) (by decide)
        have h264 := BitVec.toInt_eq_toNat_cond a.m
        have := a.m.isLt
        have h264_e : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
        by_cases hc : 2 * a.m.toNat < 2 ^ 64
        · simp [hc] at h264; omega
        · simp [hc] at h264; omega
      have htoInt : a.m.toInt = (a.m.toNat : Int) := by
        rw [BitVec.toInt_eq_toNat_cond]
        have : 2 * a.m.toNat < 2 ^ 64 := by
          have : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
          omega
        simp [this]
      omega
    · simp only [ite_true]
      have hlt : a.m.toInt < 0 := (ufp64_m_msb_iff a.m).mp (hneg_msb ▸ hms)
      rw [BitVec.toNat_neg]
      have hm_eq := BitVec.toInt_eq_toNat_cond a.m
      have hm_lt := a.m.isLt
      have h264_e : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
      by_cases hc : 2 * a.m.toNat < 2 ^ 64
      · simp [hc] at hm_eq; omega
      · simp [hc] at hm_eq
        have : 2 ^ 64 - a.m.toNat < 2 ^ 64 := by omega
        rw [Nat.mod_eq_of_lt this]; omega
  have hmag_lo : 2 ^ 60 ≤ mag.toNat := hmag_nat ▸ hlo
  have hmag_hi : mag.toNat ≤ 2 ^ 61 := hmag_nat ▸ hhi
  have hmag_nz : mag ≠ 0#64 := fun h => by
    have : mag.toNat = 0 := by simpa [BitVec.toNat_eq] using congrArg BitVec.toNat h
    have := Nat.two_pow_pos 60; omega
  have hmag_beq : (mag == 0#64) = false := by
    apply Bool.eq_false_iff.mpr; intro h; exact hmag_nz (BitVec.eq_of_toNat_eq (by simpa [BitVec.toNat_eq] using h))
  have hclz := clz64_spec_general mag hmag_nz
  have hlz_bounds : 2 ≤ clz64 mag ∧ clz64 mag ≤ 3 := by
    have h2 : 2 ^ (63 - clz64 mag) ≤ 2 ^ 61 := Nat.le_trans hclz.2.1 hmag_hi
    have h3 : 2 ^ 60 < 2 ^ (64 - clz64 mag) := Nat.lt_of_le_of_lt hmag_lo hclz.2.2
    have h2_le : 63 - clz64 mag ≤ 61 := by
      by_cases h : 63 - clz64 mag ≤ 61
      · exact h
      · exfalso
        have := Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega : 61 < 63 - clz64 mag)
        omega
    have h3_lt : 60 < 64 - clz64 mag := by
      by_cases h : 60 < 64 - clz64 mag
      · exact h
      · exfalso
        have := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 64 - clz64 mag ≤ 60)
        omega
    omega
  have hshl_nat : (mag <<< (clz64 mag - 1)).toNat = mag.toNat * 2 ^ (clz64 mag - 1) := by
    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
    have hlt : mag.toNat * 2 ^ (clz64 mag - 1) < 2 ^ 63 := by
      calc mag.toNat * 2 ^ (clz64 mag - 1)
          < 2 ^ (64 - clz64 mag) * 2 ^ (clz64 mag - 1) :=
            Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
        _ = 2 ^ 63 := by rw [← Nat.pow_add]; congr 1; omega
    exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide) (by decide)))
  have hnorm_lo : 2 ^ 62 ≤ (mag <<< (clz64 mag - 1)).toNat := by
    rw [hshl_nat]
    calc 2 ^ 62 = 2 ^ (63 - clz64 mag) * 2 ^ (clz64 mag - 1) := by
            rw [← Nat.pow_add]; congr 1; omega
      _ ≤ mag.toNat * 2 ^ (clz64 mag - 1) := Nat.mul_le_mul_right _ hclz.2.1
  have hnorm_hi : (mag <<< (clz64 mag - 1)).toNat < 2 ^ 63 := by
    rw [hshl_nat]
    calc mag.toNat * 2 ^ (clz64 mag - 1)
        < 2 ^ (64 - clz64 mag) * 2 ^ (clz64 mag - 1) :=
          Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
      _ = 2 ^ 63 := by rw [← Nat.pow_add]; congr 1; omega
  have hrat_eq : (decode (f := Format.binary64) (ufp64ToDouble a)).rat =
      (if neg then -((mag <<< (clz64 mag - 1)).toNat : Rat) else ((mag <<< (clz64 mag - 1)).toNat : Rat)) *
      (2 : Rat) ^ (e + (1 - (clz64 mag : Int)) - 60) := by
    rw [ufp64ToDouble_rat ha he]
    have hm_cast : (a.m.toInt : Rat) = if neg then -(mag.toNat : Rat) else (mag.toNat : Rat) := by
      rw [hmag_nat]
      cases hms : neg
      · simp only [Bool.false_eq_true, ite_false]
        have hge : 0 ≤ a.m.toInt := (ufp64_m_msb_false_iff a.m).mp (hneg_msb ▸ hms)
        rw [show a.m.toInt = (a.m.toInt.natAbs : Int) from (Int.natAbs_of_nonneg hge).symm,
            Rat.intCast_natCast, Int.natAbs_natCast]
      · simp only [ite_true]
        have hlt : a.m.toInt < 0 := (ufp64_m_msb_iff a.m).mp (hneg_msb ▸ hms)
        rw [show a.m.toInt = -((a.m.toInt.natAbs : Nat) : Int) by
              have := Int.ofNat_natAbs_of_nonpos (Int.le_of_lt hlt); omega,
            Rat.intCast_neg, Rat.intCast_natCast, Int.natAbs_neg, Int.natAbs_natCast]
    have hpow : (mag.toNat : Rat) * (2 : Rat) ^ (e - 60) =
        ((mag <<< (clz64 mag - 1)).toNat : Rat) * (2 : Rat) ^ (e + (1 - (clz64 mag : Int)) - 60) := by
      rw [hshl_nat, Rat.natCast_mul, ← two_zpow_nat (clz64 mag - 1), Rat.mul_assoc,
          ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
      congr 2; omega
    rw [hm_cast]
    cases neg
    · simp only [Bool.false_eq_true, ite_false, hpow]
    · simp only [ite_true, Rat.neg_mul, hpow]
  have hnfc_eq : normForCmp a = (neg, mag <<< (clz64 mag - 1), Exp.finite (e + (1 - (clz64 mag : Int)))) := by
    unfold normForCmp; dsimp only
    rw [show (if a.m.toInt < 0 then 0#64 - a.m else a.m) = mag from by
          dsimp [mag, neg]; by_cases h : a.m.toInt < 0 <;> simp [h]]
    rw [show decide (a.m.toInt < 0) = neg from rfl, hmag_beq, ite_eq_right Bool.false_ne_true, he]
  rw [hnfc_eq]
  exact ⟨hneg_msb, e + (1 - (clz64 mag : Int)), rfl, hnorm_lo, hnorm_hi, hrat_eq⟩

/-! ## Integer-to-`Ufp64` correctness -/

private theorem ufp64FromInt_exact_helper {mag32 : BitVec 32} {neg : Bool}
    (hm_ne : mag32 ≠ 0#32) :
    let lz := clz32 mag32
    let mu := mag32.zeroExtend 64 <<< (29 + lz)
    let u : Ufp64 := ⟨if neg then 0#64 - mu else mu, .finite (31 - (lz : Int))⟩
    u.Valid ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat =
      if neg then -(mag32.toNat : Rat) else (mag32.toNat : Rat) := by
  have hclz := clz32_spec mag32 hm_ne
  let lz := clz32 mag32
  let mu := mag32.zeroExtend 64 <<< (29 + lz)
  have hmu_nat : mu.toNat = mag32.toNat * 2 ^ (29 + lz) := by
    dsimp [mu]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_setWidth]
    have h1 : mag32.toNat % 2 ^ 64 = mag32.toNat :=
      Nat.mod_eq_of_lt (Nat.lt_trans mag32.isLt (Nat.pow_lt_pow_right (by decide) (by decide)))
    rw [h1]
    have hlt : mag32.toNat * 2 ^ (29 + lz) < 2 ^ 61 := by
      calc mag32.toNat * 2 ^ (29 + lz)
          < 2 ^ (32 - lz) * 2 ^ (29 + lz) :=
            Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
        _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
    exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide) (by decide)))
  have hmu_lo : 2 ^ 60 ≤ mu.toNat := by
    rw [hmu_nat]
    calc 2 ^ 60 = 2 ^ (31 - lz) * 2 ^ (29 + lz) := by rw [← Nat.pow_add]; congr 1; omega
      _ ≤ mag32.toNat * 2 ^ (29 + lz) := Nat.mul_le_mul_right _ hclz.2.1
  have hmu_hi : mu.toNat < 2 ^ 61 := by
    rw [hmu_nat]
    calc mag32.toNat * 2 ^ (29 + lz)
        < 2 ^ (32 - lz) * 2 ^ (29 + lz) :=
          Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
      _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
  have hlow : mu.toNat % 256 = 0 := by
    rw [hmu_nat]; exact pow2_mod256_zero (by omega) _
  have hsm := signed_mk_valid (mag := mu) (neg := neg) (e := 31 - (lz : Int))
    hmu_lo (Nat.le_of_lt hmu_hi) hlow (by omega) (by omega)
    (fun _ => hmu_hi) (by intro h; omega)
  have hsub_eq : (if neg then 0#64 - mu else mu) = (if neg then -mu else mu) := by
    cases neg <;> simp
  have hv : (⟨if neg then 0#64 - mu else mu, .finite (31 - (lz : Int))⟩ : Ufp64).Valid := by
    rw [hsub_eq]; exact hsm.1
  refine ⟨hv, ?_⟩
  rw [ufp64ToDouble_rat hv rfl, hsub_eq]
  have hm_cast : ((if neg then -mu else mu).toInt : Rat) =
      if neg then -(mu.toNat : Rat) else (mu.toNat : Rat) := by
    have hpos : 0 < mu.toNat := Nat.lt_of_lt_of_le (Nat.two_pow_pos 60) hmu_lo
    cases neg
    · simp only [Bool.false_eq_true, ite_false]
      rw [(bv64_pos_toInt_natAbs (Nat.le_of_lt hmu_hi)).1, Rat.intCast_natCast]
    · simp only [ite_true]
      rw [(bv64_neg_toInt_natAbs hpos (Nat.le_of_lt hmu_hi)).1, Rat.intCast_neg, Rat.intCast_natCast]
  have hpow : (mu.toNat : Rat) * (2 : Rat) ^ (31 - (lz : Int) - 60) = (mag32.toNat : Rat) := by
    rw [hmu_nat, Rat.natCast_mul, ← two_zpow_nat (29 + lz), Rat.mul_assoc,
        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
        show ((29 + lz : Nat) : Int) + (31 - (lz : Int) - 60) = 0 by omega,
        Rat.zpow_zero, Rat.mul_one]
  rw [hm_cast]
  cases neg
  · simp only [Bool.false_eq_true, ite_false, hpow]
  · simp only [ite_true, Rat.neg_mul, hpow]

theorem ufp64FromInt_valid (k : BitVec 32) : (ufp64FromInt k).Valid := by
  unfold ufp64FromInt
  by_cases h0 : (k == 0#32) = true
  · simp only [h0, ite_true]; exact (ufp64_valid_of_zero (neg := false)).1
  · simp only [h0, Bool.false_eq_true, ite_false]
    have hk_ne : k ≠ 0#32 := fun h => h0 (by simp [h])
    let neg := decide (k.toInt < 0)
    let mag32 := if neg then 0#32 - k else k
    have hm_ne : mag32 ≠ 0#32 := by
      dsimp [mag32]; cases neg
      · simpa using hk_ne
      · intro h; simp only [ite_true] at h
        have : k = 0#32 := by
          have := congrArg (fun x => x + k) h; simpa using this
        exact hk_ne this
    have heq_u : (⟨if k.toInt < 0 then
        0#64 - (if k.toInt < 0 then 0#32 - k else k).zeroExtend 64 <<<
          (29 + clz32 (if k.toInt < 0 then 0#32 - k else k))
      else
        (if k.toInt < 0 then 0#32 - k else k).zeroExtend 64 <<<
          (29 + clz32 (if k.toInt < 0 then 0#32 - k else k)),
      .finite (31 - (clz32 (if k.toInt < 0 then 0#32 - k else k) : Int))⟩ : Ufp64) =
      ⟨if neg then 0#64 - mag32.zeroExtend 64 <<< (29 + clz32 mag32)
       else mag32.zeroExtend 64 <<< (29 + clz32 mag32),
       .finite (31 - (clz32 mag32 : Int))⟩ := by
      dsimp [neg, mag32]; by_cases h : k.toInt < 0 <;> simp [h]
    rw [heq_u]
    exact (ufp64FromInt_exact_helper (neg := neg) hm_ne).1

theorem ufp64FromInt_correct {P : Policy} (hP : StdPolicy P) (k : BitVec 32) :
    bitsEq (ufp64ToDouble (ufp64FromInt k)) (Spec.ofInt P Format.binary64 .nearestEven k.toInt).1 := by
  unfold ufp64FromInt Spec.ofInt
  rw [stdPolicy_finite_fst hP (k.toInt : Rat) false]
  by_cases h0 : (k == 0#32) = true
  · simp only [h0, ite_true]
    have hk0 : k.toInt = 0 := by
      have : k = 0#32 := BitVec.eq_of_toNat_eq (by simpa [BitVec.toNat_eq] using h0)
      subst this; rfl
    rw [hk0, show ((0 : Int) : Rat) = 0 from rfl, ite_eq_left rfl]
    change bitsEq (ufp64ToDouble ⟨if false then -kUfp64One else kUfp64One, .negInf⟩) _
    rw [ufp64ToDouble_negInf (ufp64_valid_of_zero (neg := false)).1 rfl,
        (ufp64_valid_of_zero (neg := false)).2]
    exact bitsEq_refl _
  · simp only [h0, Bool.false_eq_true, ite_false]
    have hk_ne : k ≠ 0#32 := fun h => h0 (by simp [h])
    let neg := decide (k.toInt < 0)
    let mag32 := if neg then 0#32 - k else k
    have hk_nz : k.toInt ≠ 0 := fun hz => by
      apply hk_ne; apply BitVec.eq_of_toNat_eq
      change k.toNat = 0
      have hcond := BitVec.toInt_eq_toNat_cond k; have := k.isLt
      by_cases hc : 2 * k.toNat < 2 ^ 32
      · simp [hc] at hcond; omega
      · simp [hc] at hcond; omega
    have hq_nz : (k.toInt : Rat) ≠ 0 := fun hz => hk_nz (by exact_mod_cast hz)
    rw [ite_eq_right hq_nz]
    have hm_ne : mag32 ≠ 0#32 := by
      dsimp [mag32]; cases neg
      · simpa using hk_ne
      · intro h; simp only [ite_true] at h
        have := congrArg (fun x => x + k) h; exact hk_ne (by simpa using this.symm)
    have hinfo := ufp64FromInt_exact_helper (neg := neg) hm_ne
    have hmag_cast : (if neg then -(mag32.toNat : Rat) else (mag32.toNat : Rat)) = (k.toInt : Rat) := by
      dsimp [mag32]; cases hneg : neg
      · simp only [Bool.false_eq_true, ite_false]
        have hge : 0 ≤ k.toInt := by
          by_cases h : k.toInt < 0
          · exfalso; have : neg = true := decide_eq_true h; rw [hneg] at this; cases this
          · omega
        have hk_eq := BitVec.toInt_eq_toNat_cond k
        have h232 : 2 ^ 32 = 2 * 2 ^ 31 := by decide
        by_cases hc : 2 * k.toNat < 2 ^ 32
        · simp [hc] at hk_eq; rw [hk_eq, Rat.intCast_natCast]
        · simp [hc] at hk_eq; have := k.isLt; omega
      · simp only [ite_true]
        have hlt : k.toInt < 0 := by
          by_cases h : k.toInt < 0
          · exact h
          · exfalso; have : neg = false := decide_eq_false h; rw [hneg] at this; cases this
        have hk_eq := BitVec.toInt_eq_toNat_cond k
        have h232 : 2 ^ 32 = 2 * 2 ^ 31 := by decide
        change -(((-k).toNat : Nat) : Rat) = (k.toInt : Rat)
        rw [BitVec.toNat_neg]
        by_cases hc : 2 * k.toNat < 2 ^ 32
        · simp [hc] at hk_eq; omega
        · simp [hc] at hk_eq; have := k.isLt
          rw [Nat.mod_eq_of_lt (by omega)]
          have hi : (k.toInt : Int) = -((2 ^ 32 - k.toNat : Nat) : Int) := by omega
          rw [hi, Rat.intCast_neg, Rat.intCast_natCast]
    have hrat : (decode (f := Format.binary64)
        (ufp64ToDouble ⟨if neg then 0#64 - mag32.zeroExtend 64 <<< (29 + clz32 mag32)
                        else mag32.zeroExtend 64 <<< (29 + clz32 mag32),
                        .finite (31 - (clz32 mag32 : Int))⟩)).rat = (k.toInt : Rat) :=
      hinfo.2.trans hmag_cast
    exact Or.inr (by
      rw [← hrat]
      have := roundBits_exact_f64 (ufp64ToDouble_finite_isFinite hinfo.1 rfl).1 (by rw [hrat]; exact hq_nz)
      have heq_u : (⟨if k.toInt < 0 then
          0#64 - (if k.toInt < 0 then 0#32 - k else k).zeroExtend 64 <<<
            (29 + clz32 (if k.toInt < 0 then 0#32 - k else k))
        else
          (if k.toInt < 0 then 0#32 - k else k).zeroExtend 64 <<<
            (29 + clz32 (if k.toInt < 0 then 0#32 - k else k)),
        .finite (31 - (clz32 (if k.toInt < 0 then 0#32 - k else k) : Int))⟩ : Ufp64) =
        ⟨if neg then 0#64 - mag32.zeroExtend 64 <<< (29 + clz32 mag32)
         else mag32.zeroExtend 64 <<< (29 + clz32 mag32),
         .finite (31 - (clz32 mag32 : Int))⟩ := by
        dsimp [neg, mag32]; by_cases h : k.toInt < 0 <;> simp [h]
      rw [heq_u]
      exact this.symm)

theorem ufp64FromUint_valid (k : BitVec 32) : (ufp64FromUint k).Valid := by
  unfold ufp64FromUint
  by_cases h0 : (k == 0#32) = true
  · simp only [h0, ite_true]; exact (ufp64_valid_of_zero (neg := false)).1
  · simp only [h0, Bool.false_eq_true, ite_false]
    have hk_ne : k ≠ 0#32 := fun h => h0 (by simp [h])
    simpa using (ufp64FromInt_exact_helper (neg := false) hk_ne).1

theorem ufp64FromUint_correct {P : Policy} (hP : StdPolicy P) (k : BitVec 32) :
    bitsEq (ufp64ToDouble (ufp64FromUint k)) (Spec.ofInt P Format.binary64 .nearestEven (k.toNat : Int)).1 := by
  unfold ufp64FromUint Spec.ofInt
  rw [stdPolicy_finite_fst hP ((k.toNat : Int) : Rat) false]
  by_cases h0 : (k == 0#32) = true
  · simp only [h0, ite_true]
    have hk0 : k.toNat = 0 := by simpa [BitVec.toNat_eq] using h0
    rw [hk0, show (((0 : Nat) : Int) : Rat) = 0 from rfl, ite_eq_left rfl]
    change bitsEq (ufp64ToDouble ⟨if false then -kUfp64One else kUfp64One, .negInf⟩) _
    rw [ufp64ToDouble_negInf (ufp64_valid_of_zero (neg := false)).1 rfl,
        (ufp64_valid_of_zero (neg := false)).2]
    exact bitsEq_refl _
  · simp only [h0, Bool.false_eq_true, ite_false]
    have hk_ne : k ≠ 0#32 := fun h => h0 (by simp [h])
    have hk_pos : 0 < k.toNat := by
      by_cases h : k.toNat = 0
      · exfalso; exact hk_ne (BitVec.eq_of_toNat_eq (by simpa using h))
      · omega
    have hq_nz : (((k.toNat : Int) : Rat)) ≠ 0 := by
      rw [Rat.intCast_natCast]; exact Rat.ne_of_gt (Rat.natCast_pos.mpr hk_pos)
    rw [ite_eq_right hq_nz]
    have hinfo := ufp64FromInt_exact_helper (neg := false) hk_ne
    have hrat : (decode (f := Format.binary64)
        (ufp64ToDouble ⟨k.zeroExtend 64 <<< (29 + clz32 k), .finite (31 - (clz32 k : Int))⟩)).rat =
        ((k.toNat : Int) : Rat) := by
      simpa [Rat.intCast_natCast] using hinfo.2
    exact Or.inr (by
      rw [← hrat]
      exact (roundBits_exact_f64 (ufp64ToDouble_finite_isFinite (by simpa using hinfo.1) rfl).1
        (by rwa [hrat])).symm)

theorem ufp64FromUint64_valid (k : BitVec 64) (neg : Bool) : (ufp64FromUint64 k neg).Valid := by
  unfold ufp64FromUint64
  by_cases h0 : (k == 0#64) = true
  · simp only [h0, ite_true]; exact (ufp64_valid_of_zero (neg := neg)).1
  · simp only [h0, Bool.false_eq_true, ite_false]
    have hk_ne : k ≠ 0#64 := fun h => h0 (by simp [h])
    have hclz := clz64_spec_general k hk_ne
    generalize hlz : clz64 k = lz at hclz ⊢
    let expI : Int := 63 - (lz : Int)
    have hsub_eq : ∀ mag : BitVec 64, (if neg then 0#64 - mag else mag) = (if neg then -mag else mag) :=
      fun mag => by cases neg <;> simp
    by_cases h11 : lz ≥ 11
    · rw [ite_eq_left h11]; dsimp only; rw [hsub_eq]
      let mag := k <<< (lz - 3)
      have hmag_nat : mag.toNat = k.toNat * 2 ^ (lz - 3) := by
        dsimp [mag]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
        have hlt : k.toNat * 2 ^ (lz - 3) < 2 ^ 61 := by
          calc k.toNat * 2 ^ (lz - 3)
              < 2 ^ (64 - lz) * 2 ^ (lz - 3) := Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
        exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide) (by decide)))
      have hmag_lo : 2 ^ 60 ≤ mag.toNat := by
        rw [hmag_nat]
        calc 2 ^ 60 = 2 ^ (63 - lz) * 2 ^ (lz - 3) := by rw [← Nat.pow_add]; congr 1; omega
          _ ≤ k.toNat * 2 ^ (lz - 3) := Nat.mul_le_mul_right _ hclz.2.1
      have hmag_hi : mag.toNat < 2 ^ 61 := by
        rw [hmag_nat]
        calc k.toNat * 2 ^ (lz - 3)
            < 2 ^ (64 - lz) * 2 ^ (lz - 3) := Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
          _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
      exact (signed_mk_valid hmag_lo (Nat.le_of_lt hmag_hi) (by rw [hmag_nat]; exact pow2_mod256_zero (by omega) _)
        (by omega) (by omega) (fun _ => hmag_hi) (by intro h; omega)).1
    · let shr := 11 - lz
      have hd := bv64_round_ne_decomp (mag := k) (shr := shr) (by omega) (by omega)
      dsimp only at hd
      rcases hd with ⟨_, _, _, htop_nat⟩
      let top53_0 := k >>> shr
      let half := 1#64 <<< (shr - 1)
      let rem := k &&& ((1#64 <<< shr) - 1#64)
      let top53 := if half.ult rem || (rem == half && (top53_0 &&& 1#64) != 0#64)
                   then top53_0 + 1#64 else top53_0
      have hq_lo : 2 ^ 52 ≤ k.toNat / 2 ^ shr := by
        have hpow : 2 ^ (63 - lz) = 2 ^ 52 * 2 ^ shr := by rw [← Nat.pow_add]; congr 1; omega
        exact (Nat.le_div_iff_mul_le (Nat.two_pow_pos shr)).mpr (hpow ▸ hclz.2.1)
      have hq_hi : k.toNat / 2 ^ shr < 2 ^ 53 := by
        have hpow : 2 ^ (64 - lz) = 2 ^ shr * 2 ^ 53 := by rw [← Nat.pow_add]; congr 1; omega
        exact Nat.div_lt_of_lt_mul (hpow ▸ hclz.2.2)
      have ht_lo : 2 ^ 52 ≤ top53.toNat := by
        have h' : top53.toNat = _ := htop_nat; rw [h']; split <;> omega
      have ht_hi : top53.toNat ≤ 2 ^ 53 := by
        have h' : top53.toNat = _ := htop_nat; rw [h']; split <;> omega
      have h253_val : (1#64 <<< 53).toNat = 2 ^ 53 := by decide
      have hbeq : (top53 == (1#64 <<< 53)) = decide (top53.toNat = 2 ^ 53) := by
        apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
      rw [ite_eq_right h11]
      rw [show (if half.ult rem || (rem == half && (top53_0 &&& 1#64) != 0#64) then top53_0 + 1#64 else top53_0) = top53 from rfl]
      rw [hbeq, hsub_eq]
      by_cases hc : top53.toNat = 2 ^ 53
      · simp only [hc, decide_true, ite_true]
        have heq_t : top53 = 1#64 <<< 53 := BitVec.eq_of_toNat_eq (by rw [hc, h253_val])
        rw [heq_t]
        have hmag_v : (((1#64 <<< 53) >>> 1) <<< 8).toNat = 2 ^ 60 := by decide
        exact (signed_mk_valid (mag := ((1#64 <<< 53) >>> 1) <<< 8) (neg := neg) (e := expI + 1)
          (by rw [hmag_v]; exact Nat.le_refl _) (by rw [hmag_v]; exact Nat.pow_le_pow_right (by decide) (by decide))
          (by rw [hmag_v])
          (by omega) (by omega)
          (fun _ => by rw [hmag_v]; exact Nat.pow_lt_pow_right (by decide) (by decide))
          (by intro h; omega)).1
      · simp only [hc, decide_false, Bool.false_eq_true, ite_false]
        have hshl_nat : (top53 <<< 8).toNat = top53.toNat * 256 := by
          rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
          have h261 : 2 ^ 61 = 2 ^ 53 * 256 := by rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
          have hlt64 : 2 ^ 61 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
          exact Nat.mod_eq_of_lt (by omega)
        have h260 : 2 ^ 60 = 2 ^ 52 * 256 := by rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
        have h261 : 2 ^ 61 = 2 ^ 53 * 256 := by rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
        exact (signed_mk_valid (mag := top53 <<< 8) (neg := neg) (e := expI)
          (by rw [hshl_nat, h260]; exact Nat.mul_le_mul_right _ ht_lo)
          (by rw [hshl_nat, h261]; exact Nat.mul_le_mul_right _ (by omega))
          (by rw [hshl_nat]; exact Nat.mul_mod_left _ _)
          (by omega) (by omega)
          (fun _ => by rw [hshl_nat, h261]; exact Nat.mul_lt_mul_of_pos_right (by omega) (by decide))
          (by intro h; omega)).1

theorem ufp64FromUint64_correct {P : Policy} (hP : StdPolicy P) (k : BitVec 64) (neg : Bool) :
    bitsEq (ufp64ToDouble (ufp64FromUint64 k neg))
      (P.finite Format.binary64 .nearestEven
        (if neg then -(k.toNat : Rat) else (k.toNat : Rat)) neg).1 := by
  rw [stdPolicy_finite_fst hP _ neg]
  unfold ufp64FromUint64
  by_cases h0 : (k == 0#64) = true
  · simp only [h0, ite_true]
    have hk0 : k.toNat = 0 := by simpa [BitVec.toNat_eq] using h0
    rw [hk0, show ((0 : Nat) : Rat) = 0 from rfl]
    rw [ufp64ToDouble_negInf (ufp64_valid_of_zero (neg := neg)).1 rfl,
        (ufp64_valid_of_zero (neg := neg)).2]
    cases neg <;> exact bitsEq_refl _
  · simp only [h0, Bool.false_eq_true, ite_false]
    have hk_ne : k ≠ 0#64 := fun h => h0 (by simp [h])
    have hk_pos : 0 < k.toNat := by
      by_cases h : k.toNat = 0
      · exfalso; exact hk_ne (BitVec.eq_of_toNat_eq (by simpa using h))
      · omega
    let q : Rat := if neg then -(k.toNat : Rat) else (k.toNat : Rat)
    have hq_nz : q ≠ 0 := by
      have hp : (0 : Rat) < (k.toNat : Rat) := Rat.natCast_pos.mpr hk_pos
      dsimp [q]; cases neg
      · exact Rat.ne_of_gt hp
      · exact Rat.ne_of_lt (rat_neg_lt_zero hp)
    have hq_sign : decide (q < 0) = neg := by
      have hp : (0 : Rat) < (k.toNat : Rat) := Rat.natCast_pos.mpr hk_pos
      dsimp [q]; cases neg
      · exact decide_eq_false (Rat.not_lt.mpr (Rat.le_of_lt hp))
      · exact decide_eq_true (rat_neg_lt_zero hp)
    have hq_abs : ratAbs q = (k.toNat : Rat) := by
      have hp : (0 : Rat) < (k.toNat : Rat) := Rat.natCast_pos.mpr hk_pos
      dsimp [q]; cases neg
      · simp only [Bool.false_eq_true, ite_false]; exact ratAbs_of_pos hp
      · simp only [ite_true]; unfold ratAbs; rw [ite_eq_left (rat_neg_lt_zero hp), Rat.neg_neg]
    rw [ite_eq_right hq_nz]
    apply Or.inr
    have hclz := clz64_spec_general k hk_ne
    generalize hlz : clz64 k = lz at hclz ⊢
    let expI : Int := 63 - (lz : Int)
    have hsub_eq : ∀ mag : BitVec 64, (if neg then 0#64 - mag else mag) = (if neg then -mag else mag) :=
      fun mag => by cases neg <;> simp
    by_cases h11 : lz ≥ 11
    · rw [ite_eq_left h11]; dsimp only; rw [hsub_eq]
      let mag := k <<< (lz - 3)
      have hmag_nat : mag.toNat = k.toNat * 2 ^ (lz - 3) := by
        dsimp [mag]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
        have hlt : k.toNat * 2 ^ (lz - 3) < 2 ^ 61 := by
          calc k.toNat * 2 ^ (lz - 3)
              < 2 ^ (64 - lz) * 2 ^ (lz - 3) := Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
        exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide) (by decide)))
      have hmag_lo : 2 ^ 60 ≤ mag.toNat := by
        rw [hmag_nat]
        calc 2 ^ 60 = 2 ^ (63 - lz) * 2 ^ (lz - 3) := by rw [← Nat.pow_add]; congr 1; omega
          _ ≤ k.toNat * 2 ^ (lz - 3) := Nat.mul_le_mul_right _ hclz.2.1
      have hmag_hi : mag.toNat < 2 ^ 61 := by
        rw [hmag_nat]
        calc k.toNat * 2 ^ (lz - 3)
            < 2 ^ (64 - lz) * 2 ^ (lz - 3) := Nat.mul_lt_mul_of_pos_right hclz.2.2 (Nat.two_pow_pos _)
          _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
      have hsm := signed_mk_valid (neg := neg) hmag_lo (Nat.le_of_lt hmag_hi)
        (by rw [hmag_nat]; exact pow2_mod256_zero (by omega) _)
        (by show -1075 ≤ 63 - (lz : Int); omega) (by show 63 - (lz : Int) ≤ 1023; omega)
        (fun _ => hmag_hi) (by intro h; have : 63 - (lz : Int) < -1022 := h; omega)
      have hrat_out : (decode (f := Format.binary64)
          (ufp64ToDouble ⟨if neg then -mag else mag, .finite expI⟩)).rat = q := by
        rw [ufp64ToDouble_rat hsm.1 rfl]
        have hm_cast : ((if neg then -mag else mag).toInt : Rat) =
            if neg then -(mag.toNat : Rat) else (mag.toNat : Rat) := by
          have hp : 0 < mag.toNat := Nat.lt_of_lt_of_le (Nat.two_pow_pos 60) hmag_lo
          cases neg
          · simp only [Bool.false_eq_true, ite_false]
            rw [(bv64_pos_toInt_natAbs (Nat.le_of_lt hmag_hi)).1, Rat.intCast_natCast]
          · simp only [ite_true]
            rw [(bv64_neg_toInt_natAbs hp (Nat.le_of_lt hmag_hi)).1, Rat.intCast_neg, Rat.intCast_natCast]
        have hpow : (mag.toNat : Rat) * (2 : Rat) ^ (expI - 60) = (k.toNat : Rat) := by
          rw [hmag_nat, Rat.natCast_mul, ← two_zpow_nat (lz - 3), Rat.mul_assoc,
              ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
              show ((lz - 3 : Nat) : Int) + (expI - 60) = 0 by omega, Rat.zpow_zero, Rat.mul_one]
        rw [hm_cast]; dsimp [q]; cases neg
        · simp only [Bool.false_eq_true, ite_false]; exact hpow
        · simp only [ite_true]; rw [Rat.neg_mul]; exact congrArg Neg.neg hpow
      change ufp64ToDouble ⟨if neg then -mag else mag, .finite expI⟩ =
        (roundBits Format.binary64 RoundingMode.nearestEven q).1
      rw [← hrat_out]
      exact (roundBits_exact_f64 (ufp64ToDouble_finite_isFinite hsm.1 rfl).1 (by rwa [hrat_out])).symm
    · let shr := 11 - lz
      have hd := bv64_round_ne_decomp (mag := k) (shr := shr) (by omega) (by omega)
      dsimp only at hd
      rcases hd with ⟨_, _, _, htop_nat⟩
      let top53_0 := k >>> shr
      let half := 1#64 <<< (shr - 1)
      let rem := k &&& ((1#64 <<< shr) - 1#64)
      let top53 := if half.ult rem || (rem == half && (top53_0 &&& 1#64) != 0#64)
                   then top53_0 + 1#64 else top53_0
      have hq_lo : 2 ^ 52 ≤ k.toNat / 2 ^ shr := by
        have hpow : 2 ^ (63 - lz) = 2 ^ 52 * 2 ^ shr := by rw [← Nat.pow_add]; congr 1; omega
        exact (Nat.le_div_iff_mul_le (Nat.two_pow_pos shr)).mpr (hpow ▸ hclz.2.1)
      have hq_hi : k.toNat / 2 ^ shr < 2 ^ 53 := by
        have hpow : 2 ^ (64 - lz) = 2 ^ shr * 2 ^ 53 := by rw [← Nat.pow_add]; congr 1; omega
        exact Nat.div_lt_of_lt_mul (hpow ▸ hclz.2.2)
      have ht_lo : 2 ^ 52 ≤ top53.toNat := by
        have h' : top53.toNat = _ := htop_nat; rw [h']; split <;> omega
      have ht_hi : top53.toNat ≤ 2 ^ 53 := by
        have h' : top53.toNat = _ := htop_nat; rw [h']; split <;> omega
      have hne_t : RoundInterval.NearEven ((k.toNat : Rat) / ((2 ^ shr : Nat) : Rat)) top53.toNat := by
        rw [htop_nat]; exact near_even_of_roundUp (by omega)
      have h253_val : (1#64 <<< 53).toNat = 2 ^ 53 := by decide
      have hbeq : (top53 == (1#64 <<< 53)) = decide (top53.toNat = 2 ^ 53) := by
        apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
      rw [ite_eq_right h11]
      rw [show (if half.ult rem || (rem == half && (top53_0 &&& 1#64) != 0#64) then top53_0 + 1#64 else top53_0) = top53 from rfl]
      rw [hbeq, hsub_eq]
      by_cases hc : top53.toNat = 2 ^ 53
      · simp only [hc, decide_true, ite_true]
        have heq_t : top53 = 1#64 <<< 53 := BitVec.eq_of_toNat_eq (by rw [hc, h253_val])
        rw [heq_t]
        have hmag_v : (((1#64 <<< 53) >>> 1) <<< 8).toNat = 2 ^ 60 := by decide
        have hsm := signed_mk_valid (mag := ((1#64 <<< 53) >>> 1) <<< 8) (neg := neg) (e := expI + 1)
          (by rw [hmag_v]; exact Nat.le_refl _) (by rw [hmag_v]; exact Nat.pow_le_pow_right (by decide) (by decide))
          (by rw [hmag_v])
          (by show -1075 ≤ 63 - (lz : Int) + 1; omega) (by show 63 - (lz : Int) + 1 ≤ 1023; omega)
          (fun _ => by rw [hmag_v]; exact Nat.pow_lt_pow_right (by decide) (by decide))
          (by intro h; have : 63 - (lz : Int) + 1 < -1022 := h; omega)
        let be : Nat := (expI + 1 + 1023).toNat
        have hmax64 : Format.binary64.maxBExp = 2047 := by decide
        have hbe_eq : be = (63 - (lz : Int) + 1 + 1023).toNat := rfl
        have hscaled : ratAbs q / (2 : Rat) ^ ((be : Int) - Format.binary64.bias - Format.binary64.fracBits) =
            (k.toNat : Rat) / ((2 ^ (shr + 1) : Nat) : Rat) := by
          rw [hq_abs, show (be : Int) - Format.binary64.bias - Format.binary64.fracBits = ((shr + 1 : Nat) : Int) by
                rw [show Format.binary64.bias = 1023 by decide, show Format.binary64.fracBits = 52 by decide]; omega,
              two_zpow_nat (shr + 1)]
        have hdiv2 : (k.toNat : Rat) / ((2 ^ (shr + 1) : Nat) : Rat) =
            ((k.toNat : Rat) / ((2 ^ shr : Nat) : Rat)) / 2 := by
          rw [Nat.pow_succ, Rat.natCast_mul]
          exact rat_div_mul_eq_div_div (k.toNat : Rat) ((2 ^ shr : Nat) : Rat) 2
            (Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos shr))) (by decide)
        have hne_half : RoundInterval.NearEven
            (ratAbs q / (2 : Rat) ^ ((be : Int) - Format.binary64.bias - Format.binary64.fracBits)) (2 ^ 52) := by
          rw [hscaled, hdiv2]
          rw [hc] at hne_t
          have h2_pos : (0 : Rat) < 2 := by decide
          unfold RoundInterval.NearEven at hne_t ⊢
          have h253_e : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by
            rw [show 2 ^ 53 = 2 * 2 ^ 52 by rw [Nat.pow_succ, Nat.mul_comm], Rat.natCast_mul]; rfl
          have h52_le : ((2 ^ 52 : Nat) : Rat) - 1 / 2 ≤ ((k.toNat : Rat) / ((2 ^ shr : Nat) : Rat)) / 2 := by
            have hd2 : ((k.toNat : Rat) / ((2 ^ shr : Nat) : Rat)) ≥ ((2 ^ 53 : Nat) : Rat) - 1 / 2 := by
              rcases hne_t with ⟨_, h⟩ | ⟨h, _⟩ <;> grind
            rw [rat_le_div_iff h2_pos]; grind
          have h52_up : ((k.toNat : Rat) / ((2 ^ shr : Nat) : Rat)) / 2 < ((2 ^ 52 : Nat) : Rat) + 1 / 2 := by
            have hlt : (k.toNat : Rat) / ((2 ^ shr : Nat) : Rat) ≤ ((2 ^ 53 : Nat) : Rat) + 1 / 2 := by
              rcases hne_t with ⟨h, _⟩ | ⟨h, _⟩ <;> grind
            rw [rat_div_lt_iff h2_pos]; grind
          left; exact ⟨by grind, by grind⟩
        have hrb := roundBits_ne_normal Format.binary64_wf (q := q) (be := be) (m := 0)
          (by omega) (by omega) (by decide)
          (by simpa [Format.binary64, Format.fracBits] using hne_half)
          (by
            intro _ _
            have hd2 : ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤ (k.toNat : Rat) / ((2 ^ shr : Nat) : Rat) := by
              rw [hc] at hne_t; rcases hne_t with ⟨_, h⟩ | ⟨h, _⟩ <;> grind
            rw [hscaled, hdiv2, rat_le_div_iff (by decide : (0 : Rat) < 2)]
            have h253_e : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by
              rw [show 2 ^ 53 = 2 * 2 ^ 52 by rw [Nat.pow_succ, Nat.mul_comm], Rat.natCast_mul]; rfl
            rw [show Format.binary64.fracBits = 52 by decide]; grind)
        rw [hq_sign] at hrb; rw [hrb]
        have hdec := ufp64ToDouble_normal_lt61 hsm.1 rfl (by omega)
          (by rw [hsm.2.2, hmag_v]; exact Nat.pow_lt_pow_right (by decide) (by decide))
        have hdiv : (2 ^ 60) / 256 = 2 ^ 52 := by
          rw [show (256 : Nat) = 2 ^ 8 by decide, show (60 : Nat) = 52 + 8 by decide,
              Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)]
        rw [hsm.2.1, hsm.2.2, hmag_v, hdiv, Nat.sub_self] at hdec
        apply decode_injective (f := Format.binary64)
        have hv_out : (Value.finite neg be 0 : Value Format.binary64).Valid := ⟨by omega, by decide⟩
        rw [hdec, decode_encode hv_out]
      · simp only [hc, decide_false, Bool.false_eq_true, ite_false]
        have hshl_nat : (top53 <<< 8).toNat = top53.toNat * 256 := by
          rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
          have h261 : 2 ^ 61 = 2 ^ 53 * 256 := by rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
          have hlt64 : 2 ^ 61 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
          exact Nat.mod_eq_of_lt (by omega)
        have h260 : 2 ^ 60 = 2 ^ 52 * 256 := by rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
        have h261 : 2 ^ 61 = 2 ^ 53 * 256 := by rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
        have hsm := signed_mk_valid (mag := top53 <<< 8) (neg := neg) (e := expI)
          (by rw [hshl_nat, h260]; exact Nat.mul_le_mul_right _ ht_lo)
          (by rw [hshl_nat, h261]; exact Nat.mul_le_mul_right _ (by omega))
          (by rw [hshl_nat]; exact Nat.mul_mod_left _ _)
          (by show -1075 ≤ 63 - (lz : Int); omega) (by show 63 - (lz : Int) ≤ 1023; omega)
          (fun _ => by rw [hshl_nat, h261]; exact Nat.mul_lt_mul_of_pos_right (by omega) (by decide))
          (by intro h; have : 63 - (lz : Int) < -1022 := h; omega)
        let be : Nat := (expI + 1023).toNat
        have hmax64 : Format.binary64.maxBExp = 2047 := by decide
        have hbe_eq : be = (63 - (lz : Int) + 1023).toNat := rfl
        have hscaled : ratAbs q / (2 : Rat) ^ ((be : Int) - Format.binary64.bias - Format.binary64.fracBits) =
            (k.toNat : Rat) / ((2 ^ shr : Nat) : Rat) := by
          rw [hq_abs, show (be : Int) - Format.binary64.bias - Format.binary64.fracBits = (shr : Int) by
                rw [show Format.binary64.bias = 1023 by decide, show Format.binary64.fracBits = 52 by decide]; omega,
              two_zpow_nat shr]
        have hrb := roundBits_ne_normal Format.binary64_wf (q := q) (be := be) (m := top53.toNat - 2 ^ 52)
          (by omega) (by omega) (by rw [show Format.binary64.fracBits = 52 by decide]; omega)
          (by
            rw [hscaled, show 2 ^ Format.binary64.fracBits + (top53.toNat - 2 ^ 52) = top53.toNat by
                  rw [show Format.binary64.fracBits = 52 by decide]; omega]
            exact hne_t)
          (by
            intro hm0 _
            have hpow : (2 ^ 52 : Nat) * 2 ^ shr = 2 ^ (63 - lz) := by
              rw [← Nat.pow_add, show 52 + shr = 63 - lz by omega]
            have hge : ((2 ^ 52 : Nat) : Rat) ≤ (k.toNat : Rat) / ((2 ^ shr : Nat) : Rat) := by
              rw [rat_le_div_iff (Rat.natCast_pos.mpr (Nat.two_pow_pos shr)), ← Rat.natCast_mul, hpow]
              exact_mod_cast hclz.2.1
            rw [hscaled, show Format.binary64.fracBits = 52 by decide]; grind)
        rw [hq_sign] at hrb; rw [hrb]
        have hdec := ufp64ToDouble_normal_lt61 hsm.1 rfl (by omega)
          (by rw [hsm.2.2, hshl_nat, h261]; exact Nat.mul_lt_mul_of_pos_right (by omega) (by decide))
        rw [hsm.2.1, hsm.2.2, hshl_nat, Nat.mul_div_cancel _ (by decide : 0 < 256)] at hdec
        apply decode_injective (f := Format.binary64)
        have hv_out : (Value.finite neg be (top53.toNat - 2 ^ 52) : Value Format.binary64).Valid :=
          ⟨by omega, by rw [show Format.binary64.fracBits = 52 by decide]; omega⟩
        rw [hdec, decode_encode hv_out]

theorem ufp64FromInt64_valid (k : BitVec 64) : (ufp64FromInt64 k).Valid := by
  unfold ufp64FromInt64
  by_cases h0 : (k == 0#64) = true
  · simp only [h0, ite_true]; exact (ufp64_valid_of_zero (neg := false)).1
  · simp only [h0, Bool.false_eq_true, ite_false]; exact ufp64FromUint64_valid _ _

theorem ufp64FromInt64_correct {P : Policy} (hP : StdPolicy P) (k : BitVec 64) :
    bitsEq (ufp64ToDouble (ufp64FromInt64 k)) (Spec.ofInt P Format.binary64 .nearestEven k.toInt).1 := by
  unfold ufp64FromInt64
  by_cases h0 : (k == 0#64) = true
  · simp only [h0, ite_true]
    have hk0 : k.toInt = 0 := by
      have : k = 0#64 := BitVec.eq_of_toNat_eq (by simpa [BitVec.toNat_eq] using h0)
      subst this; rfl
    unfold Spec.ofInt; rw [stdPolicy_finite_fst hP _ false, hk0, show ((0 : Int) : Rat) = 0 from rfl, ite_eq_left rfl]
    change bitsEq (ufp64ToDouble ⟨if false then -kUfp64One else kUfp64One, .negInf⟩) _
    rw [ufp64ToDouble_negInf (ufp64_valid_of_zero (neg := false)).1 rfl,
        (ufp64_valid_of_zero (neg := false)).2]
    exact bitsEq_refl _
  · simp only [h0, Bool.false_eq_true, ite_false]
    let neg := decide (k.toInt < 0)
    let mag := if neg then 0#64 - k else k
    have hq_eq : (if neg then -(mag.toNat : Rat) else (mag.toNat : Rat)) = (k.toInt : Rat) := by
      dsimp [mag]; cases hneg : neg
      · simp only [Bool.false_eq_true, ite_false]
        have hge : 0 ≤ k.toInt := by
          by_cases h : k.toInt < 0
          · exfalso; have : neg = true := decide_eq_true h; rw [hneg] at this; cases this
          · omega
        have hk_eq := BitVec.toInt_eq_toNat_cond k
        have h264 : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
        by_cases hc : 2 * k.toNat < 2 ^ 64
        · simp [hc] at hk_eq; rw [hk_eq, Rat.intCast_natCast]
        · simp [hc] at hk_eq; have := k.isLt; omega
      · simp only [ite_true]
        have hlt : k.toInt < 0 := by
          by_cases h : k.toInt < 0
          · exact h
          · exfalso; have : neg = false := decide_eq_false h; rw [hneg] at this; cases this
        have hk_eq := BitVec.toInt_eq_toNat_cond k
        have h264 : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
        change -(((-k).toNat : Nat) : Rat) = (k.toInt : Rat)
        rw [BitVec.toNat_neg]
        by_cases hc : 2 * k.toNat < 2 ^ 64
        · simp [hc] at hk_eq; omega
        · simp [hc] at hk_eq; have := k.isLt
          rw [Nat.mod_eq_of_lt (by omega)]
          have hi : (k.toInt : Int) = -((2 ^ 64 - k.toNat : Nat) : Int) := by omega
          rw [hi, Rat.intCast_neg, Rat.intCast_natCast]
    have h := ufp64FromUint64_correct hP mag neg
    rw [hq_eq] at h
    unfold Spec.ofInt; rw [stdPolicy_finite_fst hP (k.toInt : Rat) false]
    rw [stdPolicy_finite_fst hP (k.toInt : Rat) neg] at h
    have hk_nz : (k.toInt : Rat) ≠ 0 := by
      intro hz; have hki : k.toInt = 0 := by exact_mod_cast hz
      apply h0; apply Bool.eq_iff_iff.mpr; simp only [beq_iff_eq, BitVec.toNat_eq, iff_true]
      change k.toNat = 0
      have hk_eq := BitVec.toInt_eq_toNat_cond k; have := k.isLt
      by_cases hc : 2 * k.toNat < 2 ^ 64
      · simp [hc] at hk_eq; omega
      · simp [hc] at hk_eq; omega
    dsimp only [mag, neg] at h
    simpa [hk_nz] using h

/-! ## `float` -> `Ufp64` correctness -/

private theorem f32_decode_fields (x : F32Bits) :
    (decode (f := Format.binary32) x).sign = fp32Sign x ∧
    (decode (f := Format.binary32) x =
      if fp32ExpField x = 0xFF then
        if fp32FracField x ≠ 0 then Value.nan (fp32Sign x) (fp32FracField x)
        else Value.inf (fp32Sign x)
      else Value.finite (fp32Sign x) (fp32ExpField x) (fp32FracField x)) := by
  have hs : Bits.sign (f := Format.binary32) x = fp32Sign x := by
    unfold Bits.sign fp32Sign
    change (x.toNat / 2 ^ 31 % 2 == 1) = x.msb
    rw [BitVec.msb_eq_getLsbD_last]
    change _ = x.getLsbD 31
    rw [BitVec.getLsbD]
    simp only [Nat.testBit_eq_decide_div_mod_eq]
    apply Bool.eq_iff_iff.mpr; simp
  have he : Bits.bexp (f := Format.binary32) x = fp32ExpField x := by
    unfold Bits.bexp fp32ExpField
    change x.toNat / 2 ^ 23 % 2 ^ 8 = (x.extractLsb' 23 8).toNat
    rw [BitVec.extractLsb'_toNat, Nat.shiftRight_eq_div_pow]
  have hf : Bits.frac (f := Format.binary32) x = fp32FracField x := by
    unfold Bits.frac fp32FracField
    change x.toNat % 2 ^ 23 = (x.extractLsb' 0 23).toNat
    rw [BitVec.extractLsb'_toNat, Nat.shiftRight_zero]
  have hmax : Format.binary32.maxBExp = 0xFF := by decide
  have hdec : decode (f := Format.binary32) x =
      if fp32ExpField x = 0xFF then
        if fp32FracField x ≠ 0 then Value.nan (fp32Sign x) (fp32FracField x)
        else Value.inf (fp32Sign x)
      else Value.finite (fp32Sign x) (fp32ExpField x) (fp32FracField x) := by
    rw [decode_eq_decodeFields]; unfold decodeFields
    rw [hs, he, hf, hmax]
    by_cases h1 : fp32ExpField x = 0xFF
    · simp only [h1, ite_true]
      by_cases h2 : fp32FracField x = 0 <;> simp [h2]
    · simp [h1]
  refine ⟨by rw [hdec]; by_cases h1 : fp32ExpField x = 0xFF
             · simp only [h1, ite_true]
               by_cases h2 : fp32FracField x ≠ 0 <;> simp [h2, Value.sign]
             · simp [h1, Value.sign], hdec⟩

theorem ufp64FromFloat_valid (x : F32Bits) : (ufp64FromFloat x).Valid := by
  unfold ufp64FromFloat
  generalize hneg_eq : fp32Sign x = neg
  generalize hraw_eq : fp32ExpField x = rawExp
  generalize hfrac_eq : fp32FracField x = frac
  have hfrac_lt : frac < 2 ^ 23 := by rw [← hfrac_eq]; exact BitVec.isLt _
  have hraw_lt : rawExp < 256 := by rw [← hraw_eq]; exact BitVec.isLt _
  by_cases hff : (rawExp == 0xFF) = true
  · dsimp only; rw [ite_eq_left hff]; dsimp only
    by_cases hfz : (frac != 0) = true
    · rw [ite_eq_left hfz]; unfold Ufp64.Valid; trivial
    · rw [ite_eq_right hfz]
      have hmag_v : BitVec.ofNat 64 (frac ||| 0x00800000) <<< 37 = kUfp64One := by
        have hfz0 : frac = 0 := by simpa using hfz
        rw [hfz0]; decide
      rw [hmag_v, show (if neg then 0#64 - kUfp64One else kUfp64One) =
            (if neg then -kUfp64One else kUfp64One) by cases neg <;> simp]
      exact (ufp64_valid_of_inf (neg := neg)).1
  · dsimp only; rw [ite_eq_right hff]
    have hraw_lt255 : rawExp < 255 := by
      have : rawExp ≠ 255 := fun h => hff (by simp [h])
      omega
    by_cases hr0 : (rawExp == 0) = true
    · rw [ite_eq_left hr0]
      by_cases hfz : (frac == 0) = true
      · rw [ite_eq_left hfz]; dsimp only
        have hmag_v : (BitVec.ofNat 64 0x00800000 <<< 37) = kUfp64One := by decide
        rw [hmag_v, show (if neg then 0#64 - kUfp64One else kUfp64One) =
              (if neg then -kUfp64One else kUfp64One) by cases neg <;> simp]
        exact (ufp64_valid_of_zero (neg := neg)).1
      · rw [ite_eq_right hfz]; dsimp only
        let fb := BitVec.ofNat 32 frac
        have hfb_nat : fb.toNat = frac := by
          dsimp [fb]; rw [BitVec.toNat_ofNat]
          exact Nat.mod_eq_of_lt (Nat.lt_trans hfrac_lt (by decide))
        have hfb_ne : fb ≠ 0#32 := fun h => hfz (by
          have : frac = 0 := by rw [← hfb_nat, h]; rfl
          simp [this])
        have hclz := clz32_spec fb hfb_ne
        let lz := clz32 fb
        have hlz_bounds : 9 ≤ lz ∧ lz ≤ 31 := by
          have hhi_p : 2 ^ (31 - lz) < 2 ^ 23 := Nat.lt_of_le_of_lt (hfb_nat ▸ hclz.2.1) hfrac_lt
          have h1 : 31 - lz < 23 := by
            by_cases h : 31 - lz < 23
            · exact h
            · exfalso
              have := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 23 ≤ 31 - lz)
              omega
          exact ⟨by omega, hclz.1⟩
        let mag := BitVec.ofNat 64 frac <<< (29 + lz)
        have hmag_nat : mag.toNat = frac * 2 ^ (29 + lz) := by
          dsimp [mag]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_ofNat]
          rw [Nat.mod_eq_of_lt (Nat.lt_trans hfrac_lt (by decide))]
          have hlt : frac * 2 ^ (29 + lz) < 2 ^ 61 := by
            calc frac * 2 ^ (29 + lz)
                < 2 ^ (32 - lz) * 2 ^ (29 + lz) :=
                  Nat.mul_lt_mul_of_pos_right (hfb_nat ▸ hclz.2.2) (Nat.two_pow_pos _)
              _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
          exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide) (by decide)))
        have hmag_lo : 2 ^ 60 ≤ mag.toNat := by
          rw [hmag_nat]
          calc 2 ^ 60 = 2 ^ (31 - lz) * 2 ^ (29 + lz) := by rw [← Nat.pow_add]; congr 1; omega
            _ ≤ frac * 2 ^ (29 + lz) := Nat.mul_le_mul_right _ (hfb_nat ▸ hclz.2.1)
        have hmag_hi : mag.toNat < 2 ^ 61 := by
          rw [hmag_nat]
          calc frac * 2 ^ (29 + lz)
              < 2 ^ (32 - lz) * 2 ^ (29 + lz) :=
                Nat.mul_lt_mul_of_pos_right (hfb_nat ▸ hclz.2.2) (Nat.two_pow_pos _)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
        rw [show (if neg then 0#64 - mag else mag) = (if neg then -mag else mag) by cases neg <;> simp]
        change Ufp64.Valid ⟨if neg then -mag else mag, .finite (-118 - (lz : Int))⟩
        exact (signed_mk_valid hmag_lo (Nat.le_of_lt hmag_hi)
          (by rw [hmag_nat]; exact pow2_mod256_zero (by change 8 ≤ 29 + lz; omega) _)
          (by change -1075 ≤ -118 - (lz : Int); omega) (by change -118 - (lz : Int) ≤ 1023; omega)
          (fun _ => hmag_hi) (by intro h; change -118 - (lz : Int) < -1022 at h; omega)).1
    · rw [ite_eq_right hr0]; dsimp only
      have hr_pos : 1 ≤ rawExp := by
        have : rawExp ≠ 0 := fun h => hr0 (by simp [h])
        omega
      let sig := frac ||| 0x00800000
      have hsig_eq : sig = 2 ^ 23 + frac := by
        dsimp [sig]
        rw [show (0x00800000 : Nat) = 1 * 2 ^ 23 by decide, Nat.or_comm]
        exact nat_or_pow2_add hfrac_lt
      let mag := BitVec.ofNat 64 sig <<< 37
      have h23_add_lt : 2 ^ 23 + frac < 2 ^ 24 := by
        have h24 : 2 ^ 24 = 2 ^ 23 + 2 ^ 23 := by decide
        omega
      have hmag_nat : mag.toNat = (2 ^ 23 + frac) * 2 ^ 37 := by
        dsimp [mag]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_ofNat, hsig_eq]
        have hmod : (2 ^ 23 + frac) % 2 ^ 64 = 2 ^ 23 + frac :=
          Nat.mod_eq_of_lt (Nat.lt_trans h23_add_lt (by decide))
        rw [hmod]
        have hlt : (2 ^ 23 + frac) * 2 ^ 37 < 2 ^ 61 := by
          calc (2 ^ 23 + frac) * 2 ^ 37 < 2 ^ 24 * 2 ^ 37 := Nat.mul_lt_mul_of_pos_right h23_add_lt (by decide)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]
        exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide : 1 < 2) (by decide : 61 < 64)))
      have hmag_lo : 2 ^ 60 ≤ mag.toNat := by
        rw [hmag_nat]
        calc 2 ^ 60 = 2 ^ 23 * 2 ^ 37 := by rw [← Nat.pow_add]
          _ ≤ (2 ^ 23 + frac) * 2 ^ 37 := Nat.mul_le_mul_right _ (by omega)
      have hmag_hi : mag.toNat < 2 ^ 61 := by
        rw [hmag_nat]
        calc (2 ^ 23 + frac) * 2 ^ 37 < 2 ^ 24 * 2 ^ 37 := Nat.mul_lt_mul_of_pos_right h23_add_lt (by decide)
          _ = 2 ^ 61 := by rw [← Nat.pow_add]
      rw [show (if neg then 0#64 - mag else mag) = (if neg then -mag else mag) by cases neg <;> simp]
      exact (signed_mk_valid hmag_lo (Nat.le_of_lt hmag_hi)
        (by rw [hmag_nat]; exact pow2_mod256_zero (by decide) _)
        (by omega) (by omega) (fun _ => hmag_hi) (by intro h; omega)).1

theorem ufp64FromFloat_correct {P : Policy} (hP : StdPolicy P) (hP32 : StdF32Policy P) (x : F32Bits) :
    bitsEq (ufp64ToDouble (ufp64FromFloat x))
      (Spec.convert P .nearestEven Format.binary32 Format.binary64 x).1 := by
  have hdec := (f32_decode_fields x).2
  have hv := ufp64FromFloat_valid x
  let neg := fp32Sign x
  let rawExp := fp32ExpField x
  let frac := fp32FracField x
  have hraw_lt : rawExp < 256 := BitVec.isLt _
  have hfrac_lt : frac < 2 ^ 23 := BitVec.isLt _
  have hsub_eq : ∀ mag : BitVec 64, (if neg then 0#64 - mag else mag) = (if neg then -mag else mag) :=
    fun mag => by cases neg <;> simp
  have hsr : ∀ b : Bool, Value.signRat b = if b then -1 else 1 := fun b => by cases b <;> rfl
  unfold ufp64FromFloat Spec.convert Policy.unpack1
  rw [hP32.no_convert_hook_f32_f64, hP32.no_flush_in_f32]
  dsimp only
  by_cases hff : rawExp = 0xFF
  · have hff_b : (fp32ExpField x == 0xFF) = true := by simp [show fp32ExpField x = rawExp from rfl, hff]
    simp only [hff_b, ite_true]
    rw [hdec, ite_eq_left hff]
    by_cases hfz : frac = 0
    · have hfz_b : (fp32FracField x != 0) = false := by simp [show fp32FracField x = frac from rfl, hfz]
      simp only [hfz_b, Bool.false_eq_true, ite_false]
      rw [show (if fp32FracField x ≠ 0 then Value.nan (fp32Sign x) (fp32FracField x)
                 else Value.inf (fp32Sign x)) = Value.inf neg from
            ite_eq_right (by simpa [show fp32FracField x = frac from rfl] using hfz)]
      have hmag_v : BitVec.ofNat 64 (frac ||| 0x00800000) <<< 37 = kUfp64One := by
        rw [hfz]; decide
      rw [hmag_v, hsub_eq, ufp64ToDouble_posInf (ufp64_valid_of_inf (neg := neg)).1 rfl,
          (ufp64_valid_of_inf (neg := neg)).2]
      exact Or.inr rfl
    · have hfz_b : (fp32FracField x != 0) = true := by simp [show fp32FracField x = frac from rfl, hfz]
      simp only [hfz_b, ite_true]
      rw [show (if fp32FracField x ≠ 0 then Value.nan (fp32Sign x) (fp32FracField x)
                 else Value.inf (fp32Sign x)) = Value.nan neg frac from
            ite_eq_left (by simpa [show fp32FracField x = frac from rfl] using hfz)]
      rw [ufp64ToDouble_nan rfl]
      exact Or.inl ⟨decode_b64QNaN_isNaN, hP32.nan_convert_f32_f64_isNaN x (by
        unfold Bits.isNaN; rw [hdec, ite_eq_left hff, ite_eq_left hfz]; rfl)⟩
  · have hff_b : (fp32ExpField x == 0xFF) = false := by simp [show fp32ExpField x = rawExp from rfl, hff]
    simp only [hff_b, Bool.false_eq_true, ite_false]
    rw [hdec, ite_eq_right hff, stdPolicy_finite_fst hP]
    by_cases hr0 : rawExp = 0
    · have hr0_b : (fp32ExpField x == 0) = true := by simp [show fp32ExpField x = rawExp from rfl, hr0]
      simp only [hr0_b, ite_true]
      by_cases hfz : frac = 0
      · have hfz_b : (fp32FracField x == 0) = true := by simp [show fp32FracField x = frac from rfl, hfz]
        simp only [hfz_b, ite_true]
        have hmag_v : BitVec.ofNat 64 0x00800000 <<< 37 = kUfp64One := by decide
        rw [hmag_v, hsub_eq, ufp64ToDouble_negInf (ufp64_valid_of_zero (neg := neg)).1 rfl,
            (ufp64_valid_of_zero (neg := neg)).2]
        have hz_rat : (Value.finite neg rawExp frac : Value Format.binary32).rat = 0 := by
          simp [Value.rat, Value.toRat?, Value.sig, hr0, hfz]
        rw [hz_rat, ite_eq_left rfl]; exact Or.inr rfl
      · have hfz_b : (fp32FracField x == 0) = false := by simp [show fp32FracField x = frac from rfl, hfz]
        simp only [hfz_b, Bool.false_eq_true, ite_false]
        let fb := BitVec.ofNat 32 frac
        have hfb_nat : fb.toNat = frac := by
          dsimp [fb]; rw [BitVec.toNat_ofNat]
          exact Nat.mod_eq_of_lt (Nat.lt_trans hfrac_lt (by decide))
        have hfb_ne : fb ≠ 0#32 := fun h => hfz (by rw [← hfb_nat, h]; rfl)
        have hclz := clz32_spec fb hfb_ne
        let lz := clz32 fb
        have hlz_bounds : 9 ≤ lz ∧ lz ≤ 31 := by
          have hhi_p : 2 ^ (31 - lz) < 2 ^ 23 := Nat.lt_of_le_of_lt (hfb_nat ▸ hclz.2.1) hfrac_lt
          have h1 : 31 - lz < 23 := by
            by_cases h : 31 - lz < 23
            · exact h
            · exfalso; have := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 23 ≤ 31 - lz); omega
          exact ⟨by omega, hclz.1⟩
        let mag := BitVec.ofNat 64 frac <<< (29 + lz)
        have hmag_nat : mag.toNat = frac * 2 ^ (29 + lz) := by
          dsimp [mag]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_ofNat]
          rw [Nat.mod_eq_of_lt (Nat.lt_trans hfrac_lt (by decide))]
          have hlt : frac * 2 ^ (29 + lz) < 2 ^ 61 := by
            calc frac * 2 ^ (29 + lz)
                < 2 ^ (32 - lz) * 2 ^ (29 + lz) :=
                  Nat.mul_lt_mul_of_pos_right (hfb_nat ▸ hclz.2.2) (Nat.two_pow_pos _)
              _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
          exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide) (by decide)))
        have hmag_lo : 2 ^ 60 ≤ mag.toNat := by
          rw [hmag_nat]
          calc 2 ^ 60 = 2 ^ (31 - lz) * 2 ^ (29 + lz) := by rw [← Nat.pow_add]; congr 1; omega
            _ ≤ frac * 2 ^ (29 + lz) := Nat.mul_le_mul_right _ (hfb_nat ▸ hclz.2.1)
        have hmag_hi : mag.toNat < 2 ^ 61 := by
          rw [hmag_nat]
          calc frac * 2 ^ (29 + lz)
              < 2 ^ (32 - lz) * 2 ^ (29 + lz) :=
                Nat.mul_lt_mul_of_pos_right (hfb_nat ▸ hclz.2.2) (Nat.two_pow_pos _)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
        have hsm := signed_mk_valid (mag := mag) (neg := neg) (e := -118 - (lz : Int))
          hmag_lo (Nat.le_of_lt hmag_hi) (by rw [hmag_nat]; exact pow2_mod256_zero (by omega) _)
          (by omega) (by omega) (fun _ => hmag_hi) (by intro h; omega)
        have hv_rat_eq : (Value.finite neg rawExp frac : Value Format.binary32).rat =
            (if neg then -(frac : Rat) else (frac : Rat)) * (2 : Rat) ^ (-149 : Int) := by
          have hsig : (Value.finite neg rawExp frac : Value Format.binary32).sig = frac := by
            simp [Value.sig, hr0]
          have hqe : (Value.finite neg rawExp frac : Value Format.binary32).qexp = -149 := by
            simp [Value.qexp, hr0, Format.binary32, Format.bias, Format.fracBits]
          simp only [Value.rat, Value.toRat?, Option.getD_some, hsr, hsig, hqe]
          cases neg <;> simp [Rat.neg_mul, Rat.one_mul]
        have hrat_out : (decode (f := Format.binary64)
            (ufp64ToDouble ⟨if neg then -mag else mag, .finite (-118 - (lz : Int))⟩)).rat =
            (Value.finite neg rawExp frac : Value Format.binary32).rat := by
          rw [ufp64ToDouble_rat hsm.1 rfl, hv_rat_eq]
          have hm_cast : ((if neg then -mag else mag).toInt : Rat) =
              if neg then -(mag.toNat : Rat) else (mag.toNat : Rat) := by
            have hp : 0 < mag.toNat := Nat.lt_of_lt_of_le (Nat.two_pow_pos 60) hmag_lo
            cases neg
            · simp only [Bool.false_eq_true, ite_false]
              rw [(bv64_pos_toInt_natAbs (Nat.le_of_lt hmag_hi)).1, Rat.intCast_natCast]
            · simp only [ite_true]
              rw [(bv64_neg_toInt_natAbs hp (Nat.le_of_lt hmag_hi)).1, Rat.intCast_neg, Rat.intCast_natCast]
          have hpow : (mag.toNat : Rat) * (2 : Rat) ^ (-118 - (lz : Int) - 60) =
              (frac : Rat) * (2 : Rat) ^ (-149 : Int) := by
            rw [hmag_nat, Rat.natCast_mul, ← two_zpow_nat (29 + lz), Rat.mul_assoc,
                ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
            congr 2; omega
          rw [hm_cast]
          cases neg
          · simp only [Bool.false_eq_true, ite_false, hpow]
          · simp only [ite_true, Rat.neg_mul, hpow]
        have hnz : (Value.finite neg rawExp frac : Value Format.binary32).rat ≠ 0 := by
          rw [hv_rat_eq]
          have hp := Rat.mul_pos (Rat.natCast_pos.mpr (Nat.pos_of_ne_zero hfz)) (two_zpow_pos (-149))
          cases neg
          · exact Rat.ne_of_gt hp
          · simp only [ite_true]; rw [Rat.neg_mul]
            exact Rat.ne_of_lt (rat_neg_lt_zero hp)
        rw [ite_eq_right hnz, hsub_eq]
        exact Or.inr (by rw [← hrat_out]; exact (roundBits_exact_f64 (ufp64ToDouble_finite_isFinite hsm.1 rfl).1 (by rwa [hrat_out])).symm)
    · have hr0_b : (fp32ExpField x == 0) = false := by simp [show fp32ExpField x = rawExp from rfl, hr0]
      simp only [hr0_b, Bool.false_eq_true, ite_false]
      let sig := frac ||| 0x00800000
      have hsig_eq : sig = 2 ^ 23 + frac := by
        dsimp [sig]; rw [show (0x00800000 : Nat) = 1 * 2 ^ 23 by decide, Nat.or_comm]
        exact nat_or_pow2_add hfrac_lt
      let mag := BitVec.ofNat 64 sig <<< 37
      have h23_add_lt : 2 ^ 23 + frac < 2 ^ 24 := by
        have h24 : 2 ^ 24 = 2 ^ 23 + 2 ^ 23 := by decide
        omega
      have hmag_nat : mag.toNat = (2 ^ 23 + frac) * 2 ^ 37 := by
        dsimp [mag]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_ofNat, hsig_eq]
        have hmod : (2 ^ 23 + frac) % 2 ^ 64 = 2 ^ 23 + frac :=
          Nat.mod_eq_of_lt (Nat.lt_trans h23_add_lt (by decide))
        rw [hmod]
        have hlt : (2 ^ 23 + frac) * 2 ^ 37 < 2 ^ 61 := by
          calc (2 ^ 23 + frac) * 2 ^ 37 < 2 ^ 24 * 2 ^ 37 := Nat.mul_lt_mul_of_pos_right h23_add_lt (by decide)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]
        exact Nat.mod_eq_of_lt (Nat.lt_trans hlt (Nat.pow_lt_pow_right (by decide : 1 < 2) (by decide : 61 < 64)))
      have hmag_lo : 2 ^ 60 ≤ mag.toNat := by
        rw [hmag_nat]
        calc 2 ^ 60 = 2 ^ 23 * 2 ^ 37 := by rw [← Nat.pow_add]
          _ ≤ (2 ^ 23 + frac) * 2 ^ 37 := Nat.mul_le_mul_right _ (by omega)
      have hmag_hi : mag.toNat < 2 ^ 61 := by
        rw [hmag_nat]
        calc (2 ^ 23 + frac) * 2 ^ 37 < 2 ^ 24 * 2 ^ 37 := Nat.mul_lt_mul_of_pos_right h23_add_lt (by decide)
          _ = 2 ^ 61 := by rw [← Nat.pow_add]
      have hsm := signed_mk_valid (mag := mag) (neg := neg) (e := (rawExp : Int) - 127)
        hmag_lo (Nat.le_of_lt hmag_hi) (by rw [hmag_nat]; exact pow2_mod256_zero (by decide) _)
        (by omega) (by omega) (fun _ => hmag_hi) (by intro h; omega)
      have hv_rat_eq : (Value.finite neg rawExp frac : Value Format.binary32).rat =
          (if neg then -((2 ^ 23 + frac : Nat) : Rat) else ((2 ^ 23 + frac : Nat) : Rat)) *
          (2 : Rat) ^ ((rawExp : Int) - 150) := by
        have hsig_v : (Value.finite neg rawExp frac : Value Format.binary32).sig = 2 ^ 23 + frac := by
          simp [Value.sig, hr0, Format.binary32, Format.fracBits]
        have hqe : (Value.finite neg rawExp frac : Value Format.binary32).qexp = (rawExp : Int) - 150 := by
          simp [Value.qexp, Format.binary32, Format.bias, Format.fracBits]; omega
        simp only [Value.rat, Value.toRat?, Option.getD_some, hsr, hsig_v, hqe]
        cases neg <;> simp [Rat.neg_mul, Rat.one_mul]
      have hrat_out : (decode (f := Format.binary64)
          (ufp64ToDouble ⟨if neg then -mag else mag, .finite ((rawExp : Int) - 127)⟩)).rat =
          (Value.finite neg rawExp frac : Value Format.binary32).rat := by
        rw [ufp64ToDouble_rat hsm.1 rfl, hv_rat_eq]
        have hm_cast : ((if neg then -mag else mag).toInt : Rat) =
            if neg then -(mag.toNat : Rat) else (mag.toNat : Rat) := by
          have hp : 0 < mag.toNat := Nat.lt_of_lt_of_le (Nat.two_pow_pos 60) hmag_lo
          cases neg
          · simp only [Bool.false_eq_true, ite_false]
            rw [(bv64_pos_toInt_natAbs (Nat.le_of_lt hmag_hi)).1, Rat.intCast_natCast]
          · simp only [ite_true]
            rw [(bv64_neg_toInt_natAbs hp (Nat.le_of_lt hmag_hi)).1, Rat.intCast_neg, Rat.intCast_natCast]
        have hpow : (mag.toNat : Rat) * (2 : Rat) ^ ((rawExp : Int) - 127 - 60) =
            ((2 ^ 23 + frac : Nat) : Rat) * (2 : Rat) ^ ((rawExp : Int) - 150) := by
          rw [hmag_nat, Rat.natCast_mul, ← two_zpow_nat 37, Rat.mul_assoc,
              ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
              show ((37 : Nat) : Int) + ((rawExp : Int) - 127 - 60) = (rawExp : Int) - 150 by omega]
        rw [hm_cast]
        cases neg
        · simp only [Bool.false_eq_true, ite_false, hpow]
        · simp only [ite_true, Rat.neg_mul, hpow]
      have hnz : (Value.finite neg rawExp frac : Value Format.binary32).rat ≠ 0 := by
        rw [hv_rat_eq]
        have hp := Rat.mul_pos (Rat.natCast_pos.mpr (by have := Nat.two_pow_pos 23; omega : 0 < 2 ^ 23 + frac))
          (two_zpow_pos ((rawExp : Int) - 150))
        cases neg
        · exact Rat.ne_of_gt hp
        · simp only [ite_true]; rw [Rat.neg_mul]
          exact Rat.ne_of_lt (rat_neg_lt_zero hp)
      rw [ite_eq_right hnz, hsub_eq]
      exact Or.inr (by rw [← hrat_out]; exact (roundBits_exact_f64 (ufp64ToDouble_finite_isFinite hsm.1 rfl).1 (by rwa [hrat_out])).symm)

/-! ## Truncating float -> integer conversions -/

private theorem trunc_bounds {magNorm : BitVec 64} {en : Int}
    (hmn_lo : 2 ^ 62 ≤ magNorm.toNat) (hmn_hi : magNorm.toNat < 2 ^ 63) :
    let effExp : Int := en + 2
    let magQ : Rat := (magNorm.toNat : Rat) * (2 : Rat) ^ (en - 60)
    (2 : Rat) ^ effExp ≤ magQ ∧ magQ < (2 : Rat) ^ (effExp + 1) ∧
    (0 ≤ effExp → effExp ≤ 62 →
      magQ.floor = ((magNorm >>> (62 - effExp).toNat).toNat : Int) ∧
      2 ^ effExp.toNat ≤ (magNorm >>> (62 - effExp).toNat).toNat ∧
      (magNorm >>> (62 - effExp).toNat).toNat < 2 ^ (effExp.toNat + 1)) ∧
    (effExp = 63 →
      magQ.floor = ((magNorm <<< 1).toNat : Int) ∧
      (magNorm <<< 1).toNat < 2 ^ 64) := by
  intro effExp magQ
  have hlo : (2 : Rat) ^ effExp ≤ magQ := by
    have h1 : ((2 ^ 62 : Nat) : Rat) ≤ (magNorm.toNat : Rat) := by exact_mod_cast hmn_lo
    have h2 := rat_mul_le_mul_right h1 (Rat.le_of_lt (two_zpow_pos (en - 60)))
    rwa [← two_zpow_nat 62, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
         show ((62 : Nat) : Int) + (en - 60) = effExp by omega] at h2
  have hhi : magQ < (2 : Rat) ^ (effExp + 1) := by
    have h1 : (magNorm.toNat : Rat) < ((2 ^ 63 : Nat) : Rat) := by exact_mod_cast hmn_hi
    have h2 := rat_mul_lt_mul_right h1 (two_zpow_pos (en - 60))
    rwa [← two_zpow_nat 63, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
         show ((63 : Nat) : Int) + (en - 60) = effExp + 1 by omega] at h2
  refine ⟨hlo, hhi, ?_, ?_⟩
  · intro he0 he62
    let sh := (62 - effExp).toNat
    have hsh_nat : (magNorm >>> sh).toNat = magNorm.toNat / 2 ^ sh := by
      rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
    have hmag_div : magQ = (magNorm.toNat : Rat) / ((2 ^ sh : Nat) : Rat) := by
      dsimp [magQ]
      rw [show en - 60 = -(sh : Int) by omega, two_zpow_neg_nat, Rat.div_def, Rat.one_mul, ← Rat.div_def]
    have hfl : magQ.floor = ((magNorm >>> sh).toNat : Int) := by
      rw [hmag_div, hsh_nat]; exact rat_floor_div_nat (Nat.two_pow_pos sh)
    have hge : 2 ^ effExp.toNat ≤ (magNorm >>> sh).toNat := by
      rw [hsh_nat]
      have hpow : 2 ^ 62 = 2 ^ effExp.toNat * 2 ^ sh := by rw [← Nat.pow_add]; congr 1; omega
      exact (Nat.le_div_iff_mul_le (Nat.two_pow_pos sh)).mpr (hpow ▸ hmn_lo)
    have hlt : (magNorm >>> sh).toNat < 2 ^ (effExp.toNat + 1) := by
      rw [hsh_nat]
      have hpow : 2 ^ 63 = 2 ^ sh * 2 ^ (effExp.toNat + 1) := by rw [← Nat.pow_add]; congr 1; omega
      exact Nat.div_lt_of_lt_mul (hpow ▸ hmn_hi)
    exact ⟨hfl, hge, hlt⟩
  · intro he63
    have hshl_nat : (magNorm <<< 1).toNat = magNorm.toNat * 2 := by
      rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, show 2 ^ 1 = 2 by decide]
      have h264 : 2 ^ 64 = 2 ^ 63 * 2 := by rw [Nat.pow_succ]
      exact Nat.mod_eq_of_lt (by omega)
    have hmag_eq : magQ = (((magNorm <<< 1).toNat : Nat) : Rat) := by
      dsimp [magQ]; rw [hshl_nat, Rat.natCast_mul, show en - 60 = 1 by omega, Rat.zpow_one]; rfl
    have hfl : magQ.floor = ((magNorm <<< 1).toNat : Int) := by
      rw [hmag_eq]
      have h1 := rat_floor_div_nat (m := (magNorm <<< 1).toNat) (d := 1) (by decide)
      have hinv1 : (1 : Rat)⁻¹ = 1 := by
        rw [← Rat.one_mul (1 : Rat)⁻¹, Rat.mul_inv_cancel _ (by decide : (1 : Rat) ≠ 0)]
      rw [show ((1 : Nat) : Rat) = 1 from rfl, Nat.div_one, Rat.div_def, hinv1, Rat.mul_one] at h1
      exact h1
    have hlt : (magNorm <<< 1).toNat < 2 ^ 64 := by
      rw [hshl_nat]; have h264 : 2 ^ 64 = 2 ^ 63 * 2 := by rw [Nat.pow_succ]
      omega
    exact ⟨hfl, hlt⟩

private theorem ufp64_trunc_val_pos {a : Ufp64} {e : Int} (ha : a.Valid) (he : a.exp = .finite e) :
    ∃ s be m en : _,
      decode (f := Format.binary64) (ufp64ToDouble a) = Value.finite s be m ∧
      (normForCmp a).1 = s ∧ (normForCmp a).2.2 = .finite en ∧
      2 ^ 62 ≤ (normForCmp a).2.1.toNat ∧ (normForCmp a).2.1.toNat < 2 ^ 63 ∧
      Spec.truncate Format.binary64 (.finite s be m) =
        if s then -(((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor
        else (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor := by
  have hfin := ufp64ToDouble_finite_isFinite ha he
  have hnfc := normForCmp_spec ha he
  rcases hnfc with ⟨hneg_eq, en, hen, hmn_lo, hmn_hi, hrat_nfc⟩
  cases hd : decode (f := Format.binary64) (ufp64ToDouble a) with
  | inf _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
  | nan _ _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
  | finite s be m =>
    have hs_eq : s = (normForCmp a).1 := by
      have := Ref.decode_sign (f := Format.binary64) (ufp64ToDouble a)
      rw [hd] at this; exact this.trans (hfin.2.2.trans hneg_eq.symm)
    refine ⟨s, be, m, en, rfl, hs_eq.symm, hen, hmn_lo, hmn_hi, ?_⟩
    rw [hd] at hrat_nfc
    unfold Spec.truncate
    change (if s then -(-(Value.finite s be m : Value Format.binary64).rat).floor
            else (Value.finite s be m : Value Format.binary64).rat.floor) = _
    rw [hrat_nfc, ← hs_eq]
    cases s <;> simp [Rat.neg_mul]

private theorem signed_ofNat_neg_eq {w v : Nat} (hv : v < 2 ^ w) :
    (0#w - BitVec.ofNat w v) = BitVec.ofInt w (-(v : Int)) := by
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_sub, BitVec.toNat_ofNat, BitVec.toNat_ofNat, BitVec.toNat_ofInt]
  have h1 : v % 2 ^ w = v := Nat.mod_eq_of_lt hv
  rw [h1]
  by_cases hz : v = 0
  · subst hz; simp
  · rw [Nat.zero_mod]
    have hsub : 2 ^ w - v + 0 = 2 ^ w - v := by omega
    rw [hsub, Nat.mod_eq_of_lt (by omega)]
    rw [show ((-(v : Int)) % ((2 ^ w : Nat) : Int)) = ((2 ^ w : Nat) : Int) - (v : Int) by
          rw [show -(v : Int) = ((2 ^ w : Nat) : Int) - (v : Int) + (-1) * ((2 ^ w : Nat) : Int) by omega,
              Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by omega) (by omega)]]
    omega

private theorem rat_floor_eq_zero_of_lt_one {x : Rat} (hnn : 0 ≤ x) (hlt : x < 1) :
    x.floor = 0 := by
  have h0 : 0 ≤ x.floor := Rat.le_floor_iff.mpr (by simpa [show ((0 : Int) : Rat) = 0 from rfl] using hnn)
  exact Decidable.byContradiction fun hne => by
    have h1 : (1 : Int) ≤ x.floor := by omega
    have h2 : (1 : Rat) ≤ (x.floor : Rat) := by
      have : ((1 : Int) : Rat) ≤ (x.floor : Rat) := Rat.intCast_le_intCast.mpr h1
      simpa [show ((1 : Int) : Rat) = 1 from rfl] using this
    exact Rat.not_le.mpr hlt (Rat.le_trans h2 (Rat.floor_le x))

theorem ufp64ToIntTrunc_correct {a : Ufp64} (ha : a.Valid) :
    ufp64ToIntTrunc a = ieeeToIntSat 32 true (ufp64ToDouble a) := by
  unfold ufp64ToIntTrunc ieeeToIntSat
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]
    simp only [ufp64IsNaN, he, Bool.true_or, ite_true]
    cases hd : decode (f := Format.binary64) b64QNaN with
    | nan _ _ => rfl
    | inf _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | finite _ _ _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
  | negInf =>
    rw [ufp64ToDouble_negInf ha he, decode_b64_zero]
    simp only [ufp64IsNaN, ufp64IsZero, he, Bool.or_true, ite_true, Spec.truncate,
               Value.rat, Value.toRat?, Value.sig, Value.sign, Option.getD_some]
    have hf0 : Rat.floor (0 : Rat) = 0 := by decide
    cases a.m.msb <;> simp [hf0]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he, decode_b64_inf]
    simp [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, ufp64_m_msb_iff]
  | finite e =>
    simp only [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, Bool.false_or]
    rcases ufp64_trunc_val_pos ha he with ⟨s, be, m, en, hd, hs, hen, hmn_lo, hmn_hi, htrunc⟩
    have hmn_ne : (normForCmp a).2.1 ≠ 0#64 := by
      intro h
      have : (normForCmp a).2.1.toNat = 0 := by rw [h]; rfl
      have := Nat.two_pow_pos 62; omega
    have htb := trunc_bounds (en := en) hmn_lo hmn_hi
    rw [hd]; dsimp only; rw [htrunc]
    change (match (normForCmp a).2.2 with | .finite en => _ | _ => _) = _
    rw [hen]; dsimp only
    rw [ite_eq_right (by intro h; exact hmn_ne (by simpa using h))]
    by_cases hneg0 : en + 2 < 0
    · simp only [hneg0, ite_true]
      have hfl0 : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 0 := by
        have hlt1 : ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) < 1 := by
          have hle1 : (2 : Rat) ^ (en + 2 + 1) ≤ (2 : Rat) ^ (0 : Int) :=
            RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
          simp only [Rat.zpow_zero] at hle1; grind
        have hnn : 0 ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) :=
          Rat.le_of_lt (Rat.mul_pos (Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)) (two_zpow_pos _))
        exact rat_floor_eq_zero_of_lt_one hnn hlt1
      rw [hfl0]; cases s <;> decide
    · simp only [hneg0, ite_false]
      by_cases hhi31 : en + 2 ≥ 31
      · simp only [hhi31, ite_true]
        have hge31 : (2 ^ 31 : Int) ≤ (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor := by
          have h1 : ((2 ^ 31 : Nat) : Rat) ≤ (2 : Rat) ^ (en + 2) := by
            rw [← two_zpow_nat 31]; exact RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
          have h2 : (((2 ^ 31 : Int) : Int) : Rat) ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) := by
            have : (((2 ^ 31 : Int) : Int) : Rat) = ((2 ^ 31 : Nat) : Rat) := by decide
            rw [this]; exact Rat.le_trans h1 htb.1
          exact Rat.le_floor_iff.mpr h2
        rw [hs]
        cases s
        · simp only [Bool.false_eq_true, Bool.false_and, ite_false]
          rw [ite_eq_right (by omega), ite_eq_left (by omega)]
        · simp only [Bool.true_and, ite_true]
          by_cases heq_m : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 2 ^ 31
          · rw [heq_m]; split <;> simp
          · have hlt : -(((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor < -(2 ^ 31 : Int) := by omega
            split <;> simp
      · simp only [hhi31, ite_false]
        have hfl_info := htb.2.2.1 (by omega) (by omega)
        let v32 : BitVec 32 := BitVec.ofNat 32 ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat
        have hv_lt : ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat < 2 ^ 31 := by
          have : 2 ^ ((en + 2).toNat + 1) ≤ 2 ^ 31 := Nat.pow_le_pow_right (by decide) (by omega)
          omega
        have hv32_nat : v32.toNat = ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat := by
          dsimp [v32]; rw [BitVec.toNat_ofNat]
          exact Nat.mod_eq_of_lt (Nat.lt_trans hv_lt (by decide))
        rw [hfl_info.1, hs]
        have h231 : (2 ^ 31 : Nat) = 2147483648 := by decide
        cases s
        · simp only [Bool.false_eq_true, ite_false]
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
          exact BitVec.eq_of_toNat_eq (by rw [hv32_nat]; simp only [ite_true, BitVec.toNat_ofInt]; omega)
        · simp only [ite_true]
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
          exact signed_ofNat_neg_eq (Nat.lt_trans hv_lt (by decide))

theorem ufp64ToUintTrunc_correct {a : Ufp64} (ha : a.Valid) :
    ufp64ToUintTrunc a = ieeeToIntSat 32 false (ufp64ToDouble a) := by
  unfold ufp64ToUintTrunc ieeeToIntSat
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]
    simp only [ufp64IsNaN, he, Bool.true_or, ite_true]
    cases hd : decode (f := Format.binary64) b64QNaN with
    | nan _ _ => rfl
    | inf _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | finite _ _ _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
  | negInf =>
    rw [ufp64ToDouble_negInf ha he, decode_b64_zero]
    simp only [ufp64IsNaN, ufp64IsZero, he, Bool.or_true, ite_true, Spec.truncate,
               Value.rat, Value.toRat?, Value.sig, Value.sign, Option.getD_some]
    have hf0 : Rat.floor (0 : Rat) = 0 := by decide
    cases a.m.msb <;> simp [hf0]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he, decode_b64_inf]
    simp [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, ufp64_m_msb_iff]
  | finite e =>
    simp only [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, Bool.false_or]
    rcases ufp64_trunc_val_pos ha he with ⟨s, be, m, en, hd, hs, hen, hmn_lo, hmn_hi, htrunc⟩
    have hmn_nz : ((normForCmp a).2.1 == 0#64) = false := by
      apply Bool.eq_false_iff.mpr; intro h
      have : (normForCmp a).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
      have := Nat.two_pow_pos 62; omega
    have htb := trunc_bounds (en := en) hmn_lo hmn_hi
    rw [hd]; dsimp only; rw [htrunc]
    change (match (normForCmp a).2.2 with | .finite en => _ | _ => _) = _
    rw [hen]; dsimp only
    rw [hmn_nz, hs]; simp only [Bool.false_or]
    cases s
    · simp only [Bool.false_eq_true, ite_false]
      by_cases hneg0 : en + 2 < 0
      · simp only [hneg0, ite_true]
        have hfl0 : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 0 := by
          have hlt1 : ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) < 1 := by
            have hle1 : (2 : Rat) ^ (en + 2 + 1) ≤ (2 : Rat) ^ (0 : Int) :=
              RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
            simp only [Rat.zpow_zero] at hle1; grind
          have hnn : 0 ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) :=
            Rat.le_of_lt (Rat.mul_pos (Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)) (two_zpow_pos _))
          exact rat_floor_eq_zero_of_lt_one hnn hlt1
        rw [hfl0]; decide
      · simp only [hneg0, ite_false]
        by_cases hhi32 : en + 2 ≥ 32
        · simp only [hhi32, ite_true]
          have hge32 : (2 ^ 32 : Int) ≤ (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor := by
            have h1 : ((2 ^ 32 : Nat) : Rat) ≤ (2 : Rat) ^ (en + 2) := by
              rw [← two_zpow_nat 32]; exact RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
            have h2 : (((2 ^ 32 : Int) : Int) : Rat) ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) := by
              have : (((2 ^ 32 : Int) : Int) : Rat) = ((2 ^ 32 : Nat) : Rat) := by decide
              rw [this]; exact Rat.le_trans h1 htb.1
            exact Rat.le_floor_iff.mpr h2
          simp only [show ¬ ((((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor < 0) by omega,
                     show (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor > (2 ^ 32 : Int) - 1 by omega,
                     ite_false, ite_true]
        · simp only [hhi32, ite_false]
          have hfl_info := htb.2.2.1 (by omega) (by omega)
          have hv_lt : ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat < 2 ^ 32 := by
            have : 2 ^ ((en + 2).toNat + 1) ≤ 2 ^ 32 := Nat.pow_le_pow_right (by decide) (by omega)
            omega
          rw [hfl_info.1]
          simp only [show ¬ ((((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat : Int) < 0) by omega,
                     show ¬ ((((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat : Int) > (2 ^ 32 : Int) - 1) by omega,
                     ite_false, Int.toNat_natCast]
    · simp only [ite_true]
      have hfl_nn : 0 ≤ (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor :=
        Rat.le_floor_iff.mpr (by
          rw [show ((0 : Int) : Rat) = 0 from rfl]
          exact Rat.le_of_lt (Rat.mul_pos (Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)) (two_zpow_pos _)))
      by_cases hneg : -(((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor < 0
      · simp only [Bool.false_eq_true, ite_false]; rw [ite_eq_left hneg]
      · have h0 : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 0 := by omega
        rw [h0]; decide

theorem ufp64ToInt64Trunc_correct {a : Ufp64} (ha : a.Valid) :
    ufp64ToInt64Trunc a = ieeeToIntSat 64 true (ufp64ToDouble a) := by
  unfold ufp64ToInt64Trunc ieeeToIntSat
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]
    simp only [ufp64IsNaN, he, Bool.true_or, ite_true]
    cases hd : decode (f := Format.binary64) b64QNaN with
    | nan _ _ => rfl
    | inf _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | finite _ _ _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
  | negInf =>
    rw [ufp64ToDouble_negInf ha he, decode_b64_zero]
    simp only [ufp64IsNaN, ufp64IsZero, he, Bool.or_true, ite_true, Spec.truncate,
               Value.rat, Value.toRat?, Value.sig, Value.sign, Option.getD_some]
    have hf0 : Rat.floor (0 : Rat) = 0 := by decide
    cases a.m.msb <;> simp [hf0]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he, decode_b64_inf]
    simp [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, ufp64_m_msb_iff]
  | finite e =>
    simp only [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, Bool.false_or]
    rcases ufp64_trunc_val_pos ha he with ⟨s, be, m, en, hd, hs, hen, hmn_lo, hmn_hi, htrunc⟩
    have hmn_ne : (normForCmp a).2.1 ≠ 0#64 := by
      intro h
      have : (normForCmp a).2.1.toNat = 0 := by rw [h]; rfl
      have := Nat.two_pow_pos 62; omega
    have htb := trunc_bounds (en := en) hmn_lo hmn_hi
    rw [hd]; dsimp only; rw [htrunc]
    change (match (normForCmp a).2.2 with | .finite en => _ | _ => _) = _
    rw [hen]; dsimp only
    rw [ite_eq_right (by intro h; exact hmn_ne (by simpa using h))]
    by_cases hneg0 : en + 2 < 0
    · simp only [hneg0, ite_true]
      have hfl0 : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 0 := by
        have hlt1 : ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) < 1 := by
          have hle1 : (2 : Rat) ^ (en + 2 + 1) ≤ (2 : Rat) ^ (0 : Int) :=
            RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
          simp only [Rat.zpow_zero] at hle1; grind
        have hnn : 0 ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) :=
          Rat.le_of_lt (Rat.mul_pos (Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)) (two_zpow_pos _))
        exact rat_floor_eq_zero_of_lt_one hnn hlt1
      rw [hfl0]; cases s <;> decide
    · simp only [hneg0, ite_false]
      by_cases hhi63 : en + 2 ≥ 63
      · simp only [hhi63, ite_true]
        have hge63 : (2 ^ 63 : Int) ≤ (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor := by
          have h1 : ((2 ^ 63 : Nat) : Rat) ≤ (2 : Rat) ^ (en + 2) := by
            rw [← two_zpow_nat 63]; exact RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
          have h2 : (((2 ^ 63 : Int) : Int) : Rat) ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) := by
            rw [show (((2 ^ 63 : Int) : Int) : Rat) = ((2 ^ 63 : Nat) : Rat) by
                  rw [show (2 ^ 63 : Int) = ((2 ^ 63 : Nat) : Int) by rw [Int.natCast_pow]; rfl, Rat.intCast_natCast]]
            exact Rat.le_trans h1 htb.1
          exact Rat.le_floor_iff.mpr h2
        rw [hs]
        cases s
        · simp only [Bool.false_eq_true, Bool.false_and, ite_false]
          rw [ite_eq_right (by omega), ite_eq_left (by omega)]
        · simp only [Bool.true_and, ite_true]
          by_cases heq_m : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 2 ^ 63
          · rw [heq_m]; split <;> simp
          · have hlt : -(((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor < -(2 ^ 63 : Int) := by omega
            split <;> simp
      · simp only [hhi63, ite_false]
        have hfl_info := htb.2.2.1 (by omega) (by omega)
        have hv_lt : ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat < 2 ^ 63 := by
          have : 2 ^ ((en + 2).toNat + 1) ≤ 2 ^ 63 := Nat.pow_le_pow_right (by decide) (by omega)
          omega
        rw [hfl_info.1, hs]
        have h263_lt : 2 ^ 63 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
        cases s
        · simp only [Bool.false_eq_true, ite_false]
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
          exact BitVec.eq_of_toNat_eq (by
            simp only [ite_true, BitVec.toNat_ofInt]
            rw [Int.emod_eq_of_lt (by omega) (by omega), Int.toNat_natCast])
        · simp only [ite_true]
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
          have := signed_ofNat_neg_eq (w := 64) (v := ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat) (Nat.lt_trans hv_lt h263_lt)
          rwa [BitVec.ofNat_toNat] at this

theorem ufp64ToUint64Trunc_correct {a : Ufp64} (ha : a.Valid) :
    ufp64ToUint64Trunc a = ieeeToIntSat 64 false (ufp64ToDouble a) := by
  unfold ufp64ToUint64Trunc ieeeToIntSat
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]
    simp only [ufp64IsNaN, he, Bool.true_or, ite_true]
    cases hd : decode (f := Format.binary64) b64QNaN with
    | nan _ _ => rfl
    | inf _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | finite _ _ _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
  | negInf =>
    rw [ufp64ToDouble_negInf ha he, decode_b64_zero]
    simp only [ufp64IsNaN, ufp64IsZero, he, Bool.or_true, ite_true, Spec.truncate,
               Value.rat, Value.toRat?, Value.sig, Value.sign, Option.getD_some]
    have hf0 : Rat.floor (0 : Rat) = 0 := by decide
    cases a.m.msb <;> simp [hf0]
  | posInf =>
    rw [ufp64ToDouble_posInf ha he, decode_b64_inf]
    simp [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, ufp64_m_msb_iff]
  | finite e =>
    simp only [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, Bool.false_or]
    rcases ufp64_trunc_val_pos ha he with ⟨s, be, m, en, hd, hs, hen, hmn_lo, hmn_hi, htrunc⟩
    have hmn_nz : ((normForCmp a).2.1 == 0#64) = false := by
      apply Bool.eq_false_iff.mpr; intro h
      have : (normForCmp a).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
      have := Nat.two_pow_pos 62; omega
    have htb := trunc_bounds (en := en) hmn_lo hmn_hi
    rw [hd]; dsimp only; rw [htrunc]
    change (match (normForCmp a).2.2 with | .finite en => _ | _ => _) = _
    rw [hen]; dsimp only
    rw [hmn_nz, hs]; simp only [Bool.false_or]
    cases s
    · simp only [Bool.false_eq_true, ite_false]
      by_cases hneg0 : en + 2 < 0
      · simp only [hneg0, ite_true]
        have hfl0 : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 0 := by
          have hlt1 : ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) < 1 := by
            have hle1 : (2 : Rat) ^ (en + 2 + 1) ≤ (2 : Rat) ^ (0 : Int) :=
              RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
            simp only [Rat.zpow_zero] at hle1; grind
          have hnn : 0 ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) :=
            Rat.le_of_lt (Rat.mul_pos (Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)) (two_zpow_pos _))
          exact rat_floor_eq_zero_of_lt_one hnn hlt1
        rw [hfl0]; decide
      · simp only [hneg0, ite_false]
        by_cases hhi64 : en + 2 ≥ 64
        · simp only [hhi64, ite_true]
          have hge64 : (2 ^ 64 : Int) ≤ (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor := by
            have h1 : ((2 ^ 64 : Nat) : Rat) ≤ (2 : Rat) ^ (en + 2) := by
              rw [← two_zpow_nat 64]; exact RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
            have h2 : (((2 ^ 64 : Int) : Int) : Rat) ≤ ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) := by
              rw [show (((2 ^ 64 : Int) : Int) : Rat) = ((2 ^ 64 : Nat) : Rat) by
                    rw [show (2 ^ 64 : Int) = ((2 ^ 64 : Nat) : Int) by rw [Int.natCast_pow]; rfl, Rat.intCast_natCast]]
              exact Rat.le_trans h1 htb.1
            exact Rat.le_floor_iff.mpr h2
          simp only [show ¬ ((((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor < 0) by omega,
                     show (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor > (2 ^ 64 : Int) - 1 by omega,
                     ite_false, ite_true]
        · simp only [hhi64, ite_false]
          by_cases he63 : en + 2 = 63
          · simp only [he63]
            have hinfo := htb.2.2.2 he63
            rw [hinfo.1]
            simp only [show ¬ ((((normForCmp a).2.1 <<< 1).toNat : Int) < 0) by omega,
                       show ¬ ((((normForCmp a).2.1 <<< 1).toNat : Int) > (2 ^ 64 : Int) - 1) by omega,
                       ite_false, Int.toNat_natCast, BitVec.ofNat_toNat]
            rfl
          · have he63_ne : (en + 2 == 63) = false := by
              apply Bool.eq_false_iff.mpr; intro h; exact he63 (by simpa using h)
            simp only [he63_ne, Bool.false_eq_true, ite_false]
            have hfl_info := htb.2.2.1 (by omega) (by omega)
            have hv_lt : ((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat < 2 ^ 64 := by
              have : 2 ^ ((en + 2).toNat + 1) ≤ 2 ^ 64 := Nat.pow_le_pow_right (by decide) (by omega)
              omega
            rw [hfl_info.1]
            simp only [show ¬ ((((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat : Int) < 0) by omega,
                       show ¬ ((((normForCmp a).2.1 >>> (62 - (en + 2)).toNat).toNat : Int) > (2 ^ 64 : Int) - 1) by omega,
                       ite_false, Int.toNat_natCast, BitVec.ofNat_toNat]
            rfl
    · simp only [ite_true]
      have hfl_nn : 0 ≤ (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor :=
        Rat.le_floor_iff.mpr (by
          rw [show ((0 : Int) : Rat) = 0 from rfl]
          exact Rat.le_of_lt (Rat.mul_pos (Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)) (two_zpow_pos _)))
      by_cases hneg : -(((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor < 0
      · simp only [Bool.false_eq_true, ite_false]; rw [ite_eq_left hneg]
      · have h0 : (((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60)).floor = 0 := by omega
        rw [h0]; decide

/-! ## `Spec.toInt?` corollaries -/

theorem ufp64ToIntTrunc_of_toInt?_some {a : Ufp64} {t : Int} (ha : a.Valid)
    (h : Spec.toInt? Format.binary64 (-(2 ^ 31 : Int)) ((2 ^ 31 : Int) - 1) (ufp64ToDouble a) = some t) :
    ufp64ToIntTrunc a = BitVec.ofInt 32 t := by
  rw [ufp64ToIntTrunc_correct ha]
  simpa using ieeeToIntSat_of_toInt?_some (w := 32) (signed := true) h

theorem ufp64ToUintTrunc_of_toInt?_some {a : Ufp64} {t : Int} (ha : a.Valid)
    (h : Spec.toInt? Format.binary64 0 ((2 ^ 32 : Int) - 1) (ufp64ToDouble a) = some t) :
    ufp64ToUintTrunc a = BitVec.ofNat 32 t.toNat := by
  rw [ufp64ToUintTrunc_correct ha]
  simpa using ieeeToIntSat_of_toInt?_some (w := 32) (signed := false) h

theorem ufp64ToInt64Trunc_of_toInt?_some {a : Ufp64} {t : Int} (ha : a.Valid)
    (h : Spec.toInt? Format.binary64 (-(2 ^ 63 : Int)) ((2 ^ 63 : Int) - 1) (ufp64ToDouble a) = some t) :
    ufp64ToInt64Trunc a = BitVec.ofInt 64 t := by
  rw [ufp64ToInt64Trunc_correct ha]
  simpa using ieeeToIntSat_of_toInt?_some (w := 64) (signed := true) h

theorem ufp64ToUint64Trunc_of_toInt?_some {a : Ufp64} {t : Int} (ha : a.Valid)
    (h : Spec.toInt? Format.binary64 0 ((2 ^ 64 : Int) - 1) (ufp64ToDouble a) = some t) :
    ufp64ToUint64Trunc a = BitVec.ofNat 64 t.toNat := by
  rw [ufp64ToUint64Trunc_correct ha]
  simpa using ieeeToIntSat_of_toInt?_some (w := 64) (signed := false) h

/-! ## `Ufp64` -> `float` correctness -/

private theorem f32_pack_eq_encode (s : Bool) (be frac : Nat) (hbe : be < 255) (hfrac : frac < 2 ^ 23) :
    ((if s then 0x80000000#32 else 0#32) ||| (BitVec.ofNat 32 be <<< 23) ||| BitVec.ofNat 32 frac) =
      encode (Value.finite s be frac : Value Format.binary32) := by
  let b : BitVec 32 :=
    (if s then 0x80000000#32 else 0#32) ||| (BitVec.ofNat 32 be <<< 23) ||| BitVec.ofNat 32 frac
  have htoNat : b.toNat = (if s then 2 ^ 31 else 0) + be * 2 ^ 23 + frac := by
    dsimp [b]
    have hbe_lt : be * 2 ^ 23 < 2 ^ 31 := by
      have : 2 ^ 31 = 2 ^ 8 * 2 ^ 23 := by decide
      have : be < 2 ^ 8 := by omega
      exact Nat.mul_lt_mul_of_pos_right this (by decide)
    have h1 : (BitVec.ofNat 32 be <<< 23).toNat = be * 2 ^ 23 := by
      rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_ofNat]
      rw [Nat.mod_eq_of_lt (by omega : be < 2 ^ 32)]
      exact Nat.mod_eq_of_lt (Nat.lt_trans hbe_lt (by decide))
    have h2 : (BitVec.ofNat 32 frac).toNat = frac := by
      rw [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (Nat.lt_trans hfrac (by decide))
    have h_or1 : (if s then 0x80000000#32 else 0#32).toNat ||| (be * 2 ^ 23) =
        (if s then 2 ^ 31 else 0) + be * 2 ^ 23 := by
      cases s
      · simp
      · change (1 * 2 ^ 31) ||| (be * 2 ^ 23) = 1 * 2 ^ 31 + be * 2 ^ 23
        exact nat_or_pow2_add hbe_lt
    have h_or2 : ((if s then 2 ^ 31 else 0) + be * 2 ^ 23) ||| frac =
        (if s then 2 ^ 31 else 0) + be * 2 ^ 23 + frac := by
      have heq_m : (if s then 2 ^ 31 else 0) + be * 2 ^ 23 =
          ((if s then 256 else 0) + be) * 2 ^ 23 := by
        cases s <;> simp [Nat.add_mul]
      rw [heq_m]; exact nat_or_pow2_add hfrac
    exact BitVec.toNat_or _ _ ▸ (by
      rw [BitVec.toNat_or, h1, h2, h_or1, h_or2])
  have hs_f : fp32Sign b = s := by
    unfold fp32Sign; rw [BitVec.msb_eq_getLsbD_last]
    change b.getLsbD 31 = s
    simp only [BitVec.getLsbD, Nat.testBit_eq_decide_div_mod_eq, htoNat]
    have hlo : be * 2 ^ 23 + frac < 2 ^ 31 := by
      have : 2 ^ 31 = 2 ^ 8 * 2 ^ 23 := by decide
      have : be + 1 ≤ 2 ^ 8 := by omega
      have := Nat.mul_le_mul_right (2 ^ 23) this
      omega
    cases s
    · simp only [Bool.false_eq_true, ite_false, Nat.zero_add, Nat.div_eq_of_lt hlo]; decide
    · simp only [ite_true, Nat.add_assoc]
      have : (2 ^ 31 + (be * 2 ^ 23 + frac)) / 2 ^ 31 = 1 := by
        rw [Nat.add_comm, show (2 ^ 31 : Nat) = 1 * 2 ^ 31 by decide,
            Nat.add_mul_div_right _ _ (by decide : 0 < 2 ^ 31),
            Nat.div_eq_of_lt hlo]
      simp [this]
  have he_f : fp32ExpField b = be := by
    unfold fp32ExpField; rw [BitVec.extractLsb'_toNat, Nat.shiftRight_eq_div_pow, htoNat]
    have h1 : ((if s then 2 ^ 31 else 0) + be * 2 ^ 23 + frac) / 2 ^ 23 = (if s then 256 else 0) + be := by
      cases s
      · simp only [Bool.false_eq_true, ite_false, Nat.zero_add]
        rw [Nat.mul_comm be (2 ^ 23), Nat.mul_add_div (by decide : 0 < 2 ^ 23), Nat.div_eq_of_lt hfrac]; omega
      · simp only [ite_true]
        have : 2 ^ 31 = 256 * 2 ^ 23 := by decide
        rw [this, ← Nat.add_mul, Nat.mul_comm _ (2 ^ 23), Nat.mul_add_div (by decide : 0 < 2 ^ 23), Nat.div_eq_of_lt hfrac]; omega
    rw [h1, show 2 ^ 8 = 256 by decide]
    cases s <;> simp <;> omega
  have hf_f : fp32FracField b = frac := by
    unfold fp32FracField; rw [BitVec.extractLsb'_toNat, htoNat, Nat.shiftRight_zero]
    have h1 : ((if s then 2 ^ 31 else 0) + be * 2 ^ 23 + frac) % 2 ^ 23 = frac := by
      cases s
      · simp only [Bool.false_eq_true, ite_false, Nat.zero_add]
        rw [Nat.mul_comm be (2 ^ 23), Nat.mul_add_mod, Nat.mod_eq_of_lt hfrac]
      · simp only [ite_true]
        have : 2 ^ 31 = 256 * 2 ^ 23 := by decide
        rw [this, ← Nat.add_mul, Nat.mul_comm _ (2 ^ 23), Nat.mul_add_mod, Nat.mod_eq_of_lt hfrac]
    exact h1
  apply decode_injective (f := Format.binary32)
  rw [(f32_decode_fields b).2, he_f, ite_eq_right (by omega), hs_f, hf_f]
  exact (decode_encode (f := Format.binary32) (v := Value.finite s be frac)
    (by unfold Value.Valid; exact ⟨by unfold Format.maxBExp Format.binary32; omega, hfrac⟩)).symm

theorem ufp64ToFloat_correct {P : Policy} (hP : StdF32Policy P) {a : Ufp64} (ha : a.Valid) :
    bitsEq32 (ufp64ToFloat a)
      (Spec.convert P .nearestEven Format.binary64 Format.binary32 (ufp64ToDouble a)).1 := by
  unfold ufp64ToFloat Spec.convert Policy.unpack1
  rw [hP.no_convert_hook, hP.no_flush_in_f64]
  dsimp only
  cases he : a.exp with
  | nan =>
    rw [ufp64ToDouble_nan he]
    simp only [ufp64IsNaN, he]
    change bitsEq32 b32QNaN _
    have hnan_b : Bits.isNaN (f := Format.binary64) b64QNaN = true := by
      unfold Bits.isNaN; have := decode_b64QNaN_isNaN
      cases hd : decode (f := Format.binary64) b64QNaN with
      | nan _ _ => rfl
      | inf _ => simp [hd, Value.isNaN] at this
      | finite _ _ _ => simp [hd, Value.isNaN] at this
    cases hd : decode (f := Format.binary64) b64QNaN with
    | inf _ => have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | finite _ _ _ => have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | nan _ _ =>
      exact Or.inl ⟨by unfold Bits.isNaN b32QNaN; exact by decide,
                    hP.nan_convert_isNaN b64QNaN hnan_b⟩
  | negInf =>
    rw [ufp64ToDouble_negInf ha he, decode_b64_zero, stdF32_finite_fst hP]
    simp only [ufp64IsNaN, ufp64IsZero, he, ite_true,
               show (Value.finite a.m.msb 0 0 : Value Format.binary64).rat = 0 by
                 simp [Value.rat, Value.toRat?, Value.sig],
               show (Value.finite a.m.msb 0 0 : Value Format.binary64).sign = a.m.msb from rfl,
               ← ufp64_m_msb_iff]
    exact Or.inr (by cases h : a.m.msb <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> rfl)
  | posInf =>
    rw [ufp64ToDouble_posInf ha he, decode_b64_inf]
    simp only [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he, ← ufp64_m_msb_iff]
    exact Or.inr (by cases h : a.m.msb <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> rfl)
  | finite e =>
    simp only [ufp64IsNaN, ufp64IsZero, ufp64IsInf, he]
    have hfin := ufp64ToDouble_finite_isFinite ha he
    have hnfc := normForCmp_spec ha he
    rcases hnfc with ⟨hneg_eq, en, hen, hmn_lo, hmn_hi, hrat_nfc⟩
    have hmn_nz : ((normForCmp a).2.1 == 0#64) = false := by
      apply Bool.eq_false_iff.mpr; intro h
      have : (normForCmp a).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
      have := Nat.two_pow_pos 62; omega
    cases hd : decode (f := Format.binary64) (ufp64ToDouble a) with
    | inf _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
    | nan _ _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
    | finite s be m =>
      have hs_eq : s = a.m.msb := by
        have := Ref.decode_sign (f := Format.binary64) (ufp64ToDouble a)
        rw [hd] at this; exact this.trans hfin.2.2
      rw [hd] at hrat_nfc
      rw [stdF32_finite_fst hP]
      let q : Rat := (Value.finite s be m : Value Format.binary64).rat
      have hmag_pos : (0 : Rat) < ((normForCmp a).2.1.toNat : Rat) :=
        Rat.natCast_pos.mpr (Nat.lt_of_lt_of_le (Nat.two_pow_pos 62) hmn_lo)
      have hq_nz : q ≠ 0 := by
        dsimp [q]; rw [hrat_nfc, hneg_eq, ← hs_eq]
        have hp := Rat.mul_pos hmag_pos (two_zpow_pos (en - 60))
        cases s
        · exact Rat.ne_of_gt hp
        · simp only [ite_true]; rw [Rat.neg_mul]; exact Rat.ne_of_lt (rat_neg_lt_zero hp)
      have hq_sign : decide (q < 0) = a.m.msb := by
        have hp := Rat.mul_pos hmag_pos (two_zpow_pos (en - 60))
        apply Bool.eq_iff_iff.mpr
        simp only [decide_eq_true_eq, q, hrat_nfc, hneg_eq]
        cases hms : a.m.msb
        · simp only [Bool.false_eq_true, ite_false, iff_false]
          exact Rat.not_lt.mpr (Rat.le_of_lt hp)
        · simp only [ite_true]
          have : -(↑(normForCmp a).snd.fst.toNat * (2 : Rat) ^ (en - 60)) < 0 := rat_neg_lt_zero hp
          rw [Rat.neg_mul]; exact ⟨fun _ => trivial, fun _ => this⟩
      have hq_abs : ratAbs q = ((normForCmp a).2.1.toNat : Rat) * (2 : Rat) ^ (en - 60) := by
        dsimp [q]; rw [hrat_nfc]
        have hp := Rat.mul_pos hmag_pos (two_zpow_pos (en - 60))
        cases (normForCmp a).1
        · simp only [Bool.false_eq_true, ite_false]; exact ratAbs_of_pos hp
        · simp only [ite_true]; rw [Rat.neg_mul]; unfold ratAbs; rw [ite_eq_left (rat_neg_lt_zero hp), Rat.neg_neg]
      rw [ite_eq_right hq_nz]
      apply Or.inr
      have hsign_eq : (if a.m.toInt < 0 then 0x80000000#32 else 0#32) =
          (if a.m.msb then 0x80000000#32 else 0#32) := by
        have : decide (a.m.toInt < 0) = a.m.msb := by
          apply Bool.eq_iff_iff.mpr; simp [ufp64_m_msb_iff]
        cases h : a.m.msb <;> simp_all
      have hinf_eq : ((if a.m.msb then 0x80000000#32 else 0#32) ||| 0x7F800000#32) =
          Spec.inf Format.binary32 a.m.msb := by
        cases h : a.m.msb <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> rfl
      have hzero_eq : (if a.m.msb then 0x80000000#32 else 0#32) =
          Spec.zero Format.binary32 a.m.msb := by
        cases h : a.m.msb <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> rfl
      have hov_of_e : en + 2 ≥ 128 →
          ((if a.m.msb then 0x80000000#32 else 0#32) ||| 0x7F800000#32) =
          (roundBits Format.binary32 .nearestEven q).1 := by
        intro hge
        have hrb := roundBits_ne_overflow Format.binary32_wf (q := q) (by
          rw [show Format.binary32.maxQuantumExp = 104 by decide,
              show Format.binary32.p = 24 by decide]
          have h1 : ((2 ^ 62 : Nat) : Rat) ≤ ((normForCmp a).2.1.toNat : Rat) := by exact_mod_cast hmn_lo
          have h2 : (2 : Rat) ^ (66 : Int) ≤ (2 : Rat) ^ (en - 60) :=
            RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
          have h3 : ((2 ^ 24 : Nat) : Rat) * (2 : Rat) ^ (104 : Int) ≤ ratAbs q := by
            rw [hq_abs]
            have ha1 := rat_mul_le_mul_right h1 (Rat.le_of_lt (two_zpow_pos (66 : Int)))
            have hb1 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.natCast_nonneg : (0 : Rat) ≤ ((normForCmp a).2.1.toNat : Rat))
            have h4 : ((2 ^ 24 : Nat) : Rat) * (2 : Rat) ^ (104 : Int) =
                ((2 ^ 62 : Nat) : Rat) * (2 : Rat) ^ (66 : Int) := by
              rw [← two_zpow_nat 24, ← two_zpow_nat 62,
                  ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                  ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
              congr 1
            rw [h4]; exact Rat.le_trans ha1 hb1
          have hle : ((2 ^ 24 : Nat) : Rat) ≤ ratAbs q / (2 : Rat) ^ (104 : Int) := by
            rw [rat_le_div_iff (two_zpow_pos 104)]; exact h3
          grind)
        rw [hq_sign] at hrb; rw [hinf_eq, hrb]
      have hun_of_e : en + 2 ≤ -151 →
          (if a.m.msb then 0x80000000#32 else 0#32) =
          (roundBits Format.binary32 .nearestEven q).1 := by
        intro hle
        have hrb := roundBits_ne_underflow Format.binary32_wf (q := q)
          (by rw [hq_abs]; exact Rat.mul_pos hmag_pos (two_zpow_pos _))
          (by
            rw [hq_abs, show Format.binary32.emin - Format.binary32.fracBits = -149 by decide]
            have h1 : ((normForCmp a).2.1.toNat : Rat) ≤ ((2 ^ 63 : Nat) : Rat) := by
              exact_mod_cast (Nat.le_of_lt hmn_hi)
            have h2 : (2 : Rat) ^ (en - 60) ≤ (2 : Rat) ^ (-213 : Int) :=
              RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
            have ha1 := rat_mul_le_mul_right h1 (Rat.le_of_lt (two_zpow_pos (-213 : Int)))
            have hb1 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.natCast_nonneg : (0 : Rat) ≤ ((normForCmp a).2.1.toNat : Rat))
            have h4 : ((2 ^ 63 : Nat) : Rat) * (2 : Rat) ^ (-213 : Int) =
                (1 / 2 : Rat) * (2 : Rat) ^ (-149 : Int) := by
              rw [← two_zpow_nat 63, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                  show (1 / 2 : Rat) = (2 : Rat) ^ (-1 : Int) by rw [Rat.zpow_neg, Rat.zpow_one, Rat.div_def, Rat.one_mul],
                  ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
              congr 1
            exact Rat.le_trans hb1 (h4 ▸ ha1))
        rw [hq_sign] at hrb; rw [hzero_eq, hrb]
      change (match (normForCmp a).2.2 with | .finite en => _ | _ => _) = _
      rw [hen]; dsimp only
      rw [hmn_nz, ite_eq_right Bool.false_ne_true]
      by_cases hhi125 : en > 125
      · simp only [hhi125, ite_true, hsign_eq]; exact hov_of_e (by omega)
      · simp only [hhi125, ite_false]
        by_cases hlo152 : en < -152
        · simp only [hlo152, ite_true, hsign_eq]; exact hun_of_e (by omega)
        · simp only [hlo152, ite_false]
          let e32 : Int := en + 2
          have hnot_gt127 : ¬ (e32 > 127) := by omega
          simp only [show ¬ (en + 2 > 127) by omega, ite_false]
          by_cases hnorm : e32 ≥ -126
          · simp only [show en + 2 ≥ -126 by omega, ite_true]
            let mn := (normForCmp a).2.1
            have hd39 := bv64_round_ne_decomp (mag := mn) (shr := 39) (by decide) (by decide)
            dsimp only at hd39
            rcases hd39 with ⟨_, _, _, ht24_nat⟩
            let top24 :=
              if (1#64 <<< 38).ult (mn &&& ((1#64 <<< 39) - 1#64)) ||
                 ((mn &&& ((1#64 <<< 39) - 1#64)) == (1#64 <<< 38) && ((mn >>> 39) &&& 1#64) != 0#64)
              then (mn >>> 39) + 1#64 else mn >>> 39
            have hq23_lo : 2 ^ 23 ≤ mn.toNat / 2 ^ 39 := by
              have hpow : 2 ^ 62 = 2 ^ 23 * 2 ^ 39 := by decide
              exact (Nat.le_div_iff_mul_le (by decide)).mpr (hpow ▸ hmn_lo)
            have hq23_hi : mn.toNat / 2 ^ 39 < 2 ^ 24 := by
              have hpow : 2 ^ 63 = 2 ^ 24 * 2 ^ 39 := by decide
              exact Nat.div_lt_of_lt_mul (hpow ▸ hmn_hi)
            have ht_lo : 2 ^ 23 ≤ top24.toNat := by
              have h' : top24.toNat = _ := ht24_nat; rw [h']; split <;> omega
            have ht_hi : top24.toNat ≤ 2 ^ 24 := by
              have h' : top24.toNat = _ := ht24_nat; rw [h']; split <;> omega
            have hscaled : ratAbs q / (2 : Rat) ^ (e32 - 23) = (mn.toNat : Rat) / ((2 ^ 39 : Nat) : Rat) := by
              rw [hq_abs, rat_div_pow2_eq, Rat.mul_assoc,
                  ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                  show en - 60 + -(e32 - 23) = -((39 : Nat) : Int) by omega,
                  two_zpow_neg_nat, Rat.div_def, Rat.one_mul, ← Rat.div_def]
            have hne_t : RoundInterval.NearEven (ratAbs q / (2 : Rat) ^ (e32 - 23)) top24.toNat := by
              rw [hscaled, ht24_nat]; exact near_even_of_roundUp (by decide)
            have h224_v : (1#64 <<< 24).toNat = 2 ^ 24 := by decide
            have hbeq : (top24 == (1#64 <<< 24)) = decide (top24.toNat = 2 ^ 24) := by
              apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
            rw [hbeq]
            by_cases hc : top24.toNat = 2 ^ 24
            · simp only [hc, decide_true, ite_true, hsign_eq]
              have hdiv2 : (mn.toNat : Rat) / ((2 ^ 39 : Nat) : Rat) ≥ ((2 ^ 24 : Nat) : Rat) - 1 / 2 := by
                rw [hc] at hne_t; rw [hscaled] at hne_t
                rcases hne_t with ⟨_, h⟩ | ⟨h, _⟩ <;> grind
              by_cases hov : e32 + 1 > 127
              · simp only [show en + 2 + 1 > 127 by omega, ite_true]
                have he127 : e32 = 127 := by omega
                have hrb := roundBits_ne_overflow Format.binary32_wf (q := q) (by
                  rw [show Format.binary32.maxQuantumExp = 104 by decide,
                      show Format.binary32.p = 24 by decide]
                  rw [show (104 : Int) = e32 - 23 by omega, hscaled]; exact hdiv2)
                rw [hq_sign] at hrb; rw [hinf_eq, hrb]
              · simp only [show ¬ (en + 2 + 1 > 127) by omega, ite_false]
                have hbe_lo : 2 ≤ (e32 + 1 + 127).toNat := by omega
                have hbe_hi : (e32 + 1 + 127).toNat < 255 := by omega
                have hne_c : RoundInterval.NearEven
                    (ratAbs q / (2 : Rat) ^ (((e32 + 1 + 127).toNat : Int) - Format.binary32.bias - Format.binary32.fracBits))
                    (2 ^ 23) := by
                  rw [show ((e32 + 1 + 127).toNat : Int) - Format.binary32.bias - Format.binary32.fracBits = e32 + 1 - 23 by
                        rw [show Format.binary32.bias = 127 by decide, show Format.binary32.fracBits = 23 by decide]; omega]
                  have hs2 : ratAbs q / (2 : Rat) ^ (e32 + 1 - 23) = (ratAbs q / (2 : Rat) ^ (e32 - 23)) / 2 := by
                    rw [show e32 + 1 - 23 = (e32 - 23) + 1 by omega,
                        RoundInterval.zpow_add' (by decide : (0 : Rat) < 2), Rat.zpow_one]
                    exact rat_div_mul_eq_div_div (ratAbs q) ((2 : Rat) ^ (e32 - 23)) 2
                      (Rat.ne_of_gt (two_zpow_pos _)) (by decide)
                  rw [hs2]; rw [hc] at hne_t
                  unfold RoundInterval.NearEven at hne_t ⊢
                  have h224_e : ((2 ^ 24 : Nat) : Rat) = 2 * ((2 ^ 23 : Nat) : Rat) := by
                    rw [show 2 ^ 24 = 2 * 2 ^ 23 by decide, Rat.natCast_mul]; rfl
                  have h2p : (0 : Rat) < 2 := by decide
                  have hl : ((2 ^ 23 : Nat) : Rat) - 1 / 2 ≤ (ratAbs q / (2 : Rat) ^ (e32 - 23)) / 2 := by
                    rw [rat_le_div_iff h2p]; rcases hne_t with ⟨_, h⟩ | ⟨h, _⟩ <;> grind
                  have hr : (ratAbs q / (2 : Rat) ^ (e32 - 23)) / 2 < ((2 ^ 23 : Nat) : Rat) + 1 / 2 := by
                    rw [rat_div_lt_iff h2p]; rcases hne_t with ⟨h, _⟩ | ⟨h, _⟩ <;> grind
                  left; exact ⟨by grind, by grind⟩
                have hrb := roundBits_ne_normal Format.binary32_wf (q := q)
                  (be := (e32 + 1 + 127).toNat) (m := 0)
                  (by omega) (by rw [show Format.binary32.maxBExp = 255 by decide]; omega) (by decide)
                  (by simpa [Format.binary32, Format.fracBits] using hne_c)
                  (by
                    intro _ _
                    rw [show ((e32 + 1 + 127).toNat : Int) - Format.binary32.bias - Format.binary32.fracBits = e32 + 1 - 23 by
                          rw [show Format.binary32.bias = 127 by decide, show Format.binary32.fracBits = 23 by decide]; omega,
                        show ratAbs q / (2 : Rat) ^ (e32 + 1 - 23) = (ratAbs q / (2 : Rat) ^ (e32 - 23)) / 2 by
                          rw [show e32 + 1 - 23 = (e32 - 23) + 1 by omega,
                              RoundInterval.zpow_add' (by decide : (0 : Rat) < 2), Rat.zpow_one]
                          exact rat_div_mul_eq_div_div (ratAbs q) ((2 : Rat) ^ (e32 - 23)) 2
                            (Rat.ne_of_gt (two_zpow_pos _)) (by decide),
                        rat_le_div_iff (by decide : (0 : Rat) < 2), hscaled]
                    have h224_e : ((2 ^ 24 : Nat) : Rat) = 2 * ((2 ^ 23 : Nat) : Rat) := by
                      rw [show 2 ^ 24 = 2 * 2 ^ 23 by decide, Rat.natCast_mul]; rfl
                    have hhalf_eq : (1 / 4 : Rat) * 2 = 1 / 2 := by
                      rw [show (4 : Rat) = (2 : Rat) * 2 by exact_mod_cast (by decide : (4 : Nat) = 2 * 2),
                          rat_div_mul_eq_div_div 1 2 2 (by decide) (by decide),
                          Rat.div_mul_cancel (by decide : (2 : Rat) ≠ 0)]
                    have hlb_eq : (((2 ^ 23 : Nat) : Rat) - 1 / 4) * 2 = ((2 ^ 24 : Nat) : Rat) - 1 / 2 := by
                      rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul,
                          Rat.mul_comm ((2 ^ 23 : Nat) : Rat) 2, ← h224_e, hhalf_eq, ← Rat.sub_eq_add_neg]
                    rw [show ((2 ^ Format.binary32.fracBits : Nat) : Rat) = ((2 ^ 23 : Nat) : Rat) by
                          rw [show Format.binary32.fracBits = 23 by decide]]
                    exact hlb_eq ▸ hdiv2)
                rw [hq_sign] at hrb; rw [hrb]
                have heq_t : top24 = 1#64 <<< 24 := BitVec.eq_of_toNat_eq (by rw [hc, h224_v])
                have hzero_f : (top24 >>> 1).toNat &&& 0x007FFFFF = 0 := by rw [heq_t]; decide
                change (if a.m.msb then 0x80000000#32 else 0#32) |||
                    BitVec.ofNat 32 (e32 + 1 + 127).toNat <<< 23 |||
                    BitVec.ofNat 32 ((top24 >>> 1).toNat &&& 0x007FFFFF) = _
                rw [hzero_f]
                exact f32_pack_eq_encode a.m.msb (e32 + 1 + 127).toNat 0 hbe_hi (by decide)
            · simp only [hc, decide_false, Bool.false_eq_true, ite_false, show ¬ (en + 2 > 127) by omega, hsign_eq]
              have hbe_lo : 1 ≤ (e32 + 127).toNat := by omega
              have hbe_hi : (e32 + 127).toNat < 255 := by omega
              have hrb := roundBits_ne_normal Format.binary32_wf (q := q)
                (be := (e32 + 127).toNat) (m := top24.toNat - 2 ^ 23)
                hbe_lo (by rw [show Format.binary32.maxBExp = 255 by decide]; omega)
                (by rw [show Format.binary32.fracBits = 23 by decide]; omega)
                (by
                  rw [show ((e32 + 127).toNat : Int) - Format.binary32.bias - Format.binary32.fracBits = e32 - 23 by
                        rw [show Format.binary32.bias = 127 by decide, show Format.binary32.fracBits = 23 by decide]; omega,
                      show 2 ^ Format.binary32.fracBits + (top24.toNat - 2 ^ 23) = top24.toNat by
                        rw [show Format.binary32.fracBits = 23 by decide]; omega]
                  exact hne_t)
                (by
                  intro _ _
                  rw [show ((e32 + 127).toNat : Int) - Format.binary32.bias - Format.binary32.fracBits = e32 - 23 by
                        rw [show Format.binary32.bias = 127 by decide, show Format.binary32.fracBits = 23 by decide]; omega, hscaled]
                  have hge : ((2 ^ 23 : Nat) : Rat) ≤ (mn.toNat : Rat) / ((2 ^ 39 : Nat) : Rat) := by
                    rw [rat_le_div_iff (by decide : (0 : Rat) < ((2 ^ 39 : Nat) : Rat))]
                    have : ((2 ^ 23 : Nat) : Rat) * ((2 ^ 39 : Nat) : Rat) = ((2 ^ 62 : Nat) : Rat) := by
                      rw [← Rat.natCast_mul, show 2 ^ 23 * 2 ^ 39 = 2 ^ 62 by rw [← Nat.pow_add]]
                    rw [this]; exact_mod_cast hmn_lo
                  change ((2 ^ 23 : Nat) : Rat) - 1 / 4 ≤ _; grind)
              rw [hq_sign] at hrb; rw [hrb]
              have hmask_eq : top24.toNat &&& 0x007FFFFF = top24.toNat - 2 ^ 23 := by
                rw [show (0x007FFFFF : Nat) = 2 ^ 23 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
                omega
              rw [hmask_eq]
              exact f32_pack_eq_encode a.m.msb (e32 + 127).toNat (top24.toNat - 2 ^ 23) hbe_hi (by omega)
          · simp only [show ¬ (en + 2 ≥ -126) by omega, ite_false]
            by_cases hlt150 : en + 2 < -150
            · simp only [hlt150, ite_true, hsign_eq]; exact hun_of_e (by omega)
            · simp only [hlt150, ite_false, hsign_eq]
              let mn := (normForCmp a).2.1
              let shift := (-87 - (en + 2)).toNat
              have hsh_bounds : 40 ≤ shift ∧ shift ≤ 63 := by omega
              have hds := bv64_round_ne_decomp (mag := mn) (shr := shift) (by omega) (by omega)
              dsimp only at hds
              rcases hds with ⟨_, _, _, hsub_nat⟩
              let sub :=
                if (1#64 <<< (shift - 1)).ult (mn &&& ((1#64 <<< shift) - 1#64)) ||
                   ((mn &&& ((1#64 <<< shift) - 1#64)) == (1#64 <<< (shift - 1)) &&
                    ((mn >>> shift) &&& 1#64) != 0#64)
                then (mn >>> shift) + 1#64 else mn >>> shift
              have hscaled : ratAbs q / (2 : Rat) ^ (Format.binary32.emin - Format.binary32.fracBits) =
                  (mn.toNat : Rat) / ((2 ^ shift : Nat) : Rat) := by
                rw [hq_abs, show Format.binary32.emin - Format.binary32.fracBits = -149 by decide,
                    rat_div_pow2_eq, Rat.mul_assoc,
                    ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                    show en - 60 + -(-149 : Int) = -(shift : Int) by omega,
                    two_zpow_neg_nat, Rat.div_def, Rat.one_mul, ← Rat.div_def]
              have hne_s : RoundInterval.NearEven
                  (ratAbs q / (2 : Rat) ^ (Format.binary32.emin - Format.binary32.fracBits)) sub.toNat := by
                rw [hscaled, hsub_nat]; exact near_even_of_roundUp (by omega)
              have hsub_le : sub.toNat ≤ 2 ^ 23 := by
                have hpow : 2 ^ 63 = 2 ^ shift * 2 ^ (63 - shift) := by rw [← Nat.pow_add]; congr 1; omega
                have hdiv_lt : mn.toNat / 2 ^ shift < 2 ^ (63 - shift) := Nat.div_lt_of_lt_mul (hpow ▸ hmn_hi)
                have hle23 : 2 ^ (63 - shift) ≤ 2 ^ 23 := Nat.pow_le_pow_right (by decide) (by omega)
                have h' : sub.toNat = _ := hsub_nat; rw [h']; split <;> omega
              by_cases hz : sub.toNat = 0
              · have hle : ratAbs q ≤ (1 / 2 : Rat) * (2 : Rat) ^ (Format.binary32.emin - Format.binary32.fracBits) := by
                  rw [← rat_div_le_iff (two_zpow_pos _)]
                  rw [hz] at hne_s; unfold RoundInterval.NearEven at hne_s
                  simp only [show ((0 : Nat) : Rat) = 0 from rfl,
                             show (0 : Rat) - 1 / 2 = -(1 / 2) from by rw [Rat.sub_eq_add_neg, Rat.zero_add],
                             show (0 : Rat) + 1 / 2 = 1 / 2 from by rw [Rat.zero_add]] at hne_s
                  rcases hne_s with ⟨_, h2⟩ | h2 <;> grind
                have hrb := roundBits_ne_underflow Format.binary32_wf (q := q)
                  (by rw [hq_abs]; exact Rat.mul_pos hmag_pos (two_zpow_pos _)) hle
                rw [hq_sign] at hrb; rw [hz, show BitVec.ofNat 32 0 = 0#32 from rfl, BitVec.or_zero, hzero_eq, hrb]
              · by_cases hcarry : sub.toNat = 2 ^ 23
                · have hrb := roundBits_ne_normal Format.binary32_wf (q := q) (be := 1) (m := 0)
                    (by decide) (by decide) (by decide)
                    (by
                      rw [show ((1 : Nat) : Int) - Format.binary32.bias - Format.binary32.fracBits =
                            Format.binary32.emin - Format.binary32.fracBits by decide, Nat.add_zero]
                      rwa [hcarry] at hne_s)
                    (by intro _ h2; omega)
                  rw [hq_sign] at hrb; rw [hrb, hcarry]
                  have hpk := f32_pack_eq_encode a.m.msb 1 0 (by decide) (by decide)
                  rw [show (1#32 <<< 23 : BitVec 32) = BitVec.ofNat 32 (2 ^ 23) by decide,
                      show (0#32 : BitVec 32) = 0#32 from rfl, BitVec.or_zero] at hpk
                  exact hpk
                · have hsub_pos : 0 < sub.toNat := Nat.pos_of_ne_zero hz
                  have hsub_lt : sub.toNat < 2 ^ 23 := by omega
                  have hrb := roundBits_ne_subnormal Format.binary32_wf hsub_pos hsub_lt hne_s
                  rw [hq_sign] at hrb; rw [hrb]
                  have hpk := f32_pack_eq_encode a.m.msb 0 sub.toNat (by decide) hsub_lt
                  rw [show (0#32 <<< 23 : BitVec 32) = 0#32 by decide, BitVec.or_zero] at hpk
                  exact hpk

end Ufp64Proofs.Cvt
