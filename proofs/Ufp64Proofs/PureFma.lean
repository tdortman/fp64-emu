import Ufp64Proofs.Fma
import Ufp64Proofs.Round

/-!
# Bit-exactness proof for `ufp64`'s exact integer FMA fallback

Models `detail::unpacked::fma_exact_int` and `fma(ufp64, ufp64, ufp64)`
in `include/fp64_emu/detail/ufp64/pure_fallback.cuh` and `include/fp64_emu/detail/ufp64/fma.cuh`,
factored into opaque helper stages:
`normProd128Core`/`normProd128`, `align128`, `addSubW`/`addSub128`, `norm128`, and
`roundNorm128Core`/`roundNorm128`.
Models the integer subnormal rounding (`e_res < -1022`), normal RNE rounding
(`-1022 ≤ e_res ≤ 1023`), and overflow to `±Inf` (`e_res ≥ 1024`) from
`pure_fallback.cuh:150-189`. `ufp64PureFma` retains the `warpCold1` parameter for
compatibility with `Main.lean` and `Axioms.lean`; `pure_fallback.cuh` invokes
`pure_fma_fallback` (`fma_exact_int`) per lane (corresponding to
`warpCold1 = ufp64FmaCold1 a b c`).

Proves without `sorry` or custom axioms:
- `ufp64FmaExactInt_valid` and `ufp64FmaExactInt_correct`
- `ufp64PureFma_valid` and `ufp64PureFma_correct`
-/

namespace Ufp64Proofs.PureFma

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Fma

/-! ## Core Lean 4 helpers -/

