import Ufp64Proofs.Add

/-!
# Bit-exactness proof for `ufp64_fma`

Models lines 369–431 of `include/fp64_emu/ufp64.cuh` and proves:
- `ufp64Fma_valid`: for every valid `a, b, c`, every `StdPolicy P`, and every warp-uniform
  cold-path outcome `warpCold1, warpCold2`, `ufp64Fma` preserves `Valid`.
- `ufp64Fma_correct`: `ufp64Fma` is bit-identical (`bitsEq`) to
  `IEEEFloat.Spec.fma P .binary64 .nearestEven`.

Key structural lemmas:
1. **Exact 96-bit alignment** (`aligned96_exact`): for every `n : Nat` (0, 1..63, and ≥ 64)
   and every `|small| ≤ 2^61`, `(ptxShrS64 small n).toInt * 2^32 + frac0.toNat = (small.toInt * 2^32) / 2^n`.
2. **Unconditional 96-bit shortfall** (`0 ≤ E - W < 2` in units of `2^(e - 92)`): holds across
   all three finite-`e` regimes (`finite*finite + finite`, `finite*finite + ±0`, and `±0 + finite`).
3. **21-bit guard band** (`guard_not_ambiguous_spec` + `fma_guard_round_core`): when `¬deep`
   (`(hi + 2048).toNat ≥ 4096`, giving `2 ≤ amt ≤ 20`, `s = amt - 2 ≤ 18`), the shortfall in
   `W * 2^s` is `< 2^19 = 1/2` unit of `guard`, so `¬ambiguous` strictly separates the exact
   rational value from every half-ULP midpoint (never a tie, and strictly within `(-1/2, +1/2)`
   ULP of `r.m`, including at both power-of-two boundaries `|r.m| = 2^60` and `|r.m| = 2^61`).
-/

namespace Ufp64Proofs.Fma

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul
open Ufp64Proofs.Add

/-! ## Exact model of `ufp64_fma` -/

/-- Exact 96-bit carry-chain sum `{sum, frac}` of `big * 2^32 + aligned96(small, n) + (mid >>> midShift)`
modeling `ufp64.cuh` lines 379–397. -/
def ufp64FmaFrac0 (small : BitVec 64) (n : Nat) : BitVec 32 :=
  if n > 63 then ptxShrS32 (hi32 small) (n - 64)
  else hi32 (ptxShlB64 small (64 - n))

def ufp64Fma96Sum (big small : BitVec 64) (mid : BitVec 32) (n : Nat) (swap : Bool) :
    BitVec 64 × BitVec 32 :=
  let frac0 := ufp64FmaFrac0 small n
  let aligned := ptxShrS64 small n
  let f := ptxShrU32 mid (if swap then n else 0)
  let frac_ext : Nat := frac0.toNat + f.toNat
  let frac := BitVec.ofNat 32 frac_ext
  let c0 : Nat := frac_ext / 2 ^ 32
  let sl_ext : Nat := (lo32 big).toNat + (lo32 aligned).toNat + c0
  let sl := BitVec.ofNat 32 sl_ext
  let c1 : Nat := sl_ext / 2 ^ 32
  let sh := BitVec.ofNat 32 ((hi32 big).toNat + (hi32 aligned).toNat + c1)
  (makeI64 sl sh, frac)

/-- Exact model of the FMA rounding block (`ufp64.cuh` lines 408–419). -/
def ufp64FmaRoundMant (m_lo m_hi : BitVec 32) : BitVec 64 :=
  let m64 : BitVec 64 := makeI64 m_lo m_hi + 0x100#64
  let ml := lo32 m64
  let mh := hi32 m64
  let r_lo := ptxFunnelShr ml mh 1 &&& 0xFFFFFF00#32
  let r_hi := ptxShrS32 mh 1
  makeI64 r_lo r_hi

