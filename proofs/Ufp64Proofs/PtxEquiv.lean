import Std.Tactic.BVDecide
import Ufp64Proofs.PtxSem
import Ufp64Proofs.PtxLifted
import Ufp64Proofs.Spec
import Ufp64Proofs.Mul
import Ufp64Proofs.Directed

/-!
# PTX-to-Model and PTX-to-IEEE-754 Translation Validation Proofs

Mechanically connects the actual `nvcc -std=c++20 -O3 --ptx` instruction streams lifted in
`Ufp64Proofs.PtxLifted` to the formally verified `Ufp64Proofs` models and `IEEEFloat.Spec`,
closing the gap between the Lean specification and the compiled PTX emitted for:
- `ufp64(double)` (`ptx_ufp64_from_double`)
- `static_cast<double>(ufp64)` (`ptx_ufp64_to_double`)
- `mul(ufp64, ufp64)` (`ptx_ufp64_mul`)
- `sqr(ufp64)` (`ptx_ufp64_sqr`)
- `mul_rz`, `mul_rd`, `mul_ru` (`ptx_ufp64_mul_rz`, `ptx_ufp64_mul_rd`, `ptx_ufp64_mul_ru`)

All proofs depend only on standard Lean axioms plus `bv_decide` LRAT certificates (zero `sorry`).
-/

namespace Ufp64Proofs.PtxEquiv

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul
open Ufp64Proofs.Directed
open Ufp64Proofs.PtxSem
open Ufp64Proofs.PtxLifted

/-! ## Reusable `nvcc -O3` bitvector rewrite lemmas (proved via `bv_decide`) -/

