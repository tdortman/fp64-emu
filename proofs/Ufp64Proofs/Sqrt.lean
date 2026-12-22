import Ufp64Proofs.DivSqrt

/-!
# Bit-exactness proof for `ufp64_sqrt` and `< 1 ULP` proof for `ufp64_rsqrt`

Models `include/fp64_emu/ufp64.cuh` lines 545–663 (definitions in `Ufp64Proofs.DivSqrt`) and proves:
1. `ufp64SqrtEstimate_spec`: under `SqrtSeedValid` (satisfied with >3x margin on `sm_120` where
   `rsqrt.approx.ftz.f32` has max rel error `1.25e-7 < 2^-22`), the integer estimate `p` satisfies
   `(p - 128)^2 < a.m * 2^(60 + odd) < (p + 128)^2` (via exact polynomial cancellation of both
   first- and second-order terms, completely in `Int`/`Rat` with no `Real.sqrt`).
2. `ufp64Sqrt_valid` & `ufp64Sqrt_correct`: for every valid `a` (positive finite normals and
   subnormals including `a.m = 2^61` with odd exponent, `±0`, `+∞`, `-∞`, negative finite, `NaN`),
   `ufp64Sqrt` preserves `Valid` and is bit-exact against `IEEEFloat.Spec.sqrt`.
3. `ufp64Rsqrt_valid`, `ufp64Rsqrt_1ulp`, and `ufp64Rsqrt_specials`: under `RsqrtSeedValid`
   (satisfied with >3x margin on `sm_120`), `ufp64Rsqrt` preserves `Valid`, satisfies `< 1 ULP`
   (in fact `< 0.63 ULP`) on every positive finite input, and matches IEEE-754 specials
   (`+0 → +∞`, `-0 → -∞`, `+∞ → +0`, `-∞ / negative finite / NaN → NaN`).
-/

namespace Ufp64Proofs.Sqrt

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul (bv64_add_toInt)
open Ufp64Proofs.DivSqrt

/-! ## Exponent split helpers -/

theorem expHalf_odd_spec (e : Int) :
    e = 2 * (e / 2) + ((e % 2).toNat : Int) ∧ (e % 2).toNat ≤ 1 := by
  have h0 := Int.emod_nonneg e (by decide : (2 : Int) ≠ 0)
  have h1 := Int.emod_lt_of_pos e (by decide : (0 : Int) < 2)
  have hdm := Int.mul_ediv_add_emod e 2
  omega

/-! ## `ufp64_sqrt` seed predicate and pure-`Rat` accuracy proof -/

/-- Hardware `rsqrt.approx.ftz.f32` + FP32 second-order term validity for `ufp64_sqrt`.
For `X = a.m * 2^odd ∈ [2^60, 2^62]`, `S0 = s0_q23 * 128 ∈ [2^30, 2^31]`,
`Y0 = y0_q23 * 128 ∈ [2^29, 2^30]`, `R = X - S0^2`, and exact second-order term
`c_ex = -t * (ε + t * y / 2)` (scaled to Q60):
- `|R| ≤ 2^43` (`|x - s0^2| ≤ 2^-17`, >3x looser than `sm_120` max `< 2^-18.3`)
- `|S0 * Y0 - 2^60| ≤ 2^40` (`|s0 * y0 - 1| ≤ 2^-20`, >1.6x looser than `sm_120` max `< 0.6 * 2^-20`)
- `|second - c_ex * 2^60| ≤ 16` (>16x looser than FP32 rounding error `< 1`). -/
def SqrtSeedValid (am : BitVec 64) (odd y0_q23 s0_q23 : Nat) (second : Int) : Prop :=
  let X : Int := am.toInt * (2 ^ odd : Int)
  let S0 : Int := (s0_q23 : Int) * 128
  let Y0 : Int := (y0_q23 : Int) * 128
  let R : Int := X - S0 * S0
  let s : Rat := (S0 : Rat) / ((2 ^ 30 : Nat) : Rat)
  let y : Rat := (Y0 : Rat) / ((2 ^ 30 : Nat) : Rat)
  let r : Rat := (R : Rat) / ((2 ^ 60 : Nat) : Rat)
  let t : Rat := r * y / 2
  let eps : Rat := s * y - 1
  let c_ex_q60 : Rat := -(t * (eps + t * y / 2)) * ((2 ^ 60 : Nat) : Rat)
  2 ^ 22 ≤ y0_q23 ∧ y0_q23 ≤ 2 ^ 23 ∧
  2 ^ 23 ≤ s0_q23 ∧ s0_q23 ≤ 2 ^ 24 ∧
  R.natAbs ≤ 2 ^ 43 ∧
  (S0 * Y0 - 2 ^ 60).natAbs ≤ 2 ^ 40 ∧
  c_ex_q60 - 16 ≤ (second : Rat) ∧ (second : Rat) ≤ c_ex_q60 + 16

/-- Exact algebraic cancellation identity for the second-order square-root refinement:
`(s + t + c)^2 - (s^2 + r) = -r * ε^2 - ε * t^2 + 2 * t * c + c^2`
where `t = r * y / 2`, `ε = s * y - 1`, `c = -t * (ε + t * y / 2)`. -/
private theorem sqrt_poly_identity (s y r : Rat) :
    let t := r * y / 2
    let eps := s * y - 1
    let c := -(t * (eps + t * y / 2))
    (s + t + c) * (s + t + c) - (s * s + r) =
      -(r * (eps * eps)) - eps * (t * t) + 2 * t * c + c * c := by
  intro t eps c
  dsimp only [c, eps, t]
  grind

/-- Helper: `|a| ≤ A → |b| ≤ B → |a * b| ≤ A * B` on `Rat`. -/
private theorem rat_abs_mul_le {a b A B : Rat}
    (ha : -A ≤ a ∧ a ≤ A) (hb : -B ≤ b ∧ b ≤ B) (_hA : 0 ≤ A) (_hB : 0 ≤ B) :
    -(A * B) ≤ a * b ∧ a * b ≤ A * B := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ A - a) (by grind : 0 ≤ B - b)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ A + a) (by grind : 0 ≤ B + b)
  have h3 := Rat.mul_nonneg (by grind : 0 ≤ A - a) (by grind : 0 ≤ B + b)
  have h4 := Rat.mul_nonneg (by grind : 0 ≤ A + a) (by grind : 0 ≤ B - b)
  constructor <;> grind

private theorem rat_div_pow2_nn {a : Rat} (ha : 0 ≤ a) (n : Nat) :
    0 ≤ a / ((2 ^ n : Nat) : Rat) := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr (Rat.natCast_pos.mpr (Nat.two_pow_pos n))))

private theorem rat_div_pow2_mul (a b : Rat) (m n : Nat) :
    (a / ((2 ^ m : Nat) : Rat)) * (b / ((2 ^ n : Nat) : Rat)) =
    (a * b) / ((2 ^ (m + n) : Nat) : Rat) := by
  have hm := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos m))
  have hn := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n))
  have hmn : ((2 ^ m : Nat) : Rat) * ((2 ^ n : Nat) : Rat) = ((2 ^ (m + n) : Nat) : Rat) := by
    rw [← Rat.natCast_mul, ← Nat.pow_add]
  have hmn_ne := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos (m + n)))
  have hcancel : (a / ((2 ^ m : Nat) : Rat)) * (b / ((2 ^ n : Nat) : Rat)) * ((2 ^ (m + n) : Nat) : Rat) =
      (a * b) / ((2 ^ (m + n) : Nat) : Rat) * ((2 ^ (m + n) : Nat) : Rat) := by
    rw [Rat.div_mul_cancel hmn_ne, ← hmn]
    have hre : a / ((2 ^ m : Nat) : Rat) * (b / ((2 ^ n : Nat) : Rat)) *
        (((2 ^ m : Nat) : Rat) * ((2 ^ n : Nat) : Rat)) =
        (a / ((2 ^ m : Nat) : Rat) * ((2 ^ m : Nat) : Rat)) *
        (b / ((2 ^ n : Nat) : Rat) * ((2 ^ n : Nat) : Rat)) := by grind
    rw [hre, Rat.div_mul_cancel hm, Rat.div_mul_cancel hn]
  have h := congrArg (· * ((2 ^ (m + n) : Nat) : Rat)⁻¹) hcancel
  simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hmn_ne, Rat.mul_one] using h

private theorem rat_div_pow2_div2 (a : Rat) (n : Nat) :
    (a / ((2 ^ n : Nat) : Rat)) / 2 = a / ((2 ^ (n + 1) : Nat) : Rat) := by
  have h2 : (2 : Rat) = ((2 ^ 1 : Nat) : Rat) := rfl
  have h := rat_div_pow2_mul a 1 n 1
  rw [Rat.mul_one, ← h2] at h
  rw [← h, Rat.div_def (1 : Rat), Rat.one_mul, Rat.div_def (a / _)]

private theorem rat_div_pow2_scale (a : Rat) {m n : Nat} (hmn : m ≤ n) :
    a / ((2 ^ m : Nat) : Rat) = (a * ((2 ^ (n - m) : Nat) : Rat)) / ((2 ^ n : Nat) : Rat) := by
  have hm := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos m))
  have hn := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n))
  have hpow : ((2 ^ n : Nat) : Rat) = ((2 ^ m : Nat) : Rat) * ((2 ^ (n - m) : Nat) : Rat) := by
    rw [← Rat.natCast_mul, ← Nat.pow_add]; congr 2; omega
  have hcancel : a / ((2 ^ m : Nat) : Rat) * ((2 ^ n : Nat) : Rat) =
      (a * ((2 ^ (n - m) : Nat) : Rat)) / ((2 ^ n : Nat) : Rat) * ((2 ^ n : Nat) : Rat) := by
    rw [Rat.div_mul_cancel hn, hpow, ← Rat.mul_assoc, Rat.div_mul_cancel hm]
  have h := congrArg (· * ((2 ^ n : Nat) : Rat)⁻¹) hcancel
  simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hn, Rat.mul_one] using h

private theorem rat_div_pow2_le {a b : Rat} {m n : Nat} (hmn : n ≤ m)
    (h : a ≤ b * ((2 ^ (m - n) : Nat) : Rat)) :
    a / ((2 ^ m : Nat) : Rat) ≤ b / ((2 ^ n : Nat) : Rat) := by
  rw [rat_div_pow2_scale b hmn, Rat.div_def, Rat.div_def]
  exact Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.inv_pos.mpr (Rat.natCast_pos.mpr (Nat.two_pow_pos m))))

private theorem rat_div_pow2_mono {a : Rat} (ha : 0 ≤ a) {m n : Nat} (hmn : n ≤ m) :
    a / ((2 ^ m : Nat) : Rat) ≤ a / ((2 ^ n : Nat) : Rat) := by
  apply rat_div_pow2_le hmn
  have h1 : (1 : Rat) ≤ ((2 ^ (m - n) : Nat) : Rat) := Rat.natCast_le_natCast.mpr (Nat.two_pow_pos _)
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 ha
  rwa [Rat.mul_one] at h2

private theorem rat_div_pow2_le_div (a c : Rat) (n d : Nat) (hd : 0 < d)
    (h : a * (d : Rat) ≤ c * ((2 ^ n : Nat) : Rat)) :
    a / ((2 ^ n : Nat) : Rat) ≤ c / (d : Rat) := by
  have hd_pos : (0 : Rat) < (d : Rat) := Rat.natCast_pos.mpr hd
  have hn_pos : (0 : Rat) < ((2 ^ n : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos n)
  have h1 := Rat.mul_le_mul_of_nonneg_right
    (Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.inv_pos.mpr hd_pos)))
    (Rat.le_of_lt (Rat.inv_pos.mpr hn_pos))
  rw [Rat.div_def, Rat.div_def]
  have hL : a * (d : Rat) * (d : Rat)⁻¹ * ((2 ^ n : Nat) : Rat)⁻¹ = a * ((2 ^ n : Nat) : Rat)⁻¹ := by
    rw [Rat.mul_assoc a, Rat.mul_inv_cancel _ (Rat.ne_of_gt hd_pos), Rat.mul_one]
  have hR : c * ((2 ^ n : Nat) : Rat) * (d : Rat)⁻¹ * ((2 ^ n : Nat) : Rat)⁻¹ = c * (d : Rat)⁻¹ := by
    have hre : c * ((2 ^ n : Nat) : Rat) * (d : Rat)⁻¹ * ((2 ^ n : Nat) : Rat)⁻¹ =
        c * (d : Rat)⁻¹ * (((2 ^ n : Nat) : Rat) * ((2 ^ n : Nat) : Rat)⁻¹) := by grind
    rw [hre, Rat.mul_inv_cancel _ (Rat.ne_of_gt hn_pos), Rat.mul_one]
  rwa [hL, hR] at h1