/-- Fast-path normalization, rounding, and exponent pack from `(sum, frac)` and `e`. -/
def ufp64FmaPack (sf : BitVec 64 × BitVec 32) (e : Exp) : Ufp64 :=
  let hi := hi32 sf.1
  let lo := lo32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  let s : Nat := (amt - 2#32).toNat
  ⟨ufp64FmaRoundMant (ptxFunnelShl sf.2 lo s) (ptxFunnelShl lo hi s),
   e.add (.finite (1 - (s : Int)))⟩

/-- Fast-path cold-path predicate (`ambiguous || deep || !(fabsf(r.exp) < 1022.0f)`) from `(sum, frac)` and `e`. -/
def ufp64FmaCold1Of (sf : BitVec 64 × BitVec 32) (e : Exp) : Bool :=
  let hi := hi32 sf.1
  let lo := lo32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  let s : Nat := (amt - 2#32).toNat
  let guard := ptxFunnelShl sf.2 lo (amt.toNat + 10)
  let r_exp := e.add (.finite (1 - (s : Int)))
  let ambiguous := (((guard + 1#32) ^^^ 0x00100000#32) &&& 0x001FFFFE#32) == 0#32
  let deep := decide ((hi + 2048#32).toNat < 4096)
  ambiguous || deep || !(r_exp.absLt 1022)

/-- Exact model of `ufp64_fma` (`ufp64.cuh` lines 369–431), parameterized by warp-uniform
`ufp64_any` outcomes `warpCold1` and `warpCold2`. -/
def ufp64Fma (P : Policy) (a b c : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  let x := ufp64MulHi96 a.m b.m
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
    if warpCold2 then
      ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1)
    else r1
  else r0

/-- Exact warp-uniform cold predicate 1 (`cold`) for `ufp64_fma`. -/
def ufp64FmaCold1 (a b c : Ufp64) : Bool :=
  let x := ufp64MulHi96 a.m b.m
  let p := x.top
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let diff := p_exp.sub c.exp
  let swap := diff.lt (.finite 0)
  let n := diff.shiftCount
  let small := if swap then p else c.m
  let big := if swap then c.m else p
  let sf := ufp64Fma96Sum big small x.mid n swap
  let e := p_exp.maxNaN c.exp
  ufp64FmaCold1Of sf e

/-- Exact warp-uniform cold predicate 2 (`cold && !zeros`) for `ufp64_fma`. -/
def ufp64FmaCold2 (a b c : Ufp64) : Bool :=
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let e := p_exp.maxNaN c.exp
  let zeros := e == .negInf
  ufp64FmaCold1 a b c && !zeros

/-! ## Arithmetic and bit-level lemmas -/

private theorem two_pow_pos (k : Nat) : (0 : Int) < (2 ^ k : Int) := by
  have := Int.ofNat_lt.mpr (Nat.two_pow_pos k)
  simpa [Int.natCast_pow] using this

private theorem two_pow_le {i j : Nat} (h : i ≤ j) : (2 ^ i : Int) ≤ (2 ^ j : Int) := by
  have := Int.ofNat_le.mpr (Nat.pow_le_pow_right (by decide : 0 < 2) h)
  simpa [Int.natCast_pow] using this

private theorem div_pow_neg1 {x : Int} {k : Nat}
    (hlo : -(2 ^ k : Int) ≤ x) (hneg : x < 0) : x / (2 ^ k : Int) = -1 := by
  have hpos := two_pow_pos k
  have hrew : x = (2 ^ k : Int) * (-1) + (x + (2 ^ k : Int)) := by grind
  conv => lhs; rw [hrew]
  rw [Int.mul_add_ediv_left _ _ (Int.ne_of_gt hpos)]
  have h0 := Int.ediv_eq_zero_of_lt (by omega : 0 ≤ x + (2 ^ k : Int)) (by omega : x + (2 ^ k : Int) < (2 ^ k : Int))
  omega

private theorem int_mul_ediv_mul_right (a b c : Int) (hc : 0 < c) :
    (a * c) / (b * c) = a / b := by
  rw [Int.mul_comm a c, Int.mul_comm b c]
  exact Int.mul_ediv_mul_of_pos a b hc

private theorem rat_lt_of_lt_of_le {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by grind
private theorem rat_lt_of_le_of_ne {a b : Rat} (h1 : a ≤ b) (h2 : a ≠ b) : a < b := by grind

private theorem rat_prod_scale {a b p1 p2 pe d : Rat} (h : p1 * p2 = pe / d) :
    (a * p1) * (b * p2) = (a * b) / d * pe := by
  have h1 : (a * p1) * (b * p2) = (a * b) * (p1 * p2) := by grind
  rw [h1, h]; grind

private theorem rat_swap_field (a c d32 dn pe : Rat) (hd32 : d32 ≠ 0) (hdn : dn ≠ 0) :
    a / d32 * (pe / dn) + c * d32 * pe = (c * d32 * (dn * d32) + a) / (dn * d32) * pe := by
  have hne : dn * d32 ≠ 0 := by grind
  have hcancel : (a / d32 * (pe / dn) + c * d32 * pe) * (dn * d32) =
      ((c * d32 * (dn * d32) + a) / (dn * d32) * pe) * (dn * d32) := by
    have h1 : a / d32 * (pe / dn) * (dn * d32) = (a / d32 * d32) * (pe / dn * dn) := by grind
    have h2 : (c * d32 * (dn * d32) + a) / (dn * d32) * pe * (dn * d32) =
        ((c * d32 * (dn * d32) + a) / (dn * d32) * (dn * d32)) * pe := by grind
    rw [Rat.add_mul, h1, h2, Rat.div_mul_cancel hd32, Rat.div_mul_cancel hdn, Rat.div_mul_cancel hne]
    grind
  have := congrArg (· * (dn * d32)⁻¹) hcancel
  simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one] using this

private theorem rat_noswap_field (a c d32 dn pe : Rat) (hd32 : d32 ≠ 0) (hdn : dn ≠ 0) :
    a / d32 * pe + c * d32 * (pe / dn) = (a * dn + c * d32 * d32) / (dn * d32) * pe := by
  have hne : dn * d32 ≠ 0 := by grind
  have hcancel : (a / d32 * pe + c * d32 * (pe / dn)) * (dn * d32) =
      ((a * dn + c * d32 * d32) / (dn * d32) * pe) * (dn * d32) := by
    have h1 : a / d32 * pe * (dn * d32) = (a / d32 * d32) * (pe * dn) := by grind
    have h2 : c * d32 * (pe / dn) * (dn * d32) = (c * d32 * d32) * (pe / dn * dn) := by grind
    have h3 : (a * dn + c * d32 * d32) / (dn * d32) * pe * (dn * d32) =
        ((a * dn + c * d32 * d32) / (dn * d32) * (dn * d32)) * pe := by grind
    rw [Rat.add_mul, h1, h2, h3, Rat.div_mul_cancel hd32, Rat.div_mul_cancel hdn, Rat.div_mul_cancel hne]
    grind
  have := congrArg (· * (dn * d32)⁻¹) hcancel
  simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one] using this

private theorem rat_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by grind

private theorem ufp64ToDouble_zero_props {u : Ufp64} (hv : u.Valid) (he : u.exp = .negInf) :
    Bits.isFinite (f := Format.binary64) (ufp64ToDouble u) = true ∧
    decode (f := Format.binary64) (ufp64ToDouble u) = Value.finite u.m.msb 0 0 ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat = 0 := by
  rw [ufp64ToDouble_negInf hv he]
  have hdec : decode (f := Format.binary64) (Spec.zero Format.binary64 u.m.msb) = Value.finite u.m.msb 0 0 := by
    cases u.m.msb <;> decide
  refine ⟨?_, hdec, ?_⟩
  · unfold Bits.isFinite; rw [hdec]; rfl
  · rw [hdec]; unfold Value.rat Value.toRat? Value.sig Value.signRat; cases u.m.msb <;> simp

/-- Exact 96-bit signed right shift specification for ALL `n : Nat` and `|small| ≤ 2^61`. -/
private theorem aligned96_exact (small : BitVec 64) (n : Nat)
    (hlo : -(2 ^ 61 : Int) ≤ small.toInt) (hhi : small.toInt ≤ (2 ^ 61 : Int)) :
    (ptxShrS64 small n).toInt * 2 ^ 32 + ((ufp64FmaFrac0 small n).toNat : Int) =
    (small.toInt * 2 ^ 32) / (2 ^ n : Int) := by
  unfold ufp64FmaFrac0
  have h2n := two_pow_pos n
  rw [ptxShrS64_toInt]
  by_cases hgt : n > 63
  · simp only [hgt, ↓reduceIte]
    have hhi_i : (hi32 small).toInt = small.toInt / 2 ^ 32 := hi32_toInt small
    have hsar32 : (ptxShrS32 (hi32 small) (n - 64)).toInt = (small.toInt / 2 ^ 32) / (2 ^ (n - 64) : Int) := by
      rw [ptxShrS32_toInt, hhi_i]
    have hdiv_eq : (small.toInt / 2 ^ 32) / (2 ^ (n - 64) : Int) = (small.toInt * 2 ^ 32) / (2 ^ n : Int) := by
      rw [Int.ediv_ediv_of_nonneg (by decide : (0 : Int) ≤ 2 ^ 32)]
      have hpow : (2 ^ n : Int) = (2 ^ 32 : Int) * (2 ^ (n - 64) : Int) * (2 ^ 32 : Int) := by
        have h1 : (2 ^ 32 : Int) * (2 ^ (n - 64) : Int) = (2 ^ (32 + (n - 64)) : Int) := (Int.pow_add 2 32 (n - 64)).symm
        rw [h1, ← Int.pow_add, show 32 + (n - 64) + 32 = n by omega]
      rw [hpow, int_mul_ediv_mul_right _ _ _ (by decide : (0 : Int) < 2 ^ 32)]
    have hpow64 : (2 ^ 64 : Int) ≤ (2 ^ n : Int) := two_pow_le (by omega)
    have hpow32 : (2 ^ 32 : Int) ≤ (2 ^ (n - 32) : Int) := two_pow_le (by omega)
    have hpow_n32 : (2 ^ n : Int) = (2 ^ (n - 32) : Int) * (2 ^ 32 : Int) := by
      rw [← Int.pow_add, show n - 32 + 32 = n by omega]
    have hq_b : -(2 ^ 29 : Int) ≤ (small.toInt * 2 ^ 32) / (2 ^ n : Int) ∧
        (small.toInt * 2 ^ 32) / (2 ^ n : Int) ≤ (2 ^ 29 : Int) := by
      rw [hpow_n32, int_mul_ediv_mul_right _ _ _ (by decide : (0 : Int) < 2 ^ 32)]
      have h2n32 := two_pow_pos (n - 32)
      exact ⟨Int.le_ediv_of_mul_le h2n32 (by
               have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 29 : Int) ≤ 0) hpow32; omega),
             Int.ediv_le_of_le_mul h2n32 (by
               have := Int.mul_le_mul_of_nonneg_left hpow32 (by omega : (0 : Int) ≤ 2 ^ 29); omega)⟩
    have hf_cond := BitVec.toInt_eq_toNat_cond (ptxShrS32 (hi32 small) (n - 64))
    have hf_lt := (ptxShrS32 (hi32 small) (n - 64)).isLt
    rw [hsar32, hdiv_eq] at hf_cond
    by_cases hneg : small.toInt < 0
    · have hq64 : small.toInt / (2 ^ n : Int) = -1 := div_pow_neg1 (by omega) hneg
      have hq32_neg : (small.toInt * 2 ^ 32) / (2 ^ n : Int) < 0 := by
        rw [hpow_n32, int_mul_ediv_mul_right _ _ _ (by decide : (0 : Int) < 2 ^ 32)]
        have hdm := Int.mul_ediv_add_emod small.toInt (2 ^ (n - 32) : Int)
        have hmod := Int.emod_nonneg small.toInt (Int.ne_of_gt (two_pow_pos (n - 32)))
        by_cases hge0 : 0 ≤ small.toInt / (2 ^ (n - 32) : Int)
        · exfalso
          have := Int.mul_nonneg (Int.le_of_lt (two_pow_pos (n - 32))) hge0
          omega
        · omega
      rw [hq64]
      split at hf_cond <;> omega
    · have hq64 : small.toInt / (2 ^ n : Int) = 0 := Int.ediv_eq_zero_of_lt (by omega) (by omega)
      have hq32_nn : 0 ≤ (small.toInt * 2 ^ 32) / (2 ^ n : Int) :=
        Int.ediv_nonneg (by omega) (Int.le_of_lt h2n)
      rw [hq64]
      split at hf_cond <;> omega
  · simp only [hgt, ↓reduceIte]
    by_cases hn0 : n = 0
    · subst hn0
      have hshl0 : ptxShlB64 small 64 = 0#64 := by unfold ptxShlB64; simp
      rw [hshl0, show hi32 0#64 = 0#32 by decide]; simp
    · have hn_lt64 : n < 64 := by omega
      have h1_le : 1 ≤ n := by omega
      let q : Int := small.toInt / (2 ^ n : Int)
      let r : Int := small.toInt % (2 ^ n : Int)
      have hdm : (2 ^ n : Int) * q + r = small.toInt := Int.mul_ediv_add_emod small.toInt (2 ^ n : Int)
      have hr0 : 0 ≤ r := Int.emod_nonneg small.toInt (Int.ne_of_gt h2n)
      have hr1 : r < (2 ^ n : Int) := Int.emod_lt_of_pos small.toInt h2n
      have hrhs : (small.toInt * 2 ^ 32) / (2 ^ n : Int) = q * 2 ^ 32 + (r * 2 ^ 32) / (2 ^ n : Int) := by
        have hrew : small.toInt * 2 ^ 32 = (2 ^ n : Int) * (q * 2 ^ 32) + r * 2 ^ 32 := by
          rw [← hdm]; grind
        rw [hrew, Int.mul_add_ediv_left _ _ (Int.ne_of_gt h2n)]
      rw [hrhs]
      suffices hfrac : ((hi32 (ptxShlB64 small (64 - n))).toNat : Int) = (r * 2 ^ 32) / (2 ^ n : Int) by
        dsimp only [q] at hfrac ⊢; omega
      rw [hi32_toNat, ptxShlB64_toNat]
      have hpow64 : (2 ^ 64 : Int) = (2 ^ n : Int) * (2 ^ (64 - n) : Int) := by
        rw [← Int.pow_add, show n + (64 - n) = 64 by omega]
      have hmod64 : (((small.toNat * 2 ^ (64 - n)) % 2 ^ 64 : Nat) : Int) = r * (2 ^ (64 - n) : Int) := by
        have hsm_mod : (small.toNat : Int) % (2 ^ 64 : Int) = small.toInt % (2 ^ 64 : Int) := by
          have hc := BitVec.toInt_eq_toNat_cond small; have hl := small.isLt
          split at hc <;> omega
        have h1 : (((small.toNat * 2 ^ (64 - n)) % 2 ^ 64 : Nat) : Int) =
            ((small.toNat : Int) * (2 ^ (64 - n) : Int)) % (2 ^ 64 : Int) := by
          simp [Int.natCast_emod, Int.natCast_mul, Int.natCast_pow]
        have h2 : ((small.toNat : Int) * (2 ^ (64 - n) : Int)) % (2 ^ 64 : Int) =
            (small.toInt * (2 ^ (64 - n) : Int)) % (2 ^ 64 : Int) := by
          have hc := BitVec.toInt_eq_toNat_cond small; have hl := small.isLt
          split at hc
          · rw [hc]
          · have hsub : (small.toNat : Int) = small.toInt + 2 ^ 64 := by omega
            rw [hsub, Int.add_mul, Int.mul_comm (2 ^ 64 : Int), Int.add_mul_emod_self_right]
        have h3 : small.toInt * (2 ^ (64 - n) : Int) = (2 ^ 64 : Int) * q + r * (2 ^ (64 - n) : Int) := by
          rw [← hdm, Int.add_mul, Int.mul_assoc, Int.mul_comm q, ← Int.mul_assoc, ← hpow64]
        have hr_lt : r * (2 ^ (64 - n) : Int) < (2 ^ 64 : Int) := by
          rw [hpow64]; exact Int.mul_lt_mul_of_pos_right hr1 (two_pow_pos (64 - n))
        have hr_nn : 0 ≤ r * (2 ^ (64 - n) : Int) := Int.mul_nonneg hr0 (Int.le_of_lt (two_pow_pos (64 - n)))
        rw [h1, h2, h3, Int.mul_add_emod_self_left, Int.emod_eq_of_lt hr_nn hr_lt]
      have hnat_div : (((small.toNat * 2 ^ (64 - n)) % 2 ^ 64 / 2 ^ 32 : Nat) : Int) =
          (r * (2 ^ (64 - n) : Int)) / (2 ^ 32 : Int) := by
        rw [Int.natCast_ediv, hmod64]; rfl
      rw [hnat_div]
      -- `(r * 2^(64 - n)) / 2^32 = (r * 2^32) / 2^n` by multiplying num & denom by `2^n` / `2^32`!
      have hscale : (r * (2 ^ (64 - n) : Int)) * (2 ^ n : Int) = (r * 2 ^ 32) * (2 ^ 32 : Int) := by
        rw [Int.mul_assoc, ← Int.pow_add, show (64 - n) + n = 64 by omega, Int.mul_assoc]
        rfl
      have h1 : (r * (2 ^ (64 - n) : Int)) / (2 ^ 32 : Int) =
          ((r * (2 ^ (64 - n) : Int)) * (2 ^ n : Int)) / ((2 ^ 32 : Int) * (2 ^ n : Int)) :=
        (int_mul_ediv_mul_right _ _ _ h2n).symm
      have h2 : (r * 2 ^ 32) / (2 ^ n : Int) =
          ((r * 2 ^ 32) * (2 ^ 32 : Int)) / ((2 ^ n : Int) * (2 ^ 32 : Int)) :=
        (int_mul_ediv_mul_right _ _ _ (by decide : (0 : Int) < 2 ^ 32)).symm
      rw [h1, h2, hscale, Int.mul_comm (2 ^ 32 : Int) (2 ^ n : Int)]

/-- Exact integer value and non-overflow of the 96-bit carry-chain sum `{sum, frac}`. -/
private theorem fma96Sum_spec (big small : BitVec 64) (mid : BitVec 32) (n : Nat) (swap : Bool)
    (_hbig : big.toInt.natAbs ≤ 2 ^ 61) (hsm : small.toInt.natAbs ≤ 2 ^ 61)
    (hbound : -(2 ^ 62 - 2 : Int) ≤ big.toInt + small.toInt / (2 ^ n : Int) ∧
              big.toInt + small.toInt / (2 ^ n : Int) ≤ (2 ^ 62 - 3 : Int)) :
    let sf := ufp64Fma96Sum big small mid n swap
    let sum := sf.1
    let frac := sf.2;
    -(2 ^ 62 : Int) < sum.toInt ∧ sum.toInt < (2 ^ 62 : Int) ∧
    sum.toInt * 2 ^ 32 + (frac.toNat : Int) =
      big.toInt * 2 ^ 32 + (small.toInt * 2 ^ 32) / (2 ^ n : Int) +
      ((mid.toNat / 2 ^ (if swap then n else 0) : Nat) : Int) := by
  dsimp only [ufp64Fma96Sum]
  let frac0 := ufp64FmaFrac0 small n
  let aligned := ptxShrS64 small n
  let f := ptxShrU32 mid (if swap then n else 0)
  have hsar := ptxShrS64_toInt small n
  have hal96 := aligned96_exact small n (by omega) (by omega)
  have hf_nat : f.toNat = mid.toNat / 2 ^ (if swap then n else 0) := ptxShrU32_toNat mid _
  have hfrac0_lt : frac0.toNat < 2 ^ 32 := frac0.isLt
  have hf_lt : f.toNat < 2 ^ 32 := f.isLt
  have hbig_split := makeI64_toInt (lo32 big) (hi32 big)
  rw [makeI64_split] at hbig_split
  have hal_split := makeI64_toInt (lo32 aligned) (hi32 aligned)
  rw [makeI64_split] at hal_split
  have hbig_nat := makeI64_toNat (lo32 big) (hi32 big)
  rw [makeI64_split] at hbig_nat
  have hal_nat := makeI64_toNat (lo32 aligned) (hi32 aligned)
  rw [makeI64_split] at hal_nat
  -- Let `c0, c1` be the carries; compute the exact 96-bit sum mod `2^96` first, then convert to signed!
  let c0 : Nat := (frac0.toNat + f.toNat) / 2 ^ 32
  let sl_ext : Nat := (lo32 big).toNat + (lo32 aligned).toNat + c0
  let c1 : Nat := sl_ext / 2 ^ 32
  let sh_ext : Nat := (hi32 big).toNat + (hi32 aligned).toNat + c1
  let sum := makeI64 (BitVec.ofNat 32 sl_ext) (BitVec.ofNat 32 sh_ext)
  let frac := BitVec.ofNat 32 (frac0.toNat + f.toNat)
  have hsum_nat : (sum.toNat : Int) = ((big.toNat + aligned.toNat + c0 : Nat) % 2 ^ 64 : Nat) := by
    have h1 : sum.toNat = (sh_ext % 2 ^ 32) * 2 ^ 32 + sl_ext % 2 ^ 32 := by
      dsimp only [sum]; rw [makeI64_toNat, BitVec.toNat_ofNat, BitVec.toNat_ofNat]
    have h2 : big.toNat + aligned.toNat + c0 = sh_ext * 2 ^ 32 + sl_ext % 2 ^ 32 := by
      dsimp only [sh_ext, c1, sl_ext]; omega
    have h3 : (sh_ext * 2 ^ 32 + sl_ext % 2 ^ 32) % 2 ^ 64 = (sh_ext % 2 ^ 32) * 2 ^ 32 + sl_ext % 2 ^ 32 := by
      omega
    rw [h1, h2, h3]
  have hsum_toInt : sum.toInt = big.toInt + aligned.toInt + (c0 : Int) := by
    have hc0_b : c0 ≤ 1 := by dsimp [c0]; omega
    have htarget_b : -(2 ^ 62 : Int) < big.toInt + aligned.toInt + (c0 : Int) ∧
        big.toInt + aligned.toInt + (c0 : Int) < (2 ^ 62 : Int) := by
      rw [hsar]; omega
    have hmod_eq : (sum.toNat : Int) % 2 ^ 64 = (big.toInt + aligned.toInt + (c0 : Int)) % 2 ^ 64 := by
      rw [hsum_nat, Int.natCast_emod, Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl, Int.emod_emod]
      have hbig_c := BitVec.toInt_eq_toNat_cond big; have hbig_l := big.isLt
      have hal_c := BitVec.toInt_eq_toNat_cond aligned; have hal_l := aligned.isLt
      have hbm : (big.toNat : Int) % 2 ^ 64 = big.toInt % 2 ^ 64 := by split at hbig_c <;> omega
      have ham : (aligned.toNat : Int) % 2 ^ 64 = aligned.toInt % 2 ^ 64 := by split at hal_c <;> omega
      simp only [Int.natCast_add]
      rw [Int.add_emod, Int.add_emod (big.toNat : Int), hbm, ham,
          ← Int.add_emod big.toInt, ← Int.add_emod]
    have hsum_c := BitVec.toInt_eq_toNat_cond sum; have hsum_l := sum.isLt
    split at hsum_c <;> omega
  have hfrac_eq : (c0 : Int) * 2 ^ 32 +
      ((BitVec.ofNat 32 ((ufp64FmaFrac0 small n).toNat + (ptxShrU32 mid (if swap then n else 0)).toNat)).toNat : Int) =
      (frac0.toNat : Int) + (f.toNat : Int) := by
    dsimp only [frac0, f, c0]; rw [BitVec.toNat_ofNat]; omega
  refine ⟨by rw [hsum_toInt, hsar]; omega, by rw [hsum_toInt, hsar]; omega, ?_⟩
  rw [hsum_toInt, Int.add_mul, Int.add_mul, Int.add_assoc, hfrac_eq, ← Int.add_assoc]
  have hal96' : aligned.toInt * 2 ^ 32 + (frac0.toNat : Int) = (small.toInt * 2 ^ 32) / (2 ^ n : Int) := hal96
  rw [← hf_nat]; omega

private theorem not_deep_fma_iff {hi : BitVec 32} (h : ¬((hi + 2048#32).toNat < 4096)) :
    (2048 : Int) ≤ hi.toInt ∨ hi.toInt < -(2048 : Int) := by
  have hlt := hi.isLt
  have hc := BitVec.toInt_eq_toNat_cond hi
  rw [BitVec.toNat_add, show (2048#32).toNat = 2048 by decide] at h
  split at hc <;> omega

private theorem guard_not_ambiguous_spec {g : BitVec 32}
    (h : ((((g + 1#32) ^^^ 0x00100000#32) &&& 0x001FFFFE#32) == 0#32) = false) :
    g.toNat % 2 ^ 21 ≤ 2 ^ 20 - 2 ∨ 2 ^ 20 + 1 ≤ g.toNat % 2 ^ 21 := by
  have hne : (((g + 1#32) ^^^ 0x00100000#32) &&& 0x001FFFFE#32) ≠ 0#32 := by
    intro heq; rw [heq] at h; cases h
  have hbv : (g &&& 0x001FFFFF#32) ≠ 0x000FFFFF#32 ∧ (g &&& 0x001FFFFF#32) ≠ 0x00100000#32 := by
    constructor <;> (intro hbad; apply hne; bv_decide)
  have hmod : (g &&& 0x001FFFFF#32).toNat = g.toNat % 2 ^ 21 := by
    rw [BitVec.toNat_and, show (0x001FFFFF#32).toNat = 2 ^ 21 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
  have h1 : g.toNat % 2 ^ 21 ≠ 2 ^ 20 - 1 := by
    intro heq; apply hbv.1; apply BitVec.eq_of_toNat_eq; rw [hmod, heq]; decide
  have h2 : g.toNat % 2 ^ 21 ≠ 2 ^ 20 := by
    intro heq; apply hbv.2; apply BitVec.eq_of_toNat_eq; rw [hmod, heq]; decide
  omega

/-- Normalization + funnel-shift + guard extraction specification when `¬deep` and `|sum| < 2^62`. -/
private theorem fma_norm_bounds (sum : BitVec 64) (frac : BitVec 32)
    (hsum_lo : -(2 ^ 62 : Int) < sum.toInt) (hsum_hi : sum.toInt < (2 ^ 62 : Int))
    (hnd : ¬((hi32 sum + 2048#32).toNat < 4096)) :
    let hi := hi32 sum
    let lo := lo32 sum
    let amt := ptxBfindShiftAmtS32 hi
    let s : Nat := (amt - 2#32).toNat
    let W : Int := sum.toInt * 2 ^ 32 + (frac.toNat : Int)
    let M : BitVec 64 := makeI64 (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s)
    let g : BitVec 32 := ptxFunnelShl frac lo (amt.toNat + 10)
    2 ≤ amt.toNat ∧ amt.toNat ≤ 20 ∧ s = amt.toNat - 2 ∧ s ≤ 18 ∧
    M.toInt = (W * (2 ^ s : Int)) / 2 ^ 32 ∧
    (g.toNat : Int) % 2 ^ 21 = ((W * (2 ^ s : Int)) % 2 ^ 41) / 2 ^ 20 ∧
    (((2 ^ 93 : Int) ≤ W * (2 ^ s : Int) ∧ W * (2 ^ s : Int) < (2 ^ 94 : Int) ∧
      (2 ^ 61 : Int) ≤ M.toInt ∧ M.toInt < (2 ^ 62 : Int)) ∨
     (-(2 ^ 94 : Int) ≤ W * (2 ^ s : Int) ∧ W * (2 ^ s : Int) < -(2 ^ 93 : Int) ∧
      -(2 ^ 62 : Int) ≤ M.toInt ∧ M.toInt < -(2 ^ 61 : Int))) := by
  intro hi lo amt s W M g
  have hhi_i : hi.toInt = sum.toInt / 2 ^ 32 := hi32_toInt sum
  have hnd_i : (2048 : Int) ≤ hi.toInt ∨ hi.toInt < -(2048 : Int) := not_deep_fma_iff hnd
  have hhi_nz : hi ≠ 0#32 := by
    intro h; rw [h, show (0#32).toInt = 0 by decide] at hnd_i; omega
  have hhi_nm1 : hi ≠ -1#32 := by
    intro h; rw [h, show (-1#32).toInt = -1 by decide] at hnd_i; omega
  have hspec := ptxBfindShiftAmtS32_spec hi hhi_nz hhi_nm1
  have hk_lo : 1 ≤ amt.toNat := hspec.1
  have hk_hi : amt.toNat ≤ 31 := hspec.2.1
  have hhi_b : -(2 ^ 30 : Int) ≤ hi.toInt ∧ hi.toInt < (2 ^ 30 : Int) := by omega
  have hk_range : 2 ≤ amt.toNat ∧ amt.toNat ≤ 20 := by
    by_cases hp : hi.toInt > 0
    · have hb : (2 ^ (31 - amt.toNat) : Int) ≤ hi.toInt ∧ hi.toInt < (2 ^ (32 - amt.toNat) : Int) :=
        hspec.2.2.1 hp
      have hge2 : 2 ≤ amt.toNat := by
        by_cases h1 : amt.toNat = 1
        · exfalso; rw [h1] at hb; omega
        · omega
      have hle20 : amt.toNat ≤ 20 := by
        by_cases h21 : 21 ≤ amt.toNat
        · exfalso
          have hpow : (2 ^ (32 - amt.toNat) : Int) ≤ 2 ^ 11 := two_pow_le (by omega)
          omega
        · omega
      exact ⟨hge2, hle20⟩
    · have hn : hi.toInt < 0 := by omega
      have hb : -(2 ^ (32 - amt.toNat) : Int) ≤ hi.toInt ∧ hi.toInt < -(2 ^ (31 - amt.toNat) : Int) :=
        hspec.2.2.2 hn
      have hge2 : 2 ≤ amt.toNat := by
        by_cases h1 : amt.toNat = 1
        · exfalso; rw [h1] at hb; omega
        · omega
      have hle20 : amt.toNat ≤ 20 := by
        by_cases h21 : 21 ≤ amt.toNat
        · exfalso
          have hpow : (2 ^ (32 - amt.toNat) : Int) ≤ 2 ^ 11 := two_pow_le (by omega)
          omega
        · omega
      exact ⟨hge2, hle20⟩
  have hs_eq : s = amt.toNat - 2 := by
    dsimp only [s]; rw [BitVec.toNat_sub]
    have h2 : (2#32).toNat = 2 := by decide
    have hlt := amt.isLt
    rw [h2]; omega
  have hs_le18 : s ≤ 18 := by omega
  -- Bounds on `W * 2^s`!
  have hsum_split : sum.toInt = hi.toInt * 2 ^ 32 + (lo.toNat : Int) := by
    have := makeI64_toInt lo hi; rwa [makeI64_split] at this
  have hlo_lt : lo.toNat < 2 ^ 32 := lo.isLt
  have hfrac_lt : frac.toNat < 2 ^ 32 := frac.isLt
  have hW_split : W = hi.toInt * 2 ^ 64 + (lo.toNat : Int) * 2 ^ 32 + (frac.toNat : Int) := by
    dsimp only [W]; rw [hsum_split]; grind
  have hpow_hi : (2 ^ (32 - amt.toNat) : Int) * (2 ^ 64 : Int) * (2 ^ s : Int) = (2 ^ 94 : Int) := by
    have h1 : (2 ^ (32 - amt.toNat) : Int) * (2 ^ 64 : Int) = (2 ^ (32 - amt.toNat + 64) : Int) :=
      (Int.pow_add 2 _ _).symm
    rw [h1, ← Int.pow_add, show 32 - amt.toNat + 64 + s = 94 by omega]
  have hpow_lo : (2 ^ (31 - amt.toNat) : Int) * (2 ^ 64 : Int) * (2 ^ s : Int) = (2 ^ 93 : Int) := by
    have h1 : (2 ^ (31 - amt.toNat) : Int) * (2 ^ 64 : Int) = (2 ^ (31 - amt.toNat + 64) : Int) :=
      (Int.pow_add 2 _ _).symm
    rw [h1, ← Int.pow_add, show 31 - amt.toNat + 64 + s = 93 by omega]
  have h2s_pos := two_pow_pos s
  have hWs_bounds :
      ((2 ^ 93 : Int) ≤ W * (2 ^ s : Int) ∧ W * (2 ^ s : Int) < (2 ^ 94 : Int)) ∨
      (-(2 ^ 94 : Int) ≤ W * (2 ^ s : Int) ∧ W * (2 ^ s : Int) < -(2 ^ 93 : Int)) := by
    by_cases hp : hi.toInt > 0
    · left
      have hb : (2 ^ (31 - amt.toNat) : Int) ≤ hi.toInt ∧ hi.toInt < (2 ^ (32 - amt.toNat) : Int) :=
        hspec.2.2.1 hp
      have hW_lo : (2 ^ (31 - amt.toNat) : Int) * 2 ^ 64 ≤ W := by
        have := Int.mul_le_mul_of_nonneg_right hb.1 (by decide : (0 : Int) ≤ 2 ^ 64); omega
      have hW_hi : W < (2 ^ (32 - amt.toNat) : Int) * 2 ^ 64 := by
        have h1 : hi.toInt + 1 ≤ (2 ^ (32 - amt.toNat) : Int) := by omega
        have := Int.mul_le_mul_of_nonneg_right h1 (by decide : (0 : Int) ≤ 2 ^ 64); omega
      have hm1 := Int.mul_le_mul_of_nonneg_right hW_lo (Int.le_of_lt h2s_pos)
      have hm2 := Int.mul_lt_mul_of_pos_right hW_hi h2s_pos
      rw [hpow_lo] at hm1; rw [hpow_hi] at hm2
      exact ⟨hm1, hm2⟩
    · right
      have hn : hi.toInt < 0 := by omega
      have hb : -(2 ^ (32 - amt.toNat) : Int) ≤ hi.toInt ∧ hi.toInt < -(2 ^ (31 - amt.toNat) : Int) :=
        hspec.2.2.2 hn
      have hW_lo : -((2 ^ (32 - amt.toNat) : Int) * 2 ^ 64) ≤ W := by
        have := Int.mul_le_mul_of_nonneg_right hb.1 (by decide : (0 : Int) ≤ 2 ^ 64)
        rw [Int.neg_mul] at this; omega
      have hW_hi : W < -((2 ^ (31 - amt.toNat) : Int) * 2 ^ 64) := by
        have h1 : hi.toInt + 1 ≤ -(2 ^ (31 - amt.toNat) : Int) := by omega
        have := Int.mul_le_mul_of_nonneg_right h1 (by decide : (0 : Int) ≤ 2 ^ 64)
        rw [Int.neg_mul] at this; omega
      have hm1 := Int.mul_le_mul_of_nonneg_right hW_lo (Int.le_of_lt h2s_pos)
      have hm2 := Int.mul_lt_mul_of_pos_right hW_hi h2s_pos
      rw [Int.neg_mul, hpow_hi] at hm1; rw [Int.neg_mul, hpow_lo] at hm2
      exact ⟨hm1, hm2⟩
  -- Prove `M.toInt = (W * 2^s) / 2^32` using `funnelShl_pair_toNat`!
  have hM_nat := funnelShl_pair_toNat frac lo hi s (by omega)
  have hM_toInt : M.toInt = (W * (2 ^ s : Int)) / 2 ^ 32 := by
    let Q : Int := (W * (2 ^ s : Int)) / 2 ^ 32
    have hQ_b : -(2 ^ 62 : Int) ≤ Q ∧ Q < (2 ^ 62 : Int) := by
      dsimp only [Q]
      rcases hWs_bounds with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
    have hhi_c := BitVec.toInt_eq_toNat_cond hi; have hhi_l := hi.isLt
    have hW_nat_rel : ((hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) =
        W + (if 2 * hi.toNat < 2 ^ 32 then 0 else (2 ^ 96 : Int)) := by
      simp only [Int.natCast_add, Int.natCast_mul, Int.natCast_pow]
      split at hhi_c
      · rename_i hlt; simp only [hlt, ↓reduceIte, Int.add_zero]; rw [hW_split, hhi_c]; rfl
      · rename_i hge; simp only [hge, ↓reduceIte]; rw [hW_split]; omega
    have hdiv_mod : (M.toNat : Int) % 2 ^ 64 = Q % 2 ^ 64 := by
      have h1 : (M.toNat : Int) =
          ((((hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) * (2 ^ s : Int)) / 2 ^ 32) % 2 ^ 64 := by
        dsimp only [M]; rw [hM_nat]
        simp only [Int.natCast_emod, Int.natCast_ediv, Int.natCast_mul, Int.natCast_pow]; rfl
      rw [h1, Int.emod_emod, hW_nat_rel]
      split
      · simp only [Int.add_zero]; rfl
      · rw [Int.add_mul]
        have h96 : (2 ^ 96 : Int) * (2 ^ s : Int) = (2 ^ 32 : Int) * ((2 ^ 64 : Int) * (2 ^ s : Int)) := by grind
        rw [h96, Int.add_mul_ediv_left _ _ (by decide : (2 ^ 32 : Int) ≠ 0),
            Int.add_mul_emod_self_left]
    have hMc := BitVec.toInt_eq_toNat_cond M; have hMl := M.isLt
    split at hMc <;> omega
  -- Prove `g.toNat % 2^21 = ((W * 2^s) % 2^41) / 2^20`!
  have hg_spec : (g.toNat : Int) % 2 ^ 21 = ((W * (2 ^ s : Int)) % 2 ^ 41) / 2 ^ 20 := by
    have hshift : amt.toNat + 10 = s + 12 := by omega
    have hg_nat := ptxFunnelShl_toNat frac lo (amt.toNat + 10) (by omega)
    rw [hshift] at hg_nat
    have hgn : (g.toNat : Int) % 2 ^ 21 =
        ((((lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) * (2 ^ (s + 12) : Int)) / 2 ^ 32) % 2 ^ 21 := by
      have hmod21 : ((((lo.toNat * 2 ^ 32 + frac.toNat) * 2 ^ (s + 12) / 2 ^ 32) % 2 ^ 32) % 2 ^ 21 : Nat) =
          ((lo.toNat * 2 ^ 32 + frac.toNat) * 2 ^ (s + 12) / 2 ^ 32) % 2 ^ 21 := by
        have h32 : 2 ^ 32 = 2 ^ 21 * 2 ^ 11 := by decide
        rw [h32, Nat.mod_mul_right_mod]
      dsimp only [g]
      have hnat_eq : (ptxFunnelShl frac lo (amt.toNat + 10)).toNat % 2 ^ 21 =
          ((lo.toNat * 2 ^ 32 + frac.toNat) * 2 ^ (s + 12) / 2 ^ 32) % 2 ^ 21 := by
        rw [hshift, hg_nat, hmod21]
      have := congrArg (fun x : Nat => (x : Int)) hnat_eq
      simpa [Int.natCast_emod, Int.natCast_ediv, Int.natCast_mul, Int.natCast_pow] using this
    rw [hgn]
    -- `((lo*2^32 + frac) * 2^(s+12)) / 2^32 = ((lo*2^32 + frac) * 2^s) / 2^20`
    have hdiv20 : (((lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) * (2 ^ (s + 12) : Int)) / 2 ^ 32 =
        (((lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) * (2 ^ s : Int)) / 2 ^ 20 := by
      have h12 : (2 ^ (s + 12) : Int) = (2 ^ s : Int) * (2 ^ 12 : Int) := Int.pow_add 2 s 12
      have h32 : (2 ^ 32 : Int) = (2 ^ 20 : Int) * (2 ^ 12 : Int) := by decide
      rw [h12, ← Int.mul_assoc, h32, int_mul_ediv_mul_right _ _ _ (by decide : (0 : Int) < 2 ^ 12)]
    rw [hdiv20]
    -- `(A / 2^20) % 2^21 = (A % 2^41) / 2^20`, and `W * 2^s ≡ (lo*2^32 + frac) * 2^s (mod 2^41)`!
    have hW_mod41 : (W * (2 ^ s : Int)) % 2 ^ 41 =
        (((lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) * (2 ^ s : Int)) % 2 ^ 41 := by
      rw [hW_split, Int.add_assoc, Int.add_mul]
      have h64 : hi.toInt * 2 ^ 64 * (2 ^ s : Int) = (2 ^ 41 : Int) * (hi.toInt * 2 ^ 23 * (2 ^ s : Int)) := by grind
      rw [h64, Int.mul_add_emod_self_left]
      simp [Int.natCast_add, Int.natCast_mul]
    rw [hW_mod41]
    generalize (((lo.toNat * 2 ^ 32 + frac.toNat : Nat) : Int) * (2 ^ s : Int)) = A
    omega
  refine ⟨hk_range.1, hk_range.2, hs_eq, hs_le18, hM_toInt, hg_spec, ?_⟩
  rcases hWs_bounds with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · left; exact ⟨h1, h2, by omega, by omega⟩
  · right; exact ⟨h1, h2, by omega, by omega⟩

/-- Exact integer specification of `ufp64FmaRoundMant`: `((M + 256) / 512) * 256`. -/
private theorem fmaRoundMant_spec (m_lo m_hi : BitVec 32)
    (hM_b : ((2 ^ 61 : Int) ≤ (makeI64 m_lo m_hi).toInt ∧ (makeI64 m_lo m_hi).toInt < (2 ^ 62 : Int)) ∨
            (-(2 ^ 62 : Int) ≤ (makeI64 m_lo m_hi).toInt ∧ (makeI64 m_lo m_hi).toInt < -(2 ^ 61 : Int))) :
    let rm := ufp64FmaRoundMant m_lo m_hi
    rm.toInt = (((makeI64 m_lo m_hi).toInt + 256) / 512) * 256 ∧
    2 ^ 60 ≤ rm.toInt.natAbs ∧ rm.toInt.natAbs ≤ 2 ^ 61 ∧ (rm &&& 0xFF#64) = 0#64 := by
  intro rm
  let M : BitVec 64 := makeI64 m_lo m_hi
  let m64 : BitVec 64 := M + 0x100#64
  have hm64_i : m64.toInt = M.toInt + 256 := by
    have h256 : (0x100#64).toInt = 256 := by decide
    have hb : -(2 ^ 62 : Int) ≤ M.toInt ∧ M.toInt < (2 ^ 62 : Int) := by
      dsimp only [M]; rcases hM_b with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
    dsimp only [m64]
    exact (bv64_add_toInt (by omega) (by rw [h256]; omega)).trans (by rw [h256])
  have hrm_eq : rm.toInt = (((M.toInt + 256) / 512) * 256) := by
    dsimp only [rm, ufp64FmaRoundMant]
    rw [makeI64_toInt]
    have hshl1 : (ptxShrS32 (hi32 m64) 1).toInt = (hi32 m64).toInt / 2 := by
      rw [ptxShrS32_toInt]; rfl
    have hhi_m : (hi32 m64).toInt = m64.toInt / 2 ^ 32 := hi32_toInt m64
    have hlo_m : (lo32 m64).toNat = (m64.toInt % 2 ^ 32).toNat := lo32_toNat m64
    have hm_split := makeI64_toInt (lo32 m64) (hi32 m64)
    rw [makeI64_split] at hm_split
    have hfun := ptxFunnelShr_toNat (lo32 m64) (hi32 m64) 1 (by decide)
    have hand : ((ptxFunnelShr (lo32 m64) (hi32 m64) 1 &&& 0xFFFFFF00#32).toNat : Int) =
        (((ptxFunnelShr (lo32 m64) (hi32 m64) 1).toNat / 256) * 256 : Nat) := by
      have hmask : ∀ v : BitVec 32, (v &&& 0xFFFFFF00#32).toNat = (v.toNat / 256) * 256 := by
        intro v
        have hsum : (v &&& 0xFFFFFF00#32) + (v &&& 0xFF#32) = v := by bv_decide
        have hlo : (v &&& 0xFF#32).toNat = v.toNat % 256 := by
          rw [BitVec.toNat_and, show (0xFF#32).toNat = 2 ^ 8 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
        have hdiv : (v &&& 0xFFFFFF00#32).toNat % 256 = 0 := by
          have h0 : ((v &&& 0xFFFFFF00#32) &&& 0xFF#32) = 0#32 := by bv_decide
          have h0' := congrArg BitVec.toNat h0
          rw [BitVec.toNat_and, show (0xFF#32).toNat = 2 ^ 8 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod] at h0'
          exact h0'
        have hlt := v.isLt; have hlt1 := (v &&& 0xFFFFFF00#32).isLt
        have hadd := congrArg BitVec.toNat hsum; rw [BitVec.toNat_add, hlo] at hadd; omega
      exact congrArg (fun k : Nat => (k : Int)) (hmask _)
    have hhi_c := BitVec.toInt_eq_toNat_cond (hi32 m64)
    have hhi_l := (hi32 m64).isLt
    have hlo_l := (lo32 m64).isLt
    rw [hshl1, hand, hfun, hhi_m, hm64_i]
    rw [hm64_i] at hm_split
    split at hhi_c <;> omega
  have hrm_b : 2 ^ 60 ≤ rm.toInt.natAbs ∧ rm.toInt.natAbs ≤ 2 ^ 61 := by
    have hM_b' : ((2 ^ 61 : Int) ≤ M.toInt ∧ M.toInt < (2 ^ 62 : Int)) ∨
        (-(2 ^ 62 : Int) ≤ M.toInt ∧ M.toInt < -(2 ^ 61 : Int)) := hM_b
    rcases hM_b' with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  have hrm_low : (rm &&& 0xFF#64) = 0#64 :=
    (ufp64_low8_zero_iff rm).mpr (dvd_256_of_mul hrm_eq)
  exact ⟨hrm_eq, hrm_b.1, hrm_b.2, hrm_low⟩

/-! ## Master guard-band rounding theorem (shared across all finite-`e` FMA regimes) -/

/-- Core rounding step of `fma_guard_round_core`, parameterized by plain `rm, X, Q, e_r, q`
so `roundBits_ufp64` never unfolds `ufp64FmaRoundMant` / `ptxFunnelShl` / `ptxBfindShiftAmtS32`. -/
private theorem fma_round_from_X (rm : BitVec 64) (X Q e_r : Int) (q : Rat)
    (hrm_lo : 2 ^ 60 ≤ rm.toInt.natAbs) (hrm_hi : rm.toInt.natAbs ≤ 2 ^ 61)
    (hrm_low : (rm &&& 0xFF#64) = 0#64) (hQ_rm : rm.toInt = Q * 256)
    (her_lo : -1022 ≤ e_r) (her_hi : e_r ≤ 1022)
    (hX_b : ((2 ^ 93 : Int) ≤ X ∧ X < (2 ^ 94 : Int) ∧ 0 < Q) ∨
            (-(2 ^ 94 : Int) ≤ X ∧ X < -(2 ^ 93 : Int) ∧ Q < 0))
    (hX_sep : Q * 2 ^ 41 - 2 ^ 40 < X ∧ X + 2 ^ 19 < Q * 2 ^ 41 + 2 ^ 40)
    (hq_lo_X : (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) ≤ q)
    (hq_hi_X : q < ((X + 2 ^ 19 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52)) :
    q ≠ 0 ∧ (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble ⟨rm, .finite e_r⟩ := by
  have hpow_er_pos : (0 : Rat) < (2 : Rat) ^ (e_r - 52) := RoundInterval.zpow_pos' (by decide) _
  have h241_pos : (0 : Rat) < ((2 ^ 41 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 41)
  have h241_ne : ((2 ^ 41 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt h241_pos
  have hq_sign : (rm.toInt > 0 ∧ 0 < q) ∨ (rm.toInt < 0 ∧ q < 0) := by
    rcases hX_b with ⟨hXlo, _, hQp⟩ | ⟨_, hXhi, hQn⟩
    · left
      have hrmp : rm.toInt > 0 := by omega
      have hXpos : (0 : Rat) < (X : Rat) := by
        have := Rat.intCast_lt_intCast.mpr (show (0 : Int) < X by omega); simpa using this
      have hdiv : (0 : Rat) < (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) :=
        Rat.mul_pos (by rw [Rat.div_def]; exact Rat.mul_pos hXpos (Rat.inv_pos.mpr h241_pos)) hpow_er_pos
      exact ⟨hrmp, rat_lt_of_lt_of_le hdiv hq_lo_X⟩
    · right
      have hrmn : rm.toInt < 0 := by omega
      have hX19neg : ((X + 2 ^ 19 : Int) : Rat) < 0 := by
        have := Rat.intCast_lt_intCast.mpr (show X + 2 ^ 19 < 0 by omega); simpa using this
      have hdiv : ((X + 2 ^ 19 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) < 0 := by
        have h1 := Rat.mul_pos (a := -((X + 2 ^ 19 : Int) : Rat))
          (b := ((2 ^ 41 : Nat) : Rat)⁻¹ * (2 : Rat) ^ (e_r - 52))
          (by grind) (Rat.mul_pos (Rat.inv_pos.mpr h241_pos) hpow_er_pos)
        rw [Rat.div_def, Rat.mul_assoc]; grind
      exact ⟨hrmn, rat_lt_trans hq_hi_X hdiv⟩
  have hq_nz : q ≠ 0 := by
    rcases hq_sign with ⟨_, hp⟩ | ⟨_, hn⟩
    · exact Rat.ne_of_gt hp
    · exact Rat.ne_of_lt hn
  refine ⟨hq_nz, ?_⟩
  apply roundBits_ufp64 hrm_lo hrm_hi hrm_low her_lo her_hi hq_sign
  dsimp only
  let S : Nat := rm.toInt.natAbs / 256
  let x : Rat := (if q < 0 then -q else q) / (2 : Rat) ^ (e_r - 52)
  have hS_eq : (S : Int) = Q.natAbs := by
    dsimp only [S]; rw [hQ_rm, Int.natAbs_mul]; change ((Q.natAbs * 256 / 256 : Nat) : Int) = (Q.natAbs : Int)
    rw [Nat.mul_div_cancel _ (by decide : 0 < 256)]
  have hq_div_lo : (X : Rat) / ((2 ^ 41 : Nat) : Rat) ≤ q / (2 : Rat) ^ (e_r - 52) := by
    have hinv := Rat.inv_pos.mpr hpow_er_pos
    have hne := Rat.ne_of_gt hpow_er_pos
    by_cases heq : (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) = q
    · rw [← heq, Rat.mul_div_cancel hne]; exact Rat.le_refl
    · have hlt : (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) < q := by grind
      have h1 := Rat.mul_lt_mul_of_pos_right hlt hinv
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one, ← Rat.div_def] at h1
      exact Rat.le_of_lt h1
  have hq_div_hi : q / (2 : Rat) ^ (e_r - 52) < ((X + 2 ^ 19 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) := by
    have hinv := Rat.inv_pos.mpr hpow_er_pos
    have hne := Rat.ne_of_gt hpow_er_pos
    have h1 := Rat.mul_lt_mul_of_pos_right hq_hi_X hinv
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one, ← Rat.div_def] at h1
  have h241_half : ((2 ^ 40 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = 1 / 2 := by
    have h41 : ((2 ^ 41 : Nat) : Rat) = 2 * ((2 ^ 40 : Int) : Rat) := by
      have : (2 ^ 41 : Nat) = 2 * (2 ^ 40 : Nat) := by omega
      rw [this, Rat.natCast_mul]; rfl
    rw [h41]; grind
  have hx_strict : (S : Rat) - 1 / 2 < x ∧ x < (S : Rat) + 1 / 2 ∧ ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x := by
    have hdiv_lt : ∀ a b : Int, a < b → (a : Rat) / ((2 ^ 41 : Nat) : Rat) < (b : Rat) / ((2 ^ 41 : Nat) : Rat) := by
      intro a b hab
      rw [Rat.div_def, Rat.div_def]
      exact Rat.mul_lt_mul_of_pos_right (Rat.intCast_lt_intCast.mpr hab) (Rat.inv_pos.mpr h241_pos)
    have hdiv_le : ∀ a b : Int, a ≤ b → (a : Rat) / ((2 ^ 41 : Nat) : Rat) ≤ (b : Rat) / ((2 ^ 41 : Nat) : Rat) := by
      intro a b hab
      by_cases heq : a = b
      · subst heq; exact Rat.le_refl
      · exact Rat.le_of_lt (hdiv_lt a b (by omega))
    rcases hX_b with ⟨hXlo, _, hQ_pos⟩ | ⟨_, hXhi, hQ_neg⟩
    · have hSq : (S : Int) = Q := by omega
      have hSr : (S : Rat) = (Q : Rat) := by rw [← Rat.intCast_natCast, hSq]
      have hq_p : 0 < q := by rcases hq_sign with ⟨_, hp⟩ | ⟨hn, _⟩; exact hp; omega
      have hx_pos : x = q / (2 : Rat) ^ (e_r - 52) := by
        dsimp only [x]; rw [ite_eq_right (Rat.not_lt.mpr (Rat.le_of_lt hq_p))]
      rw [hx_pos, hSr]
      have hlo1 := hdiv_lt (Q * 2 ^ 41 - 2 ^ 40) X hX_sep.1
      have hhi1 := hdiv_lt (X + 2 ^ 19) (Q * 2 ^ 41 + 2 ^ 40) hX_sep.2
      have h52 := hdiv_le (2 ^ 93) X hXlo
      have hQ_sub : ((Q * 2 ^ 41 - 2 ^ 40 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = (Q : Rat) - 1 / 2 := by
        rw [Rat.intCast_sub, Rat.intCast_mul]
        have h41 : ((2 ^ 41 : Int) : Rat) = ((2 ^ 41 : Nat) : Rat) := rfl
        rw [h41]; grind
      have hQ_add : ((Q * 2 ^ 41 + 2 ^ 40 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = (Q : Rat) + 1 / 2 := by
        rw [Rat.intCast_add, Rat.intCast_mul]
        have h41 : ((2 ^ 41 : Int) : Rat) = ((2 ^ 41 : Nat) : Rat) := rfl
        rw [h41]; grind
      have h93 : ((2 ^ 93 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = ((2 ^ 52 : Nat) : Rat) := by
        have h : (2 ^ 93 : Int) = ((2 ^ 52 : Nat) : Int) * ((2 ^ 41 : Nat) : Int) := by omega
        rw [h, Rat.intCast_mul, Rat.intCast_natCast, Rat.intCast_natCast, Rat.mul_div_cancel h241_ne]
      rw [hQ_sub] at hlo1; rw [hQ_add] at hhi1; rw [h93] at h52
      exact ⟨rat_lt_of_lt_of_le hlo1 hq_div_lo, rat_lt_trans hq_div_hi hhi1, by grind⟩
    · have hSq : (S : Int) = -Q := by omega
      have hSr : (S : Rat) = -(Q : Rat) := by rw [← Rat.intCast_natCast, hSq, Rat.intCast_neg]
      have hq_n : q < 0 := by rcases hq_sign with ⟨hp, _⟩ | ⟨_, hn⟩; omega; exact hn
      have hx_neg : x = -(q / (2 : Rat) ^ (e_r - 52)) := by
        dsimp only [x]; rw [ite_eq_left hq_n]; grind
      rw [hx_neg, hSr]
      have hlo1 := hdiv_lt (Q * 2 ^ 41 - 2 ^ 40) X hX_sep.1
      have hhi1 := hdiv_lt (X + 2 ^ 19) (Q * 2 ^ 41 + 2 ^ 40) hX_sep.2
      have h52 := hdiv_lt (X + 2 ^ 19) (-(2 ^ 93 - 2 ^ 39)) (by omega)
      have hQ_sub : ((Q * 2 ^ 41 - 2 ^ 40 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = (Q : Rat) - 1 / 2 := by
        rw [Rat.intCast_sub, Rat.intCast_mul]
        have h41 : ((2 ^ 41 : Int) : Rat) = ((2 ^ 41 : Nat) : Rat) := rfl
        rw [h41]; grind
      have hQ_add : ((Q * 2 ^ 41 + 2 ^ 40 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = (Q : Rat) + 1 / 2 := by
        rw [Rat.intCast_add, Rat.intCast_mul]
        have h41 : ((2 ^ 41 : Int) : Rat) = ((2 ^ 41 : Nat) : Rat) := rfl
        rw [h41]; grind
      have h93 : ((-(2 ^ 93 - 2 ^ 39) : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) = -(((2 ^ 52 : Nat) : Rat) - 1 / 4) := by
        have h : (-(2 ^ 93 - 2 ^ 39) : Int) = -(((2 ^ 52 : Nat) : Int) * ((2 ^ 41 : Nat) : Int) - ((2 ^ 39 : Nat) : Int)) := by omega
        have hq4 : ((2 ^ 39 : Nat) : Rat) / ((2 ^ 41 : Nat) : Rat) = 1 / 4 := by
          have : (2 ^ 41 : Nat) = 4 * (2 ^ 39 : Nat) := by omega
          rw [this, Rat.natCast_mul]; grind
        rw [h, Rat.intCast_neg, Rat.intCast_sub, Rat.intCast_mul,
            Rat.intCast_natCast, Rat.intCast_natCast, Rat.intCast_natCast]; grind
      rw [hQ_sub] at hlo1; rw [hQ_add] at hhi1; rw [h93] at h52
      have ha1 := rat_lt_of_lt_of_le hlo1 hq_div_lo
      have ha2 := rat_lt_trans hq_div_hi hhi1
      have ha3 := rat_lt_trans hq_div_hi h52
      exact ⟨by grind, by grind, by grind⟩
  by_cases hSlt : S < 2 ^ 53
  · rw [ite_eq_left hSlt]
    exact ⟨Or.inl ⟨hx_strict.1, hx_strict.2.1⟩, fun _ => hx_strict.2.2⟩
  · rw [ite_eq_right hSlt]
    have hSeq : S = 2 ^ 53 := by dsimp only [S]; omega
    rw [← hSeq]
    exact ⟨by grind, by grind⟩

/-- Whenever `W = sum.toInt * 2^32 + frac.toNat` approximates exact rational `q` with
`W * 2^(e - 92) ≤ q < (W + 2) * 2^(e - 92)`, and `¬deep ∧ ¬ambiguous ∧ -1022 < e + (1 - s) < 1022`,
the fast-path FMA result `r` is `Valid` and matches `roundBits .binary64 .nearestEven q`! -/
private theorem fma_guard_round_core (sum : BitVec 64) (frac : BitVec 32) (e : Int) (q : Rat)
    (hsum_lo : -(2 ^ 62 : Int) < sum.toInt) (hsum_hi : sum.toInt < (2 ^ 62 : Int))
    (hnd : ¬((hi32 sum + 2048#32).toNat < 4096))
    (hamb : ((((ptxFunnelShl frac (lo32 sum) ((ptxBfindShiftAmtS32 (hi32 sum)).toNat + 10) + 1#32) ^^^
              0x00100000#32) &&& 0x001FFFFE#32) == 0#32) = false)
    (hshort_lo : ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (e - 92) ≤ q)
    (hshort_hi : q < ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) + 2 : Int) : Rat) * (2 : Rat) ^ (e - 92))
    (her_lo : -1022 < e + (1 - ((ptxBfindShiftAmtS32 (hi32 sum) - 2#32).toNat : Int)))
    (her_hi : e + (1 - ((ptxBfindShiftAmtS32 (hi32 sum) - 2#32).toNat : Int)) < 1022) :
    let hi := hi32 sum
    let lo := lo32 sum
    let s := (ptxBfindShiftAmtS32 hi - 2#32).toNat
    let r : Ufp64 := ⟨ufp64FmaRoundMant (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s),
                      .finite (e + (1 - (s : Int)))⟩
    r.Valid ∧ q ≠ 0 ∧ (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble r := by
  intro hi lo s r
  have hnb := fma_norm_bounds sum frac hsum_lo hsum_hi hnd
  rcases hnb with ⟨_, _, _, hs_le18, hM_eq, hg_eq, hWs_b⟩
  let W : Int := sum.toInt * 2 ^ 32 + (frac.toNat : Int)
  let M : BitVec 64 := makeI64 (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s)
  have hM_b : ((2 ^ 61 : Int) ≤ M.toInt ∧ M.toInt < (2 ^ 62 : Int)) ∨
      (-(2 ^ 62 : Int) ≤ M.toInt ∧ M.toInt < -(2 ^ 61 : Int)) := by
    rcases hWs_b with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2⟩
  have hrm := fmaRoundMant_spec (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s) hM_b
  rcases hrm with ⟨hrm_eq, hrm_lo, hrm_hi, hrm_low⟩
  let e_r : Int := e + (1 - (s : Int))
  have her_lo' : -1022 < e + (1 - (s : Int)) := her_lo
  have her_hi' : e + (1 - (s : Int)) < 1022 := her_hi
  have hr_valid : r.Valid := by
    unfold Ufp64.Valid; dsimp only [r]
    exact ⟨hrm_lo, hrm_hi, hrm_low, by omega, by omega, fun h => by omega, fun h => by omega⟩
  let X : Int := W * (2 ^ s : Int)
  let Q : Int := (M.toInt + 256) / 512
  have hg_cases := guard_not_ambiguous_spec hamb
  have hX_sep : Q * 2 ^ 41 - 2 ^ 40 < X ∧ X + 2 ^ 19 < Q * 2 ^ 41 + 2 ^ 40 := by
    have hM_div : M.toInt = X / 2 ^ 32 := hM_eq
    have hQ_X : Q = (X + 2 ^ 40) / 2 ^ 41 := by
      dsimp only [Q]; rw [hM_div]
      have h1 : X / 2 ^ 32 + 256 = (X + 2 ^ 40) / 2 ^ 32 := by omega
      rw [h1, Int.ediv_ediv_of_nonneg (by decide : (0 : Int) ≤ 2 ^ 32)]
      rfl
    have hg_int : (X % 2 ^ 41) / 2 ^ 20 ≤ 2 ^ 20 - 2 ∨ 2 ^ 20 + 1 ≤ (X % 2 ^ 41) / 2 ^ 20 := by
      have h1 : ((ptxFunnelShl frac (lo32 sum) ((ptxBfindShiftAmtS32 (hi32 sum)).toNat + 10)).toNat : Int) % 2 ^ 21 =
          (X % 2 ^ 41) / 2 ^ 20 := hg_eq
      omega
    have hdm := Int.mul_ediv_add_emod X (2 ^ 41 : Int)
    have hmod0 := Int.emod_nonneg X (by decide : (2 ^ 41 : Int) ≠ 0)
    have hmod1 := Int.emod_lt_of_pos X (by decide : (0 : Int) < 2 ^ 41)
    rcases hg_int with hlo_g | hhi_g
    · have hmod_hi : X % 2 ^ 41 < 2 ^ 40 - 2 ^ 20 := by omega
      have hQ_eq : Q = X / 2 ^ 41 := by rw [hQ_X]; omega
      rw [hQ_eq]; omega
    · have hmod_lo : 2 ^ 40 + 2 ^ 20 ≤ X % 2 ^ 41 := by omega
      have hQ_eq : Q = X / 2 ^ 41 + 1 := by rw [hQ_X]; omega
      rw [hQ_eq]; omega
  have h2s_le : (2 ^ s : Int) ≤ 2 ^ 18 := two_pow_le hs_le18
  have hpow_er_pos : (0 : Rat) < (2 : Rat) ^ (e_r - 52) := RoundInterval.zpow_pos' (by decide) _
  have hpow_e92_eq : (2 : Rat) ^ (e - 92) =
      (2 : Rat) ^ (e_r - 52) * ((2 ^ s : Nat) : Rat) / ((2 ^ 41 : Nat) : Rat) := by
    have hexp : e - 92 = (e_r - 52) + ((s : Int) - 41) := by dsimp only [e_r]; omega
    have hs41 : (2 : Rat) ^ ((s : Int) - 41) = ((2 ^ s : Nat) : Rat) / ((2 ^ 41 : Nat) : Rat) := by
      rw [RoundInterval.zpow_sub' (by decide), show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
          RoundInterval.zpow_natCast', show (41 : Int) = ((41 : Nat) : Int) from rfl,
          RoundInterval.zpow_natCast']
    rw [hexp, RoundInterval.zpow_add' (by decide), hs41]; grind
  have h241_pos : (0 : Rat) < ((2 ^ 41 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 41)
  have h2s_c : ((2 ^ s : Int) : Rat) = ((2 ^ s : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  have hq_lo_X : (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) ≤ q := by
    have h1 : ((W : Int) : Rat) * (2 : Rat) ^ (e - 92) =
        (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) := by
      dsimp only [X]; rw [Rat.intCast_mul, h2s_c, hpow_e92_eq]; grind
    rwa [← h1]
  have hq_hi_X : q < ((X + 2 ^ 19 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) := by
    have h2 : (W + 2) * (2 ^ s : Int) ≤ X + 2 ^ 19 := by
      dsimp only [X]; rw [Int.add_mul]; omega
    have h2r : (((W + 2) * (2 ^ s : Int) : Int) : Rat) ≤ ((X + 2 ^ 19 : Int) : Rat) :=
      Rat.intCast_le_intCast.mpr h2
    have h1 : ((W + 2 : Int) : Rat) * (2 : Rat) ^ (e - 92) =
        (((W + 2) * (2 ^ s : Int) : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) := by
      rw [Rat.intCast_mul, h2s_c, hpow_e92_eq]; grind
    have hstep : (((W + 2) * (2 ^ s : Int) : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) ≤
        ((X + 2 ^ 19 : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) := by
      have hc_pos : (0 : Rat) < ((2 ^ 41 : Nat) : Rat)⁻¹ * (2 : Rat) ^ (e_r - 52) :=
        Rat.mul_pos (Rat.inv_pos.mpr h241_pos) hpow_er_pos
      by_cases heq : (((W + 2) * (2 ^ s : Int) : Int) : Rat) = ((X + 2 ^ 19 : Int) : Rat)
      · rw [heq]; exact Rat.le_refl
      · have hlt : (((W + 2) * (2 ^ s : Int) : Int) : Rat) < ((X + 2 ^ 19 : Int) : Rat) := by grind
        have := Rat.mul_lt_mul_of_pos_right hlt hc_pos
        rw [Rat.div_def, Rat.div_def, Rat.mul_assoc, Rat.mul_assoc]
        exact Rat.le_of_lt this
    rw [h1] at hshort_hi
    exact rat_lt_of_lt_of_le hshort_hi hstep
  have hX_b : ((2 ^ 93 : Int) ≤ X ∧ X < (2 ^ 94 : Int) ∧ 0 < Q) ∨
      (-(2 ^ 94 : Int) ≤ X ∧ X < -(2 ^ 93 : Int) ∧ Q < 0) := by
    have hWs_X : ((2 ^ 93 : Int) ≤ X ∧ X < (2 ^ 94 : Int) ∧ (2 ^ 61 : Int) ≤ M.toInt ∧ M.toInt < (2 ^ 62 : Int)) ∨
        (-(2 ^ 94 : Int) ≤ X ∧ X < -(2 ^ 93 : Int) ∧ -(2 ^ 62 : Int) ≤ M.toInt ∧ M.toInt < -(2 ^ 61 : Int)) := hWs_b
    rcases hWs_X with ⟨h1, h2, h3, _⟩ | ⟨h1, h2, _, h4⟩
    · exact Or.inl ⟨h1, h2, by dsimp only [Q]; omega⟩
    · exact Or.inr ⟨h1, h2, by dsimp only [Q]; omega⟩
  have hres := fma_round_from_X (ufp64FmaRoundMant (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s))
    X Q e_r q hrm_lo hrm_hi hrm_low hrm_eq (by dsimp only [e_r]; omega) (by dsimp only [e_r]; omega)
    hX_b hX_sep hq_lo_X hq_hi_X
  exact ⟨hr_valid, hres.1, hres.2⟩

/-- Clean wrapper around `fma_guard_round_core` directly in terms of `ufp64FmaPack` and `ufp64FmaCold1Of`. -/
private theorem fma_pack_correct (sf : BitVec 64 × BitVec 32) (e : Int) (q : Rat)
    (hsum_lo : -(2 ^ 62 : Int) < sf.1.toInt) (hsum_hi : sf.1.toInt < (2 ^ 62 : Int))
    (hcold : ufp64FmaCold1Of sf (.finite e) = false)
    (hshort_lo : ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (e - 92) ≤ q)
    (hshort_hi : q < ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) + 2 : Int) : Rat) * (2 : Rat) ^ (e - 92)) :
    (ufp64FmaPack sf (.finite e)).Valid ∧ q ≠ 0 ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble (ufp64FmaPack sf (.finite e)) := by
  unfold ufp64FmaCold1Of at hcold
  simp only [Bool.or_eq_false_iff, Bool.not_eq_false', Exp.add, Exp.absLt, decide_eq_true_eq] at hcold
  rcases hcold with ⟨⟨hamb, hdeep_f⟩, hrange⟩
  have hnd : ¬((hi32 sf.1 + 2048#32).toNat < 4096) := decide_eq_false_iff_not.mp hdeep_f
  unfold ufp64FmaPack
  simp only [Exp.add]
  exact fma_guard_round_core sf.1 sf.2 e q hsum_lo hsum_hi hnd hamb hshort_lo hshort_hi hrange.1 hrange.2

/-! ## IEEEFloat `Spec.fma` finite reduction helper -/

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

/-! ## Exponent helpers for `ufp64_fma` -/

private theorem exp_fma_pexp_inf_or_nan {ea eb ec : Exp}
    (h : ea = .posInf ∨ ea = .nan ∨ eb = .posInf ∨ eb = .nan ∨ ec = .posInf ∨ ec = .nan) :
    let p_exp := (ea.add eb).add (.finite 4)
    let e := p_exp.maxNaN ec
    e = .posInf ∨ e = .nan := by
  cases ea <;> cases eb <;> cases ec <;> simp [Exp.add, Exp.maxNaN] at h ⊢

private theorem exp_fma_pexp_negInf {ea eb : Exp}
    (hno : ¬(ea = .posInf ∨ ea = .nan ∨ eb = .posInf ∨ eb = .nan))
    (hzero : ea = .negInf ∨ eb = .negInf) :
    (ea.add eb).add (.finite 4) = .negInf := by
  cases ea <;> cases eb <;> simp [Exp.add] at hno hzero ⊢

private theorem mulHi96_sign_eq (am bm : BitVec 64)
    (ha_lo : 2 ^ 60 ≤ am.toInt.natAbs) (ha_hi : am.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ bm.toInt.natAbs) (hb_hi : bm.toInt.natAbs ≤ 2 ^ 61) :
    (ufp64MulHi96 am bm).top.msb = (am.msb != bm.msb) := by
  have hspec := ufp64MulHi96_spec am bm ha_lo ha_hi hb_lo hb_hi
  rw [BitVec.msb_eq_toInt, BitVec.msb_eq_toInt, BitVec.msb_eq_toInt]
  by_cases ha_n : am.toInt < 0 <;> by_cases hb_n : bm.toInt < 0
  · have hp : am.toInt * bm.toInt > 0 := Int.mul_pos_of_neg_of_neg ha_n hb_n
    have htop := (hspec.2.2.1 hp).1
    have hnn : ¬((ufp64MulHi96 am bm).top.toInt < 0) := by omega
    simp [ha_n, hb_n, hnn]
  · have hn : am.toInt * bm.toInt < 0 := Int.mul_neg_of_neg_of_pos ha_n (by omega)
    have htop := (hspec.2.2.2 hn).2
    have hneg : (ufp64MulHi96 am bm).top.toInt < 0 := by omega
    simp [ha_n, hb_n, hneg]
  · have hn : am.toInt * bm.toInt < 0 := Int.mul_neg_of_pos_of_neg (by omega) hb_n
    have htop := (hspec.2.2.2 hn).2
    have hneg : (ufp64MulHi96 am bm).top.toInt < 0 := by omega
    simp [ha_n, hb_n, hneg]
  · have hp : am.toInt * bm.toInt > 0 := Int.mul_pos (by omega) (by omega)
    have htop := (hspec.2.2.1 hp).1
    have hnn : ¬((ufp64MulHi96 am bm).top.toInt < 0) := by omega
    simp [ha_n, hb_n, hnn]

private theorem ufp64_valid_abs {u : Ufp64} (hu : u.Valid) (hnn : u.exp ≠ .nan) :
    2 ^ 60 ≤ u.m.toInt.natAbs ∧ u.m.toInt.natAbs ≤ 2 ^ 61 := by
  unfold Ufp64.Valid at hu; cases he : u.exp <;> rw [he] at hu
  · exact ⟨hu.1, hu.2.1⟩
  · exact ⟨hu.1, hu.2.1⟩
  · exact ⟨hu.1, hu.2.1⟩
  · exact absurd he hnn

private theorem ufp64_finite_or_zero_props {u : Ufp64} (hu : u.Valid)
    (hno : ¬(u.exp = .posInf ∨ u.exp = .nan)) :
    Bits.isFinite (f := Format.binary64) (ufp64ToDouble u) = true ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).sign = u.m.msb ∧
    (u.exp = .negInf → (decode (f := Format.binary64) (ufp64ToDouble u)).rat = 0) := by
  cases he : u.exp
  · have hf := ufp64ToDouble_finite_isFinite hu he
    have hsign : (decode (f := Format.binary64) (ufp64ToDouble u)).sign =
        Bits.sign (f := Format.binary64) (ufp64ToDouble u) := by
      rw [decode_eq_decodeFields]; unfold decodeFields
      split
      · split <;> rfl
      · rfl
    exact ⟨hf.1, hsign.trans hf.2.2, fun h => by cases h⟩
  · have hz := ufp64ToDouble_zero_props hu he
    exact ⟨hz.1, by rw [hz.2.1]; rfl, fun _ => hz.2.2⟩
  · exfalso; exact hno (Or.inl he)
  · exfalso; exact hno (Or.inr he)

/-! ## Shortfall bounds for the three finite-`e` regimes -/

private theorem int_ediv_bounds (a d : Int) (hd : 0 < d) :
    (a / d) * d ≤ a ∧ a < (a / d + 1) * d := by
  have hdm := Int.mul_ediv_add_emod a d
  have hmod0 := Int.emod_nonneg a (Int.ne_of_gt hd)
  have hmod1 := Int.emod_lt_of_pos a hd
  rw [Int.add_mul, Int.one_mul, Int.mul_comm (a / d) d]
  omega

private theorem shortfall_swap_bounds (P M R C D : Int) (_hD : 0 < D) (hR0 : 0 ≤ R) (hR1 : R < 2 ^ 32)
    (qP qM : Int) (hqP_lo : qP * D ≤ P * 2 ^ 32) (hqP_hi : P * 2 ^ 32 < (qP + 1) * D)
    (hqM_lo : qM * D ≤ M) (hqM_hi : M ≤ qM * D + (D - 1)) :
    (C * 2 ^ 32 + qP + qM) * (D * 2 ^ 32) ≤ C * 2 ^ 32 * (D * 2 ^ 32) + (P * 2 ^ 64 + M * 2 ^ 32 + R) ∧
    C * 2 ^ 32 * (D * 2 ^ 32) + (P * 2 ^ 64 + M * 2 ^ 32 + R) < (C * 2 ^ 32 + qP + qM + 2) * (D * 2 ^ 32) := by
  have h1 := Int.mul_le_mul_of_nonneg_right hqP_lo (by decide : (0 : Int) ≤ 2 ^ 32)
  have h2 := Int.mul_le_mul_of_nonneg_right hqM_lo (by decide : (0 : Int) ≤ 2 ^ 32)
  have h3 := Int.mul_lt_mul_of_pos_right hqP_hi (by decide : (0 : Int) < 2 ^ 32)
  have h4 := Int.mul_le_mul_of_nonneg_right hqM_hi (by decide : (0 : Int) ≤ 2 ^ 32)
  constructor <;> grind

private theorem shortfall_noswap_bounds (P M R C D : Int) (hD : 0 < D) (hR0 : 0 ≤ R) (hR1 : R < 2 ^ 32)
    (qC : Int) (hqC_lo : qC * D ≤ C * 2 ^ 32) (hqC_hi : C * 2 ^ 32 < (qC + 1) * D) :
    (P * 2 ^ 32 + qC + M) * (D * 2 ^ 32) ≤ (P * 2 ^ 64 + M * 2 ^ 32 + R) * D + (C * 2 ^ 32) * 2 ^ 32 ∧
    (P * 2 ^ 64 + M * 2 ^ 32 + R) * D + (C * 2 ^ 32) * 2 ^ 32 < (P * 2 ^ 32 + qC + M + 2) * (D * 2 ^ 32) := by
  have h1 := Int.mul_le_mul_of_nonneg_right hqC_lo (by decide : (0 : Int) ≤ 2 ^ 32)
  have h2 := Int.mul_nonneg hR0 (Int.le_of_lt hD)
  have h3 := Int.mul_lt_mul_of_pos_right hqC_hi (by decide : (0 : Int) < 2 ^ 32)
  have h4 := Int.mul_lt_mul_of_pos_right hR1 hD
  constructor <;> grind

private theorem shortfall_add_bound (a b : Int) (n : Nat)
    (h : (a.natAbs ≤ 2 ^ 61 ∧ b.natAbs ≤ 2 ^ 58) ∨ (a.natAbs ≤ 2 ^ 58 ∧ b.natAbs ≤ 2 ^ 61)) :
    -(2 ^ 62 - 2 : Int) ≤ a + b / (2 ^ n : Int) ∧ a + b / (2 ^ n : Int) ≤ (2 ^ 62 - 3 : Int) := by
  have h2n := two_pow_pos n
  have hge1 : (1 : Int) ≤ (2 ^ n : Int) := two_pow_le (Nat.zero_le n)
  have hdiv_b : -(b.natAbs : Int) ≤ b / (2 ^ n : Int) ∧ b / (2 ^ n : Int) ≤ (b.natAbs : Int) :=
    ⟨Int.le_ediv_of_mul_le h2n (by
       have := Int.mul_le_mul_of_nonpos_left (by omega : -(b.natAbs : Int) ≤ 0) hge1; omega),
     Int.ediv_le_of_le_mul h2n (by
       have := Int.mul_le_mul_of_nonneg_left hge1 (by omega : (0 : Int) ≤ (b.natAbs : Int)); omega)⟩
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega

private theorem fma_shortfall_all_finite (am bm cm : BitVec 64) (ea eb ec : Int)
    (ha_lo : 2 ^ 60 ≤ am.toInt.natAbs) (ha_hi : am.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ bm.toInt.natAbs) (hb_hi : bm.toInt.natAbs ≤ 2 ^ 61)
    (hc_hi : cm.toInt.natAbs ≤ 2 ^ 61) :
    let x := ufp64MulHi96 am bm
    let p := x.top
    let p_exp : Int := ea + eb + 4
    let swap : Bool := decide (p_exp - ec < 0)
    let n : Nat := (p_exp - ec).natAbs
    let small := if swap then p else cm
    let big := if swap then cm else p
    let sf := ufp64Fma96Sum big small x.mid n swap
    let sum := sf.1
    let frac := sf.2
    let e : Int := max p_exp ec
    let q : Rat := ((am.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
                   ((bm.toInt : Rat) * (2 : Rat) ^ (eb - 60)) +
                   (cm.toInt : Rat) * (2 : Rat) ^ (ec - 60);
    -(2 ^ 62 : Int) < sum.toInt ∧ sum.toInt < (2 ^ 62 : Int) ∧
    ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (e - 92) ≤ q ∧
    q < ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) + 2 : Int) : Rat) * (2 : Rat) ^ (e - 92) := by
  intro x p p_exp swap n small big
  have hmul := ufp64MulHi96_spec am bm ha_lo ha_hi hb_lo hb_hi
  have hp_hi : p.toInt.natAbs ≤ 2 ^ 58 := by
    have hab_nz : am.toInt * bm.toInt ≠ 0 := Int.mul_ne_zero (by omega) (by omega)
    by_cases hpos : am.toInt * bm.toInt > 0
    · have h1 : (2 ^ 56 : Int) ≤ p.toInt ∧ p.toInt ≤ 2 ^ 58 := hmul.2.2.1 hpos; omega
    · have h1 : -(2 ^ 58 : Int) ≤ p.toInt ∧ p.toInt ≤ -(2 ^ 56 : Int) := hmul.2.2.2 (by omega); omega
  let rem_p : Int := am.toInt * bm.toInt - (p.toInt * 2 ^ 64 + (x.mid.toNat : Int) * 2 ^ 32)
  have hrem_p : 0 ≤ rem_p ∧ rem_p < 2 ^ 32 := ⟨hmul.1, hmul.2.1⟩
  have hbig_hi : big.toInt.natAbs ≤ 2 ^ 61 := by
    dsimp only [big]; split; exact hc_hi; exact Nat.le_trans hp_hi (by decide)
  have hsm_hi : small.toInt.natAbs ≤ 2 ^ 61 := by
    dsimp only [small]; split; exact Nat.le_trans hp_hi (by decide); exact hc_hi
  have h2n := two_pow_pos n
  have hbound : -(2 ^ 62 - 2 : Int) ≤ big.toInt + small.toInt / (2 ^ n : Int) ∧
      big.toInt + small.toInt / (2 ^ n : Int) ≤ (2 ^ 62 - 3 : Int) :=
    shortfall_add_bound big.toInt small.toInt n (by
      dsimp only [big, small]; split
      · exact Or.inl ⟨hc_hi, hp_hi⟩
      · exact Or.inr ⟨hp_hi, hc_hi⟩)
  have h96 := fma96Sum_spec big small x.mid n swap hbig_hi hsm_hi hbound
  dsimp only
  let sum := (ufp64Fma96Sum big small x.mid n swap).1
  let frac := (ufp64Fma96Sum big small x.mid n swap).2
  let e : Int := max p_exp ec
  let q : Rat := ((am.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
                 ((bm.toInt : Rat) * (2 : Rat) ^ (eb - 60)) +
                 (cm.toInt : Rat) * (2 : Rat) ^ (ec - 60)
  have hsum_lo : -(2 ^ 62 : Int) < sum.toInt := h96.1
  have hsum_hi : sum.toInt < (2 ^ 62 : Int) := h96.2.1
  have hW_eq : sum.toInt * 2 ^ 32 + (frac.toNat : Int) =
      big.toInt * 2 ^ 32 + (small.toInt * 2 ^ 32) / (2 ^ n : Int) +
      ((x.mid.toNat / 2 ^ (if swap then n else 0) : Nat) : Int) := h96.2.2
  refine ⟨hsum_lo, hsum_hi, ?_⟩
  -- Rewrite `q` in terms of `am*bm` at `p_exp - 124` and `cm` at `ec - 60`, then scale by `2^(n + 32)`!
  have hab_pow : (2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60) =
      (2 : Rat) ^ (p_exp - 92) / ((2 ^ 32 : Nat) : Rat) := by
    have hexp : (ea - 60) + (eb - 60) = (p_exp - 92) - (32 : Int) := by dsimp only [p_exp]; omega
    rw [← RoundInterval.zpow_add' (by decide), hexp, RoundInterval.zpow_sub' (by decide),
        show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
        show (32 : Int) = ((32 : Nat) : Int) from rfl, RoundInterval.zpow_natCast']
  have hab_rat : ((am.toInt : Rat) * (2 : Rat) ^ (ea - 60)) * ((bm.toInt : Rat) * (2 : Rat) ^ (eb - 60)) =
      ((am.toInt * bm.toInt : Int) : Rat) / ((2 ^ 32 : Nat) : Rat) * (2 : Rat) ^ (p_exp - 92) := by
    rw [Rat.intCast_mul]; exact rat_prod_scale hab_pow
  have hcm_rat : (cm.toInt : Rat) * (2 : Rat) ^ (ec - 60) =
      ((cm.toInt * 2 ^ 32 : Int) : Rat) * (2 : Rat) ^ (ec - 92) := by
    have hexp : ec - 60 = (ec - 92) + (32 : Int) := by omega
    rw [hexp, RoundInterval.zpow_add' (by decide), Rat.intCast_mul]
    have h32 : (2 : Rat) ^ (32 : Int) = ((2 ^ 32 : Int) : Rat) := by
      rw [show (32 : Int) = ((32 : Nat) : Int) from rfl, show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
          RoundInterval.zpow_natCast', Rat.intCast_pow]; rfl
    rw [h32, Rat.mul_comm ((2 : Rat) ^ (ec - 92)), ← Rat.mul_assoc]
  have hpow_e92_pos : (0 : Rat) < (2 : Rat) ^ (e - 92) := RoundInterval.zpow_pos' (by decide) _
  have hD_pos : (0 : Rat) < ((2 ^ (n + 32) : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos _)
  have hD_split : ((2 ^ (n + 32) : Nat) : Rat) = ((2 ^ n : Nat) : Rat) * ((2 ^ 32 : Nat) : Rat) := by
    rw [Nat.pow_add, Rat.natCast_mul]
  have h232_ne : ((2 ^ 32 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 32))
  have h2n_ne : ((2 ^ n : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n))
  have h2n_c : ((2 ^ n : Int) : Rat) = ((2 ^ n : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  have h232_c : ((2 ^ 32 : Int) : Rat) = ((2 ^ 32 : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  let W : Int := sum.toInt * 2 ^ 32 + (frac.toNat : Int)
  -- Helper: from integer bounds `W * 2^(n+32) ≤ E_int < (W + 2) * 2^(n+32)` and `q = E_int / 2^(n+32) * 2^(e-92)`
  have hfrom_int : ∀ E_int : Int,
      q = (E_int : Rat) / ((2 ^ (n + 32) : Nat) : Rat) * (2 : Rat) ^ (e - 92) →
      W * ((2 ^ n : Int) * 2 ^ 32) ≤ E_int →
      E_int < (W + 2) * ((2 ^ n : Int) * 2 ^ 32) →
      (W : Rat) * (2 : Rat) ^ (e - 92) ≤ q ∧ q < ((W + 2 : Int) : Rat) * (2 : Rat) ^ (e - 92) := by
    intro E_int hqE hloE hhiE
    have hD_int : (((2 ^ n : Int) * 2 ^ 32 : Int) : Rat) = ((2 ^ (n + 32) : Nat) : Rat) := by
      rw [Rat.intCast_mul, h2n_c, h232_c, hD_split]
    have hD_ne := Rat.ne_of_gt hD_pos
    have hlo_r : (W : Rat) * ((2 ^ (n + 32) : Nat) : Rat) ≤ (E_int : Rat) := by
      have := Rat.intCast_le_intCast.mpr hloE; rwa [Rat.intCast_mul, hD_int] at this
    have hhi_r : (E_int : Rat) < ((W + 2 : Int) : Rat) * ((2 ^ (n + 32) : Nat) : Rat) := by
      have := Rat.intCast_lt_intCast.mpr hhiE; rwa [Rat.intCast_mul, hD_int] at this
    have hscale_pos : (0 : Rat) < ((2 ^ (n + 32) : Nat) : Rat)⁻¹ * (2 : Rat) ^ (e - 92) :=
      Rat.mul_pos (Rat.inv_pos.mpr hD_pos) hpow_e92_pos
    rw [hqE, Rat.div_def, Rat.mul_assoc]
    constructor
    · by_cases heq : (W : Rat) * ((2 ^ (n + 32) : Nat) : Rat) = (E_int : Rat)
      · rw [← heq, Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ (n + 32) : Nat) : Rat),
            Rat.mul_inv_cancel _ hD_ne, Rat.one_mul]; exact Rat.le_refl
      · have hlt : (W : Rat) * ((2 ^ (n + 32) : Nat) : Rat) < (E_int : Rat) := rat_lt_of_le_of_ne hlo_r heq
        have h1 := Rat.mul_lt_mul_of_pos_right hlt hscale_pos
        rw [Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ (n + 32) : Nat) : Rat),
            Rat.mul_inv_cancel _ hD_ne, Rat.one_mul] at h1
        exact Rat.le_of_lt h1
    · have h1 := Rat.mul_lt_mul_of_pos_right hhi_r hscale_pos
      rwa [Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ (n + 32) : Nat) : Rat),
           Rat.mul_inv_cancel _ hD_ne, Rat.one_mul] at h1
  by_cases hsw : p_exp - ec < 0
  · -- `swap = true`: `e = ec`, `p_exp = ec - n`, `big = cm`, `small = p`
    have hswap_t : swap = true := decide_eq_true hsw
    have he_eq : e = ec := by dsimp only [e]; omega
    have hp_sub : p_exp - 92 = (e - 92) - (n : Int) := by dsimp only [n]; omega
    have hpow_p : (2 : Rat) ^ (p_exp - 92) = (2 : Rat) ^ (e - 92) / ((2 ^ n : Nat) : Rat) := by
      rw [hp_sub, RoundInterval.zpow_sub' (by decide),
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    let E_int : Int := (cm.toInt * 2 ^ 32) * ((2 ^ n : Int) * 2 ^ 32) + am.toInt * bm.toInt
    have hW_sw : W = cm.toInt * 2 ^ 32 + (p.toInt * 2 ^ 32) / (2 ^ n : Int) +
        ((x.mid.toNat / 2 ^ n : Nat) : Int) := by
      dsimp only [W]; rw [hW_eq]; simp only [big, small, hswap_t, ↓reduceIte]
    have hab_eq : am.toInt * bm.toInt = p.toInt * 2 ^ 64 + (x.mid.toNat : Int) * 2 ^ 32 + rem_p := by
      dsimp only [rem_p]; omega
    have hqP := int_ediv_bounds (p.toInt * 2 ^ 32) (2 ^ n : Int) h2n
    have hqM_lo : ((x.mid.toNat / 2 ^ n : Nat) : Int) * (2 ^ n : Int) ≤ (x.mid.toNat : Int) := by
      have h1 : (x.mid.toNat / 2 ^ n) * 2 ^ n ≤ x.mid.toNat := Nat.div_mul_le_self _ _
      have h2 := Int.ofNat_le.mpr h1; simpa [Int.natCast_mul, Int.natCast_pow] using h2
    have hqM_hi : (x.mid.toNat : Int) ≤ ((x.mid.toNat / 2 ^ n : Nat) : Int) * (2 ^ n : Int) + ((2 ^ n : Int) - 1) := by
      have h1 : x.mid.toNat = (x.mid.toNat / 2 ^ n) * 2 ^ n + x.mid.toNat % 2 ^ n :=
        (Nat.div_add_mod' _ _).symm
      have h2 : x.mid.toNat % 2 ^ n < 2 ^ n := Nat.mod_lt _ (Nat.two_pow_pos n)
      have h3 : (x.mid.toNat : Int) = ((x.mid.toNat / 2 ^ n : Nat) : Int) * (2 ^ n : Int) + ((x.mid.toNat % 2 ^ n : Nat) : Int) := by
        have := congrArg (fun k : Nat => (k : Int)) h1
        simpa [Int.natCast_add, Int.natCast_mul, Int.natCast_pow] using this
      have h4 : ((x.mid.toNat % 2 ^ n : Nat) : Int) ≤ (2 ^ n : Int) - 1 := by
        have := Int.ofNat_lt.mpr h2
        rw [Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl] at this; omega
      rw [h3]; exact Int.add_le_add_left h4 _
    have hbnds := shortfall_swap_bounds p.toInt (x.mid.toNat : Int) rem_p cm.toInt (2 ^ n : Int)
      h2n hrem_p.1 hrem_p.2 _ _ hqP.1 hqP.2 hqM_lo hqM_hi
    apply hfrom_int E_int
    · dsimp only [q, E_int]
      rw [hab_rat, hcm_rat, hpow_p, he_eq, hD_split]
      simp only [Rat.intCast_add, Rat.intCast_mul, h2n_c, h232_c]
      exact rat_swap_field ((am.toInt : Rat) * (bm.toInt : Rat)) (cm.toInt : Rat) _ _ _ h232_ne h2n_ne
    · rw [hW_sw]; dsimp only [E_int]; rw [hab_eq]; exact hbnds.1
    · rw [hW_sw]; dsimp only [E_int]; rw [hab_eq]; exact hbnds.2
  · -- `swap = false`: `e = p_exp`, `ec = p_exp - n`, `big = p`, `small = cm`
    have hswap_f : swap = false := decide_eq_false hsw
    have he_eq : e = p_exp := by dsimp only [e]; omega
    have hc_sub : ec - 92 = (e - 92) - (n : Int) := by dsimp only [n]; omega
    have hpow_c : (2 : Rat) ^ (ec - 92) = (2 : Rat) ^ (e - 92) / ((2 ^ n : Nat) : Rat) := by
      rw [hc_sub, RoundInterval.zpow_sub' (by decide),
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    let E_int : Int := am.toInt * bm.toInt * (2 ^ n : Int) + (cm.toInt * 2 ^ 32) * 2 ^ 32
    have hW_sw : W = p.toInt * 2 ^ 32 + (cm.toInt * 2 ^ 32) / (2 ^ n : Int) + (x.mid.toNat : Int) := by
      dsimp only [W]; rw [hW_eq]; simp only [big, small, hswap_f, Bool.false_eq_true, ↓reduceIte,
        Nat.pow_zero, Nat.div_one]
    have hab_eq : am.toInt * bm.toInt = p.toInt * 2 ^ 64 + (x.mid.toNat : Int) * 2 ^ 32 + rem_p := by
      dsimp only [rem_p]; omega
    have hqC := int_ediv_bounds (cm.toInt * 2 ^ 32) (2 ^ n : Int) h2n
    have hbnds := shortfall_noswap_bounds p.toInt (x.mid.toNat : Int) rem_p cm.toInt (2 ^ n : Int)
      h2n hrem_p.1 hrem_p.2 _ hqC.1 hqC.2
    apply hfrom_int E_int
    · dsimp only [q, E_int]
      rw [hab_rat, hcm_rat, hpow_c, he_eq, hD_split]
      simp only [Rat.intCast_add, Rat.intCast_mul, h2n_c, h232_c]
      exact rat_noswap_field ((am.toInt : Rat) * (bm.toInt : Rat)) (cm.toInt : Rat) _ _ _ h232_ne h2n_ne
    · rw [hW_sw]; dsimp only [E_int]; rw [hab_eq]; exact hbnds.1
    · rw [hW_sw]; dsimp only [E_int]; rw [hab_eq]; exact hbnds.2

/-- Shortfall bound when `p_exp = .finite (ea + eb + 4)` and `c = ±0` (`c.exp = .negInf`,
so `swap = false`, `n ≥ 96`). -/
private theorem fma_shortfall_c_zero (am bm cm : BitVec 64) (ea eb : Int) (n : Nat) (hn : 96 ≤ n)
    (ha_lo : 2 ^ 60 ≤ am.toInt.natAbs) (ha_hi : am.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ bm.toInt.natAbs) (hb_hi : bm.toInt.natAbs ≤ 2 ^ 61)
    (hc_hi : cm.toInt.natAbs ≤ 2 ^ 61) :
    let x := ufp64MulHi96 am bm
    let sf := ufp64Fma96Sum x.top cm x.mid n false
    let sum := sf.1
    let frac := sf.2
    let e : Int := ea + eb + 4
    let q : Rat := ((am.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
                   ((bm.toInt : Rat) * (2 : Rat) ^ (eb - 60)) + 0;
    -(2 ^ 62 : Int) < sum.toInt ∧ sum.toInt < (2 ^ 62 : Int) ∧
    ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (e - 92) ≤ q ∧
    q < ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) + 2 : Int) : Rat) * (2 : Rat) ^ (e - 92) := by
  intro x
  have hmul := ufp64MulHi96_spec am bm ha_lo ha_hi hb_lo hb_hi
  have hp_hi : x.top.toInt.natAbs ≤ 2 ^ 58 := by
    have hab_nz : am.toInt * bm.toInt ≠ 0 := Int.mul_ne_zero (by omega) (by omega)
    by_cases hpos : am.toInt * bm.toInt > 0
    · have h1 : (2 ^ 56 : Int) ≤ x.top.toInt ∧ x.top.toInt ≤ 2 ^ 58 := hmul.2.2.1 hpos; omega
    · have h1 : -(2 ^ 58 : Int) ≤ x.top.toInt ∧ x.top.toInt ≤ -(2 ^ 56 : Int) := hmul.2.2.2 (by omega); omega
  let rem_p : Int := am.toInt * bm.toInt - (x.top.toInt * 2 ^ 64 + (x.mid.toNat : Int) * 2 ^ 32)
  have hrem_p : 0 ≤ rem_p ∧ rem_p < 2 ^ 32 := ⟨hmul.1, hmul.2.1⟩
  have hpow96 : (2 ^ 96 : Int) ≤ (2 ^ n : Int) := two_pow_le hn
  have hcm_div : cm.toInt / (2 ^ n : Int) = 0 ∨ cm.toInt / (2 ^ n : Int) = -1 := by
    by_cases hneg : cm.toInt < 0
    · exact Or.inr (div_pow_neg1 (by omega) hneg)
    · exact Or.inl (Int.ediv_eq_zero_of_lt (by omega) (by omega))
  have hcm32_div : (cm.toInt * 2 ^ 32) / (2 ^ n : Int) = 0 ∨ (cm.toInt * 2 ^ 32) / (2 ^ n : Int) = -1 := by
    by_cases hneg : cm.toInt < 0
    · exact Or.inr (div_pow_neg1 (by omega) (by omega))
    · exact Or.inl (Int.ediv_eq_zero_of_lt (by omega) (by omega))
  have h96 := fma96Sum_spec x.top cm x.mid n false (by omega) hc_hi (by rcases hcm_div with h | h <;> rw [h] <;> omega)
  dsimp only
  refine ⟨h96.1, h96.2.1, ?_⟩
  let e : Int := ea + eb + 4
  have hW_eq : (ufp64Fma96Sum x.top cm x.mid n false).1.toInt * 2 ^ 32 +
      ((ufp64Fma96Sum x.top cm x.mid n false).2.toNat : Int) =
      x.top.toInt * 2 ^ 32 + (cm.toInt * 2 ^ 32) / (2 ^ n : Int) + (x.mid.toNat : Int) := by
    have h1 := h96.2.2; simp only [Bool.false_eq_true, ↓reduceIte, Nat.pow_zero, Nat.div_one] at h1; exact h1
  have hab_pow : (2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60) =
      (2 : Rat) ^ (e - 92) / ((2 ^ 32 : Nat) : Rat) := by
    have hexp : (ea - 60) + (eb - 60) = (e - 92) - (32 : Int) := by dsimp only [e]; omega
    rw [← RoundInterval.zpow_add' (by decide), hexp, RoundInterval.zpow_sub' (by decide),
        show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
        show (32 : Int) = ((32 : Nat) : Int) from rfl, RoundInterval.zpow_natCast']
  have hq_eq : ((am.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
      ((bm.toInt : Rat) * (2 : Rat) ^ (eb - 60)) + 0 =
      ((am.toInt * bm.toInt : Int) : Rat) / ((2 ^ 32 : Nat) : Rat) * (2 : Rat) ^ (e - 92) := by
    rw [Rat.add_zero, Rat.intCast_mul]; exact rat_prod_scale hab_pow
  have hpow_pos : (0 : Rat) < (2 : Rat) ^ (e - 92) := RoundInterval.zpow_pos' (by decide) _
  have h32_pos : (0 : Rat) < ((2 ^ 32 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 32)
  have h32_ne : ((2 ^ 32 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt h32_pos
  have h32_c : ((2 ^ 32 : Int) : Rat) = ((2 ^ 32 : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  have hab_eq : am.toInt * bm.toInt = x.top.toInt * 2 ^ 64 + (x.mid.toNat : Int) * 2 ^ 32 + rem_p := by
    dsimp only [rem_p]; omega
  rw [hW_eq, hq_eq]
  let W : Int := x.top.toInt * 2 ^ 32 + (cm.toInt * 2 ^ 32) / (2 ^ n : Int) + (x.mid.toNat : Int)
  have hlo_i : W * 2 ^ 32 ≤ am.toInt * bm.toInt := by
    have haux : ∀ P M R qC : Int, 0 ≤ R → (qC = 0 ∨ qC = -1) →
        (P * 2 ^ 32 + qC + M) * 2 ^ 32 ≤ P * 2 ^ 64 + M * 2 ^ 32 + R := by
      intro P M R qC hR hq; rcases hq with rfl | rfl <;> omega
    dsimp only [W]; rw [hab_eq]; exact haux _ _ _ _ hrem_p.1 hcm32_div
  have hhi_i : am.toInt * bm.toInt < (W + 2) * 2 ^ 32 := by
    have haux : ∀ P M R qC : Int, R < 2 ^ 32 → (qC = 0 ∨ qC = -1) →
        P * 2 ^ 64 + M * 2 ^ 32 + R < (P * 2 ^ 32 + qC + M + 2) * 2 ^ 32 := by
      intro P M R qC hR hq; rcases hq with rfl | rfl <;> omega
    dsimp only [W]; rw [hab_eq]; exact haux _ _ _ _ hrem_p.2 hcm32_div
  have hscale : (0 : Rat) < ((2 ^ 32 : Nat) : Rat)⁻¹ * (2 : Rat) ^ (e - 92) :=
    Rat.mul_pos (Rat.inv_pos.mpr h32_pos) hpow_pos
  have hlo_r : (W : Rat) * ((2 ^ 32 : Nat) : Rat) ≤ ((am.toInt * bm.toInt : Int) : Rat) := by
    have := Rat.intCast_le_intCast.mpr hlo_i; rwa [Rat.intCast_mul W, h32_c] at this
  have hhi_r : ((am.toInt * bm.toInt : Int) : Rat) < ((W + 2 : Int) : Rat) * ((2 ^ 32 : Nat) : Rat) := by
    have := Rat.intCast_lt_intCast.mpr hhi_i; rwa [Rat.intCast_mul (W + 2), h32_c] at this
  rw [Rat.div_def, Rat.mul_assoc]
  constructor
  · by_cases heq : (W : Rat) * ((2 ^ 32 : Nat) : Rat) = ((am.toInt * bm.toInt : Int) : Rat)
    · rw [← heq, Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ 32 : Nat) : Rat),
          Rat.mul_inv_cancel _ h32_ne, Rat.one_mul]; exact Rat.le_refl
    · have hlt : (W : Rat) * ((2 ^ 32 : Nat) : Rat) < ((am.toInt * bm.toInt : Int) : Rat) :=
        rat_lt_of_le_of_ne hlo_r heq
      have h1 := Rat.mul_lt_mul_of_pos_right hlt hscale
      rw [Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ 32 : Nat) : Rat),
          Rat.mul_inv_cancel _ h32_ne, Rat.one_mul] at h1
      exact Rat.le_of_lt h1
  · have h1 := Rat.mul_lt_mul_of_pos_right hhi_r hscale
    rwa [Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ 32 : Nat) : Rat),
         Rat.mul_inv_cancel _ h32_ne, Rat.one_mul] at h1

/-- Shortfall bound when `a*b = ±0` (`p_exp = .negInf`) and `c` is finite (`swap = true`, `n ≥ 96`). -/
private theorem fma_shortfall_p_zero (am bm cm : BitVec 64) (ec : Int) (n : Nat) (hn : 96 ≤ n)
    (ha_lo : 2 ^ 60 ≤ am.toInt.natAbs) (ha_hi : am.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ bm.toInt.natAbs) (hb_hi : bm.toInt.natAbs ≤ 2 ^ 61)
    (hc_hi : cm.toInt.natAbs ≤ 2 ^ 61) :
    let x := ufp64MulHi96 am bm
    let sf := ufp64Fma96Sum cm x.top x.mid n true
    let sum := sf.1
    let frac := sf.2
    let q : Rat := 0 + (cm.toInt : Rat) * (2 : Rat) ^ (ec - 60);
    -(2 ^ 62 : Int) < sum.toInt ∧ sum.toInt < (2 ^ 62 : Int) ∧
    ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (ec - 92) ≤ q ∧
    q < ((sum.toInt * 2 ^ 32 + (frac.toNat : Int) + 2 : Int) : Rat) * (2 : Rat) ^ (ec - 92) := by
  intro x
  have hmul := ufp64MulHi96_spec am bm ha_lo ha_hi hb_lo hb_hi
  have hp_hi : x.top.toInt.natAbs ≤ 2 ^ 58 := by
    have hab_nz : am.toInt * bm.toInt ≠ 0 := Int.mul_ne_zero (by omega) (by omega)
    by_cases hpos : am.toInt * bm.toInt > 0
    · have h1 : (2 ^ 56 : Int) ≤ x.top.toInt ∧ x.top.toInt ≤ 2 ^ 58 := hmul.2.2.1 hpos; omega
    · have h1 : -(2 ^ 58 : Int) ≤ x.top.toInt ∧ x.top.toInt ≤ -(2 ^ 56 : Int) := hmul.2.2.2 (by omega); omega
  have hpow96 : (2 ^ 96 : Int) ≤ (2 ^ n : Int) := two_pow_le hn
  have hpow32 : (2 ^ 32 : Int) ≤ (2 ^ n : Int) := two_pow_le (by omega)
  have hp_div : x.top.toInt / (2 ^ n : Int) = 0 ∨ x.top.toInt / (2 ^ n : Int) = -1 := by
    by_cases hneg : x.top.toInt < 0
    · exact Or.inr (div_pow_neg1 (by omega) hneg)
    · exact Or.inl (Int.ediv_eq_zero_of_lt (by omega) (by omega))
  have hp32_div : (x.top.toInt * 2 ^ 32) / (2 ^ n : Int) = 0 ∨ (x.top.toInt * 2 ^ 32) / (2 ^ n : Int) = -1 := by
    by_cases hneg : x.top.toInt < 0
    · exact Or.inr (div_pow_neg1 (by omega) (by omega))
    · exact Or.inl (Int.ediv_eq_zero_of_lt (by omega) (by omega))
  have hmid_div : x.mid.toNat / 2 ^ n = 0 := by
    have h1 : x.mid.toNat < 2 ^ 32 := x.mid.isLt
    have h2 : 2 ^ 32 ≤ 2 ^ n := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
    exact Nat.div_eq_of_lt (by omega)
  have h96 := fma96Sum_spec cm x.top x.mid n true hc_hi (by omega) (by rcases hp_div with h | h <;> rw [h] <;> omega)
  dsimp only
  refine ⟨h96.1, h96.2.1, ?_⟩
  have hW_eq : (ufp64Fma96Sum cm x.top x.mid n true).1.toInt * 2 ^ 32 +
      ((ufp64Fma96Sum cm x.top x.mid n true).2.toNat : Int) =
      cm.toInt * 2 ^ 32 + (x.top.toInt * 2 ^ 32) / (2 ^ n : Int) := by
    have h1 := h96.2.2; simp only [↓reduceIte, hmid_div, Int.ofNat_zero, Int.add_zero] at h1; exact h1
  have hq_eq : (0 : Rat) + (cm.toInt : Rat) * (2 : Rat) ^ (ec - 60) =
      ((cm.toInt * 2 ^ 32 : Int) : Rat) * (2 : Rat) ^ (ec - 92) := by
    have hexp : ec - 60 = (ec - 92) + (32 : Int) := by omega
    rw [Rat.zero_add, hexp, RoundInterval.zpow_add' (by decide), Rat.intCast_mul]
    have h32 : (2 : Rat) ^ (32 : Int) = ((2 ^ 32 : Int) : Rat) := by
      rw [show (32 : Int) = ((32 : Nat) : Int) from rfl, show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
          RoundInterval.zpow_natCast', Rat.intCast_pow]; rfl
    rw [h32, Rat.mul_comm ((2 : Rat) ^ (ec - 92)), ← Rat.mul_assoc]
  rw [hW_eq, hq_eq]
  have hpow_pos : (0 : Rat) < (2 : Rat) ^ (ec - 92) := RoundInterval.zpow_pos' (by decide) _
  rcases hp32_div with h0 | hm1
  · rw [h0, Int.add_zero]
    refine ⟨Rat.le_refl, ?_⟩
    exact Rat.mul_lt_mul_of_pos_right (Rat.intCast_lt_intCast.mpr (by omega)) hpow_pos
  · rw [hm1]
    constructor
    · exact Rat.le_of_lt (Rat.mul_lt_mul_of_pos_right (Rat.intCast_lt_intCast.mpr (by omega)) hpow_pos)
    · exact Rat.mul_lt_mul_of_pos_right (Rat.intCast_lt_intCast.mpr (by omega)) hpow_pos

/-! ## Top-level bit-exactness theorems for `ufp64Fma` -/

/-- **`ufp64_fma` preserves `Valid` AND is bit-exact against `IEEEFloat.Spec.fma`!** -/
theorem ufp64Fma_spec (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64FmaCold1 a b c = true → warpCold1 = true)
    (hw2 : ufp64FmaCold2 a b c = true → warpCold2 = true) :
    (ufp64Fma P a b c warpCold1 warpCold2).Valid ∧
    bitsEq (ufp64ToDouble (ufp64Fma P a b c warpCold1 warpCold2))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  by_cases hin : a.exp = .posInf ∨ a.exp = .nan ∨ b.exp = .posInf ∨ b.exp = .nan ∨
      c.exp = .posInf ∨ c.exp = .nan
  · have hmax := exp_fma_pexp_inf_or_nan hin
    have hcold1 : ufp64FmaCold1 a b c = true := by
      unfold ufp64FmaCold1 ufp64FmaCold1Of; dsimp only; rw [Bool.or_eq_true]; right
      rcases hmax with hm | hm <;> rw [hm] <;> rfl
    have hwc1 : warpCold1 = true := hw1 hcold1
    have hwc2 : warpCold2 = true := hw2 (by
      unfold ufp64FmaCold2; dsimp only; rw [hcold1]; rcases hmax with hm | hm <;> rw [hm] <;> rfl)
    unfold ufp64Fma; simp only [hwc1, hwc2, ↓reduceIte]
    exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  -- Now `a.exp, b.exp, c.exp ∈ {.finite _, .negInf}`!
  by_cases hboth : warpCold1 = true ∧ warpCold2 = true
  · unfold ufp64Fma; simp only [hboth.1, hboth.2, ↓reduceIte]
    exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  have ha_abs := ufp64_valid_abs ha (fun h => hin (Or.inr (Or.inl h)))
  have hb_abs := ufp64_valid_abs hb (fun h => hin (Or.inr (Or.inr (Or.inr (Or.inl h)))))
  have hc_abs := ufp64_valid_abs hc (fun h => hin (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))
  have ha_p := ufp64_finite_or_zero_props ha (fun h => hin (by rcases h with h | h; exact Or.inl h; exact Or.inr (Or.inl h)))
  have hb_p := ufp64_finite_or_zero_props hb (fun h => hin (by rcases h with h | h; exact Or.inr (Or.inr (Or.inl h)); exact Or.inr (Or.inr (Or.inr (Or.inl h)))))
  have hc_p := ufp64_finite_or_zero_props hc (fun h => hin (by rcases h with h | h; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))); exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))
  have hspec_fin := spec_fma_finite hP ha_p.1 hb_p.1 hc_p.1
  -- Case split on `e = ((a.exp + b.exp) + 4).maxNaN c.exp` being `.negInf` (all-zero) vs `.finite _`!
  by_cases hzeros : ((a.exp.add b.exp).add (.finite 4)).maxNaN c.exp = .negInf
  · -- Both `a*b = ±0` AND `c = ±0`: `cold = true`, so `warpCold1 = true` and `warpCold2 = false`!
    have hwc1 : warpCold1 = true := hw1 (by
      unfold ufp64FmaCold1 ufp64FmaCold1Of; dsimp only; rw [hzeros, Bool.or_eq_true]; right; rfl)
    have hwc2 : warpCold2 = false := by
      cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
    have hc_neg : c.exp = .negInf := by
      cases hce : c.exp with
      | finite e => rw [hce] at hzeros; cases hpe : (a.exp.add b.exp).add (.finite 4) <;> rw [hpe] at hzeros <;> simp [Exp.maxNaN] at hzeros
      | negInf => rfl
      | posInf => exfalso; exact hin (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hce)))))
      | nan => exfalso; exact hin (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hce)))))
    have hab_zero : a.exp = .negInf ∨ b.exp = .negInf := by
      cases hae : a.exp <;> cases hbe : b.exp
      · rw [hae, hbe] at hzeros; simp [Exp.add, Exp.maxNaN, hc_neg] at hzeros
      · exact Or.inr rfl
      · exfalso; exact hin (Or.inr (Or.inr (Or.inl hbe)))
      · exfalso; exact hin (Or.inr (Or.inr (Or.inr (Or.inl hbe))))
      · exact Or.inl rfl
      · exact Or.inl rfl
      · exfalso; exact hin (Or.inr (Or.inr (Or.inl hbe)))
      · exfalso; exact hin (Or.inr (Or.inr (Or.inr (Or.inl hbe))))
      all_goals (exfalso; apply hin; simp [hae, hbe])
    have hp_rat0 : (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat = 0 := by
      rcases hab_zero with h | h
      · rw [ha_p.2.2 h, Rat.zero_mul]
      · rw [hb_p.2.2 h, Rat.mul_zero]
    have hc_rat0 : (decode (f := Format.binary64) (ufp64ToDouble c)).rat = 0 := hc_p.2.2 hc_neg
    have hcz := ufp64ToDouble_zero_props hc hc_neg
    have hps_eq : (ufp64MulHi96 a.m b.m).top.msb =
        ((decode (f := Format.binary64) (ufp64ToDouble a)).sign !=
         (decode (f := Format.binary64) (ufp64ToDouble b)).sign) := by
      rw [mulHi96_sign_eq a.m b.m ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2]
      have hsa : (decode (f := Format.binary64) (ufp64ToDouble a)).sign = a.m.msb := ha_p.2.1
      have hsb : (decode (f := Format.binary64) (ufp64ToDouble b)).sign = b.m.msb := hb_p.2.1
      rw [hsa, hsb]
    have hcs_eq : (decode (f := Format.binary64) (ufp64ToDouble c)).sign = c.m.msb := hc_p.2.1
    have hcz_isZ : (decode (f := Format.binary64) (ufp64ToDouble c)).isZero = true := by
      rw [hcz.2.1]; rfl
    have hc_eq : (⟨c.m, .negInf⟩ : Ufp64) = c := by cases c; simp only at hc_neg; subst hc_neg; rfl
    have hv_one : Ufp64.Valid ⟨kUfp64One, .negInf⟩ := ⟨by decide, by decide, by decide⟩
    unfold ufp64Fma
    simp only [hwc1, hwc2, hzeros, beq_self_eq_true, Bool.false_eq_true, ↓reduceIte]
    refine ⟨?_, Or.inr ?_⟩
    · split
      · exact hv_one
      · rw [hc_eq]; exact hc
    · rw [hspec_fin]; dsimp only
      rw [hp_rat0, hc_rat0, Rat.add_zero, ite_eq_left rfl, hcz_isZ, ← hps_eq, hcs_eq, BitVec.msb_xor]
      cases hpm : (ufp64MulHi96 a.m b.m).top.msb <;> cases hcm : c.m.msb
      · simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true,
          Bool.and_true, decide_true]
        rw [hc_eq, ufp64ToDouble_negInf hc hc_neg, hcm]
      · simp only [Bool.bne_true, Bool.not_false, ↓reduceIte, decide_true]
        rw [ufp64ToDouble_negInf hv_one rfl]; rfl
      · simp only [Bool.bne_false, ↓reduceIte, decide_true]
        rw [ufp64ToDouble_negInf hv_one rfl]; rfl
      · simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true,
          Bool.and_true, decide_true]
        rw [hc_eq, ufp64ToDouble_negInf hc hc_neg, hcm]
  · -- Non-all-zero finite-`e` case: `e ≠ .negInf`, so `ufp64FmaCold1 a b c = false`!
    have hcold1_f : ufp64FmaCold1 a b c = false := by
      by_cases hwc1 : warpCold1 = true
      · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
        have hnc2 : ufp64FmaCold2 a b c = false := by
          cases h : ufp64FmaCold2 a b c; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
        unfold ufp64FmaCold2 at hnc2
        have hnz : (((a.exp.add b.exp).add (.finite 4)).maxNaN c.exp == .negInf) = false :=
          beq_false_of_ne hzeros
        simp only [hnz, Bool.not_false, Bool.and_true] at hnc2
        exact hnc2
      · cases h : ufp64FmaCold1 a b c; rfl; exact absurd (hw1 h) hwc1
    -- Reduce `ufp64Fma` directly to `ufp64FmaPack sf e`!
    have hf_eq_r0 : ufp64Fma P a b c warpCold1 warpCold2 =
        let x := ufp64MulHi96 a.m b.m
        let p := x.top
        let p_exp := (a.exp.add b.exp).add (.finite 4)
        let diff := p_exp.sub c.exp
        let swap := diff.lt (.finite 0)
        let n := diff.shiftCount
        let small := if swap then p else c.m
        let big := if swap then c.m else p
        let sf := ufp64Fma96Sum big small x.mid n swap
        let e := p_exp.maxNaN c.exp
        ufp64FmaPack sf e := by
      unfold ufp64Fma
      have hnz : (((a.exp.add b.exp).add (.finite 4)).maxNaN c.exp == .negInf) = false :=
        beq_false_of_ne hzeros
      by_cases hwc1 : warpCold1 = true
      · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
        simp only [hwc1, hwc2, hnz, Bool.false_eq_true, ↓reduceIte]
      · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
    rw [hf_eq_r0]
    unfold ufp64FmaCold1 at hcold1_f
    -- Dispatch the 3 finite-`e` regimes: `(finite, finite, finite)`, `(finite, finite, negInf)`, `(zero_prod, finite)`!
    cases hae : a.exp <;> cases hbe : b.exp <;> cases hce : c.exp
    any_goals (exfalso; apply hin; simp [hae, hbe, hce]; done)
    · -- `(finite ea, finite eb, finite ec)`
      rename_i ea eb ec
      have hshort := fma_shortfall_all_finite a.m b.m c.m ea eb ec
        ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2 hc_abs.2
      simp only [hae, hbe, hce, Exp.add, Exp.sub, Exp.lt, Exp.maxNaN, Exp.shiftCount] at hcold1_f ⊢
      have hcore := fma_pack_correct _ (max (ea + eb + 4) ec)
        (((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
         ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) +
         (c.m.toInt : Rat) * (2 : Rat) ^ (ec - 60))
        hshort.1 hshort.2.1 hcold1_f hshort.2.2.1 hshort.2.2.2
      refine ⟨hcore.1, Or.inr ?_⟩
      rw [hspec_fin]; dsimp only
      rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe, ufp64ToDouble_rat hc hce,
          ite_eq_right hcore.2.1]
      exact hcore.2.2.symm
    · -- `(finite ea, finite eb, negInf)`
      rename_i ea eb
      simp only [hae, hbe, hce, Exp.add, Exp.sub, Exp.lt, Exp.maxNaN,
        Bool.false_eq_true, ↓reduceIte] at hcold1_f ⊢
      have hshort := fma_shortfall_c_zero a.m b.m c.m ea eb Exp.posInf.shiftCount (by decide)
        ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2 hc_abs.2
      have hcore := fma_pack_correct _ (ea + eb + 4)
        (((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
         ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) + 0)
        hshort.1 hshort.2.1 hcold1_f hshort.2.2.1 hshort.2.2.2
      refine ⟨hcore.1, Or.inr ?_⟩
      rw [hspec_fin]; dsimp only
      rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe, hc_p.2.2 hce,
          ite_eq_right hcore.2.1]
      exact hcore.2.2.symm
    · -- `(finite ea, negInf, finite ec)`
      rename_i ea ec
      simp only [hae, hbe, hce, Exp.add, Exp.sub, Exp.lt, Exp.maxNaN, ↓reduceIte] at hcold1_f ⊢
      have hshort := fma_shortfall_p_zero a.m b.m c.m ec Exp.negInf.shiftCount (by decide)
        ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2 hc_abs.2
      have hcore := fma_pack_correct _ ec
        (0 + (c.m.toInt : Rat) * (2 : Rat) ^ (ec - 60))
        hshort.1 hshort.2.1 hcold1_f hshort.2.2.1 hshort.2.2.2
      refine ⟨hcore.1, Or.inr ?_⟩
      rw [hspec_fin]; dsimp only
      rw [hb_p.2.2 hbe, Rat.mul_zero, ufp64ToDouble_rat hc hce, ite_eq_right hcore.2.1]
      exact hcore.2.2.symm
    · -- `(finite ea, negInf, negInf)` -> impossible (covered by `hzeros`)
      exfalso; apply hzeros; rw [hae, hbe, hce]; rfl
    · -- `(negInf, finite eb, finite ec)`
      rename_i eb ec
      simp only [hae, hbe, hce, Exp.add, Exp.sub, Exp.lt, Exp.maxNaN, ↓reduceIte] at hcold1_f ⊢
      have hshort := fma_shortfall_p_zero a.m b.m c.m ec Exp.negInf.shiftCount (by decide)
        ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2 hc_abs.2
      have hcore := fma_pack_correct _ ec
        (0 + (c.m.toInt : Rat) * (2 : Rat) ^ (ec - 60))
        hshort.1 hshort.2.1 hcold1_f hshort.2.2.1 hshort.2.2.2
      refine ⟨hcore.1, Or.inr ?_⟩
      rw [hspec_fin]; dsimp only
      rw [ha_p.2.2 hae, Rat.zero_mul, ufp64ToDouble_rat hc hce, ite_eq_right hcore.2.1]
      exact hcore.2.2.symm
    · -- `(negInf, finite eb, negInf)` -> impossible
      exfalso; apply hzeros; rw [hae, hbe, hce]; rfl
    · -- `(negInf, negInf, finite ec)`
      rename_i ec
      simp only [hae, hbe, hce, Exp.add, Exp.sub, Exp.lt, Exp.maxNaN, ↓reduceIte] at hcold1_f ⊢
      have hshort := fma_shortfall_p_zero a.m b.m c.m ec Exp.negInf.shiftCount (by decide)
        ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2 hc_abs.2
      have hcore := fma_pack_correct _ ec
        (0 + (c.m.toInt : Rat) * (2 : Rat) ^ (ec - 60))
        hshort.1 hshort.2.1 hcold1_f hshort.2.2.1 hshort.2.2.2
      refine ⟨hcore.1, Or.inr ?_⟩
      rw [hspec_fin]; dsimp only
      rw [ha_p.2.2 hae, Rat.zero_mul, ufp64ToDouble_rat hc hce, ite_eq_right hcore.2.1]
      exact hcore.2.2.symm
    · -- `(negInf, negInf, negInf)` -> impossible
      exfalso; apply hzeros; rw [hae, hbe, hce]; rfl

/-- **`ufp64_fma` preserves `Valid`.** -/
theorem ufp64Fma_valid (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64FmaCold1 a b c = true → warpCold1 = true)
    (hw2 : ufp64FmaCold2 a b c = true → warpCold2 = true) :
    (ufp64Fma P a b c warpCold1 warpCold2).Valid :=
  (ufp64Fma_spec P hP a b c ha hb hc warpCold1 warpCold2 hw1 hw2).1

/-- **`ufp64_fma` is bit-exact against `IEEEFloat.Spec.fma`.** -/
theorem ufp64Fma_correct (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64FmaCold1 a b c = true → warpCold1 = true)
    (hw2 : ufp64FmaCold2 a b c = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64Fma P a b c warpCold1 warpCold2))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) :=
  (ufp64Fma_spec P hP a b c ha hb hc warpCold1 warpCold2 hw1 hw2).2

/-! ## `amt >= 21`, `mul_hi96_presplit`, and inline exact-tie FMA proofs -/

/-- Exact equivalence between `((hi + 2048) < 4096)` and `bfind.shiftamt.s32(hi) >= 21`,
proving the `amt >= 21u` deep-cancellation check in `detail/ufp64/fma.cuh`. -/
theorem deep_fma_iff_amt_ge21 (hi : BitVec 32) :
    (hi + 2048#32).toNat < 4096 ↔ (ptxBfindShiftAmtS32 hi).toNat ≥ 21 := by
  by_cases h0 : hi = 0#32
  · subst h0; decide
  · by_cases hm1 : hi = -1#32
    · subst hm1; decide
    · have hspec := ptxBfindShiftAmtS32_spec hi h0 hm1
      have hk_lo : 1 ≤ (ptxBfindShiftAmtS32 hi).toNat := hspec.1
      have hk_hi : (ptxBfindShiftAmtS32 hi).toNat ≤ 31 := hspec.2.1
      have hlt := hi.isLt
      have hc := BitVec.toInt_eq_toNat_cond hi
      have hadd : (hi + 2048#32).toNat < 4096 ↔ -(2048 : Int) ≤ hi.toInt ∧ hi.toInt < 2048 := by
        rw [BitVec.toNat_add, show (2048#32).toNat = 2048 by decide]
        split at hc <;> omega
      rw [hadd]
      have hnz : hi.toInt ≠ 0 := by
        intro hz; apply h0; apply BitVec.eq_of_toInt_eq; simpa using hz
      by_cases hpos : hi.toInt > 0
      · have hb := hspec.2.2.1 hpos
        constructor
        · intro ⟨_, hhi⟩
          by_cases hge : (ptxBfindShiftAmtS32 hi).toNat ≥ 21
          · exact hge
          · exfalso
            have hpow : (2048 : Int) ≤ (2 ^ (31 - (ptxBfindShiftAmtS32 hi).toNat) : Int) := by
              have := two_pow_le (i := 11) (j := 31 - (ptxBfindShiftAmtS32 hi).toNat) (by omega)
              simpa using this
            omega
        · intro hge
          have hpow : (2 ^ (32 - (ptxBfindShiftAmtS32 hi).toNat) : Int) ≤ 2048 := by
            have := two_pow_le (i := 32 - (ptxBfindShiftAmtS32 hi).toNat) (j := 11) (by omega)
            simpa using this
          omega
      · have hneg : hi.toInt < 0 := by omega
        have hb := hspec.2.2.2 hneg
        constructor
        · intro ⟨hlo, _⟩
          by_cases hge : (ptxBfindShiftAmtS32 hi).toNat ≥ 21
          · exact hge
          · exfalso
            have hpow : (2048 : Int) ≤ (2 ^ (31 - (ptxBfindShiftAmtS32 hi).toNat) : Int) := by
              have := two_pow_le (i := 11) (j := 31 - (ptxBfindShiftAmtS32 hi).toNat) (by omega)
              simpa using this
            omega
        · intro hge
          have hpow : (2 ^ (32 - (ptxBfindShiftAmtS32 hi).toNat) : Int) ≤ 2048 := by
            have := two_pow_le (i := 32 - (ptxBfindShiftAmtS32 hi).toNat) (j := 11) (by omega)
            simpa using this
          omega

/-- Exact model of `ptx::mul_hi96_presplit` (used by `fma_presplit` / bit-exact DGEMM). -/
def ufp64MulHi96Presplit (a0 a1 b0 b1 : BitVec 32) : Product96 :=
  let mid := sext32to64 (mulHiS32 a0 b0) + mulWideS32 a1 b0 + mulWideS32 a0 b1
  let top := sext32to64 (hi32 mid) + mulWideS32 a1 b1
  ⟨top, lo32 mid⟩

/-- `mul_hi96_presplit` with balanced split limbs is bit-identical to `ufp64MulHi96`. -/
theorem ufp64MulHi96Presplit_eq (a b : BitVec 64) :
    ufp64MulHi96Presplit (lo32 a) (hi32 (a + 0x80000000#64))
      (lo32 b) (hi32 (b + 0x80000000#64)) = ufp64MulHi96 a b := rfl

/-- Cold-path reconstruction `(int64_t(a1) << 32) + int64_t(a0)` recovers `a` bit-for-bit. -/
theorem ufp64PresplitReconstruct (a : BitVec 64)
    (hlo : -(2 ^ 61 : Int) ≤ a.toInt) (hhi : a.toInt ≤ (2 ^ 61 : Int)) :
    let a0 := lo32 a
    let a1 := hi32 (a + 0x80000000#64)
    (sext32to64 a1 <<< 32) + sext32to64 a0 = a := by
  intro a0 a1
  have hsp := balanced_split a hlo hhi
  dsimp only at hsp
  rcases hsp with ⟨heq, ha1_lo, ha1_hi⟩
  have ⟨ha0_lo, ha0_hi⟩ := bv32_toInt_bounds a0
  have hshl : (sext32to64 a1 <<< 32).toInt = a1.toInt * 2 ^ 32 := by
    have h2 : ∀ v : BitVec 32, sext32to64 v <<< 32 = makeI64 0#32 v := by
      intro v; apply BitVec.eq_of_toNat_eq
      have h1 : (sext32to64 v).toInt = v.toInt := sext32to64_toInt v
      have h3 : (sext32to64 v).toNat % 2 ^ 32 = v.toNat := by
        have hvc := BitVec.toInt_eq_toNat_cond v
        have hsc := BitVec.toInt_eq_toNat_cond (sext32to64 v)
        have hvlt := v.isLt; have hslt := (sext32to64 v).isLt
        split at hvc <;> split at hsc <;> omega
      rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
      have hm := makeI64_toInt 0#32 v
      have hmc := BitVec.toInt_eq_toNat_cond (makeI64 0#32 v)
      have hvc := BitVec.toInt_eq_toNat_cond v
      have hmlt := (makeI64 0#32 v).isLt; have hvlt := v.isLt
      have hm_nat : (makeI64 0#32 v).toNat = v.toNat * 2 ^ 32 := by
        split at hmc <;> split at hvc <;> simp at hm <;> omega
      rw [hm_nat]
      have h64 : (2 ^ 64 : Nat) = 2 ^ 32 * 2 ^ 32 := by decide
      rw [h64, Nat.mul_mod_mul_right, h3]
    rw [h2 a1, makeI64_toInt]; simp
  have hsext : (sext32to64 a0).toInt = a0.toInt := sext32to64_toInt a0
  apply BitVec.eq_of_toInt_eq
  rw [bv64_add_toInt (by rw [hshl, hsext]; dsimp [a0, a1] at *; omega)
        (by rw [hshl, hsext]; dsimp [a0, a1] at *; omega), hshl, hsext]
  exact heq.symm

/-- Inline exact-tie guard from `detail/ufp64/fma.cuh`. -/
def ufp64FmaExactTieCond (a b : Ufp64) (x : Product96) (sf : BitVec 64 × BitVec 32)
    (e : Exp) (n : Nat) (swap : Bool) : Bool :=
  let hi := hi32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  let s : Nat := (amt - 2#32).toNat
  let r_exp := e.add (.finite (1 - (s : Int)))
  decide (amt.toNat < 21) && r_exp.absLt 1022 &&
    (lo32 a.m == 0#32 || lo32 b.m == 0#32) && decide (n ≤ 32) &&
    (!swap || x.mid == 0#32)

/-- Inline exact-tie resolution from `detail/ufp64/fma.cuh`. -/
def ufp64FmaExactTieResolve (sf : BitVec 64 × BitVec 32) (e : Exp) : Ufp64 :=
  let r0 := ufp64FmaPack sf e
  let hi := hi32 sf.1
  let lo := lo32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  let guard := ptxFunnelShl sf.2 lo (amt.toNat + 10)
  let exactTie := ((guard &&& 0x001FFFFF#32) == 0x00100000#32) &&
                  ((sf.2 <<< (amt.toNat + 10)) == 0#32)
  if exactTie then ⟨r0.m &&& ~~~0x100#64, r0.exp⟩ else r0

def ufp64FmaFastExactTieColdOf (sf : BitVec 64 × BitVec 32) (e : Exp) : Bool :=
  let r0 := ufp64FmaPack sf e
  let hi := hi32 sf.1
  let lo := lo32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  let guard := ptxFunnelShl sf.2 lo (amt.toNat + 10)
  let ambiguous := (((guard + 1#32) ^^^ 0x00100000#32) &&& 0x001FFFFE#32) == 0#32
  ambiguous || decide (amt.toNat ≥ 21) || !(r0.exp.absLt 1022)

def ufp64FmaFastExactTieAux (P : Policy) (a b c : Ufp64) (x : Product96)
    (sf : BitVec 64 × BitVec 32) (e : Exp) (n : Nat) (swap : Bool) : Ufp64 :=
  if ufp64FmaFastExactTieColdOf sf e then
    if ufp64FmaExactTieCond a b x sf e n swap then
      ufp64FmaExactTieResolve sf e
    else
      ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1)
  else ufp64FmaPack sf e

private theorem ufp64FmaFastExactTieAux_cold_tie {P : Policy} {a b c : Ufp64} {x : Product96}
    {sf : BitVec 64 × BitVec 32} {e : Exp} {n : Nat} {swap : Bool}
    (hc : ufp64FmaFastExactTieColdOf sf e = true)
    (ht : ufp64FmaExactTieCond a b x sf e n swap = true) :
    ufp64FmaFastExactTieAux P a b c x sf e n swap = ufp64FmaExactTieResolve sf e := by
  unfold ufp64FmaFastExactTieAux; simp [hc, ht]

private theorem ufp64FmaFastExactTieAux_cold_fb {P : Policy} {a b c : Ufp64} {x : Product96}
    {sf : BitVec 64 × BitVec 32} {e : Exp} {n : Nat} {swap : Bool}
    (hc : ufp64FmaFastExactTieColdOf sf e = true)
    (ht : ufp64FmaExactTieCond a b x sf e n swap = false) :
    ufp64FmaFastExactTieAux P a b c x sf e n swap =
    ufp64FromDouble ((Spec.fma P Format.binary64 .nearestEven
      (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  unfold ufp64FmaFastExactTieAux; simp [hc, ht]

private theorem ufp64FmaFastExactTieAux_fast {P : Policy} {a b c : Ufp64} {x : Product96}
    {sf : BitVec 64 × BitVec 32} {e : Exp} {n : Nat} {swap : Bool}
    (hc : ufp64FmaFastExactTieColdOf sf e = false) :
    ufp64FmaFastExactTieAux P a b c x sf e n swap = ufp64FmaPack sf e := by
  unfold ufp64FmaFastExactTieAux; simp [hc]

/-- Exact model of `detail/ufp64/fma.cuh` with `amt >= 21` and inline exact-tie resolution. -/
def ufp64FmaFastExactTie (P : Policy) (a b c : Ufp64) : Ufp64 :=
  let x := ufp64MulHi96 a.m b.m
  let p := x.top
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let diff := p_exp.sub c.exp
  let swap := diff.lt (.finite 0)
  let n := diff.shiftCount
  let small := if swap then p else c.m
  let big := if swap then c.m else p
  let sf := ufp64Fma96Sum big small x.mid n swap
  let e := p_exp.maxNaN c.exp
  ufp64FmaFastExactTieAux P a b c x sf e n swap

private theorem mul_exact_low_zero_of_lo32_zero (a b : BitVec 64)
    (h : lo32 a = 0#32 ∨ lo32 b = 0#32) :
    (ufp64MulExact a b).low = 0#32 := by
  dsimp only [ufp64MulExact, mulWideS32]
  rcases h with ha0 | hb0
  · rw [ha0]; simp [show (0#32).toInt = 0 by decide]; decide
  · rw [hb0]; simp [show (0#32).toInt = 0 by decide]; decide

private theorem clear_bit8_fma_toInt (rm : BitVec 64)
    (hlo : -(2 ^ 61 : Int) ≤ rm.toInt) (hhi : rm.toInt ≤ (2 ^ 61 : Int))
    (h256 : 256 ∣ rm.toInt.natAbs) :
    (rm &&& ~~~0x100#64).toInt =
      if (rm.toInt / 256) % 2 = 0 then rm.toInt else rm.toInt - 256 := by
  have hlow : (rm &&& 0xFF#64) = 0#64 := (ufp64_low8_zero_iff rm).mpr h256
  have hclr : ∀ x : BitVec 64, (x &&& 0xFF#64) = 0#64 →
      (x &&& ~~~0x100#64).toNat = (x.toNat / 512) * 512 := by
    intro x hx
    have hbv : (x &&& ~~~0x100#64) = (x >>> 9) <<< 9 := by bv_decide
    rw [hbv, BitVec.toNat_shiftLeft, BitVec.toNat_ushiftRight, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow]
    have hlt : x.toNat < 2 ^ 64 := x.isLt
    have h512 : x.toNat / 512 * 512 < 2 ^ 64 := by omega
    simpa using Nat.mod_eq_of_lt h512
  have hcn := hclr rm hlow
  have hrm := BitVec.toInt_eq_toNat_cond rm
  have hcm := BitVec.toInt_eq_toNat_cond (rm &&& ~~~0x100#64)
  rw [hcn] at hcm
  split at hrm <;> split at hcm <;> split <;> omega

private theorem shl32_eq_zero_iff_mod (f : BitVec 32) {k : Nat} (hk1 : 1 ≤ k) (hk31 : k ≤ 31) :
    (f <<< k = 0#32) ↔ f.toNat % 2 ^ (32 - k) = 0 := by
  have hiff : (f <<< k = 0#32) ↔ (f <<< k).toNat = (0#32).toNat :=
    ⟨fun h => congrArg BitVec.toNat h, BitVec.eq_of_toNat_eq⟩
  rw [hiff, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, BitVec.toNat_ofNat]
  have h32 : 2 ^ 32 = 2 ^ (32 - k) * 2 ^ k := by rw [← Nat.pow_add]; congr 1; omega
  have hmod : (f.toNat * 2 ^ k) % (2 ^ (32 - k) * 2 ^ k) = (f.toNat % 2 ^ (32 - k)) * 2 ^ k :=
    Nat.mul_mod_mul_right (2 ^ k) f.toNat (2 ^ (32 - k))
  rw [h32, hmod]
  have hpos : 0 < 2 ^ k := Nat.two_pow_pos k
  simp [Nat.mul_eq_zero]

/-- Pure integer-to-rational exact-tie rounding step, isolated from bitvector expressions
so `roundBits_ufp64` never unfolds `ptxFunnelShl` or `ptxBfindShiftAmtS32`. -/
private theorem fma_exact_tie_from_X (rm : BitVec 64) (X Q e_r : Int) (q : Rat)
    (hrm_lo : 2 ^ 60 ≤ rm.toInt.natAbs) (hrm_hi : rm.toInt.natAbs ≤ 2 ^ 61)
    (hrm_low : (rm &&& 0xFF#64) = 0#64) (hrm_Q : rm.toInt = Q * 256)
    (her_lo : -1022 ≤ e_r) (her_hi : e_r ≤ 1022)
    (hX_b : ((2 ^ 93 : Int) ≤ X ∧ X < (2 ^ 94 : Int) ∧ 0 < Q) ∨
            (-(2 ^ 94 : Int) ≤ X ∧ X < -(2 ^ 93 : Int) ∧ Q < 0))
    (hdist : (-(2 ^ 40 : Int) < (X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 ∧
              (X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 < 2 ^ 40) ∨
             (((X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 = -(2 ^ 40 : Int) ∨
               (X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 = 2 ^ 40) ∧ Q.natAbs % 2 = 0))
    (hq_X : q = (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52)) :
    q ≠ 0 ∧ (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble ⟨rm, .finite e_r⟩ := by
  have hpow_er_pos : (0 : Rat) < (2 : Rat) ^ (e_r - 52) := RoundInterval.zpow_pos' (by decide) _
  have h241_pos : (0 : Rat) < ((2 ^ 41 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 41)
  have hq_sign : (0 < rm.toInt ∧ 0 < q) ∨ (rm.toInt < 0 ∧ q < 0) := by
    rcases hX_b with ⟨hX_lo, _, hQp⟩ | ⟨_, hX_hi, hQn⟩
    · left
      refine ⟨by omega, ?_⟩
      rw [hq_X, Rat.div_def]
      have hXp : (0 : Rat) < (X : Rat) := by exact_mod_cast (by omega : (0 : Int) < X)
      exact Rat.mul_pos (Rat.mul_pos hXp (Rat.inv_pos.mpr h241_pos)) hpow_er_pos
    · right
      refine ⟨by omega, ?_⟩
      rw [hq_X, Rat.div_def]
      have hXp : (0 : Rat) < ((-X : Int) : Rat) := by exact_mod_cast (by omega : (0 : Int) < -X)
      have hpos := Rat.mul_pos (Rat.mul_pos hXp (Rat.inv_pos.mpr h241_pos)) hpow_er_pos
      have hneg_eq : (X : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ * (2 : Rat) ^ (e_r - 52) =
          -((-X : Int) : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ * (2 : Rat) ^ (e_r - 52) := by
        rw [Rat.intCast_neg, Rat.neg_neg]
      grind
  have hq_nz : q ≠ 0 := by
    rcases hq_sign with ⟨_, hp⟩ | ⟨_, hn⟩
    · exact Rat.ne_of_gt hp
    · exact Rat.ne_of_lt hn
  refine ⟨hq_nz, ?_⟩
  apply roundBits_ufp64 hrm_lo hrm_hi hrm_low her_lo her_hi hq_sign
  dsimp only
  let S : Nat := rm.toInt.natAbs / 256
  let x : Rat := (if q < 0 then -q else q) / (2 : Rat) ^ (e_r - 52)
  have hS_eq : S = Q.natAbs := by
    dsimp only [S]; rw [hrm_Q, Int.natAbs_mul]
    exact Nat.mul_div_cancel _ (by decide : 0 < 256)
  have hx_eq : x = ((X.natAbs : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) := by
    have hdiv_er : q / (2 : Rat) ^ (e_r - 52) = (X : Rat) / ((2 ^ 41 : Nat) : Rat) := by
      rw [hq_X, Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hpow_er_pos), Rat.mul_one]
    rcases hX_b with ⟨hX_lo, _, hQp⟩ | ⟨_, hX_hi, hQn⟩
    · have hqp : 0 < q := by rcases hq_sign with ⟨_, hp⟩ | ⟨hn, _⟩; exact hp; omega
      have hqn : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hqp)
      dsimp only [x]; rw [ite_eq_right hqn, hdiv_er]
      have : (X.natAbs : Int) = X := by omega
      rw [this]
    · have hqn : q < 0 := by rcases hq_sign with ⟨hp, _⟩ | ⟨_, hn⟩; omega; exact hn
      dsimp only [x]; rw [ite_eq_left hqn]
      have hneg : -q / (2 : Rat) ^ (e_r - 52) = -(q / (2 : Rat) ^ (e_r - 52)) := by
        rw [Rat.div_def, Rat.div_def, Rat.neg_mul]
      rw [hneg, hdiv_er, Rat.div_def, ← Rat.neg_mul, ← Rat.div_def]
      have : (X.natAbs : Int) = -X := by omega
      rw [this, Rat.intCast_neg]
  have h241_inv_pos : (0 : Rat) < ((2 ^ 41 : Nat) : Rat)⁻¹ := Rat.inv_pos.mpr h241_pos
  have hmul_le_r : ∀ (u v w : Rat), u ≤ v → 0 ≤ w → u * w ≤ v * w := fun u v w h hw => by
    by_cases he : u = v
    · rw [he]; exact Rat.le_refl
    · by_cases hw0 : w = 0
      · rw [hw0, Rat.mul_zero, Rat.mul_zero]; exact Rat.le_refl
      · have hpos := Rat.mul_pos (by grind : 0 < v - u) (by grind : 0 < w)
        grind
  have hmul_lt_r : ∀ (u v w : Rat), u < v → 0 < w → u * w < v * w := fun u v w h hw => by
    have hpos := Rat.mul_pos (by grind : 0 < v - u) hw
    grind
  have hlo_252 : ((2 ^ 52 : Nat) : Rat) ≤ x := by
    rw [hx_eq, Rat.div_def]
    have h1 : (((2 ^ 52 : Nat) * (2 ^ 41 : Nat) : Nat) : Rat) ≤ ((X.natAbs : Nat) : Rat) := by
      have : 2 ^ 52 * 2 ^ 41 ≤ X.natAbs := by rcases hX_b with ⟨_, _, _⟩ | ⟨_, _, _⟩ <;> omega
      exact_mod_cast this
    rw [Rat.natCast_mul] at h1
    have h1' : ((2 ^ 52 : Nat) : Rat) * ((2 ^ 41 : Nat) : Rat) ≤ ((X.natAbs : Int) : Rat) := by
      rwa [Rat.intCast_natCast]
    have h3 := hmul_le_r _ _ _ h1' (Rat.le_of_lt h241_inv_pos)
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt h241_pos), Rat.mul_one] at h3
  have hhi_253 : x ≤ ((2 ^ 53 : Nat) : Rat) := by
    rw [hx_eq, Rat.div_def]
    have h1 : ((X.natAbs : Nat) : Rat) ≤ (((2 ^ 53 : Nat) * (2 ^ 41 : Nat) : Nat) : Rat) := by
      have : X.natAbs ≤ 2 ^ 53 * 2 ^ 41 := by rcases hX_b with ⟨_, _, _⟩ | ⟨_, _, _⟩ <;> omega
      exact_mod_cast this
    rw [Rat.natCast_mul] at h1
    have h1' : ((X.natAbs : Int) : Rat) ≤ ((2 ^ 53 : Nat) : Rat) * ((2 ^ 41 : Nat) : Rat) := by
      rwa [Rat.intCast_natCast]
    have h3 := hmul_le_r _ _ _ h1' (Rat.le_of_lt h241_inv_pos)
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt h241_pos), Rat.mul_one] at h3
  have h1_40 : ((2 ^ 40 : Int) : Rat) = ((2 ^ 40 : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, Rat.natCast_pow]
  have h1_41 : ((2 ^ 41 : Int) : Rat) = ((2 ^ 41 : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, Rat.natCast_pow]
  have hhalf_eq : (1 / 2 : Rat) = ((2 ^ 40 : Int) : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ := by
    have h41_2 : ((2 ^ 41 : Nat) : Rat) = 2 * ((2 ^ 40 : Int) : Rat) := by
      have hn : (2 ^ 41 : Nat) = 2 * 2 ^ 40 := by rw [Nat.mul_comm, ← Nat.pow_succ]
      rw [hn, Rat.natCast_mul, show ((2 : Nat) : Rat) = 2 from rfl, h1_40]
    have h2ne : (2 : Rat) ≠ 0 := by decide
    rw [Rat.div_def, Rat.one_mul]
    have hmul : (2 : Rat)⁻¹ * ((2 ^ 41 : Nat) : Rat) = ((2 ^ 40 : Int) : Rat) := by
      rw [h41_2, ← Rat.mul_assoc, Rat.inv_mul_cancel _ h2ne, Rat.one_mul]
    rw [← hmul, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt h241_pos), Rat.mul_one]
  have hsub_x : (S : Rat) - 1 / 2 =
      (((S : Int) * 2 ^ 41 - 2 ^ 40 : Int) : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ := by
    rw [hhalf_eq, Rat.intCast_sub, Rat.intCast_mul, Rat.intCast_natCast, h1_41]
    have hmul : (S : Rat) = (S : Rat) * ((2 ^ 41 : Nat) : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt h241_pos), Rat.mul_one]
    grind
  have hadd_x : (S : Rat) + 1 / 2 =
      (((S : Int) * 2 ^ 41 + 2 ^ 40 : Int) : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ := by
    rw [hhalf_eq, Rat.intCast_add, Rat.intCast_mul, Rat.intCast_natCast, h1_41]
    have hmul : (S : Rat) = (S : Rat) * ((2 ^ 41 : Nat) : Rat) * ((2 ^ 41 : Nat) : Rat)⁻¹ := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt h241_pos), Rat.mul_one]
    grind
  rw [← hS_eq] at hdist
  have hne_pair : ((S : Rat) - 1 / 2 < x ∧ x < (S : Rat) + 1 / 2) ∨
      ((x = (S : Rat) - 1 / 2 ∨ x = (S : Rat) + 1 / 2) ∧ S % 2 = 0) := by
    rcases hdist with ⟨h1, h2⟩ | ⟨h12, hev⟩
    · left
      rw [hx_eq, hsub_x, hadd_x, Rat.div_def]
      have h1i : (S : Int) * 2 ^ 41 - 2 ^ 40 < (X.natAbs : Int) := by omega
      have h2i : (X.natAbs : Int) < (S : Int) * 2 ^ 41 + 2 ^ 40 := by omega
      have h1r : (((S : Int) * 2 ^ 41 - 2 ^ 40 : Int) : Rat) < ((X.natAbs : Int) : Rat) :=
        Rat.intCast_lt_intCast.mpr h1i
      have h2r : ((X.natAbs : Int) : Rat) < (((S : Int) * 2 ^ 41 + 2 ^ 40 : Int) : Rat) :=
        Rat.intCast_lt_intCast.mpr h2i
      exact ⟨hmul_lt_r _ _ _ h1r h241_inv_pos, hmul_lt_r _ _ _ h2r h241_inv_pos⟩
    · right
      refine ⟨?_, hev⟩
      rcases h12 with hm | hp
      · left; rw [hx_eq, hsub_x, Rat.div_def]; congr 1
        have hi : (X.natAbs : Int) = (S : Int) * 2 ^ 41 - 2 ^ 40 := by omega
        exact congrArg (fun z : Int => (z : Rat)) hi
      · right; rw [hx_eq, hadd_x, Rat.div_def]; congr 1
        have hi : (X.natAbs : Int) = (S : Int) * 2 ^ 41 + 2 ^ 40 := by omega
        exact congrArg (fun z : Int => (z : Rat)) hi
  by_cases hSlt : S < 2 ^ 53
  · rw [ite_eq_left hSlt]
    refine ⟨hne_pair, fun _ => ?_⟩
    change ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x
    have h4 : (0 : Rat) < 1 / 4 := by grind
    grind
  · rw [ite_eq_right hSlt]
    have hSeq : S = 2 ^ 53 := by dsimp only [S]; omega
    have hne_pair' := hne_pair
    rw [hSeq] at hne_pair'
    change ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤ x ∧ x ≤ ((2 ^ 53 : Nat) : Rat) + 1
    rcases hne_pair' with ⟨hlo, _⟩ | ⟨h12, _⟩
    · exact ⟨Rat.le_of_lt hlo, by grind⟩
    · rcases h12 with hm | hp
      · exact ⟨by rw [hm]; exact Rat.le_refl, by grind⟩
      · exact ⟨by rw [hp]; grind, by grind⟩

/-- Exact zero-shortfall rounding theorem for the inline exact-tie branch in `fma.cuh`. -/
private theorem fma_exact_tie_core (sf : BitVec 64 × BitVec 32) (e : Int) (q : Rat)
    (hsum_lo : -(2 ^ 62 : Int) < sf.1.toInt) (hsum_hi : sf.1.toInt < (2 ^ 62 : Int))
    (hamt_lt : (ptxBfindShiftAmtS32 (hi32 sf.1)).toNat < 21)
    (hrange : ((ufp64FmaPack sf (.finite e)).exp.absLt 1022) = true)
    (hq_exact : ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (e - 92) = q) :
    let r := ufp64FmaExactTieResolve sf (.finite e)
    r.Valid ∧ q ≠ 0 ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble r := by
  have hnd : ¬((hi32 sf.1 + 2048#32).toNat < 4096) := by
    rw [deep_fma_iff_amt_ge21]; omega
  have hnb := fma_norm_bounds sf.1 sf.2 hsum_lo hsum_hi hnd
  dsimp only at hnb
  rcases hnb with ⟨hk_lo, hk_hi, hs_eq, hs_le18, hM_eq, hg_mod, hW_cases⟩
  let hi := hi32 sf.1
  let lo := lo32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  let s : Nat := (amt - 2#32).toNat
  let W : Int := sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int)
  let X : Int := W * (2 ^ s : Int)
  let M : BitVec 64 := makeI64 (ptxFunnelShl sf.2 lo s) (ptxFunnelShl lo hi s)
  let g : BitVec 32 := ptxFunnelShl sf.2 lo (amt.toNat + 10)
  let e_r : Int := e + (1 - (s : Int))
  have her_b : -1022 < e_r ∧ e_r < 1022 := by
    unfold ufp64FmaPack at hrange
    simpa [Exp.add, Exp.absLt, e_r, s, amt, hi] using hrange
  have hM_bounds : (2 ^ 61 : Int) ≤ M.toInt ∧ M.toInt < (2 ^ 62 : Int) ∨
      -(2 ^ 62 : Int) ≤ M.toInt ∧ M.toInt < -(2 ^ 61 : Int) := by
    rcases hW_cases with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2⟩
  have hrm0 := fmaRoundMant_spec (ptxFunnelShl sf.2 lo s) (ptxFunnelShl lo hi s) hM_bounds
  rcases hrm0 with ⟨hrm0_eq, hrm0_lo, hrm0_hi, hrm0_low⟩
  let rm0 : BitVec 64 := ufp64FmaRoundMant (ptxFunnelShl sf.2 lo s) (ptxFunnelShl lo hi s)
  let Q0 : Int := (M.toInt + 256) / 512
  have hM_div : M.toInt = X / 2 ^ 32 := hM_eq
  have hQ0_X : Q0 = (X + 2 ^ 40) / 2 ^ 41 := by
    change (M.toInt + 256) / 512 = (X + 2 ^ 40) / 2 ^ 41
    rw [hM_div]; omega
  -- Exact remainder `rem41 = X % 2^41` characterization!
  have h20s_eq : 32 - (amt.toNat + 10) = 20 - s := by
    change 32 - ((ptxBfindShiftAmtS32 (hi32 sf.1)).toNat + 10) =
           20 - (ptxBfindShiftAmtS32 (hi32 sf.1) - 2#32).toNat
    omega
  have hX_mod_20 : X % 2 ^ 20 = ((sf.2.toNat % 2 ^ (20 - s) : Nat) : Int) * (2 ^ s : Int) := by
    have hfl : sf.2.toNat < 2 ^ 32 := sf.2.isLt
    have hW_mod : W % 2 ^ 32 = (sf.2.toNat : Int) := by dsimp only [W]; omega
    have h20 : (2 ^ 20 : Int) = (2 ^ (20 - s) : Int) * (2 ^ s : Int) := by
      rw [← Int.pow_add]; congr 1; dsimp only [s, amt, hi]; omega
    have hmul : (W * (2 ^ s : Int)) % ((2 ^ (20 - s) : Int) * (2 ^ s : Int)) =
        (W % (2 ^ (20 - s) : Int)) * (2 ^ s : Int) := by
      have h2s_pos : (0 : Int) < (2 ^ s : Int) := Int.pow_pos (by decide : (0 : Int) < 2)
      have h := Int.mul_emod_mul_of_pos W (2 ^ (20 - s) : Int) h2s_pos
      simpa [Int.mul_comm] using h
    have hW_sub : W % (2 ^ (20 - s) : Int) = ((sf.2.toNat % 2 ^ (20 - s) : Nat) : Int) := by
      have hdiv : (2 ^ 32 : Int) = (2 ^ (20 - s) : Int) * (2 ^ (12 + s) : Int) := by
        rw [← Int.pow_add]; congr 1; dsimp only [s, amt, hi]; omega
      have h1 : W % (2 ^ (20 - s) : Int) = (W % 2 ^ 32) % (2 ^ (20 - s) : Int) := by
        have h2 : W = (W / 2 ^ 32) * 2 ^ 32 + W % 2 ^ 32 := by omega
        have h3 : (W / 2 ^ 32) * 2 ^ 32 = (2 ^ (20 - s) : Int) * ((W / 2 ^ 32) * (2 ^ (12 + s) : Int)) := by
          rw [hdiv]; grind
        have h4 : W = (2 ^ (20 - s) : Int) * ((W / 2 ^ 32) * (2 ^ (12 + s) : Int)) + W % 2 ^ 32 := by
          rw [← h3]; exact h2
        calc W % (2 ^ (20 - s) : Int)
            = ((2 ^ (20 - s) : Int) * ((W / 2 ^ 32) * (2 ^ (12 + s) : Int)) + W % 2 ^ 32) % (2 ^ (20 - s) : Int) :=
              congrArg (· % (2 ^ (20 - s) : Int)) h4
          _ = (W % 2 ^ 32) % (2 ^ (20 - s) : Int) := Int.mul_add_emod_self_left _ _ _
      rw [h1, hW_mod]
      have hnat_pow : (2 ^ (20 - s) : Int) = ((2 ^ (20 - s) : Nat) : Int) := by exact_mod_cast rfl
      rw [hnat_pow, ← Int.natCast_emod]
    change (W * (2 ^ s : Int)) % 2 ^ 20 = _
    rw [h20, hmul, hW_sub]
  have hX_rem41 : X % 2 ^ 41 =
      ((g.toNat % 2 ^ 21 : Nat) : Int) * 2 ^ 20 + X % 2 ^ 20 := by
    have h1 : (g.toNat : Int) % 2 ^ 21 = (X % 2 ^ 41) / 2 ^ 20 := hg_mod
    have h2 : (X % 2 ^ 41) % 2 ^ 20 = X % 2 ^ 20 := by
      have h41 : (2 ^ 41 : Int) = 2 ^ 20 * 2 ^ 21 := by decide
      omega
    have h3 : X % 2 ^ 41 = ((X % 2 ^ 41) / 2 ^ 20) * 2 ^ 20 + (X % 2 ^ 41) % 2 ^ 20 := by omega
    rw [h3, ← h1, h2]
    have h21 : (2 ^ 21 : Int) = ((2 ^ 21 : Nat) : Int) := by decide
    rw [h21, ← Int.natCast_emod]
  have hexactTie_iff :
      (((g &&& 0x001FFFFF#32) == 0x00100000#32) && ((sf.2 <<< (amt.toNat + 10)) == 0#32)) = true ↔
      X % 2 ^ 41 = 2 ^ 40 := by
    have hg_and : (g &&& 0x001FFFFF#32).toNat = g.toNat % 2 ^ 21 := by
      rw [BitVec.toNat_and, show (0x001FFFFF#32).toNat = 2 ^ 21 - 1 by decide,
          Nat.and_two_pow_sub_one_eq_mod]
    have hshl := shl32_eq_zero_iff_mod sf.2 (k := amt.toNat + 10)
      (by dsimp only [amt, hi]; omega) (by dsimp only [amt, hi]; omega)
    rw [h20s_eq] at hshl
    simp only [Bool.and_eq_true, beq_iff_eq]
    have hg_iff : (g &&& 0x001FFFFF#32 = 0x00100000#32) ↔ g.toNat % 2 ^ 21 = 2 ^ 20 := by
      constructor
      · intro h; have := congrArg BitVec.toNat h; rw [hg_and] at this; exact this
      · intro h; apply BitVec.eq_of_toNat_eq; rw [hg_and, h]; decide
    rw [hg_iff, hshl]
    have hlt20 : 0 ≤ X % 2 ^ 20 ∧ X % 2 ^ 20 < 2 ^ 20 := by omega
    have hpow_pos : (0 : Int) < (2 ^ s : Int) := Int.pow_pos (by decide : (0 : Int) < 2)
    constructor
    · rintro ⟨hg20, hf0⟩
      rw [hX_rem41, hg20, hX_mod_20, hf0]; simp
    · intro hx40
      have hlo0 : X % 2 ^ 20 = 0 := by rw [hX_rem41] at hx40; omega
      have hg20 : g.toNat % 2 ^ 21 = 2 ^ 20 := by rw [hX_rem41, hlo0] at hx40; omega
      have hf0 : sf.2.toNat % 2 ^ (20 - s) = 0 := by
        rw [hX_mod_20] at hlo0
        have : ((sf.2.toNat % 2 ^ (20 - s) : Nat) : Int) = 0 := by
          rcases Int.mul_eq_zero.mp hlo0 with h | h
          · exact h
          · omega
        exact_mod_cast this
      exact ⟨hg20, hf0⟩
  -- Express `q` directly in terms of `X` and `e_r`!
  have hq_X : q = (X : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e_r - 52) := by
    rw [← hq_exact]
    have hpow_s : ((2 ^ s : Int) : Rat) = (2 : Rat) ^ (s : Int) := by
      rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl,
          ← Rat.natCast_pow, show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
          RoundInterval.zpow_natCast']
    have h241_r : ((2 ^ 41 : Nat) : Rat) = (2 : Rat) ^ (41 : Int) := by
      rw [show (41 : Int) = ((41 : Nat) : Int) from rfl,
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    have h241_inv : ((2 ^ 41 : Nat) : Rat)⁻¹ = (2 : Rat) ^ (-41 : Int) := by
      apply Rat.inv_eq_of_mul_eq_one
      rw [h241_r, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; simp
    change ((W : Int) : Rat) * (2 : Rat) ^ (e - 92) =
           ((W * (2 ^ s : Int) : Int) : Rat) / ((2 ^ 41 : Nat) : Rat) * (2 : Rat) ^ (e + (1 - (s : Int)) - 52)
    rw [Rat.intCast_mul, hpow_s, Rat.div_def, h241_inv, Rat.mul_assoc, Rat.mul_assoc,
        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
    congr 2; omega
  let exactTie : Bool :=
    ((g &&& 0x001FFFFF#32) == 0x00100000#32) && ((sf.2 <<< (amt.toNat + 10)) == 0#32)
  let rm : BitVec 64 := if exactTie then rm0 &&& ~~~0x100#64 else rm0
  have hr_eq : ufp64FmaExactTieResolve sf (.finite e) = ⟨rm, .finite e_r⟩ := by
    unfold ufp64FmaExactTieResolve ufp64FmaPack
    dsimp only [Exp.add, exactTie, rm, rm0, e_r, g, s, amt, hi, lo]
    split <;> rfl
  have hrm0_eq' : rm0.toInt = Q0 * 256 := hrm0_eq
  have hrm0_lo' : 2 ^ 60 ≤ rm0.toInt.natAbs := hrm0_lo
  have hrm0_hi' : rm0.toInt.natAbs ≤ 2 ^ 61 := hrm0_hi
  have hrm_toInt : rm.toInt =
      if X % 2 ^ 41 = 2 ^ 40 then
        if Q0 % 2 = 0 then Q0 * 256 else (Q0 - 1) * 256
      else Q0 * 256 := by
    have hclr := clear_bit8_fma_toInt rm0 (by omega) (by omega) (dvd_256_of_mul hrm0_eq')
    have hdiv_rm0 : rm0.toInt / 256 = Q0 := by rw [hrm0_eq']; omega
    rw [hdiv_rm0, hrm0_eq'] at hclr
    dsimp only [rm]
    by_cases ht : exactTie = true
    · have hx40 : X % 2 ^ 41 = 2 ^ 40 := hexactTie_iff.mp ht
      simp only [ht, hx40, ite_true, hclr]
      split <;> omega
    · have hx40 : X % 2 ^ 41 ≠ 2 ^ 40 := fun h => ht (hexactTie_iff.mpr h)
      simp only [ht, hx40, Bool.false_eq_true, ite_false]
      exact hrm0_eq'
  let Q : Int := rm.toInt / 256
  have hrm_Q : rm.toInt = Q * 256 := by
    change rm.toInt = (rm.toInt / 256) * 256
    rw [hrm_toInt]; split <;> (try split) <;> omega
  have hrm_low : (rm &&& 0xFF#64) = 0#64 :=
    (ufp64_low8_zero_iff rm).mpr (dvd_256_of_mul hrm_Q)
  have hX_Q_dist :
      (((2 ^ 93 : Int) ≤ X ∧ X < (2 ^ 94 : Int) ∧ 2 ^ 52 ≤ Q ∧ Q ≤ 2 ^ 53) ∨
       (-(2 ^ 94 : Int) ≤ X ∧ X < -(2 ^ 93 : Int) ∧ -(2 ^ 53 : Int) ≤ Q ∧ Q ≤ -(2 ^ 52 : Int))) ∧
      ((-(2 ^ 40 : Int) < (X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 ∧
        (X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 < 2 ^ 40) ∨
       (((X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 = -(2 ^ 40 : Int) ∨
         (X.natAbs : Int) - (Q.natAbs : Int) * 2 ^ 41 = 2 ^ 40) ∧ Q.natAbs % 2 = 0)) := by
    have hQ_def : Q = if X % 2 ^ 41 = 2 ^ 40 then (if Q0 % 2 = 0 then Q0 else Q0 - 1) else Q0 := by
      change rm.toInt / 256 = _; rw [hrm_toInt]; split <;> (try split) <;> omega
    rcases hW_cases with ⟨hX_lo, hX_hi, _, _⟩ | ⟨hX_lo, hX_hi, _, _⟩
    · have hX_lo' : (2 ^ 93 : Int) ≤ X := hX_lo
      have hX_hi' : X < (2 ^ 94 : Int) := hX_hi
      rw [hQ_def, hQ0_X]
      by_cases ht : X % 2 ^ 41 = 2 ^ 40
      · simp only [ht, ite_true]
        by_cases hev : ((X + 2 ^ 40) / 2 ^ 41) % 2 = 0
        · simp only [hev, ite_true]
          exact ⟨Or.inl ⟨hX_lo', hX_hi', by omega, by omega⟩, Or.inr ⟨by omega, by omega⟩⟩
        · simp only [hev, ite_false]
          exact ⟨Or.inl ⟨hX_lo', hX_hi', by omega, by omega⟩, Or.inr ⟨by omega, by omega⟩⟩
      · simp only [ht, ite_false]
        exact ⟨Or.inl ⟨hX_lo', hX_hi', by omega, by omega⟩, Or.inl ⟨by omega, by omega⟩⟩
    · have hX_lo' : -(2 ^ 94 : Int) ≤ X := hX_lo
      have hX_hi' : X < -(2 ^ 93 : Int) := hX_hi
      rw [hQ_def, hQ0_X]
      by_cases ht : X % 2 ^ 41 = 2 ^ 40
      · simp only [ht, ite_true]
        by_cases hev : ((X + 2 ^ 40) / 2 ^ 41) % 2 = 0
        · simp only [hev, ite_true]
          exact ⟨Or.inr ⟨hX_lo', hX_hi', by omega, by omega⟩, Or.inr ⟨by omega, by omega⟩⟩
        · simp only [hev, ite_false]
          exact ⟨Or.inr ⟨hX_lo', hX_hi', by omega, by omega⟩, Or.inr ⟨by omega, by omega⟩⟩
      · simp only [ht, ite_false]
        exact ⟨Or.inr ⟨hX_lo', hX_hi', by omega, by omega⟩, Or.inl ⟨by omega, by omega⟩⟩
  have hrm_lo : 2 ^ 60 ≤ rm.toInt.natAbs := by
    rw [hrm_Q]; rcases hX_Q_dist.1 with ⟨_, _, _, _⟩ | ⟨_, _, _, _⟩ <;> omega
  have hrm_hi : rm.toInt.natAbs ≤ 2 ^ 61 := by
    rw [hrm_Q]; rcases hX_Q_dist.1 with ⟨_, _, _, _⟩ | ⟨_, _, _, _⟩ <;> omega
  have hr_valid : (⟨rm, .finite e_r⟩ : Ufp64).Valid := by
    unfold Ufp64.Valid; dsimp only
    exact ⟨hrm_lo, hrm_hi, hrm_low, by omega, by omega, fun h => by omega, fun h => by omega⟩
  have hX_b : ((2 ^ 93 : Int) ≤ X ∧ X < (2 ^ 94 : Int) ∧ 0 < Q) ∨
              (-(2 ^ 94 : Int) ≤ X ∧ X < -(2 ^ 93 : Int) ∧ Q < 0) := by
    rcases hX_Q_dist.1 with ⟨h1, h2, h3, _⟩ | ⟨h1, h2, _, h4⟩
    · exact Or.inl ⟨h1, h2, by omega⟩
    · exact Or.inr ⟨h1, h2, by omega⟩
  have hres := fma_exact_tie_from_X rm X Q e_r q hrm_lo hrm_hi hrm_low hrm_Q
    (by omega) (by omega) hX_b hX_Q_dist.2 hq_X
  rw [hr_eq]
  exact ⟨hr_valid, hres.1, hres.2⟩

private theorem mulHi96_top_natAbs_le (a b : BitVec 64)
    (ha_lo : 2 ^ 60 ≤ a.toInt.natAbs) (ha_hi : a.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ b.toInt.natAbs) (hb_hi : b.toInt.natAbs ≤ 2 ^ 61) :
    (ufp64MulHi96 a b).top.toInt.natAbs ≤ 2 ^ 58 := by
  have hm := ufp64MulHi96_spec a b ha_lo ha_hi hb_lo hb_hi
  by_cases hpos : a.toInt * b.toInt > 0
  · have := hm.2.2.1 hpos; omega
  · have hnz : a.toInt * b.toInt ≠ 0 := Int.mul_ne_zero (by omega) (by omega)
    have := hm.2.2.2 (by omega); omega

private theorem fma96Sum_bound_helper (big small : BitVec 64) (n : Nat)
    (h1 : big.toInt.natAbs + small.toInt.natAbs ≤ 2 ^ 61 + 2 ^ 58) :
    -(2 ^ 62 - 2 : Int) ≤ big.toInt + small.toInt / (2 ^ n : Int) ∧
    big.toInt + small.toInt / (2 ^ n : Int) ≤ (2 ^ 62 - 3 : Int) := by
  have hpos : (0 : Int) < (2 ^ n : Int) := Int.pow_pos (by decide : (0 : Int) < 2)
  have hdiv_hi : small.toInt / (2 ^ n : Int) ≤ small.toInt.natAbs := by
    by_cases hs : 0 ≤ small.toInt
    · have : small.toInt / (2 ^ n : Int) ≤ small.toInt := Int.ediv_le_self _ (by omega)
      omega
    · have h0 := Int.ediv_le_ediv hpos (show small.toInt ≤ 0 by omega)
      rw [Int.zero_ediv] at h0; omega
  have hdiv_lo : -(small.toInt.natAbs : Int) ≤ small.toInt / (2 ^ n : Int) := by
    by_cases hs : 0 ≤ small.toInt
    · have : 0 ≤ small.toInt / (2 ^ n : Int) := Int.ediv_nonneg hs (by omega)
      omega
    · have hge : (1 : Int) ≤ (2 ^ n : Int) := by omega
      have hmul : -(small.toInt.natAbs : Int) * (2 ^ n : Int) ≤ small.toInt := by
        have hstep : (small.toInt.natAbs : Int) * 1 ≤ (small.toInt.natAbs : Int) * (2 ^ n : Int) :=
          Int.mul_le_mul_of_nonneg_left hge (by omega)
        have hneg_m : -((small.toInt.natAbs : Int) * (2 ^ n : Int)) = -(small.toInt.natAbs : Int) * (2 ^ n : Int) :=
          (Int.neg_mul _ _).symm
        omega
      have hq := Int.ediv_le_ediv hpos hmul
      rw [Int.mul_ediv_cancel _ (Int.ne_of_gt hpos)] at hq
      exact hq
  omega

private theorem fma96Sum_args_ok (c_m p : BitVec 64) (swap : Bool)
    (hc : c_m.toInt.natAbs ≤ 2 ^ 61) (hp : p.toInt.natAbs ≤ 2 ^ 58) :
    (if swap then c_m else p).toInt.natAbs ≤ 2 ^ 61 ∧
    (if swap then p else c_m).toInt.natAbs ≤ 2 ^ 61 ∧
    (if swap then c_m else p).toInt.natAbs + (if swap then p else c_m).toInt.natAbs ≤ 2 ^ 61 + 2 ^ 58 := by
  cases swap <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega

private theorem fma_exact_tie_q_eq (a_m b_m c_m p : BitVec 64) (x_mid : BitVec 32)
    (sf : BitVec 64 × BitVec 32) (ea eb ec : Int) (n : Nat) (swap : Bool)
    (hprod_exact : p.toInt * 2 ^ 64 + (x_mid.toNat : Int) * 2 ^ 32 = a_m.toInt * b_m.toInt)
    (hswap_eq : swap = decide (ea + eb + 4 - ec < 0))
    (hn_le32 : n ≤ 32) (hn_eq : n = (ea + eb + 4 - ec).natAbs)
    (hmid_ok : swap = false ∨ x_mid = 0#32)
    (hal : sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) =
      (if swap then c_m else p).toInt * 2 ^ 32 +
      ((if swap then p else c_m).toInt * 2 ^ 32) / (2 ^ n : Int) +
      ((x_mid.toNat / 2 ^ (if swap then n else 0) : Nat) : Int)) :
    ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) *
      (2 : Rat) ^ (max (ea + eb + 4) ec - 92) =
    ((a_m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
      ((b_m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) +
      (c_m.toInt : Rat) * (2 : Rat) ^ (ec - 60) := by
  let big := if swap then c_m else p
  let small := if swap then p else c_m
  have hdiv_s : (small.toInt * 2 ^ 32) / (2 ^ n : Int) * (2 ^ n : Int) = small.toInt * 2 ^ 32 := by
    have h32 : (2 ^ 32 : Int) = (2 ^ (32 - n) : Int) * (2 ^ n : Int) := by
      rw [← Int.pow_add]; congr 1; omega
    rw [h32, ← Int.mul_assoc, Int.mul_ediv_cancel _ (Int.ne_of_gt (Int.pow_pos (by decide : (0 : Int) < 2)))]
  have hf_eq : ((x_mid.toNat / 2 ^ (if swap then n else 0) : Nat) : Int) * (2 ^ n : Int) =
      if swap then (x_mid.toNat : Int) else (x_mid.toNat : Int) * (2 ^ n : Int) := by
    cases swap
    · simp
    · simp only [Bool.true_eq_false, false_or] at hmid_ok
      rw [hmid_ok]; simp
  have hsum_eq : (sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int)) * (2 ^ n : Int) =
      big.toInt * 2 ^ 32 * (2 ^ n : Int) + small.toInt * 2 ^ 32 +
      (if swap then (x_mid.toNat : Int) else (x_mid.toNat : Int) * (2 ^ n : Int)) := by
    rw [hal, Int.add_mul, Int.add_mul, hdiv_s, hf_eq]
  let emax : Int := max (ea + eb + 4) ec
  have h2n_cast : ((2 ^ n : Int) : Rat) = (2 : Rat) ^ (n : Int) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl,
        ← Rat.natCast_pow, show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
        RoundInterval.zpow_natCast']
  have h232_cast : ((2 ^ 32 : Int) : Rat) = (2 : Rat) ^ (32 : Int) := by
    rw [show (32 : Int) = ((32 : Nat) : Int) from rfl,
        show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    rfl
  have hprod_rat : ((a_m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
      ((b_m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) =
      ((p.toInt * 2 ^ 32 + (x_mid.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (ea + eb + 4 - 92) := by
    have hmul_ab : ((a_m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
        ((b_m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) =
        ((a_m.toInt * b_m.toInt : Int) : Rat) * (2 : Rat) ^ (ea + eb - 120) := by
      rw [Rat.intCast_mul]
      have h1 : (2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60) = (2 : Rat) ^ (ea + eb - 120) := by
        rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 1; omega
      grind
    rw [hmul_ab, ← hprod_exact]
    have hfac : p.toInt * 2 ^ 64 + (x_mid.toNat : Int) * 2 ^ 32 =
        (p.toInt * 2 ^ 32 + (x_mid.toNat : Int)) * 2 ^ 32 := by omega
    rw [hfac, Rat.intCast_mul, h232_cast, Rat.mul_assoc,
        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
    congr 2; omega
  have hc_rat : (c_m.toInt : Rat) * (2 : Rat) ^ (ec - 60) =
      ((c_m.toInt * 2 ^ 32 : Int) : Rat) * (2 : Rat) ^ (ec - 92) := by
    rw [Rat.intCast_mul, h232_cast, Rat.mul_assoc,
        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
    congr 2; omega
  have hsum_r : ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (n : Int) =
      ((big.toInt * 2 ^ 32 * (2 ^ n : Int) + small.toInt * 2 ^ 32 +
        (if swap then (x_mid.toNat : Int) else (x_mid.toNat : Int) * (2 ^ n : Int)) : Int) : Rat) := by
    rw [← h2n_cast, ← Rat.intCast_mul, hsum_eq]
  have hmul_cancel : ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (emax - 92) =
      ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (n : Int) *
      (2 : Rat) ^ (emax - 92 - (n : Int)) := by
    rw [Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 2; omega
  change ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (emax - 92) = _
  rw [hmul_cancel, hsum_r, hprod_rat, hc_rat]
  by_cases hlt : ea + eb + 4 < ec
  · have hsw : swap = true := by rw [hswap_eq]; exact decide_eq_true (by omega)
    have hemax : emax = ec := by dsimp [emax]; omega
    have hn_val : (n : Int) = ec - (ea + eb + 4) := by omega
    simp only [big, small, hsw, ite_true]
    rw [Rat.intCast_add, Rat.intCast_add, Rat.intCast_mul, h2n_cast,
        Rat.add_mul, Rat.add_mul, Rat.mul_assoc,
        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
    have h1 : (n : Int) + (emax - 92 - (n : Int)) = ec - 92 := by omega
    have h2 : emax - 92 - (n : Int) = ea + eb + 4 - 92 := by omega
    rw [h1, h2, Rat.intCast_add, Rat.add_mul]; grind
  · have hsw : swap = false := by rw [hswap_eq]; exact decide_eq_false (by omega)
    have hemax : emax = ea + eb + 4 := by dsimp [emax]; omega
    have hn_val : (n : Int) = (ea + eb + 4) - ec := by omega
    have h1 : (n : Int) + (emax - 92 - (n : Int)) = ea + eb + 4 - 92 := by omega
    have h2 : emax - 92 - (n : Int) = ec - 92 := by omega
    simp only [big, small, hsw, Bool.false_eq_true, ite_false]
    have h_a : ((p.toInt * 2 ^ 32 * (2 ^ n : Int) : Int) : Rat) * (2 : Rat) ^ (emax - 92 - (n : Int)) =
        ((p.toInt * 2 ^ 32 : Int) : Rat) * (2 : Rat) ^ (ea + eb + 4 - 92) := by
      rw [Rat.intCast_mul, h2n_cast, Rat.mul_assoc,
          ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2), h1]
    have h_b : (((x_mid.toNat : Int) * (2 ^ n : Int) : Int) : Rat) * (2 : Rat) ^ (emax - 92 - (n : Int)) =
        ((x_mid.toNat : Int) : Rat) * (2 : Rat) ^ (ea + eb + 4 - 92) := by
      rw [Rat.intCast_mul, h2n_cast, Rat.mul_assoc,
          ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2), h1]
    rw [Rat.intCast_add, Rat.intCast_add, Rat.add_mul, Rat.add_mul, h_a, h_b, h2,
        Rat.intCast_add, Rat.add_mul]
    grind

private theorem ufp64Fma_false_false (P : Policy) (a b c : Ufp64) :
    let x := ufp64MulHi96 a.m b.m
    let p := x.top
    let p_exp := (a.exp.add b.exp).add (.finite 4)
    let diff := p_exp.sub c.exp
    let swap := diff.lt (.finite 0)
    let n := diff.shiftCount
    let small := if swap then p else c.m
    let big := if swap then c.m else p
    let sf := ufp64Fma96Sum big small x.mid n swap
    let e := p_exp.maxNaN c.exp
    ufp64Fma P a b c false false = ufp64FmaPack sf e := by
  unfold ufp64Fma; dsimp only; simp only [Bool.false_eq_true, ↓reduceIte]

private theorem cold1Of_false_of_fastExactTieColdOf_false (sf : BitVec 64 × BitVec 32) (e : Exp)
    (h : ufp64FmaFastExactTieColdOf sf e = false) :
    ufp64FmaCold1Of sf e = false := by
  unfold ufp64FmaFastExactTieColdOf at h
  unfold ufp64FmaCold1Of
  simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not, Bool.not_eq_false'] at h ⊢
  have hdeep : ¬((hi32 sf.1 + 2048#32).toNat < 4096) := by
    rw [deep_fma_iff_amt_ge21]; exact h.1.2
  exact ⟨⟨h.1.1, hdeep⟩, h.2⟩

private theorem exp_all_finite_of_shift_and_max (ea eb ec : Exp) (d : Int)
    (hmax : ((((ea.add eb).add (.finite 4)).maxNaN ec).add (.finite d)).absLt 1022 = true)
    (hsh : (((ea.add eb).add (.finite 4)).sub ec).shiftCount ≤ 32) :
    (∃ x, ea = .finite x) ∧ (∃ y, eb = .finite y) ∧ (∃ z, ec = .finite z) := by
  cases ea <;> cases eb <;> cases ec <;>
    simp_all [Exp.add, Exp.sub, Exp.maxNaN, Exp.shiftCount, Exp.absLt]

/-- **Exact-tie inline FMA (`detail/ufp64/fma.cuh`) preserves `Valid` and is bit-identical to
`IEEEFloat.Spec.fma P Format.binary64 .nearestEven`.** -/
theorem ufp64FmaFastExactTie_spec (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    (ufp64FmaFastExactTie P a b c).Valid ∧
    bitsEq (ufp64ToDouble (ufp64FmaFastExactTie P a b c))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) := by
  unfold ufp64FmaFastExactTie
  dsimp only
  let x := ufp64MulHi96 a.m b.m
  let p := x.top
  let p_exp := (a.exp.add b.exp).add (.finite 4)
  let diff := p_exp.sub c.exp
  let swap := diff.lt (.finite 0)
  let n := diff.shiftCount
  let small := if swap then p else c.m
  let big := if swap then c.m else p
  let sf := ufp64Fma96Sum big small x.mid n swap
  let e := p_exp.maxNaN c.exp
  let hi := hi32 sf.1
  let amt := ptxBfindShiftAmtS32 hi
  by_cases hcold : ufp64FmaFastExactTieColdOf sf e = true
  · by_cases het : ufp64FmaExactTieCond a b x sf e n swap = true
    · rw [ufp64FmaFastExactTieAux_cold_tie hcold het]
      -- Unpack `ufp64FmaExactTieCond`!
      unfold ufp64FmaExactTieCond at het
      simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq,
        Bool.not_eq_true'] at het
      rcases het with ⟨⟨⟨⟨hamt_lt, hrange⟩, hlo0⟩, hn_le32⟩, hmid_ok⟩
      have hexp_fin := exp_all_finite_of_shift_and_max a.exp b.exp c.exp
        (1 - ((ptxBfindShiftAmtS32 (hi32 sf.1) - 2#32).toNat : Int)) hrange hn_le32
      rcases hexp_fin with ⟨⟨ea, hae⟩, ⟨eb, hbe⟩, ⟨ec, hce⟩⟩
      have ha_abs : 2 ^ 60 ≤ a.m.toInt.natAbs ∧ a.m.toInt.natAbs ≤ 2 ^ 61 := by
        have h := ha; unfold Ufp64.Valid at h; rw [hae] at h; exact ⟨h.1, h.2.1⟩
      have hb_abs : 2 ^ 60 ≤ b.m.toInt.natAbs ∧ b.m.toInt.natAbs ≤ 2 ^ 61 := by
        have h := hb; unfold Ufp64.Valid at h; rw [hbe] at h; exact ⟨h.1, h.2.1⟩
      have hc_abs : 2 ^ 60 ≤ c.m.toInt.natAbs ∧ c.m.toInt.natAbs ≤ 2 ^ 61 := by
        have h := hc; unfold Ufp64.Valid at h; rw [hce] at h; exact ⟨h.1, h.2.1⟩
      have hspec_fin := spec_fma_finite hP
        (ufp64ToDouble_finite_isFinite ha hae).1
        (ufp64ToDouble_finite_isFinite hb hbe).1
        (ufp64ToDouble_finite_isFinite hc hce).1
      have hshort := fma_shortfall_all_finite a.m b.m c.m ea eb ec
        ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2 hc_abs.2
      -- Prove ZERO shortfall: `E = W`!
      have hlow0 : (ufp64MulExact a.m b.m).low = 0#32 := mul_exact_low_zero_of_lo32_zero a.m b.m hlo0
      have hprod_exact : p.toInt * 2 ^ 64 + (x.mid.toNat : Int) * 2 ^ 32 = a.m.toInt * b.m.toInt := by
        have hex := ufp64MulExact_spec a.m b.m (by omega) (by omega)
        dsimp only at hex
        have hpx : (ufp64MulExact a.m b.m).top = p := rfl
        have hmx : (ufp64MulExact a.m b.m).mid = x.mid := rfl
        rw [hpx, hmx, hlow0, show (0#32).toNat = 0 by decide] at hex
        omega
      have hpe_eq : p_exp = .finite (ea + eb + 4) := by simp [p_exp, hae, hbe, Exp.add]
      have he_eq : e = .finite (max (ea + eb + 4) ec) := by simp [e, hpe_eq, hce, Exp.maxNaN]
      have hdiff_eq : diff = .finite (ea + eb + 4 - ec) := by simp [diff, hpe_eq, hce, Exp.sub]
      have hswap_eq : swap = decide (ea + eb + 4 - ec < 0) := by simp [swap, hdiff_eq, Exp.lt]
      have hn_eq : n = (ea + eb + 4 - ec).natAbs := by simp [n, hdiff_eq, Exp.shiftCount]
      -- Exact 96-bit sum identity with zero remainder!
      have hp_abs : p.toInt.natAbs ≤ 2 ^ 58 :=
        mulHi96_top_natAbs_le a.m b.m ha_abs.1 ha_abs.2 hb_abs.1 hb_abs.2
      have hargs := fma96Sum_args_ok c.m p swap hc_abs.2 hp_abs
      have hal := (fma96Sum_spec big small x.mid n swap hargs.1 hargs.2.1
        (fma96Sum_bound_helper big small n hargs.2.2)).2.2
      let emax : Int := max (ea + eb + 4) ec
      let q : Rat := ((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
                     ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) +
                     (c.m.toInt : Rat) * (2 : Rat) ^ (ec - 60)
      have hq_exact : ((sf.1.toInt * 2 ^ 32 + (sf.2.toNat : Int) : Int) : Rat) * (2 : Rat) ^ (emax - 92) = q :=
        fma_exact_tie_q_eq a.m b.m c.m p x.mid sf ea eb ec n swap
          hprod_exact hswap_eq hn_le32 hn_eq hmid_ok hal
      have hsf_eq : sf = ufp64Fma96Sum
          (if decide (ea + eb + 4 - ec < 0) then c.m else x.top)
          (if decide (ea + eb + 4 - ec < 0) then x.top else c.m)
          x.mid (ea + eb + 4 - ec).natAbs (decide (ea + eb + 4 - ec < 0)) := by
        dsimp only [sf, big, small, p]
        rw [hswap_eq, hn_eq]
      have hcore := fma_exact_tie_core sf emax q
        (by rw [hsf_eq]; exact hshort.1)
        (by rw [hsf_eq]; exact hshort.2.1)
        hamt_lt
        (by rw [he_eq] at hrange; exact hrange)
        hq_exact
      rw [he_eq]
      refine ⟨hcore.1, Or.inr ?_⟩
      rw [hspec_fin]; dsimp only
      rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe, ufp64ToDouble_rat hc hce,
          ite_eq_right hcore.2.1]
      exact hcore.2.2.symm
    · rw [ufp64FmaFastExactTieAux_cold_fb hcold (Bool.eq_false_iff.mpr het)]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  · -- Fast path (`cold = false`): identical to `ufp64FmaCold1 = false`!
    have hcold_f : ufp64FmaFastExactTieColdOf sf e = false := Bool.eq_false_iff.mpr hcold
    rw [ufp64FmaFastExactTieAux_fast hcold_f]
    have hcold1_f : ufp64FmaCold1 a b c = false :=
      cold1Of_false_of_fastExactTieColdOf_false sf e hcold_f
    have hfma_eq : ufp64Fma P a b c false false = ufp64FmaPack sf e :=
      ufp64Fma_false_false P a b c
    rw [← hfma_eq]
    exact ufp64Fma_spec P hP a b c ha hb hc false false (by simp [hcold1_f]) (by
      intro h2; exfalso
      have h1 : ufp64FmaCold1 a b c = true := by
        unfold ufp64FmaCold2 at h2; simp [hcold1_f] at h2
      rw [hcold1_f] at h1; cases h1)

theorem ufp64FmaFastExactTie_valid (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    (ufp64FmaFastExactTie P a b c).Valid :=
  (ufp64FmaFastExactTie_spec P hP a b c ha hb hc).1

theorem ufp64FmaFastExactTie_correct (P : Policy) (hP : StdPolicy P) (a b c : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hc : c.Valid) :
    bitsEq (ufp64ToDouble (ufp64FmaFastExactTie P a b c))
           ((Spec.fma P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b) (ufp64ToDouble c)).1) :=
  (ufp64FmaFastExactTie_spec P hP a b c ha hb hc).2

end Ufp64Proofs.Fma