private theorem bv_balanced_hi (m : BitVec 64) :
    (ptxShrU32 (ptxCvtU32U64 m) 0x1F#32) + (ptxMov64Hi m) = hi32 (m + 0x80000000#64) := by
  unfold PtxSem.ptxShrU32 ptxCvtU32U64 ptxMov64Hi lo32 hi32; bv_decide

private theorem bv_shr_s64_32 (x : BitVec 64) :
    ptxShrS64' x 0x20#32 = sext32to64 (hi32 x) := by
  unfold ptxShrS64' sext32to64 hi32
  apply BitVec.eq_of_toInt_eq
  rw [sext32to64_toInt_aux]
  simp only [BitVec.toInt_sshiftRight, BitVec.toNat_ofNat, Nat.reducePow, Nat.reduceMod]
  rw [Int.shiftRight_eq_div_pow]
  exact (hi32_toInt x).symm
where
  sext32to64_toInt_aux (y : BitVec 32) : (BitVec.ofInt 64 y.toInt).toInt = y.toInt :=
    sext32to64_toInt y

private theorem bv_big_rewrite (topHi : BitVec 32) :
    ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32 =
      decide ((topHi + 0x02000000#32).toNat ≥ 0x04000000) := by
  unfold ptxSetpLtU32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  rw [← BitVec.lt_def, show (topHi + 0x02000000#32).toNat ≥ 0x04000000 ↔
    ¬ (topHi + 0x02000000#32 < 0x04000000#32) from by
      rw [BitVec.lt_def]
      have h : (0x04000000#32).toNat = 0x04000000 := rfl
      omega]
  bv_decide

private theorem bv_big_dir_rewrite (topHi : BitVec 32) :
    ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32 =
      (((topHi + 0x02000000#32) >>> 26) != 0#32) := by
  unfold ptxSetpLtU32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  rw [← BitVec.lt_def]
  bv_decide

private theorem bv_pack_or_shl (lo hi : BitVec 32) :
    (ptxCvtU64U32 lo) ||| (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) = makeI64 lo hi := by
  unfold ptxCvtU64U32 ptxShl64 makeI64; bv_decide

private theorem bv_pack_or_shl_comm (hi lo : BitVec 32) :
    (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (ptxCvtU64U32 lo) = makeI64 lo hi := by
  unfold ptxCvtU64U32 ptxShl64 makeI64; bv_decide

private theorem bv_tie_rewrite (lo : BitVec 32) :
    ptxSetpNe32 (lo &&& 0xFF#32) 0x80#32 = !(((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) := by
  unfold ptxSetpNe32; bv_decide

private theorem bv_clear_bit8_rewrite (m : BitVec 64) :
    ((m + 0x80#64) &&& 0xFFFFFFFFFFFFFE00#64) =
      (((m + 0x80#64) &&& ~~~0xFF#64) &&& ~~~0x100#64) := by
  bv_decide

private theorem bv_mask_lo_pack (hi lo : BitVec 32) :
    (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (ptxCvtU64U32 (lo &&& 0xFFFFFF00#32)) =
      (makeI64 lo hi) &&& ~~~0xFF#64 := by
  unfold ptxShl64 ptxCvtU64U32 makeI64; bv_decide

private theorem bv_hi_lt_zero_iff_makeI64_lt_zero (hi lo : BitVec 32) :
    ptxSetpLtS64 (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) 0x0#64 =
      decide ((makeI64 lo hi).toInt < 0) := by
  unfold ptxSetpLtS64 ptxShl64 ptxCvtU64U32 makeI64
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq, BitVec.toNat_ofNat, Nat.reducePow, Nat.reduceMod]
  have h1 : (BitVec.setWidth 64 hi <<< 32).toInt < (0#64).toInt ↔
      BitVec.slt (BitVec.setWidth 64 hi <<< 32) 0#64 = true := by simp [BitVec.slt]
  have h2 : (hi ++ lo).toInt < 0 ↔ BitVec.slt (hi ++ lo) 0#64 = true := by
    simp [BitVec.slt]
  rw [h1, h2]
  bv_decide

private theorem bv_xor_lt_zero_iff_msb (a b : BitVec 64) :
    ptxSetpLtS64 (b ^^^ a) 0x0#64 = (a ^^^ b).msb := by
  unfold ptxSetpLtS64
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  have h1 : (b ^^^ a).toInt < (0#64).toInt ↔ BitVec.slt (b ^^^ a) 0#64 = true := by
    simp [BitVec.slt]
  rw [h1]
  bv_decide

private theorem bv_shl_2_eq_mul_2 (x : BitVec 32) :
    ptxShl32 x 0x1#32 = x * 2#32 := by
  unfold ptxShl32; bv_decide

private theorem bv_shf_l_3_or_4 (lo hi : BitVec 32) (big : Bool) :
    ptxShfLClamp lo hi (if big then 0x3#32 else 0x4#32) =
      ptxFunnelShl lo hi (if big then 3 else 4) := by
  cases big <;> rfl

private theorem bv_shl32_3_or_4 (x : BitVec 32) (big : Bool) :
    ptxShl32 x (if big then 0x3#32 else 0x4#32) = x <<< (if big then 3 else 4) := by
  cases big <;> rfl

private theorem bv_max_neg_eq_abs (m : BitVec 64) :
    ptxMaxS64 m (-m) = (m ^^^ m.sshiftRight 63) - m.sshiftRight 63 := by
  unfold ptxMaxS64
  have h : (if BitVec.slt m (-m) then -m else m) = (m ^^^ m.sshiftRight 63) - m.sshiftRight 63 := by
    bv_decide
  have hcond : (decide (m.toInt < (-m).toInt)) = BitVec.slt m (-m) := by
    simp [BitVec.slt]
  by_cases hlt : m.toInt < (-m).toInt
  · have hslt : BitVec.slt m (-m) = true := by rw [← hcond]; simp [hlt]
    rw [ite_eq_left hlt]; simpa [hslt] using h
  · have hslt : BitVec.slt m (-m) = false := by rw [← hcond]; simp [hlt]
    rw [ite_eq_right hlt]; simpa [hslt] using h

private theorem bv_prmt_2104 (x : BitVec 32) :
    ptxPrmt x 0x0#32 0x2104#32 = x <<< 8 := by
  unfold ptxPrmt ptxPrmtByte; bv_decide

private theorem bv_rawE_extract (x : BitVec 64) :
    (ptxCvtU32U64 (ptxShrU64 x 0x34#32)) &&& 0x7FF#32 = (hi32 x >>> 20) &&& 0x7FF#32 := by
  unfold ptxCvtU32U64 ptxShrU64 lo32 hi32; bv_decide

private theorem bv_from_double_normal_cond (rawE : BitVec 32) (hlt : rawE.toNat < 2048) :
    ptxSetpGtU32 (rawE + 0xFFFFF801#32) 0xFFFFF801#32 =
      decide (rawE.toNat - 1 < 0x7FE ∧ rawE.toNat ≥ 1) := by
  unfold ptxSetpGtU32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  have h1 : (rawE + 0xFFFFF801#32).toNat > (0xFFFFF801#32).toNat ↔
      (rawE ≠ 0#32 ∧ rawE ≠ 0x7FF#32) := by
    have hlt_bv : rawE < 0x800#32 := by rw [BitVec.lt_def]; exact hlt
    rw [gt_iff_lt, ← BitVec.lt_def]
    bv_decide
  rw [h1]
  have h0 : rawE ≠ 0#32 ↔ rawE.toNat ≠ 0 := by
    constructor <;> intro h hc
    · exact h (BitVec.eq_of_toNat_eq hc)
    · exact h (congrArg BitVec.toNat hc)
  have h2047 : rawE ≠ 0x7FF#32 ↔ rawE.toNat ≠ 2047 := by
    constructor <;> intro h hc
    · exact h (BitVec.eq_of_toNat_eq hc)
    · exact h (congrArg BitVec.toNat hc)
  rw [h0, h2047]
  omega

private theorem bv_from_double_magNorm (x : BitVec 64) :
    let hi := hi32 x
    let lo := lo32 x
    let r2 := ptxShfLClamp lo ((hi &&& 0xFFFFF#32) ||| 0x100000#32) 0x8#32
    let r6 := ptxPrmt lo 0x0#32 0x2104#32
    (ptxShl64 (ptxCvtU64U32 r2) 0x20#32) ||| (ptxCvtU64U32 r6) =
      makeI64 (lo <<< 8) ((((hi &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo >>> 24)) := by
  intro hi lo r2 r6
  rw [bv_pack_or_shl_comm]
  have hr6 : r6 = lo <<< 8 := bv_prmt_2104 lo
  have hr2 : r2 = (((hi &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo >>> 24) := by
    have haux : ∀ (l h : BitVec 32),
        ptxShfLClamp l ((h &&& 0xFFFFF#32) ||| 0x100000#32) 0x8#32 =
        (((h &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (l >>> 24) := by
      intro l h
      unfold ptxShfLClamp ptxFunnelShl
      simp only [BitVec.toNat_ofNat, Nat.reducePow, Nat.reduceMod]
      change (((h &&& 0xFFFFF#32 ||| 0x100000#32) ++ l) <<< 8).extractLsb' 32 32 = _
      bv_decide
    exact haux lo hi
  rw [hr6, hr2]

private theorem bv_lt_zero_iff_hi_msb (x : BitVec 64) :
    ptxSetpLtS64 x 0x0#64 = (hi32 x).msb := by
  unfold ptxSetpLtS64 hi32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  have h1 : x.toInt < (0#64).toInt ↔ BitVec.slt x 0#64 = true := by simp [BitVec.slt]
  rw [h1]
  bv_decide

private theorem bv_to_double_range_normal (k : Int) (hlo : -1022 ≤ k) (hhi : k ≤ 1023) :
    ptxSetpGtU32 (BitVec.ofInt 32 (0x4B0003FF + k) + 0xB4FFF801#32) 0xFFFFF801#32 = true := by
  unfold ptxSetpGtU32
  simp only [decide_eq_true_eq]
  have h1 : (BitVec.ofInt 32 (0x4B0003FF + k) + 0xB4FFF801#32).toNat = (k + 1022 + 0xFFFFF802).toNat := by
    rw [BitVec.toNat_add, BitVec.toNat_ofInt]
    have hconst : (0xB4FFF801#32).toNat = 0xB4FFF801 := rfl
    rw [hconst]
    omega
  have h2 : (0xFFFFF801#32).toNat = 0xFFFFF801 := rfl
  omega

private theorem bv_to_double_range_subnormal (r3 : BitVec 32) (hle : r3.toNat ≤ 0x4B000000) :
    ptxSetpGtU32 (r3 + 0xB4FFF801#32) 0xFFFFF801#32 = false := by
  unfold ptxSetpGtU32
  simp only [decide_eq_false_iff_not]
  have hle_bv : r3 ≤ 0x4B000000#32 := by rw [BitVec.le_def]; exact hle
  rw [gt_iff_lt, ← BitVec.lt_def]
  bv_decide

private theorem bv_to_double_range_special (r3 : BitVec 32)
    (hspec : r3 = 0x7F800000#32 ∨ r3 = 0xFF800000#32 ∨ Bits.isNaN (f := Format.binary32) r3 = true) :
    ptxSetpGtU32 (r3 + 0xB4FFF801#32) 0xFFFFF801#32 = false := by
  unfold ptxSetpGtU32
  simp only [decide_eq_false_iff_not]
  rcases hspec with rfl | rfl | hnan
  · decide
  · decide
  · -- Any NaN has bexp = 0xFF, so r3 ∈ [0x7F800001, 0x7FFFFFFF] ∪ [0xFF800001, 0xFFFFFFFF]
    have hbe : Bits.bexp (f := Format.binary32) r3 = 0xFF := by
      unfold Bits.isNaN at hnan
      rw [decode_eq_decodeFields] at hnan
      unfold decodeFields at hnan
      split at hnan
      · assumption
      · cases hnan
    have hge : 0x7F800000 ≤ r3.toNat := by
      unfold Bits.bexp at hbe
      change r3.toNat / 2 ^ 23 % 2 ^ 8 = 255 at hbe
      omega
    have hr3_lt : r3.toNat < 2 ^ 32 := r3.isLt
    rw [BitVec.toNat_add]
    have h1 : (0xB4FFF801#32).toNat = 0xB4FFF801 := rfl
    have h2 : (0xFFFFF801#32).toNat = 0xFFFFF801 := rfl
    rw [h1, h2]
    omega

private theorem bv_to_double_exp_bits (k : Int) (hlo : -1022 ≤ k) (hhi : k ≤ 1023) :
    ptxShl64 (ptxCvtU64U32 (BitVec.ofInt 32 (0x4B0003FF + k) + 0xFFFFFFFF#32)) 0x34#32 =
      (BitVec.setWidth 64 (BitVec.ofInt 32 (k + 1023) - 1#32)) <<< 52 := by
  unfold ptxShl64 ptxCvtU64U32
  have ha : (BitVec.ofInt 32 (0x4B0003FF + k)).toNat = (0x4B0003FF + k).toNat := by
    rw [BitVec.toNat_ofInt, Int.emod_eq_of_lt (by omega) (by omega)]
  have hb : (BitVec.ofInt 32 (k + 1023)).toNat = (k + 1023).toNat := by
    rw [BitVec.toNat_ofInt, Int.emod_eq_of_lt (by omega) (by omega)]
  have hL : (BitVec.ofInt 32 (0x4B0003FF + k) + 0xFFFFFFFF#32).toNat =
      0x4B000000 + (k + 1022).toNat := by
    rw [BitVec.toNat_add, ha]
    have hff : (0xFFFFFFFF#32).toNat = 0xFFFFFFFF := rfl
    rw [hff]; omega
  have hR : (BitVec.ofInt 32 (k + 1023) - 1#32).toNat = (k + 1022).toNat := by
    rw [BitVec.toNat_sub, hb]
    have h1 : (1#32).toNat = 1 := rfl
    rw [h1]; omega
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_shiftLeft, BitVec.toNat_shiftLeft, BitVec.toNat_setWidth, BitVec.toNat_setWidth,
      hL, hR]
  have h52 : (0x34#32).toNat = 52 := rfl
  rw [h52, Nat.shiftLeft_eq, Nat.shiftLeft_eq]
  have hmod1 : (0x4B000000 + (k + 1022).toNat) % 2 ^ 64 = 0x4B000000 + (k + 1022).toNat :=
    Nat.mod_eq_of_lt (by omega)
  have hmod2 : (k + 1022).toNat % 2 ^ 64 = (k + 1022).toNat :=
    Nat.mod_eq_of_lt (by omega)
  rw [hmod1, hmod2]
  have hmul : (0x4B000000 + (k + 1022).toNat) * 2 ^ 52 =
      0x4B000 * 2 ^ 64 + (k + 1022).toNat * 2 ^ 52 := by omega
  rw [hmul, Nat.mul_add_mod_self_right]

private theorem ptx_mul_exact_eq (a b : BitVec 64) :
    let r5 := ptxCvtU32U64 a
    let r7 := ptxShrU32 r5 0x1F#32 + ptxMov64Hi a
    let r6 := ptxCvtU32U64 b
    let r8 := ptxShrU32 r6 0x1F#32 + ptxMov64Hi b
    let rd6 := ptxMulWideS32 r5 r6
    let rd7 := ptxMadWideS32 r5 r8 (ptxMadWideS32 r7 r6 (ptxShrS64' rd6 0x20#32))
    let rd8 := ptxMadWideS32 r7 r8 (ptxShrS64' rd7 0x20#32)
    Product128.mk rd8 (ptxCvtU32U64 rd7) (ptxCvtU32U64 rd6) = ufp64MulExact a b := by
  dsimp only
  rw [bv_balanced_hi a, bv_balanced_hi b, bv_shr_s64_32, bv_shr_s64_32]
  unfold ufp64MulExact ptxMulWideS32 ptxMadWideS32 ptxCvtU32U64
  have hmid :
      mulWideS32 (lo32 a) (hi32 (b + 0x80000000#64)) +
        (mulWideS32 (hi32 (a + 0x80000000#64)) (lo32 b) +
          sext32to64 (hi32 (mulWideS32 (lo32 a) (lo32 b)))) =
      sext32to64 (hi32 (mulWideS32 (lo32 a) (lo32 b))) +
        mulWideS32 (hi32 (a + 0x80000000#64)) (lo32 b) +
        mulWideS32 (lo32 a) (hi32 (b + 0x80000000#64)) := by
    rw [BitVec.add_comm (mulWideS32 (hi32 (a + 0x80000000#64)) (lo32 b)), BitVec.add_comm]
  rw [hmid, BitVec.add_comm (mulWideS32 (hi32 (a + 0x80000000#64)) (hi32 (b + 0x80000000#64)))]

private theorem ptx_sqr_product_eq (a : BitVec 64) :
    let r4 := ptxCvtU32U64 a
    let r6 := ptxShrU32 r4 0x1F#32 + ptxMov64Hi a
    let rd5 := ptxMulWideS32 r4 r4
    let rd6 := ptxMadWideS32 (ptxShl32 r6 0x1#32) r4 (ptxShrS64' rd5 0x20#32)
    let rd7 := ptxMadWideS32 r6 r6 (ptxShrS64' rd6 0x20#32)
    Product128.mk rd7 (ptxCvtU32U64 rd6) (ptxCvtU32U64 rd5) = ufp64SqrProduct a := by
  dsimp only
  rw [bv_balanced_hi a, bv_shl_2_eq_mul_2, bv_shr_s64_32, bv_shr_s64_32]
  unfold ufp64SqrProduct ptxMulWideS32 ptxMadWideS32 ptxCvtU32U64
  rw [BitVec.add_comm (mulWideS32 (hi32 (a + 0x80000000#64) * 2#32) (lo32 a)),
      BitVec.add_comm (mulWideS32 (hi32 (a + 0x80000000#64)) (hi32 (a + 0x80000000#64)))]

/-! ## Theorem 1: `ptx_ufp64_from_double` matches `ufp64FromDouble` (all 64-bit inputs) -/

theorem ptx_ufp64_from_double_equiv (x : F64Bits) :
    Ufp64MatchesPtx (ufp64FromDouble x)
      (ptx_ufp64_from_double x).1 (ptx_ufp64_from_double x).2 := by
  simp only [ptx_ufp64_from_double, ufp64FromDouble]
  have hrawE : (ptxCvtU32U64 (ptxShrU64 x 0x34#32)) &&& 0x7FF#32 = (hi32 x >>> 20) &&& 0x7FF#32 :=
    bv_rawE_extract x
  rw [hrawE]
  have hmag : (ptxShl64 (ptxCvtU64U32 (ptxShfLClamp (ptxCvtU32U64 x)
        (((ptxMov64Hi x) &&& 0xFFFFF#32) ||| 0x100000#32) 0x8#32)) 0x20#32) |||
      (ptxCvtU64U32 (ptxPrmt (ptxCvtU32U64 x) 0x0#32 0x2104#32)) =
      makeI64 (lo32 x <<< 8) ((((hi32 x &&& 0x000FFFFF#32) ||| 0x00100000#32) <<< 8) ||| (lo32 x >>> 24)) :=
    bv_from_double_magNorm x
  rw [hmag]
  generalize hrawE_def : (hi32 x >>> 20) &&& 0x7FF#32 = rawE
  have hrawE_lt : rawE.toNat < 2048 := by
    have : rawE ≤ 0x7FF#32 := by rw [← hrawE_def]; bv_decide
    rw [BitVec.le_def] at this; exact Nat.lt_succ_of_le this
  rw [bv_from_double_normal_cond rawE hrawE_lt]
  by_cases hnorm : rawE.toNat - 1 < 0x7FE ∧ rawE.toNat ≥ 1
  · simp only [hnorm, Ufp64MatchesPtx, bv_lt_zero_iff_hi_msb]
    exact ⟨rfl, expMatchesF32_magic_sub rawE hrawE_lt⟩
  · simp only [hnorm, decide_false, Bool.false_eq_true, ↓reduceIte]
    unfold ptxSetpEq32 ptxSetpEq64
    by_cases hraw0 : rawE = 0#32
    · rw [hraw0]
      simp only [beq_self_eq_true, ↓reduceIte, ne_eq, not_true_eq_false]
      by_cases hfrac0 : (x &&& 0x000FFFFFFFFFFFFF#64) = 0#64
      · simp only [hfrac0, beq_self_eq_true, ↓reduceIte, Ufp64MatchesPtx, bv_lt_zero_iff_hi_msb]
        exact ⟨trivial, expMatchesF32_negInf⟩
      · have hbeq : ((x &&& 0xFFFFFFFFFFFFF#64) == 0#64) = false := beq_false_of_ne hfrac0
        simp only [hbeq, Bool.false_eq_true, ↓reduceIte, hfrac0, Ufp64MatchesPtx,
          bv_lt_zero_iff_hi_msb]
        have hlt52 : (x &&& 0x000FFFFFFFFFFFFF#64).toNat < 2 ^ 52 := by
          have : (x &&& 0x000FFFFFFFFFFFFF#64) < 0x0010000000000000#64 := by bv_decide
          rw [BitVec.lt_def] at this; exact this
        have ⟨hlz_lo, hlz_hi, _, _⟩ := clz64_spec (x &&& 0x000FFFFFFFFFFFFF#64) hfrac0 hlt52
        refine ⟨?_, ?_⟩
        · have hsh : (ptxClz64 (x &&& 0xFFFFFFFFFFFFF#64) + 0xFFFFFFFD#32).toNat =
              clz64 (x &&& 0x000FFFFFFFFFFFFF#64) - 3 := by
            unfold ptxClz64
            rw [BitVec.toNat_add, BitVec.toNat_ofNat]
            have : (0xFFFFFFFD#32).toNat = 0xFFFFFFFD := rfl
            rw [this]; omega
          unfold ptxShl64
          rw [hsh]
        · have hsub_eq : (0xFFFFFC0D#32 - ptxClz64 (x &&& 0xFFFFFFFFFFFFF#64)).toInt =
              -1011 - (clz64 (x &&& 0x000FFFFFFFFFFFFF#64) : Int) := by
            unfold ptxClz64
            rw [BitVec.toInt_sub]
            have h1 : (0xFFFFFC0D#32).toInt = -1011 := rfl
            have hc : (BitVec.ofNat 32 (clz64 (x &&& 0x000FFFFFFFFFFFFF#64))).toInt =
                (clz64 (x &&& 0x000FFFFFFFFFFFFF#64) : Int) := by
              rw [BitVec.toInt_eq_toNat_cond, BitVec.toNat_ofNat]
              have : (clz64 (x &&& 0x000FFFFFFFFFFFFF#64)) % 2 ^ 32 = clz64 (x &&& 0x000FFFFFFFFFFFFF#64) :=
                Nat.mod_eq_of_lt (by omega)
              rw [this]; split <;> omega
            rw [h1, hc]
            exact Int.bmod_eq_of_le (by omega) (by omega)
          have hcvt := expMatchesF32_cvtRnF32S32
            (0xFFFFFC0D#32 - ptxClz64 (x &&& 0xFFFFFFFFFFFFF#64)) (by omega)
          rwa [hsub_eq] at hcvt
    · have hbeq0 : (rawE == 0#32) = false := beq_false_of_ne hraw0
      simp only [hbeq0, Bool.false_eq_true, ↓reduceIte, hraw0, ne_eq, not_false_eq_true]
      by_cases hfrac0 : (x &&& 0x000FFFFFFFFFFFFF#64) = 0#64
      · simp only [hfrac0, beq_self_eq_true, ↓reduceIte, not_true_eq_false, Ufp64MatchesPtx,
          bv_lt_zero_iff_hi_msb]
        exact ⟨trivial, expMatchesF32_posInf⟩
      · have hbeq : ((x &&& 0xFFFFFFFFFFFFF#64) == 0#64) = false := beq_false_of_ne hfrac0
        simp only [hbeq, Bool.false_eq_true, ↓reduceIte, hfrac0, not_false_eq_true,
          Ufp64MatchesPtx, bv_lt_zero_iff_hi_msb]
        exact ⟨trivial, expMatchesF32_qnan⟩

/-! ## Theorem 2: `ptx_ufp64_to_double` equals `ufp64ToDouble` (exact 64-bit equality) -/

theorem ptx_ufp64_to_double_equiv (u : Ufp64) (hu : u.Valid)
    (am : BitVec 64) (ae : BitVec 32) (hm : Ufp64MatchesPtx u am ae) :
    ptx_ufp64_to_double am ae = ufp64ToDouble u := by
  obtain ⟨rfl, he⟩ := hm
  simp only [ptx_ufp64_to_double, ufp64ToDouble]
  have hmax : ptxMaxS64 u.m (-u.m) = (u.m ^^^ u.m.sshiftRight 63) - u.m.sshiftRight 63 :=
    bv_max_neg_eq_abs u.m
  have hshr : ptxShrS64' u.m 0x3F#32 = u.m.sshiftRight 63 := rfl
  rw [hmax, hshr]
  cases hexp : u.exp with
  | nan =>
    rw [hexp] at he
    have hadd_nan : Bits.isNaN (f := Format.binary32) (ptxAddF32 ae 0x4B0003FF#32) = true := by
      have h := expMatchesF32_add (e1 := .nan) (e2 := .finite 8389631) he f32_decode_magic_add
        (fun _ _ h1 _ => by cases h1)
      exact h
    rw [bv_to_double_range_special _ (Or.inr (Or.inr hadd_nan)),
        expMatchesF32_isNaN he]
    rfl
  | posInf =>
    rw [hexp] at he
    have hadd_inf : ptxAddF32 ae 0x4B0003FF#32 = 0x7F800000#32 :=
      expMatchesF32_add (e1 := .posInf) (e2 := .finite 8389631) he f32_decode_magic_add
        (fun _ _ h1 _ => by cases h1)
    rw [bv_to_double_range_special _ (Or.inl hadd_inf),
        expMatchesF32_isNaN he, expMatchesF32_gt_zero he]
    simp only [Bool.false_eq_true, ↓reduceIte]
    exact BitVec.or_comm _ _
  | negInf =>
    rw [hexp] at he
    have hadd_inf : ptxAddF32 ae 0x4B0003FF#32 = 0xFF800000#32 :=
      expMatchesF32_add (e1 := .negInf) (e2 := .finite 8389631) he f32_decode_magic_add
        (fun _ _ h1 _ => by cases h1)
    rw [bv_to_double_range_special _ (Or.inr (Or.inl hadd_inf)),
        expMatchesF32_isNaN he, expMatchesF32_gt_zero he, expMatchesF32_eq_negInf he]
    simp only [beq_self_eq_true, Bool.false_eq_true, ↓reduceIte]
    exact BitVec.zero_or
  | finite k =>
    rw [hexp] at he
    rw [Ufp64.Valid, hexp] at hu
    obtain ⟨_, _, _, hlo, hhi, _, _⟩ := hu
    by_cases hnorm : -1022 ≤ k
    · have hma := expMatchesF32_magic_add_normal he hnorm hhi
      have hbi : (BitVec.ofInt 32 (k + 1023) - 1#32).toNat < 2046 := by
        rw [BitVec.toNat_sub, BitVec.toNat_ofInt, Int.emod_eq_of_lt (by omega) (by omega)]
        have h1 : (1#32).toNat = 1 := rfl
        rw [h1]; omega
      rw [hma, bv_to_double_range_normal k hnorm hhi, bv_to_double_exp_bits k hnorm hhi]
      simp only [hbi, ↓reduceIte]
      unfold ptxShrU64
      exact BitVec.or_comm _ _
    · have hsub_hi : k ≤ -1023 := by omega
      have hma_le := expMatchesF32_magic_add_subnormal he hlo hsub_hi
      have hbi : ¬ ((BitVec.ofInt 32 (k + 1023) - 1#32).toNat < 2046) := by
        rw [BitVec.toNat_sub, BitVec.toNat_ofInt]
        have h1 : (1#32).toNat = 1 := rfl
        rw [h1]
        have hmod : (k + 1023) % ((2 ^ 32 : Nat) : Int) =
            if k = -1023 then 0 else ((2 ^ 32 : Nat) : Int) + k + 1023 := by
          split
          · subst_vars; decide
          · have hlt : (k + 1023) + ((2 ^ 32 : Nat) : Int) = ((2 ^ 32 : Nat) : Int) + k + 1023 := by omega
            rw [← Int.add_emod_right (k + 1023) ((2 ^ 32 : Nat) : Int),
                hlt, Int.emod_eq_of_lt (by omega) (by omega)]
        rw [hmod]
        split <;> omega
      have hnotpos : ¬ (k > 0) := by omega
      rw [bv_to_double_range_subnormal _ hma_le,
          expMatchesF32_isNaN he, expMatchesF32_gt_zero he, expMatchesF32_eq_negInf he,
          expMatchesF32_cvtRziS32 he (by omega) (by omega)]
      simp only [hbi, hnotpos, ↓reduceIte, decide_false, Bool.false_eq_true]
      have hsh : (0xFFFFFC0A#32 - BitVec.ofInt 32 k).toNat = (-1014 - k).toNat := by
        rw [BitVec.toNat_sub, BitVec.toNat_ofInt]
        have hmod : k % ((2 ^ 32 : Nat) : Int) = ((2 ^ 32 : Nat) : Int) + k := by
          rw [← Int.add_emod_right k ((2 ^ 32 : Nat) : Int),
              show k + ((2 ^ 32 : Nat) : Int) = ((2 ^ 32 : Nat) : Int) + k by omega,
              Int.emod_eq_of_lt (by omega) (by omega)]
        have hc : (0xFFFFFC0A#32).toNat = 0xFFFFFC0A := rfl
        rw [hmod, hc]; omega
      unfold ptxShrU64
      rw [hsh]
      exact BitVec.or_comm _ _

/-- End-to-end PTX round-trip: `ptx_ufp64_to_double (ptx_ufp64_from_double x)` equals `x`
bit-for-bit on all non-NaN binary64 inputs, and yields canonical qNaN on NaN. -/
theorem ptx_ufp64_roundtrip (x : F64Bits) :
    bitsEq (ptx_ufp64_to_double (ptx_ufp64_from_double x).1 (ptx_ufp64_from_double x).2) x := by
  rw [ptx_ufp64_to_double_equiv (ufp64FromDouble x) (ufp64FromDouble_valid x)
        (ptx_ufp64_from_double x).1 (ptx_ufp64_from_double x).2 (ptx_ufp64_from_double_equiv x)]
  exact ufp64ToDouble_fromDouble x

/-! ## Theorem 3: `ptx_ufp64_mul` matches `ufp64Mul` and `IEEEFloat.Spec.mul` -/

/-- Exactness condition for an out-of-line fallback matching `IEEEFloat.Spec.mul` under `rm`. -/
def FallbackMatchesMul (rm : RoundingMode)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) : Prop :=
  ∀ (a b : Ufp64) (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32),
    a.Valid → b.Valid → Ufp64MatchesPtx a am ae → Ufp64MatchesPtx b bm be →
    Ufp64MatchesPtx
      (ufp64FromDouble ((Spec.mul cudaPolicy Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)).1))
      (fb am ae bm be).1 (fb am ae bm be).2

private theorem valid_exp_bounds {u : Ufp64} (hu : u.Valid) {k : Int} (he : u.exp = .finite k) :
    -1075 ≤ k ∧ k ≤ 1023 := by
  rw [Ufp64.Valid, he] at hu; exact ⟨hu.2.2.2.1, hu.2.2.2.2.1⟩

private theorem ite_prop_eq_decide {P : Prop} [Decidable P] {α : Sort _} (t f : α) :
    (if P then t else f) = (if decide P then t else f) := by
  by_cases h : P <;> simp only [h, decide_true, decide_false, Bool.false_eq_true, ↓reduceIte]

private theorem expMatchesF32_add_one_if {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    {ae be : BitVec 32} (hae : ExpMatchesF32 a.exp ae) (hbe : ExpMatchesF32 b.exp be) (big : Bool) :
    ExpMatchesF32
      (if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp)
      (if big then ptxAddF32 (ptxAddF32 ae be) 0x3F800000#32 else ptxAddF32 ae be) := by
  have he0 : ExpMatchesF32 (a.exp.add b.exp) (ptxAddF32 ae be) :=
    expMatchesF32_add hae hbe (fun k1 k2 h1 h2 => by
      have ⟨h1l, h1h⟩ := valid_exp_bounds ha h1
      have ⟨h2l, h2h⟩ := valid_exp_bounds hb h2
      omega)
  cases big with
  | false => exact he0
  | true =>
    exact expMatchesF32_add he0 expMatchesF32_one (fun k1 k2 h1 h2 => by
      cases h2
      cases hae' : a.exp with
      | nan => simp [Exp.add, hae'] at h1
      | posInf => cases hbe' : b.exp <;> simp [Exp.add, hae', hbe'] at h1
      | negInf => cases hbe' : b.exp <;> simp [Exp.add, hae', hbe'] at h1
      | finite ka =>
        cases hbe' : b.exp with
        | nan => simp [Exp.add, hae', hbe'] at h1
        | posInf => simp [Exp.add, hae', hbe'] at h1
        | negInf => simp [Exp.add, hae', hbe'] at h1
        | finite kb =>
          simp only [Exp.add, hae', hbe', Exp.finite.injEq] at h1
          have ⟨h1l, h1h⟩ := valid_exp_bounds ha hae'
          have ⟨h2l, h2h⟩ := valid_exp_bounds hb hbe'
          omega)

private def ptxRoundProductCore (p : Product128)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    BitVec 64 × BitVec 32 :=
  let topHi := ptxMov64Hi p.top
  let topLo := ptxCvtU32U64 p.top
  let p1 := ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32
  let sh32 := if p1 then 0x3#32 else 0x4#32
  let lo := ptxShfLClamp p.mid topLo sh32
  let mHi := ptxShfLClamp topLo topHi sh32
  let e0 := ptxAddF32 ae be
  let e := if p1 then ptxAddF32 e0 0x3F800000#32 else e0
  let m := (ptxCvtU64U32 lo) ||| (ptxShl64 (ptxCvtU64U32 mHi) 0x20#32)
  let rd3 := m + 0x80#64
  let rd24 := rd3 &&& 0xFFFFFFFFFFFFFF00#64
  let r4 := lo &&& 0xFF#32
  let p2 := ptxSetpNe32 r4 0x80#32
  let r23 := ptxAbsF32 e
  let p3 := ptxSetpLtF32 r23 0x447F8000#32
  if p2 && p3 then (rd24, e)
  else if ptxSetpNe32 r4 0x80#32 then
    if ptxSetpLtF32 r23 0x447F8000#32 || ptxSetpEqF32 e 0xFF800000#32 then (rd24, e)
    else let (fm, fe) := fb am ae bm be; (fm, fe)
  else
    let rd24' :=
      if ptxSetpEq32 ((ptxShl32 p.mid sh32) ||| p.low) 0x0#32 then
        rd3 &&& 0xFFFFFFFFFFFFFE00#64
      else rd24
    if ptxSetpLtF32 r23 0x447F8000#32 || ptxSetpEqF32 e 0xFF800000#32 then (rd24', e)
    else let (fm, fe) := fb am ae bm be; (fm, fe)

private theorem prod_let_eta {α β : Type} (x : α × β) :
    (let (a, b) := x; (a, b)) = x := by
  cases x; rfl

private theorem round_product_ptx_core
    (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (ae be : BitVec 32) (hae : ExpMatchesF32 a.exp ae) (hbe : ExpMatchesF32 b.exp be)
    (p : Product128)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .nearestEven fb) :
    let res := ptxRoundProductCore p a.m ae b.m be fb
    ∃ cold1 cold2,
      (let big := (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000
       let loSpec := ptxFunnelShl p.mid (lo32 p.top) (if big then 3 else 4)
       let eSpec := if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp
       ((((loSpec ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(eSpec.absLt 1022)) = true → cold1 = true) ∧
      (let big := (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000
       let eSpec := if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp
       (!(eSpec.absLt 1022) && (eSpec != .negInf)) = true → cold2 = true) ∧
      Ufp64MatchesPtx (ufp64RoundProduct cudaPolicy p a b cold1 cold2) res.1 res.2 := by
  intro res
  let topHi := ptxMov64Hi p.top
  let topLo := ptxCvtU32U64 p.top
  let p1 := ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32
  let sh32 := if p1 then 0x3#32 else 0x4#32
  let lo := ptxShfLClamp p.mid topLo sh32
  let mHi := ptxShfLClamp topLo topHi sh32
  let e0 := ptxAddF32 ae be
  let e := if p1 then ptxAddF32 e0 0x3F800000#32 else e0
  let m := (ptxCvtU64U32 lo) ||| (ptxShl64 (ptxCvtU64U32 mHi) 0x20#32)
  let rd3 := m + 0x80#64
  let rd24 := rd3 &&& 0xFFFFFFFFFFFFFF00#64
  let r4 := lo &&& 0xFF#32
  let p2 := ptxSetpNe32 r4 0x80#32
  let r23 := ptxAbsF32 e
  let p3 := ptxSetpLtF32 r23 0x447F8000#32
  have hp1 : p1 = decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) := bv_big_rewrite (hi32 p.top)
  have hbig_ite : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then 3 else 4) =
      (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) then 3 else 4) :=
    ite_prop_eq_decide 3 4
  have he_ite : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then
      (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) =
      (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) then
        (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) :=
    ite_prop_eq_decide _ _
  have hlo_eq : lo = ptxFunnelShl p.mid (lo32 p.top)
      (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) then 3 else 4) := by
    change ptxShfLClamp p.mid (lo32 p.top) (if p1 then 0x3#32 else 0x4#32) = _
    rw [hp1]; exact bv_shf_l_3_or_4 p.mid (lo32 p.top) _
  have hm_eq : m = makeI64 lo (ptxFunnelShl (lo32 p.top) (hi32 p.top)
      (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) then 3 else 4)) := by
    have hhi : mHi = ptxFunnelShl (lo32 p.top) (hi32 p.top)
        (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) then 3 else 4) := by
      change ptxShfLClamp (lo32 p.top) (hi32 p.top) (if p1 then 0x3#32 else 0x4#32) = _
      rw [hp1]; exact bv_shf_l_3_or_4 (lo32 p.top) (hi32 p.top) _
    change (ptxCvtU64U32 lo) ||| (ptxShl64 (ptxCvtU64U32 mHi) 0x20#32) = _
    rw [bv_pack_or_shl, hhi]
  have hsh_mid : ptxShl32 p.mid sh32 =
      p.mid <<< (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000) then 3 else 4) := by
    change ptxShl32 p.mid (if p1 then 0x3#32 else 0x4#32) = _
    rw [hp1]; exact bv_shl32_3_or_4 p.mid _
  have he_eq : e = (if decide ((hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000)
      then ptxAddF32 (ptxAddF32 ae be) 0x3F800000#32 else ptxAddF32 ae be) := by
    change (if p1 then ptxAddF32 e0 0x3F800000#32 else e0) = _
    rw [hp1]
  have hp2 : p2 = !(((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) := bv_tie_rewrite lo
  have hres_pull : res =
      (if p2 && p3 then (rd24, e)
       else if p3 || ptxSetpEqF32 e 0xFF800000#32 then
         (if p2 then rd24
          else if ptxSetpEq32 ((ptxShl32 p.mid sh32) ||| p.low) 0x0#32 then
            rd3 &&& 0xFFFFFFFFFFFFFE00#64
          else rd24, e)
       else fb a.m ae b.m be) := by
    have hpull : ∀ (b2 b3 b8 b6 : Bool) (x y : BitVec 64) (ev : BitVec 32) (z : BitVec 64 × BitVec 32),
        (if b2 && b3 then (x, ev)
         else if b2 then
           if b3 || b8 then (x, ev) else let (fm, fe) := z; (fm, fe)
         else
           let x' := if b6 then y else x
           if b3 || b8 then (x', ev) else let (fm, fe) := z; (fm, fe)) =
        (if b2 && b3 then (x, ev)
         else if b3 || b8 then (if b2 then x else if b6 then y else x, ev)
         else z) := by
      intro b2 b3 b8 b6 x y ev z
      cases z
      cases b2 <;> cases b3 <;> cases b8 <;> cases b6 <;> rfl
    exact hpull p2 p3 (ptxSetpEqF32 e 0xFF800000#32)
      (ptxSetpEq32 ((ptxShl32 p.mid sh32) ||| p.low) 0x0#32)
      rd24 (rd3 &&& 0xFFFFFFFFFFFFFE00#64) e (fb a.m ae b.m be)
  have hmain : ∀ (big : Bool)
      (hbig_ite : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then 3 else 4) = (if big then 3 else 4))
      (he_ite : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) =
                (if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp))
      (hlo_eq : lo = ptxFunnelShl p.mid (lo32 p.top) (if big then 3 else 4))
      (hm_eq : m = makeI64 lo (ptxFunnelShl (lo32 p.top) (hi32 p.top) (if big then 3 else 4)))
      (hsh_mid : ptxShl32 p.mid sh32 = p.mid <<< (if big then 3 else 4))
      (he_eq : e = if big then ptxAddF32 (ptxAddF32 ae be) 0x3F800000#32 else ptxAddF32 ae be),
      ∃ cold1 cold2,
        (let bigP := (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000
         let loSpec := ptxFunnelShl p.mid (lo32 p.top) (if bigP then 3 else 4)
         let eSpec := if bigP then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp
         ((((loSpec ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(eSpec.absLt 1022)) = true → cold1 = true) ∧
        (let bigP := (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000
         let eSpec := if bigP then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp
         (!(eSpec.absLt 1022) && (eSpec != .negInf)) = true → cold2 = true) ∧
        Ufp64MatchesPtx (ufp64RoundProduct cudaPolicy p a b cold1 cold2) res.1 res.2 := by
    intro big hbig_ite he_ite hlo_eq hm_eq hsh_mid he_eq
    have he_match : ExpMatchesF32 (if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) e := by
      rw [he_eq]; exact expMatchesF32_add_one_if ha hb hae hbe big
    have hp3 : p3 = (if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp).absLt 1022 :=
      expMatchesF32_absLt he_match expMatchesF32_1022
    have hp8 : ptxSetpEqF32 e 0xFF800000#32 =
        ((if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) == .negInf) :=
      expMatchesF32_eq_negInf he_match
    refine ⟨!(p2 && p3), !(p3 || ((if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) == .negInf)), ?_, ?_, ?_⟩
    · dsimp only
      rw [hbig_ite, he_ite, ← hlo_eq, hp2, hp3]
      cases (((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) <;>
        cases (if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp).absLt 1022 <;>
        (intro h; first | rfl | cases h)
    · dsimp only
      rw [he_ite, hp3]
      have hbool : ∀ (x y : Bool), (!x && !y) = true → !(x || y) = true := by
        intro x y; cases x <;> cases y <;> decide
      exact hbool _ _
    · unfold ufp64RoundProduct
      dsimp only
      rw [hbig_ite, he_ite, ← hlo_eq, ← hm_eq, hres_pull]
      by_cases hfast : (p2 && p3) = true
      · simp only [hfast, Bool.not_true, Bool.false_eq_true, ↓reduceIte, Ufp64MatchesPtx]
        exact ⟨rfl, he_match⟩
      · have hfast_f : (p2 && p3) = false := Bool.eq_false_iff.mpr hfast
        simp only [hfast_f, Bool.not_false, Bool.false_eq_true, ↓reduceIte]
        rw [hp8]
        by_cases hkeep : (p3 || ((if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) == .negInf)) = true
        · simp only [hkeep, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          rw [hp2, hsh_mid]
          unfold ptxSetpEq32
          cases (((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32)
          · simp only [Bool.not_false, ↓reduceIte, Bool.false_and, Ufp64MatchesPtx]
            exact ⟨rfl, he_match⟩
          · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.true_and]
            cases ((p.mid <<< (if big then 3 else 4) ||| p.low) == 0#32)
            · simp only [Bool.false_eq_true, ↓reduceIte, Ufp64MatchesPtx]
              exact ⟨rfl, he_match⟩
            · simp only [↓reduceIte, Ufp64MatchesPtx]
              exact ⟨bv_clear_bit8_rewrite m, he_match⟩
        · have hkeep_f : (p3 || ((if big then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp) == .negInf)) = false :=
            Bool.eq_false_iff.mpr hkeep
          simp only [hkeep_f, Bool.not_false, Bool.false_eq_true, ↓reduceIte]
          exact hfb a b a.m ae b.m be ha hb ⟨rfl, hae⟩ ⟨rfl, hbe⟩
  exact hmain _ hbig_ite he_ite hlo_eq hm_eq hsh_mid he_eq

theorem ptx_ufp64_mul_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .nearestEven fb) :
    let res := ptx_ufp64_mul am ae bm be fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.mul cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  obtain ⟨rfl, hae⟩ := hma
  obtain ⟨rfl, hbe⟩ := hmb
  intro res
  have hres_eq : res = ptxRoundProductCore (ufp64MulExact a.m b.m) a.m ae b.m be fb := by
    rw [← ptx_mul_exact_eq a.m b.m]
    simp only [res, ptx_ufp64_mul, ptxRoundProductCore]
  rw [hres_eq]
  have hcore := round_product_ptx_core a b ha hb ae be hae hbe (ufp64MulExact a.m b.m) fb hfb
  obtain ⟨cold1, cold2, hw1, hw2, hmatch⟩ := hcore
  exact ⟨ufp64Mul cudaPolicy a b cold1 cold2,
    ufp64Mul_valid cudaPolicy a b ha hb cold1 cold2 hw1 hw2,
    hmatch,
    ufp64Mul_correct cudaPolicy cudaPolicy_std a b ha hb cold1 cold2 hw1 hw2⟩

/-! ## Theorem 4: `ptx_ufp64_sqr` matches `ufp64Sqr` and `IEEEFloat.Spec.mul a a` -/

theorem ptx_ufp64_sqr_correct (a : Ufp64) (ha : a.Valid)
    (am : BitVec 64) (ae : BitVec 32) (hma : Ufp64MatchesPtx a am ae)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .nearestEven fb) :
    let res := ptx_ufp64_sqr am ae fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.mul cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble a)).1 := by
  obtain ⟨rfl, hae⟩ := hma
  intro res
  have hres_eq : res = ptxRoundProductCore (ufp64SqrProduct a.m) a.m ae a.m ae fb := by
    rw [← ptx_sqr_product_eq a.m]
    simp only [res, ptx_ufp64_sqr, ptxRoundProductCore]
  rw [hres_eq]
  have hcore := round_product_ptx_core a a ha ha ae ae hae hae (ufp64SqrProduct a.m) fb hfb
  obtain ⟨cold1, cold2, hw1, hw2, hmatch⟩ := hcore
  exact ⟨ufp64Sqr cudaPolicy a cold1 cold2,
    ufp64Sqr_valid cudaPolicy a ha cold1 cold2 hw1 hw2,
    hmatch,
    ufp64Sqr_correct cudaPolicy cudaPolicy_std a ha cold1 cold2 hw1 hw2⟩

/-! ## Theorems 5–7: Directed-rounding `ptx_ufp64_mul_{rz,rd,ru}` match `ufp64MulDir` -/

private theorem mul_dir_aux_ptx
    (rm : RoundingMode) (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (ae be e : BitVec 32) (eExp : Exp)
    (hae : ExpMatchesF32 a.exp ae) (hbe : ExpMatchesF32 b.exp be) (he : ExpMatchesF32 eExp e)
    (mOut : BitVec 64)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul rm fb) :
    let res :=
      if ptxSetpLtF32 (ptxAbsF32 e) 0x447F8000#32 then (mOut, e)
      else if ptxSetpNeuF32 e 0xFF800000#32 then fb a.m ae b.m be
      else (if ptxSetpLtS64 (b.m ^^^ a.m) 0x0#64 then 0xF000000000000000#64 else 0x1000000000000000#64,
            0xFF800000#32)
    Ufp64MatchesPtx (ufp64MulDirAux cudaPolicy rm a b mOut eExp) res.1 res.2 := by
  intro res
  have hlt : ptxSetpLtF32 (ptxAbsF32 e) 0x447F8000#32 = eExp.absLt 1022 :=
    expMatchesF32_absLt he expMatchesF32_1022
  have hneu : ptxSetpNeuF32 e 0xFF800000#32 = !(eExp == .negInf) := by
    unfold ptxSetpNeuF32
    exact congrArg (! ·) (expMatchesF32_eq_negInf he)
  unfold ufp64MulDirAux
  dsimp only [res]
  rw [hlt, hneu, bv_xor_lt_zero_iff_msb]
  cases h : eExp.absLt 1022
  · simp only [Bool.false_eq_true, Bool.not_false, ↓reduceIte]
    cases hneg : (eExp == .negInf)
    · simp only [Bool.not_false, Bool.false_eq_true, ↓reduceIte]
      exact hfb a b a.m ae b.m be ha hb ⟨rfl, hae⟩ ⟨rfl, hbe⟩
    · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Ufp64MatchesPtx]
      exact ⟨by unfold kUfp64One; cases (a.m ^^^ b.m).msb <;> decide, expMatchesF32_negInf⟩
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Ufp64MatchesPtx]
    exact ⟨trivial, he⟩

private def ptxMulRdCore (p : Product128)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    BitVec 64 × BitVec 32 :=
  let topHi := ptxMov64Hi p.top
  let topLo := ptxCvtU32U64 p.top
  let p1 := ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32
  let sh32 := if p1 then 0x3#32 else 0x4#32
  let lo := ptxShfLClamp p.mid topLo sh32
  let mHi := ptxShfLClamp topLo topHi sh32
  let e0 := ptxAddF32 ae be
  let e := if p1 then ptxAddF32 e0 0x3F800000#32 else e0
  let mOut := (ptxShl64 (ptxCvtU64U32 mHi) 0x20#32) ||| (ptxCvtU64U32 (lo &&& 0xFFFFFF00#32))
  if ptxSetpLtF32 (ptxAbsF32 e) 0x447F8000#32 then (mOut, e)
  else if ptxSetpNeuF32 e 0xFF800000#32 then let (fm, fe) := fb am ae bm be; (fm, fe)
  else (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0xF000000000000000#64 else 0x1000000000000000#64,
        0xFF800000#32)

private def ptxMulRuCore (p : Product128)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    BitVec 64 × BitVec 32 :=
  let topHi := ptxMov64Hi p.top
  let topLo := ptxCvtU32U64 p.top
  let p1 := ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32
  let sh32 := if p1 then 0x3#32 else 0x4#32
  let lo := ptxShfLClamp p.mid topLo sh32
  let mHi := ptxShfLClamp topLo topHi sh32
  let e0 := ptxAddF32 ae be
  let e := if p1 then ptxAddF32 e0 0x3F800000#32 else e0
  let p2 := ptxSetpEq32 (((lo &&& 0xFF#32) ||| p.low) ||| ptxShl32 p.mid sh32) 0x0#32
  let mBase := (ptxShl64 (ptxCvtU64U32 mHi) 0x20#32) ||| (ptxCvtU64U32 (lo &&& 0xFFFFFF00#32))
  let mOut := if p2 then mBase else mBase + 0x100#64
  if ptxSetpLtF32 (ptxAbsF32 e) 0x447F8000#32 then (mOut, e)
  else if ptxSetpNeuF32 e 0xFF800000#32 then let (fm, fe) := fb am ae bm be; (fm, fe)
  else (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0xF000000000000000#64 else 0x1000000000000000#64,
        0xFF800000#32)

private def ptxMulRzCore (p : Product128)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    BitVec 64 × BitVec 32 :=
  let topHi := ptxMov64Hi p.top
  let topLo := ptxCvtU32U64 p.top
  let p1 := ptxSetpLtU32 (topHi + 0xFE000000#32) 0xFC000000#32
  let sh32 := if p1 then 0x3#32 else 0x4#32
  let lo := ptxShfLClamp p.mid topLo sh32
  let mHi := ptxShfLClamp topLo topHi sh32
  let e0 := ptxAddF32 ae be
  let e := if p1 then ptxAddF32 e0 0x3F800000#32 else e0
  let p2 := ptxSetpNe32 (((lo &&& 0xFF#32) ||| p.low) ||| ptxShl32 p.mid sh32) 0x0#32
  let hiSh := ptxShl64 (ptxCvtU64U32 mHi) 0x20#32
  let mBase := hiSh ||| (ptxCvtU64U32 (lo &&& 0xFFFFFF00#32))
  let p3 := ptxSetpLtS64 hiSh 0x0#64
  let mOut := if p3 then (if p2 then mBase + 0x100#64 else mBase) else mBase
  if ptxSetpLtF32 (ptxAbsF32 e) 0x447F8000#32 then (mOut, e)
  else if ptxSetpNeuF32 e 0xFF800000#32 then let (fm, fe) := fb am ae bm be; (fm, fe)
  else (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0xF000000000000000#64 else 0x1000000000000000#64,
        0xFF800000#32)

theorem ptx_ufp64_mul_rd_equiv (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .down fb) :
    Ufp64MatchesPtx (ufp64MulDir cudaPolicy .down a b)
      (ptx_ufp64_mul_rd am ae bm be fb).1 (ptx_ufp64_mul_rd am ae bm be fb).2 := by
  obtain ⟨rfl, hae⟩ := hma
  obtain ⟨rfl, hbe⟩ := hmb
  have hres : ptx_ufp64_mul_rd a.m ae b.m be fb =
      ptxMulRdCore (ufp64MulExact a.m b.m) a.m ae b.m be fb := by
    rw [← ptx_mul_exact_eq a.m b.m]
    simp only [ptx_ufp64_mul_rd, ptxMulRdCore]
  rw [hres]
  simp only [ptxMulRdCore, ufp64MulDir, dirMulRoundMant]
  let p := ufp64MulExact a.m b.m
  have hp1 : ptxSetpLtU32 (ptxMov64Hi p.top + 0xFE000000#32) 0xFC000000#32 =
      (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32) := bv_big_dir_rewrite (hi32 p.top)
  rw [hp1]
  generalize (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32) = big
  have he_match := expMatchesF32_add_one_if ha hb hae hbe big
  rw [show ptxCvtU32U64 p.top = lo32 p.top from rfl,
      show ptxMov64Hi p.top = hi32 p.top from rfl,
      bv_shf_l_3_or_4 p.mid (lo32 p.top) big,
      bv_shf_l_3_or_4 (lo32 p.top) (hi32 p.top) big,
      bv_mask_lo_pack]
  exact mul_dir_aux_ptx .down a b ha hb ae be _ _ hae hbe he_match _ fb hfb

theorem ptx_ufp64_mul_rd_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .down fb) :
    let res := ptx_ufp64_mul_rd am ae bm be fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.mul cudaPolicy Format.binary64 .down (ufp64ToDouble a) (ufp64ToDouble b)).1 :=
  ⟨ufp64MulDir cudaPolicy .down a b,
   ufp64MulDir_valid cudaPolicy cudaPolicy_std (Or.inr (Or.inl rfl)) a b ha hb,
   ptx_ufp64_mul_rd_equiv a b ha hb am ae bm be hma hmb fb hfb,
   ufp64MulDir_correct cudaPolicy cudaPolicy_std (Or.inr (Or.inl rfl)) a b ha hb⟩

theorem ptx_ufp64_mul_ru_equiv (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .up fb) :
    Ufp64MatchesPtx (ufp64MulDir cudaPolicy .up a b)
      (ptx_ufp64_mul_ru am ae bm be fb).1 (ptx_ufp64_mul_ru am ae bm be fb).2 := by
  obtain ⟨rfl, hae⟩ := hma
  obtain ⟨rfl, hbe⟩ := hmb
  have hres : ptx_ufp64_mul_ru a.m ae b.m be fb =
      ptxMulRuCore (ufp64MulExact a.m b.m) a.m ae b.m be fb := by
    rw [← ptx_mul_exact_eq a.m b.m]
    simp only [ptx_ufp64_mul_ru, ptxMulRuCore]
  rw [hres]
  simp only [ptxMulRuCore, ufp64MulDir, dirMulRoundMant]
  let p := ufp64MulExact a.m b.m
  have hp1 : ptxSetpLtU32 (ptxMov64Hi p.top + 0xFE000000#32) 0xFC000000#32 =
      (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32) := bv_big_dir_rewrite (hi32 p.top)
  rw [hp1]
  generalize (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32) = big
  have he_match := expMatchesF32_add_one_if ha hb hae hbe big
  rw [show ptxCvtU32U64 p.top = lo32 p.top from rfl,
      show ptxMov64Hi p.top = hi32 p.top from rfl,
      bv_shf_l_3_or_4 p.mid (lo32 p.top) big,
      bv_shf_l_3_or_4 (lo32 p.top) (hi32 p.top) big,
      bv_shl32_3_or_4 p.mid big,
      bv_mask_lo_pack]
  have hflip : ∀ (u v w : BitVec 32) (x y : BitVec 64),
      (if ptxSetpEq32 ((u ||| w) ||| v) 0x0#32 = true then x else y) =
      (if (((u ||| v) ||| w) != 0#32) = true then y else x) := by
    intro u v w x y
    have hcond : ptxSetpEq32 ((u ||| w) ||| v) 0x0#32 = !(((u ||| v) ||| w) != 0#32) := by
      unfold ptxSetpEq32; bv_decide
    rw [hcond]
    cases (((u ||| v) ||| w) != 0#32) <;> rfl
  rw [hflip]
  exact mul_dir_aux_ptx .up a b ha hb ae be _ _ hae hbe he_match _ fb hfb

theorem ptx_ufp64_mul_ru_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .up fb) :
    let res := ptx_ufp64_mul_ru am ae bm be fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.mul cudaPolicy Format.binary64 .up (ufp64ToDouble a) (ufp64ToDouble b)).1 :=
  ⟨ufp64MulDir cudaPolicy .up a b,
   ufp64MulDir_valid cudaPolicy cudaPolicy_std (Or.inr (Or.inr rfl)) a b ha hb,
   ptx_ufp64_mul_ru_equiv a b ha hb am ae bm be hma hmb fb hfb,
   ufp64MulDir_correct cudaPolicy cudaPolicy_std (Or.inr (Or.inr rfl)) a b ha hb⟩

theorem ptx_ufp64_mul_rz_equiv (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .towardZero fb) :
    Ufp64MatchesPtx (ufp64MulDir cudaPolicy .towardZero a b)
      (ptx_ufp64_mul_rz am ae bm be fb).1 (ptx_ufp64_mul_rz am ae bm be fb).2 := by
  obtain ⟨rfl, hae⟩ := hma
  obtain ⟨rfl, hbe⟩ := hmb
  have hres : ptx_ufp64_mul_rz a.m ae b.m be fb =
      ptxMulRzCore (ufp64MulExact a.m b.m) a.m ae b.m be fb := by
    rw [← ptx_mul_exact_eq a.m b.m]
    simp only [ptx_ufp64_mul_rz, ptxMulRzCore]
  rw [hres]
  simp only [ptxMulRzCore, ufp64MulDir, dirMulRoundMant]
  let p := ufp64MulExact a.m b.m
  have hp1 : ptxSetpLtU32 (ptxMov64Hi p.top + 0xFE000000#32) 0xFC000000#32 =
      (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32) := bv_big_dir_rewrite (hi32 p.top)
  rw [hp1]
  generalize (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32) = big
  have he_match := expMatchesF32_add_one_if ha hb hae hbe big
  rw [show ptxCvtU32U64 p.top = lo32 p.top from rfl,
      show ptxMov64Hi p.top = hi32 p.top from rfl,
      bv_shf_l_3_or_4 p.mid (lo32 p.top) big,
      bv_shf_l_3_or_4 (lo32 p.top) (hi32 p.top) big,
      bv_shl32_3_or_4 p.mid big,
      bv_mask_lo_pack,
      bv_hi_lt_zero_iff_makeI64_lt_zero
        (ptxFunnelShl (lo32 p.top) (hi32 p.top) (if big then 3 else 4))
        (ptxFunnelShl p.mid (lo32 p.top) (if big then 3 else 4))]
  have h_inex : ∀ (u v w : BitVec 32),
      ptxSetpNe32 ((u ||| w) ||| v) 0x0#32 = (((u ||| v) ||| w) != 0#32) := by
    intro u v w; unfold ptxSetpNe32; bv_decide
  rw [h_inex]
  have hite_and : ∀ (c1 c2 : Bool) (x y : BitVec 64),
      (if c1 then (if c2 then x else y) else y) = (if (c1 && c2) then x else y) := by
    intro c1 c2 x y; cases c1 <;> cases c2 <;> rfl
  rw [hite_and]
  exact mul_dir_aux_ptx .towardZero a b ha hb ae be _ _ hae hbe he_match _ fb hfb

theorem ptx_ufp64_mul_rz_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesMul .towardZero fb) :
    let res := ptx_ufp64_mul_rz am ae bm be fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.mul cudaPolicy Format.binary64 .towardZero (ufp64ToDouble a) (ufp64ToDouble b)).1 :=
  ⟨ufp64MulDir cudaPolicy .towardZero a b,
   ufp64MulDir_valid cudaPolicy cudaPolicy_std (Or.inl rfl) a b ha hb,
   ptx_ufp64_mul_rz_equiv a b ha hb am ae bm be hma hmb fb hfb,
   ufp64MulDir_correct cudaPolicy cudaPolicy_std (Or.inl rfl) a b ha hb⟩

/-! ## Theorems 8–9: PTX comparisons `ptx_ufp64_lt` and `ptx_ufp64_eq` match `IEEEFloat.Spec` -/

/-- Canonical infinity invariant satisfied by `ufp64(double)` and all `ufp64` arithmetic:
infinities carry mantissa `±2^60` (or `±2^61`, which `make_exact_ord_key` normalizes to `±2^60`). -/
def CanonicalInf (u : Ufp64) : Prop :=
  u.exp = .posInf → u.m.toInt.natAbs = 2 ^ 60 ∨ u.m.toInt.natAbs = 2 ^ 61

private def ptxOrdKey (m : BitVec 64) (e : BitVec 32) : BitVec 64 × BitVec 32 × BitVec 32 :=
  let hi := ptxMov64Hi m
  let lo := ptxCvtU32U64 m
  let r4 := (hi &&& 0x1FFFFFFF#32) ||| lo
  let m' :=
    if ptxSetpNe32 r4 0x0#32 then m
    else (ptxShl64 (ptxCvtU64U32 (ptxShrS32' hi 0x1#32)) 0x20#32) ||| (m &&& 0xFFFFFFFF#64)
  let e' := if ptxSetpEq32 r4 0x0#32 then ptxAddF32 e 0x3F800000#32 else e
  let keyE := ptxMaxNaNF32 (ptxAddF32 e' 0x45000000#32) 0x0#32
  let se := if ptxSetpLtS64 m 0x0#64 then ptxNegF32 keyE else keyE
  (m', keyE, se)

private theorem bv_ordkey_carry_iff (m : BitVec 64)
    (hrange : (BitVec.sle 0x1000000000000000#64 m && BitVec.sle m 0x2000000000000000#64) ||
              (BitVec.sle 0xE000000000000000#64 m && BitVec.sle m 0xF000000000000000#64)) :
    (((ptxMov64Hi m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 m) == 0#32) =
      (m == 0x2000000000000000#64 || m == 0xE000000000000000#64) := by
  unfold ptxMov64Hi hi32 ptxCvtU32U64 lo32
  bv_decide

private theorem bv_ordkey_range_of_bounds (m : BitVec 64)
    (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61) :
    ((BitVec.sle 0x1000000000000000#64 m && BitVec.sle m 0x2000000000000000#64) ||
     (BitVec.sle 0xE000000000000000#64 m && BitVec.sle m 0xF000000000000000#64)) = true := by
  have h1 : (0x1000000000000000#64).toInt = 2 ^ 60 := by decide
  have h2 : (0x2000000000000000#64).toInt = 2 ^ 61 := by decide
  have h3 : (0xE000000000000000#64).toInt = -(2 ^ 61) := by decide
  have h4 : (0xF000000000000000#64).toInt = -(2 ^ 60) := by decide
  simp only [BitVec.sle, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, h1, h2, h3, h4]
  omega

private theorem bv_ordkey_lt0_eq_msb (m : BitVec 64) :
    ptxSetpLtS64 m 0x0#64 = m.msb := by
  unfold ptxSetpLtS64
  rw [BitVec.msb_eq_toInt]
  rfl

private theorem ptxOrdKey_nan {u : Ufp64} {m : BitVec 64} {e : BitVec 32}
    (he : u.exp = .nan) (hm : Ufp64MatchesPtx u m e) :
    ExpMatchesF32 .nan (ptxOrdKey m e).2.2 := by
  have hnan : ExpMatchesF32 .nan e := by obtain ⟨_, he'⟩ := hm; rwa [he] at he'
  unfold ptxOrdKey
  have he' : ExpMatchesF32 .nan (if ptxSetpEq32 ((ptxMov64Hi m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 m) 0x0#32
      then ptxAddF32 e 0x3F800000#32 else e) := by
    split
    · exact expMatchesF32_add hnan expMatchesF32_one (fun _ _ h _ => by cases h)
    · exact hnan
  have hadd : ExpMatchesF32 .nan (ptxAddF32 _ 0x45000000#32) :=
    expMatchesF32_add he' expMatchesF32_2048 (fun _ _ h _ => by cases h)
  have hmax : ExpMatchesF32 .nan (ptxMaxNaNF32 _ 0x0#32) :=
    expMatchesF32_maxNaN hadd expMatchesF32_zero
  dsimp only
  split
  · exact expMatchesF32_neg hmax
  · exact hmax

private theorem ptxOrdKey_negInf {u : Ufp64} {m : BitVec 64} {e : BitVec 32}
    (he : u.exp = .negInf) (hm : Ufp64MatchesPtx u m e) :
    ExpMatchesF32 (.finite 0) (ptxOrdKey m e).2.1 ∧
    ExpMatchesF32 (.finite 0) (ptxOrdKey m e).2.2 := by
  have hneg : ExpMatchesF32 .negInf e := by obtain ⟨_, he'⟩ := hm; rwa [he] at he'
  unfold ptxOrdKey
  have he' : ExpMatchesF32 .negInf (if ptxSetpEq32 ((ptxMov64Hi m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 m) 0x0#32
      then ptxAddF32 e 0x3F800000#32 else e) := by
    split
    · exact expMatchesF32_add hneg expMatchesF32_one (fun _ _ h _ => by cases h)
    · exact hneg
  have hadd : ExpMatchesF32 .negInf (ptxAddF32 _ 0x45000000#32) :=
    expMatchesF32_add he' expMatchesF32_2048 (fun _ _ h _ => by cases h)
  have hmax : ExpMatchesF32 (.finite 0) (ptxMaxNaNF32 _ 0x0#32) :=
    expMatchesF32_maxNaN hadd expMatchesF32_zero
  refine ⟨hmax, ?_⟩
  dsimp only
  split
  · simpa using expMatchesF32_neg hmax
  · exact hmax

private theorem ptxOrdKey_posInf {u : Ufp64} {m : BitVec 64} {e : BitVec 32}
    (hu : u.Valid) (hc : CanonicalInf u) (he : u.exp = .posInf) (hm : Ufp64MatchesPtx u m e) :
    ExpMatchesF32 .posInf (ptxOrdKey m e).2.1 ∧
    ExpMatchesF32 (if u.m.msb then .negInf else .posInf) (ptxOrdKey m e).2.2 ∧
    (ptxOrdKey m e).1 = (if u.m.msb then -kUfp64One else kUfp64One) := by
  obtain ⟨rfl, hpos⟩ := hm
  rw [he] at hpos
  unfold Ufp64.Valid at hu; rw [he] at hu
  have hcan := hc he
  have hrange := bv_ordkey_range_of_bounds u.m hu.1 hu.2.1
  have hcarry := bv_ordkey_carry_iff u.m hrange
  unfold ptxOrdKey
  have he' : ExpMatchesF32 .posInf (if ptxSetpEq32 ((ptxMov64Hi u.m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 u.m) 0x0#32
      then ptxAddF32 e 0x3F800000#32 else e) := by
    split
    · exact expMatchesF32_add hpos expMatchesF32_one (fun _ _ h _ => by cases h)
    · exact hpos
  have hadd : ExpMatchesF32 .posInf (ptxAddF32 _ 0x45000000#32) :=
    expMatchesF32_add he' expMatchesF32_2048 (fun _ _ h _ => by cases h)
  have hmax : ExpMatchesF32 .posInf (ptxMaxNaNF32 _ 0x0#32) :=
    expMatchesF32_maxNaN hadd expMatchesF32_zero
  refine ⟨hmax, ?_, ?_⟩
  · dsimp only
    rw [bv_ordkey_lt0_eq_msb]
    cases u.m.msb
    · exact hmax
    · exact expMatchesF32_neg hmax
  · dsimp only
    have hmsb := BitVec.msb_eq_toInt (x := u.m)
    rcases hcan with h60 | h61
    · by_cases hneg : u.m.toInt < 0
      · have hm_eq : u.m = 0xF000000000000000#64 := by
          apply BitVec.eq_of_toInt_eq; rw [show (0xF000000000000000#64).toInt = -(2 ^ 60) from by decide]; omega
        rw [hm_eq]; decide
      · have hm_eq : u.m = 0x1000000000000000#64 := by
          apply BitVec.eq_of_toInt_eq; rw [show (0x1000000000000000#64).toInt = 2 ^ 60 from by decide]; omega
        rw [hm_eq]; decide
    · by_cases hneg : u.m.toInt < 0
      · have hm_eq : u.m = 0xE000000000000000#64 := by
          apply BitVec.eq_of_toInt_eq; rw [show (0xE000000000000000#64).toInt = -(2 ^ 61) from by decide]; omega
        rw [hm_eq]; decide
      · have hm_eq : u.m = 0x2000000000000000#64 := by
          apply BitVec.eq_of_toInt_eq; rw [show (0x2000000000000000#64).toInt = 2 ^ 61 from by decide]; omega
        rw [hm_eq]; decide

private theorem ptxOrdKey_finite {u : Ufp64} {k : Int} {m : BitVec 64} {e : BitVec 32}
    (hu : u.Valid) (he : u.exp = .finite k) (hm : Ufp64MatchesPtx u m e) :
    ∃ ec : Int, -1074 ≤ ec ∧ ec ≤ 1023 ∧
      ExpMatchesF32 (.finite (ec + 2048)) (ptxOrdKey m e).2.1 ∧
      ExpMatchesF32 (.finite (if u.m.msb then -(ec + 2048) else ec + 2048)) (ptxOrdKey m e).2.2 ∧
      2 ^ 60 ≤ (ptxOrdKey m e).1.toInt.natAbs ∧ (ptxOrdKey m e).1.toInt.natAbs < 2 ^ 61 ∧
      ((ptxOrdKey m e).1.toInt < 0 ↔ u.m.msb = true) ∧
      (decode (f := Format.binary64) (ufp64ToDouble u)).rat =
        ((ptxOrdKey m e).1.toInt : Rat) * (2 : Rat) ^ (ec - 60) := by
  obtain ⟨rfl, hfe⟩ := hm
  rw [he] at hfe
  have hrat := ufp64ToDouble_rat hu he
  unfold Ufp64.Valid at hu; rw [he] at hu
  rcases hu with ⟨hlo, hhi, hlow, hklo, hkhi, h1023, hsub⟩
  have hrange := bv_ordkey_range_of_bounds u.m hlo hhi
  have hcarry := bv_ordkey_carry_iff u.m hrange
  have hmsb := BitVec.msb_eq_toInt (x := u.m)
  by_cases h2p61 : u.m.toInt.natAbs = 2 ^ 61
  · have hlt1023 : k < 1023 := Classical.byContradiction fun hge => by
      have hkeq : k = 1023 := by omega
      have := h1023 hkeq; omega
    have hm_cases : u.m = 0x2000000000000000#64 ∨ u.m = 0xE000000000000000#64 := by
      by_cases hneg : u.m.toInt < 0
      · right; apply BitVec.eq_of_toInt_eq
        rw [show (0xE000000000000000#64).toInt = -(2 ^ 61) from by decide]; omega
      · left; apply BitVec.eq_of_toInt_eq
        rw [show (0x2000000000000000#64).toInt = 2 ^ 61 from by decide]; omega
    have heq_true : ptxSetpEq32 ((ptxMov64Hi u.m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 u.m) 0x0#32 = true := by
      rcases hm_cases with h | h <;> (rw [h]; decide)
    have hm'_val : (ptxOrdKey u.m e).1 = if u.m.msb then 0xF000000000000000#64 else 0x1000000000000000#64 := by
      unfold ptxOrdKey; dsimp only; rcases hm_cases with h | h <;> (rw [h]; decide)
    have hke : ExpMatchesF32 (.finite (k + 1 + 2048)) (ptxOrdKey u.m e).2.1 := by
      unfold ptxOrdKey; dsimp only; rw [heq_true]; simp only [↓reduceIte]
      have h1 : ExpMatchesF32 (.finite (k + 1)) (ptxAddF32 e 0x3F800000#32) :=
        expMatchesF32_add hfe expMatchesF32_one (fun a b ha hb => by cases ha; cases hb; omega)
      have h2 : ExpMatchesF32 (.finite (k + 1 + 2048)) (ptxAddF32 (ptxAddF32 e 0x3F800000#32) 0x45000000#32) :=
        expMatchesF32_add h1 expMatchesF32_2048 (fun a b ha hb => by cases ha; cases hb; omega)
      have h3 := expMatchesF32_maxNaN h2 expMatchesF32_zero
      have hmax : Exp.maxNaN (.finite (k + 1 + 2048)) (.finite 0) = .finite (k + 1 + 2048) := by
        unfold Exp.maxNaN; congr 1
        simp only [max, show ¬ (k + 1 + 2048 ≤ 0) by omega, ↓reduceIte]
      rwa [hmax] at h3
    refine ⟨k + 1, by omega, by omega, hke, ?_, ?_, ?_, ?_, ?_⟩
    · unfold ptxOrdKey at hke ⊢; dsimp only at hke ⊢
      rw [bv_ordkey_lt0_eq_msb]
      cases u.m.msb
      · exact hke
      · exact expMatchesF32_neg hke
    · rw [hm'_val]; cases u.m.msb <;> decide
    · rw [hm'_val]; cases u.m.msb <;> decide
    · rw [hm'_val]; cases u.m.msb <;> decide
    · rw [hrat, hm'_val]
      have hpow : (2 : Rat) ^ (k + 1 - 60) = (2 : Rat) * (2 : Rat) ^ (k - 60) := by
        have h1 : k + 1 - 60 = 1 + (k - 60) := by omega
        rw [h1, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
        have : (2 : Rat) ^ (1 : Int) = 2 := by decide
        rw [this]
      rw [hpow]
      rcases hm_cases with h | h <;> rw [h]
      · have : ((0x2000000000000000#64).toInt : Rat) = ((0x1000000000000000#64).toInt : Rat) * (2 : Int) := by
          rw [← Rat.intCast_mul]; exact_mod_cast (by decide : (0x2000000000000000#64).toInt = (0x1000000000000000#64).toInt * 2)
        simp only [show (0x2000000000000000#64).msb = false from by decide, Bool.false_eq_true, ↓reduceIte]
        rw [this, Rat.mul_assoc]; rfl
      · have : ((0xE000000000000000#64).toInt : Rat) = ((0xF000000000000000#64).toInt : Rat) * (2 : Int) := by
          rw [← Rat.intCast_mul]; exact_mod_cast (by decide : (0xE000000000000000#64).toInt = (0xF000000000000000#64).toInt * 2)
        simp only [show (0xE000000000000000#64).msb = true from by decide, ↓reduceIte]
        rw [this, Rat.mul_assoc]; rfl
  · have hlt61 : u.m.toInt.natAbs < 2 ^ 61 := by omega
    have hk_ge_1074 : -1074 ≤ k := Classical.byContradiction fun hlt => by
      have hkeq : k = -1075 := by omega
      have hdvd := hsub (by omega)
      have hpow : (-1014 - k).toNat = 61 := by omega
      rw [hpow] at hdvd
      rcases hdvd with ⟨q, hq⟩
      have : q = 0 ∨ q ≥ 1 := by omega
      rcases this with rfl | hq1 <;> omega
    have hneq_2p61 : (u.m == 0x2000000000000000#64 || u.m == 0xE000000000000000#64) = false := by
      simp only [Bool.or_eq_false_iff, beq_eq_false_iff_ne]
      constructor <;> intro hc <;> rw [hc] at hlt61 <;> exact absurd hlt61 (by decide)
    rw [hneq_2p61] at hcarry
    have heq_false : ptxSetpEq32 ((ptxMov64Hi u.m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 u.m) 0x0#32 = false := hcarry
    have hne_true : ptxSetpNe32 ((ptxMov64Hi u.m &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 u.m) 0x0#32 = true := by
      unfold ptxSetpNe32; simp [bne, hcarry]
    have hm'_eq : (ptxOrdKey u.m e).1 = u.m := by
      unfold ptxOrdKey; dsimp only; rw [hne_true]; simp
    have hke : ExpMatchesF32 (.finite (k + 2048)) (ptxOrdKey u.m e).2.1 := by
      unfold ptxOrdKey; dsimp only; rw [heq_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      have h2 : ExpMatchesF32 (.finite (k + 2048)) (ptxAddF32 e 0x45000000#32) :=
        expMatchesF32_add hfe expMatchesF32_2048 (fun a b ha hb => by cases ha; cases hb; omega)
      have h3 := expMatchesF32_maxNaN h2 expMatchesF32_zero
      have hmax : Exp.maxNaN (.finite (k + 2048)) (.finite 0) = .finite (k + 2048) := by
        unfold Exp.maxNaN; congr 1
        simp only [max, show ¬ (k + 2048 ≤ 0) by omega, ↓reduceIte]
      rwa [hmax] at h3
    refine ⟨k, hk_ge_1074, hkhi, hke, ?_, ?_, ?_, ?_, ?_⟩
    · unfold ptxOrdKey at hke ⊢; dsimp only at hke ⊢
      rw [bv_ordkey_lt0_eq_msb]
      cases u.m.msb
      · exact hke
      · exact expMatchesF32_neg hke
    · rw [hm'_eq]; exact hlo
    · rw [hm'_eq]; exact hlt61
    · rw [hm'_eq, hmsb]; simp
    · rw [hm'_eq, hrat]

private theorem rat_binade_pos_lt {e1 e2 : Int} {m1 m2 : Int}
    (he : e1 < e2) (h1hi : m1 < 2 ^ 61) (h2lo : 2 ^ 60 ≤ m2) :
    (m1 : Rat) * (2 : Rat) ^ (e1 - 60) < (m2 : Rat) * (2 : Rat) ^ (e2 - 60) := by
  have hp1 : (0 : Rat) < (2 : Rat) ^ (e1 - 60) := RoundInterval.zpow_pos' (by decide) _
  have hp2 : (0 : Rat) < (2 : Rat) ^ (e2 - 60) := RoundInterval.zpow_pos' (by decide) _
  have hlt1 : (m1 : Rat) < (2 : Rat) ^ (61 : Int) := by
    have : (2 : Rat) ^ (61 : Int) = ((2 ^ 61 : Int) : Rat) := by decide
    rw [this]; exact_mod_cast h1hi
  have hle2 : (2 : Rat) ^ (60 : Int) ≤ (m2 : Rat) := by
    have : (2 : Rat) ^ (60 : Int) = ((2 ^ 60 : Int) : Rat) := by decide
    rw [this]; exact_mod_cast h2lo
  have ha : (m1 : Rat) * (2 : Rat) ^ (e1 - 60) < (2 : Rat) ^ (61 : Int) * (2 : Rat) ^ (e1 - 60) := by
    have hdiff : 0 < ((2 : Rat) ^ (61 : Int) - (m1 : Rat)) * (2 : Rat) ^ (e1 - 60) :=
      Rat.mul_pos (by grind) hp1
    grind
  have hb : (2 : Rat) ^ (61 : Int) * (2 : Rat) ^ (e1 - 60) = (2 : Rat) ^ (e1 + 1) := by
    rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 1; omega
  have hc : (2 : Rat) ^ (e1 + 1) ≤ (2 : Rat) ^ e2 :=
    RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
  have hd : (2 : Rat) ^ e2 = (2 : Rat) ^ (60 : Int) * (2 : Rat) ^ (e2 - 60) := by
    rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 1; omega
  have he' : (2 : Rat) ^ (60 : Int) * (2 : Rat) ^ (e2 - 60) ≤ (m2 : Rat) * (2 : Rat) ^ (e2 - 60) := by
    have hdiff : 0 ≤ ((m2 : Rat) - (2 : Rat) ^ (60 : Int)) * (2 : Rat) ^ (e2 - 60) :=
      Rat.mul_nonneg (by grind) (Rat.le_of_lt hp2)
    grind
  rw [hb] at ha; rw [hd] at hc; grind

private theorem rat_ordkey_finite_cmp {e1 e2 : Int} {m1 m2 : Int}
    (h1e : -1074 ≤ e1) (h2e : -1074 ≤ e2)
    (h1lo : 2 ^ 60 ≤ m1.natAbs) (h1hi : m1.natAbs < 2 ^ 61)
    (h2lo : 2 ^ 60 ≤ m2.natAbs) (h2hi : m2.natAbs < 2 ^ 61) :
    let se1 : Int := if m1 < 0 then -(e1 + 2048) else e1 + 2048
    let se2 : Int := if m2 < 0 then -(e2 + 2048) else e2 + 2048
    let r1 : Rat := (m1 : Rat) * (2 : Rat) ^ (e1 - 60)
    let r2 : Rat := (m2 : Rat) * (2 : Rat) ^ (e2 - 60)
    (se1 < se2 ∨ (se1 = se2 ∧ m1 < m2) ↔ r1 < r2) ∧
    (se1 = se2 ∧ m1 = m2 ↔ r1 = r2) := by
  intro se1 se2 r1 r2
  have hp1 : (0 : Rat) < (2 : Rat) ^ (e1 - 60) := RoundInterval.zpow_pos' (by decide) _
  have hp2 : (0 : Rat) < (2 : Rat) ^ (e2 - 60) := RoundInterval.zpow_pos' (by decide) _
  have hr_strict : ∀ {e1' e2' m1' m2' : Int}, -1074 ≤ e1' → -1074 ≤ e2' →
      2 ^ 60 ≤ m1'.natAbs → m1'.natAbs < 2 ^ 61 → 2 ^ 60 ≤ m2'.natAbs → m2'.natAbs < 2 ^ 61 →
      ((if m1' < 0 then -(e1' + 2048) else e1' + 2048) < (if m2' < 0 then -(e2' + 2048) else e2' + 2048) ∨
       ((if m1' < 0 then -(e1' + 2048) else e1' + 2048) = (if m2' < 0 then -(e2' + 2048) else e2' + 2048) ∧ m1' < m2')) →
      (m1' : Rat) * (2 : Rat) ^ (e1' - 60) < (m2' : Rat) * (2 : Rat) ^ (e2' - 60) := by
    intro e1' e2' m1' m2' he1' he2' h1lo' h1hi' h2lo' h2hi' hcond
    have hp1' : (0 : Rat) < (2 : Rat) ^ (e1' - 60) := RoundInterval.zpow_pos' (by decide) _
    have hp2' : (0 : Rat) < (2 : Rat) ^ (e2' - 60) := RoundInterval.zpow_pos' (by decide) _
    by_cases hn1 : m1' < 0 <;> by_cases hn2 : m2' < 0
    · simp only [hn1, hn2, ↓reduceIte] at hcond
      rcases hcond with hlt | ⟨heq, hmlt⟩
      · have hpos := rat_binade_pos_lt (e1 := e2') (e2 := e1') (m1 := -m2') (m2 := -m1')
          (by omega) (by omega) (by omega)
        simp only [Rat.intCast_neg] at hpos; grind
      · have he_eq : e1' = e2' := by omega
        subst he_eq
        have hpos_d : (0 : Rat) < (m2' : Rat) - (m1' : Rat) := by
          rw [← Rat.intCast_sub]; exact_mod_cast (by omega : (0 : Int) < m2' - m1')
        have hdiff : 0 < ((m2' : Rat) - (m1' : Rat)) * (2 : Rat) ^ (e1' - 60) :=
          Rat.mul_pos hpos_d hp1'
        grind
    · have hr1_neg : (m1' : Rat) * (2 : Rat) ^ (e1' - 60) < 0 := by
        have h1 : (m1' : Rat) < 0 := by exact_mod_cast hn1
        have : 0 < (-(m1' : Rat)) * (2 : Rat) ^ (e1' - 60) := Rat.mul_pos (by grind) hp1'
        grind
      have hr2_pos : 0 < (m2' : Rat) * (2 : Rat) ^ (e2' - 60) := by
        have h2 : (0 : Rat) < (m2' : Rat) := by exact_mod_cast (by omega : (0 : Int) < m2')
        exact Rat.mul_pos h2 hp2'
      grind
    · simp only [hn1, hn2, ↓reduceIte] at hcond; omega
    · simp only [hn1, hn2, ↓reduceIte] at hcond
      rcases hcond with hlt | ⟨heq, hmlt⟩
      · exact rat_binade_pos_lt (by omega) (by omega) (by omega)
      · have he_eq : e1' = e2' := by omega
        subst he_eq
        have hpos_d : (0 : Rat) < (m2' : Rat) - (m1' : Rat) := by
          rw [← Rat.intCast_sub]; exact_mod_cast (by omega : (0 : Int) < m2' - m1')
        have hdiff : 0 < ((m2' : Rat) - (m1' : Rat)) * (2 : Rat) ^ (e1' - 60) :=
          Rat.mul_pos hpos_d hp1'
        grind
  constructor
  · constructor
    · exact hr_strict h1e h2e h1lo h1hi h2lo h2hi
    · intro hrlt
      exact Classical.byContradiction fun hnot => by
        have hge : se2 < se1 ∨ (se2 = se1 ∧ m2 < m1) ∨ (se1 = se2 ∧ m1 = m2) := by omega
        rcases hge with hgt | hgt | ⟨heq, hmeq⟩
        · have := hr_strict h2e h1e h2lo h2hi h1lo h1hi (Or.inl hgt); grind
        · have := hr_strict h2e h1e h2lo h2hi h1lo h1hi (Or.inr hgt); grind
        · have he_eq : e1 = e2 := by
            by_cases hn1 : m1 < 0 <;> by_cases hn2 : m2 < 0 <;> simp only [se1, se2, hn1, hn2, ↓reduceIte] at heq <;> omega
          subst he_eq; subst hmeq; grind
  · constructor
    · rintro ⟨heq, hmeq⟩
      have he_eq : e1 = e2 := by
        by_cases hn1 : m1 < 0 <;> by_cases hn2 : m2 < 0 <;> simp only [se1, se2, hn1, hn2, ↓reduceIte] at heq <;> omega
      subst he_eq; subst hmeq; rfl
    · intro hreq
      exact Classical.byContradiction fun hnot => by
        have hne : (se1 < se2 ∨ (se1 = se2 ∧ m1 < m2)) ∨ (se2 < se1 ∨ (se2 = se1 ∧ m2 < m1)) := by omega
        rcases hne with hlt | hgt
        · have := hr_strict h1e h2e h1lo h1hi h2lo h2hi hlt; grind
        · have := hr_strict h2e h1e h2lo h2hi h1lo h1hi hgt; grind

private theorem ptx_ufp64_lt_unfold (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32) :
    ptx_ufp64_lt am ae bm be =
      let (ma', kea, sea) := ptxOrdKey am ae
      let (mb', _, seb) := ptxOrdKey bm be
      if ptxSetpLtF32 sea seb || (ptxSetpLtS64 ma' mb' && (ptxSetpNeuF32 kea 0x0#32 && ptxSetpEqF32 sea seb))
      then 0x1#32 else 0x0#32 := by
  simp only [ptx_ufp64_lt, ptxOrdKey]
  split <;> split <;> rfl

private theorem ptx_ufp64_eq_unfold (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32) :
    ptx_ufp64_eq am ae bm be =
      let (ma', kea, sea) := ptxOrdKey am ae
      let (mb', _, seb) := ptxOrdKey bm be
      if (ptxSetpEqF32 kea 0x0#32 || ptxSetpEq64 ma' mb') && ptxSetpEqF32 sea seb
      then 0x1#32 else 0x0#32 := by
  simp only [ptx_ufp64_eq, ptxOrdKey]
  split <;> split <;> rfl

private theorem b64_zero_isFinite (s : Bool) :
    Bits.isFinite (f := Format.binary64) (Spec.zero Format.binary64 s) = true := by
  rw [b64_zero_bits]; cases s <;> decide

private theorem b64_zero_rat (s : Bool) :
    (decode (f := Format.binary64) (Spec.zero Format.binary64 s)).rat = 0 := by
  rw [b64_zero_bits]
  cases s
  · have hdec : decode (f := Format.binary64) 0#64 = Value.finite false 0 0 := by
      rw [decode_eq_decodeFields]; decide
    simp only [Bool.false_eq_true, ↓reduceIte, hdec]; unfold Value.rat Value.toRat?; simp [Value.sig]
  · have hdec : decode (f := Format.binary64) 0x8000000000000000#64 = Value.finite true 0 0 := by
      rw [decode_eq_decodeFields]; decide
    simp only [↓reduceIte, hdec]; unfold Value.rat Value.toRat?; simp [Value.sig]

private theorem b64_inf_decode (s : Bool) :
    decode (f := Format.binary64) (Spec.inf Format.binary64 s) = Value.inf s := by
  rw [b64_inf_bits]; cases s <;> (rw [decode_eq_decodeFields]; decide)

private theorem b64_inf_not_nan (s : Bool) :
    Bits.isNaN (f := Format.binary64) (Spec.inf Format.binary64 s) = false := by
  unfold Bits.isNaN; rw [b64_inf_decode]; rfl

private theorem b64_finite_not_nan (x : F64Bits) (h : Bits.isFinite (f := Format.binary64) x = true) :
    Bits.isNaN (f := Format.binary64) x = false := by
  unfold Bits.isFinite at h; unfold Bits.isNaN
  cases hdec : decode (f := Format.binary64) x <;> simp_all [Value.isFinite, Value.isNaN]

private theorem b64_finite_decode_cases (x : F64Bits) (h : Bits.isFinite (f := Format.binary64) x = true) :
    ∃ s be m, decode (f := Format.binary64) x = Value.finite s be m := by
  unfold Bits.isFinite at h
  cases hdec : decode (f := Format.binary64) x
  · exact ⟨_, _, _, rfl⟩
  · simp [hdec, Value.isFinite] at h
  · simp [hdec, Value.isFinite] at h

private theorem ptxSetpLtF32_nan_left {b1 b2 : BitVec 32} (h : ExpMatchesF32 .nan b1) :
    ptxSetpLtF32 b1 b2 = false := by
  unfold ptxSetpLtF32 Spec.lt Spec.compare Policy.unpack2; simp only [cudaPolicy]
  have hcmp : Spec.cmp Format.binary32 (b1 : Bits Format.binary32) (b2 : Bits Format.binary32) = .unordered :=
    (Spec.cmp_unordered_iff _ _).mpr (Or.inl h)
  rw [hcmp]; rfl

private theorem ptxSetpLtF32_nan_right {b1 b2 : BitVec 32} (h : ExpMatchesF32 .nan b2) :
    ptxSetpLtF32 b1 b2 = false := by
  unfold ptxSetpLtF32 Spec.lt Spec.compare Policy.unpack2; simp only [cudaPolicy]
  have hcmp : Spec.cmp Format.binary32 (b1 : Bits Format.binary32) (b2 : Bits Format.binary32) = .unordered :=
    (Spec.cmp_unordered_iff _ _).mpr (Or.inr h)
  rw [hcmp]; rfl

private theorem ptxSetpEqF32_nan_left {b1 b2 : BitVec 32} (h : ExpMatchesF32 .nan b1) :
    ptxSetpEqF32 b1 b2 = false := by
  unfold ptxSetpEqF32 Spec.eq Spec.compare Policy.unpack2; simp only [cudaPolicy]
  have hcmp : Spec.cmp Format.binary32 (b1 : Bits Format.binary32) (b2 : Bits Format.binary32) = .unordered :=
    (Spec.cmp_unordered_iff _ _).mpr (Or.inl h)
  rw [hcmp]; rfl

private theorem ptxSetpEqF32_nan_right {b1 b2 : BitVec 32} (h : ExpMatchesF32 .nan b2) :
    ptxSetpEqF32 b1 b2 = false := by
  unfold ptxSetpEqF32 Spec.eq Spec.compare Policy.unpack2; simp only [cudaPolicy]
  have hcmp : Spec.cmp Format.binary32 (b1 : Bits Format.binary32) (b2 : Bits Format.binary32) = .unordered :=
    (Spec.cmp_unordered_iff _ _).mpr (Or.inr h)
  rw [hcmp]; rfl

private theorem b64_cmp_nan_left (b : Bits Format.binary64) :
    Spec.cmp Format.binary64 (b64QNaN : Bits Format.binary64) b = .unordered :=
  (Spec.cmp_unordered_iff (f := Format.binary64) b64QNaN b).mpr (Or.inl b64QNaN_isNaN)

private theorem b64_cmp_nan_right (a : Bits Format.binary64) :
    Spec.cmp Format.binary64 a (b64QNaN : Bits Format.binary64) = .unordered :=
  (Spec.cmp_unordered_iff (f := Format.binary64) a b64QNaN).mpr (Or.inr b64QNaN_isNaN)

/-- **End-to-end PTX theorem 8**: `nvcc -O3` PTX for `operator<(ufp64, ufp64)`
matches `IEEEFloat.Spec.lt` for all valid `ufp64` operands with canonical infinities. -/
theorem ptx_ufp64_lt_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (hca : CanonicalInf a) (hcb : CanonicalInf b)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be) :
    (ptx_ufp64_lt am ae bm be != 0#32) =
      (Spec.lt cudaPolicy Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  rw [ptx_ufp64_lt_unfold]
  dsimp only
  have hbool : ∀ p : Bool, ((if p then 0x1#32 else 0x0#32) != 0#32) = p := by
    intro p; cases p <;> decide
  rw [hbool]
  unfold Spec.lt Spec.compare Policy.unpack2; simp only [cudaPolicy]
  cases hae : a.exp with
  | nan =>
    have hsea := ptxOrdKey_nan hae hma
    rw [ufp64ToDouble_nan hae, ptxSetpLtF32_nan_left hsea, ptxSetpEqF32_nan_left hsea,
        b64_cmp_nan_left (ufp64ToDouble b)]
    simp
  | negInf =>
    obtain ⟨hkea, hsea⟩ := ptxOrdKey_negInf hae hma
    rw [ufp64ToDouble_negInf ha hae]
    cases hbe : b.exp with
    | nan =>
      have hseb := ptxOrdKey_nan hbe hmb
      rw [ufp64ToDouble_nan hbe, ptxSetpLtF32_nan_right hseb, ptxSetpEqF32_nan_right hseb,
          b64_cmp_nan_right (Spec.zero Format.binary64 a.m.msb)]
      simp
    | negInf =>
      obtain ⟨_, hseb⟩ := ptxOrdKey_negInf hbe hmb
      rw [ufp64ToDouble_negInf hb hbe,
          Spec.cmp_of_finite (b64_zero_isFinite _) (b64_zero_isFinite _),
          b64_zero_rat, b64_zero_rat,
          expMatchesF32_lt hsea hseb, expMatchesF32_neu hkea expMatchesF32_zero]
      simp [Exp.lt, Exp.eq]
    | posInf =>
      obtain ⟨_, hseb, _⟩ := ptxOrdKey_posInf hb hcb hbe hmb
      rw [ufp64ToDouble_posInf hb hbe,
          Spec.cmp_inf_right (b64_finite_not_nan _ (b64_zero_isFinite _)) (b64_inf_decode _)]
      obtain ⟨sa, bea, ma, hdeca⟩ := b64_finite_decode_cases _ (b64_zero_isFinite _)
      rw [hdeca, expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb]
      cases b.m.msb <;> simp [Exp.lt, Exp.eq]
    | finite kb =>
      obtain ⟨ecb, hecblo, _, _, hseb, hmblo, _, hmsb, hratb⟩ := ptxOrdKey_finite hb hbe hmb
      rw [Spec.cmp_of_finite (b64_zero_isFinite _) (ufp64ToDouble_finite_isFinite hb hbe).1,
          b64_zero_rat, hratb, expMatchesF32_lt hsea hseb, expMatchesF32_neu hkea expMatchesF32_zero]
      have hp : (0 : Rat) < (2 : Rat) ^ (ecb - 60) := RoundInterval.zpow_pos' (by decide) _
      cases hmb_s : b.m.msb
      · have hpos_m : (0 : Rat) < ((ptxOrdKey bm be).1.toInt : Rat) := by
          have : ¬ ((ptxOrdKey bm be).1.toInt < 0) := by rw [hmsb, hmb_s]; decide
          exact_mod_cast (by omega : (0 : Int) < (ptxOrdKey bm be).1.toInt)
        have hpos_r : (0 : Rat) < ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60) :=
          Rat.mul_pos hpos_m hp
        simp only [Exp.lt, Exp.eq, hpos_r, ↓reduceIte]
        have h1 : (0 : Int) < ecb + 2048 := by omega
        simp [h1]
      · have hneg_m : ((ptxOrdKey bm be).1.toInt : Rat) < 0 := by
          exact_mod_cast hmsb.mpr hmb_s
        have hneg_r : ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60) < 0 := by
          have : 0 < (-((ptxOrdKey bm be).1.toInt : Rat)) * (2 : Rat) ^ (ecb - 60) :=
            Rat.mul_pos (by grind) hp
          grind
        have hnotlt : ¬ ((0 : Rat) < ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60)) := by grind
        have h1 : ¬ (ecb + 2048 < 0) := by omega
        simp [Exp.lt, Exp.eq, hnotlt, hneg_r, h1]
  | posInf =>
    obtain ⟨hkea, hsea, hma'⟩ := ptxOrdKey_posInf ha hca hae hma
    rw [ufp64ToDouble_posInf ha hae]
    cases hbe : b.exp with
    | nan =>
      have hseb := ptxOrdKey_nan hbe hmb
      rw [ufp64ToDouble_nan hbe, ptxSetpLtF32_nan_right hseb, ptxSetpEqF32_nan_right hseb,
          b64_cmp_nan_right (Spec.inf Format.binary64 a.m.msb)]
      simp
    | negInf =>
      obtain ⟨_, hseb⟩ := ptxOrdKey_negInf hbe hmb
      rw [ufp64ToDouble_negInf hb hbe,
          Spec.cmp_inf_left (b64_inf_decode _) (b64_finite_not_nan _ (b64_zero_isFinite _))]
      obtain ⟨sb, beb, mb, hdecb⟩ := b64_finite_decode_cases _ (b64_zero_isFinite _)
      rw [hdecb, expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb]
      cases a.m.msb <;> simp [Exp.lt, Exp.eq]
    | posInf =>
      obtain ⟨_, hseb, hmb'⟩ := ptxOrdKey_posInf hb hcb hbe hmb
      rw [ufp64ToDouble_posInf hb hbe,
          Spec.cmp_inf_left (b64_inf_decode _) (b64_inf_not_nan _), b64_inf_decode,
          expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb,
          expMatchesF32_neu hkea expMatchesF32_zero, hma', hmb']
      cases a.m.msb <;> cases b.m.msb <;> decide
    | finite kb =>
      obtain ⟨_, _, _, _, hseb, _, _, _, _⟩ := ptxOrdKey_finite hb hbe hmb
      rw [Spec.cmp_inf_left (b64_inf_decode _) (b64_finite_not_nan _ (ufp64ToDouble_finite_isFinite hb hbe).1)]
      obtain ⟨sb, beb, mb, hdecb⟩ := b64_finite_decode_cases _ (ufp64ToDouble_finite_isFinite hb hbe).1
      rw [hdecb, expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb]
      cases a.m.msb <;> cases b.m.msb <;> simp [Exp.lt, Exp.eq]
  | finite ka =>
    obtain ⟨eca, hecalo, _, hkea, hsea, hmalo, hmahi, hmsa, hrata⟩ := ptxOrdKey_finite ha hae hma
    cases hbe : b.exp with
    | nan =>
      have hseb := ptxOrdKey_nan hbe hmb
      rw [ufp64ToDouble_nan hbe, ptxSetpLtF32_nan_right hseb, ptxSetpEqF32_nan_right hseb,
          b64_cmp_nan_right (ufp64ToDouble a)]
      simp
    | negInf =>
      obtain ⟨_, hseb⟩ := ptxOrdKey_negInf hbe hmb
      rw [ufp64ToDouble_negInf hb hbe,
          Spec.cmp_of_finite (ufp64ToDouble_finite_isFinite ha hae).1 (b64_zero_isFinite _),
          hrata, b64_zero_rat, expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb]
      have hp : (0 : Rat) < (2 : Rat) ^ (eca - 60) := RoundInterval.zpow_pos' (by decide) _
      cases hma_s : a.m.msb
      · have hpos_m : (0 : Rat) < ((ptxOrdKey am ae).1.toInt : Rat) := by
          have : ¬ ((ptxOrdKey am ae).1.toInt < 0) := by rw [hmsa, hma_s]; decide
          exact_mod_cast (by omega : (0 : Int) < (ptxOrdKey am ae).1.toInt)
        have hpos_r : (0 : Rat) < ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) :=
          Rat.mul_pos hpos_m hp
        have hnotlt : ¬ (((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) < 0) := by grind
        simp only [Exp.lt, Exp.eq, hnotlt, hpos_r, ↓reduceIte]
        have h1 : ¬ (eca + 2048 < 0) := by omega
        have h2 : ¬ (eca + 2048 = 0) := by omega
        simp [h1, h2]
      · have hneg_m : ((ptxOrdKey am ae).1.toInt : Rat) < 0 := by
          exact_mod_cast hmsa.mpr hma_s
        have hneg_r : ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) < 0 := by
          have : 0 < (-((ptxOrdKey am ae).1.toInt : Rat)) * (2 : Rat) ^ (eca - 60) :=
            Rat.mul_pos (by grind) hp
          grind
        have h1 : 0 < eca + 2048 := by omega
        simp [Exp.lt, hneg_r, h1]
    | posInf =>
      obtain ⟨_, hseb, _⟩ := ptxOrdKey_posInf hb hcb hbe hmb
      rw [ufp64ToDouble_posInf hb hbe,
          Spec.cmp_inf_right (b64_finite_not_nan _ (ufp64ToDouble_finite_isFinite ha hae).1) (b64_inf_decode _)]
      obtain ⟨sa, bea, ma, hdeca⟩ := b64_finite_decode_cases _ (ufp64ToDouble_finite_isFinite ha hae).1
      rw [hdeca, expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb]
      cases b.m.msb <;> cases a.m.msb <;> simp [Exp.lt, Exp.eq]
    | finite kb =>
      obtain ⟨ecb, hecblo, _, _, hseb, hmblo, hmbhi, hmsb, hratb⟩ := ptxOrdKey_finite hb hbe hmb
      rw [Spec.cmp_of_finite (ufp64ToDouble_finite_isFinite ha hae).1 (ufp64ToDouble_finite_isFinite hb hbe).1,
          hrata, hratb, expMatchesF32_lt hsea hseb, expMatchesF32_eq hsea hseb,
          expMatchesF32_neu hkea expMatchesF32_zero]
      have hke_nz : Exp.eq (.finite (eca + 2048)) (.finite 0) = false := by
        unfold Exp.eq; simp [show eca + 2048 ≠ 0 by omega]
      rw [hke_nz, Bool.not_false, Bool.true_and]
      have hcmp := (rat_ordkey_finite_cmp hecalo hecblo hmalo hmahi hmblo hmbhi).1
      have hse_a : (if a.m.msb then -(eca + 2048) else eca + 2048) =
          (if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) := by
        by_cases h : (ptxOrdKey am ae).1.toInt < 0
        · rw [hmsa.mp h]; simp [h]
        · have hf : a.m.msb = false := Bool.eq_false_iff.mpr fun ht => h (hmsa.mpr ht)
          rw [hf]; simp [h]
      have hse_b : (if b.m.msb then -(ecb + 2048) else ecb + 2048) =
          (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048) := by
        by_cases h : (ptxOrdKey bm be).1.toInt < 0
        · rw [hmsb.mp h]; simp [h]
        · have hf : b.m.msb = false := Bool.eq_false_iff.mpr fun ht => h (hmsb.mpr ht)
          rw [hf]; simp [h]
      rw [hse_a, hse_b]
      simp only [Exp.lt, Exp.eq, ptxSetpLtS64]
      by_cases hrat_lt : ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) <
          ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60)
      · have hl := hcmp.mpr hrat_lt
        simp only [hrat_lt, ↓reduceIte, beq_self_eq_true]
        rcases hl with h1 | ⟨h1, h2⟩
        · simp [h1]
        · simp [h1, h2]
      · have hnl : ¬ ((if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) <
            (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048) ∨
            ((if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) =
             (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048) ∧
             (ptxOrdKey am ae).1.toInt < (ptxOrdKey bm be).1.toInt)) :=
          fun hc => hrat_lt (hcmp.mp hc)
        have hlhs : (decide ((if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) <
            (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048)) ||
            (decide ((ptxOrdKey am ae).1.toInt < (ptxOrdKey bm be).1.toInt) &&
             decide ((if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) =
               (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048)))) = false := by
          simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not]
          refine ⟨fun h => hnl (Or.inl h), ?_⟩
          by_cases hm : (ptxOrdKey am ae).1.toInt < (ptxOrdKey bm be).1.toInt
          · right; intro heq; exact hnl (Or.inr ⟨heq, hm⟩)
          · left; exact hm
        rw [hlhs]
        by_cases hgt : ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60) <
            ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) <;>
          simp [hrat_lt, hgt]

/-- **End-to-end PTX theorem 9**: `nvcc -O3` PTX for `operator==(ufp64, ufp64)`
matches `IEEEFloat.Spec.eq` for all valid `ufp64` operands with canonical infinities. -/
theorem ptx_ufp64_eq_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (hca : CanonicalInf a) (hcb : CanonicalInf b)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be) :
    (ptx_ufp64_eq am ae bm be != 0#32) =
      (Spec.eq cudaPolicy Format.binary64 (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  rw [ptx_ufp64_eq_unfold]
  dsimp only
  have hbool : ∀ p : Bool, ((if p then 0x1#32 else 0x0#32) != 0#32) = p := by
    intro p; cases p <;> decide
  rw [hbool]
  unfold Spec.eq Spec.compare Policy.unpack2; simp only [cudaPolicy]
  cases hae : a.exp with
  | nan =>
    have hsea := ptxOrdKey_nan hae hma
    rw [ufp64ToDouble_nan hae, ptxSetpEqF32_nan_left hsea, b64_cmp_nan_left (ufp64ToDouble b)]
    simp
  | negInf =>
    obtain ⟨hkea, hsea⟩ := ptxOrdKey_negInf hae hma
    rw [ufp64ToDouble_negInf ha hae]
    cases hbe : b.exp with
    | nan =>
      have hseb := ptxOrdKey_nan hbe hmb
      rw [ufp64ToDouble_nan hbe, ptxSetpEqF32_nan_right hseb,
          b64_cmp_nan_right (Spec.zero Format.binary64 a.m.msb)]
      simp
    | negInf =>
      obtain ⟨_, hseb⟩ := ptxOrdKey_negInf hbe hmb
      rw [ufp64ToDouble_negInf hb hbe,
          Spec.cmp_of_finite (b64_zero_isFinite _) (b64_zero_isFinite _),
          b64_zero_rat, b64_zero_rat,
          expMatchesF32_eq hkea expMatchesF32_zero, expMatchesF32_eq hsea hseb]
      simp [Exp.eq]
    | posInf =>
      obtain ⟨_, hseb, _⟩ := ptxOrdKey_posInf hb hcb hbe hmb
      rw [ufp64ToDouble_posInf hb hbe,
          Spec.cmp_inf_right (b64_finite_not_nan _ (b64_zero_isFinite _)) (b64_inf_decode _)]
      obtain ⟨sa, bea, ma, hdeca⟩ := b64_finite_decode_cases _ (b64_zero_isFinite _)
      rw [hdeca, expMatchesF32_eq hsea hseb]
      cases b.m.msb <;> simp [Exp.eq]
    | finite kb =>
      obtain ⟨ecb, hecblo, _, _, hseb, hmblo, _, _, hratb⟩ := ptxOrdKey_finite hb hbe hmb
      rw [Spec.cmp_of_finite (b64_zero_isFinite _) (ufp64ToDouble_finite_isFinite hb hbe).1,
          b64_zero_rat, hratb, expMatchesF32_eq hsea hseb]
      have hp : (0 : Rat) < (2 : Rat) ^ (ecb - 60) := RoundInterval.zpow_pos' (by decide) _
      have hnz : ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60) ≠ 0 := by
        intro hz
        have hm0 : ((ptxOrdKey bm be).1.toInt : Rat) = 0 := by
          rcases Rat.mul_eq_zero.mp hz with h1 | h2
          · exact h1
          · exact absurd h2 (Rat.ne_of_gt hp)
        have : (ptxOrdKey bm be).1.toInt = 0 := Rat.intCast_inj.mp hm0
        omega
      have hse_ne : Exp.eq (.finite 0) (.finite (if b.m.msb then -(ecb + 2048) else ecb + 2048)) = false := by
        unfold Exp.eq; cases b.m.msb <;> simp [show (0 : Int) ≠ ecb + 2048 by omega, show (0 : Int) ≠ -(ecb + 2048) by omega]
      rw [hse_ne, Bool.and_false]
      by_cases hlt : (0 : Rat) < ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60)
      · simp [hlt]
      · have hgt : ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60) < 0 := by grind
        simp [hlt, hgt]
  | posInf =>
    obtain ⟨hkea, hsea, hma'⟩ := ptxOrdKey_posInf ha hca hae hma
    rw [ufp64ToDouble_posInf ha hae]
    cases hbe : b.exp with
    | nan =>
      have hseb := ptxOrdKey_nan hbe hmb
      rw [ufp64ToDouble_nan hbe, ptxSetpEqF32_nan_right hseb,
          b64_cmp_nan_right (Spec.inf Format.binary64 a.m.msb)]
      simp
    | negInf =>
      obtain ⟨_, hseb⟩ := ptxOrdKey_negInf hbe hmb
      rw [ufp64ToDouble_negInf hb hbe,
          Spec.cmp_inf_left (b64_inf_decode _) (b64_finite_not_nan _ (b64_zero_isFinite _))]
      obtain ⟨sb, beb, mb, hdecb⟩ := b64_finite_decode_cases _ (b64_zero_isFinite _)
      rw [hdecb, expMatchesF32_eq hsea hseb]
      cases a.m.msb <;> simp [Exp.eq]
    | posInf =>
      obtain ⟨_, hseb, hmb'⟩ := ptxOrdKey_posInf hb hcb hbe hmb
      rw [ufp64ToDouble_posInf hb hbe,
          Spec.cmp_inf_left (b64_inf_decode _) (b64_inf_not_nan _), b64_inf_decode,
          expMatchesF32_eq hkea expMatchesF32_zero, expMatchesF32_eq hsea hseb, hma', hmb']
      cases a.m.msb <;> cases b.m.msb <;> decide
    | finite kb =>
      obtain ⟨_, _, _, _, hseb, _, _, _, _⟩ := ptxOrdKey_finite hb hbe hmb
      rw [Spec.cmp_inf_left (b64_inf_decode _) (b64_finite_not_nan _ (ufp64ToDouble_finite_isFinite hb hbe).1)]
      obtain ⟨sb, beb, mb, hdecb⟩ := b64_finite_decode_cases _ (ufp64ToDouble_finite_isFinite hb hbe).1
      rw [hdecb, expMatchesF32_eq hsea hseb]
      cases a.m.msb <;> cases b.m.msb <;> simp [Exp.eq]
  | finite ka =>
    obtain ⟨eca, hecalo, _, hkea, hsea, hmalo, hmahi, hmsa, hrata⟩ := ptxOrdKey_finite ha hae hma
    cases hbe : b.exp with
    | nan =>
      have hseb := ptxOrdKey_nan hbe hmb
      rw [ufp64ToDouble_nan hbe, ptxSetpEqF32_nan_right hseb, b64_cmp_nan_right (ufp64ToDouble a)]
      simp
    | negInf =>
      obtain ⟨_, hseb⟩ := ptxOrdKey_negInf hbe hmb
      rw [ufp64ToDouble_negInf hb hbe,
          Spec.cmp_of_finite (ufp64ToDouble_finite_isFinite ha hae).1 (b64_zero_isFinite _),
          hrata, b64_zero_rat, expMatchesF32_eq hsea hseb]
      have hp : (0 : Rat) < (2 : Rat) ^ (eca - 60) := RoundInterval.zpow_pos' (by decide) _
      have hnz : ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) ≠ 0 := by
        intro hz
        have hm0 : ((ptxOrdKey am ae).1.toInt : Rat) = 0 := by
          rcases Rat.mul_eq_zero.mp hz with h1 | h2
          · exact h1
          · exact absurd h2 (Rat.ne_of_gt hp)
        have : (ptxOrdKey am ae).1.toInt = 0 := Rat.intCast_inj.mp hm0
        omega
      have hse_ne : Exp.eq (.finite (if a.m.msb then -(eca + 2048) else eca + 2048)) (.finite 0) = false := by
        unfold Exp.eq; cases a.m.msb <;> simp [show eca + 2048 ≠ 0 by omega, show -(eca + 2048) ≠ 0 by omega]
      rw [hse_ne, Bool.and_false]
      by_cases hlt : ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) < 0
      · simp [hlt]
      · have hgt : (0 : Rat) < ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) := by grind
        simp [hlt, hgt]
    | posInf =>
      obtain ⟨_, hseb, _⟩ := ptxOrdKey_posInf hb hcb hbe hmb
      rw [ufp64ToDouble_posInf hb hbe,
          Spec.cmp_inf_right (b64_finite_not_nan _ (ufp64ToDouble_finite_isFinite ha hae).1) (b64_inf_decode _)]
      obtain ⟨sa, bea, ma, hdeca⟩ := b64_finite_decode_cases _ (ufp64ToDouble_finite_isFinite ha hae).1
      rw [hdeca, expMatchesF32_eq hsea hseb]
      cases b.m.msb <;> cases a.m.msb <;> simp [Exp.eq]
    | finite kb =>
      obtain ⟨ecb, hecblo, _, _, hseb, hmblo, hmbhi, hmsb, hratb⟩ := ptxOrdKey_finite hb hbe hmb
      rw [Spec.cmp_of_finite (ufp64ToDouble_finite_isFinite ha hae).1 (ufp64ToDouble_finite_isFinite hb hbe).1,
          hrata, hratb, expMatchesF32_eq hkea expMatchesF32_zero, expMatchesF32_eq hsea hseb]
      have hke_nz : Exp.eq (.finite (eca + 2048)) (.finite 0) = false := by
        unfold Exp.eq; simp [show eca + 2048 ≠ 0 by omega]
      rw [hke_nz, Bool.false_or]
      have hcmp := (rat_ordkey_finite_cmp hecalo hecblo hmalo hmahi hmblo hmbhi).2
      have hse_a : (if a.m.msb then -(eca + 2048) else eca + 2048) =
          (if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) := by
        by_cases h : (ptxOrdKey am ae).1.toInt < 0
        · rw [hmsa.mp h]; simp [h]
        · have hf : a.m.msb = false := Bool.eq_false_iff.mpr fun ht => h (hmsa.mpr ht)
          rw [hf]; simp [h]
      have hse_b : (if b.m.msb then -(ecb + 2048) else ecb + 2048) =
          (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048) := by
        by_cases h : (ptxOrdKey bm be).1.toInt < 0
        · rw [hmsb.mp h]; simp [h]
        · have hf : b.m.msb = false := Bool.eq_false_iff.mpr fun ht => h (hmsb.mpr ht)
          rw [hf]; simp [h]
      rw [hse_a, hse_b]
      simp only [Exp.eq, ptxSetpEq64]
      have hbv_eq : ((ptxOrdKey am ae).1 == (ptxOrdKey bm be).1) =
          decide ((ptxOrdKey am ae).1.toInt = (ptxOrdKey bm be).1.toInt) := by
        by_cases h : (ptxOrdKey am ae).1 = (ptxOrdKey bm be).1
        · rw [h]; simp
        · have hni : (ptxOrdKey am ae).1.toInt ≠ (ptxOrdKey bm be).1.toInt :=
            fun hi => h (BitVec.eq_of_toInt_eq hi)
          simp [h, hni]
      rw [hbv_eq]
      by_cases hrat_eq : ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) =
          ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60)
      · obtain ⟨h1, h2⟩ := hcmp.mpr hrat_eq
        rw [hrat_eq, h1, h2]; simp
      · have hne_lhs : (decide ((ptxOrdKey am ae).1.toInt = (ptxOrdKey bm be).1.toInt) &&
            decide ((if (ptxOrdKey am ae).1.toInt < 0 then -(eca + 2048) else eca + 2048) =
              (if (ptxOrdKey bm be).1.toInt < 0 then -(ecb + 2048) else ecb + 2048))) = false := by
          simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
          by_cases hm : (ptxOrdKey am ae).1.toInt = (ptxOrdKey bm be).1.toInt
          · right; intro heq; exact hrat_eq (hcmp.mp ⟨heq, hm⟩)
          · left; exact hm
        rw [hne_lhs]
        by_cases hlt : ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) <
            ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60)
        · simp [hlt]
        · have hgt : ((ptxOrdKey bm be).1.toInt : Rat) * (2 : Rat) ^ (ecb - 60) <
              ((ptxOrdKey am ae).1.toInt : Rat) * (2 : Rat) ^ (eca - 60) := by grind
          simp [hlt, hgt]

end Ufp64Proofs.PtxEquiv