/-- Pure-`Rat` accuracy core for `ufp64SqrtEstimate`:
proves `|p^2 - X * 2^60| < 255 * 2^60`, hence `(p - 128)^2 < X * 2^60 < (p + 128)^2`
and `2^60 - 128 < p < 2^61 + 128`. -/
private theorem sqrt_estimate_arith (X S0 Y0 second p_i : Int)
    (hX_lo : 2 ^ 60 ≤ X) (hX_hi : X ≤ 2 ^ 62)
    (hY0_lo : 2 ^ 29 ≤ Y0) (hY0_hi : Y0 ≤ 2 ^ 30)
    (hS0_lo : 2 ^ 30 ≤ S0) (hS0_hi : S0 ≤ 2 ^ 31)
    (hR_b : (X - S0 * S0).natAbs ≤ 2 ^ 43)
    (heps_b : (S0 * Y0 - 2 ^ 60).natAbs ≤ 2 ^ 40)
    (hsec_b :
      let s : Rat := (S0 : Rat) / ((2 ^ 30 : Nat) : Rat)
      let y : Rat := (Y0 : Rat) / ((2 ^ 30 : Nat) : Rat)
      let r : Rat := ((X - S0 * S0 : Int) : Rat) / ((2 ^ 60 : Nat) : Rat)
      let t : Rat := r * y / 2
      let eps : Rat := s * y - 1
      let c_ex_q60 : Rat := -(t * (eps + t * y / 2)) * ((2 ^ 60 : Nat) : Rat)
      c_ex_q60 - 16 ≤ (second : Rat) ∧ (second : Rat) ≤ c_ex_q60 + 16)
    (hp_eq : p_i = S0 * 2 ^ 30 + ((X - S0 * S0) * Y0) / 2 ^ 31 + second) :
    (p_i - 128) * (p_i - 128) < X * 2 ^ 60 ∧
    X * 2 ^ 60 < (p_i + 128) * (p_i + 128) ∧
    2 ^ 60 - 128 < p_i ∧ p_i < 2 ^ 61 + 128 := by
  let R : Int := X - S0 * S0
  let s : Rat := (S0 : Rat) / ((2 ^ 30 : Nat) : Rat)
  let y : Rat := (Y0 : Rat) / ((2 ^ 30 : Nat) : Rat)
  let r : Rat := (R : Rat) / ((2 ^ 60 : Nat) : Rat)
  let x : Rat := (X : Rat) / ((2 ^ 60 : Nat) : Rat)
  let t : Rat := r * y / 2
  let eps : Rat := s * y - 1
  let c : Rat := -(t * (eps + t * y / 2))
  let p_ex : Rat := s + t + c
  let p_r : Rat := (p_i : Rat) / ((2 ^ 60 : Nat) : Rat)
  have h230_pos : (0 : Rat) < ((2 ^ 30 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 30)
  have h260_pos : (0 : Rat) < ((2 ^ 60 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 60)
  have h230_ne := Rat.ne_of_gt h230_pos
  have h260_ne := Rat.ne_of_gt h260_pos
  have h260_sq : ((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by
    rw [← Rat.natCast_mul, ← Nat.pow_add]
  have h60c : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 60 : Int) : Rat) := by
    rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 60
  have h30c : ((2 ^ 30 : Nat) : Rat) = ((2 ^ 30 : Int) : Rat) := by
    rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 30
  -- Scaled bounds: `s ∈ [1, 2]`, `y ∈ [1/2, 1]`, `|r| ≤ 2^-17`, `|eps| ≤ 2^-20`, `|t| ≤ 2^-18`
  have hs_b : 1 ≤ s ∧ s ≤ 2 := by
    dsimp only [s]; rw [Rat.div_def]
    have hlo : ((2 ^ 30 : Nat) : Rat) ≤ (S0 : Rat) := by
      rw [h30c]; exact Rat.intCast_le_intCast.mpr hS0_lo
    have hhi : (S0 : Rat) ≤ 2 * ((2 ^ 30 : Nat) : Rat) := by
      have : (2 : Rat) * ((2 ^ 30 : Nat) : Rat) = ((2 ^ 31 : Int) : Rat) := by
        rw [show (2 : Rat) = ((2 ^ 1 : Nat) : Rat) from rfl, ← Rat.natCast_mul, ← Nat.pow_add,
            Rat.intCast_pow]; exact Rat.natCast_pow 2 31
      rw [this]; exact Rat.intCast_le_intCast.mpr hS0_hi
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h230_pos)
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv
    rw [Rat.mul_inv_cancel _ h230_ne] at h1
    rw [Rat.mul_assoc (2 : Rat), Rat.mul_inv_cancel _ h230_ne, Rat.mul_one] at h2
    exact ⟨h1, h2⟩
  have hy_b : 0 ≤ y ∧ y ≤ 1 := by
    dsimp only [y]; rw [Rat.div_def]
    have hlo : (0 : Rat) ≤ (Y0 : Rat) := show ((0 : Int) : Rat) ≤ (Y0 : Rat) from Rat.intCast_le_intCast.mpr (by omega)
    have hhi : (Y0 : Rat) ≤ ((2 ^ 30 : Nat) : Rat) := by
      rw [h30c]; exact Rat.intCast_le_intCast.mpr hY0_hi
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h230_pos)
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv
    rw [Rat.zero_mul] at h1
    rw [Rat.mul_inv_cancel _ h230_ne] at h2
    exact ⟨h1, h2⟩
  have hr_b : -((1 : Rat) / ((2 ^ 17 : Nat) : Rat)) ≤ r ∧ r ≤ (1 : Rat) / ((2 ^ 17 : Nat) : Rat) := by
    have h43 : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 17 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by
      rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h43c : ((2 ^ 43 : Nat) : Rat) = ((2 ^ 43 : Int) : Rat) := by
      rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 43
    have hRlo : -((2 ^ 43 : Nat) : Rat) ≤ (R : Rat) := by
      rw [h43c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by dsimp only [R]; omega)
    have hRhi : (R : Rat) ≤ ((2 ^ 43 : Nat) : Rat) := by
      rw [h43c]; exact Rat.intCast_le_intCast.mpr (by dsimp only [R]; omega)
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h260_pos)
    have hfrac : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ = (1 : Rat) / ((2 ^ 17 : Nat) : Rat) := by
      have h17ne : ((2 ^ 17 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 17))
      have hmul : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 17 : Nat) : Rat) = 1 := by
        have hre : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 17 : Nat) : Rat) =
            (((2 ^ 43 : Nat) : Rat) * ((2 ^ 17 : Nat) : Rat)) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by grind
        rw [hre, h43, Rat.mul_inv_cancel _ h260_ne]
      have h := congrArg (· * (((2 ^ 17 : Nat) : Rat))⁻¹) hmul
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h17ne, Rat.mul_one, Rat.one_mul] at h
      rw [Rat.div_def, Rat.one_mul]; exact h
    dsimp only [r]; rw [Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hRlo hinv
    have h2 := Rat.mul_le_mul_of_nonneg_right hRhi hinv
    rw [Rat.neg_mul, hfrac] at h1; rw [hfrac] at h2
    exact ⟨h1, h2⟩
  have heps_eq : eps = ((S0 * Y0 - 2 ^ 60 : Int) : Rat) / ((2 ^ 60 : Nat) : Rat) := by
    dsimp only [eps, s, y]
    rw [Rat.intCast_sub, Rat.intCast_mul, ← h60c]
    have hinv2 : ((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹ = ((2 ^ 60 : Nat) : Rat)⁻¹ := by
      have hprod : ((2 ^ 60 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) = 1 := by
        rw [← h260_sq]
        have hre : ((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) =
            (((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) * (((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) := by grind
        rw [hre, Rat.mul_inv_cancel _ h230_ne, Rat.mul_one]
      have h := congrArg (((2 ^ 60 : Nat) : Rat)⁻¹ * ·) hprod
      simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ h260_ne, Rat.one_mul, Rat.mul_one] using h
    rw [Rat.div_def, Rat.div_def, Rat.div_def]
    have hre : (S0 : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹ * ((Y0 : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) - 1 =
        (S0 : Rat) * (Y0 : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) -
        ((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by
      rw [Rat.mul_inv_cancel _ h260_ne]; grind
    rw [hre, hinv2]; grind
  have heps_b_r : -((1 : Rat) / ((2 ^ 20 : Nat) : Rat)) ≤ eps ∧ eps ≤ (1 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
    have h40 : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 20 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by
      rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h40c : ((2 ^ 40 : Nat) : Rat) = ((2 ^ 40 : Int) : Rat) := by
      rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 40
    have hlo : -((2 ^ 40 : Nat) : Rat) ≤ ((S0 * Y0 - 2 ^ 60 : Int) : Rat) := by
      rw [h40c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hhi : ((S0 * Y0 - 2 ^ 60 : Int) : Rat) ≤ ((2 ^ 40 : Nat) : Rat) := by
      rw [h40c]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h260_pos)
    have hfrac : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ = (1 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
      have h20ne : ((2 ^ 20 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 20))
      have hmul : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 20 : Nat) : Rat) = 1 := by
        have hre : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 20 : Nat) : Rat) =
            (((2 ^ 40 : Nat) : Rat) * ((2 ^ 20 : Nat) : Rat)) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by grind
        rw [hre, h40, Rat.mul_inv_cancel _ h260_ne]
      have h := congrArg (· * (((2 ^ 20 : Nat) : Rat))⁻¹) hmul
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h20ne, Rat.mul_one, Rat.one_mul] at h
      rw [Rat.div_def, Rat.one_mul]; exact h
    rw [heps_eq, Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv
    rw [Rat.neg_mul, hfrac] at h1; rw [hfrac] at h2
    exact ⟨h1, h2⟩
  -- `|t| ≤ 2^-18`, `|c| ≤ 3 * 2^-38`
  have ht_b : -((1 : Rat) / ((2 ^ 18 : Nat) : Rat)) ≤ t ∧ t ≤ (1 : Rat) / ((2 ^ 18 : Nat) : Rat) := by
    have hry := rat_abs_mul_le hr_b (by grind : -(1 : Rat) ≤ y ∧ y ≤ 1)
      (rat_div_pow2_nn (by decide) 17) (by decide)
    dsimp only [t]
    have h18 : (1 : Rat) / ((2 ^ 17 : Nat) : Rat) * 1 / 2 = (1 : Rat) / ((2 ^ 18 : Nat) : Rat) := by
      rw [Rat.mul_one, rat_div_pow2_div2]
    grind
  have hc_b : -((3 : Rat) / ((2 ^ 38 : Nat) : Rat)) ≤ c ∧ c ≤ (3 : Rat) / ((2 ^ 38 : Nat) : Rat) := by
    have hty := rat_abs_mul_le ht_b (by grind : -(1 : Rat) ≤ y ∧ y ≤ 1)
      (rat_div_pow2_nn (by decide) 18) (by decide)
    have hinner : -((3 : Rat) / ((2 ^ 20 : Nat) : Rat)) ≤ eps + t * y / 2 ∧
        eps + t * y / 2 ≤ (3 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
      have h1 : (1 : Rat) / ((2 ^ 18 : Nat) : Rat) * 1 / 2 = (2 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
        rw [Rat.mul_one, rat_div_pow2_div2, rat_div_pow2_scale (1 : Rat) (m := 19) (n := 20) (by decide),
            Rat.one_mul]; rfl
      grind
    have hprod := rat_abs_mul_le ht_b hinner
      (rat_div_pow2_nn (by decide) 18) (rat_div_pow2_nn (by decide) 20)
    have h38 : (1 : Rat) / ((2 ^ 18 : Nat) : Rat) * ((3 : Rat) / ((2 ^ 20 : Nat) : Rat)) =
        (3 : Rat) / ((2 ^ 38 : Nat) : Rat) := by rw [rat_div_pow2_mul, Rat.one_mul]
    dsimp only [c]; grind
  -- Bound `|p_ex^2 - x| ≤ 121 / 2^60` via `sqrt_poly_identity`!
  have hx_eq : s * s + r = x := by
    dsimp only [s, r, x, R]
    rw [Rat.intCast_sub, Rat.intCast_mul, Rat.div_def, Rat.div_def, Rat.div_def]
    have hinv2 : ((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹ = ((2 ^ 60 : Nat) : Rat)⁻¹ := by
      have hprod : ((2 ^ 60 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) = 1 := by
        rw [← h260_sq]
        have hre : ((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) =
            (((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) * (((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) := by grind
        rw [hre, Rat.mul_inv_cancel _ h230_ne, Rat.mul_one]
      have h := congrArg (((2 ^ 60 : Nat) : Rat)⁻¹ * ·) hprod
      simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ h260_ne, Rat.one_mul, Rat.mul_one] using h
    have hre : (S0 : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹ * ((S0 : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) =
        (S0 : Rat) * (S0 : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) := by grind
    rw [hre, hinv2]; grind
  have hpex_sq : -((121 : Rat) / ((2 ^ 60 : Nat) : Rat)) ≤ p_ex * p_ex - x ∧
      p_ex * p_ex - x ≤ (121 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
    rw [← hx_eq]
    have hid := sqrt_poly_identity s y r
    dsimp only [p_ex, t, eps, c] at hid ⊢
    rw [hid]
    have he2 := rat_abs_mul_le heps_b_r heps_b_r (rat_div_pow2_nn (by decide) 20) (rat_div_pow2_nn (by decide) 20)
    rw [rat_div_pow2_mul, Rat.one_mul] at he2
    have hre2 := rat_abs_mul_le hr_b he2 (rat_div_pow2_nn (by decide) 17) (rat_div_pow2_nn (by decide) 40)
    rw [rat_div_pow2_mul, Rat.one_mul] at hre2
    have ht2 := rat_abs_mul_le ht_b ht_b (rat_div_pow2_nn (by decide) 18) (rat_div_pow2_nn (by decide) 18)
    rw [rat_div_pow2_mul, Rat.one_mul] at ht2
    have het2 := rat_abs_mul_le heps_b_r ht2 (rat_div_pow2_nn (by decide) 20) (rat_div_pow2_nn (by decide) 36)
    rw [rat_div_pow2_mul, Rat.one_mul] at het2
    have htc := rat_abs_mul_le ht_b hc_b (rat_div_pow2_nn (by decide) 18) (rat_div_pow2_nn (by decide) 38)
    rw [rat_div_pow2_mul, Rat.one_mul] at htc
    have hc2 := rat_abs_mul_le hc_b hc_b (rat_div_pow2_nn (by decide) 38) (rat_div_pow2_nn (by decide) 38)
    rw [rat_div_pow2_mul] at hc2
    have hb1 : (1 : Rat) / ((2 ^ 57 : Nat) : Rat) = (8 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
      rw [rat_div_pow2_scale (1 : Rat) (m := 57) (n := 60) (by decide), Rat.one_mul]; rfl
    have hb2 : (1 : Rat) / ((2 ^ 56 : Nat) : Rat) = (16 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
      rw [rat_div_pow2_scale (1 : Rat) (m := 56) (n := 60) (by decide), Rat.one_mul]; rfl
    have hb3 : 2 * ((3 : Rat) / ((2 ^ 56 : Nat) : Rat)) = (96 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
      rw [rat_div_pow2_scale (3 : Rat) (m := 56) (n := 60) (by decide),
          show ((2 ^ (60 - 56) : Nat) : Rat) = 16 from rfl, Rat.div_def, Rat.div_def]; grind
    have hb4 : (3 * 3 : Rat) / ((2 ^ 76 : Nat) : Rat) ≤ (1 : Rat) / ((2 ^ 60 : Nat) : Rat) :=
      Rat.le_trans (rat_div_pow2_mono (by grind) (n := 64) (by decide))
        (rat_div_pow2_le (by decide) (by rw [Rat.one_mul, show ((2 ^ (64 - 60) : Nat) : Rat) = 16 from rfl]; grind))
    grind
  -- Bound `|p_r - p_ex| ≤ 17 / 2^60`!
  have hdelta_b : -((17 : Rat) / ((2 ^ 60 : Nat) : Rat)) ≤ p_r - p_ex ∧
      p_r - p_ex ≤ (17 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
    have hdm := Int.mul_ediv_add_emod (R * Y0) (2 ^ 31 : Int)
    have hm0 := Int.emod_nonneg (R * Y0) (by decide : (2 ^ 31 : Int) ≠ 0)
    have hm1 := Int.emod_lt_of_pos (R * Y0) (by decide : (0 : Int) < 2 ^ 31)
    have hdiv_r : ((R * Y0 / 2 ^ 31 : Int) : Rat) =
        ((R : Rat) * (Y0 : Rat) - ((R * Y0 % 2 ^ 31 : Int) : Rat)) / ((2 ^ 31 : Nat) : Rat) := by
      have h1 : ((R * Y0 / 2 ^ 31 : Int) : Rat) * ((2 ^ 31 : Nat) : Rat) =
          (R : Rat) * (Y0 : Rat) - ((R * Y0 % 2 ^ 31 : Int) : Rat) := by
        have hi : (R * Y0 / 2 ^ 31) * 2 ^ 31 = R * Y0 - R * Y0 % 2 ^ 31 := by omega
        have := congrArg (fun z : Int => (z : Rat)) hi
        have h31c : ((2 ^ 31 : Nat) : Rat) = ((2 ^ 31 : Int) : Rat) := by
          rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 31
        rw [Rat.intCast_mul, Rat.intCast_sub, Rat.intCast_mul, ← h31c] at this
        exact this
      have h31ne : ((2 ^ 31 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 31))
      rw [← h1, Rat.mul_div_cancel h31ne]
    have ht_q60 : t * ((2 ^ 60 : Nat) : Rat) = (R : Rat) * (Y0 : Rat) / ((2 ^ 31 : Nat) : Rat) := by
      dsimp only [t, r, y]
      have h31 : ((2 ^ 31 : Nat) : Rat) = ((2 ^ 30 : Nat) : Rat) * 2 := by
        rw [show (31 : Nat) = 30 + 1 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl
      have h31ne : ((2 ^ 31 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 31))
      have hcancel : (R : Rat) / ((2 ^ 60 : Nat) : Rat) * ((Y0 : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2 *
          ((2 ^ 60 : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat) =
          (R : Rat) * (Y0 : Rat) / ((2 ^ 31 : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat) := by
        rw [Rat.div_mul_cancel h31ne, h31]
        have h2ne : (2 : Rat) ≠ 0 := by decide
        have hre : (R : Rat) / ((2 ^ 60 : Nat) : Rat) * ((Y0 : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2 *
            ((2 ^ 60 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat) * 2) =
            ((R : Rat) / ((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) *
            ((Y0 : Rat) / ((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)) *
            ((1 / 2 : Rat) * 2) := by
          simp only [Rat.div_def]; grind
        rw [hre, Rat.div_mul_cancel h260_ne, Rat.div_mul_cancel h230_ne,
            show (1 / 2 : Rat) * 2 = 1 from by grind, Rat.mul_one]
      have h := congrArg (· * (((2 ^ 31 : Nat) : Rat))⁻¹) hcancel
      simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ h31ne, Rat.mul_one] using h
    have hs_q60 : s * ((2 ^ 60 : Nat) : Rat) = (S0 : Rat) * ((2 ^ 30 : Nat) : Rat) := by
      dsimp only [s]
      rw [← h260_sq, ← Rat.mul_assoc, Rat.div_mul_cancel h230_ne]
    have hp_diff : (p_i : Rat) - p_ex * ((2 ^ 60 : Nat) : Rat) =
        -((R * Y0 % 2 ^ 31 : Int) : Rat) / ((2 ^ 31 : Nat) : Rat) +
        ((second : Rat) - c * ((2 ^ 60 : Nat) : Rat)) := by
      dsimp only [p_ex]
      have hpi : (p_i : Rat) = (S0 : Rat) * ((2 ^ 30 : Nat) : Rat) +
          ((R * Y0 / 2 ^ 31 : Int) : Rat) + (second : Rat) := by
        rw [hp_eq, Rat.intCast_add, Rat.intCast_add, Rat.intCast_mul, ← h30c]
      rw [hpi, hdiv_r]
      have hdist : (s + t + c) * ((2 ^ 60 : Nat) : Rat) =
          s * ((2 ^ 60 : Nat) : Rat) + t * ((2 ^ 60 : Nat) : Rat) + c * ((2 ^ 60 : Nat) : Rat) := by grind
      rw [hdist, hs_q60, ht_q60]
      simp only [Rat.div_def]; grind
    have hrem_b : (0 : Rat) ≤ ((R * Y0 % 2 ^ 31 : Int) : Rat) / ((2 ^ 31 : Nat) : Rat) ∧
        ((R * Y0 % 2 ^ 31 : Int) : Rat) / ((2 ^ 31 : Nat) : Rat) ≤ 1 := by
      have h31pos : (0 : Rat) < ((2 ^ 31 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 31)
      have h31c : ((2 ^ 31 : Nat) : Rat) = ((2 ^ 31 : Int) : Rat) := by
        rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 31
      have h0 : (0 : Rat) ≤ ((R * Y0 % 2 ^ 31 : Int) : Rat) :=
        show ((0 : Int) : Rat) ≤ _ from Rat.intCast_le_intCast.mpr hm0
      have h1 : ((R * Y0 % 2 ^ 31 : Int) : Rat) ≤ ((2 ^ 31 : Nat) : Rat) := by
        rw [h31c]; exact Rat.intCast_le_intCast.mpr (Int.le_of_lt hm1)
      have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h31pos)
      rw [Rat.div_def]
      have ha := Rat.mul_le_mul_of_nonneg_right h0 hinv
      have hb := Rat.mul_le_mul_of_nonneg_right h1 hinv
      rw [Rat.zero_mul] at ha; rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt h31pos)] at hb
      exact ⟨ha, hb⟩
    have hnum_b : -17 ≤ (p_i : Rat) - p_ex * ((2 ^ 60 : Nat) : Rat) ∧
        (p_i : Rat) - p_ex * ((2 ^ 60 : Nat) : Rat) ≤ 17 := by
      rw [hp_diff]; dsimp only [c, t, eps, s, y, r, R] at hsec_b ⊢; grind
    have hpr_diff : p_r - p_ex = ((p_i : Rat) - p_ex * ((2 ^ 60 : Nat) : Rat)) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by
      dsimp only [p_r]; rw [Rat.div_def]
      have hre : ((p_i : Rat) - p_ex * ((2 ^ 60 : Nat) : Rat)) * ((2 ^ 60 : Nat) : Rat)⁻¹ =
          (p_i : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ - p_ex * (((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹) := by grind
      rw [Rat.mul_inv_cancel _ h260_ne, Rat.mul_one] at hre
      exact hre.symm
    rw [hpr_diff, Rat.div_def]
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h260_pos)
    have h1 := Rat.mul_le_mul_of_nonneg_right hnum_b.1 hinv
    have h2 := Rat.mul_le_mul_of_nonneg_right hnum_b.2 hinv
    exact ⟨by grind, h2⟩
  -- Combine `|p_r^2 - x| < 200 / 2^60`!
  have hp_sq_err : -((200 : Rat) / ((2 ^ 60 : Nat) : Rat)) < p_r * p_r - x ∧
      p_r * p_r - x < (200 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
    have h1_18 : (1 : Rat) / ((2 ^ 18 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
      Rat.le_trans (rat_div_pow2_mono (by decide) (n := 7) (by decide))
        (rat_div_pow2_le_div 1 1 7 100 (by decide)
          (by simpa [Rat.one_mul] using Rat.natCast_le_natCast.mpr (by decide : 100 ≤ 2 ^ 7)))
    have h2_38 : (3 : Rat) / ((2 ^ 38 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
      Rat.le_trans (rat_div_pow2_mono (by decide) (n := 9) (by decide))
        (rat_div_pow2_le_div 3 1 9 100 (by decide)
          (by rw [Rat.one_mul, show (3 : Rat) = ((3 : Nat) : Rat) from rfl, ← Rat.natCast_mul]
              exact Rat.natCast_le_natCast.mpr (by decide)))
    have hpex_b : (0 : Rat) ≤ p_ex ∧ p_ex ≤ (21 : Rat) / 10 := by
      dsimp only [p_ex]; grind
    have hdel := hdelta_b
    have h2pd := rat_abs_mul_le (by grind : -((21 : Rat) / 10) ≤ p_ex ∧ p_ex ≤ (21 : Rat) / 10)
      hdel (by grind) (rat_div_pow2_nn (by decide) 60)
    have hd2 := rat_abs_mul_le hdel hdel (rat_div_pow2_nn (by decide) 60) (rat_div_pow2_nn (by decide) 60)
    have hcoeff1 : 2 * ((21 : Rat) / 10 * ((17 : Rat) / ((2 ^ 60 : Nat) : Rat))) <
        (72 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
      have : (2 : Rat) * ((21 : Rat) / 10 * 17) < 72 := by grind
      have hinv := Rat.inv_pos.mpr h260_pos
      have := Rat.mul_lt_mul_of_pos_right this hinv
      rw [Rat.div_def, Rat.div_def]; grind
    have hcoeff2 : (17 : Rat) / ((2 ^ 60 : Nat) : Rat) * ((17 : Rat) / ((2 ^ 60 : Nat) : Rat)) <
        (1 : Rat) / ((2 ^ 60 : Nat) : Rat) := by
      have h1 : (17 : Rat) * 17 < ((2 ^ 60 : Nat) : Rat) := by
        rw [h60c, show (17 : Rat) * 17 = ((289 : Int) : Rat) from by grind]
        exact Rat.intCast_lt_intCast.mpr (by decide)
      have hinv := Rat.inv_pos.mpr h260_pos
      have h2 := Rat.mul_lt_mul_of_pos_right (Rat.mul_lt_mul_of_pos_right h1 hinv) hinv
      rw [Rat.div_def, Rat.div_def, Rat.one_mul]
      have hre : (17 : Rat) * 17 * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 60 : Nat) : Rat)⁻¹ =
          (17 : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * (17 * ((2 ^ 60 : Nat) : Rat)⁻¹) := by grind
      rw [hre, Rat.mul_inv_cancel _ h260_ne, Rat.one_mul] at h2
      exact h2
    have hident : p_r * p_r - x = (p_ex * p_ex - x) + 2 * (p_ex * (p_r - p_ex)) + (p_r - p_ex) * (p_r - p_ex) := by grind
    rw [hident]; grind
  -- Convert back to exact `Int` inequality `|p_i^2 - X * 2^60| < 200 * 2^60`!
  have hp_int_err : -(200 * 2 ^ 60 : Int) < p_i * p_i - X * 2 ^ 60 ∧
      p_i * p_i - X * 2 ^ 60 < (200 * 2 ^ 60 : Int) := by
    have h2120_pos : (0 : Rat) < ((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat) := Rat.mul_pos h260_pos h260_pos
    have hscale : (p_r * p_r - x) * (((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) =
        ((p_i * p_i - X * 2 ^ 60 : Int) : Rat) := by
      dsimp only [p_r, x]
      rw [Rat.intCast_sub, Rat.intCast_mul, Rat.intCast_mul, ← h60c, Rat.div_def, Rat.div_def]
      have hre : ((p_i : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((p_i : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹) -
          (X : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹) * (((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) =
          (p_i : Rat) * (p_i : Rat) * ((((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 60 : Nat) : Rat)) *
            (((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 60 : Nat) : Rat))) -
          (X : Rat) * ((2 ^ 60 : Nat) : Rat) * (((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 60 : Nat) : Rat)) := by grind
      rw [hre]; simp only [Rat.inv_mul_cancel _ h260_ne, Rat.mul_one]
    have h200 : (200 : Rat) / ((2 ^ 60 : Nat) : Rat) * (((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) =
        ((200 * 2 ^ 60 : Int) : Rat) := by
      rw [Rat.div_def, Rat.intCast_mul, ← h60c]
      have hre : (200 : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * (((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) =
          (200 : Rat) * ((2 ^ 60 : Nat) : Rat) * (((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 60 : Nat) : Rat)) := by grind
      rw [hre, Rat.inv_mul_cancel _ h260_ne, Rat.mul_one]; rfl
    have h1 := Rat.mul_lt_mul_of_pos_right hp_sq_err.1 h2120_pos
    have h2 := Rat.mul_lt_mul_of_pos_right hp_sq_err.2 h2120_pos
    rw [hscale, Rat.neg_mul, h200, ← Rat.intCast_neg] at h1
    rw [hscale, h200] at h2
    exact ⟨Rat.intCast_lt_intCast.mp h1, Rat.intCast_lt_intCast.mp h2⟩
  -- Deduce `2^60 - 128 < p_i < 2^61 + 128` AND `(p_i - 128)^2 < X * 2^60 < (p_i + 128)^2`!
  have hp_pos : 0 < p_i := by
    have : (0 : Rat) < p_r := by
      have h1 : (1 : Rat) / ((2 ^ 18 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
        Rat.le_trans (rat_div_pow2_mono (by decide) (n := 7) (by decide))
          (rat_div_pow2_le_div 1 1 7 100 (by decide)
            (by simpa [Rat.one_mul] using Rat.natCast_le_natCast.mpr (by decide : 100 ≤ 2 ^ 7)))
      have h2 : (3 : Rat) / ((2 ^ 38 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
        Rat.le_trans (rat_div_pow2_mono (by decide) (n := 9) (by decide))
          (rat_div_pow2_le_div 3 1 9 100 (by decide)
            (by rw [Rat.one_mul, show (3 : Rat) = ((3 : Nat) : Rat) from rfl, ← Rat.natCast_mul]
                exact Rat.natCast_le_natCast.mpr (by decide)))
      have h3 : (17 : Rat) / ((2 ^ 60 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
        Rat.le_trans (rat_div_pow2_mono (by decide) (n := 12) (by decide))
          (rat_div_pow2_le_div 17 1 12 100 (by decide)
            (by rw [Rat.one_mul, show (17 : Rat) = ((17 : Nat) : Rat) from rfl, ← Rat.natCast_mul]
                exact Rat.natCast_le_natCast.mpr (by decide)))
      dsimp only [p_ex] at hdelta_b; grind
    have hmul := Rat.mul_pos this h260_pos
    dsimp only [p_r] at hmul; rw [Rat.div_mul_cancel h260_ne] at hmul
    exact Rat.intCast_lt_intCast.mp (by simpa using hmul)
  have hp_lo : 2 ^ 60 - 128 < p_i := by
    by_cases h : p_i ≤ 2 ^ 60 - 128
    · exfalso
      have hsq : p_i * p_i ≤ (2 ^ 60 - 128) * (2 ^ 60 - 128) := Int.mul_le_mul h h (by omega) (by omega)
      have hXsq : (2 ^ 60 : Int) * 2 ^ 60 ≤ X * 2 ^ 60 := Int.mul_le_mul_of_nonneg_right hX_lo (by decide)
      omega
    · omega
  have hp_hi : p_i < 2 ^ 61 + 128 := by
    by_cases h : 2 ^ 61 + 128 ≤ p_i
    · exfalso
      have hsq : (2 ^ 61 + 128) * (2 ^ 61 + 128) ≤ p_i * p_i := Int.mul_le_mul h h (by omega) (by omega)
      have hXsq : X * 2 ^ 60 ≤ (2 ^ 62 : Int) * 2 ^ 60 := Int.mul_le_mul_of_nonneg_right hX_hi (by decide)
      omega
    · omega
  have hlt1 : (p_i - 128) * (p_i - 128) < X * 2 ^ 60 := by
    have hexp : (p_i - 128) * (p_i - 128) = p_i * p_i - 256 * p_i + 16384 := by grind
    omega
  have hlt2 : X * 2 ^ 60 < (p_i + 128) * (p_i + 128) := by
    have hexp : (p_i + 128) * (p_i + 128) = p_i * p_i + 256 * p_i + 16384 := by grind
    omega
  exact ⟨hlt1, hlt2, hp_lo, hp_hi⟩

private theorem sqrt_second_abs_bound (S Y Rv sc : Int)
    (_hS0 : 2 ^ 30 ≤ S) (_hS1 : S ≤ 2 ^ 31) (hY0 : 2 ^ 29 ≤ Y) (hY1 : Y ≤ 2 ^ 30)
    (hRv : Rv.natAbs ≤ 2 ^ 43) (hSY : (S * Y - 2 ^ 60).natAbs ≤ 2 ^ 40)
    (hsb :
      let s : Rat := (S : Rat) / ((2 ^ 30 : Nat) : Rat)
      let y : Rat := (Y : Rat) / ((2 ^ 30 : Nat) : Rat)
      let r : Rat := (Rv : Rat) / ((2 ^ 60 : Nat) : Rat)
      let t : Rat := r * y / 2
      let eps : Rat := s * y - 1
      let c_ex_q60 : Rat := -(t * (eps + t * y / 2)) * ((2 ^ 60 : Nat) : Rat)
      c_ex_q60 - 16 ≤ (sc : Rat) ∧ (sc : Rat) ≤ c_ex_q60 + 16) :
    sc.natAbs ≤ 2 ^ 25 := by
  dsimp only at hsb
  have h230_pos : (0 : Rat) < ((2 ^ 30 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 30)
  have h260_pos : (0 : Rat) < ((2 ^ 60 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 60)
  have h230_ne := Rat.ne_of_gt h230_pos; have h260_ne := Rat.ne_of_gt h260_pos
  have h60c : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 60 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 60
  have h30c : ((2 ^ 30 : Nat) : Rat) = ((2 ^ 30 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 30
  have hy_b : -(1 : Rat) ≤ (Y : Rat) / ((2 ^ 30 : Nat) : Rat) ∧ (Y : Rat) / ((2 ^ 30 : Nat) : Rat) ≤ 1 := by
    rw [Rat.div_def]
    have hlo : (0 : Rat) ≤ (Y : Rat) := show ((0 : Int) : Rat) ≤ (Y : Rat) from Rat.intCast_le_intCast.mpr (by omega)
    have hhi : (Y : Rat) ≤ ((2 ^ 30 : Nat) : Rat) := by rw [h30c]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h230_pos)
    have ha := Rat.mul_le_mul_of_nonneg_right hlo hinv
    have hb := Rat.mul_le_mul_of_nonneg_right hhi hinv
    rw [Rat.zero_mul] at ha; rw [Rat.mul_inv_cancel _ h230_ne] at hb; grind
  have hr_b : -((1 : Rat) / ((2 ^ 17 : Nat) : Rat)) ≤ (Rv : Rat) / ((2 ^ 60 : Nat) : Rat) ∧
      (Rv : Rat) / ((2 ^ 60 : Nat) : Rat) ≤ (1 : Rat) / ((2 ^ 17 : Nat) : Rat) := by
    have h43 : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 17 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h43c : ((2 ^ 43 : Nat) : Rat) = ((2 ^ 43 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 43
    have hlo : -((2 ^ 43 : Nat) : Rat) ≤ (Rv : Rat) := by rw [h43c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hhi : (Rv : Rat) ≤ ((2 ^ 43 : Nat) : Rat) := by rw [h43c]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h260_pos)
    have hfrac : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ = (1 : Rat) / ((2 ^ 17 : Nat) : Rat) := by
      have h17ne : ((2 ^ 17 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 17))
      have hmul : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 17 : Nat) : Rat) = 1 := by
        have hre : ((2 ^ 43 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 17 : Nat) : Rat) =
            (((2 ^ 43 : Nat) : Rat) * ((2 ^ 17 : Nat) : Rat)) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by grind
        rw [hre, h43, Rat.mul_inv_cancel _ h260_ne]
      have h := congrArg (· * (((2 ^ 17 : Nat) : Rat))⁻¹) hmul
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h17ne, Rat.mul_one, Rat.one_mul] at h
      rw [Rat.div_def, Rat.one_mul]; exact h
    rw [Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv; rw [Rat.neg_mul, hfrac] at h1
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv; rw [hfrac] at h2
    exact ⟨h1, h2⟩
  have heps_b : -((1 : Rat) / ((2 ^ 20 : Nat) : Rat)) ≤ (S : Rat) / ((2 ^ 30 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) - 1 ∧
      (S : Rat) / ((2 ^ 30 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) - 1 ≤ (1 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
    have h260_sq : ((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by rw [← Rat.natCast_mul, ← Nat.pow_add]
    have hinv2 : ((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹ = ((2 ^ 60 : Nat) : Rat)⁻¹ := by
      have hprod : ((2 ^ 60 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) = 1 := by
        rw [← h260_sq]
        have hre : ((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) =
            (((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) * (((2 ^ 30 : Nat) : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) := by grind
        rw [hre, Rat.mul_inv_cancel _ h230_ne, Rat.mul_one]
      have h := congrArg (((2 ^ 60 : Nat) : Rat)⁻¹ * ·) hprod
      simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ h260_ne, Rat.one_mul, Rat.mul_one] using h
    have heq : (S : Rat) / ((2 ^ 30 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) - 1 =
        ((S * Y - 2 ^ 60 : Int) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by
      rw [Rat.intCast_sub, Rat.intCast_mul, ← h60c, Rat.div_def, Rat.div_def]
      have hre : (S : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹ * ((Y : Rat) * ((2 ^ 30 : Nat) : Rat)⁻¹) - 1 =
          (S : Rat) * (Y : Rat) * (((2 ^ 30 : Nat) : Rat)⁻¹ * ((2 ^ 30 : Nat) : Rat)⁻¹) -
          ((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by rw [Rat.mul_inv_cancel _ h260_ne]; grind
      rw [hre, hinv2]; grind
    have h40 : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 20 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h40c : ((2 ^ 40 : Nat) : Rat) = ((2 ^ 40 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 40
    have hlo : -((2 ^ 40 : Nat) : Rat) ≤ ((S * Y - 2 ^ 60 : Int) : Rat) := by rw [h40c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hhi : ((S * Y - 2 ^ 60 : Int) : Rat) ≤ ((2 ^ 40 : Nat) : Rat) := by rw [h40c]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h260_pos)
    have hfrac : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ = (1 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
      have h20ne : ((2 ^ 20 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 20))
      have hmul : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 20 : Nat) : Rat) = 1 := by
        have hre : ((2 ^ 40 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)⁻¹ * ((2 ^ 20 : Nat) : Rat) =
            (((2 ^ 40 : Nat) : Rat) * ((2 ^ 20 : Nat) : Rat)) * ((2 ^ 60 : Nat) : Rat)⁻¹ := by grind
        rw [hre, h40, Rat.mul_inv_cancel _ h260_ne]
      have h := congrArg (· * (((2 ^ 20 : Nat) : Rat))⁻¹) hmul
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h20ne, Rat.mul_one, Rat.one_mul] at h
      rw [Rat.div_def, Rat.one_mul]; exact h
    rw [heq]
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv; rw [Rat.neg_mul, hfrac] at h1
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv; rw [hfrac] at h2
    exact ⟨h1, h2⟩
  have ht_b : -((1 : Rat) / ((2 ^ 18 : Nat) : Rat)) ≤ ((Rv : Rat) / ((2 ^ 60 : Nat) : Rat)) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2 ∧
      ((Rv : Rat) / ((2 ^ 60 : Nat) : Rat)) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2 ≤ (1 : Rat) / ((2 ^ 18 : Nat) : Rat) := by
    have h := rat_abs_mul_le hr_b hy_b (rat_div_pow2_nn (by decide) 17) (by decide)
    have h18 : (1 : Rat) / ((2 ^ 17 : Nat) : Rat) * 1 / 2 = (1 : Rat) / ((2 ^ 18 : Nat) : Rat) := by
      rw [Rat.mul_one, rat_div_pow2_div2]
    grind
  have hty := rat_abs_mul_le ht_b hy_b (rat_div_pow2_nn (by decide) 18) (by decide)
  have hinner : -((3 : Rat) / ((2 ^ 20 : Nat) : Rat)) ≤
      ((S : Rat) / ((2 ^ 30 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) - 1) +
      ((Rv : Rat) / ((2 ^ 60 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2 ∧
      ((S : Rat) / ((2 ^ 30 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) - 1) +
      ((Rv : Rat) / ((2 ^ 60 : Nat) : Rat) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2) * ((Y : Rat) / ((2 ^ 30 : Nat) : Rat)) / 2 ≤
      (3 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
    have h1 : (1 : Rat) / ((2 ^ 18 : Nat) : Rat) * 1 / 2 = (2 : Rat) / ((2 ^ 20 : Nat) : Rat) := by
      rw [Rat.mul_one, rat_div_pow2_div2, rat_div_pow2_scale (1 : Rat) (m := 19) (n := 20) (by decide),
          Rat.one_mul]; rfl
    grind
  have hprod := rat_abs_mul_le ht_b hinner (rat_div_pow2_nn (by decide) 18) (rat_div_pow2_nn (by decide) 20)
  have h38 : (1 : Rat) / ((2 ^ 18 : Nat) : Rat) * ((3 : Rat) / ((2 ^ 20 : Nat) : Rat)) =
      (3 : Rat) / ((2 ^ 38 : Nat) : Rat) := by rw [rat_div_pow2_mul, Rat.one_mul]
  have h38_60 : (3 : Rat) / ((2 ^ 38 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat) = ((3 * 2 ^ 22 : Int) : Rat) := by
    have h22 : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 38 : Nat) : Rat) * ((2 ^ 22 : Nat) : Rat) := by rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h38ne : ((2 ^ 38 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 38))
    rw [h22, Rat.div_def]
    have hre : (3 : Rat) * (((2 ^ 38 : Nat) : Rat))⁻¹ * (((2 ^ 38 : Nat) : Rat) * ((2 ^ 22 : Nat) : Rat)) =
        (3 : Rat) * ((2 ^ 22 : Nat) : Rat) * ((((2 ^ 38 : Nat) : Rat))⁻¹ * ((2 ^ 38 : Nat) : Rat)) := by grind
    rw [hre, Rat.inv_mul_cancel _ h38ne, Rat.mul_one, Rat.intCast_mul, Rat.intCast_pow, Rat.natCast_pow]; rfl
  have hsc_lo : (((-(2 ^ 25 : Int)) : Int) : Rat) ≤ (sc : Rat) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hprod.1 (Rat.le_of_lt h260_pos)
    have h2 := Rat.mul_le_mul_of_nonneg_right hprod.2 (Rat.le_of_lt h260_pos)
    rw [h38, Rat.neg_mul, h38_60] at h1; rw [h38, h38_60] at h2
    have hle := Rat.intCast_le_intCast.mpr (by decide : -(2 ^ 25 : Int) ≤ -(3 * 2 ^ 22 : Int) - 16)
    rw [Rat.intCast_sub, Rat.intCast_neg] at hle
    grind
  have hsc_hi : (sc : Rat) ≤ ((2 ^ 25 : Int) : Rat) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hprod.1 (Rat.le_of_lt h260_pos)
    have h2 := Rat.mul_le_mul_of_nonneg_right hprod.2 (Rat.le_of_lt h260_pos)
    rw [h38, Rat.neg_mul, h38_60] at h1; rw [h38, h38_60] at h2
    have hle := Rat.intCast_le_intCast.mpr (by decide : (3 * 2 ^ 22 : Int) + 16 ≤ (2 ^ 25 : Int))
    rw [Rat.intCast_add] at hle
    grind
  have hlo_i : -(2 ^ 25 : Int) ≤ sc := Rat.intCast_le_intCast.mp hsc_lo
  have hhi_i : sc ≤ (2 ^ 25 : Int) := Rat.intCast_le_intCast.mp hsc_hi
  omega

/-- Exact specification of `ufp64SqrtEstimate` on positive finite inputs. -/
theorem ufp64SqrtEstimate_spec (a : Ufp64) (ea : Int) (y0_q23 s0_q23 : Nat) (second : Int)
    (ha : a.Valid) (hae : a.exp = .finite ea) (ha_pos : 0 < a.m.toInt)
    (hseed : SqrtSeedValid a.m (expOdd a.exp) y0_q23 s0_q23 second) :
    let odd := expOdd a.exp
    let r := ufp64SqrtEstimate a y0_q23 s0_q23 second
    r.exp = .finite (ea / 2) ∧
    (r.m.toInt - 128) * (r.m.toInt - 128) < a.m.toInt * (2 ^ (60 + odd) : Int) ∧
    a.m.toInt * (2 ^ (60 + odd) : Int) < (r.m.toInt + 128) * (r.m.toInt + 128) ∧
    2 ^ 60 - 128 < r.m.toInt ∧ r.m.toInt < 2 ^ 61 + 128 := by
  intro odd r
  have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
  have hodd_eq : odd = (ea % 2).toNat := by dsimp only [odd, expOdd]; rw [hae]
  have hodd_le : odd ≤ 1 := by rw [hodd_eq]; exact (expHalf_odd_spec ea).2
  rcases hseed with ⟨hy_lo, hy_hi, hs_lo, hs_hi, hR_b, heps_b, hsec_lo, hsec_hi⟩
  -- `r.exp = .finite (ea / 2)` since `a.m.msb = false`!
  have hmsb_f : a.m.msb = false := by
    rw [BitVec.msb_eq_toInt]; simp [show ¬(a.m.toInt < 0) by omega]
  have hrexp : r.exp = .finite (ea / 2) := by
    dsimp only [r, ufp64SqrtEstimate]
    simp only [hmsb_f, Bool.false_and, Bool.false_eq_true, ↓reduceIte, expHalf, hae]
  -- Exact integer evaluation of `p = r.m`!
  let y0_q30 : BitVec 32 := BitVec.ofNat 32 (y0_q23 * 128)
  let s0_q30 : BitVec 32 := BitVec.ofNat 32 (s0_q23 * 128)
  let s2_q60 : BitVec 64 := mulWideU32 s0_q30 s0_q30
  let r_q60 : BitVec 64 := (a.m <<< odd) - s2_q60
  let lo : BitVec 32 := mulHiU32 (lo32 r_q60) (y0_q30 + y0_q30)
  let p0 : BitVec 64 := lo.zeroExtend 64 + BitVec.ofInt 64 second
  let p1 : BitVec 64 := p0 + mulWideU32 s0_q30 (1#32 <<< 30)
  let p : BitVec 64 := p1 + mulWideS32 ((hi32 r_q60) <<< 1) y0_q30
  have hrm_eq : r.m = p := rfl
  let X : Int := a.m.toInt * (2 ^ odd : Int)
  let S0 : Int := (s0_q23 : Int) * 128
  let Y0 : Int := (y0_q23 : Int) * 128
  let R : Int := X - S0 * S0
  have hX_b : 2 ^ 60 ≤ X ∧ X ≤ 2 ^ 62 := by
    dsimp only [X]; rcases (show odd = 0 ∨ odd = 1 by omega) with h | h <;> rw [h] <;> omega
  have hR_b' : R.natAbs ≤ 2 ^ 43 := hR_b
  have hy0_nat : y0_q30.toNat = y0_q23 * 128 := by
    dsimp only [y0_q30]; rw [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
  have hy0_int : y0_q30.toInt = Y0 := by
    have hc := BitVec.toInt_eq_toNat_cond y0_q30
    rw [hy0_nat] at hc; dsimp only [Y0]
    by_cases h : 2 * (y0_q23 * 128) < 2 ^ 32 <;> simp only [h, ↓reduceIte] at hc <;> omega
  have hs0_nat : s0_q30.toNat = s0_q23 * 128 := by
    dsimp only [s0_q30]; rw [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
  have hs2_nat : s2_q60.toNat = (s0_q23 * 128) * (s0_q23 * 128) := by
    dsimp only [s2_q60]; rw [mulWideU32_toNat, hs0_nat]
  have hs2_int : s2_q60.toInt = S0 * S0 := by
    have hc := BitVec.toInt_eq_toNat_cond s2_q60
    rw [hs2_nat] at hc; dsimp only [S0]
    have hlt : 2 * ((s0_q23 * 128) * (s0_q23 * 128)) < 2 ^ 64 := by
      have h1 : s0_q23 * 128 ≤ 2 ^ 31 := by omega
      have h2 := Nat.mul_le_mul h1 h1
      have : 2 ^ 31 * 2 ^ 31 = 2 ^ 62 := (Nat.pow_add 2 31 31).symm
      omega
    simp only [hlt, ↓reduceIte] at hc; rw [hc]; simp [Int.natCast_mul]
  have ham_shl : (a.m <<< odd).toInt = X := by
    apply bv64_shl_toInt
    · omega
    · omega
  have hrq_int : r_q60.toInt = R := by
    dsimp only [r_q60]
    have hsub := bv64_sub_toInt (x := a.m <<< odd) (y := s2_q60)
      (by rw [ham_shl, hs2_int]; change -(2 ^ 63 : Int) ≤ R; omega)
      (by rw [ham_shl, hs2_int]; change R < (2 ^ 63 : Int); omega)
    rw [hsub, ham_shl, hs2_int]
  have hy2_nat : (y0_q30 + y0_q30).toNat = 2 * (y0_q23 * 128) := by
    rw [BitVec.toNat_add, hy0_nat, ← Nat.two_mul]; exact Nat.mod_eq_of_lt (by omega)
  have hlo_nat : lo.toNat = ((lo32 r_q60).toNat * (2 * (y0_q23 * 128))) / 2 ^ 32 := by
    dsimp only [lo]; rw [mulHiU32_toNat, hy2_nat]
  have hlo_b : lo.toNat ≤ 2 ^ 31 := by
    rw [hlo_nat]
    have h1 : (lo32 r_q60).toNat < 2 ^ 32 := (lo32 r_q60).isLt
    have h2 : 2 * (y0_q23 * 128) ≤ 2 ^ 31 := by omega
    have h3 : (lo32 r_q60).toNat * (2 * (y0_q23 * 128)) ≤ 2 ^ 32 * 2 ^ 31 :=
      Nat.mul_le_mul (Nat.le_of_lt h1) h2
    have : 2 ^ 32 * 2 ^ 31 / 2 ^ 32 = 2 ^ 31 := Nat.mul_div_right (2 ^ 31) (Nat.two_pow_pos 32)
    exact Nat.le_trans (Nat.div_le_div_right h3) (Nat.le_of_eq this)
  have hlo_int : (lo.zeroExtend 64).toInt = (lo.toNat : Int) := by
    have hc := BitVec.toInt_eq_toNat_cond (lo.zeroExtend 64)
    rw [zext32to64_toNat] at hc
    have hlt : 2 * lo.toNat < 2 ^ 64 := by omega
    simp only [hlt, ↓reduceIte] at hc; exact hc
  -- Bound `|second| ≤ 2^25` from `hsec_lo, hsec_hi`!
  have hsec_abs : second.natAbs ≤ 2 ^ 25 :=
    sqrt_second_abs_bound S0 Y0 R second (by omega) (by omega) (by omega) (by omega) hR_b heps_b ⟨hsec_lo, hsec_hi⟩
  have hsec_bv : (BitVec.ofInt 64 second).toInt = second := by
    rw [BitVec.toInt_ofInt]; exact Int.bmod_eq_of_le (by omega) (by omega)
  have hp0_int : p0.toInt = (lo.toNat : Int) + second := by
    dsimp only [p0]
    exact (bv64_add_toInt (by rw [hlo_int, hsec_bv]; omega) (by rw [hlo_int, hsec_bv]; omega)).trans
      (by rw [hlo_int, hsec_bv])
  have hs0_30_nat : (mulWideU32 s0_q30 (1#32 <<< 30)).toNat = (s0_q23 * 128) * 2 ^ 30 := by
    rw [mulWideU32_toNat, hs0_nat, show (1#32 <<< 30).toNat = 2 ^ 30 from by decide]
  have hs0_30_int : (mulWideU32 s0_q30 (1#32 <<< 30)).toInt = S0 * 2 ^ 30 := by
    have hc := BitVec.toInt_eq_toNat_cond (mulWideU32 s0_q30 (1#32 <<< 30))
    rw [hs0_30_nat] at hc
    have hlt : 2 * ((s0_q23 * 128) * 2 ^ 30) < 2 ^ 64 := by omega
    simp only [hlt, ↓reduceIte] at hc; rw [hc]; dsimp only [S0]; simp [Int.natCast_mul]
  have hp1_int : p1.toInt = (lo.toNat : Int) + second + S0 * 2 ^ 30 := by
    dsimp only [p1]
    exact (bv64_add_toInt (by rw [hp0_int, hs0_30_int]; dsimp only [S0]; omega)
      (by rw [hp0_int, hs0_30_int]; dsimp only [S0]; omega)).trans (by rw [hp0_int, hs0_30_int])
  have hhi_rq : (hi32 r_q60).toInt = R / 2 ^ 32 := by rw [hi32_toInt, hrq_int]
  have hhi_shl : ((hi32 r_q60) <<< 1).toInt = (R / 2 ^ 32) * 2 := by
    have h1 : -(2 ^ 31 : Int) ≤ (hi32 r_q60).toInt * 2 ∧ (hi32 r_q60).toInt * 2 < (2 ^ 31 : Int) := by
      rw [hhi_rq]; omega
    exact (bv32_shl_toInt (x := hi32 r_q60) (n := 1) h1.1 h1.2).trans (by rw [hhi_rq]; rfl)
  have hterm_int : (mulWideS32 ((hi32 r_q60) <<< 1) y0_q30).toInt = ((R / 2 ^ 32) * 2) * Y0 := by
    rw [mulWideS32_toInt, hhi_shl, hy0_int]
  have hterm_b : -(2 ^ 45 : Int) ≤ ((R / 2 ^ 32) * 2) * Y0 ∧ ((R / 2 ^ 32) * 2) * Y0 ≤ (2 ^ 45 : Int) := by
    have h1 : ((R / 2 ^ 32) * 2).natAbs ≤ 2 ^ 13 := by omega
    have h2 : Y0.natAbs ≤ 2 ^ 30 := by omega
    have h3 := int_bounds_of_natAbs_mul h1 h2
      (by rw [← Nat.pow_add]; exact Nat.pow_le_pow_right (by decide) (by decide) : 2 ^ 13 * 2 ^ 30 ≤ 2 ^ 45)
    rw [Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl] at h3
    exact h3
  have hp_int : p.toInt = (lo.toNat : Int) + second + S0 * 2 ^ 30 + ((R / 2 ^ 32) * 2) * Y0 := by
    dsimp only [p]
    have h4b : ∀ (u v w z : Int), 0 ≤ u → u ≤ 2 ^ 31 → v.natAbs ≤ 2 ^ 25 →
        0 ≤ w → w ≤ 2 ^ 61 → -(2 ^ 45 : Int) ≤ z → z ≤ 2 ^ 45 →
        -(2 ^ 63 : Int) ≤ u + v + w + z ∧ u + v + w + z < (2 ^ 63 : Int) := by omega
    have hS0_30_b : 0 ≤ S0 * 2 ^ 30 ∧ S0 * 2 ^ 30 ≤ 2 ^ 61 := by
      dsimp only [S0]; omega
    have hbounds := h4b (lo.toNat : Int) second (S0 * 2 ^ 30) (((R / 2 ^ 32) * 2) * Y0)
      (Int.natCast_nonneg _) (Int.ofNat_le.mpr hlo_b) hsec_abs hS0_30_b.1 hS0_30_b.2 hterm_b.1 hterm_b.2
    have hlo_b' : -(2 ^ 63 : Int) ≤ p1.toInt + (mulWideS32 ((hi32 r_q60) <<< 1) y0_q30).toInt := by
      rw [hp1_int, hterm_int]; exact hbounds.1
    have hhi_b' : p1.toInt + (mulWideS32 ((hi32 r_q60) <<< 1) y0_q30).toInt < (2 ^ 63 : Int) := by
      rw [hp1_int, hterm_int]; exact hbounds.2
    exact (bv64_add_toInt hlo_b' hhi_b').trans (by rw [hp1_int, hterm_int])
  -- Combine `lo + ((R / 2^32) * 2) * Y0 = (R * Y0) / 2^31`!
  have hp_exact : p.toInt = S0 * 2 ^ 30 + (R * Y0) / 2 ^ 31 + second := by
    have hlo_mod : ((lo32 r_q60).toNat : Int) = R % 2 ^ 32 := by
      rw [lo32_toNat, hrq_int]
      exact Int.toNat_of_nonneg (Int.emod_nonneg R (by decide))
    have hlo_div : (lo.toNat : Int) = ((R % 2 ^ 32) * (2 * Y0)) / 2 ^ 32 := by
      rw [hlo_nat]
      have h1 : (((lo32 r_q60).toNat * (2 * (y0_q23 * 128))) / 2 ^ 32 : Nat) =
          (((lo32 r_q60).toNat : Int) * ((2 * (y0_q23 * 128) : Nat) : Int)) / (2 ^ 32 : Int) := by
        rw [Int.natCast_ediv, Int.natCast_mul, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl]
      rw [h1, hlo_mod]; dsimp only [Y0]
      simp only [Int.natCast_mul, show ((2 : Nat) : Int) = 2 from rfl, show ((128 : Nat) : Int) = 128 from rfl]
    have hcomb : (lo.toNat : Int) + ((R / 2 ^ 32) * 2) * Y0 = (R * Y0) / 2 ^ 31 := by
      rw [hlo_div]
      have hdm := Int.mul_ediv_add_emod R (2 ^ 32 : Int)
      have h1 : R * (2 * Y0) = (2 ^ 32 : Int) * (((R / 2 ^ 32) * 2) * Y0) + (R % 2 ^ 32) * (2 * Y0) := by
        have hmul : ∀ q rem y : Int, (2 ^ 32 * q + rem) * (2 * y) = 2 ^ 32 * (q * 2 * y) + rem * (2 * y) := by
          intro q rem y
          rw [Int.add_mul, Int.mul_assoc, Int.mul_assoc]
        have h := hmul (R / 2 ^ 32) (R % 2 ^ 32) Y0
        rw [hdm] at h; exact h
      have h2 : (R * (2 * Y0)) / 2 ^ 32 = ((R / 2 ^ 32) * 2) * Y0 + ((R % 2 ^ 32) * (2 * Y0)) / 2 ^ 32 := by
        rw [h1, Int.mul_add_ediv_left _ _ (by decide : (2 ^ 32 : Int) ≠ 0)]
      have h3 : (R * (2 * Y0)) / 2 ^ 32 = (R * Y0) / 2 ^ 31 := by
        have hrew : R * (2 * Y0) = 2 * (R * Y0) := by
          rw [← Int.mul_assoc, Int.mul_comm R 2, Int.mul_assoc]
        have h32 : (2 ^ 32 : Int) = 2 * 2 ^ 31 := by decide
        rw [hrew, h32, Int.mul_ediv_mul_of_pos _ _ (by decide : (0 : Int) < 2)]
      rw [← h3, h2, Int.add_comm]
    rw [hp_int, ← hcomb]
    have hre : ∀ a b c d : Int, a + b + c + d = c + (a + d) + b := by omega
    exact hre _ _ _ _
  have ha_res := sqrt_estimate_arith X S0 Y0 second p.toInt hX_b.1 hX_b.2
    (by omega) (by omega) (by omega) (by omega) hR_b heps_b ⟨hsec_lo, hsec_hi⟩ hp_exact
  have hpow_eq : X * 2 ^ 60 = a.m.toInt * (2 ^ (60 + odd) : Int) := by
    dsimp only [X]; rw [Int.mul_assoc, ← Int.pow_add, Nat.add_comm]
  rw [hrexp, hrm_eq, ← hpow_eq]
  exact ⟨rfl, ha_res.1, ha_res.2.1, ha_res.2.2.1, ha_res.2.2.2⟩

/-! ## Exact mod-`2^64` residual and `Spec.sqrt` matching for `ufp64Sqrt` -/

/-- Exact mod-`2^64` residual identity for `ufp64Sqrt`:
`num - root^2 = a.m * 2^(46 + odd) - root^2` without 64-bit wrap, and is nonzero by parity. -/
private theorem sqrt_rem_exact (am mid : BitVec 64) (odd : Nat) (hodd : odd ≤ 1)
    (hmid_pos : 0 ≤ mid.toInt) (hmid_lt : mid.toInt < 2 ^ 62)
    (hmid_odd : (mid.toInt / 128) % 2 = 1)
    (hlo : -(2 ^ 63 : Int) ≤ am.toInt * (2 ^ (46 + odd) : Int) - (mid >>> 7).toInt * (mid >>> 7).toInt)
    (hhi : am.toInt * (2 ^ (46 + odd) : Int) - (mid >>> 7).toInt * (mid >>> 7).toInt < (2 ^ 63 : Int)) :
    let root := mid >>> 7
    let num : BitVec 64 := (((lo32 am) <<< (14 + odd)).zeroExtend 64) <<< 32
    let rem := num - root * root
    rem.toInt = am.toInt * (2 ^ (46 + odd) : Int) - root.toInt * root.toInt ∧
    root.toInt = mid.toInt / 128 ∧
    rem.toInt ≠ 0 := by
  intro root num rem
  have hnum_eq : num = am <<< (46 + odd) := by
    dsimp only [num, lo32]
    rcases (show odd = 0 ∨ odd = 1 by omega) with rfl | rfl <;> bv_decide
  have hroot_nat : root.toNat = mid.toNat / 128 := by
    dsimp only [root]; rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
  have hmid_nat : (mid.toNat : Int) = mid.toInt := by
    have hc := BitVec.toInt_eq_toNat_cond mid; have hl := mid.isLt
    by_cases h : 2 * mid.toNat < 2 ^ 64 <;> simp only [h, ↓reduceIte] at hc <;> omega
  have hroot_int : root.toInt = mid.toInt / 128 := by
    have hc := BitVec.toInt_eq_toNat_cond root
    rw [hroot_nat] at hc
    have hlt : 2 * (mid.toNat / 128) < 2 ^ 64 := by omega
    simp only [hlt, ↓reduceIte] at hc; rw [hc, Int.natCast_ediv, hmid_nat]; rfl
  have hnum_mod : (num.toNat : Int) % 2 ^ 64 = (am.toInt * (2 ^ (46 + odd) : Int)) % 2 ^ 64 := by
    rw [hnum_eq, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, Int.natCast_emod,
        Int.natCast_mul, Int.natCast_pow, Int.natCast_pow]
    have h2c : ((2 : Nat) : Int) = 2 := rfl
    rw [h2c, Int.emod_emod]
    have ham_c := BitVec.toInt_eq_toNat_cond am
    split at ham_c
    · rw [ham_c]
    · have h1 : (am.toNat : Int) = am.toInt + 2 ^ 64 := by omega
      rw [h1, Int.add_mul, Int.add_mul_emod_self_left]
  let P : BitVec 64 := root * root
  have hP_mod : (P.toNat : Int) % 2 ^ 64 = (root.toInt * root.toInt) % 2 ^ 64 := by
    dsimp only [P]
    rw [BitVec.toNat_mul, Int.natCast_emod, Int.natCast_mul, Int.natCast_pow]
    have h2c : ((2 : Nat) : Int) = 2 := rfl
    rw [h2c, Int.emod_emod]
    have hc := BitVec.toInt_eq_toNat_cond root
    have hm : (root.toNat : Int) % 2 ^ 64 = root.toInt % 2 ^ 64 := by split at hc <;> omega
    rw [Int.mul_emod, hm, ← Int.mul_emod]
  have hrem_mod : rem.toInt % 2 ^ 64 =
      (am.toInt * (2 ^ (46 + odd) : Int) - root.toInt * root.toInt) % 2 ^ 64 := by
    have hrc := BitVec.toInt_eq_toNat_cond rem; have hrl := rem.isLt
    have hrm : rem.toInt % 2 ^ 64 = (rem.toNat : Int) % 2 ^ 64 := by split at hrc <;> omega
    rw [hrm]
    have hsub_nat : (rem.toNat : Int) % 2 ^ 64 = ((num.toNat : Int) - (P.toNat : Int)) % 2 ^ 64 := by
      dsimp only [rem, P]; rw [BitVec.toNat_sub]; have := num.isLt; have := P.isLt; omega
    rw [hsub_nat, Int.sub_emod, hnum_mod, hP_mod, ← Int.sub_emod]
  have ⟨hr0, hr1⟩ := bv64_toInt_bounds rem
  have hrem_eq : rem.toInt = am.toInt * (2 ^ (46 + odd) : Int) - root.toInt * root.toInt := by
    dsimp only [root] at *; omega
  have hne0 : rem.toInt ≠ 0 := by
    rw [hrem_eq, hroot_int]
    intro h0
    have hmod := congrArg (· % (2 : Int)) h0
    have heven : (am.toInt * (2 ^ (46 + odd) : Int)) % 2 = 0 := by
      have hpow : (2 ^ (46 + odd) : Int) = 2 * (2 ^ (45 + odd) : Int) := by
        have h1 : 46 + odd = 1 + (45 + odd) := by omega
        rw [h1, Int.pow_add]; rfl
      rw [hpow, ← Int.mul_assoc, Int.mul_comm am.toInt 2, Int.mul_assoc, Int.mul_emod_right]
    have hodd_sq : ((mid.toInt / 128) * (mid.toInt / 128)) % 2 = 1 := by
      rw [Int.mul_emod, hmid_odd]; decide
    rw [Int.sub_emod, heven, hodd_sq] at hmod
    omega
  exact ⟨hrem_eq, hroot_int, hne0⟩

/-- Pure-integer matching of our rounded square root `S = rm / 256` to `IEEEFloat.Spec.sqrtChoose`!
Covers BOTH normal cases (`a.m < 2^61` or `odd = 0`) AND the exact-square edge case (`a.m = 2^61, odd = 1`). -/
private theorem sqrtChoose_eq_ufp64 (am ea : Int) (S : Nat)
    (ham_lo : 2 ^ 60 ≤ am) (ham_hi : am ≤ 2 ^ 61) (ham_256 : 256 ∣ am.natAbs)
    (hea_lo : -1075 ≤ ea) (hea_hi : ea ≤ 1023)
    (hS_lo : 2 ^ 52 ≤ S) (hS_hi : S ≤ 2 ^ 53)
    (hS_near :
      let odd := (ea % 2).toNat
      (2 * (S : Int) - 1) * (2 * (S : Int) - 1) < (am / 256) * (2 ^ (54 + odd) : Int) ∧
      (am / 256) * (2 ^ (54 + odd) : Int) < (2 * (S : Int) + 1) * (2 * (S : Int) + 1)) :
    let x : Rat := (am : Rat) * (2 : Rat) ^ (ea - 60)
    let E := Int.fdiv (floorLog2 x) 2
    (Spec.sqrtChoose .nearestEven x (Format.binary64.quantumExp E)).1 =
      (S : Rat) * (2 : Rat) ^ (ea / 2 - 52) := by
  intro x E
  have hodd := expHalf_odd_spec ea
  let half : Int := ea / 2
  let odd : Nat := (ea % 2).toNat
  have hodd_le : odd ≤ 1 := hodd.2
  have hea_split : ea = 2 * half + (odd : Int) := hodd.1
  have hhalf_b : -538 ≤ half ∧ half ≤ 511 := by dsimp only [half]; omega
  have h60c : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 60 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 60
  have h61c : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 61 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 61
  have h2pow_pos : ∀ k : Int, (0 : Rat) < (2 : Rat) ^ k := fun k => RoundInterval.zpow_pos' (by decide) k
  have hx_lo : (2 : Rat) ^ ea ≤ x := by
    dsimp only [x]
    have h1 : ((2 ^ 60 : Nat) : Rat) ≤ (am : Rat) := by rw [h60c]; exact Rat.intCast_le_intCast.mpr ham_lo
    have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (h2pow_pos (ea - 60)))
    have h3 : ((2 ^ 60 : Nat) : Rat) * (2 : Rat) ^ (ea - 60) = (2 : Rat) ^ ea := by
      have h60p : ((2 ^ 60 : Nat) : Rat) = (2 : Rat) ^ (60 : Int) := by
        rw [show (60 : Int) = ((60 : Nat) : Int) from rfl, show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
            RoundInterval.zpow_natCast']
      rw [h60p, ← RoundInterval.zpow_add' (by decide)]; congr 1; omega
    rwa [h3] at h2
  have hx_pos : 0 < x := by have := h2pow_pos ea; grind
  -- Exact natural `N = (am / 256) * 2^(52 + odd)` with `x / 2^(2 * (half - 52)) = N`!
  let A : Nat := (am / 256).toNat
  have hA_eq : (A : Int) = am / 256 := Int.toNat_of_nonneg (by omega)
  have hA_mul : (A : Int) * 256 = am := by rw [hA_eq]; omega
  let N : Nat := A * 2 ^ (52 + odd)
  have h4N_eq : ((4 * N : Nat) : Int) = (am / 256) * (2 ^ (54 + odd) : Int) := by
    dsimp only [N]
    rw [Int.natCast_mul, Int.natCast_mul, Int.natCast_pow, hA_eq]
    have h54 : (2 ^ (54 + odd) : Int) = 4 * (2 ^ (52 + odd) : Int) := by
      have h1 : 54 + odd = 2 + (52 + odd) := by omega
      rw [h1, Int.pow_add]; rfl
    rw [h54]; grind
  have hS_4N : (2 * S - 1) * (2 * S - 1) < 4 * N ∧ 4 * N < (2 * S + 1) * (2 * S + 1) := by
    dsimp only [odd] at h4N_eq
    have h1 := hS_near.1; have h2 := hS_near.2
    rw [← h4N_eq] at h1 h2
    have hsub : ((2 * S - 1 : Nat) : Int) = 2 * (S : Int) - 1 := by omega
    have hadd : ((2 * S + 1 : Nat) : Int) = 2 * (S : Int) + 1 := by omega
    constructor
    · have : (((2 * S - 1) * (2 * S - 1) : Nat) : Int) < ((4 * N : Nat) : Int) := by
        rw [Int.natCast_mul, hsub]; exact h1
      exact Int.ofNat_lt.mp this
    · have : ((4 * N : Nat) : Int) < (((2 * S + 1) * (2 * S + 1) : Nat) : Int) := by
        rw [Int.natCast_mul (2 * S + 1), hadd]; exact h2
      exact Int.ofNat_lt.mp this
  have hx_div_Q : x / (2 : Rat) ^ (2 * (half - 52)) = (N : Rat) := by
    dsimp only [x, N]
    have ham_r : (am : Rat) = (A : Rat) * 256 := by
      have := congrArg (fun z : Int => (z : Rat)) hA_mul
      simpa [Rat.intCast_mul, Rat.intCast_natCast] using this.symm
    rw [ham_r, Rat.natCast_mul]
    have hpow : (256 : Rat) * (2 : Rat) ^ (ea - 60) / (2 : Rat) ^ (2 * (half - 52)) =
        ((2 ^ (52 + odd) : Nat) : Rat) := by
      have h256 : (256 : Rat) = (2 : Rat) ^ (8 : Int) := by decide
      rw [h256, ← RoundInterval.zpow_add' (by decide), ← RoundInterval.zpow_sub' (by decide)]
      have hexp : 8 + (ea - 60) - 2 * (half - 52) = ((52 + odd : Nat) : Int) := by omega
      rw [hexp, show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast', Rat.natCast_pow]
    have hre : (A : Rat) * 256 * (2 : Rat) ^ (ea - 60) / (2 : Rat) ^ (2 * (half - 52)) =
        (A : Rat) * (256 * (2 : Rat) ^ (ea - 60) / (2 : Rat) ^ (2 * (half - 52))) := by
      simp only [Rat.div_def]; grind
    rw [hre, hpow]
  -- Split on `am = 2^61 ∧ odd = 1` (exact power of 4) vs general case!
  by_cases htop : am = 2 ^ 61 ∧ odd = 1
  · rcases htop with ⟨ham61, hodd1⟩
    have hx_pow : x = (2 : Rat) ^ (2 * half + 2) := by
      dsimp only [x]
      have h61r : (am : Rat) = (2 : Rat) ^ (61 : Int) := by
        rw [ham61, show (61 : Int) = ((61 : Nat) : Int) from rfl,
            show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast',
            Rat.intCast_pow, Rat.natCast_pow]; rfl
      rw [h61r, ← RoundInterval.zpow_add' (by decide)]; congr 1; omega
    have hlog : floorLog2 x = 2 * half + 2 := by
      have hspec := floorLog2_spec hx_pos
      rw [hx_pow] at hspec
      have hle1 : 2 * half + 2 ≤ floorLog2 x := by
        by_cases h : floorLog2 x < 2 * half + 2
        · exfalso
          have h1 : (2 : Rat) ^ (floorLog2 x + 1) ≤ (2 : Rat) ^ (2 * half + 2) :=
            RatPow.two_zpow_le (a := floorLog2 x + 1) (b := 2 * half + 2) (by omega)
          grind
        · omega
      have hle2 : floorLog2 x ≤ 2 * half + 2 := by
        by_cases h : 2 * half + 2 < floorLog2 x
        · exfalso
          have h1 : (2 : Rat) ^ (2 * half + 2) < (2 : Rat) ^ (floorLog2 x) :=
            RatPow.two_zpow_lt (a := 2 * half + 2) (b := floorLog2 x) (by omega)
          grind
        · omega
      omega
    have hE_eq : E = half + 1 := by
      dsimp only [E]; rw [hlog, Int.fdiv_eq_ediv_of_nonneg _ (by decide)]; omega
    have hQ_eq : Format.binary64.quantumExp E = half - 51 := by
      rw [hE_eq]; unfold Format.quantumExp Format.emin Format.bias Format.fracBits Format.binary64
      dsimp only; omega
    have hS_eq : S = 2 ^ 53 := by
      have hN_eq : N = 2 ^ 106 := by
        dsimp only [N, A]; rw [ham61, hodd1]
        have h1 : (2 ^ 61 / 256 : Int).toNat = 2 ^ 53 := by decide
        rw [h1, ← Nat.pow_add]
      rw [hN_eq] at hS_4N
      have h4N_sq : 4 * 2 ^ 106 = (2 * 2 ^ 53) * (2 * 2 ^ 53) := by
        have h1 : 4 * 2 ^ 106 = 2 ^ 108 := by rw [show (4 : Nat) = 2 ^ 2 from rfl, ← Nat.pow_add]
        have h2 : (2 * 2 ^ 53) * (2 * 2 ^ 53) = 2 ^ 108 := by
          have h54 : 2 * 2 ^ 53 = 2 ^ 54 := by rw [show (2 : Nat) = 2 ^ 1 from rfl, ← Nat.pow_add]
          rw [h54, ← Nat.pow_add]
        exact h1.trans h2.symm
      rw [h4N_sq] at hS_4N
      have hlt1 : 2 * S - 1 < 2 * 2 ^ 53 := by
        by_cases h : 2 * 2 ^ 53 ≤ 2 * S - 1
        · exfalso; have := Nat.mul_le_mul h h; omega
        · omega
      have hlt2 : 2 * 2 ^ 53 < 2 * S + 1 := by
        by_cases h : 2 * S + 1 ≤ 2 * 2 ^ 53
        · exfalso; have := Nat.mul_le_mul h h; omega
        · omega
      omega
    rw [hQ_eq, hS_eq]
    unfold Spec.sqrtChoose Spec.sqrtCandidates
    have hdiv51 : x / (2 : Rat) ^ (2 * (half - 51)) = ((2 ^ 104 : Nat) : Rat) := by
      rw [hx_pow, ← RoundInterval.zpow_sub' (by decide)]
      have hexp : 2 * half + 2 - 2 * (half - 51) = ((104 : Nat) : Int) := by omega
      rw [hexp, show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast', Rat.natCast_pow]
    rw [hdiv51]
    have hfloor : (((2 ^ 104 : Nat) : Rat)).floor.toNat = 2 ^ 104 := by
      rw [← Rat.intCast_natCast, Rat.floor_intCast]; exact Int.toNat_natCast _
    have hsqrt : Nat.sqrt (2 ^ 104) = 2 ^ 52 := by
      have h104 : 2 ^ 104 = 2 ^ 52 * 2 ^ 52 := (Nat.pow_add 2 52 52).symm
      have h1 : Nat.sqrt (2 ^ 104) * Nat.sqrt (2 ^ 104) ≤ 2 ^ 52 * 2 ^ 52 := h104 ▸ Nat.sqrt_le (2 ^ 104)
      have h2 : 2 ^ 52 * 2 ^ 52 < (Nat.sqrt (2 ^ 104) + 1) * (Nat.sqrt (2 ^ 104) + 1) := h104 ▸ Nat.lt_succ_sqrt (2 ^ 104)
      have hle : Nat.sqrt (2 ^ 104) ≤ 2 ^ 52 := by
        by_cases h : 2 ^ 52 < Nat.sqrt (2 ^ 104)
        · exfalso
          have hgt : 2 ^ 52 * 2 ^ 52 < Nat.sqrt (2 ^ 104) * Nat.sqrt (2 ^ 104) :=
            Nat.mul_lt_mul_of_lt_of_le h (Nat.le_of_lt h) (by omega)
          exact Nat.not_lt.mpr h1 hgt
        · omega
      have hge : 2 ^ 52 ≤ Nat.sqrt (2 ^ 104) := by
        by_cases h : Nat.sqrt (2 ^ 104) < 2 ^ 52
        · exfalso
          have hle2 : (Nat.sqrt (2 ^ 104) + 1) * (Nat.sqrt (2 ^ 104) + 1) ≤ 2 ^ 52 * 2 ^ 52 :=
            Nat.mul_le_mul (by omega) (by omega)
          exact Nat.not_lt.mpr hle2 h2
        · omega
      omega
    rw [hfloor, hsqrt]
    dsimp only
    have hlo_eq : ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (half - 51) =
        ((2 ^ 53 : Nat) : Rat) * (2 : Rat) ^ (half - 52) := by
      have h1 : (2 : Rat) ^ (half - 51) = 2 * (2 : Rat) ^ (half - 52) := by
        have hexp : half - 51 = (1 : Int) + (half - 52) := by omega
        rw [hexp, RoundInterval.zpow_add' (by decide)]; rfl
      have h2 : ((2 ^ 52 : Nat) : Rat) * 2 = ((2 ^ 53 : Nat) : Rat) := by
        rw [show (2 : Rat) = ((2 ^ 1 : Nat) : Rat) from rfl, ← Rat.natCast_mul, ← Nat.pow_add]
      rw [h1, ← Rat.mul_assoc, h2]
    have hexact : ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (half - 51) *
        (((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (half - 51)) = x := by
      rw [hx_pow]
      have hre : ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (half - 51) *
          (((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (half - 51)) =
          (((2 ^ 52 : Nat) : Rat) * ((2 ^ 52 : Nat) : Rat)) *
          ((2 : Rat) ^ (half - 51) * (2 : Rat) ^ (half - 51)) := by grind
      have h104p : ((2 ^ 104 : Nat) : Rat) = (2 : Rat) ^ (104 : Int) := by
        rw [show (104 : Int) = ((104 : Nat) : Int) from rfl,
            show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast', Rat.natCast_pow]
      rw [hre, ← Rat.natCast_mul, ← Nat.pow_add, ← RoundInterval.zpow_add' (by decide),
          h104p, ← RoundInterval.zpow_add' (by decide)]
      congr 1; omega
    simp only [hexact, ↓reduceIte]; exact hlo_eq
  · -- General case: `2^(2*half) ≤ x < 2^(2*half + 2)`, so `E = half` and `Q = half - 52`!
    have hx_hi : x < (2 : Rat) ^ (2 * half + 2) := by
      dsimp only [x]
      have h61p : ((2 ^ 61 : Nat) : Rat) = (2 : Rat) ^ (61 : Int) := by
        rw [show (61 : Int) = ((61 : Nat) : Int) from rfl,
            show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast', Rat.natCast_pow]
      rcases (show odd = 0 ∨ odd = 1 by omega) with h0 | h1
      · have ham_r : (am : Rat) ≤ ((2 ^ 61 : Nat) : Rat) := by rw [h61c]; exact Rat.intCast_le_intCast.mpr ham_hi
        have h1 := Rat.mul_le_mul_of_nonneg_right ham_r (Rat.le_of_lt (h2pow_pos (ea - 60)))
        have h2 : ((2 ^ 61 : Nat) : Rat) * (2 : Rat) ^ (ea - 60) = (2 : Rat) ^ (2 * half + 1) := by
          rw [h61p, ← RoundInterval.zpow_add' (by decide)]; congr 1; omega
        have h3 : (2 : Rat) ^ (2 * half + 1) < (2 : Rat) ^ (2 * half + 2) :=
          RatPow.two_zpow_lt (by omega)
        rw [h2] at h1; grind
      · have ham_lt : am < 2 ^ 61 := by omega
        have ham_r : (am : Rat) < ((2 ^ 61 : Nat) : Rat) := by rw [h61c]; exact Rat.intCast_lt_intCast.mpr ham_lt
        have h1 := Rat.mul_lt_mul_of_pos_right ham_r (h2pow_pos (ea - 60))
        have h2 : ((2 ^ 61 : Nat) : Rat) * (2 : Rat) ^ (ea - 60) = (2 : Rat) ^ (2 * half + 2) := by
          rw [h61p, ← RoundInterval.zpow_add' (by decide)]; congr 1; omega
        exact h2 ▸ h1
    have hE_eq : E = half := by
      have hspec := floorLog2_spec hx_pos
      have hx_lo2 : (2 : Rat) ^ (2 * half) ≤ x :=
        Rat.le_trans (RatPow.two_zpow_le (by omega)) hx_lo
      have hle1 : 2 * half ≤ floorLog2 x := by
        by_cases h : floorLog2 x < 2 * half
        · exfalso
          have h1 := RatPow.two_zpow_le (a := floorLog2 x + 1) (b := 2 * half) (by omega)
          grind
        · omega
      have hle2 : floorLog2 x ≤ 2 * half + 1 := by
        by_cases h : 2 * half + 2 ≤ floorLog2 x
        · exfalso
          have h1 := RatPow.two_zpow_le (a := 2 * half + 2) (b := floorLog2 x) h
          grind
        · omega
      dsimp only [E]; rw [Int.fdiv_eq_ediv_of_nonneg _ (by decide)]; omega
    have hQ_eq : Format.binary64.quantumExp E = half - 52 := by
      rw [hE_eq]; unfold Format.quantumExp Format.emin Format.bias Format.fracBits Format.binary64
      dsimp only; omega
    rw [hQ_eq]
    unfold Spec.sqrtChoose Spec.sqrtCandidates
    rw [hx_div_Q]
    have hfloor : (N : Rat).floor.toNat = N := by
      rw [← Rat.intCast_natCast, Rat.floor_intCast]; exact Int.toNat_natCast N
    rw [hfloor]
    dsimp only
    let m := Nat.sqrt N
    have hm_le : m * m ≤ N := Nat.sqrt_le N
    have hm_lt : N < (m + 1) * (m + 1) := Nat.lt_succ_sqrt N
    -- From `(2S - 1)^2 < 4N < (2S + 1)^2` and `(2m)^2 ≤ 4N < (2m + 2)^2`, `m = S ∨ m + 1 = S`!
    have hm_cases : m = S ∨ m + 1 = S := by
      have h1 : 2 * S - 1 < 2 * m + 2 := by
        by_cases h : 2 * m + 2 ≤ 2 * S - 1
        · exfalso
          have := Nat.mul_le_mul h h
          have : (2 * m + 2) * (2 * m + 2) = 4 * ((m + 1) * (m + 1)) := by grind
          omega
        · omega
      have h2 : 2 * m < 2 * S + 1 := by
        by_cases h : 2 * S + 1 ≤ 2 * m
        · exfalso
          have := Nat.mul_le_mul h h
          have : (2 * m) * (2 * m) = 4 * (m * m) := by grind
          omega
        · omega
      omega
    have h2Q_pos := h2pow_pos (2 * (half - 52))
    have hx_eq_N : x = (N : Rat) * (2 : Rat) ^ (2 * (half - 52)) := by
      rw [← hx_div_Q, Rat.div_mul_cancel (Rat.ne_of_gt h2Q_pos)]
    have hmid_sq : (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) *
        (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) =
        ((((2 * m + 1) * (2 * m + 1) : Nat) : Rat) / 4) * (2 : Rat) ^ (2 * (half - 52)) := by
      have hpow2 : (2 : Rat) ^ (half - 52) * (2 : Rat) ^ (half - 52) = (2 : Rat) ^ (2 * (half - 52)) := by
        rw [← RoundInterval.zpow_add' (by decide)]; congr 1; omega
      simp only [Rat.natCast_mul, Rat.natCast_add]
      rw [← hpow2]; grind
    rcases hm_cases with hmS | hmS
    · -- `m = S`: `4N < (2m + 1)^2`, so BOTH `exact = true` and `exact = false` pick `lo = m * 2^Q = S * 2^Q`!
      have hlt_mid : x < (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) *
          (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) := by
        rw [hx_eq_N, hmid_sq]
        have h4 : (N : Rat) < (((2 * m + 1) * (2 * m + 1) : Nat) : Rat) / 4 := by
          have hnat : ((4 * N : Nat) : Rat) < (((2 * m + 1) * (2 * m + 1) : Nat) : Rat) :=
            Rat.natCast_lt_natCast.mpr (hmS ▸ hS_4N.2)
          rw [Rat.natCast_mul] at hnat; grind
        exact Rat.mul_lt_mul_of_pos_right h4 h2Q_pos
      change (if (m : Rat) * (2 : Rat) ^ (half - 52) * ((m : Rat) * (2 : Rat) ^ (half - 52)) = x then
          (m : Rat) * (2 : Rat) ^ (half - 52)
        else if x < ((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2 *
            (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) then
          (m : Rat) * (2 : Rat) ^ (half - 52)
        else ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) = (S : Rat) * (2 : Rat) ^ (half - 52)
      by_cases hex : (m : Rat) * (2 : Rat) ^ (half - 52) * ((m : Rat) * (2 : Rat) ^ (half - 52)) = x
      · simp only [hex, ↓reduceIte]; rw [hmS]
      · simp only [hex, hlt_mid, ↓reduceIte]; rw [hmS]
    · -- `m + 1 = S`: `(2m + 1)^2 < 4N` and `m^2 < N`, so `exact = false` and `¬(x < mid^2)` → picks `hi = (m + 1) * 2^Q = S * 2^Q`!
      have hgt_mid : (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) *
          (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) < x := by
        rw [hx_eq_N, hmid_sq]
        have h4 : (((2 * m + 1) * (2 * m + 1) : Nat) : Rat) / 4 < (N : Rat) := by
          have h2m : 2 * m + 1 = 2 * S - 1 := by omega
          have hnat : (((2 * m + 1) * (2 * m + 1) : Nat) : Rat) < ((4 * N : Nat) : Rat) :=
            Rat.natCast_lt_natCast.mpr (h2m ▸ hS_4N.1)
          rw [Rat.natCast_mul] at hnat; grind
        exact Rat.mul_lt_mul_of_pos_right h4 h2Q_pos
      have hne_ex : (m : Rat) * (2 : Rat) ^ (half - 52) * ((m : Rat) * (2 : Rat) ^ (half - 52)) ≠ x := by
        rw [hx_eq_N]
        have hpow2 : (2 : Rat) ^ (half - 52) * (2 : Rat) ^ (half - 52) = (2 : Rat) ^ (2 * (half - 52)) := by
          rw [← RoundInterval.zpow_add' (by decide)]; congr 1; omega
        have hre : (m : Rat) * (2 : Rat) ^ (half - 52) * ((m : Rat) * (2 : Rat) ^ (half - 52)) =
            ((m * m : Nat) : Rat) * (2 : Rat) ^ (2 * (half - 52)) := by
          rw [Rat.natCast_mul, ← hpow2]; grind
        rw [hre]
        have hlt_n : m * m < N := by
          have h2m : 2 * m + 1 = 2 * S - 1 := by omega
          have h1 : (2 * m + 1) * (2 * m + 1) < 4 * N := h2m ▸ hS_4N.1
          have : 4 * (m * m) < (2 * m + 1) * (2 * m + 1) := by grind
          omega
        have hlt_r := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.mpr hlt_n) h2Q_pos
        exact Rat.ne_of_lt hlt_r
      change (if (m : Rat) * (2 : Rat) ^ (half - 52) * ((m : Rat) * (2 : Rat) ^ (half - 52)) = x then
          (m : Rat) * (2 : Rat) ^ (half - 52)
        else if x < ((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2 *
            (((m : Rat) * (2 : Rat) ^ (half - 52) + ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) / 2) then
          (m : Rat) * (2 : Rat) ^ (half - 52)
        else ((m : Rat) + 1) * (2 : Rat) ^ (half - 52)) = (S : Rat) * (2 : Rat) ^ (half - 52)
      simp only [hne_ex, Rat.not_lt.mpr (Rat.le_of_lt hgt_mid), ↓reduceIte]
      rw [← hmS, Rat.natCast_add]; rfl

private theorem decode_sign_eq_bits_sign (x : F64Bits) :
    (decode (f := Format.binary64) x).sign = Bits.sign (f := Format.binary64) x := by
  rw [decode_eq_decodeFields]; unfold decodeFields
  split
  · split <;> rfl
  · rfl

/-- Helper: `Spec.sqrt` on a positive finite binary64 value. -/
private theorem spec_sqrt_pos_finite {P : Policy} (hP : StdPolicy P) {a : Ufp64} {ea : Int}
    (ha : a.Valid) (hae : a.exp = .finite ea) (ha_pos : 0 < a.m.toInt) :
    (Spec.sqrt P Format.binary64 .nearestEven (ufp64ToDouble a)).1 =
    let x := (decode (f := Format.binary64) (ufp64ToDouble a)).rat
    let E := Int.fdiv (floorLog2 x) 2
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      (Spec.sqrtChoose .nearestEven x (Format.binary64.quantumExp E)).1).1 := by
  have ha_f := ufp64ToDouble_finite_isFinite ha hae
  have ha_nn := Spec.isNaN_of_isFinite ha_f.1
  have hdec : ∃ bea ma, decode (f := Format.binary64) (ufp64ToDouble a) = .finite false bea ma := by
    have hmsb : a.m.msb = false := by rw [BitVec.msb_eq_toInt]; simp [show ¬(a.m.toInt < 0) by omega]
    have hsgn : (decode (f := Format.binary64) (ufp64ToDouble a)).sign = false :=
      (decode_sign_eq_bits_sign _).trans (by rw [ha_f.2.2, hmsb])
    unfold Bits.isFinite Value.isFinite at ha_f
    cases hd : decode (f := Format.binary64) (ufp64ToDouble a) with
    | finite s be m => rw [hd] at hsgn; simp only [Value.sign] at hsgn; subst hsgn; exact ⟨be, m, rfl⟩
    | inf _ => rw [hd] at ha_f; cases ha_f.1
    | nan _ _ => rw [hd] at ha_f; cases ha_f.1
  rcases hdec with ⟨bea, ma, hda⟩
  unfold Spec.sqrt Policy.unpack1
  rw [hP.no_flush_in]; dsimp only
  rw [hP.nan_lawful.nan1_none _ ha_nn]; dsimp only
  simp only [hda]
  have haz : (Value.finite false bea ma : Value Format.binary64).isZero = false := by
    have := ha_f.2.1; unfold Bits.isZero at this; rwa [hda] at this
  simp only [haz, Bool.false_eq_true, ↓reduceIte, Value.sign]
  unfold Spec.sqrtPosP
  rw [hP.no_flush_out]; dsimp only
  cases hcond : (P.exactTinyUnderflow && Spec.sqrtTiny P.tininess Format.binary64 .nearestEven
      (Value.finite false bea ma : Value Format.binary64).rat)
  all_goals (
    simp only [Bool.cond_false, Bool.cond_true]
    unfold Spec.sqrtPosWith
    cases P.tininess <;> dsimp only <;> rw [← hda])

private theorem bv64_ushr7_toInt (x : BitVec 64) (h0 : 0 ≤ x.toInt) :
    (x >>> 7).toInt = x.toInt / 128 := by
  have hnat : (x >>> 7).toNat = x.toNat / 128 := by
    rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
  have hxn : (x.toNat : Int) = x.toInt := by
    have hc := BitVec.toInt_eq_toNat_cond x; have hl := x.isLt
    by_cases h : 2 * x.toNat < 2 ^ 64 <;> simp only [h, ↓reduceIte] at hc <;> omega
  have hc := BitVec.toInt_eq_toNat_cond (x >>> 7)
  rw [hnat] at hc
  have hlt : 2 * (x.toNat / 128) < 2 ^ 64 := by have := x.isLt; omega
  simp only [hlt, ↓reduceIte] at hc; rw [hc, Int.natCast_ediv, hxn]; rfl

private theorem sqrt_R_bound_aux (mi pi am_i rt : Int) (od : Nat) (_hod : od ≤ 1)
    (_hpi_lo : 2 ^ 60 - 128 < pi) (_hpi_hi : pi < 2 ^ 61 + 128)
    (_hmi_lo : pi - 128 ≤ mi) (_hmi_hi : mi ≤ pi + 128)
    (hrt : rt * 128 = mi)
    (h1 : (pi - 128) * (pi - 128) < am_i * (2 ^ (60 + od) : Int))
    (h2 : am_i * (2 ^ (60 + od) : Int) < (pi + 128) * (pi + 128)) :
    -(2 ^ 63 : Int) ≤ am_i * (2 ^ (46 + od) : Int) - rt * rt ∧
    am_i * (2 ^ (46 + od) : Int) - rt * rt < (2 ^ 63 : Int) := by
  have hlo1 : (mi - 256) * (mi - 256) ≤ (pi - 128) * (pi - 128) :=
    Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
  have hhi1 : (pi + 128) * (pi + 128) ≤ (mi + 256) * (mi + 256) :=
    Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
  have he1 : (mi - 256) * (mi - 256) = mi * mi - 512 * mi + 65536 := by grind
  have he2 : (mi + 256) * (mi + 256) = mi * mi + 512 * mi + 65536 := by grind
  have hpow : (2 ^ (60 + od) : Int) = (2 ^ (46 + od) : Int) * 16384 := by
    have : 60 + od = (46 + od) + 14 := by omega
    rw [this, Int.pow_add, show (2 ^ 14 : Int) = 16384 from by decide]
  have hfac : am_i * (2 ^ (60 + od) : Int) - mi * mi =
      (am_i * (2 ^ (46 + od) : Int) - rt * rt) * 16384 := by
    rw [← hrt, hpow]; grind
  omega

private theorem sqrt_rm_bounds_aux (am_i rm_i : Int) (od : Nat)
    (_ham_lo : 2 ^ 60 ≤ am_i) (_ham_hi : am_i ≤ 2 ^ 61) (hod : od ≤ 1)
    (_h256 : 256 ∣ rm_i.natAbs) (_hge : 2 ^ 60 - 512 ≤ rm_i)
    (hlo_s : (rm_i - 128) * (rm_i - 128) < am_i * (2 ^ (60 + od) : Int))
    (hhi_s : am_i * (2 ^ (60 + od) : Int) < (rm_i + 128) * (rm_i + 128)) :
    2 ^ 60 ≤ rm_i ∧ rm_i ≤ 2 ^ 61 := by
  have hX_lo : (2 ^ 60 : Int) * 2 ^ 60 ≤ am_i * (2 ^ (60 + od) : Int) := by
    rcases (show od = 0 ∨ od = 1 by omega) with rfl | rfl
    · exact Int.mul_le_mul_of_nonneg_right (by omega) (by decide)
    · have h1 : (2 ^ (60 + 1) : Int) = 2 * 2 ^ 60 := by decide
      rw [h1]
      have := Int.mul_le_mul_of_nonneg_right (show (2 ^ 60 : Int) ≤ am_i by omega) (by decide : (0 : Int) ≤ 2 * 2 ^ 60)
      have h2 : (2 ^ 60 : Int) * 2 ^ 60 ≤ (2 ^ 60 : Int) * (2 * 2 ^ 60) :=
        Int.mul_le_mul_of_nonneg_left (by decide) (by decide)
      exact Int.le_trans h2 this
  have hX_hi : am_i * (2 ^ (60 + od) : Int) ≤ (2 ^ 61 : Int) * 2 ^ 61 := by
    rcases (show od = 0 ∨ od = 1 by omega) with rfl | rfl
    · have := Int.mul_le_mul_of_nonneg_right (show am_i ≤ 2 ^ 61 by omega) (by decide : (0 : Int) ≤ 2 ^ 60)
      have h2 : (2 ^ 61 : Int) * 2 ^ 60 ≤ (2 ^ 61 : Int) * 2 ^ 61 :=
        Int.mul_le_mul_of_nonneg_left (by decide) (by decide)
      exact Int.le_trans this h2
    · exact Int.mul_le_mul_of_nonneg_right (by omega) (by decide)
  constructor
  · by_cases h : rm_i < 2 ^ 60
    · exfalso
      have hle : rm_i + 128 ≤ 2 ^ 60 - 128 := by omega
      have hsq := Int.mul_le_mul hle hle (by omega) (by omega)
      have hexp : (2 ^ 60 - 128 : Int) * (2 ^ 60 - 128) = (2 ^ 60 : Int) * 2 ^ 60 - 256 * 2 ^ 60 + 16384 := by grind
      omega
    · omega
  · by_cases h : 2 ^ 61 < rm_i
    · exfalso
      have hge2 : 2 ^ 61 + 128 ≤ rm_i - 128 := by omega
      have hsq := Int.mul_le_mul hge2 hge2 (by omega) (by omega)
      have hexp : (2 ^ 61 + 128 : Int) * (2 ^ 61 + 128) = (2 ^ 61 : Int) * 2 ^ 61 + 256 * 2 ^ 61 + 16384 := by grind
      omega
    · omega

private theorem sqrt_S_near_aux (am_i rm_i : Int) (S od : Nat)
    (hS_mul : (S : Int) * 256 = rm_i) (ha_mul : (am_i / 256) * 256 = am_i)
    (h1 : (rm_i - 128) * (rm_i - 128) < am_i * (2 ^ (60 + od) : Int))
    (h2 : am_i * (2 ^ (60 + od) : Int) < (rm_i + 128) * (rm_i + 128)) :
    (2 * (S : Int) - 1) * (2 * (S : Int) - 1) < (am_i / 256) * (2 ^ (54 + od) : Int) ∧
    (am_i / 256) * (2 ^ (54 + od) : Int) < (2 * (S : Int) + 1) * (2 * (S : Int) + 1) := by
  have hlo_f : (rm_i - 128) * (rm_i - 128) = ((2 * (S : Int) - 1) * (2 * (S : Int) - 1)) * 16384 := by
    rw [← hS_mul]; grind
  have hhi_f : (rm_i + 128) * (rm_i + 128) = ((2 * (S : Int) + 1) * (2 * (S : Int) + 1)) * 16384 := by
    rw [← hS_mul]; grind
  have hmid_f : am_i * (2 ^ (60 + od) : Int) = ((am_i / 256) * (2 ^ (54 + od) : Int)) * 16384 := by
    have hpow : (2 ^ (60 + od) : Int) * 256 = (2 ^ (54 + od) : Int) * 16384 := by
      have h60 : 60 + od + 8 = 54 + od + 14 := by omega
      have hL : (2 ^ (60 + od) : Int) * 256 = 2 ^ (60 + od + 8) := by
        rw [show (256 : Int) = (2 : Int) ^ (8 : Nat) from by decide]; exact (Int.pow_add 2 (60 + od) 8).symm
      have hR : (2 ^ (54 + od) : Int) * 16384 = 2 ^ (54 + od + 14) := by
        rw [show (16384 : Int) = (2 : Int) ^ (14 : Nat) from by decide]; exact (Int.pow_add 2 (54 + od) 14).symm
      rw [hL, hR, h60]
    calc am_i * (2 ^ (60 + od) : Int)
        = ((am_i / 256) * 256) * (2 ^ (60 + od) : Int) := by rw [ha_mul]
      _ = (am_i / 256) * ((2 ^ (60 + od) : Int) * 256) := by rw [Int.mul_assoc, Int.mul_comm 256]
      _ = (am_i / 256) * ((2 ^ (54 + od) : Int) * 16384) := by rw [hpow]
      _ = ((am_i / 256) * (2 ^ (54 + od) : Int)) * 16384 := by rw [Int.mul_assoc]
  rw [hlo_f, hmid_f] at h1; rw [hhi_f, hmid_f] at h2
  omega

private theorem sqrt_roundBits_exact_S (rm : BitVec 64) (e : Int) (S : Nat)
    (hrm_lo : 2 ^ 60 ≤ rm.toInt) (hrm_hi : rm.toInt ≤ 2 ^ 61)
    (hrm_low : (rm &&& 0xFF#64) = 0#64) (he_lo : -1022 ≤ e) (he_hi : e ≤ 1022)
    (hS_eq : S = rm.toInt.natAbs / 256) :
    (IEEEFloat.roundBits Format.binary64 .nearestEven ((S : Rat) * (2 : Rat) ^ (e - 52))).1 =
    ufp64ToDouble ⟨rm, .finite e⟩ := by
  have hpow_pos : (0 : Rat) < (2 : Rat) ^ (e - 52) := RoundInterval.zpow_pos' (by decide) _
  have hq_pos : (0 : Rat) < (S : Rat) * (2 : Rat) ^ (e - 52) :=
    Rat.mul_pos (Rat.natCast_pos.mpr (by omega)) hpow_pos
  have hrb := roundBits_ufp64 (m := rm) (e := e)
    (q := (S : Rat) * (2 : Rat) ^ (e - 52))
    (by omega) (by omega) hrm_low he_lo he_hi
    (Or.inl ⟨by omega, hq_pos⟩)
    (by
      dsimp only
      rw [ite_eq_right (Rat.not_lt.mpr (Rat.le_of_lt hq_pos)),
          Rat.mul_div_cancel (Rat.ne_of_gt hpow_pos)]
      have hS_eq' : (rm.toInt.natAbs / 256 : Nat) = S := hS_eq.symm
      rw [hS_eq']
      by_cases hlt : S < 2 ^ 53
      · rw [ite_eq_left hlt]
        exact ⟨Or.inl ⟨by grind, by grind⟩, fun hEq => by rw [hEq]; grind⟩
      · rw [ite_eq_right hlt]
        have hSeq : S = 2 ^ 53 := by omega
        rw [hSeq]; grind)
  exact hrb

/-- **`ufp64_sqrt` preserves `Valid` AND is bit-exact against `IEEEFloat.Spec.sqrt`**
for EVERY valid `ufp64` (positive normals, subnormals, exact squares, `a.m = 2^61`,
`±0`, `+∞`, `-∞`, negative finite, and `NaN`). -/
theorem ufp64Sqrt_spec (P : Policy) (hP : StdPolicy P) (a : Ufp64)
    (y0_q23 s0_q23 : Nat) (second : Int)
    (ha : a.Valid)
    (hseed : ∀ ea, a.exp = .finite ea → 0 < a.m.toInt →
      SqrtSeedValid a.m (expOdd a.exp) y0_q23 s0_q23 second) :
    (ufp64Sqrt a y0_q23 s0_q23 second).Valid ∧
    bitsEq (ufp64ToDouble (ufp64Sqrt a y0_q23 s0_q23 second))
           ((Spec.sqrt P Format.binary64 .nearestEven (ufp64ToDouble a)).1) := by
  cases hae : a.exp with
  | nan =>
    have hrexp : (ufp64Sqrt a y0_q23 s0_q23 second).exp = .nan := by
      unfold ufp64Sqrt ufp64SqrtEstimate expHalf; rw [hae]; dsimp only; split <;> rfl
    have hv : (ufp64Sqrt a y0_q23 s0_q23 second).Valid := by unfold Ufp64.Valid; rw [hrexp]; trivial
    have hnan_r : Bits.isNaN (f := Format.binary64) (ufp64ToDouble (ufp64Sqrt a y0_q23 s0_q23 second)) = true := by
      rw [ufp64ToDouble_nan hrexp]; exact b64QNaN_isNaN
    have hnan_a : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = true := by
      rw [ufp64ToDouble_nan hae]; exact b64QNaN_isNaN
    obtain ⟨res, hres, hres_nan⟩ := hP.nan1_some (ufp64ToDouble a) hnan_a
    have hspec : (Spec.sqrt P Format.binary64 .nearestEven (ufp64ToDouble a)).1 = res.1 := by
      unfold Spec.sqrt Policy.unpack1; rw [hP.no_flush_in]; dsimp only; rw [hres]
    exact ⟨hv, bitsEq_of_isNaN hnan_r (hspec ▸ hres_nan)⟩
  | negInf =>
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    have hr_eq : ufp64Sqrt a y0_q23 s0_q23 second = a := by
      unfold ufp64Sqrt ufp64SqrtEstimate expHalf Exp.gtNegInf Exp.absLtInf
      cases a with
      | mk am ae =>
        simp only at hae; subst hae
        simp only [Bool.and_false, Bool.false_eq_true, ↓reduceIte, Bool.not_false, Bool.or_true]
    rw [hr_eq]
    refine ⟨ha, Or.inr ?_⟩
    have haz := ufp64ToDouble_negInf ha hae
    have ha_nn : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = false := by
      rw [haz]; cases a.m.msb <;> decide
    have hdec : decode (f := Format.binary64) (ufp64ToDouble a) = .finite a.m.msb 0 0 := by
      rw [haz]; cases a.m.msb <;> decide
    unfold Spec.sqrt Policy.unpack1
    rw [hP.no_flush_in]; dsimp only
    rw [hP.nan_lawful.nan1_none _ ha_nn]; dsimp only
    simp only [hdec, Value.isZero, Value.cls]
    rw [haz]; cases a.m.msb <;> rfl
  | posInf =>
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    have hinf := ufp64ToDouble_posInf ha hae
    have ha_nn : Bits.isNaN (f := Format.binary64) (ufp64ToDouble a) = false := by
      rw [hinf]; cases a.m.msb <;> decide
    by_cases hneg : a.m.msb = true
    · have hrexp : (ufp64Sqrt a y0_q23 s0_q23 second).exp = .nan := by
        unfold ufp64Sqrt ufp64SqrtEstimate Exp.gtNegInf; rw [hae, hneg]; rfl
      have hv : (ufp64Sqrt a y0_q23 s0_q23 second).Valid := by unfold Ufp64.Valid; rw [hrexp]; trivial
      have hnan_r : Bits.isNaN (f := Format.binary64) (ufp64ToDouble (ufp64Sqrt a y0_q23 s0_q23 second)) = true := by
        rw [ufp64ToDouble_nan hrexp]; exact b64QNaN_isNaN
      have hdec : decode (f := Format.binary64) (ufp64ToDouble a) = .inf true := by
        rw [hinf, hneg]; decide
      have hnan_s : Bits.isNaN (f := Format.binary64)
          ((Spec.sqrt P Format.binary64 .nearestEven (ufp64ToDouble a)).1) = true := by
        unfold Spec.sqrt Policy.unpack1
        rw [hP.no_flush_in]; dsimp only
        rw [hP.nan_lawful.nan1_none _ ha_nn]; dsimp only
        simp only [hdec, Policy.invalid]
        exact hP.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf
      exact ⟨hv, bitsEq_of_isNaN hnan_r hnan_s⟩
    · have hpos_m : a.m.msb = false := Bool.eq_false_iff.mpr hneg
      have hr_eq : ufp64Sqrt a y0_q23 s0_q23 second = a := by
        unfold ufp64Sqrt ufp64SqrtEstimate expHalf Exp.gtNegInf Exp.absLtInf
        cases a with
        | mk am ae =>
          simp only at hae hpos_m; subst hae
          simp only [hpos_m, Bool.false_and, Bool.false_eq_true, ↓reduceIte, Bool.not_false, Bool.or_true]
      rw [hr_eq]
      refine ⟨ha, Or.inr ?_⟩
      have hdec : decode (f := Format.binary64) (ufp64ToDouble a) = .inf false := by
        rw [hinf, hpos_m]; decide
      unfold Spec.sqrt Policy.unpack1
      rw [hP.no_flush_in]; dsimp only
      rw [hP.nan_lawful.nan1_none _ ha_nn]; dsimp only
      simp only [hdec]; rw [hinf, hpos_m]
  | finite ea =>
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    by_cases hneg : a.m.toInt < 0
    · have hmsb : a.m.msb = true := by rw [BitVec.msb_eq_toInt]; simp [hneg]
      have hrexp : (ufp64Sqrt a y0_q23 s0_q23 second).exp = .nan := by
        unfold ufp64Sqrt ufp64SqrtEstimate Exp.gtNegInf; rw [hae, hmsb]; rfl
      have hv : (ufp64Sqrt a y0_q23 s0_q23 second).Valid := by unfold Ufp64.Valid; rw [hrexp]; trivial
      have hnan_r : Bits.isNaN (f := Format.binary64) (ufp64ToDouble (ufp64Sqrt a y0_q23 s0_q23 second)) = true := by
        rw [ufp64ToDouble_nan hrexp]; exact b64QNaN_isNaN
      have ha_f := ufp64ToDouble_finite_isFinite ha hae
      have ha_nn := Spec.isNaN_of_isFinite ha_f.1
      have hdec : ∃ bea ma, decode (f := Format.binary64) (ufp64ToDouble a) = .finite true bea ma := by
        have hsgn : (decode (f := Format.binary64) (ufp64ToDouble a)).sign = true :=
          (decode_sign_eq_bits_sign _).trans (by rw [ha_f.2.2, hmsb])
        unfold Bits.isFinite Value.isFinite at ha_f
        cases hd : decode (f := Format.binary64) (ufp64ToDouble a) with
        | finite s be m => rw [hd] at hsgn; simp only [Value.sign] at hsgn; subst hsgn; exact ⟨be, m, rfl⟩
        | inf _ => rw [hd] at ha_f; cases ha_f.1
        | nan _ _ => rw [hd] at ha_f; cases ha_f.1
      rcases hdec with ⟨bea, ma, hda⟩
      have hnan_s : Bits.isNaN (f := Format.binary64)
          ((Spec.sqrt P Format.binary64 .nearestEven (ufp64ToDouble a)).1) = true := by
        unfold Spec.sqrt Policy.unpack1
        rw [hP.no_flush_in]; dsimp only
        rw [hP.nan_lawful.nan1_none _ ha_nn]; dsimp only
        simp only [hda]
        have haz : (Value.finite true bea ma : Value Format.binary64).isZero = false := by
          have := ha_f.2.1; unfold Bits.isZero at this; rwa [hda] at this
        simp only [haz, Bool.false_eq_true, ↓reduceIte, Value.sign, Policy.invalid]
        exact hP.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf
      exact ⟨hv, bitsEq_of_isNaN hnan_r hnan_s⟩
    · have ha_pos : 0 < a.m.toInt := by omega
      have hmsb : a.m.msb = false := by rw [BitVec.msb_eq_toInt]; simp [hneg]
      have hest := ufp64SqrtEstimate_spec a ea y0_q23 s0_q23 second ha hae ha_pos (hseed ea hae ha_pos)
      dsimp only at hest
      generalize hr_est : ufp64SqrtEstimate a y0_q23 s0_q23 second = r_est at hest
      let odd := expOdd a.exp
      have hodd_eq : odd = (ea % 2).toNat := by dsimp only [odd, expOdd]; rw [hae]
      have hodd_le : odd ≤ 1 := by rw [hodd_eq]; exact (expHalf_odd_spec ea).2
      let mid := (r_est.m &&& ~~~0xFF#64) ||| 0x80#64
      have hmid := mid_bitvec_spec r_est.m (by omega) (by omega)
      rcases hmid with ⟨hmid_i, hmid_shr, hlo_i, hlo_low, hhi_i, hhi_low⟩
      change mid.toInt = (r_est.m.toInt / 256) * 256 + 128 at hmid_i
      change (mid &&& ~~~0xFF#64).toInt = mid.toInt - 128 at hlo_i
      change ((mid &&& ~~~0xFF#64) &&& 0xFF#64) = 0#64 at hlo_low
      change ((mid + 0x80#64) &&& ~~~0xFF#64).toInt = mid.toInt + 128 at hhi_i
      change (((mid + 0x80#64) &&& ~~~0xFF#64) &&& 0xFF#64) = 0#64 at hhi_low
      let root := mid >>> 7
      let num : BitVec 64 := (((lo32 a.m) <<< (14 + odd)).zeroExtend 64) <<< 32
      let rem := num - root * root
      let rm := (if !(rem.msb) then mid + 0x80#64 else mid) &&& ~~~0xFF#64
      have hmid_b : 0 ≤ mid.toInt ∧ mid.toInt < 2 ^ 62 := by omega
      have hmid_odd : (mid.toInt / 128) % 2 = 1 := by omega
      have hmid_div128 : (mid.toInt / 128) * 128 = mid.toInt := by omega
      have hroot_val : (mid >>> 7).toInt = mid.toInt / 128 := bv64_ushr7_toInt mid hmid_b.1
      -- `|(mid - 256)^2| < X * 2^60 < (mid + 256)^2` → `|R_ex| < 2^57 < 2^63`!
      have hR_b : -(2 ^ 63 : Int) ≤ a.m.toInt * (2 ^ (46 + odd) : Int) - root.toInt * root.toInt ∧
          a.m.toInt * (2 ^ (46 + odd) : Int) - root.toInt * root.toInt < (2 ^ 63 : Int) :=
        sqrt_R_bound_aux mid.toInt r_est.m.toInt a.m.toInt root.toInt odd hodd_le
          hest.2.2.2.1 hest.2.2.2.2 (by omega) (by omega) (by rw [hroot_val, hmid_div128])
          hest.2.1 hest.2.2.1
      have hrem := sqrt_rem_exact a.m mid odd hodd_le hmid_b.1 hmid_b.2 hmid_odd hR_b.1 hR_b.2
      -- Exact strict interval `(rm - 128)^2 < a.m * 2^(60 + odd) < (rm + 128)^2`!
      have hrm_spec : (rm.toInt - 128) * (rm.toInt - 128) < a.m.toInt * (2 ^ (60 + odd) : Int) ∧
          a.m.toInt * (2 ^ (60 + odd) : Int) < (rm.toInt + 128) * (rm.toInt + 128) ∧
          (rm &&& 0xFF#64) = 0#64 := by
        have hpow : (2 ^ (60 + odd) : Int) = (2 ^ (46 + odd) : Int) * 16384 := by
          have : 60 + odd = (46 + odd) + 14 := by omega
          rw [this, Int.pow_add, show (2 ^ 14 : Int) = 16384 from by decide]
        have hmid_sq : mid.toInt * mid.toInt = root.toInt * root.toInt * 16384 := by
          have hrt : root.toInt * 128 = mid.toInt := by rw [hrem.2.1, hmid_div128]
          have hre : ∀ r : Int, (r * 128) * (r * 128) = r * r * 16384 := by
            intro r
            rw [Int.mul_assoc, Int.mul_comm 128 (r * 128), Int.mul_assoc,
                show (128 : Int) * 128 = 16384 from by decide, ← Int.mul_assoc]
          rw [← hrt]; exact hre _
        have hrem_sgn : rem.toInt * 16384 = a.m.toInt * (2 ^ (60 + odd) : Int) - mid.toInt * mid.toInt := by
          rw [hrem.1, hpow, hmid_sq, Int.sub_mul, Int.mul_assoc]
        have hmsb_rem : rem.msb = decide (rem.toInt < 0) := BitVec.msb_eq_toInt
        dsimp only [rm]
        by_cases hrneg : rem.toInt < 0
        · simp only [hmsb_rem, hrneg, decide_true, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          rw [hlo_i]
          have hhi_sq : a.m.toInt * (2 ^ (60 + odd) : Int) < mid.toInt * mid.toInt := by
            have : rem.toInt * 16384 < 0 := Int.mul_neg_of_neg_of_pos hrneg (by decide)
            omega
          have hlo_sq : (mid.toInt - 256) * (mid.toInt - 256) < a.m.toInt * (2 ^ (60 + odd) : Int) := by
            have hle : (mid.toInt - 256) * (mid.toInt - 256) ≤ (r_est.m.toInt - 128) * (r_est.m.toInt - 128) :=
              Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
            exact Int.lt_of_le_of_lt hle hest.2.1
          exact ⟨by
            have h : mid.toInt - 128 - 128 = mid.toInt - 256 := by omega
            rwa [h], by
            have h : mid.toInt - 128 + 128 = mid.toInt := by omega
            rwa [h], hlo_low⟩
        · have hrem_ne : rem.toInt ≠ 0 := hrem.2.2
          have hrpos : 0 < rem.toInt := by omega
          simp only [hmsb_rem, hrneg, decide_false, Bool.not_false, ↓reduceIte]
          rw [hhi_i]
          have hlo_sq : mid.toInt * mid.toInt < a.m.toInt * (2 ^ (60 + odd) : Int) := by
            have : 0 < rem.toInt * 16384 := Int.mul_pos hrpos (by decide)
            omega
          have hhi_sq : a.m.toInt * (2 ^ (60 + odd) : Int) < (mid.toInt + 256) * (mid.toInt + 256) := by
            have hle : (r_est.m.toInt + 128) * (r_est.m.toInt + 128) ≤ (mid.toInt + 256) * (mid.toInt + 256) :=
              Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
            exact Int.lt_of_lt_of_le hest.2.2.1 hle
          exact ⟨by
            have h : mid.toInt + 128 - 128 = mid.toInt := by omega
            rwa [h], by
            have h : mid.toInt + 128 + 128 = mid.toInt + 256 := by omega
            rwa [h], hhi_low⟩
      have hrm_256 : 256 ∣ rm.toInt.natAbs := (ufp64_low8_zero_iff rm).mp hrm_spec.2.2
      have hrm_bounds : 2 ^ 60 ≤ rm.toInt ∧ rm.toInt ≤ 2 ^ 61 := by
        have hrm_ge : 2 ^ 60 - 512 ≤ rm.toInt := by
          dsimp only [rm]; split
          · rw [hhi_i]; omega
          · rw [hlo_i]; omega
        exact sqrt_rm_bounds_aux a.m.toInt rm.toInt odd (by omega) (by omega) hodd_le hrm_256 hrm_ge hrm_spec.1 hrm_spec.2.1
      have hres_eq : ufp64Sqrt a y0_q23 s0_q23 second = ⟨rm, .finite (ea / 2)⟩ := by
        unfold ufp64Sqrt; dsimp only; rw [hr_est]
        have hkeep : (a.m.msb || !(a.exp.absLtInf)) = false := by
          rw [hmsb, hae]; rfl
        rw [hkeep, hest.1]; rfl
      rw [hres_eq]
      have hhalf_b : -1022 ≤ ea / 2 ∧ ea / 2 ≤ 1022 := by omega
      have hr_valid : (⟨rm, .finite (ea / 2)⟩ : Ufp64).Valid := by
        unfold Ufp64.Valid; dsimp only
        exact ⟨by omega, by omega, hrm_spec.2.2, by omega, by omega, fun h => by omega, fun h => by omega⟩
      refine ⟨hr_valid, Or.inr ?_⟩
      rw [spec_sqrt_pos_finite hP ha hae ha_pos, ufp64ToDouble_rat ha hae]
      let S : Nat := rm.toInt.natAbs / 256
      have hS_b : 2 ^ 52 ≤ S ∧ S ≤ 2 ^ 53 := by dsimp only [S]; omega
      have hS_mul : (S : Int) * 256 = rm.toInt := by dsimp only [S]; omega
      have ha_256 : 256 ∣ a.m.toInt.natAbs := (ufp64_low8_zero_iff a.m).mp ha_v.2.2.1
      have ha_mul : (a.m.toInt / 256) * 256 = a.m.toInt := by omega
      have hS_near : (2 * (S : Int) - 1) * (2 * (S : Int) - 1) < (a.m.toInt / 256) * (2 ^ (54 + (ea % 2).toNat) : Int) ∧
          (a.m.toInt / 256) * (2 ^ (54 + (ea % 2).toNat) : Int) < (2 * (S : Int) + 1) * (2 * (S : Int) + 1) :=
        sqrt_S_near_aux a.m.toInt rm.toInt S (ea % 2).toNat hS_mul ha_mul
          (hodd_eq ▸ hrm_spec.1) (hodd_eq ▸ hrm_spec.2.1)
      have hsc := sqrtChoose_eq_ufp64 a.m.toInt ea S (by omega) (by omega) ha_256
        ha_v.2.2.2.1 ha_v.2.2.2.2.1 hS_b.1 hS_b.2 hS_near
      dsimp only at hsc ⊢
      rw [hsc]
      exact (sqrt_roundBits_exact_S rm (ea / 2) S hrm_bounds.1 hrm_bounds.2 hrm_spec.2.2
        hhalf_b.1 hhalf_b.2 rfl).symm

/-- **`ufp64_sqrt` preserves `Valid`.** -/
theorem ufp64Sqrt_valid (P : Policy) (hP : StdPolicy P) (a : Ufp64)
    (y0_q23 s0_q23 : Nat) (second : Int)
    (ha : a.Valid)
    (hseed : ∀ ea, a.exp = .finite ea → 0 < a.m.toInt →
      SqrtSeedValid a.m (expOdd a.exp) y0_q23 s0_q23 second) :
    (ufp64Sqrt a y0_q23 s0_q23 second).Valid :=
  (ufp64Sqrt_spec P hP a y0_q23 s0_q23 second ha hseed).1

/-- **`ufp64_sqrt` is bit-exact against `IEEEFloat.Spec.sqrt`.** -/
theorem ufp64Sqrt_correct (P : Policy) (hP : StdPolicy P) (a : Ufp64)
    (y0_q23 s0_q23 : Nat) (second : Int)
    (ha : a.Valid)
    (hseed : ∀ ea, a.exp = .finite ea → 0 < a.m.toInt →
      SqrtSeedValid a.m (expOdd a.exp) y0_q23 s0_q23 second) :
    bitsEq (ufp64ToDouble (ufp64Sqrt a y0_q23 s0_q23 second))
           ((Spec.sqrt P Format.binary64 .nearestEven (ufp64ToDouble a)).1) :=
  (ufp64Sqrt_spec P hP a y0_q23 s0_q23 second ha hseed).2

/-! ## `ufp64_rsqrt` validity, `< 1 ULP` accuracy, and IEEE-754 specials -/

/-- Hardware `rsqrt.approx.ftz.f32` + FP32 second-order term validity for `ufp64_rsqrt`.
For `X = a.m * 2^odd ∈ [2^60, 2^62]`, `y0 = y0_q23 / 2^23 ∈ [1/2, 1]`,
`e_ex = 1 - (X / 2^60) * y0^2`:
- `|e_ex| ≤ 2^-19` (>4x looser than `sm_120` max `< 2^-21`)
- `y0_q23^2 * 2^(17 + odd) < 2^64` (true whenever `x * y0^2 ≤ 1.5`, since `X ≥ 2^60` forces `y0^2 * 2^odd ≤ 1.5`)
- `|d2 - (3/8) * e_ex^2 * 2^61| ≤ 16` (>16x looser than FP32 rounding error `< 1`). -/
def RsqrtSeedValid (am : BitVec 64) (odd y0_q23 : Nat) (d2 : Int) : Prop :=
  let X : Int := am.toInt * (2 ^ odd : Int)
  let e_ex_q106 : Int := 2 ^ 106 - X * (y0_q23 : Int) * (y0_q23 : Int)
  let e_ex : Rat := (e_ex_q106 : Rat) / ((2 ^ 106 : Nat) : Rat)
  let d2_ex_q61 : Rat := (3 : Rat) / 8 * (e_ex * e_ex) * ((2 ^ 61 : Nat) : Rat)
  2 ^ 22 ≤ y0_q23 ∧ y0_q23 ≤ 2 ^ 23 ∧
  (y0_q23 * y0_q23) * 2 ^ (17 + odd) < 2 ^ 64 ∧
  e_ex_q106.natAbs ≤ 2 ^ 87 ∧
  d2_ex_q61 - 16 ≤ (d2 : Rat) ∧ (d2 : Rat) ≤ d2_ex_q61 + 16

/-- Exact polynomial cancellation for the cubic inverse-square-root step:
`(1 - e) * (1 + e/2 + 3*e^2/8)^2 - 1 = -(5/8)*e^3 - (15/64)*e^4 - (9/64)*e^5`. -/
private theorem rsqrt_poly_identity (e : Rat) :
    (1 - e) * (1 + e / 2 + 3 / 8 * (e * e)) * (1 + e / 2 + 3 / 8 * (e * e)) - 1 =
      -(5 / 8 * (e * e * e)) - 15 / 64 * (e * e * e * e) - 9 / 64 * (e * e * e * e * e) := by
  grind

/-- Pure-`Rat` accuracy core for `ufp64RsqrtEstimate`:
proves `|p * 2^-61 - 1/√x| < 48 * 2^-61`, stated in pure `Rat` without `Real.sqrt`:
`(p - 48)^2 * X < 2^182 < (p + 48)^2 * X` and `2^60 - 48 < p < 2^61 + 48`. -/
private theorem rsqrt_estimate_arith (X y0_q23 : Int) (xy2_i d2 p_i : Int)
    (hX_lo : 2 ^ 60 ≤ X) (hX_hi : X ≤ 2 ^ 62)
    (hy_lo : 2 ^ 22 ≤ y0_q23) (hy_hi : y0_q23 ≤ 2 ^ 23)
    (he_b : (2 ^ 106 - X * y0_q23 * y0_q23).natAbs ≤ 2 ^ 87)
    (hxy2_lo : 0 ≤ X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47)
    (hxy2_hi : X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47 < 2 ^ 48)
    (hd2_b :
      let e_ex : Rat := ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / ((2 ^ 106 : Nat) : Rat)
      let d2_ex : Rat := (3 : Rat) / 8 * (e_ex * e_ex) * ((2 ^ 61 : Nat) : Rat)
      d2_ex - 16 ≤ (d2 : Rat) ∧ (d2 : Rat) ≤ d2_ex + 16)
    (hp_lo : -2 ≤ p_i - (y0_q23 * 2 ^ 38 + (y0_q23 * (2 * (2 ^ 59 - xy2_i) + d2)) / 2 ^ 23))
    (hp_hi : p_i - (y0_q23 * 2 ^ 38 + (y0_q23 * (2 * (2 ^ 59 - xy2_i) + d2)) / 2 ^ 23) ≤ 2) :
    2 ^ 60 - 48 < p_i ∧ p_i < 2 ^ 61 + 48 ∧
    (p_i - 48) * (p_i - 48) * X < (2 ^ 182 : Int) ∧
    (2 ^ 182 : Int) < (p_i + 48) * (p_i + 48) * X := by
  let x : Rat := (X : Rat) / ((2 ^ 60 : Nat) : Rat)
  let y0 : Rat := (y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat)
  let e_ex : Rat := ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / ((2 ^ 106 : Nat) : Rat)
  let y_ex : Rat := y0 * (1 + e_ex / 2 + 3 / 8 * (e_ex * e_ex))
  let y_p : Rat := (p_i : Rat) / ((2 ^ 61 : Nat) : Rat)
  have h223_pos : (0 : Rat) < ((2 ^ 23 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 23)
  have h260_pos : (0 : Rat) < ((2 ^ 60 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 60)
  have h261_pos : (0 : Rat) < ((2 ^ 61 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 61)
  have h2106_pos : (0 : Rat) < ((2 ^ 106 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 106)
  have h223_ne := Rat.ne_of_gt h223_pos; have h260_ne := Rat.ne_of_gt h260_pos
  have h261_ne := Rat.ne_of_gt h261_pos; have h2106_ne := Rat.ne_of_gt h2106_pos
  have h23c : ((2 ^ 23 : Nat) : Rat) = ((2 ^ 23 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 23
  have h60c : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 60 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 60
  have h61c : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 61 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 61
  have h106c : ((2 ^ 106 : Nat) : Rat) = ((2 ^ 106 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 106
  -- `x ∈ [1, 4]`, `y0 ∈ [1/2, 1]`, `|e_ex| ≤ 2^-19`
  have hx_b : 1 ≤ x ∧ x ≤ 4 := by
    dsimp only [x]; rw [Rat.div_def]
    have hlo : ((2 ^ 60 : Nat) : Rat) ≤ (X : Rat) := by rw [h60c]; exact Rat.intCast_le_intCast.mpr hX_lo
    have hhi : (X : Rat) ≤ 4 * ((2 ^ 60 : Nat) : Rat) := by
      have : (4 : Rat) * ((2 ^ 60 : Nat) : Rat) = ((2 ^ 62 : Int) : Rat) := by
        rw [show (4 : Rat) = ((2 ^ 2 : Nat) : Rat) from rfl, ← Rat.natCast_mul, ← Nat.pow_add,
            Rat.intCast_pow]; exact Rat.natCast_pow 2 62
      rw [this]; exact Rat.intCast_le_intCast.mpr hX_hi
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h260_pos)
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv; rw [Rat.mul_inv_cancel _ h260_ne] at h1
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv
    rw [Rat.mul_assoc (4 : Rat), Rat.mul_inv_cancel _ h260_ne, Rat.mul_one] at h2
    exact ⟨h1, h2⟩
  have hy0_b : (1 : Rat) / 2 ≤ y0 ∧ y0 ≤ 1 := by
    dsimp only [y0]; rw [Rat.div_def]
    have hlo : (1 : Rat) / 2 * ((2 ^ 23 : Nat) : Rat) ≤ (y0_q23 : Rat) := by
      have : (1 : Rat) / 2 * ((2 ^ 23 : Nat) : Rat) = ((2 ^ 22 : Int) : Rat) := by
        rw [show (23 : Nat) = 1 + 22 from rfl, Nat.pow_add, Rat.natCast_mul,
            show ((2 ^ 1 : Nat) : Rat) = 2 from rfl, ← Rat.mul_assoc,
            show (1 : Rat) / 2 * 2 = 1 from by grind, Rat.one_mul,
            Rat.intCast_pow, Rat.natCast_pow]; rfl
      rw [this]; exact Rat.intCast_le_intCast.mpr hy_lo
    have hhi : (y0_q23 : Rat) ≤ ((2 ^ 23 : Nat) : Rat) := by rw [h23c]; exact Rat.intCast_le_intCast.mpr hy_hi
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h223_pos)
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv
    rw [Rat.mul_assoc ((1 : Rat) / 2), Rat.mul_inv_cancel _ h223_ne, Rat.mul_one] at h1
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv; rw [Rat.mul_inv_cancel _ h223_ne] at h2
    exact ⟨h1, h2⟩
  have he_b_r : -((1 : Rat) / ((2 ^ 19 : Nat) : Rat)) ≤ e_ex ∧ e_ex ≤ (1 : Rat) / ((2 ^ 19 : Nat) : Rat) := by
    have h87 : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 19 : Nat) : Rat) = ((2 ^ 106 : Nat) : Rat) := by
      rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h87c : ((2 ^ 87 : Nat) : Rat) = ((2 ^ 87 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 87
    have hlo : -((2 ^ 87 : Nat) : Rat) ≤ ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) := by
      rw [h87c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hhi : ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) ≤ ((2 ^ 87 : Nat) : Rat) := by
      rw [h87c]; exact Rat.intCast_le_intCast.mpr (by omega)
    have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h2106_pos)
    have hfrac : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 106 : Nat) : Rat)⁻¹ = (1 : Rat) / ((2 ^ 19 : Nat) : Rat) := by
      have h19ne : ((2 ^ 19 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 19))
      have hmul : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 106 : Nat) : Rat)⁻¹ * ((2 ^ 19 : Nat) : Rat) = 1 := by
        have hre : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 106 : Nat) : Rat)⁻¹ * ((2 ^ 19 : Nat) : Rat) =
            (((2 ^ 87 : Nat) : Rat) * ((2 ^ 19 : Nat) : Rat)) * ((2 ^ 106 : Nat) : Rat)⁻¹ := by grind
        rw [hre, h87, Rat.mul_inv_cancel _ h2106_ne]
      have h := congrArg (· * (((2 ^ 19 : Nat) : Rat))⁻¹) hmul
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h19ne, Rat.mul_one, Rat.one_mul] at h
      rw [Rat.div_def, Rat.one_mul]; exact h
    dsimp only [e_ex]; rw [Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv; rw [Rat.neg_mul, hfrac] at h1
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv; rw [hfrac] at h2
    exact ⟨h1, h2⟩
  -- `x * y0^2 = 1 - e_ex`, so `|x * y_ex^2 - 1| ≤ 16 / 2^61`!
  have hxy0_sq : x * (y0 * y0) = 1 - e_ex := by
    dsimp only [x, y0, e_ex]
    rw [Rat.intCast_sub, Rat.intCast_mul, Rat.intCast_mul, ← h106c]
    have h106 : ((2 ^ 60 : Nat) : Rat) * (((2 ^ 23 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat)) =
        ((2 ^ 106 : Nat) : Rat) := by rw [← Rat.natCast_mul, ← Rat.natCast_mul, ← Nat.pow_add, ← Nat.pow_add]
    have hcancel : (X : Rat) / ((2 ^ 60 : Nat) : Rat) *
        ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat))) *
        ((2 ^ 106 : Nat) : Rat) =
        (1 - (((2 ^ 106 : Nat) : Rat) - (X : Rat) * (y0_q23 : Rat) * (y0_q23 : Rat)) / ((2 ^ 106 : Nat) : Rat)) *
        ((2 ^ 106 : Nat) : Rat) := by
      have hL : (X : Rat) / ((2 ^ 60 : Nat) : Rat) *
          ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat))) *
          ((2 ^ 106 : Nat) : Rat) = (X : Rat) * (y0_q23 : Rat) * (y0_q23 : Rat) := by
        rw [← h106]
        have hre : (X : Rat) / ((2 ^ 60 : Nat) : Rat) *
            ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat))) *
            (((2 ^ 60 : Nat) : Rat) * (((2 ^ 23 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat))) =
            ((X : Rat) / ((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) *
            ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat)) *
            ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat)) := by grind
        rw [hre, Rat.div_mul_cancel h260_ne, Rat.div_mul_cancel h223_ne]
      have hR : (1 - (((2 ^ 106 : Nat) : Rat) - (X : Rat) * (y0_q23 : Rat) * (y0_q23 : Rat)) / ((2 ^ 106 : Nat) : Rat)) *
          ((2 ^ 106 : Nat) : Rat) = (X : Rat) * (y0_q23 : Rat) * (y0_q23 : Rat) := by
        have hre : (1 - (((2 ^ 106 : Nat) : Rat) - (X : Rat) * (y0_q23 : Rat) * (y0_q23 : Rat)) / ((2 ^ 106 : Nat) : Rat)) *
            ((2 ^ 106 : Nat) : Rat) = ((2 ^ 106 : Nat) : Rat) -
            (((2 ^ 106 : Nat) : Rat) - (X : Rat) * (y0_q23 : Rat) * (y0_q23 : Rat)) / ((2 ^ 106 : Nat) : Rat) *
            ((2 ^ 106 : Nat) : Rat) := by grind
        rw [hre, Rat.div_mul_cancel h2106_ne]; grind
      rw [hL, hR]
    have h := congrArg (· * ((2 ^ 106 : Nat) : Rat)⁻¹) hcancel
    simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ h2106_ne, Rat.mul_one] using h
  have hyex_err : -((16 : Rat) / ((2 ^ 61 : Nat) : Rat)) ≤ x * (y_ex * y_ex) - 1 ∧
      x * (y_ex * y_ex) - 1 ≤ (16 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
    have hrew : x * (y_ex * y_ex) - 1 =
        (x * (y0 * y0)) * (1 + e_ex / 2 + 3 / 8 * (e_ex * e_ex)) * (1 + e_ex / 2 + 3 / 8 * (e_ex * e_ex)) - 1 := by
      dsimp only [y_ex]; grind
    rw [hrew, hxy0_sq, rsqrt_poly_identity]
    have he2 := rat_abs_mul_le he_b_r he_b_r (rat_div_pow2_nn (by decide) 19) (rat_div_pow2_nn (by decide) 19)
    rw [rat_div_pow2_mul, Rat.one_mul] at he2
    have he3 := rat_abs_mul_le he2 he_b_r (rat_div_pow2_nn (by decide) 38) (rat_div_pow2_nn (by decide) 19)
    rw [rat_div_pow2_mul, Rat.one_mul] at he3
    have he4 := rat_abs_mul_le he3 he_b_r (rat_div_pow2_nn (by decide) 57) (rat_div_pow2_nn (by decide) 19)
    rw [rat_div_pow2_mul, Rat.one_mul] at he4
    have he5 := rat_abs_mul_le he4 he_b_r (rat_div_pow2_nn (by decide) 76) (rat_div_pow2_nn (by decide) 19)
    rw [rat_div_pow2_mul, Rat.one_mul] at he5
    have hb3 : (5 / 8 : Rat) * ((1 : Rat) / ((2 ^ 57 : Nat) : Rat)) = (10 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      rw [rat_div_pow2_scale (1 : Rat) (m := 57) (n := 61) (by decide), Rat.one_mul,
          show ((2 ^ (61 - 57) : Nat) : Rat) = 16 from rfl, Rat.div_def, Rat.div_def]; grind
    have hb4 : (15 / 64 : Rat) * ((1 : Rat) / ((2 ^ 76 : Nat) : Rat)) ≤ (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      have h1 : (15 / 64 : Rat) * ((1 : Rat) / ((2 ^ 76 : Nat) : Rat)) = (15 / 64 : Rat) / ((2 ^ 76 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.div_def]; grind
      rw [h1]
      exact Rat.le_trans (rat_div_pow2_mono (by grind) (n := 61) (by decide))
        (by rw [Rat.div_def, Rat.div_def]
            exact Rat.mul_le_mul_of_nonneg_right (by grind : (15 / 64 : Rat) ≤ 1)
              (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos)))
    have hb5 : (9 / 64 : Rat) * ((1 : Rat) / ((2 ^ 95 : Nat) : Rat)) ≤ (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      have h1 : (9 / 64 : Rat) * ((1 : Rat) / ((2 ^ 95 : Nat) : Rat)) = (9 / 64 : Rat) / ((2 ^ 95 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.div_def]; grind
      rw [h1]
      exact Rat.le_trans (rat_div_pow2_mono (by grind) (n := 61) (by decide))
        (by rw [Rat.div_def, Rat.div_def]
            exact Rat.mul_le_mul_of_nonneg_right (by grind : (9 / 64 : Rat) ≤ 1)
              (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos)))
    grind
  -- Bound `|p_i - y_ex * 2^61| ≤ 25`!
  have hp_diff_b : -25 ≤ (p_i : Rat) - y_ex * ((2 ^ 61 : Nat) : Rat) ∧
      (p_i : Rat) - y_ex * ((2 ^ 61 : Nat) : Rat) ≤ 25 := by
    let e_q59 : Int := 2 ^ 59 - xy2_i
    let d_q61 : Int := 2 * e_q59 + d2
    let d_ex : Rat := (e_ex / 2 + 3 / 8 * (e_ex * e_ex)) * ((2 ^ 61 : Nat) : Rat)
    -- `|(2 * e_q59) - (e_ex / 2) * 2^61| ≤ 4`: since `0 ≤ X*y0^2 - xy2*2^47 < 2^48`,
    -- `e_ex * 2^59 = (2^106 - X*y0^2) / 2^47 = e_q59 - (X*y0^2 - xy2*2^47)/2^47`!
    have he59_diff : -4 ≤ ((2 * e_q59 : Int) : Rat) - (e_ex / 2) * ((2 ^ 61 : Nat) : Rat) ∧
        ((2 * e_q59 : Int) : Rat) - (e_ex / 2) * ((2 ^ 61 : Nat) : Rat) ≤ 4 := by
      have h47pos : (0 : Rat) < ((2 ^ 47 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 47)
      have h47ne := Rat.ne_of_gt h47pos
      have h47c : ((2 ^ 47 : Nat) : Rat) = ((2 ^ 47 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 47
      have hdiff_id : (((2 * e_q59 : Int) : Rat) - (e_ex / 2) * ((2 ^ 61 : Nat) : Rat)) * ((2 ^ 47 : Nat) : Rat) =
          2 * ((X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47 : Int) : Rat) := by
        dsimp only [e_q59, e_ex]
        have h106_eq : ((2 ^ 61 : Nat) : Rat) * ((2 ^ 47 : Nat) : Rat) = 4 * ((2 ^ 106 : Nat) : Rat) := by
          rw [← Rat.natCast_mul, ← Nat.pow_add, show (4 : Rat) = ((2 ^ 2 : Nat) : Rat) from rfl,
              ← Rat.natCast_mul, ← Nat.pow_add]
        have h59_47 : ((2 ^ 59 : Int) : Rat) * ((2 ^ 47 : Nat) : Rat) = ((2 ^ 106 : Int) : Rat) := by
          rw [← h106c, show ((2 ^ 59 : Int) : Rat) = ((2 ^ 59 : Nat) : Rat) from by rw [Rat.intCast_pow]; exact (Rat.natCast_pow 2 59).symm,
              ← Rat.natCast_mul, ← Nat.pow_add]
        have hpart : ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / ((2 ^ 106 : Nat) : Rat) / 2 *
            ((2 ^ 61 : Nat) : Rat) * ((2 ^ 47 : Nat) : Rat) =
            2 * ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) := by
          have hre : ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / ((2 ^ 106 : Nat) : Rat) / 2 *
              ((2 ^ 61 : Nat) : Rat) * ((2 ^ 47 : Nat) : Rat) =
              ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / 2 *
              ((((2 ^ 61 : Nat) : Rat) * ((2 ^ 47 : Nat) : Rat)) / ((2 ^ 106 : Nat) : Rat)) := by
            simp only [Rat.div_def]; grind
          rw [hre, h106_eq, Rat.mul_div_cancel h2106_ne]; grind
        have hdist : (2 * (((2 ^ 59 : Int) : Rat) - (xy2_i : Rat)) -
            ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / ((2 ^ 106 : Nat) : Rat) / 2 * ((2 ^ 61 : Nat) : Rat)) *
            ((2 ^ 47 : Nat) : Rat) =
            2 * (((2 ^ 59 : Int) : Rat) * ((2 ^ 47 : Nat) : Rat) - (xy2_i : Rat) * ((2 ^ 47 : Nat) : Rat)) -
            ((2 ^ 106 - X * y0_q23 * y0_q23 : Int) : Rat) / ((2 ^ 106 : Nat) : Rat) / 2 *
            ((2 ^ 61 : Nat) : Rat) * ((2 ^ 47 : Nat) : Rat) := by grind
        rw [Rat.intCast_mul (2 : Int), Rat.intCast_sub (2 ^ 59 : Int),
            show ((2 : Int) : Rat) = 2 from rfl, hdist, h59_47, hpart,
            Rat.intCast_sub (2 ^ 106 : Int), Rat.intCast_sub (X * y0_q23 * y0_q23),
            Rat.intCast_mul (X * y0_q23), Rat.intCast_mul X, Rat.intCast_mul xy2_i, ← h47c]; grind
      have h0 : (0 : Rat) ≤ ((X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47 : Int) : Rat) := Rat.intCast_le_intCast.mpr hxy2_lo
      have h1 : ((X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47 : Int) : Rat) ≤ 2 * ((2 ^ 47 : Nat) : Rat) := by
        have : (2 : Rat) * ((2 ^ 47 : Nat) : Rat) = ((2 ^ 48 : Int) : Rat) := by
          rw [show (2 : Rat) = ((2 ^ 1 : Nat) : Rat) from rfl, ← Rat.natCast_mul, ← Nat.pow_add,
              Rat.intCast_pow]; exact Rat.natCast_pow 2 48
        rw [this]; exact Rat.intCast_le_intCast.mpr (Int.le_of_lt hxy2_hi)
      have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h47pos)
      have hL := Rat.mul_le_mul_of_nonneg_right (by grind : -4 * ((2 ^ 47 : Nat) : Rat) ≤
          2 * ((X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47 : Int) : Rat)) hinv
      have hR := Rat.mul_le_mul_of_nonneg_right (by grind : 2 * ((X * y0_q23 * y0_q23 - xy2_i * 2 ^ 47 : Int) : Rat) ≤
          4 * ((2 ^ 47 : Nat) : Rat)) hinv
      rw [← hdiff_id] at hL hR
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h47ne, Rat.mul_one,
          Rat.mul_assoc, Rat.mul_inv_cancel _ h47ne, Rat.mul_one] at hL hR
      exact ⟨hL, hR⟩
    have hd_diff : -20 ≤ (d_q61 : Rat) - d_ex ∧ (d_q61 : Rat) - d_ex ≤ 20 := by
      dsimp only [d_q61, d_ex]; rw [Rat.intCast_add]
      dsimp only [e_ex] at hd2_b ⊢; grind
    -- `y_ex * 2^61 = y0_q23 * 2^38 + y0 * d_ex`!
    have hyex_q61 : y_ex * ((2 ^ 61 : Nat) : Rat) = ((y0_q23 * 2 ^ 38 : Int) : Rat) + y0 * d_ex := by
      dsimp only [y_ex, d_ex]
      have h1 : y0 * ((2 ^ 61 : Nat) : Rat) = ((y0_q23 * 2 ^ 38 : Int) : Rat) := by
        dsimp only [y0]
        have h61_23 : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 23 : Nat) : Rat) * ((2 ^ 38 : Nat) : Rat) := by
          rw [← Rat.natCast_mul, ← Nat.pow_add]
        have h38c : ((2 ^ 38 : Nat) : Rat) = ((2 ^ 38 : Int) : Rat) := by rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 38
        rw [h61_23, ← Rat.mul_assoc, Rat.div_mul_cancel h223_ne, h38c, Rat.intCast_mul]
      have hre : y0 * (1 + e_ex / 2 + 3 / 8 * (e_ex * e_ex)) * ((2 ^ 61 : Nat) : Rat) =
          y0 * ((2 ^ 61 : Nat) : Rat) + y0 * ((e_ex / 2 + 3 / 8 * (e_ex * e_ex)) * ((2 ^ 61 : Nat) : Rat)) := by grind
      rw [hre, h1]
    have hdiv_err : -1 ≤ ((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat) - y0 * (d_q61 : Rat) ∧
        ((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat) - y0 * (d_q61 : Rat) ≤ 1 := by
      have hdm := Int.mul_ediv_add_emod (y0_q23 * d_q61) (2 ^ 23 : Int)
      have hm0 := Int.emod_nonneg (y0_q23 * d_q61) (by decide : (2 ^ 23 : Int) ≠ 0)
      have hm1 := Int.emod_lt_of_pos (y0_q23 * d_q61) (by decide : (0 : Int) < 2 ^ 23)
      have hrem_eq : (((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat) - y0 * (d_q61 : Rat)) * ((2 ^ 23 : Nat) : Rat) =
          -((y0_q23 * d_q61 % 2 ^ 23 : Int) : Rat) := by
        dsimp only [y0]
        have h1 : ((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat) * ((2 ^ 23 : Nat) : Rat) =
            (y0_q23 : Rat) * (d_q61 : Rat) - ((y0_q23 * d_q61 % 2 ^ 23 : Int) : Rat) := by
          have hi : (y0_q23 * d_q61 / 2 ^ 23) * 2 ^ 23 = y0_q23 * d_q61 - y0_q23 * d_q61 % 2 ^ 23 := by omega
          have := congrArg (fun z : Int => (z : Rat)) hi
          rw [Rat.intCast_mul, Rat.intCast_sub, Rat.intCast_mul, ← h23c] at this; exact this
        have h2 : (y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * (d_q61 : Rat) * ((2 ^ 23 : Nat) : Rat) =
            (y0_q23 : Rat) * (d_q61 : Rat) := by
          have hre : (y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * (d_q61 : Rat) * ((2 ^ 23 : Nat) : Rat) =
              ((y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat)) * (d_q61 : Rat) := by grind
          rw [hre, Rat.div_mul_cancel h223_ne]
        have hdist : (((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat) - (y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * (d_q61 : Rat)) *
            ((2 ^ 23 : Nat) : Rat) =
            ((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat) * ((2 ^ 23 : Nat) : Rat) -
            (y0_q23 : Rat) / ((2 ^ 23 : Nat) : Rat) * (d_q61 : Rat) * ((2 ^ 23 : Nat) : Rat) := by grind
        rw [hdist, h1, h2]; grind
      have h0 : -((2 ^ 23 : Nat) : Rat) ≤ -((y0_q23 * d_q61 % 2 ^ 23 : Int) : Rat) := by
        rw [h23c, ← Rat.intCast_neg, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
      have h1 : -((y0_q23 * d_q61 % 2 ^ 23 : Int) : Rat) ≤ ((2 ^ 23 : Nat) : Rat) := by
        rw [h23c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
      have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h223_pos)
      have ha := Rat.mul_le_mul_of_nonneg_right h0 hinv
      have hb := Rat.mul_le_mul_of_nonneg_right h1 hinv
      rw [← hrem_eq, Rat.mul_assoc, Rat.mul_inv_cancel _ h223_ne, Rat.mul_one] at ha hb
      rw [Rat.neg_mul, Rat.mul_inv_cancel _ h223_ne] at ha
      exact ⟨ha, hb⟩
    have hy0_d : -20 ≤ y0 * ((d_q61 : Rat) - d_ex) ∧ y0 * ((d_q61 : Rat) - d_ex) ≤ 20 := by
      have h := rat_abs_mul_le (by grind : -(1 : Rat) ≤ y0 ∧ y0 ≤ 1) hd_diff (by decide) (by decide)
      grind
    have hp_lo_r : -2 ≤ (p_i : Rat) - (((y0_q23 * 2 ^ 38 : Int) : Rat) + ((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat)) := by
      have h := Rat.intCast_le_intCast.mpr hp_lo
      rw [Rat.intCast_sub, Rat.intCast_add] at h; exact h
    have hp_hi_r : (p_i : Rat) - (((y0_q23 * 2 ^ 38 : Int) : Rat) + ((y0_q23 * d_q61 / 2 ^ 23 : Int) : Rat)) ≤ 2 := by
      have h := Rat.intCast_le_intCast.mpr hp_hi
      rw [Rat.intCast_sub, Rat.intCast_add] at h; exact h
    rw [hyex_q61]; grind
  -- From `|x * y_ex^2 - 1| ≤ 16 / 2^61` and `|p_i - y_ex * 2^61| ≤ 25`, deduce:
  -- `2^60 - 48 < p_i < 2^61 + 48` and `(p_i - 48)^2 * X < 2^182 < (p_i + 48)^2 * X`!
  have hyex_pos : (1 : Rat) / 3 < y_ex ∧ y_ex ≤ (11 : Rat) / 10 := by
    have h1 : (1 : Rat) / ((2 ^ 19 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
      Rat.le_trans (rat_div_pow2_mono (by decide) (n := 7) (by decide))
        (rat_div_pow2_le_div 1 1 7 100 (by decide)
          (by simpa [Rat.one_mul] using Rat.natCast_le_natCast.mpr (by decide : 100 ≤ 2 ^ 7)))
    have he2 := rat_abs_mul_le he_b_r he_b_r (rat_div_pow2_nn (by decide) 19) (rat_div_pow2_nn (by decide) 19)
    rw [rat_div_pow2_mul, Rat.one_mul] at he2
    have h2 : (1 : Rat) / ((2 ^ 38 : Nat) : Rat) ≤ (1 : Rat) / 100 :=
      Rat.le_trans (rat_div_pow2_mono (by decide) (n := 7) (by decide))
        (rat_div_pow2_le_div 1 1 7 100 (by decide)
          (by simpa [Rat.one_mul] using Rat.natCast_le_natCast.mpr (by decide : 100 ≤ 2 ^ 7)))
    have hlo : (9 : Rat) / 10 ≤ 1 + e_ex / 2 + 3 / 8 * (e_ex * e_ex) := by grind
    have hhi : 1 + e_ex / 2 + 3 / 8 * (e_ex * e_ex) ≤ (11 : Rat) / 10 := by grind
    dsimp only [y_ex]
    have ha := Rat.mul_le_mul_of_nonneg_left hlo (by grind : (0 : Rat) ≤ y0)
    have ha2 := Rat.mul_le_mul_of_nonneg_right hy0_b.1 (by grind : (0 : Rat) ≤ (9 : Rat) / 10)
    have hb := Rat.mul_le_mul_of_nonneg_left hhi (by grind : (0 : Rat) ≤ y0)
    have hb2 := Rat.mul_le_mul_of_nonneg_right hy0_b.2 (by grind : (0 : Rat) ≤ (11 : Rat) / 10)
    exact ⟨by have h := Rat.le_trans ha2 ha; grind,
           Rat.le_trans (Rat.le_trans hb hb2) (by grind)⟩
  have h16_small : (16 : Rat) / ((2 ^ 61 : Nat) : Rat) ≤ (1 : Rat) / 100 := by
    rw [Rat.div_def, Rat.div_def]
    have hlt : (16 : Rat) * 100 ≤ ((2 ^ 61 : Nat) : Rat) := by
      rw [h61c, show (16 : Rat) * 100 = ((1600 : Int) : Rat) from by grind]
      exact Rat.intCast_le_intCast.mpr (by decide)
    have h100 : (0 : Rat) < 100 := by decide
    have h := Rat.mul_le_mul_of_nonneg_right
      (Rat.mul_le_mul_of_nonneg_right hlt (Rat.le_of_lt (Rat.inv_pos.mpr h100)))
      (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos))
    have hre1 : (16 : Rat) * 100 * (100 : Rat)⁻¹ * ((2 ^ 61 : Nat) : Rat)⁻¹ =
        (16 : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹ * (100 * (100 : Rat)⁻¹) := by grind
    have hre2 : ((2 ^ 61 : Nat) : Rat) * (100 : Rat)⁻¹ * ((2 ^ 61 : Nat) : Rat)⁻¹ =
        (1 : Rat) * (100 : Rat)⁻¹ * (((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹) := by grind
    rw [hre1, hre2, Rat.mul_inv_cancel _ (by decide : (100 : Rat) ≠ 0), Rat.mul_inv_cancel _ h261_ne,
        Rat.mul_one, Rat.mul_one] at h
    exact h
  have hxy_ge : (9 : Rat) / 10 ≤ x * y_ex := by
    have h1 : (99 : Rat) / 100 ≤ x * (y_ex * y_ex) := by grind
    have h2 : x * (y_ex * y_ex) ≤ (x * y_ex) * ((11 : Rat) / 10) := by
      have hx_nn : 0 ≤ x := by grind
      have hy_nn : 0 ≤ y_ex := by grind
      have := Rat.mul_le_mul_of_nonneg_left hyex_pos.2 (Rat.mul_nonneg hx_nn hy_nn)
      grind
    grind
  -- Prove `y_ex * 2^61 > 2^60 - 16` and `y_ex * 2^61 < 2^61 + 16`!
  have hyex_lo_61 : ((2 ^ 60 - 16 : Int) : Rat) < y_ex * ((2 ^ 61 : Nat) : Rat) := by
    by_cases h : y_ex * ((2 ^ 61 : Nat) : Rat) ≤ ((2 ^ 60 - 16 : Int) : Rat)
    · exfalso
      have hdiv : y_ex ≤ (1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
        have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h261_pos)
        have h1 := Rat.mul_le_mul_of_nonneg_right h hinv
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h261_ne, Rat.mul_one] at h1
        have hhalf : ((2 ^ 60 - 16 : Int) : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹ =
            (1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
          rw [Rat.intCast_sub, show ((16 : Int) : Rat) = 16 from rfl,
              show ((2 ^ 60 : Int) : Rat) = ((2 ^ 60 : Nat) : Rat) from h60c.symm,
              show ((2 ^ 61 : Nat) : Rat) = 2 * ((2 ^ 60 : Nat) : Rat) from by
                rw [show (61 : Nat) = 1 + 60 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl]
          have h2ne : (2 : Rat) ≠ 0 := by decide
          have hcancel : (((2 ^ 60 : Nat) : Rat) - 16) * (2 * ((2 ^ 60 : Nat) : Rat))⁻¹ * (2 * ((2 ^ 60 : Nat) : Rat)) =
              ((1 : Rat) / 2 - 16 / (2 * ((2 ^ 60 : Nat) : Rat))) * (2 * ((2 ^ 60 : Nat) : Rat)) := by
            have hne' : (2 : Rat) * ((2 ^ 60 : Nat) : Rat) ≠ 0 := by grind
            rw [Rat.mul_assoc, Rat.inv_mul_cancel _ hne', Rat.mul_one]
            have hdist : ((1 : Rat) / 2 - 16 / (2 * ((2 ^ 60 : Nat) : Rat))) * (2 * ((2 ^ 60 : Nat) : Rat)) =
                (1 : Rat) / 2 * (2 * ((2 ^ 60 : Nat) : Rat)) -
                16 / (2 * ((2 ^ 60 : Nat) : Rat)) * (2 * ((2 ^ 60 : Nat) : Rat)) := by grind
            rw [hdist, Rat.div_mul_cancel hne']; grind
          have hne' : (2 : Rat) * ((2 ^ 60 : Nat) : Rat) ≠ 0 := by grind
          have h' := congrArg (· * (2 * ((2 ^ 60 : Nat) : Rat))⁻¹) hcancel
          simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hne', Rat.mul_one] using h'
        rwa [hhalf] at h1
      have hy_nn : (0 : Rat) ≤ y_ex := by grind
      have hsq : y_ex * y_ex ≤ ((1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat)) *
          ((1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat)) := by
        have h1 := Rat.mul_le_mul_of_nonneg_left hdiv hy_nn
        have h2 := Rat.mul_le_mul_of_nonneg_right hdiv (by grind : 0 ≤ (1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat))
        exact Rat.le_trans h1 h2
      have h4 := Rat.mul_le_mul_of_nonneg_left hsq (by decide : (0 : Rat) ≤ 4)
      have hxsq := Rat.mul_le_mul_of_nonneg_right hx_b.2 (Rat.mul_nonneg hy_nn hy_nn)
      have hquad : 4 * (((1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat)) *
          ((1 : Rat) / 2 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat))) < 1 - (16 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
        have hsq_pos : (16 : Rat) / ((2 ^ 61 : Nat) : Rat) * ((16 : Rat) / ((2 ^ 61 : Nat) : Rat)) <
            (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
          have h1 : (16 : Rat) * 16 < ((2 ^ 61 : Nat) : Rat) := by
            rw [h61c, show (16 : Rat) * 16 = ((256 : Int) : Rat) from by grind]
            exact Rat.intCast_lt_intCast.mpr (by decide)
          have hinv := Rat.inv_pos.mpr h261_pos
          have h2 := Rat.mul_lt_mul_of_pos_right (Rat.mul_lt_mul_of_pos_right h1 hinv) hinv
          rw [Rat.div_def, Rat.div_def, Rat.one_mul]
          have hre : (16 : Rat) * 16 * ((2 ^ 61 : Nat) : Rat)⁻¹ * ((2 ^ 61 : Nat) : Rat)⁻¹ =
              (16 : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹ * (16 * ((2 ^ 61 : Nat) : Rat)⁻¹) := by grind
          rw [hre, Rat.mul_inv_cancel _ h261_ne, Rat.one_mul] at h2; exact h2
        have hpos61 : (0 : Rat) < (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
          rw [Rat.div_def, Rat.one_mul]; exact Rat.inv_pos.mpr h261_pos
        grind
      grind
    · grind
  have hyex_hi_61 : y_ex * ((2 ^ 61 : Nat) : Rat) < ((2 ^ 61 + 16 : Int) : Rat) := by
    by_cases h : ((2 ^ 61 + 16 : Int) : Rat) ≤ y_ex * ((2 ^ 61 : Nat) : Rat)
    · exfalso
      have hdiv : 1 + (16 : Rat) / ((2 ^ 61 : Nat) : Rat) ≤ y_ex := by
        have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h261_pos)
        have h1 := Rat.mul_le_mul_of_nonneg_right h hinv
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h261_ne, Rat.mul_one] at h1
        have hone : ((2 ^ 61 + 16 : Int) : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹ =
            1 + (16 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
          rw [Rat.intCast_add, show ((16 : Int) : Rat) = 16 from rfl, ← h61c, Rat.div_def]
          have hre : (((2 ^ 61 : Nat) : Rat) + 16) * ((2 ^ 61 : Nat) : Rat)⁻¹ =
              ((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹ + 16 * ((2 ^ 61 : Nat) : Rat)⁻¹ := by grind
          rw [hre, Rat.mul_inv_cancel _ h261_ne]
        rwa [hone] at h1
      have hnn : (0 : Rat) ≤ 1 + (16 : Rat) / ((2 ^ 61 : Nat) : Rat) := by grind
      have hsq : (1 + (16 : Rat) / ((2 ^ 61 : Nat) : Rat)) * (1 + (16 : Rat) / ((2 ^ 61 : Nat) : Rat)) ≤
          y_ex * y_ex := by
        have h1 := Rat.mul_le_mul_of_nonneg_left hdiv hnn
        have h2 := Rat.mul_le_mul_of_nonneg_right hdiv (by grind : (0 : Rat) ≤ y_ex)
        exact Rat.le_trans h1 h2
      have hxsq := Rat.mul_le_mul_of_nonneg_right hx_b.1 (by grind : (0 : Rat) ≤ y_ex * y_ex)
      have hpos61 : (0 : Rat) < (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.one_mul]; exact Rat.inv_pos.mpr h261_pos
      have hsq_nn : 0 ≤ (16 : Rat) / ((2 ^ 61 : Nat) : Rat) * ((16 : Rat) / ((2 ^ 61 : Nat) : Rat)) :=
        Rat.mul_nonneg (by grind) (by grind)
      grind
    · grind
  have hp_lo_48 : 2 ^ 60 - 48 < p_i := by
    have : ((2 ^ 60 - 48 : Int) : Rat) < (p_i : Rat) := by
      have h1 : ((2 ^ 60 - 48 : Int) : Rat) < ((2 ^ 60 - 16 : Int) : Rat) - 25 := by
        rw [Rat.intCast_sub, Rat.intCast_sub]; grind
      grind
    exact Rat.intCast_lt_intCast.mp this
  have hp_hi_48 : p_i < 2 ^ 61 + 48 := by
    have : (p_i : Rat) < ((2 ^ 61 + 48 : Int) : Rat) := by
      have h1 : ((2 ^ 61 + 16 : Int) : Rat) + 25 < ((2 ^ 61 + 48 : Int) : Rat) := by
        rw [Rat.intCast_add, Rat.intCast_add]; grind
      grind
    exact Rat.intCast_lt_intCast.mp this
  -- Now prove `((p_i - 48) / 2^61)^2 * x < 1 < ((p_i + 48) / 2^61)^2 * x`, and scale by `2^182`!
  have hlo_rat : (((p_i - 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) *
      (((p_i - 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) * x < 1 := by
    have hle : ((p_i - 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat) ≤ y_ex - (23 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      have hnum : ((p_i - 48 : Int) : Rat) ≤ y_ex * ((2 ^ 61 : Nat) : Rat) - 23 := by
        rw [Rat.intCast_sub]; grind
      have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h261_pos)
      have h1 := Rat.mul_le_mul_of_nonneg_right hnum hinv
      rw [Rat.div_def, Rat.div_def]
      have hre : (y_ex * ((2 ^ 61 : Nat) : Rat) - 23) * ((2 ^ 61 : Nat) : Rat)⁻¹ =
          y_ex * (((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹) - 23 * ((2 ^ 61 : Nat) : Rat)⁻¹ := by grind
      rw [hre, Rat.mul_inv_cancel _ h261_ne, Rat.mul_one] at h1; exact h1
    have hnn : (0 : Rat) ≤ ((p_i - 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      rw [Rat.div_def]
      exact Rat.mul_nonneg (show ((0 : Int) : Rat) ≤ _ from Rat.intCast_le_intCast.mpr (by omega))
        (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos))
    have hsq : (((p_i - 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) *
        (((p_i - 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) ≤
        (y_ex - (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * (y_ex - (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) := by
      have h1 := Rat.mul_le_mul_of_nonneg_left hle hnn
      have h2 := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_trans hnn hle)
      exact Rat.le_trans h1 h2
    have hxmul := Rat.mul_le_mul_of_nonneg_right hsq (by grind : (0 : Rat) ≤ x)
    have h23sq : (23 : Rat) / ((2 ^ 61 : Nat) : Rat) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * x <
        (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      have h1 : (23 : Rat) * 23 * 4 < ((2 ^ 61 : Nat) : Rat) := by
        rw [h61c, show (23 : Rat) * 23 * 4 = ((2116 : Int) : Rat) from by grind]
        exact Rat.intCast_lt_intCast.mpr (by decide)
      have hinv := Rat.inv_pos.mpr h261_pos
      have h2 := Rat.mul_lt_mul_of_pos_right (Rat.mul_lt_mul_of_pos_right h1 hinv) hinv
      have h3 := Rat.mul_le_mul_of_nonneg_left hx_b.2
        (Rat.mul_nonneg (by grind : 0 ≤ (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) (by grind : 0 ≤ (23 : Rat) / ((2 ^ 61 : Nat) : Rat)))
      rw [Rat.div_def] at h3
      rw [Rat.div_def, Rat.div_def, Rat.one_mul]
      have hre : (23 : Rat) * 23 * 4 * ((2 ^ 61 : Nat) : Rat)⁻¹ * ((2 ^ 61 : Nat) : Rat)⁻¹ =
          (23 : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹ * (23 * ((2 ^ 61 : Nat) : Rat)⁻¹) * 4 := by grind
      rw [hre, Rat.mul_inv_cancel _ h261_ne, Rat.one_mul] at h2
      grind
    have hlin : (41 : Rat) / ((2 ^ 61 : Nat) : Rat) ≤ 2 * (x * y_ex) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) := by
      have h1 : (41 : Rat) ≤ 2 * (x * y_ex) * 23 := by grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos))
      rw [Rat.div_def, Rat.div_def]; grind
    have hpos61 : (0 : Rat) < (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      rw [Rat.div_def, Rat.one_mul]; exact Rat.inv_pos.mpr h261_pos
    have hexp : (y_ex - (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * (y_ex - (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * x =
        x * (y_ex * y_ex) - 2 * (x * y_ex) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) +
        (23 : Rat) / ((2 ^ 61 : Nat) : Rat) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * x := by grind
    grind
  have hhi_rat : 1 < (((p_i + 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) *
      (((p_i + 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) * x := by
    have hge : y_ex + (23 : Rat) / ((2 ^ 61 : Nat) : Rat) ≤ ((p_i + 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      have hnum : y_ex * ((2 ^ 61 : Nat) : Rat) + 23 ≤ ((p_i + 48 : Int) : Rat) := by
        rw [Rat.intCast_add]; grind
      have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h261_pos)
      have h1 := Rat.mul_le_mul_of_nonneg_right hnum hinv
      rw [Rat.div_def, Rat.div_def]
      have hre : (y_ex * ((2 ^ 61 : Nat) : Rat) + 23) * ((2 ^ 61 : Nat) : Rat)⁻¹ =
          y_ex * (((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat)⁻¹) + 23 * ((2 ^ 61 : Nat) : Rat)⁻¹ := by grind
      rw [hre, Rat.mul_inv_cancel _ h261_ne, Rat.mul_one] at h1; exact h1
    have hnn : (0 : Rat) ≤ y_ex + (23 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      have : (0 : Rat) < (23 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
        rw [Rat.div_def]; exact Rat.mul_pos (by decide) (Rat.inv_pos.mpr h261_pos)
      grind
    have hsq : (y_ex + (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * (y_ex + (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) ≤
        (((p_i + 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) *
        (((p_i + 48 : Int) : Rat) / ((2 ^ 61 : Nat) : Rat)) := by
      have h1 := Rat.mul_le_mul_of_nonneg_left hge hnn
      have h2 := Rat.mul_le_mul_of_nonneg_right hge (Rat.le_trans hnn hge)
      exact Rat.le_trans h1 h2
    have hxmul := Rat.mul_le_mul_of_nonneg_right hsq (by grind : (0 : Rat) ≤ x)
    have hlin : (41 : Rat) / ((2 ^ 61 : Nat) : Rat) ≤ 2 * (x * y_ex) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) := by
      have h1 : (41 : Rat) ≤ 2 * (x * y_ex) * 23 := by grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos))
      rw [Rat.div_def, Rat.div_def]; grind
    have hsq_nn : 0 ≤ (23 : Rat) / ((2 ^ 61 : Nat) : Rat) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * x := by
      have : (0 : Rat) ≤ (23 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
        rw [Rat.div_def]; exact Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr h261_pos))
      exact Rat.mul_nonneg (Rat.mul_nonneg this this) (by grind)
    have hpos61 : (0 : Rat) < (1 : Rat) / ((2 ^ 61 : Nat) : Rat) := by
      rw [Rat.div_def, Rat.one_mul]; exact Rat.inv_pos.mpr h261_pos
    have hexp : (y_ex + (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * (y_ex + (23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * x =
        x * (y_ex * y_ex) + 2 * (x * y_ex) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) +
        (23 : Rat) / ((2 ^ 61 : Nat) : Rat) * ((23 : Rat) / ((2 ^ 61 : Nat) : Rat)) * x := by grind
    grind
  -- Scale both inequalities by `2^182 = 2^61 * 2^61 * 2^60` to get exact `Int` inequalities!
  have h182_eq : ((2 ^ 182 : Int) : Rat) = ((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat) := by
    rw [← Rat.natCast_mul, ← Rat.natCast_mul, ← Nat.pow_add, ← Nat.pow_add,
        Rat.intCast_pow]; exact (Rat.natCast_pow 2 182).symm
  have h182_pos : (0 : Rat) < ((2 ^ 182 : Int) : Rat) := by
    rw [h182_eq]; exact Rat.mul_pos (Rat.mul_pos h261_pos h261_pos) h260_pos
  have hscale : ∀ z : Int,
      ((z : Rat) / ((2 ^ 61 : Nat) : Rat)) * ((z : Rat) / ((2 ^ 61 : Nat) : Rat)) * x * ((2 ^ 182 : Int) : Rat) =
      ((z * z * X : Int) : Rat) := by
    intro z
    dsimp only [x]; rw [h182_eq, Rat.intCast_mul, Rat.intCast_mul]
    have hre : (z : Rat) / ((2 ^ 61 : Nat) : Rat) * ((z : Rat) / ((2 ^ 61 : Nat) : Rat)) *
        ((X : Rat) / ((2 ^ 60 : Nat) : Rat)) *
        (((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) =
        ((z : Rat) / ((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat)) *
        ((z : Rat) / ((2 ^ 61 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat)) *
        ((X : Rat) / ((2 ^ 60 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat)) := by grind
    rw [hre, Rat.div_mul_cancel h261_ne, Rat.div_mul_cancel h260_ne]
  have hlo_int : (p_i - 48) * (p_i - 48) * X < (2 ^ 182 : Int) := by
    have h := Rat.mul_lt_mul_of_pos_right hlo_rat h182_pos
    rw [hscale, Rat.one_mul] at h; exact Rat.intCast_lt_intCast.mp h
  have hhi_int : (2 ^ 182 : Int) < (p_i + 48) * (p_i + 48) * X := by
    have h := Rat.mul_lt_mul_of_pos_right hhi_rat h182_pos
    rw [hscale, Rat.one_mul] at h; exact Rat.intCast_lt_intCast.mp h
  exact ⟨hp_lo_48, hp_hi_48, hlo_int, hhi_int⟩

private theorem rsqrt_d2_abs_bound (E d : Int) (hE : E.natAbs ≤ 2 ^ 87)
    (hd : let e : Rat := (E : Rat) / ((2 ^ 106 : Nat) : Rat)
          (3 : Rat) / 8 * (e * e) * ((2 ^ 61 : Nat) : Rat) - 16 ≤ (d : Rat) ∧
          (d : Rat) ≤ (3 : Rat) / 8 * (e * e) * ((2 ^ 61 : Nat) : Rat) + 16) :
    d.natAbs ≤ 2 ^ 24 := by
  dsimp only at hd
  have h2106_pos : (0 : Rat) < ((2 ^ 106 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 106)
  have h2106_ne := Rat.ne_of_gt h2106_pos
  have h87 : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 19 : Nat) : Rat) = ((2 ^ 106 : Nat) : Rat) := by
    rw [← Rat.natCast_mul, ← Nat.pow_add]
  have h87c : ((2 ^ 87 : Nat) : Rat) = ((2 ^ 87 : Int) : Rat) := by
    rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 87
  have hlo : -((2 ^ 87 : Nat) : Rat) ≤ (E : Rat) := by
    rw [h87c, ← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr (by omega)
  have hhi : (E : Rat) ≤ ((2 ^ 87 : Nat) : Rat) := by
    rw [h87c]; exact Rat.intCast_le_intCast.mpr (by omega)
  have hinv := Rat.le_of_lt (Rat.inv_pos.mpr h2106_pos)
  have hfrac : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 106 : Nat) : Rat)⁻¹ = (1 : Rat) / ((2 ^ 19 : Nat) : Rat) := by
    have h19ne : ((2 ^ 19 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 19))
    have hmul : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 106 : Nat) : Rat)⁻¹ * ((2 ^ 19 : Nat) : Rat) = 1 := by
      have hre : ((2 ^ 87 : Nat) : Rat) * ((2 ^ 106 : Nat) : Rat)⁻¹ * ((2 ^ 19 : Nat) : Rat) =
          (((2 ^ 87 : Nat) : Rat) * ((2 ^ 19 : Nat) : Rat)) * ((2 ^ 106 : Nat) : Rat)⁻¹ := by grind
      rw [hre, h87, Rat.mul_inv_cancel _ h2106_ne]
    have h := congrArg (· * (((2 ^ 19 : Nat) : Rat))⁻¹) hmul
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h19ne, Rat.mul_one, Rat.one_mul] at h
    rw [Rat.div_def, Rat.one_mul]; exact h
  have he_r : -((1 : Rat) / ((2 ^ 19 : Nat) : Rat)) ≤ (E : Rat) / ((2 ^ 106 : Nat) : Rat) ∧
      (E : Rat) / ((2 ^ 106 : Nat) : Rat) ≤ (1 : Rat) / ((2 ^ 19 : Nat) : Rat) := by
    rw [Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hlo hinv; rw [Rat.neg_mul, hfrac] at h1
    have h2 := Rat.mul_le_mul_of_nonneg_right hhi hinv; rw [hfrac] at h2
    exact ⟨h1, h2⟩
  have he2 := rat_abs_mul_le he_r he_r (rat_div_pow2_nn (by decide) 19) (rat_div_pow2_nn (by decide) 19)
  rw [rat_div_pow2_mul, Rat.one_mul] at he2
  have h23 : (3 : Rat) / 8 * ((1 : Rat) / ((2 ^ 38 : Nat) : Rat)) *
      ((2 ^ 61 : Nat) : Rat) = ((3 * 2 ^ 20 : Int) : Rat) := by
    have h61 : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 38 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat) := by
      rw [← Rat.natCast_mul, ← Nat.pow_add]
    have h38ne : ((2 ^ 38 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 38))
    rw [h61, Rat.div_def (1 : Rat)]
    have hre : (3 : Rat) / 8 * (1 * ((2 ^ 38 : Nat) : Rat)⁻¹) * (((2 ^ 38 : Nat) : Rat) * ((2 ^ 23 : Nat) : Rat)) =
        (3 : Rat) / 8 * ((2 ^ 23 : Nat) : Rat) * (((2 ^ 38 : Nat) : Rat)⁻¹ * ((2 ^ 38 : Nat) : Rat)) := by grind
    have h23_eq : ((2 ^ 23 : Nat) : Rat) = 8 * ((2 ^ 20 : Nat) : Rat) := by
      rw [show (23 : Nat) = 3 + 20 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl
    rw [hre, Rat.inv_mul_cancel _ h38ne, Rat.mul_one, h23_eq, Rat.intCast_mul, Rat.intCast_pow,
        Rat.natCast_pow, show ((2 : Nat) : Rat) = 2 from rfl]
    have h8ne : (8 : Rat) ≠ 0 := by decide
    have hre2 : (3 : Rat) / 8 * (8 * ((2 : Rat) ^ 20)) = ((3 : Rat) / 8 * 8) * ((2 : Rat) ^ 20) := by grind
    rw [hre2, Rat.div_mul_cancel h8ne]; rfl
  have hsc_nn := Rat.le_of_lt (Rat.natCast_pos.mpr (Nat.two_pow_pos 61))
  have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_left he2.1 (by grind : (0 : Rat) ≤ (3 : Rat) / 8)) hsc_nn
  have h2 := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_left he2.2 (by grind : (0 : Rat) ≤ (3 : Rat) / 8)) hsc_nn
  have hlo_i : (((-(2 ^ 24 : Int)) : Int) : Rat) ≤ (d : Rat) := by
    have hle := Rat.intCast_le_intCast.mpr (by decide : -(2 ^ 24 : Int) ≤ -(3 * 2 ^ 20 : Int) - 16)
    rw [Rat.intCast_sub, Rat.intCast_neg] at hle
    grind
  have hhi_i : (d : Rat) ≤ ((2 ^ 24 : Int) : Rat) := by
    have hle := Rat.intCast_le_intCast.mpr (by decide : (3 * 2 ^ 20 : Int) + 16 ≤ (2 ^ 24 : Int))
    rw [Rat.intCast_add] at hle
    grind
  have hlo_i' : -(2 ^ 24 : Int) ≤ d := Rat.intCast_le_intCast.mp hlo_i
  have hhi_i' : d ≤ (2 ^ 24 : Int) := Rat.intCast_le_intCast.mp hhi_i
  omega

/-- Exact accuracy specification of `ufp64RsqrtEstimate` on any input with `2^60 ≤ a.m ≤ 2^61`
and `odd = expOdd a.exp` (covers positive finite values as well as `+0` and `+∞`). -/
theorem ufp64RsqrtEstimate_pos_spec (a : Ufp64) (y0_q23 : Nat) (d2 : Int)
    (hm_lo : 2 ^ 60 ≤ a.m.toInt) (hm_hi : a.m.toInt ≤ 2 ^ 61)
    (hseed : RsqrtSeedValid a.m (expOdd a.exp) y0_q23 d2) :
    let odd := expOdd a.exp
    let r := ufp64RsqrtEstimate a y0_q23 d2
    let X : Int := a.m.toInt * (2 ^ odd : Int)
    r.exp = (Exp.finite (-1)).sub (expHalf a.exp) ∧
    2 ^ 60 - 48 < r.m.toInt ∧ r.m.toInt < 2 ^ 61 + 48 ∧
    (r.m.toInt - 48) * (r.m.toInt - 48) * X < (2 ^ 182 : Int) ∧
    (2 ^ 182 : Int) < (r.m.toInt + 48) * (r.m.toInt + 48) * X := by
  intro odd r X
  have hodd_le : odd ≤ 1 := by
    dsimp only [odd, expOdd]; cases a.exp with
    | finite ea => exact (expHalf_odd_spec ea).2
    | _ => decide
  rcases hseed with ⟨hy_lo, hy_hi, hy2_lt, he_b, hd2_lo, hd2_hi⟩
  -- `mag_hi.msb = false` because `2^60 ≤ a.m ≤ 2^61`!
  have hmag_hi_nat : (hi32 a.m).toNat = (a.m.toInt / 2 ^ 32).toNat := by
    have hhi := hi32_toInt a.m
    have hc := BitVec.toInt_eq_toNat_cond (hi32 a.m); have hl := (hi32 a.m).isLt
    by_cases h : 2 * (hi32 a.m).toNat < 2 ^ 32 <;> simp only [h, ↓reduceIte] at hc <;> omega
  have hmag_msb : (hi32 a.m).msb = false := by
    rw [BitVec.msb_eq_toInt, hi32_toInt]; exact decide_eq_false (by omega)
  have hrexp : r.exp = (Exp.finite (-1)).sub (expHalf a.exp) := by
    dsimp only [r, ufp64RsqrtEstimate]; rw [hmag_msb]; simp only [Bool.false_eq_true, ↓reduceIte]
  -- Evaluate all BitVec intermediates in `ufp64RsqrtEstimate`!
  let y0_b : BitVec 32 := BitVec.ofNat 32 y0_q23
  let y2_q46 : BitVec 64 := mulWideU32 y0_b y0_b
  let y2_q63 : BitVec 64 := y2_q46 <<< (17 + odd)
  let mag_hi : BitVec 32 := hi32 a.m
  let a0 : BitVec 32 := lo32 a.m
  let y2_lo : BitVec 32 := lo32 y2_q63
  let y2_hi : BitVec 32 := hi32 y2_q63
  let mid : BitVec 64 := mulWideU32 mag_hi y2_lo + mulWideU32 a0 y2_hi
  let xy2_q59 : BitVec 64 := (mid >>> 32) + mulWideU32 mag_hi y2_hi
  let e_q59 : BitVec 64 := (1#64 <<< 59) - xy2_q59
  let d_q61 : BitVec 64 := e_q59 + e_q59 + BitVec.ofInt 64 d2
  let y0_q31 : BitVec 32 := BitVec.ofNat 32 (y0_q23 * 256)
  let lo : BitVec 32 := mulHiU32 y0_q31 (lo32 d_q61)
  let p0 : BitVec 64 := (lo + lo).zeroExtend 64
  let p : BitVec 64 := p0 + mulWideU32 y0_q31 ((1#32 <<< 30) + ((hi32 d_q61) <<< 1))
  have hrm_eq : r.m = p := by
    dsimp only [r, ufp64RsqrtEstimate]; rw [hmag_msb]; simp only [Bool.false_eq_true, ↓reduceIte]; rfl
  have hy0_nat : y0_b.toNat = y0_q23 := by
    dsimp only [y0_b]; rw [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
  have hy2_46_nat : y2_q46.toNat = y0_q23 * y0_q23 := by
    dsimp only [y2_q46]; rw [mulWideU32_toNat, hy0_nat]
  have hy2_63_nat : y2_q63.toNat = (y0_q23 * y0_q23) * 2 ^ (17 + odd) := by
    dsimp only [y2_q63]; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, hy2_46_nat]
    exact Nat.mod_eq_of_lt hy2_lt
  -- `X * y0_q23^2 = a.m * y2_q63 / 2^17`, and `0 ≤ a.m * y2_q63 - xy2_q59 * 2^64 < 2^65`!
  have ham_nat : (a.m.toNat : Int) = a.m.toInt := by
    have hc := BitVec.toInt_eq_toNat_cond a.m; have hl := a.m.isLt
    by_cases h : 2 * a.m.toNat < 2 ^ 64 <;> simp only [h, ↓reduceIte] at hc <;> omega
  have hsplit64 : ∀ v : BitVec 64, v.toNat = (hi32 v).toNat * 2 ^ 32 + (lo32 v).toNat := by
    intro v; conv => lhs; rw [← makeI64_split v]
    exact makeI64_toNat (lo32 v) (hi32 v)
  have ham_split : a.m.toNat = mag_hi.toNat * 2 ^ 32 + a0.toNat := hsplit64 a.m
  have hy2_split : y2_q63.toNat = y2_hi.toNat * 2 ^ 32 + y2_lo.toNat := hsplit64 y2_q63
  -- Prove `y2_q63.toNat ≤ 2^63 + 2^46` (from `|2^106 - X*y0^2| ≤ 2^87` and `X ≥ 2^60`), so `y2_hi ≤ 2^31 + 2^14` and `mid < 2^64`!
  have he_b' : (2 ^ 106 - X * (y0_q23 : Int) * (y0_q23 : Int)).natAbs ≤ 2 ^ 87 := he_b
  have hy2_hi_b : y2_hi.toNat ≤ 2 ^ 31 + 2 ^ 14 := by
    have hX_lo : 2 ^ 60 ≤ X := by dsimp only [X]; rcases (show odd = 0 ∨ odd = 1 by omega) with h | h <;> rw [h] <;> omega
    have hprod_le : a.m.toNat * y2_q63.toNat ≤ (2 ^ 106 + 2 ^ 87) * 2 ^ 17 := by
      have h1 : (a.m.toNat : Int) * (y2_q63.toNat : Int) = X * (y0_q23 : Int) * (y0_q23 : Int) * 2 ^ 17 := by
        rw [ham_nat, hy2_63_nat]
        have hpow : (2 ^ (17 + odd) : Nat) = 2 ^ 17 * 2 ^ odd := Nat.pow_add 2 17 odd
        rw [hpow]; simp only [Int.natCast_mul, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl]
        dsimp only [X]
        have hre : ∀ u v w z : Int, u * (v * v * (z * w)) = u * w * v * v * z := by
          intro u v w z
          rw [Int.mul_comm z w, ← Int.mul_assoc (v * v) w z, Int.mul_comm (v * v) w,
              ← Int.mul_assoc u (w * (v * v)) z, ← Int.mul_assoc u w (v * v), ← Int.mul_assoc (u * w) v v]
        exact hre _ _ _ _
      have h2 : X * (y0_q23 : Int) * (y0_q23 : Int) ≤ 2 ^ 106 + 2 ^ 87 := by omega
      have h3 : (a.m.toNat : Int) * (y2_q63.toNat : Int) ≤ ((2 ^ 106 + 2 ^ 87 : Nat) : Int) * 2 ^ 17 := by
        rw [h1]
        have h2' : X * (y0_q23 : Int) * (y0_q23 : Int) ≤ ((2 ^ 106 + 2 ^ 87 : Nat) : Int) := by
          rw [Int.natCast_add, Int.natCast_pow, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl]; exact h2
        exact Int.mul_le_mul_of_nonneg_right h2' (by decide)
      have h3' : ((a.m.toNat * y2_q63.toNat : Nat) : Int) ≤ (((2 ^ 106 + 2 ^ 87) * 2 ^ 17 : Nat) : Int) := by
        rw [Int.natCast_mul, Int.natCast_mul, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl]; exact h3
      exact Int.ofNat_le.mp h3'
    have h60 : 2 ^ 60 * y2_q63.toNat ≤ a.m.toNat * y2_q63.toNat := Nat.mul_le_mul_right _ (by omega)
    have h63 : y2_q63.toNat ≤ 2 ^ 63 + 2 ^ 44 := by
      have hdiv : (2 ^ 106 + 2 ^ 87) * 2 ^ 17 = 2 ^ 60 * (2 ^ 63 + 2 ^ 44) := by decide
      rw [hdiv] at hprod_le
      exact Nat.le_of_mul_le_mul_left (Nat.le_trans h60 hprod_le) (Nat.two_pow_pos 60)
    omega
  have hmid_nat : mid.toNat = mag_hi.toNat * y2_lo.toNat + a0.toNat * y2_hi.toNat := by
    dsimp only [mid]
    rw [BitVec.toNat_add, mulWideU32_toNat, mulWideU32_toNat]
    have h1 : mag_hi.toNat ≤ 2 ^ 29 := by omega
    have h2 : y2_lo.toNat < 2 ^ 32 := y2_lo.isLt
    have h3 : a0.toNat < 2 ^ 32 := a0.isLt
    have hm1 : mag_hi.toNat * y2_lo.toNat < 2 ^ 61 := by
      have h := Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ h1) (Nat.mul_lt_mul_of_pos_left h2 (Nat.two_pow_pos 29))
      rwa [← Nat.pow_add 2 29 32] at h
    have hm2 : a0.toNat * y2_hi.toNat ≤ 2 ^ 32 * (2 ^ 31 + 2 ^ 14) := Nat.mul_le_mul (Nat.le_of_lt h3) hy2_hi_b
    exact Nat.mod_eq_of_lt (by omega)
  have hxy2_nat : xy2_q59.toNat = mid.toNat / 2 ^ 32 + mag_hi.toNat * y2_hi.toNat := by
    dsimp only [xy2_q59]
    rw [BitVec.toNat_add, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, mulWideU32_toNat]
    have h1 : mid.toNat / 2 ^ 32 < 2 ^ 32 := by have := mid.isLt; omega
    have h2 : mag_hi.toNat ≤ 2 ^ 29 := by omega
    have h3 : mag_hi.toNat * y2_hi.toNat ≤ 2 ^ 29 * (2 ^ 31 + 2 ^ 14) := Nat.mul_le_mul h2 hy2_hi_b
    exact Nat.mod_eq_of_lt (by omega)
  -- Exact bounds `0 ≤ X*y0^2 - xy2_q59*2^47 < 2^48`!
  have hxy2_bounds : 0 ≤ X * (y0_q23 : Int) * (y0_q23 : Int) - (xy2_q59.toNat : Int) * 2 ^ 47 ∧
      X * (y0_q23 : Int) * (y0_q23 : Int) - (xy2_q59.toNat : Int) * 2 ^ 47 < 2 ^ 48 := by
    have hprod_nat : a.m.toNat * y2_q63.toNat =
        xy2_q59.toNat * 2 ^ 64 + (mid.toNat % 2 ^ 32) * 2 ^ 32 + a0.toNat * y2_lo.toNat := by
      have hexp : (mag_hi.toNat * 2 ^ 32 + a0.toNat) * (y2_hi.toNat * 2 ^ 32 + y2_lo.toNat) =
          (mag_hi.toNat * y2_hi.toNat) * 2 ^ 64 +
          (mag_hi.toNat * y2_lo.toNat + a0.toNat * y2_hi.toNat) * 2 ^ 32 +
          a0.toNat * y2_lo.toNat := by
        have hre : ∀ a1 a0 b1 b0 B : Nat,
            (a1 * B + a0) * (b1 * B + b0) = (a1 * b1) * (B * B) + (a1 * b0 + a0 * b1) * B + a0 * b0 := by
          intro a1 a0 b1 b0 B
          rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.add_mul]
          have t1 : a1 * B * (b1 * B) = a1 * b1 * (B * B) := by
            rw [Nat.mul_assoc a1 B, Nat.mul_comm B (b1 * B), Nat.mul_assoc b1 B B, ← Nat.mul_assoc a1 b1]
          have t2 : a1 * B * b0 = a1 * b0 * B := by rw [Nat.mul_assoc, Nat.mul_comm B b0, ← Nat.mul_assoc]
          have t3 : a0 * (b1 * B) = a0 * b1 * B := by rw [← Nat.mul_assoc]
          rw [t1, t2, t3]; omega
        have h64 : 2 ^ 32 * 2 ^ 32 = 2 ^ 64 := (Nat.pow_add 2 32 32).symm
        rw [← h64]; exact hre _ _ _ _ _
      rw [ham_split, hy2_split, hexp, ← hmid_nat, hxy2_nat]
      have hdm : (mid.toNat / 2 ^ 32) * 2 ^ 32 + mid.toNat % 2 ^ 32 = mid.toNat := by omega
      have h64 : 2 ^ 32 * 2 ^ 32 = 2 ^ 64 := (Nat.pow_add 2 32 32).symm
      have hre2 : ∀ mh yh mq mr B al yl : Nat,
          (mh * yh) * (B * B) + (mq * B + mr) * B + al * yl =
          (mq + mh * yh) * (B * B) + mr * B + al * yl := by
        intro mh yh mq mr B al yl
        rw [Nat.add_mul, Nat.add_mul, Nat.mul_assoc mq B B]; omega
      have h := hre2 mag_hi.toNat y2_hi.toNat (mid.toNat / 2 ^ 32) (mid.toNat % 2 ^ 32) (2 ^ 32) a0.toNat y2_lo.toNat
      rw [hdm, h64] at h; exact h
    have hrem_lt : (mid.toNat % 2 ^ 32) * 2 ^ 32 + a0.toNat * y2_lo.toNat < 2 ^ 65 := by
      have h1 : mid.toNat % 2 ^ 32 < 2 ^ 32 := Nat.mod_lt _ (Nat.two_pow_pos 32)
      have h2 : a0.toNat < 2 ^ 32 := a0.isLt
      have h3 : y2_lo.toNat < 2 ^ 32 := y2_lo.isLt
      have h4 : a0.toNat * y2_lo.toNat < 2 ^ 64 := by
        have hlt := Nat.mul_lt_mul_of_lt_of_le h2 (Nat.le_of_lt h3) (Nat.two_pow_pos 32)
        have h64 : 2 ^ 32 * 2 ^ 32 = 2 ^ 64 := (Nat.pow_add 2 32 32).symm
        exact h64 ▸ hlt
      have h5 : (mid.toNat % 2 ^ 32) * 2 ^ 32 < 2 ^ 64 := by
        have hlt := Nat.mul_lt_mul_of_pos_right h1 (Nat.two_pow_pos 32)
        have h64 : 2 ^ 32 * 2 ^ 32 = 2 ^ 64 := (Nat.pow_add 2 32 32).symm
        exact h64 ▸ hlt
      exact Nat.lt_of_lt_of_le (Nat.add_lt_add h5 h4) (by decide)
    have h17 : (a.m.toNat : Int) * (y2_q63.toNat : Int) = X * (y0_q23 : Int) * (y0_q23 : Int) * 2 ^ 17 := by
      rw [ham_nat, hy2_63_nat]
      have hpow : (2 ^ (17 + odd) : Nat) = 2 ^ 17 * 2 ^ odd := Nat.pow_add 2 17 odd
      rw [hpow]; simp only [Int.natCast_mul, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl]
      dsimp only [X]
      have hre : ∀ u v w z : Int, u * (v * v * (z * w)) = u * w * v * v * z := by
        intro u v w z
        rw [Int.mul_comm z w, ← Int.mul_assoc (v * v) w z, Int.mul_comm (v * v) w,
            ← Int.mul_assoc u (w * (v * v)) z, ← Int.mul_assoc u w (v * v), ← Int.mul_assoc (u * w) v v]
      exact hre _ _ _ _
    have hprod_i : (a.m.toNat : Int) * (y2_q63.toNat : Int) - (xy2_q59.toNat : Int) * 2 ^ 64 =
        (((mid.toNat % 2 ^ 32) * 2 ^ 32 + a0.toNat * y2_lo.toNat : Nat) : Int) := by
      have h0 : a.m.toNat * y2_q63.toNat =
          xy2_q59.toNat * 2 ^ 64 + ((mid.toNat % 2 ^ 32) * 2 ^ 32 + a0.toNat * y2_lo.toNat) := by
        rw [hprod_nat, Nat.add_assoc]
      have h := congrArg (fun n : Nat => (n : Int)) h0
      rw [Int.natCast_mul, Int.natCast_add, Int.natCast_mul, Int.natCast_pow,
          show ((2 : Nat) : Int) = 2 from rfl] at h
      rw [h, Int.add_comm ((xy2_q59.toNat : Int) * 2 ^ 64), Int.add_sub_cancel]
    have hfac : (a.m.toNat : Int) * (y2_q63.toNat : Int) - (xy2_q59.toNat : Int) * 2 ^ 64 =
        (X * (y0_q23 : Int) * (y0_q23 : Int) - (xy2_q59.toNat : Int) * 2 ^ 47) * 2 ^ 17 := by
      rw [h17]
      have h64 : (2 ^ 64 : Int) = 2 ^ 47 * 2 ^ 17 := by decide
      rw [h64, Int.sub_mul, ← Int.mul_assoc (xy2_q59.toNat : Int)]
    rw [hfac] at hprod_i
    have hlt65 : (((mid.toNat % 2 ^ 32) * 2 ^ 32 + a0.toNat * y2_lo.toNat : Nat) : Int) < 2 ^ 48 * 2 ^ 17 := by
      have h := Int.ofNat_lt.mpr hrem_lt
      rw [Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl,
          show (2 ^ 65 : Int) = 2 ^ 48 * 2 ^ 17 from by decide] at h
      exact h
    have hdiv17 : ∀ d r : Int, d * 2 ^ 17 = r → 0 ≤ r → r < 2 ^ 48 * 2 ^ 17 → 0 ≤ d ∧ d < 2 ^ 48 := by omega
    exact hdiv17 _ _ hprod_i (Int.natCast_nonneg _) hlt65
  have hxy2_aux : (2 ^ 59 - (xy2_q59.toNat : Int)).natAbs ≤ 2 ^ 40 + 2 ∧
      2 * (xy2_q59.toNat : Int) < 2 ^ 64 := by
    have h : ∀ e xy : Int, (2 ^ 106 - e).natAbs ≤ 2 ^ 87 →
        0 ≤ e - xy * 2 ^ 47 → e - xy * 2 ^ 47 < 2 ^ 48 →
        (2 ^ 59 - xy).natAbs ≤ 2 ^ 40 + 2 ∧ 2 * xy < 2 ^ 64 := by omega
    exact h _ _ he_b' hxy2_bounds.1 hxy2_bounds.2
  have hxy2_int : xy2_q59.toInt = (xy2_q59.toNat : Int) := by
    have hc := BitVec.toInt_eq_toNat_cond xy2_q59
    have hlt : 2 * xy2_q59.toNat < 2 ^ 64 := Int.ofNat_lt.mp (by
      rw [Int.natCast_mul, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl]; exact hxy2_aux.2)
    simp only [hlt, ↓reduceIte] at hc; exact hc
  have h1_59 : (1#64 <<< 59).toInt = 2 ^ 59 := by decide
  have heq59_int : e_q59.toInt = 2 ^ 59 - (xy2_q59.toNat : Int) := by
    dsimp only [e_q59]
    have hsub_b : ∀ x : Int, (2 ^ 59 - x).natAbs ≤ 2 ^ 40 + 2 →
        -(2 ^ 63 : Int) ≤ 2 ^ 59 - x ∧ 2 ^ 59 - x < (2 ^ 63 : Int) := by omega
    have hb := hsub_b (xy2_q59.toNat : Int) hxy2_aux.1
    exact (bv64_sub_toInt (by rw [h1_59, hxy2_int]; exact hb.1) (by rw [h1_59, hxy2_int]; exact hb.2)).trans
      (by rw [h1_59, hxy2_int])
  have heq59_b : e_q59.toInt.natAbs ≤ 2 ^ 40 + 2 := by rw [heq59_int]; exact hxy2_aux.1
  -- Bound `|d2| ≤ 2^24`!
  have hd2_abs : d2.natAbs ≤ 2 ^ 24 := rsqrt_d2_abs_bound _ _ he_b ⟨hd2_lo, hd2_hi⟩
  have hd2_bv : (BitVec.ofInt 64 d2).toInt = d2 := by
    rw [BitVec.toInt_ofInt]; exact Int.bmod_eq_of_le (by omega) (by omega)
  have hd_int : d_q61.toInt = 2 * (2 ^ 59 - (xy2_q59.toNat : Int)) + d2 := by
    dsimp only [d_q61]
    have h2eb : ∀ e : Int, e.natAbs ≤ 2 ^ 40 + 2 →
        -(2 ^ 63 : Int) ≤ e + e ∧ e + e < (2 ^ 63 : Int) := by omega
    have h2e : (e_q59 + e_q59).toInt = e_q59.toInt + e_q59.toInt :=
      bv64_add_toInt (h2eb _ heq59_b).1 (h2eb _ heq59_b).2
    have haddb : ∀ e d : Int, e.natAbs ≤ 2 ^ 40 + 2 → d.natAbs ≤ 2 ^ 24 →
        -(2 ^ 63 : Int) ≤ (e + e) + d ∧ (e + e) + d < (2 ^ 63 : Int) := by omega
    have hb := haddb e_q59.toInt d2 heq59_b hd2_abs
    have hadd := bv64_add_toInt (x := e_q59 + e_q59) (y := BitVec.ofInt 64 d2)
      (by rw [h2e, hd2_bv]; exact hb.1) (by rw [h2e, hd2_bv]; exact hb.2)
    rw [hadd, h2e, hd2_bv, heq59_int]
    have h2 : ∀ z : Int, z + z = 2 * z := by omega
    rw [h2]
  have hd_b : d_q61.toInt.natAbs ≤ 2 ^ 42 := by
    rw [hd_int]
    have h : ∀ e d : Int, e.natAbs ≤ 2 ^ 40 + 2 → d.natAbs ≤ 2 ^ 24 → (2 * e + d).natAbs ≤ 2 ^ 42 := by omega
    exact h _ _ hxy2_aux.1 hd2_abs
  -- Evaluate `p = (lo + lo) + y0_q31 * (2^30 + 2 * hi32(d_q61))`!
  have hy31_nat : y0_q31.toNat = y0_q23 * 256 := by
    dsimp only [y0_q31]; rw [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
  have hlo_nat : lo.toNat = ((y0_q23 * 256) * (lo32 d_q61).toNat) / 2 ^ 32 := by
    dsimp only [lo]; rw [mulHiU32_toNat, hy31_nat]
  have hlo_lt31 : lo.toNat < 2 ^ 31 := by
    rw [hlo_nat]
    have h1 : y0_q23 * 256 ≤ 2 ^ 31 := by omega
    have h2 : (lo32 d_q61).toNat < 2 ^ 32 := (lo32 d_q61).isLt
    have h3 : (y0_q23 * 256) * (lo32 d_q61).toNat < 2 ^ 31 * 2 ^ 32 :=
      Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ h1) (Nat.mul_lt_mul_of_pos_left h2 (Nat.two_pow_pos 31))
    exact Nat.div_lt_of_lt_mul (by rw [Nat.mul_comm (2 ^ 32)]; exact h3)
  have hp0_nat : p0.toNat = 2 * lo.toNat := by
    dsimp only [p0]; rw [zext32to64_toNat, BitVec.toNat_add, ← Nat.two_mul]
    exact Nat.mod_eq_of_lt (Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hlo_lt31 (by decide)) (by decide))
  have hhi_d : (hi32 d_q61).toInt = d_q61.toInt / 2 ^ 32 := hi32_toInt d_q61
  have hhi_d_b : (hi32 d_q61).toInt.natAbs ≤ 2 ^ 10 := by
    rw [hhi_d]
    have h : ∀ z : Int, z.natAbs ≤ 2 ^ 42 → (z / 2 ^ 32).natAbs ≤ 2 ^ 10 := by omega
    exact h _ hd_b
  have hfac_nat : ((1#32 <<< 30) + ((hi32 d_q61) <<< 1)).toNat = (2 ^ 30 + (hi32 d_q61).toInt * 2).toNat := by
    have hshl_b : ∀ z : Int, z.natAbs ≤ 2 ^ 10 → -(2 ^ 31 : Int) ≤ z * 2 ^ 1 ∧ z * 2 ^ 1 < (2 ^ 31 : Int) := by omega
    have hshl : ((hi32 d_q61) <<< 1).toInt = (hi32 d_q61).toInt * 2 :=
      (bv32_shl_toInt (n := 1) (hshl_b _ hhi_d_b).1 (hshl_b _ hhi_d_b).2).trans (by rfl)
    have h1_30 : (1#32 <<< 30).toInt = 2 ^ 30 := by decide
    have hadd_b : ∀ z : Int, z.natAbs ≤ 2 ^ 10 →
        -(2 ^ 31 : Int) ≤ 2 ^ 30 + z * 2 ∧ 2 ^ 30 + z * 2 < (2 ^ 31 : Int) := by omega
    have hb := hadd_b _ hhi_d_b
    have hadd_i : ((1#32 <<< 30) + ((hi32 d_q61) <<< 1)).toInt = 2 ^ 30 + (hi32 d_q61).toInt * 2 :=
      (bv32_add_toInt (by rw [h1_30, hshl]; exact hb.1) (by rw [h1_30, hshl]; exact hb.2)).trans (by rw [h1_30, hshl])
    have hnonneg : ∀ z : Int, z.natAbs ≤ 2 ^ 10 → 0 ≤ 2 ^ 30 + z * 2 := by omega
    have hc := BitVec.toInt_eq_toNat_cond ((1#32 <<< 30) + ((hi32 d_q61) <<< 1))
    have hl := ((1#32 <<< 30) + ((hi32 d_q61) <<< 1)).isLt
    have hnn := hnonneg _ hhi_d_b
    have htoNat : ∀ (n : Nat) (z : Int), n < 2 ^ 32 → 0 ≤ z →
        (if 2 * n < 2 ^ 32 then (n : Int) else (n : Int) - 2 ^ 32) = z → n = z.toNat := by omega
    exact htoNat _ _ hl hnn (hc.symm.trans hadd_i)
  have hp_lt63 : 2 * lo.toNat + (y0_q23 * 256) * (2 ^ 30 + (hi32 d_q61).toInt * 2).toNat < 2 ^ 63 := by
    have h1 : y0_q23 * 256 ≤ 2 ^ 31 := by omega
    have h2 : (2 ^ 30 + (hi32 d_q61).toInt * 2).toNat ≤ 2 ^ 30 + 2 ^ 11 := by
      have h : ∀ z : Int, z.natAbs ≤ 2 ^ 10 → (2 ^ 30 + z * 2).toNat ≤ 2 ^ 30 + 2 ^ 11 := by omega
      exact h _ hhi_d_b
    have h3 : (y0_q23 * 256) * (2 ^ 30 + (hi32 d_q61).toInt * 2).toNat ≤ 2 ^ 31 * (2 ^ 30 + 2 ^ 11) :=
      Nat.mul_le_mul h1 h2
    have h4 : 2 * lo.toNat < 2 ^ 32 := Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hlo_lt31 (by decide)) (by decide)
    exact Nat.lt_of_lt_of_le (Nat.add_lt_add_of_lt_of_le h4 h3) (by decide)
  have hp_nat : p.toNat = 2 * lo.toNat + (y0_q23 * 256) * (2 ^ 30 + (hi32 d_q61).toInt * 2).toNat := by
    dsimp only [p]; rw [BitVec.toNat_add, hp0_nat, mulWideU32_toNat, hy31_nat, hfac_nat]
    exact Nat.mod_eq_of_lt (Nat.lt_trans hp_lt63 (by decide))
  have hp_int : p.toInt = (p.toNat : Int) := by
    have hc := BitVec.toInt_eq_toNat_cond p
    have hlt : 2 * p.toNat < 2 ^ 64 := by rw [hp_nat]; exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hp_lt63 (by decide)) (by decide)
    simp only [hlt, ↓reduceIte] at hc; exact hc
  -- Prove `-2 ≤ p.toInt - (y0_q23 * 2^38 + (y0_q23 * d_q61.toInt) / 2^23) ≤ 2`!
  have hp_approx : -2 ≤ p.toInt - ((y0_q23 : Int) * 2 ^ 38 + ((y0_q23 : Int) * d_q61.toInt) / 2 ^ 23) ∧
      p.toInt - ((y0_q23 : Int) * 2 ^ 38 + ((y0_q23 : Int) * d_q61.toInt) / 2 ^ 23) ≤ 2 := by
    have hd_mod : ((lo32 d_q61).toNat : Int) = d_q61.toInt % 2 ^ 32 := by
      rw [lo32_toNat]; exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))
    have hlo_i : (lo.toNat : Int) = ((y0_q23 : Int) * (d_q61.toInt % 2 ^ 32)) / 2 ^ 24 := by
      rw [hlo_nat]
      have h1 : (((y0_q23 * 256) * (lo32 d_q61).toNat) / 2 ^ 32 : Nat) =
          (((y0_q23 : Int) * 256 * ((lo32 d_q61).toNat : Int)) / (2 ^ 32 : Int)) := by
        rw [Int.natCast_ediv, Int.natCast_mul, Int.natCast_mul, Int.natCast_pow,
            show ((2 : Nat) : Int) = 2 from rfl, show ((256 : Nat) : Int) = 256 from rfl]
      rw [h1, hd_mod]
      have hrew : (y0_q23 : Int) * 256 * (d_q61.toInt % 2 ^ 32) = 256 * ((y0_q23 : Int) * (d_q61.toInt % 2 ^ 32)) := by
        rw [Int.mul_comm (y0_q23 : Int) 256, Int.mul_assoc]
      have h32 : (2 ^ 32 : Int) = 256 * 2 ^ 24 := by decide
      rw [hrew, h32, Int.mul_ediv_mul_of_pos _ _ (by decide : (0 : Int) < 256)]
    have hp_i_exp : p.toInt = 2 * (lo.toNat : Int) + (y0_q23 : Int) * 2 ^ 38 +
        (y0_q23 : Int) * (d_q61.toInt / 2 ^ 32) * 512 := by
      rw [hp_int, hp_nat]
      have hfac_i : (((2 ^ 30 + (hi32 d_q61).toInt * 2).toNat : Nat) : Int) = 2 ^ 30 + (d_q61.toInt / 2 ^ 32) * 2 := by
        have hnn : 0 ≤ 2 ^ 30 + (hi32 d_q61).toInt * 2 := by
          have h : ∀ z : Int, z.natAbs ≤ 2 ^ 10 → 0 ≤ 2 ^ 30 + z * 2 := by omega
          exact h _ hhi_d_b
        rw [Int.toNat_of_nonneg hnn, hhi_d]
      simp only [Int.natCast_add, Int.natCast_mul, hfac_i,
        show ((2 : Nat) : Int) = 2 from rfl, show ((256 : Nat) : Int) = 256 from rfl]
      have hre : ∀ l y q : Int, 2 * l + y * 256 * (2 ^ 30 + q * 2) = 2 * l + y * 2 ^ 38 + y * q * 512 := by
        intro l y q
        rw [Int.mul_add, Int.mul_assoc, show (256 : Int) * 2 ^ 30 = 2 ^ 38 from by decide,
            Int.mul_assoc, Int.mul_assoc, Int.mul_comm (256 : Int), Int.mul_assoc,
            show (2 : Int) * 256 = 512 from rfl, ← Int.mul_assoc, ← Int.add_assoc]
      exact hre _ _ _
    have hdm := Int.mul_ediv_add_emod d_q61.toInt (2 ^ 32 : Int)
    have hsplit_div : ((y0_q23 : Int) * d_q61.toInt) / 2 ^ 23 =
        (y0_q23 : Int) * (d_q61.toInt / 2 ^ 32) * 512 + ((y0_q23 : Int) * (d_q61.toInt % 2 ^ 32)) / 2 ^ 23 := by
      have h1 : (y0_q23 : Int) * d_q61.toInt =
          (2 ^ 23 : Int) * ((y0_q23 : Int) * (d_q61.toInt / 2 ^ 32) * 512) +
          (y0_q23 : Int) * (d_q61.toInt % 2 ^ 32) := by
        have h32 : (2 ^ 23 : Int) * 512 = 2 ^ 32 := by decide
        have hmul : ∀ y q rm : Int, y * (2 ^ 32 * q + rm) = 2 ^ 23 * (y * q * 512) + y * rm := by
          intro y q rm
          rw [Int.mul_add, ← h32, Int.mul_assoc (2 ^ 23) 512 q, ← Int.mul_assoc y (2 ^ 23),
              Int.mul_comm y (2 ^ 23), Int.mul_assoc (2 ^ 23) y, Int.mul_comm 512 q,
              ← Int.mul_assoc y q 512]
        have h := hmul (y0_q23 : Int) (d_q61.toInt / 2 ^ 32) (d_q61.toInt % 2 ^ 32)
        rw [hdm] at h; exact h
      rw [h1, Int.mul_add_ediv_left _ _ (by decide : (2 ^ 23 : Int) ≠ 0)]
    rw [hp_i_exp, hsplit_div, hlo_i]
    have h2div : ∀ z : Int, -1 ≤ 2 * (z / 2 ^ 24) - z / 2 ^ 23 ∧ 2 * (z / 2 ^ 24) - z / 2 ^ 23 ≤ 0 := by
      intro z; omega
    have hlin : ∀ a b c d : Int, -1 ≤ a - b ∧ a - b ≤ 0 →
        -2 ≤ a + c + d - (c + (d + b)) ∧ a + c + d - (c + (d + b)) ≤ 2 := by omega
    exact hlin _ _ _ _ (h2div ((y0_q23 : Int) * (d_q61.toInt % 2 ^ 32)))
  rw [hd_int] at hp_approx
  have hX_b : 2 ^ 60 ≤ X ∧ X ≤ 2 ^ 62 := by
    dsimp only [X]; rcases (show odd = 0 ∨ odd = 1 by omega) with h | h <;> rw [h] <;> omega
  have hres := rsqrt_estimate_arith X (y0_q23 : Int) (xy2_q59.toNat : Int) d2 p.toInt
    hX_b.1 hX_b.2 (by omega) (by omega) he_b hxy2_bounds.1 hxy2_bounds.2 ⟨hd2_lo, hd2_hi⟩
    hp_approx.1 hp_approx.2
  rw [hrexp, hrm_eq]
  exact ⟨rfl, hres.1, hres.2.1, hres.2.2.1, hres.2.2.2⟩

/-- Bit-level identity for nearest rounding `r = (m + 0x80) &&& ~~~0xFF`. -/
private theorem round_add128_spec (m : BitVec 64)
    (hlo : 2 ^ 60 - 48 < m.toInt) (hhi : m.toInt < 2 ^ 61 + 48) :
    let rm := (m + 0x80#64) &&& ~~~0xFF#64
    2 ^ 60 ≤ rm.toInt ∧ rm.toInt ≤ 2 ^ 61 ∧
    (rm &&& 0xFF#64) = 0#64 ∧
    m.toInt - 128 ≤ rm.toInt ∧ rm.toInt ≤ m.toInt + 128 := by
  intro rm
  have h128 : (0x80#64).toInt = 128 := by decide
  have hadd : (m + 0x80#64).toInt = m.toInt + 128 :=
    (bv64_add_toInt (by rw [h128]; omega) (by rw [h128]; omega)).trans (by rw [h128])
  have hmid := mid_bitvec_spec (m + 0x80#64) (by omega) (by omega)
  have hrm_eq : rm = ((m + 0x80#64 &&& ~~~0xFF#64) ||| 0x80#64) &&& ~~~0xFF#64 := by
    dsimp only [rm]; bv_decide
  rw [hrm_eq]
  have hrm_i : (((m + 0x80#64 &&& ~~~0xFF#64) ||| 0x80#64) &&& ~~~0xFF#64).toInt =
      ((m.toInt + 128) / 256) * 256 := by
    rw [hmid.2.2.1, hmid.1, hadd]; omega
  exact ⟨by omega, by omega, hmid.2.2.2.1, by omega, by omega⟩

/-- **`ufp64_rsqrt` preserves `Valid`** for every valid input (positive/negative finite, `±0`, `±∞`, `NaN`). -/
theorem ufp64Rsqrt_valid (a : Ufp64) (y0_q23 : Nat) (d2 : Int)
    (ha : a.Valid)
    (hseed : a.exp ≠ .nan → 0 < a.m.toInt → RsqrtSeedValid a.m (expOdd a.exp) y0_q23 d2) :
    (ufp64Rsqrt a y0_q23 d2).Valid := by
  by_cases hnan : a.exp = .nan
  · have hrexp : (ufp64Rsqrt a y0_q23 d2).exp = .nan := by
      unfold ufp64Rsqrt ufp64RsqrtEstimate expHalf Exp.sub Exp.gtNegInf
      dsimp only; rw [hnan]; dsimp only
      split
      · split <;> rfl
      · rfl
    unfold Ufp64.Valid; rw [hrexp]; trivial
  · by_cases hneg : a.m.toInt < 0
    · have hmsb : (hi32 a.m).msb = true := by
        rw [BitVec.msb_eq_toInt, hi32_toInt]; exact decide_eq_true (by omega)
      have hlow : (a.m &&& 0xFF#64) = 0#64 := by
        unfold Ufp64.Valid at ha
        cases hae : a.exp with
        | nan => exact absurd hae hnan
        | negInf => rw [hae] at ha; exact ha.2.2
        | posInf => rw [hae] at ha; exact ha.2.2
        | finite _ => rw [hae] at ha; exact ha.2.2.1
      have hrm_id : (a.m + 0x80#64) &&& ~~~0xFF#64 = a.m := by
        have h : ∀ v : BitVec 64, (v &&& 0xFF#64) = 0#64 → (v + 0x80#64) &&& ~~~0xFF#64 = v := by bv_decide
        exact h a.m hlow
      cases hae : a.exp with
      | nan => exact absurd hae hnan
      | negInf =>
        have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v
        have hr : ufp64Rsqrt a y0_q23 d2 = ⟨a.m, .posInf⟩ := by
          unfold ufp64Rsqrt ufp64RsqrtEstimate expHalf Exp.sub Exp.gtNegInf
          dsimp only; rw [hae, hmsb]; simp only [↓reduceIte, Bool.false_eq_true, hrm_id]
        rw [hr]; unfold Ufp64.Valid; exact ha_v
      | posInf =>
        have hrexp : (ufp64Rsqrt a y0_q23 d2).exp = .nan := by
          unfold ufp64Rsqrt ufp64RsqrtEstimate Exp.gtNegInf
          dsimp only; rw [hae, hmsb]; rfl
        unfold Ufp64.Valid; rw [hrexp]; trivial
      | finite ea =>
        have hrexp : (ufp64Rsqrt a y0_q23 d2).exp = .nan := by
          unfold ufp64Rsqrt ufp64RsqrtEstimate Exp.gtNegInf
          dsimp only; rw [hae, hmsb]; rfl
        unfold Ufp64.Valid; rw [hrexp]; trivial
    · have ha_b : 2 ^ 60 ≤ a.m.toInt ∧ a.m.toInt ≤ 2 ^ 61 := by
        unfold Ufp64.Valid at ha
        cases hae : a.exp with
        | nan => exact absurd hae hnan
        | negInf => rw [hae] at ha; omega
        | posInf => rw [hae] at ha; omega
        | finite _ => rw [hae] at ha; omega
      have ha_pos : 0 < a.m.toInt := by omega
      have hest := ufp64RsqrtEstimate_pos_spec a y0_q23 d2 ha_b.1 ha_b.2 (hseed hnan ha_pos)
      dsimp only at hest
      generalize hr_est : ufp64RsqrtEstimate a y0_q23 d2 = r_est at hest
      have hrnd := round_add128_spec r_est.m hest.2.1 hest.2.2.1
      dsimp only at hrnd
      unfold Ufp64.Valid ufp64Rsqrt
      dsimp only
      rw [hr_est, hest.1]
      cases hae : a.exp with
      | nan => exact absurd hae hnan
      | negInf =>
        simp only [expHalf, Exp.sub]
        exact ⟨by omega, by omega, hrnd.2.2.1⟩
      | posInf =>
        simp only [expHalf, Exp.sub]
        exact ⟨by omega, by omega, hrnd.2.2.1⟩
      | finite ea =>
        have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
        simp only [expHalf, Exp.sub]
        have hea_lo : -1075 ≤ ea := ha_v.2.2.2.1
        have hea_hi : ea ≤ 1023 := ha_v.2.2.2.2.1
        exact ⟨by omega, by omega, hrnd.2.2.1, by omega, by omega, fun h => by omega, fun h => by omega⟩

/-- **`ufp64_rsqrt` is accurate to strictly `< 1 ULP`** (in fact `< 176 / 256 = 0.6875 ULP`)
on every positive finite input: if `r = ufp64Rsqrt a y0 d2` has binary64 value `v` and ULP
`u = 2^(e_r - 52)`, then `v - u > 0` and `(v - u)^2 * x < 1 < (v + u)^2 * x`! -/
theorem ufp64Rsqrt_1ulp (a : Ufp64) (ea : Int) (y0_q23 : Nat) (d2 : Int)
    (ha : a.Valid) (hae : a.exp = .finite ea) (ha_pos : 0 < a.m.toInt)
    (hseed : RsqrtSeedValid a.m (expOdd a.exp) y0_q23 d2) :
    let r := ufp64Rsqrt a y0_q23 d2
    let x := (decode (f := Format.binary64) (ufp64ToDouble a)).rat
    let v := (decode (f := Format.binary64) (ufp64ToDouble r)).rat
    let er : Int := -1 - ea / 2
    let ulp : Rat := (2 : Rat) ^ (er - 52)
    r.exp = .finite er ∧
    0 < v - ulp ∧
    (v - ulp) * (v - ulp) * x < 1 ∧
    1 < (v + ulp) * (v + ulp) * x := by
  intro r x v er ulp
  have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
  have hest := ufp64RsqrtEstimate_pos_spec a y0_q23 d2 (by omega) (by omega) hseed
  dsimp only at hest
  generalize hr_est : ufp64RsqrtEstimate a y0_q23 d2 = r_est at hest
  have hrnd := round_add128_spec r_est.m hest.2.1 hest.2.2.1
  dsimp only at hrnd
  have hrexp : r.exp = .finite er := by
    dsimp only [r, ufp64Rsqrt]; rw [hr_est, hest.1, hae]; rfl
  have hrm_eq : r.m = (r_est.m + 0x80#64) &&& ~~~0xFF#64 := by
    dsimp only [r, ufp64Rsqrt]; rw [hr_est]
  have hr_valid : r.Valid := by
    unfold Ufp64.Valid; rw [hrexp, hrm_eq]
    exact ⟨by omega, by omega, hrnd.2.2.1, by omega, by omega, fun h => by omega, fun h => by omega⟩
  refine ⟨hrexp, ?_⟩
  have hx_eq : x = (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) := ufp64ToDouble_rat ha hae
  have hv_eq : v = (r.m.toInt : Rat) * (2 : Rat) ^ (er - 60) := ufp64ToDouble_rat hr_valid hrexp
  have hulp_eq : ulp = (256 : Rat) * (2 : Rat) ^ (er - 60) := by
    dsimp only [ulp]
    have h8 : (256 : Rat) = (2 : Rat) ^ (8 : Int) := by decide
    rw [h8, ← RoundInterval.zpow_add' (by decide)]; congr 1; omega
  have h2pow_pos : ∀ k : Int, (0 : Rat) < (2 : Rat) ^ k := fun k => RoundInterval.zpow_pos' (by decide) k
  have hsub_pos : 0 < v - ulp := by
    rw [hv_eq, hulp_eq]
    have h1 : (0 : Rat) < (r.m.toInt : Rat) - 256 := by
      have := Rat.intCast_lt_intCast.mpr (show (256 : Int) < r.m.toInt by rw [hrm_eq]; omega)
      grind
    have h2 : (r.m.toInt : Rat) * (2 : Rat) ^ (er - 60) - 256 * (2 : Rat) ^ (er - 60) =
        ((r.m.toInt : Rat) - 256) * (2 : Rat) ^ (er - 60) := by grind
    rw [h2]; exact Rat.mul_pos h1 (h2pow_pos _)
  -- Since `|r.m - p| ≤ 128`, `r.m - 256 ≤ p - 128 < p - 48` and `p + 48 < p + 128 ≤ r.m + 256`!
  let p_i : Int := r_est.m.toInt
  let odd : Nat := expOdd a.exp
  have hodd_eq : odd = (ea % 2).toNat := by dsimp only [odd, expOdd]; rw [hae]
  let X : Int := a.m.toInt * (2 ^ odd : Int)
  have hlo_int : (r.m.toInt - 256) * (r.m.toInt - 256) * X < (2 ^ 182 : Int) := by
    have h1 : r.m.toInt - 256 ≤ p_i - 48 := by rw [hrm_eq]; omega
    have hsq : (r.m.toInt - 256) * (r.m.toInt - 256) ≤ (p_i - 48) * (p_i - 48) :=
      Int.mul_le_mul h1 h1 (by rw [hrm_eq]; omega) (by omega)
    have hX_pos : 0 < X := by
      dsimp only [X]; rw [hodd_eq]
      rcases (show (ea % 2).toNat = 0 ∨ (ea % 2).toNat = 1 by have := (expHalf_odd_spec ea).2; omega) with h | h <;> rw [h] <;> omega
    exact Int.lt_of_le_of_lt (Int.mul_le_mul_of_nonneg_right hsq (Int.le_of_lt hX_pos)) hest.2.2.2.1
  have hhi_int : (2 ^ 182 : Int) < (r.m.toInt + 256) * (r.m.toInt + 256) * X := by
    have h1 : p_i + 48 ≤ r.m.toInt + 256 := by rw [hrm_eq]; omega
    have hsq : (p_i + 48) * (p_i + 48) ≤ (r.m.toInt + 256) * (r.m.toInt + 256) :=
      Int.mul_le_mul h1 h1 (by omega) (by rw [hrm_eq]; omega)
    have hX_pos : 0 < X := by
      dsimp only [X]; rw [hodd_eq]
      rcases (show (ea % 2).toNat = 0 ∨ (ea % 2).toNat = 1 by have := (expHalf_odd_spec ea).2; omega) with h | h <;> rw [h] <;> omega
    exact Int.lt_of_lt_of_le hest.2.2.2.2 (Int.mul_le_mul_of_nonneg_right hsq (Int.le_of_lt hX_pos))
  -- Exact scaling: `((z * 2^(er - 60))^2 * x) * 2^182 = z^2 * X`!
  have hscale : ∀ z : Int,
      ((z : Rat) * (2 : Rat) ^ (er - 60)) * ((z : Rat) * (2 : Rat) ^ (er - 60)) * x =
      ((z * z * X : Int) : Rat) / ((2 ^ 182 : Int) : Rat) := by
    intro z
    rw [hx_eq]
    have hpow_sum : (2 : Rat) ^ (er - 60) * (2 : Rat) ^ (er - 60) * (2 : Rat) ^ (ea - 60) =
        ((2 ^ odd : Int) : Rat) / ((2 ^ 182 : Int) : Rat) := by
      have hodd_r : ((2 ^ odd : Int) : Rat) = (2 : Rat) ^ (odd : Int) := by
        rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl,
            show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast', Rat.natCast_pow]
      have h182_r : ((2 ^ 182 : Int) : Rat) = (2 : Rat) ^ (182 : Int) := by
        rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl,
            show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
            show (182 : Int) = ((182 : Nat) : Int) from rfl, RoundInterval.zpow_natCast', Rat.natCast_pow]
      rw [hodd_r, h182_r, ← RoundInterval.zpow_add' (by decide), ← RoundInterval.zpow_add' (by decide),
          ← RoundInterval.zpow_sub' (by decide)]
      congr 1
      have hsplit := (expHalf_odd_spec ea).1
      dsimp only [er]; rw [hodd_eq]; omega
    have hre : (z : Rat) * (2 : Rat) ^ (er - 60) * ((z : Rat) * (2 : Rat) ^ (er - 60)) *
        ((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) =
        (z : Rat) * (z : Rat) * (a.m.toInt : Rat) *
        ((2 : Rat) ^ (er - 60) * (2 : Rat) ^ (er - 60) * (2 : Rat) ^ (ea - 60)) := by grind
    rw [hre, hpow_sum, Rat.intCast_mul, Rat.intCast_mul]
    dsimp only [X]; rw [Rat.intCast_mul]; simp only [Rat.div_def]; grind
  have h182_pos : (0 : Rat) < ((2 ^ 182 : Int) : Rat) :=
    Rat.intCast_lt_intCast.mpr (by exact_mod_cast Nat.two_pow_pos 182)
  have h182_ne := Rat.ne_of_gt h182_pos
  refine ⟨hsub_pos, ?_, ?_⟩
  · have hsub_eq : v - ulp = ((r.m.toInt - 256 : Int) : Rat) * (2 : Rat) ^ (er - 60) := by
      rw [hv_eq, hulp_eq, Rat.intCast_sub]; grind
    rw [hsub_eq, hscale, Rat.div_def]
    have hlt := Rat.mul_lt_mul_of_pos_right (Rat.intCast_lt_intCast.mpr hlo_int) (Rat.inv_pos.mpr h182_pos)
    rw [Rat.mul_inv_cancel _ h182_ne] at hlt; exact hlt
  · have hadd_eq : v + ulp = ((r.m.toInt + 256 : Int) : Rat) * (2 : Rat) ^ (er - 60) := by
      rw [hv_eq, hulp_eq, Rat.intCast_add]; grind
    rw [hadd_eq, hscale, Rat.div_def]
    have hlt := Rat.mul_lt_mul_of_pos_right (Rat.intCast_lt_intCast.mpr hhi_int) (Rat.inv_pos.mpr h182_pos)
    rw [Rat.mul_inv_cancel _ h182_ne] at hlt; exact hlt

/-- **`ufp64_rsqrt` IEEE-754 special-value semantics**:
- `+0 → +∞` (`0x7FF0000000000000`)
- `-0 → -∞` (`0xFFF0000000000000`)
- `+∞ → +0` (`0x0000000000000000`)
- `-∞`, negative finite, and `NaN` → `NaN`. -/
theorem ufp64Rsqrt_specials (a : Ufp64) (y0_q23 : Nat) (d2 : Int)
    (ha : a.Valid)
    (hseed : a.exp ≠ .nan → 0 < a.m.toInt → RsqrtSeedValid a.m (expOdd a.exp) y0_q23 d2) :
    (a.exp = .negInf → 0 < a.m.toInt → ufp64ToDouble (ufp64Rsqrt a y0_q23 d2) = 0x7FF0000000000000#64) ∧
    (a.exp = .negInf → a.m.toInt < 0 → ufp64ToDouble (ufp64Rsqrt a y0_q23 d2) = 0xFFF0000000000000#64) ∧
    (a.exp = .posInf → 0 < a.m.toInt → ufp64ToDouble (ufp64Rsqrt a y0_q23 d2) = 0x0000000000000000#64) ∧
    ((a.exp = .nan ∨ (a.exp ≠ .negInf ∧ a.m.toInt < 0)) →
      Bits.isNaN (f := Format.binary64) (ufp64ToDouble (ufp64Rsqrt a y0_q23 d2)) = true) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hae ha_pos
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    have hest := ufp64RsqrtEstimate_pos_spec a y0_q23 d2 (by omega) (by omega)
      (hseed (by rw [hae]; intro h; cases h) ha_pos)
    dsimp only at hest
    generalize hr_est : ufp64RsqrtEstimate a y0_q23 d2 = r_est at hest
    have hrnd := round_add128_spec r_est.m hest.2.1 hest.2.2.1
    dsimp only at hrnd
    have hrexp : (ufp64Rsqrt a y0_q23 d2).exp = .posInf := by
      dsimp only [ufp64Rsqrt]; rw [hr_est, hest.1, hae]; rfl
    have hmsb : (ufp64Rsqrt a y0_q23 d2).m.msb = false := by
      rw [BitVec.msb_eq_toInt]; simp [show ¬((ufp64Rsqrt a y0_q23 d2).m.toInt < 0) by dsimp only [ufp64Rsqrt]; rw [hr_est]; omega]
    have hv : (ufp64Rsqrt a y0_q23 d2).Valid := ufp64Rsqrt_valid a y0_q23 d2 ha hseed
    rw [ufp64ToDouble_posInf hv hrexp, hmsb, b64_inf_bits]; rfl
  · intro hae ha_neg
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    have hmsb_hi : (hi32 a.m).msb = true := by
      rw [BitVec.msb_eq_toInt, hi32_toInt]; exact decide_eq_true (by omega)
    have hrm_id : (a.m + 0x80#64) &&& ~~~0xFF#64 = a.m := by
      have h : ∀ v : BitVec 64, (v &&& 0xFF#64) = 0#64 → (v + 0x80#64) &&& ~~~0xFF#64 = v := by bv_decide
      exact h a.m ha_v.2.2
    have hr : ufp64Rsqrt a y0_q23 d2 = ⟨a.m, .posInf⟩ := by
      unfold ufp64Rsqrt ufp64RsqrtEstimate expHalf Exp.sub Exp.gtNegInf
      dsimp only; rw [hae, hmsb_hi]; simp only [↓reduceIte, Bool.false_eq_true, hrm_id]
    have hmsb : a.m.msb = true := by rw [BitVec.msb_eq_toInt]; exact decide_eq_true ha_neg
    have hv : (⟨a.m, .posInf⟩ : Ufp64).Valid := by unfold Ufp64.Valid; exact ha_v
    rw [hr, ufp64ToDouble_posInf hv rfl, hmsb, b64_inf_bits]; rfl
  · intro hae ha_pos
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    have hest := ufp64RsqrtEstimate_pos_spec a y0_q23 d2 (by omega) (by omega)
      (hseed (by rw [hae]; intro h; cases h) ha_pos)
    dsimp only at hest
    generalize hr_est : ufp64RsqrtEstimate a y0_q23 d2 = r_est at hest
    have hrnd := round_add128_spec r_est.m hest.2.1 hest.2.2.1
    dsimp only at hrnd
    have hrexp : (ufp64Rsqrt a y0_q23 d2).exp = .negInf := by
      dsimp only [ufp64Rsqrt]; rw [hr_est, hest.1, hae]; rfl
    have hmsb : (ufp64Rsqrt a y0_q23 d2).m.msb = false := by
      rw [BitVec.msb_eq_toInt]; simp [show ¬((ufp64Rsqrt a y0_q23 d2).m.toInt < 0) by dsimp only [ufp64Rsqrt]; rw [hr_est]; omega]
    have hv : (ufp64Rsqrt a y0_q23 d2).Valid := ufp64Rsqrt_valid a y0_q23 d2 ha hseed
    rw [ufp64ToDouble_negInf hv hrexp, hmsb, b64_zero_bits]; rfl
  · intro hcond
    have hrexp : (ufp64Rsqrt a y0_q23 d2).exp = .nan := by
      rcases hcond with hnan | ⟨hne, hneg⟩
      · unfold ufp64Rsqrt ufp64RsqrtEstimate expHalf Exp.sub Exp.gtNegInf
        dsimp only; rw [hnan]; dsimp only
        split
        · split <;> rfl
        · rfl
      · have hmsb_hi : (hi32 a.m).msb = true := by
          rw [BitVec.msb_eq_toInt, hi32_toInt]; exact decide_eq_true (by omega)
        unfold ufp64Rsqrt ufp64RsqrtEstimate Exp.gtNegInf
        dsimp only
        cases hae : a.exp with
        | negInf => exact absurd hae hne
        | posInf => rw [hmsb_hi]; rfl
        | finite _ => rw [hmsb_hi]; rfl
        | nan => rw [hmsb_hi]; rfl
    rw [ufp64ToDouble_nan hrexp]; exact b64QNaN_isNaN

end Ufp64Proofs.Sqrt