private theorem clz64_general (x : BitVec 64) (hx : x ≠ 0#64) :
    clz64 x ≤ 63 ∧ 2 ^ (63 - clz64 x) ≤ x.toNat ∧ x.toNat < 2 ^ (64 - clz64 x) := by
  simp only [clz64, hx, ↓reduceIte]
  have hpos : x.toNat ≠ 0 := fun h => hx (BitVec.eq_of_toNat_eq (by simpa using h))
  have hlt : x.toNat < 2 ^ 64 := x.isLt
  have hlog_lt : Nat.log2 x.toNat < 64 := (Nat.log2_lt hpos).mpr hlt
  have hlo : 2 ^ Nat.log2 x.toNat ≤ x.toNat := Nat.log2_self_le hpos
  have hhi : x.toNat < 2 ^ (Nat.log2 x.toNat + 1) := (Nat.log2_lt hpos).mp (Nat.lt_succ_self _)
  refine ⟨by omega, ?_, ?_⟩
  · rwa [show 63 - (63 - Nat.log2 x.toNat) = Nat.log2 x.toNat by omega]
  · rwa [show 64 - (63 - Nat.log2 x.toNat) = Nat.log2 x.toNat + 1 by omega]

private theorem spec_fma_finite {P : Policy} (hP : StdPolicy P)
    {x y z : Bits Format.binary64}
    (hx_fin : x.isFinite = true) (hy_fin : y.isFinite = true) (hz_fin : z.isFinite = true) :
    (Spec.fma P Format.binary64 .nearestEven x y z).1 =
    let vx := decode (f := Format.binary64) x
    let vy := decode (f := Format.binary64) y
    let vz := decode (f := Format.binary64) z
    let p := vx.rat * vy.rat
    let ps := vx.sign != vy.sign
    let zs := if p = 0 && vz.isZero && ps == vz.sign then ps else false
    if p + vz.rat = 0 then Spec.zero Format.binary64 zs
    else (IEEEFloat.roundBits Format.binary64 .nearestEven (p + vz.rat)).1 := by
  have hx_nn : x.isNaN = false := Spec.isNaN_of_isFinite hx_fin
  have hy_nn : y.isNaN = false := Spec.isNaN_of_isFinite hy_fin
  have hz_nn : z.isNaN = false := Spec.isNaN_of_isFinite hz_fin
  have hx_ni : (decode (f := Format.binary64) x).isInf = false := by
    unfold Bits.isFinite Value.isFinite at hx_fin; unfold Value.isInf
    cases h : decode x <;> rw [h] at hx_fin <;> simp at hx_fin ⊢
  have hy_ni : (decode (f := Format.binary64) y).isInf = false := by
    unfold Bits.isFinite Value.isFinite at hy_fin; unfold Value.isInf
    cases h : decode y <;> rw [h] at hy_fin <;> simp at hy_fin ⊢
  have hz_ni : (decode (f := Format.binary64) z).isInf = false := by
    unfold Bits.isFinite Value.isFinite at hz_fin; unfold Value.isInf
    cases h : decode z <;> rw [h] at hz_fin <;> simp at hz_fin ⊢
  unfold Spec.fma Policy.unpack3
  rw [hP.no_flush_in]; dsimp only
  rw [hP.nan_lawful.nan3_none x y z hx_nn hy_nn hz_nn]
  simp only [hx_ni, hy_ni, hz_ni, Bool.and_false, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  exact stdPolicy_finite_fst hP _ _

private theorem two_rat_pos : (0 : Rat) < 2 := by decide

private theorem rat_two_pow_add (a b : Int) :
    (2 : Rat) ^ a * (2 : Rat) ^ b = (2 : Rat) ^ (a + b) :=
  (RoundInterval.zpow_add' two_rat_pos a b).symm

private theorem rat_two_pow_pos (a : Int) : (0 : Rat) < (2 : Rat) ^ a :=
  RoundInterval.zpow_pos' two_rat_pos a

private theorem rat_two_pow_sub (a b : Int) :
    (2 : Rat) ^ a / (2 : Rat) ^ b = (2 : Rat) ^ (a - b) := by
  have hb : (2 : Rat) ^ b ≠ 0 := by
    have hp := rat_two_pow_pos b
    intro h; rw [h] at hp; exact Rat.lt_irrefl hp
  have hm : (2 : Rat) ^ (a - b) * (2 : Rat) ^ b = (2 : Rat) ^ a := by
    rw [rat_two_pow_add]; congr 1; omega
  grind

private theorem rat_two_pow_nat (k : Nat) :
    ((2 ^ k : Nat) : Rat) = (2 : Rat) ^ (k : Int) := by
  rw [Rat.zpow_natCast]
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ, Rat.natCast_mul, ih, Rat.pow_succ]; rfl

private theorem one_le_two_pow_rat (n : Nat) : (1 : Rat) ≤ (2 : Rat) ^ n := by
  induction n with
  | zero => decide
  | succ m ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih (by decide : (0 : Rat) ≤ 2)
    grind

private theorem rat_two_pow_neg_one : (2 : Rat) ^ (-1 : Int) = 1 / 2 := by
  have h1 : (2 : Rat) ^ (-1 : Int) * (2 : Rat) ^ (1 : Int) = (2 : Rat) ^ (0 : Int) := by
    rw [rat_two_pow_add]; rfl
  have h2 : (2 : Rat) ^ (1 : Int) = 2 := rfl
  have h0 : (2 : Rat) ^ (0 : Int) = 1 := rfl
  rw [h2, h0] at h1; grind

private theorem rat_div_pos' {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  simpa [Rat.div_def] using Rat.mul_pos ha (Rat.inv_pos.mpr hb)

private theorem rat_div_nonneg' {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  simpa [Rat.div_def] using Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

private theorem rat_div_lt_of_lt_mul {a b c : Rat} (hc : 0 < c) (h : a < b * c) : a / c < b := by
  have hinv : 0 < c⁻¹ := Rat.inv_pos.mpr hc
  have h1 := Rat.mul_lt_mul_of_pos_right h hinv
  have h2 : (b * c) * c⁻¹ = b := by grind
  simpa [Rat.div_def, h2] using h1

private theorem rat_lt_div_of_mul_lt {a b c : Rat} (hc : 0 < c) (h : a * c < b) : a < b / c := by
  have hinv : 0 < c⁻¹ := Rat.inv_pos.mpr hc
  have h1 := Rat.mul_lt_mul_of_pos_right h hinv
  have h2 : (a * c) * c⁻¹ = a := by grind
  simpa [Rat.div_def, h2] using h1

private theorem rat_div_lt_one {a b : Rat} (hb : 0 < b) (h : a < b) : a / b < 1 :=
  rat_div_lt_of_lt_mul hb (by simpa using h)

private theorem rat_natCast_add' (a b : Nat) : ((a + b : Nat) : Rat) = (a : Rat) + (b : Rat) := by
  rw [← Rat.intCast_natCast, Int.natCast_add, Rat.intCast_add, Rat.intCast_natCast, Rat.intCast_natCast]

private theorem rat_natCast_sub' {a b : Nat} (h : b ≤ a) :
    ((a - b : Nat) : Rat) = (a : Rat) - (b : Rat) := by
  have := rat_natCast_add' (a - b) b
  rw [Nat.sub_add_cancel h] at this; grind

private theorem rat_natCast_le {a b : Nat} (h : a ≤ b) : (a : Rat) ≤ (b : Rat) := by
  rw [← Rat.intCast_natCast, ← Rat.intCast_natCast]; exact_mod_cast h

private theorem rat_natCast_lt {a b : Nat} (h : a < b) : (a : Rat) < (b : Rat) := by
  rw [← Rat.intCast_natCast, ← Rat.intCast_natCast]; exact_mod_cast h

private theorem rat_natCast_pos {a : Nat} (h : 0 < a) : (0 : Rat) < (a : Rat) := by
  exact_mod_cast h

private theorem nat_and_pow2 (n k : Nat) : n &&& 2 ^ k = ((n / 2 ^ k) % 2) * 2 ^ k := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  by_cases hik : i = k
  · subst hik
    rw [Nat.testBit_two_pow_self, Bool.and_true, Nat.testBit_eq_decide_div_mod_eq]
    have hcase : (n / 2 ^ i) % 2 = 0 ∨ (n / 2 ^ i) % 2 = 1 := by omega
    rcases hcase with hz | ho
    · simp [hz]
    · simp [ho]
  · have h1 : Nat.testBit (2 ^ k) i = false := by
      rw [Nat.testBit_two_pow]; exact decide_eq_false (Ne.symm hik)
    rw [h1, Bool.and_false]
    have hcase : (n / 2 ^ k) % 2 = 0 ∨ (n / 2 ^ k) % 2 = 1 := by omega
    rcases hcase with hz | ho
    · simp [hz]
    · simp only [ho, Nat.one_mul, Nat.testBit_two_pow]
      exact (decide_eq_false (Ne.symm hik)).symm

private theorem nat_and_mask (n k : Nat) : n &&& (2 ^ k - 1) = n % 2 ^ k :=
  Nat.and_two_pow_sub_one_eq_mod n k

private theorem nat_or_eq_zero_iff (a b : Nat) : (a ||| b) = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    have ha : a ≤ a ||| b := Nat.left_le_or
    have hb : b ≤ a ||| b := Nat.right_le_or
    omega
  · rintro ⟨rfl, rfl⟩; decide

private theorem or_eq_add_of_mul_pow {a b k : Nat} (hb : b < 2 ^ k) :
    (a * 2 ^ k) ||| b = a * 2 ^ k + b := by
  have h := Nat.shiftLeft_add_eq_or_of_lt hb a
  simpa [Nat.shiftLeft_eq, Nat.mul_comm] using h.symm

private theorem mul_pow_mod_zero_iff (x k : Nat) (hk : k ≤ 64) :
    (x * 2 ^ (64 - k)) % 2 ^ 64 = 0 ↔ x % 2 ^ k = 0 := by
  have hpow : 2 ^ 64 = 2 ^ k * 2 ^ (64 - k) := by
    rw [← Nat.pow_add, Nat.add_sub_of_le hk]
  rw [hpow, Nat.mul_mod_mul_right]
  have hp : 0 < 2 ^ (64 - k) := Nat.two_pow_pos _
  constructor
  · intro h
    rcases (Nat.mul_eq_zero (n := x % 2 ^ k) (m := 2 ^ (64 - k))).mp h with h1 | h2
    · exact h1
    · omega
  · intro h; rw [h, Nat.zero_mul]

private theorem neg_bv64_toNat (m : BitVec 64) (_hlo : 2 ^ 60 ≤ m.toInt.natAbs)
    (_hhi : m.toInt.natAbs ≤ 2 ^ 61) :
    (if m.msb then (0#64 - m) else m).toNat = m.toInt.natAbs ∧
    (m.msb = true ↔ m.toInt < 0) := by
  have hmsb := BitVec.toInt_eq_msb_cond m
  have hlt := m.isLt
  have hsub : (0#64 - m).toNat = (2 ^ 64 - m.toNat) % 2 ^ 64 := by
    rw [BitVec.toNat_sub]; rfl
  have h2 : (2 : Nat) ^ 64 = 18446744073709551616 := by decide
  have h4 : (2 : Nat) ^ 60 = 1152921504606846976 := by decide
  cases hb : m.msb
  · simp only [hb, Bool.false_eq_true, ↓reduceIte, false_iff] at hmsb ⊢
    rw [hmsb]; omega
  · simp only [hb, ↓reduceIte, true_iff] at hmsb ⊢
    have hm_pos : 0 < m.toNat := by omega
    rw [hsub, Nat.mod_eq_of_lt (by omega : 2 ^ 64 - m.toNat < 2 ^ 64), hmsb]
    omega

/-! ## Helper Stage 1: Exact normalized 128-bit product `normProd128Core` / `normProd128` -/

def normProd128Core (p_hi0 p_lo0 : Nat) (pe0 : Int) : Nat × Nat × Int :=
  if p_hi0 ≥ 2 ^ 62 then
    (p_hi0 / 4, (p_lo0 / 4) ||| ((p_hi0 % 4) * 2 ^ 62), pe0 + 2)
  else if p_hi0 ≥ 2 ^ 61 then
    (p_hi0 / 2, (p_lo0 / 2) ||| ((p_hi0 % 2) * 2 ^ 63), pe0 + 1)
  else
    (p_hi0, p_lo0, pe0)

def normProd128 (ma mb : Nat) (pe0 : Int) : Nat × Nat × Int :=
  let prod : Nat := ma * mb
  let lo : Nat := prod % 2 ^ 64
  let hi : Nat := prod / 2 ^ 64
  normProd128Core (((hi * 2 ^ 20) ||| (lo / 2 ^ 44)) % 2 ^ 64) ((lo * 2 ^ 20) % 2 ^ 64) pe0

private theorem normProd128Core_spec (p_hi0 p_lo0 prod : Nat) (pe0 : Int)
    (hlo_lt : p_lo0 < 2 ^ 64)
    (hval : p_hi0 * 2 ^ 64 + p_lo0 = prod * 2 ^ 20)
    (hdiv : 2 ^ 18 ∣ (p_hi0 * 2 ^ 64 + p_lo0))
    (hlo_b : 2 ^ 60 ≤ p_hi0) (hhi_b : p_hi0 ≤ 2 ^ 62)
    (h126 : p_hi0 * 2 ^ 64 + p_lo0 ≤ 2 ^ 126) :
    let res := normProd128Core p_hi0 p_lo0 pe0
    2 ^ 60 ≤ res.1 ∧ res.1 < 2 ^ 61 ∧ res.2.1 < 2 ^ 64 ∧
    (2 ^ 18 ∣ (res.1 * 2 ^ 64 + res.2.1)) ∧
    ((res.1 * 2 ^ 64 + res.2.1 : Nat) : Rat) * (2 : Rat) ^ (res.2.2 - 124) =
      (prod : Rat) * (2 : Rat) ^ (pe0 - 104) := by
  unfold normProd128Core
  by_cases h62 : p_hi0 ≥ 2 ^ 62
  · simp only [h62, ↓reduceIte]
    have hp_eq1 : p_hi0 = 2 ^ 62 := by omega
    have hp_eq2 : p_lo0 = 0 := by
      have h : (2 : Nat) ^ 62 * 2 ^ 64 = 2 ^ 126 := by decide
      rw [hp_eq1, h] at h126; omega
    have hprod_eq : prod = 2 ^ 106 := by
      have h1 : prod * 2 ^ 20 = 2 ^ 126 := by rw [← hval, hp_eq1, hp_eq2]
      have h2 : (2 : Nat) ^ 126 = 2 ^ 106 * 2 ^ 20 := by decide
      exact Nat.eq_of_mul_eq_mul_right (by decide : 0 < 2 ^ 20) (by rw [h1, h2])
    rw [hp_eq1, hp_eq2, hprod_eq]
    refine ⟨by decide, by decide, by decide, ⟨2 ^ 106, by decide⟩, ?_⟩
    rw [show (2 ^ 62 / 4 * 2 ^ 64 + (0 / 4 ||| 2 ^ 62 % 4 * 2 ^ 62) : Nat) = 2 ^ 124 by decide,
        rat_two_pow_nat 124, rat_two_pow_nat 106, rat_two_pow_add, rat_two_pow_add]
    congr 1; omega
  · by_cases h61 : p_hi0 ≥ 2 ^ 61
    · simp only [h62, h61, ↓reduceIte]
      have hlo_div : p_lo0 / 2 < 2 ^ 63 := by omega
      have hor : p_lo0 / 2 ||| p_hi0 % 2 * 2 ^ 63 = p_hi0 % 2 * 2 ^ 63 + p_lo0 / 2 := by
        rw [Nat.or_comm]; exact or_eq_add_of_mul_pow hlo_div
      have hlo_even : 2 ∣ p_lo0 := by
        have hd2 : 2 ∣ p_hi0 * 2 ^ 64 + p_lo0 := Nat.dvd_trans (by decide : 2 ∣ 2 ^ 18) hdiv
        have hd1 : 2 ∣ p_hi0 * 2 ^ 64 := ⟨p_hi0 * 2 ^ 63, by
          rw [show (2 : Nat) ^ 64 = 2 ^ 63 * 2 by decide, ← Nat.mul_assoc,
              Nat.mul_comm _ 2]⟩
        exact (Nat.dvd_add_right hd1).mp hd2
      have hfull : p_hi0 / 2 * 2 ^ 64 + (p_hi0 % 2 * 2 ^ 63 + p_lo0 / 2) = prod * 2 ^ 19 := by
        have h1 : p_hi0 = 2 * (p_hi0 / 2) + p_hi0 % 2 := (Nat.div_add_mod p_hi0 2).symm
        have h2 : p_lo0 = 2 * (p_lo0 / 2) := (Nat.mul_div_cancel' hlo_even).symm
        have h2x : 2 * (p_hi0 / 2 * 2 ^ 64 + (p_hi0 % 2 * 2 ^ 63 + p_lo0 / 2)) =
            p_hi0 * 2 ^ 64 + p_lo0 := by
          have h63 : (2 : Nat) * 2 ^ 63 = 2 ^ 64 := by decide
          calc 2 * (p_hi0 / 2 * 2 ^ 64 + (p_hi0 % 2 * 2 ^ 63 + p_lo0 / 2))
              = 2 * (p_hi0 / 2) * 2 ^ 64 + p_hi0 % 2 * (2 * 2 ^ 63) + 2 * (p_lo0 / 2) := by
                  rw [Nat.mul_add, Nat.mul_add, ← Nat.mul_assoc,
                      Nat.mul_left_comm 2 (p_hi0 % 2) (2 ^ 63), Nat.add_assoc]
            _ = (2 * (p_hi0 / 2) + p_hi0 % 2) * 2 ^ 64 + 2 * (p_lo0 / 2) := by
                  rw [h63, Nat.add_mul]
            _ = p_hi0 * 2 ^ 64 + p_lo0 := by rw [← h1, ← h2]
        have h2y : 2 * (prod * 2 ^ 19) = prod * 2 ^ 20 := by
          have : (2 : Nat) * 2 ^ 19 = 2 ^ 20 := by decide
          rw [Nat.mul_left_comm, this]
        exact Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) (by rw [h2x, h2y, hval])
      have h63_64 : (2 : Nat) ^ 63 + 2 ^ 63 = 2 ^ 64 := by decide
      have hlo_lt_64 : p_hi0 % 2 * 2 ^ 63 + p_lo0 / 2 < 2 ^ 64 := by
        have : p_hi0 % 2 ≤ 1 := by omega
        have : p_hi0 % 2 * 2 ^ 63 ≤ 2 ^ 63 := Nat.mul_le_mul_right _ this
        omega
      refine ⟨by omega, by omega, by rw [hor]; exact hlo_lt_64,
              by rw [hor, hfull]; exact ⟨prod * 2, by
                rw [show (2 : Nat) ^ 19 = 2 ^ 18 * 2 by decide,
                    Nat.mul_left_comm (2 ^ 18) prod 2, ← Nat.mul_assoc]⟩, ?_⟩
      rw [hor, hfull, Rat.natCast_mul, rat_two_pow_nat 19, Rat.mul_assoc, rat_two_pow_add]
      congr 2; omega
    · simp only [h62, h61, ↓reduceIte]
      refine ⟨hlo_b, by omega, hlo_lt, hdiv, ?_⟩
      rw [hval, Rat.natCast_mul, rat_two_pow_nat 20, Rat.mul_assoc, rat_two_pow_add]
      congr 2; omega

private theorem normProd128_spec (ma mb : Nat) (pe0 : Int)
    (hma_lo : 2 ^ 52 ≤ ma) (hma_hi : ma ≤ 2 ^ 53)
    (hmb_lo : 2 ^ 52 ≤ mb) (hmb_hi : mb ≤ 2 ^ 53) :
    let res := normProd128 ma mb pe0
    2 ^ 60 ≤ res.1 ∧ res.1 < 2 ^ 61 ∧ res.2.1 < 2 ^ 64 ∧
    (2 ^ 18 ∣ (res.1 * 2 ^ 64 + res.2.1)) ∧
    ((res.1 * 2 ^ 64 + res.2.1 : Nat) : Rat) * (2 : Rat) ^ (res.2.2 - 124) =
      ((ma * mb : Nat) : Rat) * (2 : Rat) ^ (pe0 - 104) := by
  have hprod_lo : 2 ^ 104 ≤ ma * mb := by
    calc 2 ^ 104 = 2 ^ 52 * 2 ^ 52 := by decide
      _ ≤ ma * mb := Nat.mul_le_mul hma_lo hmb_lo
  have hprod_hi : ma * mb ≤ 2 ^ 106 := by
    calc ma * mb ≤ 2 ^ 53 * 2 ^ 53 := Nat.mul_le_mul hma_hi hmb_hi
      _ = 2 ^ 106 := by decide
  have hhi_lt : ma * mb / 2 ^ 64 < 2 ^ 43 := by
    rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos 64)]
    have : (2 : Nat) ^ 106 < 2 ^ 43 * 2 ^ 64 := by decide
    omega
  have hlo_lt : ma * mb % 2 ^ 64 < 2 ^ 64 := Nat.mod_lt _ (Nat.two_pow_pos 64)
  have hdiv44 : (ma * mb % 2 ^ 64) / 2 ^ 44 < 2 ^ 20 := by
    rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos 44)]
    have : (2 : Nat) ^ 64 = 2 ^ 20 * 2 ^ 44 := by decide
    omega
  have hlt64 : ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 < 2 ^ 64 := by
    have : (2 : Nat) ^ 43 * 2 ^ 20 + 2 ^ 20 ≤ 2 ^ 64 := by decide
    omega
  have hp_hi0 :
      ((ma * mb / 2 ^ 64 * 2 ^ 20) ||| ((ma * mb % 2 ^ 64) / 2 ^ 44)) % 2 ^ 64 =
      ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 := by
    rw [or_eq_add_of_mul_pow hdiv44, Nat.mod_eq_of_lt hlt64]
  have hp_lo0 : (ma * mb % 2 ^ 64 * 2 ^ 20) % 2 ^ 64 = (ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20 := by
    have h64 : (2 : Nat) ^ 64 = 2 ^ 44 * 2 ^ 20 := by decide
    rw [h64, Nat.mul_mod_mul_right]
  have hval :
      (ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44) * 2 ^ 64 +
        (ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20 =
      ma * mb * 2 ^ 20 := by
    have hps := Nat.div_add_mod (ma * mb) (2 ^ 64)
    have hls := Nat.div_add_mod (ma * mb % 2 ^ 64) (2 ^ 44)
    have h64 : (2 : Nat) ^ 64 = 2 ^ 44 * 2 ^ 20 := by decide
    calc _ = 2 ^ 64 * (ma * mb / 2 ^ 64) * 2 ^ 20 +
              (2 ^ 44 * (ma * mb % 2 ^ 64 / 2 ^ 44) + ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20 := by
              rw [Nat.add_mul, Nat.add_mul]
              have h1 : ma * mb / 2 ^ 64 * 2 ^ 20 * 2 ^ 64 =
                  2 ^ 64 * (ma * mb / 2 ^ 64) * 2 ^ 20 := by
                rw [Nat.mul_right_comm, Nat.mul_comm (ma * mb / 2 ^ 64) (2 ^ 64)]
              have h2 : ma * mb % 2 ^ 64 / 2 ^ 44 * 2 ^ 64 =
                  2 ^ 44 * (ma * mb % 2 ^ 64 / 2 ^ 44) * 2 ^ 20 := by
                have h64a : ma * mb % 2 ^ 64 / 2 ^ 44 * 2 ^ 64 =
                    ma * mb % 2 ^ 64 / 2 ^ 44 * (2 ^ 44 * 2 ^ 20) := congrArg _ h64
                rw [h64a, ← Nat.mul_assoc,
                    Nat.mul_comm (ma * mb % 2 ^ 64 / 2 ^ 44) (2 ^ 44)]
              rw [h1, h2, Nat.add_assoc]
      _ = (2 ^ 64 * (ma * mb / 2 ^ 64) + ma * mb % 2 ^ 64) * 2 ^ 20 := by
              rw [hls, ← Nat.add_mul]
      _ = ma * mb * 2 ^ 20 := by rw [hps]
  have h124 : 2 ^ 124 ≤ ma * mb * 2 ^ 20 := by
    calc (2 : Nat) ^ 124 = 2 ^ 104 * 2 ^ 20 := by decide
      _ ≤ ma * mb * 2 ^ 20 := Nat.mul_le_mul_right _ hprod_lo
  have h126 : ma * mb * 2 ^ 20 ≤ 2 ^ 126 := by
    calc ma * mb * 2 ^ 20 ≤ 2 ^ 106 * 2 ^ 20 := Nat.mul_le_mul_right _ hprod_hi
      _ = 2 ^ 126 := by decide
  have h60 : (2 : Nat) ^ 60 * 2 ^ 64 = 2 ^ 124 := by decide
  have h62 : (2 : Nat) ^ 62 * 2 ^ 64 = 2 ^ 126 := by decide
  have hlo_b : 2 ^ 60 ≤ ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 := by
    by_cases h : ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 < 2 ^ 60
    · exfalso
      have hmul := Nat.mul_le_mul_right (2 ^ 64)
        (by rw [← Nat.succ_eq_add_one]; exact h :
          ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 + 1 ≤ 2 ^ 60)
      rw [Nat.add_mul, Nat.one_mul, h60] at hmul
      have hrem_lt : (ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20 < 2 ^ 64 := by
        calc (ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20
            < 2 ^ 44 * 2 ^ 20 := Nat.mul_lt_mul_of_pos_right
                (Nat.mod_lt _ (Nat.two_pow_pos 44)) (by decide)
          _ = 2 ^ 64 := by decide
      have : (ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44) * 2 ^ 64 +
          (ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20 < 2 ^ 124 :=
        Nat.lt_of_lt_of_le (Nat.add_lt_add_left hrem_lt _) hmul
      exact Nat.not_lt_of_ge h124 (by rwa [← hval])
    · exact Nat.le_of_not_lt h
  have hhi_b : ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 ≤ 2 ^ 62 := by
    by_cases h : 2 ^ 62 < ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44
    · exfalso
      have hmul := Nat.mul_le_mul_right (2 ^ 64)
        (show 2 ^ 62 + 1 ≤ ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44 by omega)
      rw [Nat.add_mul, Nat.one_mul, h62] at hmul
      have hpos : 0 < (2 : Nat) ^ 64 := by decide
      have hgt : 2 ^ 126 < (ma * mb / 2 ^ 64 * 2 ^ 20 + (ma * mb % 2 ^ 64) / 2 ^ 44) * 2 ^ 64 +
          (ma * mb % 2 ^ 64 % 2 ^ 44) * 2 ^ 20 := by
        exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left hpos _) (Nat.le_trans hmul (Nat.le_add_right _ _))
      exact Nat.not_lt_of_ge h126 (by rwa [← hval])
    · exact Nat.le_of_not_lt h
  unfold normProd128; dsimp only
  rw [hp_hi0, hp_lo0]
  exact normProd128Core_spec _ _ (ma * mb) pe0
    (by rw [← hp_lo0]; exact Nat.mod_lt _ (Nat.two_pow_pos 64))
    hval
    (by rw [hval]; exact ⟨ma * mb * 4, by
      rw [show (2 : Nat) ^ 20 = 2 ^ 18 * 4 by decide,
          Nat.mul_left_comm (2 ^ 18) (ma * mb) 4, ← Nat.mul_assoc]⟩)
    hlo_b hhi_b (by rw [hval]; exact h126)

/-! ## Helper Stage 2: 128-bit right shift with sticky bit `align128` -/

def align128 (sm_hi sm_lo n : Nat) : Nat × Nat × Bool :=
  if n = 0 then (sm_hi, sm_lo, false)
  else if n < 64 then
    let stk0 := decide ((sm_lo * 2 ^ (64 - n)) % 2 ^ 64 ≠ 0)
    let lo' := (sm_lo / 2 ^ n) ||| ((sm_hi * 2 ^ (64 - n)) % 2 ^ 64)
    (sm_hi / 2 ^ n, lo', stk0)
  else if n < 128 then
    let k := n - 64
    let stk0 := decide (sm_lo ≠ 0) ||
      (decide (k > 0) && decide ((sm_hi * 2 ^ (64 - k)) % 2 ^ 64 ≠ 0))
    (0, sm_hi / 2 ^ k, stk0)
  else (0, 0, decide ((sm_hi ||| sm_lo) ≠ 0))

private theorem align128_spec (sm_hi sm_lo n : Nat)
    (hhi : sm_hi < 2 ^ 64) (hlo : sm_lo < 2 ^ 64) :
    let S := sm_hi * 2 ^ 64 + sm_lo
    let res := align128 sm_hi sm_lo n
    res.1 * 2 ^ 64 + res.2.1 = S / 2 ^ n ∧
    res.2.2 = decide (S % 2 ^ n ≠ 0) ∧
    res.1 < 2 ^ 64 ∧ res.2.1 < 2 ^ 64 := by
  intro S
  unfold align128
  by_cases hn0 : n = 0
  · subst hn0
    simp only [↓reduceIte, Nat.pow_zero, Nat.div_one, Nat.mod_one, ne_eq, not_true_eq_false,
               decide_false]
    exact ⟨rfl, trivial, hhi, hlo⟩
  · by_cases hn64 : n < 64
    · simp only [hn0, hn64, ↓reduceIte]
      have hpow64 : 2 ^ 64 = 2 ^ n * 2 ^ (64 - n) := by
        rw [← Nat.pow_add, Nat.add_sub_of_le (Nat.le_of_lt hn64)]
      have hpow64' : 2 ^ 64 = 2 ^ (64 - n) * 2 ^ n := by rw [hpow64, Nat.mul_comm]
      have hmod_hi : sm_hi * 2 ^ (64 - n) % 2 ^ 64 = sm_hi % 2 ^ n * 2 ^ (64 - n) := by
        rw [hpow64, Nat.mul_mod_mul_right]
      have hlo_div_lt : sm_lo / 2 ^ n < 2 ^ (64 - n) := by
        rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos n), ← hpow64']; exact hlo
      have hlo_or : sm_lo / 2 ^ n ||| sm_hi * 2 ^ (64 - n) % 2 ^ 64 =
          sm_hi % 2 ^ n * 2 ^ (64 - n) + sm_lo / 2 ^ n := by
        rw [Nat.or_comm, hmod_hi]; exact or_eq_add_of_mul_pow hlo_div_lt
      have hhi_split := (Nat.div_add_mod sm_hi (2 ^ n)).symm
      have hlo_split := (Nat.div_add_mod sm_lo (2 ^ n)).symm
      have hS_eq : S =
          (sm_hi / 2 ^ n * 2 ^ 64 + (sm_hi % 2 ^ n * 2 ^ (64 - n) + sm_lo / 2 ^ n)) * 2 ^ n +
          sm_lo % 2 ^ n := by
        dsimp only [S]
        have hm : sm_hi % 2 ^ n * 2 ^ 64 = sm_hi % 2 ^ n * 2 ^ (64 - n) * 2 ^ n := by
          rw [Nat.mul_assoc, ← hpow64']
        have h1 : (2 ^ n * (sm_hi / 2 ^ n) + sm_hi % 2 ^ n) * 2 ^ 64 +
            (2 ^ n * (sm_lo / 2 ^ n) + sm_lo % 2 ^ n) =
            (2 ^ n * (sm_hi / 2 ^ n) * 2 ^ 64 + sm_hi % 2 ^ n * 2 ^ 64) +
            (2 ^ n * (sm_lo / 2 ^ n) + sm_lo % 2 ^ n) := by rw [Nat.add_mul]
        have h2 : (sm_hi / 2 ^ n * 2 ^ 64 + (sm_hi % 2 ^ n * 2 ^ (64 - n) + sm_lo / 2 ^ n)) * 2 ^ n =
            2 ^ n * (sm_hi / 2 ^ n) * 2 ^ 64 + sm_hi % 2 ^ n * 2 ^ 64 + 2 ^ n * (sm_lo / 2 ^ n) := by
          rw [Nat.add_mul, Nat.add_mul, ← hm,
              Nat.mul_right_comm (sm_hi / 2 ^ n) (2 ^ 64) (2 ^ n),
              Nat.mul_comm (sm_hi / 2 ^ n) (2 ^ n),
              Nat.mul_comm (sm_lo / 2 ^ n) (2 ^ n), Nat.add_assoc]
        calc sm_hi * 2 ^ 64 + sm_lo
            = (2 ^ n * (sm_hi / 2 ^ n) + sm_hi % 2 ^ n) * 2 ^ 64 +
              (2 ^ n * (sm_lo / 2 ^ n) + sm_lo % 2 ^ n) := by rw [← hhi_split, ← hlo_split]
          _ = (2 ^ n * (sm_hi / 2 ^ n) * 2 ^ 64 + sm_hi % 2 ^ n * 2 ^ 64) +
              (2 ^ n * (sm_lo / 2 ^ n) + sm_lo % 2 ^ n) := h1
          _ = (2 ^ n * (sm_hi / 2 ^ n) * 2 ^ 64 + sm_hi % 2 ^ n * 2 ^ 64 +
              2 ^ n * (sm_lo / 2 ^ n)) + sm_lo % 2 ^ n := by rw [← Nat.add_assoc]
          _ = _ := by rw [← h2]
      have hrem_lt := Nat.mod_lt sm_lo (Nat.two_pow_pos n)
      have hdiv : S / 2 ^ n =
          sm_hi / 2 ^ n * 2 ^ 64 + (sm_hi % 2 ^ n * 2 ^ (64 - n) + sm_lo / 2 ^ n) := by
        rw [hS_eq, Nat.add_comm, Nat.add_mul_div_right _ _ (Nat.two_pow_pos n),
            Nat.div_eq_of_lt hrem_lt, Nat.zero_add]
      have hmod : S % 2 ^ n = sm_lo % 2 ^ n := by
        rw [hS_eq, Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hrem_lt]
      have hstk : decide (sm_lo * 2 ^ (64 - n) % 2 ^ 64 ≠ 0) = decide (S % 2 ^ n ≠ 0) := by
        rw [hmod]; simp [mul_pow_mod_zero_iff sm_lo n (Nat.le_of_lt hn64)]
      refine ⟨by rw [hlo_or, hdiv], hstk, Nat.lt_of_le_of_lt (Nat.div_le_self _ _) hhi, ?_⟩
      rw [hlo_or]
      have h1 := Nat.mod_lt sm_hi (Nat.two_pow_pos n)
      have h2 : (sm_hi % 2 ^ n + 1) * 2 ^ (64 - n) ≤ 2 ^ 64 := by
        calc (sm_hi % 2 ^ n + 1) * 2 ^ (64 - n) ≤ 2 ^ n * 2 ^ (64 - n) :=
              Nat.mul_le_mul_right _ h1
          _ = 2 ^ 64 := hpow64.symm
      rw [Nat.add_mul, Nat.one_mul] at h2; omega
    · by_cases hn128 : n < 128
      · simp only [hn0, hn64, hn128, ↓reduceIte]
        have hk64 : n - 64 < 64 := by omega
        have hpow_n : 2 ^ n = 2 ^ 64 * 2 ^ (n - 64) := by
          rw [← Nat.pow_add]; congr 1; omega
        have hS_eq : S =
            (sm_hi / 2 ^ (n - 64)) * 2 ^ n + (sm_hi % 2 ^ (n - 64) * 2 ^ 64 + sm_lo) := by
          have hhi_split := (Nat.div_add_mod sm_hi (2 ^ (n - 64))).symm
          dsimp only [S]; rw [hpow_n]
          calc sm_hi * 2 ^ 64 + sm_lo
              = (2 ^ (n - 64) * (sm_hi / 2 ^ (n - 64)) + sm_hi % 2 ^ (n - 64)) * 2 ^ 64 + sm_lo := by
                  rw [← hhi_split]
            _ = _ := by
                  rw [Nat.add_mul, Nat.add_assoc,
                      Nat.mul_right_comm (2 ^ (n - 64)) (sm_hi / 2 ^ (n - 64)) (2 ^ 64),
                      Nat.mul_comm (2 ^ (n - 64)) (2 ^ 64),
                      Nat.mul_comm (sm_hi / 2 ^ (n - 64)) (2 ^ 64 * 2 ^ (n - 64))]
        have hrem_lt : sm_hi % 2 ^ (n - 64) * 2 ^ 64 + sm_lo < 2 ^ n := by
          have h1 := Nat.mod_lt sm_hi (Nat.two_pow_pos (n - 64))
          have h2 : (sm_hi % 2 ^ (n - 64) + 1) * 2 ^ 64 ≤ 2 ^ (n - 64) * 2 ^ 64 :=
            Nat.mul_le_mul_right _ h1
          rw [Nat.add_mul, Nat.one_mul] at h2
          rw [hpow_n, Nat.mul_comm (2 ^ 64) (2 ^ (n - 64))]; omega
        have hdiv : S / 2 ^ n = sm_hi / 2 ^ (n - 64) := by
          rw [hS_eq, Nat.add_comm, Nat.add_mul_div_right _ _ (Nat.two_pow_pos n),
              Nat.div_eq_of_lt hrem_lt, Nat.zero_add]
        have hmod : S % 2 ^ n = sm_hi % 2 ^ (n - 64) * 2 ^ 64 + sm_lo := by
          rw [hS_eq, Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hrem_lt]
        have hstk :
            (decide (sm_lo ≠ 0) ||
              (decide (n - 64 > 0) && decide (sm_hi * 2 ^ (64 - (n - 64)) % 2 ^ 64 ≠ 0))) =
            decide (S % 2 ^ n ≠ 0) := by
          rw [hmod]
          have hm := mul_pow_mod_zero_iff sm_hi (n - 64) (Nat.le_of_lt hk64)
          by_cases hk0 : n - 64 = 0
          · simp [hk0, Nat.mod_one]
          · have hiff : sm_hi % 2 ^ (n - 64) * 2 ^ 64 + sm_lo ≠ 0 ↔
                sm_lo ≠ 0 ∨ sm_hi % 2 ^ (n - 64) ≠ 0 := by
              constructor
              · intro h; by_cases h1 : sm_lo = 0
                · right; intro h2; rw [h1, h2] at h; simp at h
                · left; exact h1
              · rintro (h | h)
                · omega
                · have := Nat.mul_le_mul_right (2 ^ 64) (Nat.pos_of_ne_zero h)
                  have := Nat.two_pow_pos 64; omega
            simp [Nat.pos_of_ne_zero hk0, hm, hiff]
        exact ⟨by simp [hdiv], hstk, Nat.two_pow_pos 64,
               Nat.lt_of_le_of_lt (Nat.div_le_self _ _) hhi⟩
      · simp only [hn0, hn64, hn128, ↓reduceIte]
        have hS_lt : S < 2 ^ n := by
          have h128 : S < 2 ^ 128 := by
            have h1 := Nat.mul_le_mul_right (2 ^ 64) (show sm_hi + 1 ≤ 2 ^ 64 by omega)
            have h2 : (2 : Nat) ^ 64 * 2 ^ 64 = 2 ^ 128 := by decide
            rw [Nat.add_mul, Nat.one_mul] at h1; dsimp only [S]; omega
          exact Nat.lt_of_lt_of_le h128 (Nat.pow_le_pow_right (by decide) (by omega))
        have hiff : (sm_hi ||| sm_lo) ≠ 0 ↔ S ≠ 0 := by
          have h1 := nat_or_eq_zero_iff sm_hi sm_lo
          have h2 : S = 0 ↔ sm_hi = 0 ∧ sm_lo = 0 := by
            dsimp only [S]
            constructor
            · intro h
              have hhi0 : sm_hi = 0 := by
                by_cases hne : sm_hi = 0
                · exact hne
                · exfalso
                  have := Nat.mul_le_mul_right (2 ^ 64) (Nat.pos_of_ne_zero hne)
                  have := Nat.two_pow_pos 64; omega
              rw [hhi0] at h; simp at h; exact ⟨hhi0, h⟩
            · rintro ⟨rfl, rfl⟩; simp
          constructor
          · intro hn h0; exact hn (h1.mpr (h2.mp h0))
          · intro hn h0; exact hn (h2.mpr (h1.mp h0))
        refine ⟨?_, ?_, Nat.two_pow_pos 64, Nat.two_pow_pos 64⟩
        · simp [Nat.div_eq_of_lt hS_lt]
        · rw [Nat.mod_eq_of_lt hS_lt]; exact decide_eq_decide.mpr hiff

/-! ## Helper Stage 3: Opaque-radix 128-bit add / borrow-adjusted subtract `addSubW` / `addSub128` -/

def addSubW (W b_hi b_lo sm_hi sm_lo : Nat) (sub_op stk : Bool) : Nat × Nat :=
  if !sub_op then
    let rl := (b_lo + sm_lo) % W
    let cy := if rl < b_lo then 1 else 0
    ((b_hi + sm_hi + cy) % W, rl)
  else if stk then
    let tl := (b_lo + W - sm_lo) % W
    let b1 := if b_lo < sm_lo then 1 else 0
    let b2 := if tl = 0 then 1 else 0
    ((b_hi + W - sm_hi - b1 - b2) % W, (tl + W - 1) % W)
  else
    let rl := (b_lo + W - sm_lo) % W
    let cy := if b_lo < sm_lo then 1 else 0
    ((b_hi + W - sm_hi - cy) % W, rl)

def addSub128 (b_hi b_lo sm_hi sm_lo : Nat) (sub_op stk : Bool) : Nat × Nat :=
  addSubW (2 ^ 64) b_hi b_lo sm_hi sm_lo sub_op stk

private theorem addSubW_spec (W b_hi b_lo sm_hi sm_lo : Nat) (sub_op stk : Bool)
    (hW : 2 ≤ W) (hbl : b_lo < W) (hsml : sm_lo < W) (hbh : b_hi < W) (hsmh : sm_hi < W)
    (hadd_fit : sub_op = false → (b_hi * W + b_lo) + (sm_hi * W + sm_lo) < W * W)
    (hsub_ge : sub_op = true → stk = false → sm_hi * W + sm_lo ≤ b_hi * W + b_lo)
    (hsub_stk : sub_op = true → stk = true → sm_hi * W + sm_lo + 2 * W + 1 ≤ b_hi * W + b_lo) :
    let res := addSubW W b_hi b_lo sm_hi sm_lo sub_op stk
    let B := b_hi * W + b_lo
    let Sq := sm_hi * W + sm_lo
    res.1 < W ∧ res.2 < W ∧
    res.1 * W + res.2 =
      if !sub_op then B + Sq else if stk then B - Sq - 1 else B - Sq := by
  have hWp : 0 < W := by omega
  unfold addSubW
  cases hsub : sub_op
  · simp only [Bool.not_false, ↓reduceIte]
    have hfit := hadd_fit hsub
    have hrl_lt := Nat.mod_lt (b_lo + sm_lo) hWp
    have hcy_eq : (b_lo + sm_lo) / W = if (b_lo + sm_lo) % W < b_lo then 1 else 0 := by
      by_cases hlt : b_lo + sm_lo < W
      · rw [Nat.div_eq_of_lt hlt, Nat.mod_eq_of_lt hlt, ite_eq_right (by omega)]
      · have hmod : (b_lo + sm_lo) % W = b_lo + sm_lo - W := by
          rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
        have hdiv : (b_lo + sm_lo) / W = 1 := by
          rw [Nat.div_eq_sub_div hWp (by omega), Nat.div_eq_of_lt (by omega)]
        rw [hdiv, hmod, ite_eq_left (by omega)]
    have hdiv := Nat.div_add_mod (b_lo + sm_lo) W
    have hsum_eq : (b_hi + sm_hi + (b_lo + sm_lo) / W) * W + (b_lo + sm_lo) % W =
        b_hi * W + b_lo + (sm_hi * W + sm_lo) := by
      rw [Nat.add_mul, Nat.add_mul]
      have : (b_lo + sm_lo) / W * W = W * ((b_lo + sm_lo) / W) := Nat.mul_comm _ _
      omega
    have hhi_lt : b_hi + sm_hi + (b_lo + sm_lo) / W < W :=
      Nat.lt_of_mul_lt_mul_right (by omega : (b_hi + sm_hi + (b_lo + sm_lo) / W) * W < W * W)
    refine ⟨Nat.mod_lt _ hWp, hrl_lt, ?_⟩
    rw [← hcy_eq, Nat.mod_eq_of_lt hhi_lt, hsum_eq]
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    cases hstk : stk
    · simp only [Bool.false_eq_true, ↓reduceIte]
      have hge := hsub_ge hsub hstk
      have hb_hi_ge : sm_hi + (if b_lo < sm_lo then 1 else 0) ≤ b_hi := by
        by_cases hlt : b_lo < sm_lo
        · simp only [hlt, ↓reduceIte]
          by_cases hc : b_hi < sm_hi + 1
          · exfalso; have := Nat.mul_le_mul_right W (show b_hi ≤ sm_hi by omega); omega
          · omega
        · simp only [hlt, ↓reduceIte, Nat.add_zero]
          by_cases hc : b_hi < sm_hi
          · exfalso
            have := Nat.mul_le_mul_right W (show b_hi + 1 ≤ sm_hi by omega)
            rw [Nat.add_mul, Nat.one_mul] at this; omega
          · omega
      have hhi_m : (b_hi + W - sm_hi - (if b_lo < sm_lo then 1 else 0)) % W =
          b_hi - sm_hi - (if b_lo < sm_lo then 1 else 0) := by
        have : b_hi + W - sm_hi - (if b_lo < sm_lo then 1 else 0) =
            W + (b_hi - sm_hi - (if b_lo < sm_lo then 1 else 0)) := by omega
        rw [this, Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
      refine ⟨Nat.mod_lt _ hWp, Nat.mod_lt _ hWp, ?_⟩
      rw [hhi_m]
      by_cases hlt : b_lo < sm_lo
      · have hrl := Nat.mod_eq_of_lt (by omega : b_lo + W - sm_lo < W)
        have hge1 : sm_hi + 1 ≤ b_hi := by simpa [hlt] using hb_hi_ge
        simp only [hlt, ↓reduceIte, hrl]
        have hadd : (b_hi - sm_hi - 1) * W + (b_lo + W - sm_lo) + (sm_hi * W + sm_lo) =
            b_hi * W + b_lo := by
          have he : b_hi - sm_hi - 1 + 1 + sm_hi = b_hi := by omega
          have hm : (b_hi - sm_hi - 1 + 1 + sm_hi) * W =
              (b_hi - sm_hi - 1) * W + W + sm_hi * W := by
            rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
          rw [he] at hm; omega
        omega
      · have hrl : (b_lo + W - sm_lo) % W = b_lo - sm_lo := by
          have : b_lo + W - sm_lo = W + (b_lo - sm_lo) := by omega
          rw [this, Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
        have hge0 : sm_hi ≤ b_hi := by simpa [hlt] using hb_hi_ge
        simp only [hlt, ↓reduceIte, hrl, Nat.sub_zero]
        have hadd : (b_hi - sm_hi) * W + (b_lo - sm_lo) + (sm_hi * W + sm_lo) =
            b_hi * W + b_lo := by
          have he : b_hi - sm_hi + sm_hi = b_hi := by omega
          have hm : (b_hi - sm_hi + sm_hi) * W = (b_hi - sm_hi) * W + sm_hi * W := Nat.add_mul _ _ _
          rw [he] at hm; omega
        omega
    · simp only [↓reduceIte]
      have hge := hsub_stk hsub hstk
      have hb_hi_gt : sm_hi + 2 ≤ b_hi := by
        by_cases hc : b_hi < sm_hi + 2
        · exfalso
          have := Nat.mul_le_mul_right W (show b_hi ≤ sm_hi + 1 by omega)
          rw [Nat.add_mul, Nat.one_mul] at this; omega
        · omega
      let tl := (b_lo + W - sm_lo) % W
      let b1 := if b_lo < sm_lo then 1 else 0
      let b2 := if tl = 0 then 1 else 0
      have hb12 : b1 + b2 ≤ 1 := by
        by_cases hlt : b_lo < sm_lo
        · have htl_v : tl = b_lo + W - sm_lo := Nat.mod_eq_of_lt (by omega)
          have htnz : tl ≠ 0 := by omega
          simp [b1, b2, hlt, htnz]
        · simp [b1, b2, hlt]; split <;> omega
      have hhi_m : (b_hi + W - sm_hi - b1 - b2) % W = b_hi - sm_hi - b1 - b2 := by
        have : b_hi + W - sm_hi - b1 - b2 = W + (b_hi - sm_hi - b1 - b2) := by omega
        rw [this, Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
      have hlo_eq : (tl + W - 1) % W = if tl = 0 then W - 1 else tl - 1 := by
        have htl_lt : tl < W := Nat.mod_lt _ hWp
        by_cases ht0 : tl = 0
        · simp [ht0, Nat.mod_eq_of_lt (by omega : W - 1 < W)]
        · simp only [ht0, ↓reduceIte]
          have : tl + W - 1 = W + (tl - 1) := by omega
          rw [this, Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
      refine ⟨Nat.mod_lt _ hWp, Nat.mod_lt _ hWp, ?_⟩
      change (b_hi + W - sm_hi - b1 - b2) % W * W + (tl + W - 1) % W = _
      rw [hhi_m, hlo_eq]
      have hadd : (b_hi - sm_hi - b1 - b2) * W +
          (if tl = 0 then W - 1 else tl - 1) + (sm_hi * W + sm_lo) + 1 =
          b_hi * W + b_lo := by
        by_cases hlt : b_lo < sm_lo
        · have htl_v : tl = b_lo + W - sm_lo := Nat.mod_eq_of_lt (by omega)
          have htnz : tl ≠ 0 := by omega
          have hb1v : b1 = 1 := by simp [b1, hlt]
          have hb2v : b2 = 0 := by simp [b2, htnz]
          rw [hb1v, hb2v, ite_eq_right htnz, Nat.sub_zero, htl_v]
          have he : b_hi - sm_hi - 1 + 1 + sm_hi = b_hi := by omega
          have hm : (b_hi - sm_hi - 1 + 1 + sm_hi) * W =
              (b_hi - sm_hi - 1) * W + W + sm_hi * W := by
            rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
          rw [he] at hm; omega
        · have htl_v : tl = b_lo - sm_lo := by
            have : b_lo + W - sm_lo = W + (b_lo - sm_lo) := by omega
            dsimp only [tl]; rw [this, Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
          have hb1v : b1 = 0 := by simp [b1, hlt]
          by_cases ht0 : tl = 0
          · have hb2v : b2 = 1 := by simp [b2, ht0]
            rw [hb1v, hb2v, ite_eq_left ht0, Nat.sub_zero]
            have he : b_hi - sm_hi - 1 + 1 + sm_hi = b_hi := by omega
            have hm : (b_hi - sm_hi - 1 + 1 + sm_hi) * W =
                (b_hi - sm_hi - 1) * W + W + sm_hi * W := by
              rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
            rw [he] at hm; omega
          · have hb2v : b2 = 0 := by simp [b2, ht0]
            rw [hb1v, hb2v, ite_eq_right ht0, Nat.sub_zero, Nat.sub_zero, htl_v]
            have he : b_hi - sm_hi + sm_hi = b_hi := by omega
            have hm : (b_hi - sm_hi + sm_hi) * W = (b_hi - sm_hi) * W + sm_hi * W :=
              Nat.add_mul _ _ _
            rw [he] at hm; omega
      omega

private theorem addSub128_spec (b_hi b_lo sm_hi sm_lo : Nat) (sub_op stk : Bool)
    (hbl : b_lo < 2 ^ 64) (hsml : sm_lo < 2 ^ 64)
    (hbh : b_hi < 2 ^ 64) (hsmh : sm_hi < 2 ^ 64)
    (hadd_fit : sub_op = false → (b_hi * 2 ^ 64 + b_lo) + (sm_hi * 2 ^ 64 + sm_lo) < 2 ^ 64 * 2 ^ 64)
    (hsub_ge : sub_op = true → stk = false → sm_hi * 2 ^ 64 + sm_lo ≤ b_hi * 2 ^ 64 + b_lo)
    (hsub_stk : sub_op = true → stk = true →
      sm_hi * 2 ^ 64 + sm_lo + 2 ^ 123 + 1 ≤ b_hi * 2 ^ 64 + b_lo) :
    let res := addSub128 b_hi b_lo sm_hi sm_lo sub_op stk
    let B := b_hi * 2 ^ 64 + b_lo
    let Sq := sm_hi * 2 ^ 64 + sm_lo
    res.1 < 2 ^ 64 ∧ res.2 < 2 ^ 64 ∧
    res.1 * 2 ^ 64 + res.2 =
      if !sub_op then B + Sq else if stk then B - Sq - 1 else B - Sq :=
  addSubW_spec (2 ^ 64) b_hi b_lo sm_hi sm_lo sub_op stk (by decide)
    hbl hsml hbh hsmh hadd_fit hsub_ge
    (fun hs hst =>
      Nat.le_trans (Nat.add_le_add_right (Nat.add_le_add_left (by decide : 2 * 2 ^ 64 ≤ 2 ^ 123) _) 1)
        (hsub_stk hs hst))

/-! ## Helper Stage 4: 128-bit CLZ normalization `norm128` -/

def norm128 (r_hi0 r_lo0 : Nat) : Nat × Nat × Nat :=
  if r_hi0 = 0 then
    let lz := clz64 (BitVec.ofNat 64 r_lo0)
    ((r_lo0 * 2 ^ lz) % 2 ^ 64, 0, 64 + lz)
  else
    let lz := clz64 (BitVec.ofNat 64 r_hi0)
    if lz > 0 then
      (((r_hi0 * 2 ^ lz) % 2 ^ 64) ||| (r_lo0 / 2 ^ (64 - lz)),
       (r_lo0 * 2 ^ lz) % 2 ^ 64, lz)
    else
      (r_hi0, r_lo0, 0)

private theorem norm128_spec (r_hi0 r_lo0 : Nat)
    (hhi : r_hi0 < 2 ^ 64) (hlo : r_lo0 < 2 ^ 64) (hnz : r_hi0 ≠ 0 ∨ r_lo0 ≠ 0) :
    let res := norm128 r_hi0 r_lo0
    res.1 * 2 ^ 64 + res.2.1 = (r_hi0 * 2 ^ 64 + r_lo0) * 2 ^ res.2.2 ∧
    2 ^ 63 ≤ res.1 ∧ res.1 < 2 ^ 64 ∧ res.2.1 < 2 ^ 64 ∧ res.2.2 ≤ 127 ∧
    2 ^ res.2.2 ∣ res.2.1 := by
  unfold norm128
  by_cases hh0 : r_hi0 = 0
  · subst hh0
    have hl_ne : r_lo0 ≠ 0 := by rcases hnz with h | h; exact absurd rfl h; exact h
    have hbv_ne : BitVec.ofNat 64 r_lo0 ≠ 0#64 := by
      intro h; have := congrArg BitVec.toNat h
      simp [BitVec.toNat_ofNat, Nat.mod_eq_of_lt hlo] at this; exact hl_ne this
    have ⟨hlz_le, hlow, hup⟩ := clz64_general (BitVec.ofNat 64 r_lo0) hbv_ne
    simp only [BitVec.toNat_ofNat, Nat.mod_eq_of_lt hlo] at hlow hup
    generalize clz64 (BitVec.ofNat 64 r_lo0) = lz at hlz_le hlow hup ⊢
    have hmul_lo : 2 ^ 63 ≤ r_lo0 * 2 ^ lz := by
      calc 2 ^ 63 = 2 ^ (63 - lz) * 2 ^ lz := by rw [← Nat.pow_add, Nat.sub_add_cancel hlz_le]
        _ ≤ r_lo0 * 2 ^ lz := Nat.mul_le_mul_right _ hlow
    have hmul_hi : r_lo0 * 2 ^ lz < 2 ^ 64 := by
      calc r_lo0 * 2 ^ lz < 2 ^ (64 - lz) * 2 ^ lz :=
            Nat.mul_lt_mul_of_pos_right hup (Nat.two_pow_pos _)
        _ = 2 ^ 64 := by rw [← Nat.pow_add, Nat.sub_add_cancel (by omega)]
    simp only [↓reduceIte, Nat.mod_eq_of_lt hmul_hi, Nat.add_zero, Nat.zero_mul, Nat.zero_add]
    refine ⟨?_, hmul_lo, hmul_hi, Nat.two_pow_pos 64, by omega, Nat.dvd_zero _⟩
    rw [Nat.pow_add, Nat.mul_comm (2 ^ 64) (2 ^ lz), ← Nat.mul_assoc]
  · have hbv_ne : BitVec.ofNat 64 r_hi0 ≠ 0#64 := by
      intro h; have := congrArg BitVec.toNat h
      simp [BitVec.toNat_ofNat, Nat.mod_eq_of_lt hhi] at this; exact hh0 this
    have ⟨hlz_le, hlow, hup⟩ := clz64_general (BitVec.ofNat 64 r_hi0) hbv_ne
    simp only [BitVec.toNat_ofNat, Nat.mod_eq_of_lt hhi] at hlow hup
    simp only [hh0, ↓reduceIte]
    generalize clz64 (BitVec.ofNat 64 r_hi0) = lz at hlz_le hlow hup ⊢
    by_cases hlz0 : lz > 0
    · simp only [hlz0, ↓reduceIte]
      have hmul_lo : 2 ^ 63 ≤ r_hi0 * 2 ^ lz := by
        calc 2 ^ 63 = 2 ^ (63 - lz) * 2 ^ lz := by rw [← Nat.pow_add, Nat.sub_add_cancel hlz_le]
          _ ≤ r_hi0 * 2 ^ lz := Nat.mul_le_mul_right _ hlow
      have hmul_hi : r_hi0 * 2 ^ lz < 2 ^ 64 := by
        calc r_hi0 * 2 ^ lz < 2 ^ (64 - lz) * 2 ^ lz :=
              Nat.mul_lt_mul_of_pos_right hup (Nat.two_pow_pos lz)
          _ = 2 ^ 64 := by rw [← Nat.pow_add, Nat.sub_add_cancel (by omega)]
      have hpow64 : 2 ^ 64 = 2 ^ lz * 2 ^ (64 - lz) := by
        rw [← Nat.pow_add, Nat.add_sub_of_le (by omega)]
      have hpow64' : 2 ^ 64 = 2 ^ (64 - lz) * 2 ^ lz := by rw [hpow64, Nat.mul_comm]
      have hlo_div_lt : r_lo0 / 2 ^ (64 - lz) < 2 ^ lz := by
        rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← hpow64]; exact hlo
      have hor_hi : r_hi0 * 2 ^ lz % 2 ^ 64 ||| r_lo0 / 2 ^ (64 - lz) =
          r_hi0 * 2 ^ lz + r_lo0 / 2 ^ (64 - lz) := by
        rw [Nat.mod_eq_of_lt hmul_hi]; exact or_eq_add_of_mul_pow hlo_div_lt
      have hlo_split : r_lo0 =
          r_lo0 / 2 ^ (64 - lz) * 2 ^ (64 - lz) + r_lo0 % 2 ^ (64 - lz) := by
        have := Nat.div_add_mod r_lo0 (2 ^ (64 - lz))
        rw [Nat.mul_comm] at this; exact this.symm
      have hlo_mod : r_lo0 * 2 ^ lz % 2 ^ 64 = r_lo0 % 2 ^ (64 - lz) * 2 ^ lz := by
        rw [hpow64', Nat.mul_mod_mul_right]
      have h_eq : (r_hi0 * 2 ^ lz + r_lo0 / 2 ^ (64 - lz)) * 2 ^ 64 +
          r_lo0 % 2 ^ (64 - lz) * 2 ^ lz = (r_hi0 * 2 ^ 64 + r_lo0) * 2 ^ lz := by
        calc _ = r_hi0 * 2 ^ lz * 2 ^ 64 +
              (r_lo0 / 2 ^ (64 - lz) * (2 ^ (64 - lz) * 2 ^ lz) +
               r_lo0 % 2 ^ (64 - lz) * 2 ^ lz) := by rw [Nat.add_mul, ← hpow64', Nat.add_assoc]
          _ = r_hi0 * 2 ^ 64 * 2 ^ lz +
              (r_lo0 / 2 ^ (64 - lz) * 2 ^ (64 - lz) + r_lo0 % 2 ^ (64 - lz)) * 2 ^ lz := by
                rw [Nat.add_mul, ← Nat.mul_assoc (r_lo0 / 2 ^ (64 - lz))]
                congr 1
                rw [Nat.mul_assoc r_hi0, Nat.mul_comm (2 ^ lz) (2 ^ 64), ← Nat.mul_assoc r_hi0]
          _ = _ := by rw [← hlo_split, Nat.add_mul]
      have hr_hi_lt : r_hi0 * 2 ^ lz + r_lo0 / 2 ^ (64 - lz) < 2 ^ 64 := by
        have h1 : (r_hi0 + 1) * 2 ^ lz ≤ 2 ^ 64 := by
          calc (r_hi0 + 1) * 2 ^ lz ≤ 2 ^ (64 - lz) * 2 ^ lz := Nat.mul_le_mul_right _ hup
            _ = 2 ^ 64 := hpow64'.symm
        rw [Nat.add_mul, Nat.one_mul] at h1; omega
      refine ⟨by rw [hor_hi, hlo_mod, h_eq],
              by rw [hor_hi]; exact Nat.le_trans hmul_lo (Nat.le_add_right _ _),
              by rw [hor_hi]; exact hr_hi_lt,
              Nat.mod_lt _ (Nat.two_pow_pos 64), by omega,
              by rw [hlo_mod]; exact ⟨r_lo0 % 2 ^ (64 - lz), Nat.mul_comm _ _⟩⟩
    · have hlz_eq : lz = 0 := by omega
      simp only [hlz0, ↓reduceIte, Nat.pow_zero, Nat.mul_one]
      exact ⟨trivial, by simpa [hlz_eq] using hlow, hhi, hlo, by omega, by simp⟩

/-! ## Helper Stage 5: Nearest-even rounding `roundNorm128Core` / `roundNorm128` -/

def roundNorm128Core (top0 : Nat) (round_bit sticky_tail : Bool) (e_res0 : Int) : Nat × Int :=
  if round_bit && (sticky_tail || decide ((top0 &&& 1) ≠ 0)) then
    let t1 := top0 + 1
    if t1 = 2 ^ 53 then (t1 / 2, e_res0 + 1) else (t1, e_res0)
  else
    (top0, e_res0)

def roundNorm128 (r_hi r_lo : Nat) (stk : Bool) (e_res0 : Int) : Nat × Int :=
  roundNorm128Core (r_hi / 2048) (decide ((r_hi &&& 0x400) ≠ 0))
    (decide ((r_hi &&& 0x3FF) ≠ 0) || decide (r_lo ≠ 0) || stk) e_res0

private theorem roundNorm128_spec (r_hi r_lo : Nat) (stk : Bool) (e_res0 : Int)
    (δs : Rat) (hrhi_lo : 2 ^ 63 ≤ r_hi) (hrhi_hi : r_hi < 2 ^ 64) (_hrlo_hi : r_lo < 2 ^ 64)
    (hδ0 : stk = false → δs = 0) (hδpos : stk = true → 0 < δs)
    (hδ_room : (r_lo : Rat) + δs < (2 : Rat) ^ (64 : Int)) :
    let res := roundNorm128 r_hi r_lo stk e_res0
    let top := res.1; let e_res := res.2
    let mag_q := (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127)
    2 ^ 52 ≤ top ∧ top < 2 ^ 53 ∧
    (e_res = e_res0 ∨ e_res = e_res0 + 1) ∧
    (let x := mag_q / (2 : Rat) ^ (e_res - 52)
     RoundInterval.NearEven x top ∧ (top = 2 ^ 52 → ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x)) := by
  let top0 := r_hi / 2048
  let rem_nat := r_hi % 2048 * 2 ^ 64 + r_lo
  let frac75 : Rat := (rem_nat : Rat) + δs
  have htop0_bnd : 2 ^ 52 ≤ top0 ∧ top0 < 2 ^ 53 := by omega
  have h2_75_pos : (0 : Rat) < (2 : Rat) ^ (75 : Int) := rat_two_pow_pos 75
  have h2_75_ne : (2 : Rat) ^ (75 : Int) ≠ 0 := by
    intro h; rw [h] at h2_75_pos; exact Rat.lt_irrefl h2_75_pos
  have hmag_div : (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) /
      (2 : Rat) ^ (e_res0 - 52) = (top0 : Rat) + frac75 / (2 : Rat) ^ (75 : Int) := by
    have hpow : (2 : Rat) ^ (e_res0 - 127) / (2 : Rat) ^ (e_res0 - 52) =
        1 / (2 : Rat) ^ (75 : Int) := by
      rw [rat_two_pow_sub, show (e_res0 - 127) - (e_res0 - 52) = -(75 : Int) by omega,
          show (1 : Rat) = (2 : Rat) ^ (0 : Int) by decide, rat_two_pow_sub]
      rfl
    have hsplit : r_hi * 2 ^ 64 + r_lo = top0 * 2 ^ 75 + rem_nat := by
      have hdm := Nat.div_add_mod r_hi 2048
      have h75 : (2 : Nat) ^ 75 = 2048 * 2 ^ 64 := by decide
      dsimp only [rem_nat]; rw [h75]
      calc r_hi * 2 ^ 64 + r_lo
          = (2048 * top0 + r_hi % 2048) * 2 ^ 64 + r_lo := by rw [hdm]
        _ = top0 * (2048 * 2 ^ 64) + (r_hi % 2048 * 2 ^ 64 + r_lo) := by
              rw [Nat.add_mul, Nat.add_assoc, Nat.mul_comm 2048 top0, Nat.mul_assoc]
    have hcast : ((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs =
        (top0 : Rat) * (2 : Rat) ^ (75 : Int) + frac75 := by
      rw [hsplit, rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat 75]
      dsimp only [frac75]; grind
    have h1 : (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) /
        (2 : Rat) ^ (e_res0 - 52) =
        (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) *
        ((2 : Rat) ^ (e_res0 - 127) / (2 : Rat) ^ (e_res0 - 52)) := by grind
    rw [h1, hpow, hcast]; grind
  have hrb_iff : decide ((r_hi &&& 0x400) ≠ 0) = true ↔ 2 ^ 10 ≤ r_hi % 2048 := by
    have hm : r_hi &&& 0x400 = r_hi / 2 ^ 10 % 2 * 2 ^ 10 := by
      rw [show (0x400 : Nat) = 2 ^ 10 by decide, nat_and_pow2]
    simp only [decide_eq_true_eq, hm]; omega
  have hst_iff : (decide ((r_hi &&& 0x3FF) ≠ 0) || decide (r_lo ≠ 0) || stk) = false ↔
      r_hi % 1024 = 0 ∧ r_lo = 0 ∧ stk = false := by
    have hm : r_hi &&& 0x3FF = r_hi % 1024 := by
      rw [show (0x3FF : Nat) = 2 ^ 10 - 1 by decide, nat_and_mask]
    simp only [hm, Bool.or_eq_false_iff, decide_eq_false_iff_not, Decidable.not_not]
    exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩
  have hδs_nn : 0 ≤ δs := by
    cases hs : stk
    · rw [hδ0 hs]; exact Rat.le_refl
    · exact Rat.le_of_lt (hδpos hs)
  have hfrac_nn : 0 ≤ frac75 / (2 : Rat) ^ (75 : Int) :=
    rat_div_nonneg' (by have := rat_natCast_le (Nat.zero_le rem_nat); dsimp only [frac75]; grind)
      h2_75_pos
  have hhalf_eq : (2 : Rat) ^ (74 : Int) / (2 : Rat) ^ (75 : Int) = 1 / 2 := by
    rw [rat_two_pow_sub, show (74 : Int) - 75 = -1 by omega, rat_two_pow_neg_one]
  have htop_even : (top0 &&& 1) = top0 % 2 := by
    rw [show (1 : Nat) = 2 ^ 1 - 1 by decide, nat_and_mask]
  have hcarry (f : Rat) (hf_ge : 1 / 2 ≤ f) (hf_lt : f < 1) (htop_eq : top0 + 1 = 2 ^ 53) :
      RoundInterval.NearEven (((top0 : Rat) + f) / 2) (2 ^ 52) ∧
      ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ ((top0 : Rat) + f) / 2 := by
    have htop_val : (top0 : Rat) = ((2 ^ 53 : Nat) : Rat) - 1 := by
      have : (top0 : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by
        rw [show (1 : Rat) = ((1 : Nat) : Rat) by rfl, ← rat_natCast_add']; exact_mod_cast htop_eq
      grind
    have h252 : ((2 ^ 52 : Nat) : Rat) = ((2 ^ 53 : Nat) : Rat) / 2 := by
      rw [show (2 ^ 53 : Nat) = 2 ^ 52 * 2 by decide, Rat.natCast_mul]
      have : ((2 : Nat) : Rat) = 2 := rfl
      rw [this]; grind
    exact ⟨Or.inl ⟨by grind, by grind⟩, by grind⟩
  have hne_lt (f : Rat) (hf0 : 0 ≤ f) (hlt : f < 1 / 2) :
      RoundInterval.NearEven ((top0 : Rat) + f) top0 :=
    Or.inl ⟨by grind, by grind⟩
  have hne_gt (f : Rat) (hgt : 1 / 2 < f) (hlt1 : f < 1) :
      RoundInterval.NearEven ((top0 : Rat) + f) (top0 + 1) := by
    have h1 : ((top0 + 1 : Nat) : Rat) = (top0 : Rat) + 1 := by
      rw [rat_natCast_add']; rfl
    exact Or.inl ⟨by rw [h1]; grind, by rw [h1]; grind⟩
  have hne_tie_even (f : Rat) (heq : f = 1 / 2) (hev : top0 % 2 = 0) :
      RoundInterval.NearEven ((top0 : Rat) + f) top0 :=
    Or.inr ⟨Or.inr (by grind), hev⟩
  have hne_tie_odd (f : Rat) (heq : f = 1 / 2) (hodd : top0 % 2 ≠ 0) :
      RoundInterval.NearEven ((top0 : Rat) + f) (top0 + 1) := by
    have h1 : ((top0 + 1 : Nat) : Rat) = (top0 : Rat) + 1 := by
      rw [rat_natCast_add']; rfl
    exact Or.inr ⟨Or.inl (by rw [h1]; grind), by omega⟩
  have hdiv2 (x : Rat) :
      x / ((2 : Rat) ^ (e_res0 - 52) * 2) = (x / (2 : Rat) ^ (e_res0 - 52)) / 2 := by
    have hp := rat_two_pow_pos (e_res0 - 52)
    have hne : (2 : Rat) ^ (e_res0 - 52) ≠ 0 := by
      intro h; rw [h] at hp; exact Rat.lt_irrefl hp
    grind
  have hhz : (2 : Rat) ^ (e_res0 + 1 - 52) = (2 : Rat) ^ (e_res0 - 52) * 2 := by
    rw [show e_res0 + 1 - 52 = (e_res0 - 52) + 1 by omega,
        RoundInterval.zpow_add' two_rat_pos]
    rfl
  have h74_r : ((2 ^ 74 : Nat) : Rat) = (2 : Rat) ^ (74 : Int) := rat_two_pow_nat 74
  dsimp only [roundNorm128]
  let rb := decide ((r_hi &&& 0x400) ≠ 0)
  let st := decide ((r_hi &&& 0x3FF) ≠ 0) || decide (r_lo ≠ 0) || stk
  have hrb_b : rb = true ↔ 2 ^ 10 ≤ r_hi % 2048 := hrb_iff
  have hst_b : st = false ↔ r_hi % 1024 = 0 ∧ r_lo = 0 ∧ stk = false := hst_iff
  change 2 ^ 52 ≤ (roundNorm128Core top0 rb st e_res0).1 ∧
    (roundNorm128Core top0 rb st e_res0).1 < 2 ^ 53 ∧
    ((roundNorm128Core top0 rb st e_res0).2 = e_res0 ∨
     (roundNorm128Core top0 rb st e_res0).2 = e_res0 + 1) ∧
    (RoundInterval.NearEven
      ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) /
        (2 : Rat) ^ ((roundNorm128Core top0 rb st e_res0).2 - 52))
      (roundNorm128Core top0 rb st e_res0).1 ∧
     ((roundNorm128Core top0 rb st e_res0).1 = 2 ^ 52 →
      ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤
      (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) /
        (2 : Rat) ^ ((roundNorm128Core top0 rb st e_res0).2 - 52)))
  unfold roundNorm128Core
  cases hrb : rb
  · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte]
    have hr10 : r_hi % 2048 < 1024 := by
      by_cases h : 2 ^ 10 ≤ r_hi % 2048
      · have := hrb_b.mpr h; simp [hrb] at this
      · omega
    have hhi_r : ((r_hi % 2048 : Nat) : Rat) * (2 : Rat) ^ (64 : Int) + (2 : Rat) ^ (64 : Int) ≤
        (2 : Rat) ^ (74 : Int) := by
      have h1 : (r_hi % 2048 + 1) * 2 ^ 64 ≤ 2 ^ 74 := by
        calc (r_hi % 2048 + 1) * 2 ^ 64 ≤ 1024 * 2 ^ 64 :=
              Nat.mul_le_mul_right _ (show r_hi % 2048 + 1 ≤ 1024 by omega)
          _ = 2 ^ 74 := by decide
      have hr := rat_natCast_le h1
      rw [Nat.add_mul, Nat.one_mul, rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat 64,
          rat_two_pow_nat 74] at hr
      exact hr
    have hfrac_lt : frac75 < (2 : Rat) ^ (74 : Int) := by
      have hf : frac75 = ((r_hi % 2048 : Nat) : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs) := by
        dsimp only [frac75, rem_nat]; rw [rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat 64]; grind
      rw [hf]; grind
    have hlt : frac75 / (2 : Rat) ^ (75 : Int) < 1 / 2 := by
      rw [← hhalf_eq]; exact rat_div_lt_of_lt_mul h2_75_pos (by
        have : (2 : Rat) ^ (74 : Int) / (2 : Rat) ^ (75 : Int) * (2 : Rat) ^ (75 : Int) =
            (2 : Rat) ^ (74 : Int) := by grind
        rw [this]; exact hfrac_lt)
    refine ⟨htop0_bnd.1, htop0_bnd.2, Or.inl trivial, ?_⟩
    rw [hmag_div]
    exact ⟨hne_lt _ hfrac_nn hlt, fun heq => by
      have h52 : (top0 : Rat) = ((2 ^ 52 : Nat) : Rat) := congrArg Nat.cast heq
      rw [h52]; grind⟩
  · cases hst : st
    · have h10 := hrb_b.mp hrb
      have ⟨hlow0, hrlo0, hstkf⟩ := hst_b.mp hst
      have hrem_eq : rem_nat = 2 ^ 74 := by
        have hm : r_hi % 2048 = 1024 := by omega
        dsimp only [rem_nat]; rw [hm, hrlo0]
      have heq : frac75 / (2 : Rat) ^ (75 : Int) = 1 / 2 := by
        rw [show frac75 = (2 : Rat) ^ (74 : Int) by
              dsimp only [frac75]; rw [hδ0 hstkf, hrem_eq, h74_r]; grind, hhalf_eq]
      by_cases hev : top0 % 2 = 0
      · have hd : decide ((top0 &&& 1) ≠ 0) = false := by
          rw [htop_even]; simp [hev]
        simp only [Bool.true_and, Bool.false_or, hd, Bool.false_eq_true, ↓reduceIte]
        refine ⟨htop0_bnd.1, htop0_bnd.2, Or.inl trivial, ?_⟩
        rw [hmag_div]
        exact ⟨hne_tie_even _ heq hev, fun ht => by
          have h52 : (top0 : Rat) = ((2 ^ 52 : Nat) : Rat) := congrArg Nat.cast ht
          rw [h52]; grind⟩
      · have hd : decide ((top0 &&& 1) ≠ 0) = true := by
          rw [htop_even]; simp [hev]
        simp only [Bool.true_and, Bool.false_or, hd, ↓reduceIte]
        by_cases hc2 : top0 + 1 = 2 ^ 53
        · simp only [hc2, ↓reduceIte, show (2 ^ 53 : Nat) / 2 = 2 ^ 52 by decide]
          refine ⟨by decide, by decide, Or.inr trivial, ?_⟩
          rw [hhz, hdiv2, hmag_div]
          have h12 : (1 : Rat) / 2 < 1 := by
            have h := rat_div_lt_one (by decide : (0 : Rat) < 2) (by decide : (1 : Rat) < 2)
            exact h
          have hc := hcarry (frac75 / (2 : Rat) ^ (75 : Int))
            (by rw [heq]; exact Rat.le_refl) (by rw [heq]; exact h12) hc2
          exact ⟨hc.1, fun _ => hc.2⟩
        · simp only [hc2, ↓reduceIte]
          refine ⟨by omega, by omega, Or.inl trivial, ?_⟩
          rw [hmag_div]
          exact ⟨hne_tie_odd _ heq hev, fun ht => by
            have h52 : (top0 : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) := by
              rw [show (1 : Rat) = ((1 : Nat) : Rat) by rfl, ← rat_natCast_add']
              exact congrArg Nat.cast ht
            grind⟩
    · have h10 := hrb_b.mp hrb
      have hrem_ge : 2 ^ 74 ≤ rem_nat := by
        calc (2 : Nat) ^ 74 = 1024 * 2 ^ 64 := by decide
          _ ≤ r_hi % 2048 * 2 ^ 64 := Nat.mul_le_mul_right _ h10
          _ ≤ rem_nat := Nat.le_add_right _ _
      have hgt_f : (2 : Rat) ^ (74 : Int) < frac75 := by
        cases hs : stk
        · have hne : r_hi % 1024 ≠ 0 ∨ r_lo ≠ 0 := by
            by_cases h1 : r_hi % 1024 = 0
            · right; intro h2; have := hst_b.mpr ⟨h1, h2, hs⟩; simp [hst] at this
            · left; exact h1
          have hrem_gt : 2 ^ 74 < rem_nat := by
            dsimp only [rem_nat]
            rcases hne with h | h
            · calc (2 : Nat) ^ 74 = 1024 * 2 ^ 64 := by decide
                _ < 1025 * 2 ^ 64 := by decide
                _ ≤ r_hi % 2048 * 2 ^ 64 :=
                    Nat.mul_le_mul_right _ (show 1025 ≤ r_hi % 2048 by omega)
                _ ≤ r_hi % 2048 * 2 ^ 64 + r_lo := Nat.le_add_right _ _
            · calc (2 : Nat) ^ 74 = 1024 * 2 ^ 64 := by decide
                _ ≤ r_hi % 2048 * 2 ^ 64 := Nat.mul_le_mul_right _ h10
                _ < r_hi % 2048 * 2 ^ 64 + r_lo :=
                    Nat.lt_add_of_pos_right (Nat.pos_of_ne_zero h)
          dsimp only [frac75]; rw [hδ0 hs, ← h74_r]
          have := rat_natCast_lt hrem_gt; grind
        · have hp := hδpos hs
          have hge_r : (2 : Rat) ^ (74 : Int) ≤ (rem_nat : Rat) := by
            rw [← h74_r]; exact rat_natCast_le hrem_ge
          dsimp only [frac75]; grind
      have hr_le : r_hi % 2048 < 2048 := Nat.mod_lt _ (by decide)
      have hhi_r : ((r_hi % 2048 : Nat) : Rat) * (2 : Rat) ^ (64 : Int) + (2 : Rat) ^ (64 : Int) ≤
          (2 : Rat) ^ (75 : Int) := by
        have h1 : (r_hi % 2048 + 1) * 2 ^ 64 ≤ 2 ^ 75 := by
          calc (r_hi % 2048 + 1) * 2 ^ 64 ≤ 2048 * 2 ^ 64 :=
                Nat.mul_le_mul_right _ (show r_hi % 2048 + 1 ≤ 2048 by omega)
            _ = 2 ^ 75 := by decide
        have hr := rat_natCast_le h1
        rw [Nat.add_mul, Nat.one_mul, rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat 64,
            rat_two_pow_nat 75] at hr
        exact hr
      have hfrac_lt : frac75 < (2 : Rat) ^ (75 : Int) := by
        have hf : frac75 = ((r_hi % 2048 : Nat) : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs) := by
          dsimp only [frac75, rem_nat]; rw [rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat 64]; grind
        rw [hf]; grind
      have hgt_r : 1 / 2 < frac75 / (2 : Rat) ^ (75 : Int) := by
        rw [← hhalf_eq]; exact rat_lt_div_of_mul_lt h2_75_pos (by
          have : (2 : Rat) ^ (74 : Int) / (2 : Rat) ^ (75 : Int) * (2 : Rat) ^ (75 : Int) =
              (2 : Rat) ^ (74 : Int) := by grind
          rw [this]; exact hgt_f)
      have hlt1_r : frac75 / (2 : Rat) ^ (75 : Int) < 1 :=
        rat_div_lt_one h2_75_pos hfrac_lt
      simp only [Bool.true_and, Bool.true_or, ↓reduceIte]
      by_cases hc2 : top0 + 1 = 2 ^ 53
      · simp only [hc2, ↓reduceIte, show (2 ^ 53 : Nat) / 2 = 2 ^ 52 by decide]
        refine ⟨by decide, by decide, Or.inr trivial, ?_⟩
        rw [hhz, hdiv2, hmag_div]
        have hc := hcarry _ (Rat.le_of_lt hgt_r) hlt1_r hc2
        exact ⟨hc.1, fun _ => hc.2⟩
      · simp only [hc2, ↓reduceIte]
        refine ⟨by omega, by omega, Or.inl trivial, ?_⟩
        rw [hmag_div]
        exact ⟨hne_gt _ hgt_r hlt1_r, fun ht => by
          have h52 : (top0 : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) := by
            rw [show (1 : Rat) = ((1 : Nat) : Rat) by rfl, ← rat_natCast_add']
            exact congrArg Nat.cast ht
          grind⟩

/-! ## Exact model of `fma_exact_int` (`include/fp64_emu/detail/ufp64/pure_fallback.cuh`) -/

def normC (mc : Nat) (ec : Int) : Nat × Int :=
  if mc * 256 ≥ 2 ^ 61 then (mc * 256 / 2, ec + 1) else (mc * 256, ec)

private theorem normC_spec (mc : Nat) (ec : Int) (hlo : 2 ^ 52 ≤ mc) (hhi : mc ≤ 2 ^ 53) :
    let cp := normC mc ec
    2 ^ 60 ≤ cp.1 ∧ cp.1 < 2 ^ 61 ∧
    ((cp.1 * 2 ^ 64 : Nat) : Rat) * (2 : Rat) ^ (cp.2 - 124) =
      ((mc : Nat) : Rat) * (2 : Rat) ^ (ec - 52) := by
  unfold normC
  by_cases hc61 : mc * 256 ≥ 2 ^ 61
  · simp only [hc61, ↓reduceIte]
    have hmc_eq : mc = 2 ^ 53 := by
      have : mc * 256 ≤ 2 ^ 53 * 256 := Nat.mul_le_mul_right 256 hhi
      have : (2 : Nat) ^ 53 * 256 = 2 ^ 61 := by decide
      omega
    rw [hmc_eq]
    refine ⟨by decide, by decide, ?_⟩
    rw [show (2 ^ 53 * 256 / 2 * 2 ^ 64 : Nat) = 2 ^ 124 by decide,
        rat_two_pow_nat 124, rat_two_pow_nat 53, rat_two_pow_add, rat_two_pow_add]
    congr 1; omega
  · simp only [hc61, ↓reduceIte]
    refine ⟨by
      have : (2 : Nat) ^ 52 * 256 = 2 ^ 60 := by decide
      have := Nat.mul_le_mul_right 256 hlo; omega, by omega, ?_⟩
    rw [Nat.mul_assoc, Rat.natCast_mul, show (256 * 2 ^ 64 : Nat) = 2 ^ 72 by decide,
        rat_two_pow_nat 72, Rat.mul_assoc, rat_two_pow_add]
    congr 2; omega

/-- Signed `(m, exp)` constructor mirroring `s_res ? -m_u : m_u`. -/
def packSignedUfp64 (s_res : Bool) (m_u : BitVec 64) (e : Exp) : Ufp64 :=
  ⟨if s_res then 0#64 - m_u else m_u, e⟩

/-- Exact model of the subnormal/underflow branch of `fma_exact_int` (`detail/ufp64/pure_fallback.cuh`). -/
def ufp64FmaExactIntSubnormal (r_hi r_lo : Nat) (stk s_res : Bool) (e_res0 : Int) : Ufp64 :=
  let sub_sh := (-1022 - e_res0).toNat
  if sub_sh > 53 then
    packSignedUfp64 s_res kUfp64One .negInf
  else
    let rem_hi := r_hi % 2 ^ sub_sh
    let sub_stk := stk || decide (r_lo ≠ 0) || decide (rem_hi ≠ 0)
    let sub_hi := r_hi / 2 ^ sub_sh
    let top0 := sub_hi / 2048
    let round_bit := decide ((sub_hi &&& 0x400) ≠ 0)
    let sticky_tail := decide ((sub_hi &&& 0x3FF) ≠ 0) || sub_stk
    let top := if round_bit && (sticky_tail || decide ((top0 &&& 1) ≠ 0)) then top0 + 1 else top0
    if top = 0 then
      packSignedUfp64 s_res kUfp64One .negInf
    else
      let lz := clz64 (BitVec.ofNat 64 top)
      let m_u := BitVec.ofNat 64 top <<< (lz - 3)
      let e_sub : Int := -1074 + 63 - (lz : Int)
      packSignedUfp64 s_res m_u (.finite e_sub)

def ufp64FmaExactInt (P : Policy) (a b c : Ufp64) : Ufp64 :=
  let fallback := ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
    (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1)
  let zeroFallback :=
    let p_exp := a.exp.add b.exp
    if p_exp == .negInf && c.exp != .nan then
      if c.exp == .negInf then
        ⟨if ((a.m ^^^ b.m) ^^^ c.m).msb then kUfp64One else c.m, .negInf⟩
      else c
    else fallback
  match a.exp, b.exp, c.exp with
  | .finite ea, .finite eb, .finite ec =>
    if !(ea.natAbs < 1022 && eb.natAbs < 1022 && ec.natAbs < 1022) then
      zeroFallback
    else if ea + eb ≤ -1018 || ea + eb ≥ 1018 then
      fallback
    else
      let sa := a.m.msb
      let sb := b.m.msb
      let sc := c.m.msb
      let ma := (if sa then (0#64 - a.m) else a.m).toNat / 256
      let mb := (if sb then (0#64 - b.m) else b.m).toNat / 256
      let mc := (if sc then (0#64 - c.m) else c.m).toNat / 256
      let sp := xor sa sb
      let (p_hi, p_lo, pe) := normProd128 ma mb (ea + eb)
      let (c_hi, ce) := normC mc ec
      let c_bigger := decide (ce > pe) || (decide (ce = pe) && decide (c_hi > p_hi))
      let b_hi := if c_bigger then c_hi else p_hi
      let b_lo := if c_bigger then 0 else p_lo
      let sm_hi0 := if c_bigger then p_hi else c_hi
      let sm_lo0 := if c_bigger then p_lo else 0
      let n := (if c_bigger then ce - pe else pe - ce).toNat
      let e_big := if c_bigger then ce else pe
      let s_res := if c_bigger then sc else sp
      let sub_op := sp != sc
      let (sm_hi, sm_lo, stk) := align128 sm_hi0 sm_lo0 n
      let (r_hi0, r_lo0) := addSub128 b_hi b_lo sm_hi sm_lo sub_op stk
      if (r_hi0 ||| r_lo0) = 0 && !stk then
        ⟨kUfp64One, .negInf⟩
      else
        let (r_hi, r_lo, shift_total) := norm128 r_hi0 r_lo0
        let e_res0 := e_big + 3 - (shift_total : Int)
        if e_res0 < -1022 then
          ufp64FmaExactIntSubnormal r_hi r_lo stk s_res e_res0
        else
          let (top, e_res) := roundNorm128 r_hi r_lo stk e_res0
          if e_res ≥ 1024 then
            packSignedUfp64 s_res kUfp64One .posInf
          else
            let m_u := BitVec.ofNat 64 (top * 256)
            packSignedUfp64 s_res m_u (.finite e_res)
  | _, _, _ => zeroFallback

/-- Exact model of `fma(ufp64, ufp64, ufp64)` without inline exact-tie resolution (`detail/ufp64/fma.cuh`). -/
def ufp64PureFma (P : Policy) (a b c : Ufp64) (warpCold1 : Bool) : Ufp64 :=
  let x := Ufp64Proofs.Mul.ufp64MulHi96 a.m b.m
  let p := x.top
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let diff := p_exp.sub c.exp
  let swap := diff.lt (.finite 0)
  let n := diff.shiftCount
  let small := if swap then p else c.m
  let big := if swap then c.m else p
  let sf := ufp64Fma96Sum big small x.mid n swap
  let e := p_exp.maxNaN c.exp
  let r0 : Ufp64 := ufp64FmaPack sf e
  if warpCold1 then
    let zeros := e == .negInf
    let r1 : Ufp64 := if zeros then ⟨if (p ^^^ c.m).msb then kUfp64One else c.m, e⟩ else r0
    if ufp64FmaCold1 a b c && !zeros then
      ufp64FmaExactInt P a b c
    else r1
  else r0

/-! ## Top-level composition theorem -/

private theorem cast_mag_eq (x : BitVec 64) (mx : Nat) (ex : Int)
    (hmx : mx * 256 = x.toInt.natAbs) (hxs : x.msb = true ↔ x.toInt < 0) :
    (x.toInt : Rat) * (2 : Rat) ^ (ex - 60) =
      (if x.msb then -1 else 1) * ((mx : Rat) * (2 : Rat) ^ (ex - 52)) := by
  have hmx_r : (x.toInt.natAbs : Rat) = (mx : Rat) * (2 : Rat) ^ (8 : Int) := by
    have : (x.toInt.natAbs : Rat) = ((mx * 256 : Nat) : Rat) := by
      exact_mod_cast hmx.symm
    rw [this, Rat.natCast_mul]
    have h256 : ((256 : Nat) : Rat) = (2 : Rat) ^ (8 : Int) := by
      have : ((256 : Nat) : Rat) = ((2 ^ 8 : Nat) : Rat) := congrArg Nat.cast (by decide : 256 = 2 ^ 8)
      rw [this, rat_two_pow_nat 8]; rfl
    rw [h256]
  have hxi : (x.toInt : Rat) = (if x.msb then -1 else 1) * (x.toInt.natAbs : Rat) := by
    cases hs : x.msb
    · have hnn : 0 ≤ x.toInt := by
        by_cases hlt : x.toInt < 0
        · have := hxs.mpr hlt; simp [hs] at this
        · omega
      simp only [Bool.false_eq_true, ↓reduceIte, Rat.one_mul]
      exact_mod_cast (Int.natAbs_of_nonneg hnn).symm
    · have hneg : x.toInt < 0 := hxs.mp hs
      simp only [↓reduceIte]
      have : x.toInt = -(x.toInt.natAbs : Int) := by omega
      rw [show (x.toInt : Rat) = ((-(x.toInt.natAbs : Int) : Int) : Rat) by exact_mod_cast this,
          Rat.intCast_neg, Rat.intCast_natCast]; grind
  rw [hxi, hmx_r, Rat.mul_assoc, Rat.mul_assoc, rat_two_pow_add]; congr 3; omega

private theorem ratAbs_eq_if (q : Rat) :
    Ufp64Proofs.Cmp.ratAbs q = if q < 0 then -q else q := rfl

private theorem packSigned_zero_spec (s_res : Bool) :
    (packSignedUfp64 s_res kUfp64One .negInf).Valid ∧
    ufp64ToDouble (packSignedUfp64 s_res kUfp64One .negInf) =
      Spec.zero Format.binary64 s_res := by
  have hv : (packSignedUfp64 s_res kUfp64One .negInf).Valid := by
    cases s_res <;> simp [packSignedUfp64, Ufp64.Valid, kUfp64One] <;> decide
  refine ⟨hv, ?_⟩
  rw [ufp64ToDouble_negInf hv rfl]
  have hmsb : (packSignedUfp64 s_res kUfp64One .negInf).m.msb = s_res := by
    cases s_res <;> simp [packSignedUfp64, kUfp64One] <;> decide
  rw [hmsb]

private theorem packSigned_inf_spec (s_res : Bool) :
    (packSignedUfp64 s_res kUfp64One .posInf).Valid ∧
    ufp64ToDouble (packSignedUfp64 s_res kUfp64One .posInf) =
      Spec.inf Format.binary64 s_res := by
  have hv : (packSignedUfp64 s_res kUfp64One .posInf).Valid := by
    cases s_res <;> simp [packSignedUfp64, Ufp64.Valid, kUfp64One] <;> decide
  refine ⟨hv, ?_⟩
  rw [ufp64ToDouble_posInf hv rfl]
  have hmsb : (packSignedUfp64 s_res kUfp64One .posInf).m.msb = s_res := by
    cases s_res <;> simp [packSignedUfp64, kUfp64One] <;> decide
  rw [hmsb]

private theorem ufp64ToDouble_eq_encode_of_rat {u : Ufp64} {e : Int}
    (hv : u.Valid) (he : u.exp = .finite e) {s : Bool} {be frac : Nat}
    (hval : (Value.finite s be frac : Value Format.binary64).Valid)
    (hsig : (Value.finite s be frac : Value Format.binary64).sig ≠ 0)
    (hrat : (decode (f := Format.binary64) (ufp64ToDouble u)).rat =
            (Value.finite s be frac : Value Format.binary64).rat) :
    ufp64ToDouble u = encode (Value.finite s be frac : Value Format.binary64) := by
  have hf1 := (ufp64ToDouble_finite_isFinite hv he).1
  have hsr : ∀ b : Bool, Value.signRat b = if b then -1 else 1 := fun b => by cases b <;> rfl
  have hv_nz : (Value.finite s be frac : Value Format.binary64).rat ≠ 0 := by
    have hp := Rat.mul_pos (rat_natCast_pos (Nat.pos_of_ne_zero hsig)) (rat_two_pow_pos (Value.finite s be frac : Value Format.binary64).qexp)
    simp only [Value.rat, Value.toRat?, Option.getD_some, hsr]
    cases s <;> simp <;> grind
  have h1 := Ufp64Proofs.Round.roundBits_exact_f64 hf1 (by rwa [hrat])
  have hd_enc : decode (f := Format.binary64) (encode (Value.finite s be frac : Value Format.binary64)) =
      Value.finite s be frac := decode_encode hval
  have hf2 : Bits.isFinite (f := Format.binary64) (encode (Value.finite s be frac : Value Format.binary64)) = true := by
    simp [Bits.isFinite, hd_enc, Value.isFinite]
  have h2 := Ufp64Proofs.Round.roundBits_exact_f64 hf2 (by rwa [hd_enc])
  rw [hrat] at h1
  rw [hd_enc] at h2
  exact h1.symm.trans h2

private theorem signed_mag_toInt (s_res : Bool) (m_u : BitVec 64)
    (hpos : 0 < m_u.toNat) (hlt : m_u.toNat < 2 ^ 63) :
    let m_out := if s_res then 0#64 - m_u else m_u
    m_out.toInt = (if s_res then -(m_u.toNat : Int) else (m_u.toNat : Int)) ∧
    m_out.toInt.natAbs = m_u.toNat := by
  dsimp only; cases s_res
  · simp only [Bool.false_eq_true, ↓reduceIte]
    have h1 := BitVec.toInt_eq_toNat_cond m_u
    have h2 : 2 * m_u.toNat < 2 ^ 64 := by omega
    simp only [h2, ↓reduceIte] at h1
    exact ⟨h1, by omega⟩
  · simp only [↓reduceIte]
    have h1 := BitVec.toInt_eq_toNat_cond (0#64 - m_u)
    have h2 : (0#64 - m_u).toNat = (2 ^ 64 - m_u.toNat) % 2 ^ 64 := by
      rw [BitVec.toNat_sub]; rfl
    rw [h2, Nat.mod_eq_of_lt (by omega : 2 ^ 64 - m_u.toNat < 2 ^ 64)] at h1
    have h3 : ¬ (2 * (2 ^ 64 - m_u.toNat) < 2 ^ 64) := by omega
    simp only [h3, ↓reduceIte] at h1
    exact ⟨by omega, by omega⟩

private theorem ufp64FmaExactIntSubnormal_spec
    (r_hi r_lo : Nat) (stk s_res : Bool) (e_res0 : Int) (δs q : Rat)
    (hrhi_lo : 2 ^ 63 ≤ r_hi) (hrhi_hi : r_hi < 2 ^ 64) (_hrlo_hi : r_lo < 2 ^ 64)
    (he_lt : e_res0 < -1022)
    (hδ0 : stk = false → δs = 0) (hδpos : stk = true → 0 < δs)
    (hδ_room : (r_lo : Rat) + δs < (2 : Rat) ^ (64 : Int))
    (hq_eq : q = (if s_res then -1 else 1) *
      ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127))) :
    let r := ufp64FmaExactIntSubnormal r_hi r_lo stk s_res e_res0
    r.Valid ∧ ufp64ToDouble r = (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 := by
  have h64p : (0 : Rat) < (2 : Rat) ^ (64 : Int) := rat_two_pow_pos 64
  have hmag_pos : (0 : Rat) < (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) := by
    have hδnn : 0 ≤ δs := by cases hs : stk; rw [hδ0 hs]; exact Rat.le_refl; exact Rat.le_of_lt (hδpos hs)
    have hrp : 0 < r_hi * 2 ^ 64 + r_lo := by have := Nat.two_pow_pos 64; omega
    have := rat_natCast_pos hrp; grind
  have hmag_q_pos : (0 : Rat) < (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) :=
    Rat.mul_pos hmag_pos (rat_two_pow_pos _)
  have hq_ne : q ≠ 0 := by rw [hq_eq]; cases s_res <;> simp <;> grind
  have hq_sgn : decide (q < 0) = s_res := by rw [hq_eq]; cases s_res <;> simp <;> grind
  have hq_abs : Ufp64Proofs.Cmp.ratAbs q =
      (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) := by
    rw [ratAbs_eq_if, hq_eq]; cases s_res <;> simp <;> grind
  have hq_emin : Format.binary64.emin - Format.binary64.fracBits = (-1074 : Int) := by decide
  have hmag_lt_top : (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) < (2 : Rat) ^ (128 : Int) := by
    have hrhi_le : (r_hi : Rat) + 1 ≤ (2 : Rat) ^ (64 : Int) := by
      have := rat_two_pow_nat 64
      have h1 : ((r_hi + 1 : Nat) : Rat) ≤ ((2 ^ 64 : Nat) : Rat) := rat_natCast_le hrhi_hi
      rw [rat_natCast_add'] at h1; grind
    have hsplit : ((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs =
        (r_hi : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs) := by
      rw [rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat 64]; grind
    have h128 : (2 : Rat) ^ (64 : Int) * (2 : Rat) ^ (64 : Int) = (2 : Rat) ^ (128 : Int) := by
      rw [rat_two_pow_add]; rfl
    have h2 : ((r_hi : Rat) + 1) * (2 : Rat) ^ (64 : Int) ≤ (2 : Rat) ^ (128 : Int) := by
      rw [← h128]; exact Rat.mul_le_mul_of_nonneg_right hrhi_le (Rat.le_of_lt h64p)
    grind
  unfold ufp64FmaExactIntSubnormal; dsimp only
  let sub_sh := (-1022 - e_res0).toNat
  have hsub_ge1 : 1 ≤ sub_sh := by omega
  by_cases hgt53 : sub_sh > 53
  · rw [ite_eq_left (by simpa [sub_sh] using hgt53)]
    have ⟨hv, hd⟩ := packSigned_zero_spec s_res
    refine ⟨hv, ?_⟩
    rw [hd, ← hq_sgn]
    refine (Ufp64Proofs.Round.roundBits_ne_underflow Format.binary64_wf (q := q)
      (by rw [hq_abs]; exact hmag_q_pos) ?_).symm
    rw [hq_emin, hq_abs]
    have hle_exp : (2 : Rat) ^ (128 : Int) * (2 : Rat) ^ (e_res0 - 127) ≤
        (1 / 2 : Rat) * (2 : Rat) ^ (-1074 : Int) := by
      rw [rat_two_pow_add, ← rat_two_pow_neg_one, rat_two_pow_add]
      have hk : 0 ≤ (-1 + -1074) - (128 + (e_res0 - 127)) := by omega
      have hsub_pow : (1 : Rat) ≤ (2 : Rat) ^ ((-1 + -1074) - (128 + (e_res0 - 127))) := by
        obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le hk
        rw [hn, Rat.zpow_natCast]
        exact one_le_two_pow_rat n
      have hmul := Rat.mul_le_mul_of_nonneg_left hsub_pow (Rat.le_of_lt (rat_two_pow_pos (128 + (e_res0 - 127))))
      rw [rat_two_pow_add] at hmul
      have heq_e : 128 + (e_res0 - 127) + (-1 + -1074 - (128 + (e_res0 - 127))) = -1 + -1074 := by omega
      rw [heq_e] at hmul; grind
    have hmul_lt := Rat.mul_lt_mul_of_pos_right hmag_lt_top (rat_two_pow_pos (e_res0 - 127))
    exact Rat.le_trans (Rat.le_of_lt hmul_lt) hle_exp
  · rw [ite_eq_right (by simpa [sub_sh] using hgt53)]
    have hsub_le53 : sub_sh ≤ 53 := by omega
    let rem_hi := r_hi % 2 ^ sub_sh
    let sub_hi := r_hi / 2 ^ sub_sh
    let sub_stk := stk || decide (r_lo ≠ 0) || decide (rem_hi ≠ 0)
    let top0 := sub_hi / 2048
    let round_bit := decide ((sub_hi &&& 0x400) ≠ 0)
    let sticky_tail := decide ((sub_hi &&& 0x3FF) ≠ 0) || sub_stk
    let top := if round_bit && (sticky_tail || decide ((top0 &&& 1) ≠ 0)) then top0 + 1 else top0
    have hsub_hi_eq : r_hi = sub_hi * 2 ^ sub_sh + rem_hi := by
      have := Nat.div_add_mod r_hi (2 ^ sub_sh)
      rw [Nat.mul_comm] at this; exact this.symm
    have hrem_hi_lt : rem_hi < 2 ^ sub_sh := Nat.mod_lt _ (Nat.two_pow_pos _)
    have htop0_eq : sub_hi = top0 * 2048 + sub_hi % 2048 := by
      have := Nat.div_add_mod sub_hi 2048; omega
    have hsh75 : (2 : Nat) ^ (75 + sub_sh) = 2048 * 2 ^ (64 + sub_sh) := by
      rw [show (75 + sub_sh) = 11 + (64 + sub_sh) by omega, Nat.pow_add]
    have hsh64s : (2 : Nat) ^ (64 + sub_sh) = 2 ^ sub_sh * 2 ^ 64 := by
      rw [Nat.add_comm, Nat.pow_add]
    let rem_nat : Nat := sub_hi % 2048 * 2 ^ (64 + sub_sh) + rem_hi * 2 ^ 64 + r_lo
    let frac : Rat := (rem_nat : Rat) + δs
    have hfrac_nn : 0 ≤ frac := by
      have hδnn : 0 ≤ δs := by cases hs : stk; rw [hδ0 hs]; exact Rat.le_refl; exact Rat.le_of_lt (hδpos hs)
      have := rat_natCast_le (Nat.zero_le rem_nat); grind
    have hden_pos : (0 : Rat) < (2 : Rat) ^ (75 + (sub_sh : Int)) := rat_two_pow_pos _
    have hcast64s : ((2 ^ (64 + sub_sh) : Nat) : Rat) = (2 : Rat) ^ (64 + (sub_sh : Int)) := by
      have := rat_two_pow_nat (64 + sub_sh); rwa [Int.natCast_add] at this
    have hcast75s : ((2 ^ (75 + sub_sh) : Nat) : Rat) = (2 : Rat) ^ (75 + (sub_sh : Int)) := by
      have := rat_two_pow_nat (75 + sub_sh); rwa [Int.natCast_add] at this
    have hcast74s : ((2 ^ (74 + sub_sh) : Nat) : Rat) = (2 : Rat) ^ (74 + (sub_sh : Int)) := by
      have := rat_two_pow_nat (74 + sub_sh); rwa [Int.natCast_add] at this
    have hfrac_lt : frac < (2 : Rat) ^ (75 + (sub_sh : Int)) := by
      have hsub_lt : (rem_hi : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs) <
          (2 : Rat) ^ (64 + (sub_sh : Int)) := by
        have h1 : ((rem_hi + 1 : Nat) : Rat) * (2 : Rat) ^ (64 : Int) ≤ (2 : Rat) ^ (64 + (sub_sh : Int)) := by
          rw [← hcast64s, hsh64s, Rat.natCast_mul, rat_two_pow_nat 64]
          exact Rat.mul_le_mul_of_nonneg_right (rat_natCast_le hrem_hi_lt) (Rat.le_of_lt h64p)
        rw [rat_natCast_add'] at h1; grind
      have htot : frac = ((sub_hi % 2048 : Nat) : Rat) * (2 : Rat) ^ (64 + (sub_sh : Int)) +
          ((rem_hi : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs)) := by
        dsimp only [frac, rem_nat]
        rw [rat_natCast_add', rat_natCast_add', Rat.natCast_mul, Rat.natCast_mul,
            hcast64s, rat_two_pow_nat 64]; grind
      have hm_lt : sub_hi % 2048 < 2048 := Nat.mod_lt _ (by decide)
      have h2 : ((sub_hi % 2048 + 1 : Nat) : Rat) * (2 : Rat) ^ (64 + (sub_sh : Int)) ≤
          (2 : Rat) ^ (75 + (sub_sh : Int)) := by
        rw [← hcast75s, hsh75, Rat.natCast_mul, hcast64s]
        exact Rat.mul_le_mul_of_nonneg_right (rat_natCast_le hm_lt) (Rat.le_of_lt (rat_two_pow_pos _))
      rw [rat_natCast_add'] at h2; grind
    have hq_sub_eq : Ufp64Proofs.Cmp.ratAbs q / (2 : Rat) ^ (-1074 : Int) =
        (top0 : Rat) + frac / (2 : Rat) ^ (75 + (sub_sh : Int)) := by
      rw [hq_abs, show ∀ a b c : Rat, a * b / c = a * (b / c) by intro a b c; grind, rat_two_pow_sub]
      have hexp_eq : e_res0 - 127 - (-1074) = -(75 + (sub_sh : Int)) := by omega
      rw [hexp_eq, show (2 : Rat) ^ (-(75 + (sub_sh : Int))) = 1 / (2 : Rat) ^ (75 + (sub_sh : Int)) by
        rw [show (1 : Rat) = (2 : Rat) ^ (0 : Int) from rfl, rat_two_pow_sub]; congr 1; omega]
      have hnum : ((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs =
          (top0 : Rat) * (2 : Rat) ^ (75 + (sub_sh : Int)) + frac := by
        dsimp only [frac, rem_nat]
        have hnat : r_hi * 2 ^ 64 + r_lo = top0 * 2 ^ (75 + sub_sh) +
            (sub_hi % 2048 * 2 ^ (64 + sub_sh) + rem_hi * 2 ^ 64 + r_lo) := by
          rw [hsh75, hsh64s]
          calc r_hi * 2 ^ 64 + r_lo
              = (sub_hi * 2 ^ sub_sh + rem_hi) * 2 ^ 64 + r_lo := by rw [hsub_hi_eq]
            _ = ((top0 * 2048 + sub_hi % 2048) * 2 ^ sub_sh + rem_hi) * 2 ^ 64 + r_lo := by
                  congr 4
            _ = top0 * (2048 * (2 ^ sub_sh * 2 ^ 64)) +
                (sub_hi % 2048 * (2 ^ sub_sh * 2 ^ 64) + rem_hi * 2 ^ 64 + r_lo) := by
                  simp only [Nat.add_mul, Nat.mul_assoc, Nat.add_assoc]
        rw [hnat, rat_natCast_add', Rat.natCast_mul, hcast75s]; grind
      rw [hnum]
      have hdp : (2 : Rat) ^ (75 + (sub_sh : Int)) ≠ 0 := by
        have hp := rat_two_pow_pos (75 + (sub_sh : Int)); grind
      grind
    have hhalf_eq : (2 : Rat) ^ (74 + (sub_sh : Int)) / (2 : Rat) ^ (75 + (sub_sh : Int)) = 1 / 2 := by
      rw [rat_two_pow_sub, show (74 + (sub_sh : Int)) - (75 + (sub_sh : Int)) = -1 by omega, rat_two_pow_neg_one]
    have hhalf_nat : (2 : Nat) ^ (74 + sub_sh) = 1024 * 2 ^ (64 + sub_sh) := by
      rw [show (74 + sub_sh) = 10 + (64 + sub_sh) by omega, Nat.pow_add]
    have hrb_b : round_bit = true ↔ 1024 ≤ sub_hi % 2048 := by
      dsimp only [round_bit]; rw [decide_eq_true_eq]
      have hbit : (sub_hi &&& 0x400 ≠ 0) ↔ sub_hi.testBit 10 = true := by
        constructor
        · intro h; by_cases ht : sub_hi.testBit 10 = true
          · exact ht
          · exfalso; apply h; apply Nat.eq_of_testBit_eq; intro i
            simp only [Nat.testBit_and, Nat.zero_testBit]
            by_cases hi10 : i = 10
            · subst hi10; simp [ht]
            · have : (0x400 : Nat).testBit i = false := by
                rw [show (0x400 : Nat) = 2 ^ 10 by decide, Nat.testBit_two_pow]
                simp [show 10 ≠ i from fun h => hi10 h.symm]
              simp [this]
        · intro ht h0; have := congrArg (·.testBit 10) h0
          simp [Nat.testBit_and, ht, show (0x400 : Nat).testBit 10 = true by rw [show (0x400 : Nat) = 2 ^ 10 by decide, Nat.testBit_two_pow]; simp] at this
      rw [hbit, Nat.testBit_eq_decide_div_mod_eq]; simp only [decide_eq_true_eq]
      have hd : sub_hi / 2 ^ 10 % 2 = 1 ↔ 1024 ≤ sub_hi % 2048 := by
        rw [show (2 : Nat) ^ 10 = 1024 by decide]; omega
      exact hd
    have hstk_b : sticky_tail = true ↔
        sub_hi % 1024 ≠ 0 ∨ rem_hi ≠ 0 ∨ r_lo ≠ 0 ∨ stk = true := by
      have hand : (sub_hi &&& 0x3FF) = sub_hi % 1024 := by
        have h := Nat.and_two_pow_sub_one_eq_mod sub_hi 10
        exact h
      have h1 : sticky_tail = true ↔ ((sub_hi &&& 0x3FF) ≠ 0 ∨ sub_stk = true) := by
        change (decide ((sub_hi &&& 0x3FF) ≠ 0) || sub_stk) = true ↔ _
        rw [Bool.or_eq_true, decide_eq_true_eq]
      have h2 : sub_stk = true ↔ (stk = true ∨ r_lo ≠ 0 ∨ rem_hi ≠ 0) := by
        change ((stk || decide (r_lo ≠ 0)) || decide (rem_hi ≠ 0)) = true ↔ _
        rw [Bool.or_eq_true, Bool.or_eq_true, decide_eq_true_eq, decide_eq_true_eq]
        exact ⟨fun h => by rcases h with (h | h) | h; exact Or.inl h; exact Or.inr (Or.inl h); exact Or.inr (Or.inr h),
               fun h => by rcases h with h | h | h; exact Or.inl (Or.inl h); exact Or.inl (Or.inr h); exact Or.inr h⟩
      rw [h1, hand, h2]
      exact ⟨fun h => by rcases h with h | h | h | h; exact Or.inl h; exact Or.inr (Or.inr (Or.inr h)); exact Or.inr (Or.inr (Or.inl h)); exact Or.inr (Or.inl h),
             fun h => by rcases h with h | h | h | h; exact Or.inl h; exact Or.inr (Or.inr (Or.inr h)); exact Or.inr (Or.inr (Or.inl h)); exact Or.inr (Or.inl h)⟩
    have hnear : RoundInterval.NearEven (Ufp64Proofs.Cmp.ratAbs q / (2 : Rat) ^ (-1074 : Int)) top ∧
        (top = 2 ^ 52 → sub_sh = 1 ∧ (2 ^ 52 : Nat) - 1 = top0 ∧ round_bit = true) := by
      have hne_lt (n : Nat) (f : Rat) (hf0 : 0 ≤ f) (hlt : f < 1 / 2) :
          RoundInterval.NearEven ((n : Rat) + f) n := Or.inl ⟨by grind, by grind⟩
      have hne_gt (n : Nat) (f : Rat) (hgt : 1 / 2 < f) (hlt1 : f < 1) :
          RoundInterval.NearEven ((n : Rat) + f) (n + 1) := by
        have h1 : ((n + 1 : Nat) : Rat) = (n : Rat) + 1 := by rw [rat_natCast_add']; rfl
        exact Or.inl ⟨by rw [h1]; grind, by rw [h1]; grind⟩
      have hne_te (n : Nat) (f : Rat) (heq : f = 1 / 2) (hev : n % 2 = 0) :
          RoundInterval.NearEven ((n : Rat) + f) n := Or.inr ⟨Or.inr (by grind), hev⟩
      have hne_to (n : Nat) (f : Rat) (heq : f = 1 / 2) (hodd : n % 2 ≠ 0) :
          RoundInterval.NearEven ((n : Rat) + f) (n + 1) := by
        have h1 : ((n + 1 : Nat) : Rat) = (n : Rat) + 1 := by rw [rat_natCast_add']; rfl
        exact Or.inr ⟨Or.inl (by rw [h1]; grind), by omega⟩
      have htop0_le : top0 < 2 ^ (53 - sub_sh) := by
        have h1 : r_hi < 2 ^ (11 + sub_sh) * 2 ^ (53 - sub_sh) := by
          rw [← Nat.pow_add, show (11 + sub_sh) + (53 - sub_sh) = 64 by omega]; exact hrhi_hi
        have h2 : top0 = r_hi / 2 ^ (11 + sub_sh) := by
          dsimp only [top0, sub_hi]
          rw [Nat.div_div_eq_div_mul, show (2 : Nat) ^ sub_sh * 2048 = 2 ^ (11 + sub_sh) by
            rw [Nat.pow_add, Nat.mul_comm]]
        rw [h2]; exact Nat.div_lt_of_lt_mul h1
      have htop0_lt52 : top0 < 2 ^ 52 :=
        Nat.lt_of_lt_of_le htop0_le (Nat.pow_le_pow_right (by decide) (by omega))
      rw [hq_sub_eq]
      by_cases hrb : round_bit = true
      · have h10 := hrb_b.mp hrb
        by_cases hst : sticky_tail = true
        · rw [show top = top0 + 1 by dsimp only [top]; simp [hrb, hst]]
          have hgt_f : (2 : Rat) ^ (74 + (sub_sh : Int)) < frac := by
            rw [← hcast74s, hhalf_nat]
            rcases hstk_b.mp hst with h1 | h2 | h3 | h4
            · have hm_gt : 1024 < sub_hi % 2048 := by omega
              have hnat : 1024 * 2 ^ (64 + sub_sh) < rem_nat := by
                dsimp only [rem_nat]
                have := Nat.mul_lt_mul_of_pos_right hm_gt (Nat.two_pow_pos (64 + sub_sh))
                omega
              have hδnn : 0 ≤ δs := by cases hs : stk; rw [hδ0 hs]; exact Rat.le_refl; exact Rat.le_of_lt (hδpos hs)
              have := rat_natCast_lt hnat; dsimp only [frac]; grind
            · have hnat : 1024 * 2 ^ (64 + sub_sh) < rem_nat := by
                dsimp only [rem_nat]
                have := Nat.mul_le_mul_right (2 ^ (64 + sub_sh)) h10
                have := Nat.mul_pos (Nat.pos_of_ne_zero h2) (Nat.two_pow_pos 64)
                omega
              have hδnn : 0 ≤ δs := by cases hs : stk; rw [hδ0 hs]; exact Rat.le_refl; exact Rat.le_of_lt (hδpos hs)
              have := rat_natCast_lt hnat; dsimp only [frac]; grind
            · have hnat : 1024 * 2 ^ (64 + sub_sh) < rem_nat := by
                dsimp only [rem_nat]
                have := Nat.mul_le_mul_right (2 ^ (64 + sub_sh)) h10
                omega
              have hδnn : 0 ≤ δs := by cases hs : stk; rw [hδ0 hs]; exact Rat.le_refl; exact Rat.le_of_lt (hδpos hs)
              have := rat_natCast_lt hnat; dsimp only [frac]; grind
            · have hnat : 1024 * 2 ^ (64 + sub_sh) ≤ rem_nat := by
                dsimp only [rem_nat]
                have := Nat.mul_le_mul_right (2 ^ (64 + sub_sh)) h10
                omega
              have := rat_natCast_le hnat; have := hδpos h4; dsimp only [frac]; grind
          have hgt_r : (1 / 2 : Rat) < frac / (2 : Rat) ^ (75 + (sub_sh : Int)) := by
            rw [← hhalf_eq]; exact by simpa [Rat.div_def] using Rat.mul_lt_mul_of_pos_right hgt_f (Rat.inv_pos.mpr hden_pos)
          have hlt1_r : frac / (2 : Rat) ^ (75 + (sub_sh : Int)) < 1 := rat_div_lt_one hden_pos hfrac_lt
          refine ⟨hne_gt top0 _ hgt_r hlt1_r, fun ht => ?_⟩
          have hs1 : sub_sh = 1 := by
            by_cases h : sub_sh = 1; exact h
            have : top0 < 2 ^ 51 := Nat.lt_of_lt_of_le htop0_le (Nat.pow_le_pow_right (by decide) (by omega))
            omega
          exact ⟨hs1, by omega, hrb⟩
        · have hstf : sticky_tail = false := Bool.eq_false_iff.mpr hst
          have hno : ¬(sub_hi % 1024 ≠ 0 ∨ rem_hi ≠ 0 ∨ r_lo ≠ 0 ∨ stk = true) :=
            fun h => hst (hstk_b.mpr h)
          have hrm0 : rem_hi = 0 := by
            by_cases h : rem_hi = 0; exact h; exact (hno (Or.inr (Or.inl h))).elim
          have hrlo0 : r_lo = 0 := by
            by_cases h : r_lo = 0; exact h; exact (hno (Or.inr (Or.inr (Or.inl h)))).elim
          have hstkf : stk = false := by
            cases hs : stk
            · rfl
            · exact (hno (Or.inr (Or.inr (Or.inr hs)))).elim
          have hδz : δs = 0 := hδ0 hstkf
          have hm1024 : sub_hi % 2048 = 1024 := by
            have hns : sub_hi % 1024 = 0 := by
              by_cases h : sub_hi % 1024 = 0; exact h; exact (hno (Or.inl h)).elim
            omega
          have heq : frac / (2 : Rat) ^ (75 + (sub_sh : Int)) = 1 / 2 := by
            have hfn : frac = (2 : Rat) ^ (74 + (sub_sh : Int)) := by
              dsimp only [frac, rem_nat]; rw [hrm0, hrlo0, hδz, hm1024]
              rw [← hcast74s, hhalf_nat]; simp only [Nat.zero_mul, Nat.add_zero, Rat.add_zero]
            rw [hfn, hhalf_eq]
          by_cases hodd : decide ((top0 &&& 1) ≠ 0) = true
          · have ht_eq1 : top = top0 + 1 := by
              dsimp only [top]
              have hcond : (round_bit && (sticky_tail || decide ((top0 &&& 1) ≠ 0))) = true := by
                rw [hrb, hstf, hodd]; rfl
              rw [ite_eq_left hcond]
            rw [ht_eq1]
            have ho : top0 % 2 = 1 := by
              have := decide_eq_true_eq.mp hodd
              have h1 := Nat.and_two_pow_sub_one_eq_mod top0 1; rw [show 2 ^ 1 - 1 = 1 by decide] at h1; omega
            refine ⟨hne_to top0 _ heq (by omega), fun ht => ?_⟩
            have hs1 : sub_sh = 1 := by
              by_cases h : sub_sh = 1; exact h
              have : top0 < 2 ^ 51 := Nat.lt_of_lt_of_le htop0_le (Nat.pow_le_pow_right (by decide) (by omega))
              omega
            exact ⟨hs1, by omega, hrb⟩
          · have hof : decide ((top0 &&& 1) ≠ 0) = false := Bool.eq_false_iff.mpr hodd
            have ht_eq0 : top = top0 := by dsimp only [top]; simp only [hrb, hstf, hof, Bool.false_or, Bool.and_false, Bool.false_eq_true, ↓reduceIte]
            rw [ht_eq0]
            have hev : top0 % 2 = 0 := by
              have h1 := Nat.and_two_pow_sub_one_eq_mod top0 1; rw [show 2 ^ 1 - 1 = 1 by decide] at h1
              have hz : top0 &&& 1 = 0 := by
                by_cases h : top0 &&& 1 = 0; exact h
                exfalso; exact hodd (decide_eq_true h)
              omega
            exact ⟨hne_te top0 _ heq hev, fun ht => by omega⟩
      · have hrbf : round_bit = false := Bool.eq_false_iff.mpr hrb
        have hm_lt1024 : sub_hi % 2048 < 1024 := by
          by_cases h : 1024 ≤ sub_hi % 2048; exfalso; exact hrb (hrb_b.mpr h); omega
        rw [show top = top0 by dsimp only [top]; simp [hrbf]]
        have hlt_f : frac < (2 : Rat) ^ (74 + (sub_sh : Int)) := by
          have hsub_lt : (rem_hi : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs) <
              (2 : Rat) ^ (64 + (sub_sh : Int)) := by
            have h1 : ((rem_hi + 1 : Nat) : Rat) * (2 : Rat) ^ (64 : Int) ≤ (2 : Rat) ^ (64 + (sub_sh : Int)) := by
              rw [← hcast64s, hsh64s, Rat.natCast_mul, rat_two_pow_nat 64]
              exact Rat.mul_le_mul_of_nonneg_right (rat_natCast_le hrem_hi_lt) (Rat.le_of_lt h64p)
            rw [rat_natCast_add'] at h1; grind
          have htot : frac = ((sub_hi % 2048 : Nat) : Rat) * (2 : Rat) ^ (64 + (sub_sh : Int)) +
              ((rem_hi : Rat) * (2 : Rat) ^ (64 : Int) + ((r_lo : Rat) + δs)) := by
            dsimp only [frac, rem_nat]
            rw [rat_natCast_add', rat_natCast_add', Rat.natCast_mul, Rat.natCast_mul,
                hcast64s, rat_two_pow_nat 64]; grind
          have h2 : ((sub_hi % 2048 + 1 : Nat) : Rat) * (2 : Rat) ^ (64 + (sub_sh : Int)) ≤
              (2 : Rat) ^ (74 + (sub_sh : Int)) := by
            rw [← hcast74s, hhalf_nat, Rat.natCast_mul, hcast64s]
            exact Rat.mul_le_mul_of_nonneg_right (rat_natCast_le hm_lt1024) (Rat.le_of_lt (rat_two_pow_pos _))
          rw [rat_natCast_add'] at h2; grind
        have hlt_r : frac / (2 : Rat) ^ (75 + (sub_sh : Int)) < 1 / 2 := by
          rw [← hhalf_eq]; exact by simpa [Rat.div_def] using Rat.mul_lt_mul_of_pos_right hlt_f (Rat.inv_pos.mpr hden_pos)
        have hnn_r : 0 ≤ frac / (2 : Rat) ^ (75 + (sub_sh : Int)) := rat_div_nonneg' hfrac_nn hden_pos
        exact ⟨hne_lt top0 _ hnn_r hlt_r, fun ht => by omega⟩
    have htop_le52 : top ≤ 2 ^ 52 := by
      have h1 : top0 < 2 ^ 52 := by
        have h2 : r_hi < 2 ^ (11 + sub_sh) * 2 ^ (53 - sub_sh) := by
          rw [← Nat.pow_add, show (11 + sub_sh) + (53 - sub_sh) = 64 by omega]; exact hrhi_hi
        have h3 : top0 = r_hi / 2 ^ (11 + sub_sh) := by
          dsimp only [top0, sub_hi]
          rw [Nat.div_div_eq_div_mul, show (2 : Nat) ^ sub_sh * 2048 = 2 ^ (11 + sub_sh) by
            rw [Nat.pow_add, Nat.mul_comm]]
        rw [h3]; exact Nat.lt_of_lt_of_le (Nat.div_lt_of_lt_mul h2) (Nat.pow_le_pow_right (by decide) (by omega))
      dsimp only [top]; split <;> omega
    by_cases htop0 : top = 0
    · rw [ite_eq_left (by simpa [top, top0, sub_hi, rem_hi, sub_stk, round_bit, sticky_tail, sub_sh] using htop0)]
      have ⟨hv, hd⟩ := packSigned_zero_spec s_res
      refine ⟨hv, ?_⟩
      rw [hd, ← hq_sgn]
      refine (Ufp64Proofs.Round.roundBits_ne_underflow Format.binary64_wf (q := q) (by rw [hq_abs]; exact hmag_q_pos) ?_).symm
      rw [hq_emin]
      have hn0 : RoundInterval.NearEven (Ufp64Proofs.Cmp.ratAbs q / (2 : Rat) ^ (-1074 : Int)) 0 := by
        rw [← htop0]; exact hnear.1
      have hle_half : Ufp64Proofs.Cmp.ratAbs q / (2 : Rat) ^ (-1074 : Int) ≤ 1 / 2 := by
        unfold RoundInterval.NearEven at hn0; grind
      have hpos_e := rat_two_pow_pos (-1074 : Int)
      have := Rat.mul_le_mul_of_nonneg_right hle_half (Rat.le_of_lt hpos_e)
      rwa [Rat.div_mul_cancel (by grind)] at this
    · rw [ite_eq_right (by simpa [top, top0, sub_hi, rem_hi, sub_stk, round_bit, sticky_tail, sub_sh] using htop0)]
      have htop_pos : 0 < top := Nat.pos_of_ne_zero htop0
      have htop_lt64 : top < 2 ^ 64 := Nat.lt_of_le_of_lt htop_le52 (by decide)
      have hbv_ne : BitVec.ofNat 64 top ≠ 0#64 := fun h0 => by
        have := congrArg BitVec.toNat h0
        simp [BitVec.toNat_ofNat, Nat.mod_eq_of_lt htop_lt64] at this; omega
      have ⟨hlz_le, hlow, hup⟩ := clz64_general (BitVec.ofNat 64 top) hbv_ne
      simp only [BitVec.toNat_ofNat, Nat.mod_eq_of_lt htop_lt64] at hlow hup
      let lz := clz64 (BitVec.ofNat 64 top)
      have hlz_lo : 11 ≤ lz := by
        by_cases h : 11 ≤ lz; exact h
        have h1 : 2 ^ 53 ≤ 2 ^ (63 - lz) := Nat.pow_le_pow_right (by decide) (by omega)
        have h2 : (2 : Nat) ^ 52 < 2 ^ 53 := by decide
        have h3 : 2 ^ (63 - lz) ≤ top := hlow
        omega
      let m_u := BitVec.ofNat 64 top <<< (lz - 3)
      let e_sub : Int := -1074 + 63 - (lz : Int)
      have hm_u_nat : m_u.toNat = top * 2 ^ (lz - 3) := by
        have hlt61 : top * 2 ^ (lz - 3) < 2 ^ 61 := by
          calc top * 2 ^ (lz - 3) < 2 ^ (64 - lz) * 2 ^ (lz - 3) := Nat.mul_lt_mul_of_pos_right hup (Nat.two_pow_pos _)
            _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
        rw [BitVec.toNat_shiftLeft, BitVec.toNat_ofNat, Nat.mod_eq_of_lt htop_lt64,
            Nat.shiftLeft_eq, Nat.mod_eq_of_lt (Nat.lt_trans hlt61 (by decide))]
      have hm_lo60 : 2 ^ 60 ≤ m_u.toNat := by
        rw [hm_u_nat]
        calc 2 ^ 60 = 2 ^ (63 - lz) * 2 ^ (lz - 3) := by rw [← Nat.pow_add]; congr 1; omega
          _ ≤ top * 2 ^ (lz - 3) := Nat.mul_le_mul_right _ hlow
      have hm_lt61 : m_u.toNat < 2 ^ 61 := by
        rw [hm_u_nat]
        calc top * 2 ^ (lz - 3) < 2 ^ (64 - lz) * 2 ^ (lz - 3) := Nat.mul_lt_mul_of_pos_right hup (Nat.two_pow_pos _)
          _ = 2 ^ 61 := by rw [← Nat.pow_add]; congr 1; omega
      have ⟨hm_int, hm_abs⟩ := signed_mag_toInt s_res m_u (by omega) (by omega)
      have hlow_zero : ((if s_res then 0#64 - m_u else m_u) &&& 0xFF#64) = 0#64 :=
        (ufp64_low8_zero_iff _).mpr (by
          rw [hm_abs, hm_u_nat]
          exact Nat.dvd_trans (show 256 ∣ 2 ^ (lz - 3) by
            rw [show (256 : Nat) = 2 ^ 8 by decide]; exact Nat.pow_dvd_pow 2 (by omega))
            (Nat.dvd_mul_left _ top))
      have hv_out : (packSignedUfp64 s_res m_u (.finite e_sub)).Valid := by
        simp only [packSignedUfp64, Ufp64.Valid, hm_abs, hlow_zero, true_and]
        refine ⟨hm_lo60, Nat.le_of_lt hm_lt61, by omega, by omega, fun h => by omega, fun _ => ?_⟩
        rw [hm_u_nat]
        have heq_s : (-1014 - e_sub).toNat = lz - 3 := by omega
        rw [heq_s]; exact Nat.dvd_mul_left _ top
      have hrat_out : (decode (f := Format.binary64)
          (ufp64ToDouble (packSignedUfp64 s_res m_u (.finite e_sub)))).rat =
          (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ (-1074 : Int)) := by
        have hm_int' : (packSignedUfp64 s_res m_u (.finite e_sub)).m.toInt =
            if s_res then -(m_u.toNat : Int) else (m_u.toNat : Int) := hm_int
        have hcast_m : (((if s_res then -(m_u.toNat : Int) else (m_u.toNat : Int)) : Int) : Rat) =
            (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ ((lz : Int) - 3)) := by
          have hlz_sub : ((lz - 3 : Nat) : Int) = (lz : Int) - 3 := by omega
          have hm_r : (m_u.toNat : Rat) = (top : Rat) * (2 : Rat) ^ ((lz : Int) - 3) := by
            rw [hm_u_nat, Rat.natCast_mul, rat_two_pow_nat, hlz_sub]
          cases s_res
          · simp only [Bool.false_eq_true, ↓reduceIte, Rat.intCast_natCast, Rat.one_mul, hm_r]
          · simp only [↓reduceIte, Rat.intCast_neg, Rat.intCast_natCast, Rat.neg_mul, Rat.one_mul, hm_r]
        have hrat_mid : (decode (f := Format.binary64)
            (ufp64ToDouble (packSignedUfp64 s_res m_u (.finite e_sub)))).rat =
            (((if s_res then -(m_u.toNat : Int) else (m_u.toNat : Int)) : Int) : Rat) * (2 : Rat) ^ (e_sub - 60) := by
          rw [ufp64ToDouble_rat hv_out rfl, hm_int']
        rw [hrat_mid, hcast_m, Rat.mul_assoc, Rat.mul_assoc, rat_two_pow_add]; congr 3; omega
      refine ⟨hv_out, ?_⟩
      by_cases htop52 : top = 2 ^ 52
      · have hval1 : (Value.finite s_res 1 0 : Value Format.binary64).Valid := ⟨by change 1 < 2047; decide, by change 0 < 2 ^ 52; decide⟩
        have hsig1 : (Value.finite s_res 1 0 : Value Format.binary64).sig = 2 ^ 52 := rfl
        have hrat1 : (Value.finite s_res 1 0 : Value Format.binary64).rat =
            (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ (-1074 : Int)) := by
          simp only [Value.rat, Value.toRat?, Option.getD_some, hsig1, htop52]
          have : (Value.finite s_res 1 0 : Value Format.binary64).qexp = -1074 := rfl
          rw [this]; cases s_res <;> simp [Value.signRat, Rat.mul_assoc]
        have henc := ufp64ToDouble_eq_encode_of_rat hv_out rfl hval1 (by rw [hsig1]; decide)
          (hrat_out.trans hrat1.symm)
        rw [henc, ← hq_sgn]
        refine (Ufp64Proofs.Round.roundBits_ne_normal Format.binary64_wf
          (be := 1) (m := 0) (by decide) (by decide) (by decide) ?_ (fun _ h => by omega)).symm
        have : ((1 : Nat) : Int) - Format.binary64.bias - Format.binary64.fracBits = -1074 := by decide
        rw [this, Nat.add_zero, show (2 : Nat) ^ Format.binary64.fracBits = 2 ^ 52 by rfl, ← htop52]; exact hnear.1
      · have htop_lt52 : top < 2 ^ 52 := by omega
        have hval0 : (Value.finite s_res 0 top : Value Format.binary64).Valid := ⟨by decide, htop_lt52⟩
        have hsig0 : (Value.finite s_res 0 top : Value Format.binary64).sig = top := by
          simp [Value.sig]
        have hrat0 : (Value.finite s_res 0 top : Value Format.binary64).rat =
            (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ (-1074 : Int)) := by
          simp only [Value.rat, Value.toRat?, Option.getD_some, hsig0]
          have : (Value.finite s_res 0 top : Value Format.binary64).qexp = -1074 := rfl
          rw [this]; cases s_res <;> simp [Value.signRat, Rat.mul_assoc]
        have henc := ufp64ToDouble_eq_encode_of_rat hv_out rfl hval0 (by rw [hsig0]; omega)
          (hrat_out.trans hrat0.symm)
        rw [henc, ← hq_sgn]
        refine (Ufp64Proofs.Round.roundBits_ne_subnormal Format.binary64_wf
          (m := top) htop_pos htop_lt52 ?_).symm
        rw [hq_emin]; exact hnear.1

private theorem ufp64ToDouble_zero_spec {u : Ufp64} (hv : u.Valid) (he : u.exp = .negInf) :
    Bits.isFinite (f := Format.binary64) (ufp64ToDouble u) = true ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).isZero = true ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat = 0 ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).sign = u.m.msb := by
  rw [ufp64ToDouble_negInf hv he]
  refine ⟨by cases u.m.msb <;> decide, by cases u.m.msb <;> decide, ?_,
    by cases u.m.msb <;> decide⟩
  unfold Spec.zero
  have hv0 : (Value.zero u.m.msb : Value Format.binary64).Valid := by
    cases u.m.msb <;> unfold Value.zero Value.Valid <;> decide
  rw [decode_encode hv0]; simp [Value.zero, Value.rat, Value.toRat?, Value.sig]

private theorem ufp64ToDouble_finite_sign {u : Ufp64} {e : Int}
    (hv : u.Valid) (he : u.exp = .finite e) :
    (decode (f := Format.binary64) (ufp64ToDouble u)).sign = u.m.msb := by
  have h := (ufp64ToDouble_finite_isFinite hv he).2.2
  have h2 : (decode (f := Format.binary64) (ufp64ToDouble u)).sign =
      Bits.sign (f := Format.binary64) (ufp64ToDouble u) := by
    rw [decode_eq_decodeFields]; unfold decodeFields
    split
    · split <;> rfl
    · rfl
  rw [h2, h]

private theorem ufp64FmaExactInt_zero_spec (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid)
    (hpe : a.exp.add b.exp = .negInf) (hc_nn : c.exp ≠ .nan) :
    let r := if c.exp == .negInf then
        ⟨if ((a.m ^^^ b.m) ^^^ c.m).msb then kUfp64One else c.m, .negInf⟩
      else c
    r.Valid ∧ bitsEq (ufp64ToDouble r)
      ((Spec.fma P Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  have hab_fin_zero :
      Bits.isFinite (f := Format.binary64) (ufp64ToDouble a) = true ∧
      Bits.isFinite (f := Format.binary64) (ufp64ToDouble b) = true ∧
      (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat = 0 ∧
      (decode (f := Format.binary64) (ufp64ToDouble a)).sign = a.m.msb ∧
      (decode (f := Format.binary64) (ufp64ToDouble b)).sign = b.m.msb := by
    cases hae : a.exp <;> cases hbe : b.exp <;> rw [hae, hbe] at hpe <;> simp [Exp.add] at hpe
    · have hfa := ufp64ToDouble_finite_isFinite ha hae
      have hzb := ufp64ToDouble_zero_spec hb hbe
      exact ⟨hfa.1, hzb.1, by rw [hzb.2.2.1, Rat.mul_zero],
             ufp64ToDouble_finite_sign ha hae, hzb.2.2.2⟩
    · have hza := ufp64ToDouble_zero_spec ha hae
      have hfb := ufp64ToDouble_finite_isFinite hb hbe
      exact ⟨hza.1, hfb.1, by rw [hza.2.2.1, Rat.zero_mul], hza.2.2.2,
             ufp64ToDouble_finite_sign hb hbe⟩
    · have hza := ufp64ToDouble_zero_spec ha hae
      have hzb := ufp64ToDouble_zero_spec hb hbe
      exact ⟨hza.1, hzb.1, by rw [hza.2.2.1, Rat.zero_mul], hza.2.2.2, hzb.2.2.2⟩
  rcases hab_fin_zero with ⟨ha_fin, hb_fin, hp_zero, ha_sgn, hb_sgn⟩
  cases hce : c.exp with
  | nan => exact absurd hce hc_nn
  | negInf =>
    have hzc := ufp64ToDouble_zero_spec hc hce
    have hspec := spec_fma_finite hP ha_fin hb_fin hzc.1
    have hv_one : Ufp64.Valid ⟨kUfp64One, .negInf⟩ := ⟨by decide, by decide, by decide⟩
    have hc_eq : (⟨c.m, .negInf⟩ : Ufp64) = c := by cases c; simp only at hce; subst hce; rfl
    dsimp only; simp only [beq_self_eq_true, ↓reduceIte]
    refine ⟨?_, Or.inr ?_⟩
    · split
      · exact hv_one
      · rw [hc_eq]; exact hc
    · rw [hspec]; dsimp only
      rw [hp_zero, hzc.2.2.1, Rat.add_zero, ite_eq_left rfl, hzc.2.1, ha_sgn, hb_sgn, hzc.2.2.2,
          BitVec.msb_xor, BitVec.msb_xor]
      have hone_msb : kUfp64One.msb = false := by decide
      cases ham : a.m.msb <;> cases hbm : b.m.msb <;> cases hcm : c.m.msb <;>
        (simp [hc_eq, ufp64ToDouble_negInf hc hce, ufp64ToDouble_negInf hv_one rfl, hcm, hone_msb]; try rfl)
  | finite ec =>
    have hfc := ufp64ToDouble_finite_isFinite hc hce
    have hspec := spec_fma_finite hP ha_fin hb_fin hfc.1
    have hrat_nz : (decode (f := Format.binary64) (ufp64ToDouble c)).rat ≠ 0 := by
      rw [ufp64ToDouble_rat hc hce]
      have hvc := hc; unfold Ufp64.Valid at hvc; rw [hce] at hvc
      have hm_nz : (c.m.toInt : Rat) ≠ 0 := by
        intro h; have : c.m.toInt = 0 := by exact_mod_cast h
        omega
      have hp_pos := rat_two_pow_pos (ec - 60)
      intro hm
      rcases Rat.mul_eq_zero.mp hm with h1 | h2
      · exact hm_nz h1
      · rw [h2] at hp_pos; exact Rat.lt_irrefl hp_pos
    have hne : ¬((Exp.finite ec == Exp.negInf) = true) := by simp
    dsimp only; rw [ite_eq_right hne]
    refine ⟨hc, Or.inr ?_⟩
    rw [hspec]; dsimp only
    rw [hp_zero, Rat.zero_add, ite_eq_right hrat_nz]
    exact (Ufp64Proofs.Add.roundBits_exact_bits (ufp64ToDouble c) hfc.1 hfc.2.1).symm
  | posInf =>
    have hne : ¬((Exp.posInf == Exp.negInf) = true) := by decide
    dsimp only; rw [ite_eq_right hne]
    refine ⟨hc, Or.inr ?_⟩
    have ha_nn : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = false :=
      Spec.isNaN_of_isFinite ha_fin
    have hb_nn : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = false :=
      Spec.isNaN_of_isFinite hb_fin
    have hc_inf := ufp64ToDouble_posInf hc hce
    have hc_nn' : Bits.isNaN (f := Format.binary64) (ufp64ToDouble c) = false := by
      rw [hc_inf]; cases c.m.msb <;> decide
    have ha_ni : (decode (f := Format.binary64) (ufp64ToDouble a)).isInf = false := by
      unfold Bits.isFinite Value.isFinite at ha_fin; unfold Value.isInf
      cases h : decode (f := Format.binary64) (ufp64ToDouble a) <;> rw [h] at ha_fin <;> simp at ha_fin ⊢
    have hb_ni : (decode (f := Format.binary64) (ufp64ToDouble b)).isInf = false := by
      unfold Bits.isFinite Value.isFinite at hb_fin; unfold Value.isInf
      cases h : decode (f := Format.binary64) (ufp64ToDouble b) <;> rw [h] at hb_fin <;> simp at hb_fin ⊢
    have hc_isInf : (decode (f := Format.binary64) (ufp64ToDouble c)).isInf = true := by
      rw [hc_inf]; cases c.m.msb <;> decide
    have hc_sgn : (decode (f := Format.binary64) (ufp64ToDouble c)).sign = c.m.msb := by
      rw [hc_inf]; cases c.m.msb <;> decide
    unfold Spec.fma Policy.unpack3
    rw [hP.no_flush_in]; dsimp only
    rw [hP.nan_lawful.nan3_none _ _ _ ha_nn hb_nn hc_nn']
    simp only [ha_ni, hb_ni, hc_isInf, hc_sgn, Bool.or_false, Bool.false_eq_true, ↓reduceIte,
      Bool.and_false]
    exact hc_inf

private theorem ufp64FmaExactInt_spec (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    let r := ufp64FmaExactInt P a b c
    r.Valid ∧ bitsEq (ufp64ToDouble r)
      ((Spec.fma P Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  have hfb :
      (ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1)).Valid ∧
      bitsEq (ufp64ToDouble (ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1)))
        ((Spec.fma P Format.binary64 .nearestEven
          (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) :=
    ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  have hzfb :
      let zf :=
        if a.exp.add b.exp == .negInf && c.exp != .nan then
          if c.exp == .negInf then
            ⟨if ((a.m ^^^ b.m) ^^^ c.m).msb then kUfp64One else c.m, .negInf⟩
          else c
        else ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
          (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1)
      zf.Valid ∧ bitsEq (ufp64ToDouble zf)
        ((Spec.fma P Format.binary64 .nearestEven
          (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
    dsimp only
    by_cases hcond : (a.exp.add b.exp == .negInf && c.exp != .nan) = true
    · rw [ite_eq_left hcond]
      simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hcond
      exact ufp64FmaExactInt_zero_spec P hP a b c ha hb hc hcond.1 hcond.2
    · rw [ite_eq_right hcond]; exact hfb
  cases hae : a.exp with
  | negInf | posInf | nan => unfold ufp64FmaExactInt; simpa [hae] using hzfb
  | finite ea =>
  cases hbe : b.exp with
  | negInf | posInf | nan => unfold ufp64FmaExactInt; simpa [hae, hbe] using hzfb
  | finite eb =>
  cases hce : c.exp with
  | negInf | posInf | nan => unfold ufp64FmaExactInt; simpa [hae, hbe, hce] using hzfb
  | finite ec =>
  unfold ufp64FmaExactInt
  simp only [hae, hbe, hce]
  by_cases hrange : !(ea.natAbs < 1022 && eb.natAbs < 1022 && ec.natAbs < 1022)
  · simp only [hrange, ↓reduceIte]
    simpa [hae, hbe, hce] using hzfb
  simp only [hrange, Bool.false_eq_true, ↓reduceIte]
  by_cases hper : ea + eb ≤ -1018 || ea + eb ≥ 1018
  · simp [hper, hfb]
  simp only [hper, Bool.false_eq_true, ↓reduceIte]

  have hva : 2 ^ 60 ≤ a.m.toInt.natAbs ∧ a.m.toInt.natAbs ≤ 2 ^ 61 ∧ (a.m &&& 0xFF#64) = 0#64 := by
    have h := ha; unfold Ufp64.Valid at h; rw [hae] at h; exact ⟨h.1, h.2.1, h.2.2.1⟩
  have hvb : 2 ^ 60 ≤ b.m.toInt.natAbs ∧ b.m.toInt.natAbs ≤ 2 ^ 61 ∧ (b.m &&& 0xFF#64) = 0#64 := by
    have h := hb; unfold Ufp64.Valid at h; rw [hbe] at h; exact ⟨h.1, h.2.1, h.2.2.1⟩
  have hvc : 2 ^ 60 ≤ c.m.toInt.natAbs ∧ c.m.toInt.natAbs ≤ 2 ^ 61 ∧ (c.m &&& 0xFF#64) = 0#64 := by
    have h := hc; unfold Ufp64.Valid at h; rw [hce] at h; exact ⟨h.1, h.2.1, h.2.2.1⟩
  have hspec := spec_fma_finite hP (ufp64ToDouble_finite_isFinite ha hae).1
    (ufp64ToDouble_finite_isFinite hb hbe).1 (ufp64ToDouble_finite_isFinite hc hce).1
  have ⟨hma_raw, hsa_iff⟩ := neg_bv64_toNat a.m hva.1 hva.2.1
  have ⟨hmb_raw, hsb_iff⟩ := neg_bv64_toNat b.m hvb.1 hvb.2.1
  have ⟨hmc_raw, hsc_iff⟩ := neg_bv64_toNat c.m hvc.1 hvc.2.1
  let ma := (if a.m.msb then (0#64 - a.m) else a.m).toNat / 256
  let mb := (if b.m.msb then (0#64 - b.m) else b.m).toNat / 256
  let mc := (if c.m.msb then (0#64 - c.m) else c.m).toNat / 256
  have hma_mul : ma * 256 = a.m.toInt.natAbs := by
    show (if a.m.msb then (0#64 - a.m) else a.m).toNat / 256 * 256 = _
    rw [hma_raw]; exact Nat.div_mul_cancel ((ufp64_low8_zero_iff a.m).mp hva.2.2)
  have hmb_mul : mb * 256 = b.m.toInt.natAbs := by
    show (if b.m.msb then (0#64 - b.m) else b.m).toNat / 256 * 256 = _
    rw [hmb_raw]; exact Nat.div_mul_cancel ((ufp64_low8_zero_iff b.m).mp hvb.2.2)
  have hmc_mul : mc * 256 = c.m.toInt.natAbs := by
    show (if c.m.msb then (0#64 - c.m) else c.m).toNat / 256 * 256 = _
    rw [hmc_raw]; exact Nat.div_mul_cancel ((ufp64_low8_zero_iff c.m).mp hvc.2.2)
  have h52_60 : (2 : Nat) ^ 52 * 256 = 2 ^ 60 := by decide
  have h53_61 : (2 : Nat) ^ 53 * 256 = 2 ^ 61 := by decide
  have hp_norm := normProd128_spec ma mb (ea + eb)
    (Nat.le_of_mul_le_mul_right (by rw [h52_60, hma_mul]; exact hva.1) (by decide : 0 < 256))
    (Nat.le_of_mul_le_mul_right (by rw [h53_61, hma_mul]; exact hva.2.1) (by decide : 0 < 256))
    (Nat.le_of_mul_le_mul_right (by rw [h52_60, hmb_mul]; exact hvb.1) (by decide : 0 < 256))
    (Nat.le_of_mul_le_mul_right (by rw [h53_61, hmb_mul]; exact hvb.2.1) (by decide : 0 < 256))
  generalize hnp_def : normProd128 ma mb (ea + eb) = np at hp_norm ⊢
  rcases np with ⟨p_hi, p_lo, pe⟩
  dsimp only at hp_norm ⊢
  have hc_norm := normC_spec mc ec
    (Nat.le_of_mul_le_mul_right (by rw [h52_60, hmc_mul]; exact hvc.1) (by decide : 0 < 256))
    (Nat.le_of_mul_le_mul_right (by rw [h53_61, hmc_mul]; exact hvc.2.1) (by decide : 0 < 256))
  let c_hi := (normC mc ec).1
  let ce := (normC mc ec).2
  have hc_norm : 2 ^ 60 ≤ c_hi ∧ c_hi < 2 ^ 61 ∧
      ((c_hi * 2 ^ 64 : Nat) : Rat) * (2 : Rat) ^ (ce - 124) =
        ((mc : Nat) : Rat) * (2 : Rat) ^ (ec - 52) := hc_norm
  let sp := xor a.m.msb b.m.msb
  let sc := c.m.msb
  have hsp_def : xor a.m.msb b.m.msb = sp := rfl
  have hsc_def : c.m.msb = sc := rfl
  have hp_rat :
      (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat =
      (if sp then -1 else 1) * (((p_hi * 2 ^ 64 + p_lo : Nat) : Rat) * (2 : Rat) ^ (pe - 124)) := by
    rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe,
        cast_mag_eq a.m ma ea hma_mul hsa_iff, cast_mag_eq b.m mb eb hmb_mul hsb_iff,
        hp_norm.2.2.2.2, Rat.natCast_mul,
        show (2 : Rat) ^ (ea + eb - 104) = (2 : Rat) ^ (ea - 52) * (2 : Rat) ^ (eb - 52) by
          rw [rat_two_pow_add]; congr 1; omega]
    rw [← hsp_def]
    cases a.m.msb <;> cases b.m.msb <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> grind
  have hc_rat : (decode (f := Format.binary64) (ufp64ToDouble c)).rat =
      (if sc then -1 else 1) * (((c_hi * 2 ^ 64 : Nat) : Rat) * (2 : Rat) ^ (ce - 124)) := by
    rw [ufp64ToDouble_rat hc hce, cast_mag_eq c.m mc ec hmc_mul hsc_iff, hsc_def, hc_norm.2.2]
  let c_bigger := decide (ce > pe) || (decide (ce = pe) && decide (c_hi > p_hi))
  let b_hi := if c_bigger then c_hi else p_hi
  let b_lo := if c_bigger then 0 else p_lo
  let sm_hi0 := if c_bigger then p_hi else c_hi
  let sm_lo0 := if c_bigger then p_lo else 0
  let n := (if c_bigger then ce - pe else pe - ce).toNat
  let e_big := if c_bigger then ce else pe
  let s_res := if c_bigger then sc else sp
  let sub_op := sp != sc
  have hcb_def : (decide (ce > pe) || (decide (ce = pe) && decide (c_hi > p_hi))) = c_bigger := rfl
  have hbhi_def : (if c_bigger then c_hi else p_hi) = b_hi := rfl
  have hblo_def : (if c_bigger then 0 else p_lo) = b_lo := rfl
  have hs0h_def : (if c_bigger then p_hi else c_hi) = sm_hi0 := rfl
  have hs0l_def : (if c_bigger then p_lo else 0) = sm_lo0 := rfl
  have hn_def : (if c_bigger then ce - pe else pe - ce).toNat = n := rfl
  have hebig_def : (if c_bigger then ce else pe) = e_big := rfl
  have hsr_def : (if c_bigger then sc else sp) = s_res := rfl
  have hsub_def : (sp != sc) = sub_op := rfl
  let B := b_hi * 2 ^ 64 + b_lo
  let S := sm_hi0 * 2 ^ 64 + sm_lo0
  have h64p : (0 : Nat) < 2 ^ 64 := by decide
  have h61_64 : (2 : Nat) ^ 61 < 2 ^ 64 := by decide
  have h124_eq : (2 : Nat) ^ 60 * 2 ^ 64 = 2 ^ 124 := by decide
  have h125_eq : (2 : Nat) ^ 61 * 2 ^ 64 = 2 ^ 125 := by decide
  have hB_lo : 2 ^ 124 ≤ B := by
    dsimp only [B]; rw [← hbhi_def, ← hblo_def]
    cases c_bigger
    · simp only [Bool.false_eq_true, ↓reduceIte]
      exact Nat.le_trans (by rw [← h124_eq]; exact Nat.mul_le_mul_right (2 ^ 64) hp_norm.1)
        (Nat.le_add_right _ _)
    · simp only [↓reduceIte, Nat.add_zero]
      rw [← h124_eq]; exact Nat.mul_le_mul_right (2 ^ 64) hc_norm.1
  have hB_hi : B < 2 ^ 125 := by
    dsimp only [B]; rw [← hbhi_def, ← hblo_def]
    cases c_bigger
    · simp only [Bool.false_eq_true, ↓reduceIte]
      have h1 := Nat.mul_le_mul_right (2 ^ 64) (Nat.succ_le_of_lt hp_norm.2.1)
      rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul, h125_eq] at h1
      exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left hp_norm.2.2.1 _) h1
    · simp only [↓reduceIte, Nat.add_zero]
      rw [← h125_eq]; exact Nat.mul_lt_mul_of_pos_right hc_norm.2.1 h64p
  have hS_lt : S < 2 ^ 125 := by
    dsimp only [S]; rw [← hs0h_def, ← hs0l_def]
    cases c_bigger
    · simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
      rw [← h125_eq]; exact Nat.mul_lt_mul_of_pos_right hc_norm.2.1 h64p
    · simp only [↓reduceIte]
      have h1 := Nat.mul_le_mul_right (2 ^ 64) (Nat.succ_le_of_lt hp_norm.2.1)
      rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul, h125_eq] at h1
      exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left hp_norm.2.2.1 _) h1
  have hsm_hi0_lt : sm_hi0 < 2 ^ 64 := by
    rw [← hs0h_def]; cases c_bigger
    · exact Nat.lt_trans hc_norm.2.1 h61_64
    · exact Nat.lt_trans hp_norm.2.1 h61_64
  have hsm_lo0_lt : sm_lo0 < 2 ^ 64 := by
    rw [← hs0l_def]; cases c_bigger
    · exact h64p
    · exact hp_norm.2.2.1
  have hb_hi_lt : b_hi < 2 ^ 64 := by
    rw [← hbhi_def]; cases c_bigger
    · exact Nat.lt_trans hp_norm.2.1 h61_64
    · exact Nat.lt_trans hc_norm.2.1 h61_64
  have hb_lo_lt : b_lo < 2 ^ 64 := by
    rw [← hblo_def]; cases c_bigger
    · exact hp_norm.2.2.1
    · exact h64p
  have hn_eq : (n : Int) = e_big - (if c_bigger then pe else ce) := by
    rw [← hn_def, ← hebig_def]
    cases hcb : c_bigger
    · rw [hcb] at hcb_def
      simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not] at hcb_def
      simp only [Bool.false_eq_true, ↓reduceIte]; omega
    · rw [hcb] at hcb_def
      simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hcb_def
      simp only [↓reduceIte]; omega
  have hB_ge_Sq : S / 2 ^ n ≤ B := by
    by_cases hn0 : n = 0
    · rw [hn0, Nat.pow_zero, Nat.div_one]
      dsimp only [B, S]; rw [← hbhi_def, ← hblo_def, ← hs0h_def, ← hs0l_def]
      cases hcb : c_bigger
      · rw [hcb] at hcb_def hn_def
        simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not] at hcb_def
        simp only [Bool.false_eq_true, ↓reduceIte] at hn_def ⊢
        have heq : pe = ce := Int.le_antisymm
          (Int.le_of_sub_nonpos (Int.toNat_eq_zero.mp (hn_def.trans hn0)))
          (Int.not_lt.mp hcb_def.1)
        have hle_c : c_hi ≤ p_hi := by
          rcases hcb_def.2 with hne | hle
          · exact absurd heq.symm hne
          · exact Nat.le_of_not_lt hle
        rw [Nat.add_zero]
        exact Nat.le_trans (Nat.mul_le_mul_right (2 ^ 64) hle_c) (Nat.le_add_right _ _)
      · rw [hcb] at hcb_def hn_def
        simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hcb_def
        simp only [↓reduceIte] at hn_def ⊢
        have hle : ce ≤ pe := Int.le_of_sub_nonpos (Int.toNat_eq_zero.mp (hn_def.trans hn0))
        have hlt_pc : p_hi < c_hi := by
          rcases hcb_def with hgt | ⟨_, hlt⟩
          · exact absurd hgt (Int.not_lt.mpr hle)
          · exact hlt
        have h1 := Nat.mul_le_mul_right (2 ^ 64) (Nat.succ_le_of_lt hlt_pc)
        rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul] at h1
        rw [Nat.add_zero]
        exact Nat.le_of_lt (Nat.lt_of_lt_of_le (Nat.add_lt_add_left hp_norm.2.2.1 _) h1)
    · have h2n : 2 ≤ 2 ^ n := by
        simpa using Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.pos_of_ne_zero hn0)
      have hdiv_le : S / 2 ^ n ≤ S / 2 := Nat.div_le_div_left h2n (by decide : 0 < 2)
      have h125_2 : (2 : Nat) ^ 125 = 2 * 2 ^ 124 := by decide
      have hS2 : S / 2 < 2 ^ 124 := Nat.div_lt_of_lt_mul (by rw [← h125_2]; exact hS_lt)
      exact Nat.le_trans hdiv_le (Nat.le_trans (Nat.le_of_lt hS2) hB_lo)
  have halign := align128_spec sm_hi0 sm_lo0 n hsm_hi0_lt hsm_lo0_lt
  let sm_hi := (align128 sm_hi0 sm_lo0 n).1
  let sm_lo := (align128 sm_hi0 sm_lo0 n).2.1
  let stk := (align128 sm_hi0 sm_lo0 n).2.2
  have halign : sm_hi * 2 ^ 64 + sm_lo = S / 2 ^ n ∧
      stk = decide (S % 2 ^ n ≠ 0) ∧ sm_hi < 2 ^ 64 ∧ sm_lo < 2 ^ 64 := halign
  have hstk_small : stk = true → S / 2 ^ n ≤ 2 ^ 106 ∧ n ≥ 19 := by
    intro hs
    have hrem : S % 2 ^ n ≠ 0 := by simpa [hs] using halign.2.1
    have hn_ge : n ≥ 19 := by
      cases hcb : c_bigger
      · by_cases hlt : n < 19
        · exfalso
          have hd : 2 ^ n ∣ S := by
            dsimp only [S]; rw [← hs0h_def, ← hs0l_def, hcb]
            simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
            exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega : n ≤ 64)) ⟨c_hi, Nat.mul_comm _ _⟩
          exact hrem (Nat.mod_eq_zero_of_dvd hd)
        · omega
      · by_cases hlt : n < 19
        · exfalso
          have hd : 2 ^ n ∣ S := by
            have h18 : 2 ^ 18 ∣ S := by
              dsimp only [S]; rw [← hs0h_def, ← hs0l_def, hcb]; exact hp_norm.2.2.2.1
            exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega : n ≤ 18)) h18
          exact hrem (Nat.mod_eq_zero_of_dvd hd)
        · omega
    refine ⟨?_, hn_ge⟩
    rw [Nat.div_le_iff_le_mul_add_pred (Nat.two_pow_pos n)]
    have : 2 ^ 125 ≤ 2 ^ 106 * 2 ^ n := by
      rw [← Nat.pow_add]; exact Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have h123_gap : (2 : Nat) ^ 106 + 2 ^ 123 + 1 ≤ 2 ^ 124 := by decide
  have haddsub := addSub128_spec b_hi b_lo sm_hi sm_lo sub_op stk
    hb_lo_lt halign.2.2.2 hb_hi_lt halign.2.2.1
    (fun _ => by
      have hle : sm_hi * 2 ^ 64 + sm_lo ≤ S := by rw [halign.1]; exact Nat.div_le_self _ _
      exact Nat.lt_of_lt_of_le (Nat.add_lt_add hB_hi (Nat.lt_of_le_of_lt hle hS_lt))
        (by decide : (2 : Nat) ^ 125 + 2 ^ 125 ≤ 2 ^ 64 * 2 ^ 64))
    (fun _ _ => by rw [halign.1]; exact hB_ge_Sq)
    (fun _ hs => by
      have hle := (hstk_small hs).1
      rw [halign.1]
      exact Nat.le_trans (Nat.add_le_add_right (Nat.add_le_add_right hle _) 1)
        (Nat.le_trans h123_gap hB_lo))
  let r_hi0 := (addSub128 b_hi b_lo sm_hi sm_lo sub_op stk).1
  let r_lo0 := (addSub128 b_hi b_lo sm_hi sm_lo sub_op stk).2
  have haddsub : r_hi0 < 2 ^ 64 ∧ r_lo0 < 2 ^ 64 ∧
      r_hi0 * 2 ^ 64 + r_lo0 =
        if !sub_op then B + (sm_hi * 2 ^ 64 + sm_lo)
        else if stk then B - (sm_hi * 2 ^ 64 + sm_lo) - 1
        else B - (sm_hi * 2 ^ 64 + sm_lo) := haddsub
  let R_int := r_hi0 * 2 ^ 64 + r_lo0
  let δ : Rat :=
    if stk then
      if sub_op then ((2 ^ n - S % 2 ^ n : Nat) : Rat) / (2 : Rat) ^ n
      else ((S % 2 ^ n : Nat) : Rat) / (2 : Rat) ^ n
    else 0
  have h2n_pos : (0 : Rat) < (2 : Rat) ^ n := by rw [← Rat.zpow_natCast]; exact rat_two_pow_pos _
  have h2n_ne : (2 : Rat) ^ n ≠ 0 := by intro h; rw [h] at h2n_pos; exact Rat.lt_irrefl h2n_pos
  have hq_exact :
      (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat +
        (decode (f := Format.binary64) (ufp64ToDouble c)).rat =
      (if s_res then -1 else 1) * (((R_int : Rat) + δ) * (2 : Rat) ^ (e_big - 124)) := by
    have hp_val : ((B : Nat) : Rat) * (2 : Rat) ^ (e_big - 124) =
        if c_bigger then ((c_hi * 2 ^ 64 : Nat) : Rat) * (2 : Rat) ^ (ce - 124)
        else ((p_hi * 2 ^ 64 + p_lo : Nat) : Rat) * (2 : Rat) ^ (pe - 124) := by
      dsimp only [B]; rw [← hbhi_def, ← hblo_def, ← hebig_def]
      cases c_bigger <;> simp
    have hs_val : ((S : Nat) : Rat) / (2 : Rat) ^ n * (2 : Rat) ^ (e_big - 124) =
        if c_bigger then ((p_hi * 2 ^ 64 + p_lo : Nat) : Rat) * (2 : Rat) ^ (pe - 124)
        else ((c_hi * 2 ^ 64 : Nat) : Rat) * (2 : Rat) ^ (ce - 124) := by
      have hdp : (2 : Rat) ^ (e_big - 124) / (2 : Rat) ^ n =
          (2 : Rat) ^ ((if c_bigger then pe else ce) - 124) := by
        rw [← Rat.zpow_natCast (2 : Rat) n, rat_two_pow_sub]; congr 1; omega
      have hre : (S : Rat) / (2 : Rat) ^ n * (2 : Rat) ^ (e_big - 124) =
          (S : Rat) * ((2 : Rat) ^ (e_big - 124) / (2 : Rat) ^ n) := by grind
      rw [hre, hdp]; dsimp only [S]; rw [← hs0h_def, ← hs0l_def]
      cases c_bigger <;> simp
    have hS_split : (S : Rat) / (2 : Rat) ^ n =
        (S / 2 ^ n : Nat) + ((S % 2 ^ n : Nat) : Rat) / (2 : Rat) ^ n := by
      have hdm := Nat.div_add_mod S (2 ^ n)
      have hS_r : (S : Rat) = ((S / 2 ^ n : Nat) : Rat) * (2 : Rat) ^ n + ((S % 2 ^ n : Nat) : Rat) := by
        have hnat : S = S / 2 ^ n * 2 ^ n + S % 2 ^ n := by rw [Nat.mul_comm]; exact hdm.symm
        have hcast : (S : Rat) = ((S / 2 ^ n * 2 ^ n + S % 2 ^ n : Nat) : Rat) :=
          congrArg Nat.cast hnat
        rw [hcast, rat_natCast_add', Rat.natCast_mul, rat_two_pow_nat, Rat.zpow_natCast]
      rw [hS_r]; grind
    have hraw : (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat +
        (decode (f := Format.binary64) (ufp64ToDouble c)).rat =
        (if s_res then -1 else 1) *
          (((B : Rat) + (if sub_op then -((S : Rat) / (2 : Rat) ^ n) else (S : Rat) / (2 : Rat) ^ n)) *
            (2 : Rat) ^ (e_big - 124)) := by
      rw [hp_rat, hc_rat, ← hsr_def, ← hsub_def]
      cases hcb : c_bigger <;> cases hsp : sp <;> cases hsc : sc <;>
        simp only [hcb, hsp, hsc, bne_self_eq_false, bne_iff_ne, ne_eq,
                   Bool.false_eq_true, ↓reduceIte, not_false_eq_true] at * <;>
        rw [← hp_val, ← hs_val] <;> grind
    rw [hraw]
    apply congrArg (fun x => (if s_res then (-1 : Rat) else 1) * (x * (2 : Rat) ^ (e_big - 124)))
    have hReq : R_int = if !sub_op then B + S / 2 ^ n
        else if stk then B - S / 2 ^ n - 1 else B - S / 2 ^ n := by
      dsimp only [R_int, B]; rw [haddsub.2.2, halign.1]
    rw [hReq, hS_split]
    cases hsub : sub_op
    · simp only [Bool.not_false, Bool.false_eq_true, ↓reduceIte, rat_natCast_add']
      cases hs : stk
      · have hz : S % 2 ^ n = 0 := by simpa [hs] using halign.2.1
        simp only [δ, hs, Bool.false_eq_true, ↓reduceIte, hz]
        have h0 : ((0 : Nat) : Rat) / (2 : Rat) ^ n = 0 := by grind
        rw [h0]; grind
      · simp [δ, hs]; grind
    · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      cases hs : stk
      · have hz : S % 2 ^ n = 0 := by simpa [hs] using halign.2.1
        simp only [δ, hs, Bool.false_eq_true, ↓reduceIte, hz, rat_natCast_sub' hB_ge_Sq]
        have : ((0 : Nat) : Rat) / (2 : Rat) ^ n = 0 := by grind
        rw [this]; grind
      · have hle1 : S / 2 ^ n + 1 ≤ B := by
          have := (hstk_small hs).1
          have : (2 : Nat) ^ 106 + 1 ≤ 2 ^ 124 := by decide
          exact Nat.le_trans (Nat.add_le_add_right ‹_› 1) (Nat.le_trans this hB_lo)
        have hrem_lt := Nat.mod_lt S (Nat.two_pow_pos n)
        simp only [δ, hs, ↓reduceIte, show B - S / 2 ^ n - 1 = B - (S / 2 ^ n + 1) by omega,
                   rat_natCast_sub' hle1, rat_natCast_add', rat_natCast_sub' (Nat.le_of_lt hrem_lt),
                   rat_two_pow_nat, Rat.zpow_natCast]
        grind
  have hstk_rge : stk = true → 2 ^ 123 ≤ R_int := by
    intro hs
    have hReq : R_int = if !sub_op then B + S / 2 ^ n
        else if stk then B - S / 2 ^ n - 1 else B - S / 2 ^ n := by
      dsimp only [R_int, B]; rw [haddsub.2.2, halign.1]
    have := (hstk_small hs).1
    rw [hReq]
    cases sub_op <;> simp only [Bool.not_false, Bool.not_true, hs, Bool.false_eq_true, ↓reduceIte]
    · exact Nat.le_trans (by decide : 2 ^ 123 ≤ 2 ^ 124) (Nat.le_trans hB_lo (Nat.le_add_right _ _))
    · have hle : 2 ^ 123 + 1 + S / 2 ^ n ≤ B := by
        have h1 := (hstk_small hs).1
        have h2 := Nat.add_le_add_right (Nat.add_le_add_right h1 (2 ^ 123)) 1
        have h3 := Nat.le_trans h2 (Nat.le_trans h123_gap hB_lo)
        rw [Nat.add_comm (S / 2 ^ n) (2 ^ 123), Nat.add_right_comm] at h3
        exact h3
      exact Nat.le_sub_of_add_le (Nat.le_sub_of_add_le hle)
  by_cases hzero : (r_hi0 ||| r_lo0) = 0 && !stk
  · change (if (r_hi0 ||| r_lo0) = 0 && !stk then (⟨kUfp64One, .negInf⟩ : Ufp64) else _).Valid ∧ _
    rw [ite_eq_left hzero]
    have hstk_f : stk = false := by
      simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hzero; exact hzero.2
    have hR0 : R_int = 0 := by
      simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hzero
      have ⟨h1, h2⟩ := (nat_or_eq_zero_iff r_hi0 r_lo0).mp hzero.1
      simp [R_int, h1, h2]
    have hsum0 :
        (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
          (decode (f := Format.binary64) (ufp64ToDouble b)).rat +
          (decode (f := Format.binary64) (ufp64ToDouble c)).rat = 0 := by
      rw [hq_exact, hR0]; dsimp only [δ]; rw [hstk_f]
      simp only [Bool.false_eq_true, ↓reduceIte]
      rw [show ((0 : Nat) : Rat) = 0 by rfl, Rat.add_zero, Rat.zero_mul, Rat.mul_zero]
    have hp_ne :
        (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
          (decode (f := Format.binary64) (ufp64ToDouble b)).rat ≠ 0 := by
      rw [hp_rat]
      have hpos1 := rat_natCast_pos
        (Nat.lt_of_lt_of_le (by decide : 0 < 2 ^ 124)
          (Nat.le_trans (by rw [← h124_eq]; exact Nat.mul_le_mul_right _ hp_norm.1)
            (Nat.le_add_right _ p_lo)))
      have hmp := Rat.mul_pos hpos1 (rat_two_pow_pos (pe - 124))
      cases sp <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> grind
    have hv_z : (⟨kUfp64One, .negInf⟩ : Ufp64).Valid := by
      simp [Ufp64.Valid, kUfp64One]
    refine ⟨hv_z, Or.inr ?_⟩
    rw [hspec]; dsimp only
    rw [ite_eq_left hsum0]; simp [hp_ne, ufp64ToDouble_negInf hv_z rfl]; rfl
  · change (if (r_hi0 ||| r_lo0) = 0 && !stk then (⟨kUfp64One, .negInf⟩ : Ufp64) else _).Valid ∧ _
    rw [ite_eq_right hzero]
    have hnz_r : r_hi0 ≠ 0 ∨ r_lo0 ≠ 0 := by
      cases hs : stk
      · have hor_ne : (r_hi0 ||| r_lo0) ≠ 0 := by simpa [hs] using hzero
        by_cases h1 : r_hi0 = 0
        · right; intro h2; exact hor_ne ((nat_or_eq_zero_iff r_hi0 r_lo0).mpr ⟨h1, h2⟩)
        · left; exact h1
      · have hg := hstk_rge hs
        by_cases h1 : r_hi0 = 0
        · right; intro h2; simp [R_int, h1, h2] at hg
        · left; exact h1
    have hnorm := norm128_spec r_hi0 r_lo0 haddsub.1 haddsub.2.1 hnz_r
    let r_hi := (norm128 r_hi0 r_lo0).1
    let r_lo := (norm128 r_hi0 r_lo0).2.1
    let shift_total := (norm128 r_hi0 r_lo0).2.2
    have hnorm : r_hi * 2 ^ 64 + r_lo = (r_hi0 * 2 ^ 64 + r_lo0) * 2 ^ shift_total ∧
        2 ^ 63 ≤ r_hi ∧ r_hi < 2 ^ 64 ∧ r_lo < 2 ^ 64 ∧ shift_total ≤ 127 ∧
        2 ^ shift_total ∣ r_lo := hnorm
    have hsh_stk : stk = true → shift_total ≤ 4 := by
      intro hs
      have hg := hstk_rge hs
      by_cases hgt : 5 ≤ shift_total
      · exfalso
        have hm : 2 ^ 128 ≤ R_int * 2 ^ shift_total := by
          calc (2 : Nat) ^ 128 = 2 ^ 123 * 2 ^ 5 := by decide
            _ ≤ R_int * 2 ^ shift_total := Nat.mul_le_mul hg (Nat.pow_le_pow_right (by decide) hgt)
        have hlt : r_hi * 2 ^ 64 + r_lo < 2 ^ 128 := by
          have h1 := Nat.mul_le_mul_right (2 ^ 64) (Nat.succ_le_of_lt hnorm.2.2.1)
          have h2 : (2 : Nat) ^ 64 * 2 ^ 64 = 2 ^ 128 := by decide
          rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul, h2] at h1
          exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left hnorm.2.2.2.1 _) h1
        exact Nat.not_lt_of_ge hm (by rw [← hnorm.1]; exact hlt)
      · omega
    have hδ_bnd : (stk = false → δ = 0) ∧ (stk = true → 0 < δ ∧ δ < 1) := by
      cases hs : stk
      · simp [δ, hs]
      · have hrp := Nat.pos_of_ne_zero (by simpa [hs] using halign.2.1)
        have hrl := Nat.mod_lt S (Nat.two_pow_pos n)
        simp only [δ, hs, ↓reduceIte]
        refine ⟨by simp, fun _ => ?_⟩
        cases sub_op
        · simp only [Bool.false_eq_true, ↓reduceIte]
          exact ⟨rat_div_pos' (rat_natCast_pos hrp) h2n_pos,
                 rat_div_lt_one h2n_pos (by
                   rw [← Rat.zpow_natCast, ← rat_two_pow_nat]; exact rat_natCast_lt hrl)⟩
        · simp only [↓reduceIte]
          exact ⟨rat_div_pos' (rat_natCast_pos (by omega)) h2n_pos,
                 rat_div_lt_one h2n_pos (by
                   rw [← Rat.zpow_natCast, ← rat_two_pow_nat]; exact rat_natCast_lt (by omega))⟩
    let e_res0 := e_big + 3 - (shift_total : Int)
    let δs : Rat := δ * (2 : Rat) ^ shift_total
    have h64_r : ((2 ^ 64 : Nat) : Rat) = (2 : Rat) ^ (64 : Int) := rat_two_pow_nat 64
    have hδs0 : stk = false → δs = 0 := fun hs => by dsimp only [δs]; rw [hδ_bnd.1 hs]; grind
    have hδs_pos : stk = true → 0 < δs := fun hs => by
      have h2s_pos : (0 : Rat) < (2 : Rat) ^ shift_total := by
        rw [← Rat.zpow_natCast]; exact rat_two_pow_pos _
      exact Rat.mul_pos (hδ_bnd.2 hs).1 h2s_pos
    have hδs_room : (r_lo : Rat) + δs < (2 : Rat) ^ (64 : Int) := by
      cases hs : stk
      · dsimp only [δs]; rw [hδ_bnd.1 hs]
        have : (r_lo : Rat) < (2 : Rat) ^ (64 : Int) := by
          rw [← h64_r]; exact rat_natCast_lt hnorm.2.2.2.1
        grind
      · have h2s_pos : (0 : Rat) < (2 : Rat) ^ shift_total := by
          rw [← Rat.zpow_natCast]; exact rat_two_pow_pos _
        have hδs_lt_s : δs < (2 : Rat) ^ shift_total := by
          have := Rat.mul_lt_mul_of_pos_right (hδ_bnd.2 hs).2 h2s_pos; grind
        have hdvd := hnorm.2.2.2.2.2
        have h2s_dvd_64 : 2 ^ shift_total ∣ 2 ^ 64 :=
          Nat.pow_dvd_pow 2 (Nat.le_trans (hsh_stk hs) (by decide))
        have hle_nat : r_lo + 2 ^ shift_total ≤ 2 ^ 64 := by
          rcases hdvd with ⟨q, hq⟩
          rcases h2s_dvd_64 with ⟨p, hp⟩
          have hlt_qp : q < p := by
            have : 2 ^ shift_total * q < 2 ^ shift_total * p := by
              rw [← hq, ← hp]; exact hnorm.2.2.2.1
            exact Nat.lt_of_mul_lt_mul_left this
          have hle_qp : q + 1 ≤ p := hlt_qp
          calc r_lo + 2 ^ shift_total = 2 ^ shift_total * (q + 1) := by
                rw [hq, Nat.mul_add, Nat.mul_one]
            _ ≤ 2 ^ shift_total * p := Nat.mul_le_mul_left _ hle_qp
            _ = 2 ^ 64 := hp.symm
        have hle_r : (r_lo : Rat) + (2 : Rat) ^ shift_total ≤ (2 : Rat) ^ (64 : Int) := by
          rw [← h64_r, ← Rat.zpow_natCast, ← rat_two_pow_nat shift_total,
              ← rat_natCast_add']
          exact rat_natCast_le hle_nat
        grind
    have hmag_eq_r : ((R_int : Rat) + δ) * (2 : Rat) ^ (e_big - 124) =
        (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) := by
      have h1 : ((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs =
          ((R_int : Rat) + δ) * (2 : Rat) ^ (shift_total : Int) := by
        rw [hnorm.1, Rat.natCast_mul, rat_two_pow_nat, Rat.add_mul]
        dsimp only [δs]; rw [Rat.zpow_natCast]
      rw [h1, Rat.mul_assoc, rat_two_pow_add]; congr 2; dsimp only [e_res0]; omega
    have hpos_m : (0 : Rat) < ((R_int : Rat) + δ) * (2 : Rat) ^ (e_big - 124) := by
      apply Rat.mul_pos _ (rat_two_pow_pos _)
      cases hs : stk
      · have hRpos : 0 < R_int := by
          rcases hnz_r with h | h
          · exact Nat.lt_of_lt_of_le (Nat.mul_pos (Nat.pos_of_ne_zero h) h64p) (Nat.le_add_right _ _)
          · exact Nat.lt_of_lt_of_le (Nat.pos_of_ne_zero h) (Nat.le_add_left _ _)
        rw [hδ_bnd.1 hs]; have := rat_natCast_pos hRpos; grind
      · have := (hδ_bnd.2 hs).1; have := rat_natCast_le (Nat.zero_le R_int); grind
    let q :=
      (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat +
        (decode (f := Format.binary64) (ufp64ToDouble c)).rat
    have hq_eq_m : q = (if s_res then -1 else 1) *
        ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127)) := by
      rw [← hmag_eq_r, show q = _ from hq_exact]
    have hq_ne : q ≠ 0 := by rw [hq_eq_m, ← hmag_eq_r]; cases s_res <;> simp <;> grind
    have hq_sgn : decide (q < 0) = s_res := by rw [hq_eq_m, ← hmag_eq_r]; cases s_res <;> simp <;> grind
    have hq_abs : Ufp64Proofs.Cmp.ratAbs q =
        (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) := by
      rw [ratAbs_eq_if, hq_eq_m, ← hmag_eq_r]; cases s_res <;> simp <;> grind
    by_cases hsub : e_res0 < -1022
    · change Ufp64.Valid (if e_res0 < -1022 then _ else _) ∧ _
      rw [ite_eq_left hsub]
      have hsr := ufp64FmaExactIntSubnormal_spec r_hi r_lo stk s_res e_res0 δs q
        hnorm.2.1 hnorm.2.2.1 hnorm.2.2.2.1 hsub hδs0 hδs_pos hδs_room hq_eq_m
      exact ⟨hsr.1, Or.inr (by rw [hspec]; dsimp only; rw [ite_eq_right hq_ne]; exact hsr.2)⟩
    · change Ufp64.Valid (if e_res0 < -1022 then _ else _) ∧ _
      rw [ite_eq_right hsub]
      have he0_ge : -1022 ≤ e_res0 := by omega
      have hround := roundNorm128_spec r_hi r_lo stk e_res0 δs hnorm.2.1 hnorm.2.2.1 hnorm.2.2.2.1
        hδs0 hδs_pos hδs_room
      let top := (roundNorm128 r_hi r_lo stk e_res0).1
      let e_res := (roundNorm128 r_hi r_lo stk e_res0).2
      have hround : 2 ^ 52 ≤ top ∧ top < 2 ^ 53 ∧
          (e_res = e_res0 ∨ e_res = e_res0 + 1) ∧
          (RoundInterval.NearEven
            ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) /
              (2 : Rat) ^ (e_res - 52)) top ∧
           (top = 2 ^ 52 → ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤
            (((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127) /
              (2 : Rat) ^ (e_res - 52))) := hround
      by_cases hovf : e_res ≥ 1024
      · change Ufp64.Valid (if e_res ≥ 1024 then _ else _) ∧ _
        rw [ite_eq_left hovf]
        have ⟨hv, hd⟩ := packSigned_inf_spec s_res
        refine ⟨hv, Or.inr ?_⟩
        rw [hspec]; dsimp only; rw [ite_eq_right hq_ne, hd, ← hq_sgn]
        refine (Ufp64Proofs.Round.roundBits_ne_overflow Format.binary64_wf ?_).symm
        have hmq : Format.binary64.maxQuantumExp = (971 : Int) := by decide
        have hp_f : Format.binary64.p = 53 := by decide
        rw [hmq, hp_f, hq_abs]
        have hge_half : ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤
            ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127)) /
              (2 : Rat) ^ (971 : Int) := by
          have h2_971 : (0 : Rat) < (2 : Rat) ^ (971 : Int) := rat_two_pow_pos _
          by_cases h1024 : 1024 ≤ e_res0
          · have hbig : (2 : Rat) ^ (127 : Int) ≤ ((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs := by
              have hδnn : 0 ≤ δs := by cases hs : stk; rw [hδs0 hs]; exact Rat.le_refl; exact Rat.le_of_lt (hδs_pos hs)
              have hr : (2 ^ 63 * 2 ^ 64 : Nat) ≤ r_hi * 2 ^ 64 + r_lo :=
                Nat.le_trans (Nat.mul_le_mul_right _ hnorm.2.1) (Nat.le_add_right _ _)
              rw [show (127 : Int) = ((127 : Nat) : Int) from rfl, ← rat_two_pow_nat 127,
                  show (2 : Nat) ^ 127 = 2 ^ 63 * 2 ^ 64 by decide]
              have := rat_natCast_le hr; grind
            have h1 : (2 : Rat) ^ (1024 : Int) ≤
                ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127)) := by
              have he : (127 : Int) + (e_res0 - 127) = e_res0 := by omega
              have hpow : (2 : Rat) ^ (1024 : Int) ≤ (2 : Rat) ^ e_res0 := by
                have hk : 0 ≤ e_res0 - 1024 := by omega
                obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le hk
                have : e_res0 = 1024 + (n : Int) := by omega
                rw [this, ← rat_two_pow_add, Rat.zpow_natCast]
                have h2n : (1 : Rat) ≤ (2 : Rat) ^ n := by
                  exact one_le_two_pow_rat n
                have := Rat.mul_le_mul_of_nonneg_left h2n (Rat.le_of_lt (rat_two_pow_pos 1024))
                grind
              have hmul := Rat.mul_le_mul_of_nonneg_right hbig (Rat.le_of_lt (rat_two_pow_pos (e_res0 - 127)))
              rw [show (2 : Rat) ^ (127 : Int) * (2 : Rat) ^ (e_res0 - 127) = (2 : Rat) ^ e_res0 by rw [rat_two_pow_add, he]] at hmul
              exact Rat.le_trans hpow hmul
            have h2 : (2 : Rat) ^ (53 : Int) ≤
                ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127)) /
                  (2 : Rat) ^ (971 : Int) := by
              have hdiv_le : (2 : Rat) ^ (1024 : Int) / (2 : Rat) ^ (971 : Int) ≤
                  ((((r_hi * 2 ^ 64 + r_lo : Nat) : Rat) + δs) * (2 : Rat) ^ (e_res0 - 127)) /
                    (2 : Rat) ^ (971 : Int) := by
                have hp := Rat.inv_pos.mpr (rat_two_pow_pos (971 : Int))
                simpa [Rat.div_def] using Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hp)
              rw [rat_two_pow_sub, show (1024 : Int) - 971 = 53 by decide] at hdiv_le
              exact hdiv_le
            have h53 : ((2 ^ 53 : Nat) : Rat) = (2 : Rat) ^ (53 : Int) := rat_two_pow_nat 53
            rw [h53]; grind
          · have he0_1023 : e_res0 = 1023 := by rcases hround.2.2.1 with h | h <;> omega
            have he_1024 : e_res = 1024 := by rcases hround.2.2.1 with h | h <;> omega
            have ht52 : top = 2 ^ 52 := by
              change (roundNorm128 r_hi r_lo stk e_res0).1 = 2 ^ 52
              have he_eq : (roundNorm128 r_hi r_lo stk e_res0).2 = e_res0 + 1 := by
                change e_res = e_res0 + 1; omega
              unfold roundNorm128 roundNorm128Core at he_eq ⊢
              dsimp only at he_eq ⊢
              split at he_eq
              · rename_i hrb; simp only [hrb, ↓reduceIte]
                split at he_eq
                · rename_i hc; simp only [hc, ↓reduceIte]
                · omega
              · omega
            have hlow_q := hround.2.2.2.2 ht52
            rw [he0_1023, he_1024] at hlow_q
            have h2_scale : ∀ x : Rat, x / (2 : Rat) ^ (971 : Int) = 2 * (x / (2 : Rat) ^ (972 : Int)) := by
              intro x
              have : (2 : Rat) ^ (972 : Int) = 2 * (2 : Rat) ^ (971 : Int) := by
                rw [show (972 : Int) = 1 + 971 by decide, ← rat_two_pow_add]; rfl
              rw [this]; grind
            rw [show (1024 - 52 : Int) = 972 by decide] at hlow_q
            rw [h2_scale]
            have h53_52 : ((2 ^ 53 : Nat) : Rat) - 1 / 2 = 2 * (((2 ^ 52 : Nat) : Rat) - 1 / 4) := by
              rw [show (2 ^ 53 : Nat) = 2 * 2 ^ 52 by decide, Rat.natCast_mul]; grind
            rw [h53_52]; exact Rat.mul_le_mul_of_nonneg_left (by simpa [he0_1023] using hlow_q) (by decide)
        exact hge_half
      · change Ufp64.Valid (if e_res ≥ 1024 then _ else _) ∧ _
        rw [ite_eq_right hovf]
        have he_lo : -1022 ≤ e_res := by rcases hround.2.2.1 with h | h <;> omega
        have he_hi : e_res ≤ 1023 := by omega
        let m_u := BitVec.ofNat 64 (top * 256)
        have htop_lt64 : top * 256 < 2 ^ 64 :=
          Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hround.2.1 (by decide : 0 < 256))
            (by decide : 2 ^ 53 * 256 ≤ 2 ^ 64)
        have hm_u_nat : m_u.toNat = top * 256 := by
          simp [m_u, BitVec.toNat_ofNat, Nat.mod_eq_of_lt htop_lt64]
        have htop_lt63 : top * 256 < 2 ^ 63 :=
          Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hround.2.1 (by decide : 0 < 256))
            (by decide : 2 ^ 53 * 256 ≤ 2 ^ 63)
        have ⟨hm_int, hm_abs⟩ := signed_mag_toInt s_res m_u (by have := hround.1; omega) (by rw [hm_u_nat]; exact htop_lt63)
        rw [hm_u_nat] at hm_int hm_abs
        have hlow_zero : ((if s_res then 0#64 - m_u else m_u) &&& 0xFF#64) = 0#64 :=
          (ufp64_low8_zero_iff _).mpr (by rw [hm_abs]; exact ⟨top, Nat.mul_comm _ _⟩)
        have h60_52 : (2 : Nat) ^ 52 * 256 = 2 ^ 60 := by decide
        have h61_53 : (2 : Nat) ^ 53 * 256 = 2 ^ 61 := by decide
        have hv_out : (packSignedUfp64 s_res m_u (.finite e_res)).Valid := by
          simp only [packSignedUfp64, Ufp64.Valid, hm_abs, hlow_zero, true_and]
          have h1 : 2 ^ 60 ≤ top * 256 := by
            rw [← h60_52]; exact Nat.mul_le_mul_right 256 hround.1
          have h2 : top * 256 ≤ 2 ^ 61 := by
            rw [← h61_53]; exact Nat.mul_le_mul_right 256 (Nat.le_of_lt hround.2.1)
          exact ⟨h1, h2, by omega, he_hi,
            fun h => by
              have : top * 256 < 2 ^ 53 * 256 := Nat.mul_lt_mul_of_pos_right hround.2.1 (by decide)
              omega,
            fun h => absurd (Int.lt_of_le_of_lt he_lo h) (by decide)⟩
        let be : Nat := (e_res + 1023).toNat
        let frac_m : Nat := top - 2 ^ 52
        have hbe_lo : 1 ≤ be := by omega
        have hbe_hi : be < Format.binary64.maxBExp := by change be < 2047; omega
        have hfrac_lt : frac_m < 2 ^ Format.binary64.fracBits := by change frac_m < 2 ^ 52; omega
        have hval_n : (Value.finite s_res be frac_m : Value Format.binary64).Valid := ⟨hbe_hi, hfrac_lt⟩
        have hsig_n : (Value.finite s_res be frac_m : Value Format.binary64).sig = top := by
          simp only [Value.sig, show be ≠ 0 by omega, ↓reduceIte, Format.binary64]
          change 2 ^ 52 + (top - 2 ^ 52) = top; have := hround.1; omega
        have hqexp_n : (Value.finite s_res be frac_m : Value Format.binary64).qexp = e_res - 52 := by
          unfold Value.qexp; simp only [show Format.binary64.bias = 1023 from rfl, show Format.binary64.fracBits = 52 from rfl]; omega
        have hrat_n : (Value.finite s_res be frac_m : Value Format.binary64).rat =
            (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ (e_res - 52)) := by
          simp only [Value.rat, Value.toRat?, Option.getD_some, hsig_n, hqexp_n]
          cases s_res <;> simp [Value.signRat, Rat.mul_assoc]
        have hrat_out : (decode (f := Format.binary64)
            (ufp64ToDouble (packSignedUfp64 s_res m_u (.finite e_res)))).rat =
            (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ (e_res - 52)) := by
          have hrat_mid : (decode (f := Format.binary64)
              (ufp64ToDouble (packSignedUfp64 s_res m_u (.finite e_res)))).rat =
              (((if s_res then -((top * 256 : Nat) : Int) else ((top * 256 : Nat) : Int)) : Int) : Rat) *
                (2 : Rat) ^ (e_res - 60) := by
            rw [ufp64ToDouble_rat hv_out rfl]
            have : (packSignedUfp64 s_res m_u (.finite e_res)).m.toInt =
                if s_res then -((top * 256 : Nat) : Int) else ((top * 256 : Nat) : Int) := hm_int
            rw [this]
          have hcast_m : (((if s_res then -((top * 256 : Nat) : Int) else ((top * 256 : Nat) : Int)) : Int) : Rat) =
              (if s_res then -1 else 1) * ((top : Rat) * (2 : Rat) ^ (8 : Int)) := by
            cases s_res <;> simp [Rat.intCast_neg, Rat.intCast_natCast, show (256 : Rat) = (2 : Rat) ^ (8 : Int) by decide, Rat.neg_mul]
          rw [hrat_mid, hcast_m, Rat.mul_assoc, Rat.mul_assoc, rat_two_pow_add]; congr 3; omega
        have henc := ufp64ToDouble_eq_encode_of_rat hv_out rfl hval_n (by rw [hsig_n]; have := hround.1; omega)
          (hrat_out.trans hrat_n.symm)
        refine ⟨hv_out, Or.inr ?_⟩
        rw [hspec]; dsimp only; rw [ite_eq_right hq_ne, henc, ← hq_sgn]
        refine (Ufp64Proofs.Round.roundBits_ne_normal Format.binary64_wf
          hbe_lo hbe_hi hfrac_lt ?_ ?_).symm
        · have he_q : (be : Int) - Format.binary64.bias - Format.binary64.fracBits = e_res - 52 := by
            have : Format.binary64.bias = 1023 := by decide
            have : Format.binary64.fracBits = 52 := by decide
            omega
          have ht_eq : 2 ^ Format.binary64.fracBits + frac_m = top := by
            change 2 ^ 52 + (top - 2 ^ 52) = top; have := hround.1; omega
          rw [he_q, ht_eq, hq_abs]; exact hround.2.2.2.1
        · intro hm0 _
          have ht52 : top = 2 ^ 52 := by have := hround.1; omega
          have he_q : (be : Int) - Format.binary64.bias - Format.binary64.fracBits = e_res - 52 := by
            have : Format.binary64.bias = 1023 := by decide
            have : Format.binary64.fracBits = 52 := by decide
            omega
          rw [he_q, show Format.binary64.fracBits = 52 by decide, hq_abs]
          exact hround.2.2.2.2 ht52

/-- **`ufp64_fma_exact_int` preserves `Valid`.** -/
theorem ufp64FmaExactInt_valid (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    (ufp64FmaExactInt P a b c).Valid :=
  (ufp64FmaExactInt_spec P hP a b c ha hb hc).1

/-- **`ufp64_fma_exact_int` is bit-exact against `IEEEFloat.Spec.fma`.** -/
theorem ufp64FmaExactInt_correct (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    bitsEq (ufp64ToDouble (ufp64FmaExactInt P a b c))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) :=
  (ufp64FmaExactInt_spec P hP a b c ha hb hc).2

private theorem ufp64PureFma_eq_or_fallback (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) (warpCold1 : Bool)
    (hw1 : ufp64FmaCold1 a b c = true → warpCold1 = true) :
    (ufp64PureFma P a b c warpCold1).Valid ∧
    bitsEq (ufp64ToDouble (ufp64PureFma P a b c warpCold1))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  by_cases hwc2 : ufp64FmaCold2 a b c = true
  · have hc1 : ufp64FmaCold1 a b c = true := by
      unfold ufp64FmaCold2 at hwc2; simp only [Bool.and_eq_true] at hwc2; exact hwc2.1
    have hnz : (((a.exp.add b.exp).add (.finite 4)).maxNaN c.exp == .negInf) = false := by
      unfold ufp64FmaCold2 at hwc2
      simp only [Bool.and_eq_true, Bool.not_eq_true'] at hwc2; exact hwc2.2
    have h1 := hw1 hc1
    have heq : ufp64PureFma P a b c warpCold1 = ufp64FmaExactInt P a b c := by
      unfold ufp64PureFma
      simp only [h1, hnz, hc1, ↓reduceIte, Bool.not_false, Bool.and_self]
    rw [heq]; exact ufp64FmaExactInt_spec P hP a b c ha hb hc
  · have heq : ufp64PureFma P a b c warpCold1 = ufp64Fma P a b c warpCold1 false := by
      unfold ufp64PureFma ufp64Fma
      cases warpCold1
      · rfl
      · simp only [↓reduceIte]
        have hf : (ufp64FmaCold1 a b c &&
            !(((a.exp.add b.exp).add (.finite 4)).maxNaN c.exp == .negInf)) = false := by
          unfold ufp64FmaCold2 at hwc2; simpa using hwc2
        simp [hf]
    rw [heq]
    exact ⟨ufp64Fma_valid P hP a b c ha hb hc warpCold1 false hw1 (by simp [hwc2]),
           ufp64Fma_correct P hP a b c ha hb hc warpCold1 false hw1 (by simp [hwc2])⟩

/-- **`ufp64_fma` on `ufp64` preserves `Valid`.** -/
theorem ufp64PureFma_valid (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) (warpCold1 : Bool)
    (hw1 : ufp64FmaCold1 a b c = true → warpCold1 = true) :
    (ufp64PureFma P a b c warpCold1).Valid :=
  (ufp64PureFma_eq_or_fallback P hP a b c ha hb hc warpCold1 hw1).1

/-- **`ufp64_fma` on `ufp64` is bit-exact against `IEEEFloat.Spec.fma`.** -/
theorem ufp64PureFma_correct (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) (warpCold1 : Bool)
    (hw1 : ufp64FmaCold1 a b c = true → warpCold1 = true) :
    bitsEq (ufp64ToDouble (ufp64PureFma P a b c warpCold1))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) :=
  (ufp64PureFma_eq_or_fallback P hP a b c ha hb hc warpCold1 hw1).2

/-- Exact model of shipped pure-mode `fma` (`detail/ufp64/fma.cuh` + `pure_fallback.cuh`):
96-bit fast path with `amt >= 21`, inline exact-tie resolution, and `ufp64FmaExactInt` fallback. -/
def ufp64PureFmaShipped (P : Policy) (a b c : Ufp64) : Ufp64 :=
  let x := Ufp64Proofs.Mul.ufp64MulHi96 a.m b.m
  let p := x.top
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let diff := p_exp.sub c.exp
  let swap := diff.lt (.finite 0)
  let n := diff.shiftCount
  let small := if swap then p else c.m
  let big := if swap then c.m else p
  let sf := ufp64Fma96Sum big small x.mid n swap
  let e := p_exp.maxNaN c.exp
  if ufp64FmaFastExactTieColdOf sf e then
    if ufp64FmaExactTieCond a b x sf e n swap then
      ufp64FmaExactTieResolve sf e
    else
      ufp64FmaExactInt P a b c
  else ufp64FmaPack sf e

private theorem ufp64PureFmaShipped_spec (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    (ufp64PureFmaShipped P a b c).Valid ∧
    bitsEq (ufp64ToDouble (ufp64PureFmaShipped P a b c))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  let x := Ufp64Proofs.Mul.ufp64MulHi96 a.m b.m
  let p := x.top
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let diff := p_exp.sub c.exp
  let swap := diff.lt (.finite 0)
  let n := diff.shiftCount
  let small := if swap then p else c.m
  let big := if swap then c.m else p
  let sf := ufp64Fma96Sum big small x.mid n swap
  let e := p_exp.maxNaN c.exp
  by_cases hcold : ufp64FmaFastExactTieColdOf sf e = true
  · by_cases htie : ufp64FmaExactTieCond a b x sf e n swap = true
    · have heq : ufp64PureFmaShipped P a b c = ufp64FmaFastExactTie P a b c := by
        unfold ufp64PureFmaShipped ufp64FmaFastExactTie ufp64FmaFastExactTieAux
        dsimp only
        rw [if_pos hcold, if_pos htie, if_pos hcold, if_pos htie]
      rw [heq]
      exact ⟨ufp64FmaFastExactTie_valid P hP a b c ha hb hc,
             ufp64FmaFastExactTie_correct P hP a b c ha hb hc⟩
    · have heq : ufp64PureFmaShipped P a b c = ufp64FmaExactInt P a b c := by
        unfold ufp64PureFmaShipped
        dsimp only
        rw [if_pos hcold, if_neg htie]
      rw [heq]
      exact ufp64FmaExactInt_spec P hP a b c ha hb hc
  · have heq : ufp64PureFmaShipped P a b c = ufp64FmaFastExactTie P a b c := by
      unfold ufp64PureFmaShipped ufp64FmaFastExactTie ufp64FmaFastExactTieAux
      dsimp only
      rw [if_neg hcold, if_neg hcold]
    rw [heq]
    exact ⟨ufp64FmaFastExactTie_valid P hP a b c ha hb hc,
           ufp64FmaFastExactTie_correct P hP a b c ha hb hc⟩

/-- **Shipped pure-mode `fma` preserves `Valid`.** -/
theorem ufp64PureFmaShipped_valid (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    (ufp64PureFmaShipped P a b c).Valid :=
  (ufp64PureFmaShipped_spec P hP a b c ha hb hc).1

/-- **Shipped pure-mode `fma` is bit-exact against `IEEEFloat.Spec.fma`.** -/
theorem ufp64PureFmaShipped_correct (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    bitsEq (ufp64ToDouble (ufp64PureFmaShipped P a b c))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) :=
  (ufp64PureFmaShipped_spec P hP a b c ha hb hc).2

end Ufp64Proofs.PureFma
