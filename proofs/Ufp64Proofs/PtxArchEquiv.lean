import IEEEFloat
import Std.Tactic.BVDecide
import Ufp64Proofs.PtxSem
import Ufp64Proofs.PtxLifted
import Ufp64Proofs.PtxLiftedSm86

/-!
# Cross-architecture PTX equivalence: `sm_86` (Ampere/Ada) vs `sm_120` (Blackwell)

Proves that every lifted `sm_86` PTX function in `Ufp64Proofs.PtxLiftedSm86` is
pointwise equal to its `sm_120` counterpart in `Ufp64Proofs.PtxLifted`, for all inputs
(including NaN, Inf, zero, and boundary bit patterns).
-/

namespace Ufp64Proofs.PtxArchEquiv

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.PtxSem

/-! ## Local bitvector and IEEE-754 binary32 equivalence lemmas -/

private theorem mov64Hi_eq (x : BitVec 64) :
    ptxCvtU32U64 (ptxShrU64 x 0x20#32) = ptxMov64Hi x := by
  unfold ptxCvtU32U64 ptxShrU64 ptxMov64Hi lo32 hi32
  bv_decide

private theorem bfi64_32_32 (hi lo : BitVec 32) :
    ptxBfi64 (ptxCvtU64U32 hi) (ptxCvtU64U32 lo) 0x20#32 0x20#32 =
      (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (ptxCvtU64U32 lo) := by
  unfold ptxBfi64 ptxCvtU64U32 ptxShl64
  bv_decide

private theorem bfi64_32_32_comm (hi lo : BitVec 32) :
    ptxBfi64 (ptxCvtU64U32 hi) (ptxCvtU64U32 lo) 0x20#32 0x20#32 =
      (ptxCvtU64U32 lo) ||| (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) := by
  rw [bfi64_32_32, BitVec.or_comm]

private theorem bfi64_32_mask32 (hi : BitVec 32) (x : BitVec 64) :
    ptxBfi64 (ptxCvtU64U32 hi) (x &&& 0xFFFFFFFF#64) 0x20#32 0x20#32 =
      (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (x &&& 0xFFFFFFFF#64) := by
  unfold ptxBfi64 ptxCvtU64U32 ptxShl64
  bv_decide

private theorem ltS32_hi32 (x : BitVec 64) :
    ptxSetpLtS32 (ptxMov64Hi x) 0x0#32 = ptxSetpLtS64 x 0x0#64 := by
  unfold ptxSetpLtS32 ptxSetpLtS64 ptxMov64Hi hi32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  have := hi32_toInt x
  have h1 : (0x0#32 : BitVec 32).toInt = 0 := rfl
  have h2 : (0x0#64 : BitVec 64).toInt = 0 := rfl
  change (hi32 x).toInt < (0x0#32 : BitVec 32).toInt ↔ x.toInt < (0x0#64 : BitVec 64).toInt
  omega

private theorem absS64_eq_maxS64_neg (x : BitVec 64) :
    ptxAbsS64 x = ptxMaxS64 x (-x) := by
  unfold ptxAbsS64 ptxMaxS64
  by_cases hmin : x = 0x8000000000000000#64
  · subst hmin; decide
  · have hiff : (x.toInt < 0) ↔ (x.toInt < (-x).toInt) := by
      have hne : x.toInt ≠ -(2 ^ 63 : Int) := by
        intro hc; apply hmin
        exact BitVec.eq_of_toInt_eq hc
      have hlo : -(2 ^ 63 : Int) ≤ x.toInt := BitVec.le_toInt x
      have hhi : x.toInt < (2 ^ 63 : Int) := BitVec.toInt_lt
      have hneg : (-x).toInt = -x.toInt := by
        rw [BitVec.toInt_neg, Int.bmod_eq_of_le (by omega) (by omega)]
      omega
    by_cases hx : x.toInt < 0
    · simp [hx, hiff.mp hx]
    · simp [hx, show ¬(x.toInt < (-x).toInt) from fun h => hx (hiff.mpr h)]

private theorem range_check_0x7FE (r : BitVec 32) :
    ptxSetpLtU32 (r + 0xFFFFFFFF#32) 0x7FE#32 =
      ptxSetpGtU32 (r + 0xFFFFF801#32) 0xFFFFF801#32 := by
  unfold ptxSetpLtU32 ptxSetpGtU32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq, gt_iff_lt, ← BitVec.lt_def]
  bv_decide

private theorem range_check_to_double (r : BitVec 32) :
    ptxSetpLtU32 (r + 0xB4FFFFFF#32) 0x7FE#32 =
      ptxSetpGtU32 (r + 0xB4FFF801#32) 0xFFFFF801#32 := by
  unfold ptxSetpLtU32 ptxSetpGtU32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq, gt_iff_lt, ← BitVec.lt_def]
  bv_decide

private theorem big_check_lt (r : BitVec 32) :
    ptxSetpLtU32 (r + 0x2000000#32) 0x4000000#32 =
      !(ptxSetpLtU32 (r + 0xFE000000#32) 0xFC000000#32) := by
  unfold ptxSetpLtU32
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.not_eq_true', decide_eq_true_eq, decide_eq_false_iff_not, ← BitVec.lt_def]
  bv_decide

private theorem big_check_gt (r : BitVec 32) :
    ptxSetpGtU32 (r + 0x2000000#32) 0x3FFFFFF#32 =
      ptxSetpLtU32 (r + 0xFE000000#32) 0xFC000000#32 := by
  unfold ptxSetpGtU32 ptxSetpLtU32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq, gt_iff_lt, ← BitVec.lt_def]
  bv_decide

private theorem shl64_add_trunc (r : BitVec 32) :
    ptxCvtU32U64 (ptxCvtU64U32 r + 0xFFFFFFFD#64) = r + 0xFFFFFFFD#32 := by
  unfold ptxCvtU32U64 ptxCvtU64U32 lo32
  bv_decide

private theorem ltS64_hi_or_lo (hi lo : BitVec 32) :
    ptxSetpLtS64 ((ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (ptxCvtU64U32 lo)) 0x0#64 =
      ptxSetpLtS64 (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) 0x0#64 := by
  unfold ptxSetpLtS64 ptxShl64 ptxCvtU64U32
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq, ← BitVec.slt_iff_toInt_lt]
  bv_decide

private theorem and_mask_hi_lo (hi lo : BitVec 32) :
    ((ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (ptxCvtU64U32 lo)) &&& 0xFFFFFFFFFFFFFF00#64 =
      (ptxShl64 (ptxCvtU64U32 hi) 0x20#32) ||| (ptxCvtU64U32 (lo &&& 0xFFFFFF00#32)) := by
  unfold ptxShl64 ptxCvtU64U32
  bv_decide

private theorem ltU32_2_eq_not_gtU32_1 (r : BitVec 32) :
    ptxSetpLtU32 r 0x2#32 = !(ptxSetpGtU32 r 0x1#32) := by
  unfold ptxSetpLtU32 ptxSetpGtU32
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.not_eq_true', decide_eq_true_eq, decide_eq_false_iff_not, gt_iff_lt,
    ← BitVec.lt_def]
  bv_decide

private theorem setpNeuF32_eq_not_eq (a b : BitVec 32) :
    ptxSetpNeuF32 a b = !(ptxSetpEqF32 a b) := rfl

private theorem setpGeuF32_eq_not_lt (a b : BitVec 32) :
    ptxSetpGeuF32 a b = !(ptxSetpLtF32 a b) := rfl

private theorem setpEq32_eq_not_ne (a b : BitVec 32) :
    ptxSetpEq32 a b = !(ptxSetpNe32 a b) := by
  unfold ptxSetpEq32 ptxSetpNe32 bne
  cases (a == b) <;> rfl

private theorem two_zpow_pos (z : Int) : (0 : Rat) < (2 : Rat) ^ z := by
  have h2 : (0 : Rat) < 2 := by decide
  have hnp : ∀ n : Nat, (0 : Rat) < (2 : Rat) ^ n := by
    intro n
    induction n with
    | zero => decide
    | succ n ih => rw [Rat.pow_succ]; exact Rat.mul_pos ih h2
  cases z with
  | ofNat n => exact hnp n
  | negSucc n =>
    change (0 : Rat) < ((2 : Rat) ^ (n + 1))⁻¹
    exact Rat.inv_pos.mpr (hnp (n + 1))

private theorem setpEqF32_zero_eq (a : BitVec 32) :
    ptxSetpEqF32 a 0x0#32 = ((a &&& 0x7FFFFFFF#32) == 0x0#32) := by
  have h0 : decode (f := Format.binary32) (0x0#32 : BitVec 32) = .finite false 0 0 := by
    rw [decode_eq_decodeFields]; decide
  have hr0 : (Value.finite false 0 0 : Value Format.binary32).rat = 0 := by
    unfold Value.rat Value.toRat? Value.sig Value.signRat; simp
  have hmask : (a &&& 0x7FFFFFFF#32 == 0x0#32) =
      decide (Bits.bexp (f := Format.binary32) a = 0 ∧ Bits.frac (f := Format.binary32) a = 0) := by
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq, decide_eq_true_eq]
    have hlt : a.toNat < 4294967296 := a.isLt
    have h1 : (a &&& 0x7FFFFFFF#32 = 0x0#32) ↔ (a = 0x0#32 ∨ a = 0x80000000#32) := by
      bv_decide
    rw [h1]
    have hbexp_def : Bits.bexp (f := Format.binary32) a = a.toNat / 8388608 % 256 := rfl
    have hfrac_def : Bits.frac (f := Format.binary32) a = a.toNat % 8388608 := rfl
    rw [hbexp_def, hfrac_def]
    constructor
    · rintro (rfl | rfl) <;> decide
    · rintro ⟨hb, hf⟩
      have hcases : a.toNat = 0 ∨ a.toNat = 2147483648 := by omega
      rcases hcases with h | h
      · left; exact BitVec.eq_of_toNat_eq h
      · right; exact BitVec.eq_of_toNat_eq h
  unfold ptxSetpEqF32 Spec.eq Spec.compare Policy.unpack2 Spec.cmp
  simp only [Ufp64Proofs.Spec.cudaPolicy, h0, hmask]
  rw [show decode (f := Format.binary32) a = decodeFields (f := Format.binary32) a from
    congrFun (congrFun (@decode_eq_decodeFields) Format.binary32) a]
  unfold decodeFields
  by_cases hb : Bits.bexp (f := Format.binary32) a = Format.binary32.maxBExp
  · have hmax : Format.binary32.maxBExp = 255 := rfl
    have h255 : (255 = 0) = False := by decide
    simp only [hb, hmax, ↓reduceIte, h255, false_and, decide_false]
    by_cases hf : Bits.frac (f := Format.binary32) a = 0 <;>
      cases Bits.sign (f := Format.binary32) a <;> simp [hf, Value.isNaN]
  · simp only [hb, ↓reduceIte]
    by_cases hzero : Bits.bexp (f := Format.binary32) a = 0 ∧ Bits.frac (f := Format.binary32) a = 0
    · obtain ⟨hzb, hzf⟩ := hzero
      simp only [hzb, hzf, and_self, decide_true]
      cases Bits.sign (f := Format.binary32) a <;>
        simp [Value.isNaN, Value.rat, Value.toRat?, Value.sig, Value.signRat]
    · have hz : ∀ s, (Value.finite s (Bits.bexp (f := Format.binary32) a)
          (Bits.frac (f := Format.binary32) a) : Value Format.binary32).rat ≠ 0 := by
        intro s hc
        unfold Value.rat Value.toRat? Value.signRat at hc
        have hsig_pos : (0 : Nat) < (Value.finite s (Bits.bexp (f := Format.binary32) a)
            (Bits.frac (f := Format.binary32) a) : Value Format.binary32).sig := by
          unfold Value.sig; simp only
          split
          · next hbe =>
            have : Bits.frac (f := Format.binary32) a ≠ 0 := fun h => hzero ⟨hbe, h⟩
            omega
          · have : (2 ^ Format.binary32.fracBits : Nat) = 8388608 := by decide
            omega
        have hq_pos := two_zpow_pos (Value.finite s (Bits.bexp (f := Format.binary32) a)
          (Bits.frac (f := Format.binary32) a) : Value Format.binary32).qexp
        have hmul_pos : (0 : Rat) <
            ((Value.finite s (Bits.bexp (f := Format.binary32) a)
              (Bits.frac (f := Format.binary32) a) : Value Format.binary32).sig : Rat) *
            (2 : Rat) ^ (Value.finite s (Bits.bexp (f := Format.binary32) a)
              (Bits.frac (f := Format.binary32) a) : Value Format.binary32).qexp :=
          Rat.mul_pos (Rat.natCast_pos.mpr hsig_pos) hq_pos
        cases s <;> simp only [↓reduceIte, Bool.false_eq_true, Option.getD_some] at hc
        · grind
        · grind
      cases hs : Bits.sign (f := Format.binary32) a <;>
        simp only [Value.isNaN, Bool.or_self, Bool.false_eq_true, ↓reduceIte, hr0,
          decide_eq_false hzero]
      · have hne := hz false
        by_cases hlt : (Value.finite false (Bits.bexp (f := Format.binary32) a)
            (Bits.frac (f := Format.binary32) a) : Value Format.binary32).rat < 0
        · simp [hlt]
        · have hgt : 0 < (Value.finite false (Bits.bexp (f := Format.binary32) a)
              (Bits.frac (f := Format.binary32) a) : Value Format.binary32).rat := by grind
          simp [hlt, hgt]
      · have hne := hz true
        by_cases hlt : (Value.finite true (Bits.bexp (f := Format.binary32) a)
            (Bits.frac (f := Format.binary32) a) : Value Format.binary32).rat < 0
        · simp [hlt]
        · have hgt : 0 < (Value.finite true (Bits.bexp (f := Format.binary32) a)
              (Bits.frac (f := Format.binary32) a) : Value Format.binary32).rat := by grind
          simp [hlt, hgt]

private theorem setpEqF32_neg_zero (a : BitVec 32) :
    ptxSetpEqF32 (ptxNegF32 a) 0x0#32 = ptxSetpEqF32 a 0x0#32 := by
  rw [setpEqF32_zero_eq, setpEqF32_zero_eq]
  unfold ptxNegF32
  have h : (a ^^^ 0x80000000#32) &&& 0x7FFFFFFF#32 = a &&& 0x7FFFFFFF#32 := by bv_decide
  rw [h]

private theorem setpNeuF32_neg_zero (a : BitVec 32) :
    ptxSetpNeuF32 (ptxNegF32 a) 0x0#32 = ptxSetpNeuF32 a 0x0#32 := by
  rw [setpNeuF32_eq_not_eq, setpNeuF32_eq_not_eq, setpEqF32_neg_zero]

/-! ## Branch-normalization helpers (prevent exponential case-splitting) -/

private theorem mul_inner_eq (p_ne p_lt p_st p_ni : Bool) (m m_tie : BitVec 64) (e : BitVec 32)
    (fb : BitVec 64 × BitVec 32) :
    (if p_ne && p_lt then (m, e)
     else if p_ni || p_lt then (if !p_ne && p_st then m_tie else m, e)
     else fb) =
    (if p_ne && p_lt then (m, e)
     else if p_ne then (if p_lt || p_ni then (m, e) else fb)
     else if p_lt || p_ni then (if p_st then m_tie else m, e)
     else fb) := by
  cases p_ne <;> cases p_lt <;> cases p_st <;> cases p_ni <;> rfl

private theorem setpNe32_ite_1_0 (b : Bool) :
    ptxSetpNe32 (if b then 0x1#32 else 0x0#32) 0x0#32 = b := by
  cases b <;> decide

private theorem mul_rz_inner_eq (p_lt : Bool) (e : BitVec 32) (p_neg p_ne : Bool)
    (m m_inc : BitVec 64) (v_ni fb : BitVec 64 × BitVec 32) :
    (if p_lt then (if p_neg && p_ne then m_inc else m, e)
     else if ptxSetpEqF32 e 0xFF800000#32 then v_ni else fb) =
    (if p_lt then (if p_neg then (if p_ne then m_inc else m) else m, e)
     else if ptxSetpNeuF32 e 0xFF800000#32 then fb else v_ni) := by
  rw [setpNeuF32_eq_not_eq]
  cases p_lt <;> cases ptxSetpEqF32 e 0xFF800000#32 <;> cases p_neg <;> cases p_ne <;> rfl

private theorem mul_rd_inner_eq (p_lt : Bool) (e : BitVec 32)
    (v_ok v_ni fb : BitVec 64 × BitVec 32) :
    (if p_lt then v_ok else if ptxSetpEqF32 e 0xFF800000#32 then v_ni else fb) =
    (if p_lt then v_ok else if ptxSetpNeuF32 e 0xFF800000#32 then fb else v_ni) := by
  rw [setpNeuF32_eq_not_eq]
  cases p_lt <;> cases ptxSetpEqF32 e 0xFF800000#32 <;> rfl

private theorem mul_ru_inner_eq (p_lt : Bool) (e : BitVec 32) (p_eq : Bool)
    (m m_inc : BitVec 64) (v_ni fb : BitVec 64 × BitVec 32) :
    (if p_lt then (if p_eq then m else m_inc, e)
     else if ptxSetpEqF32 e 0xFF800000#32 then v_ni else fb) =
    (if p_lt then (if p_eq then m else m_inc, e)
     else if ptxSetpNeuF32 e 0xFF800000#32 then fb else v_ni) := by
  rw [setpNeuF32_eq_not_eq]
  cases p_lt <;> cases ptxSetpEqF32 e 0xFF800000#32 <;> cases p_eq <;> rfl

private theorem add_main_eq {α : Type}
    (p_asm : Bool) (dabs mabs m : BitVec 32) (p_gt p_eq0 p_eqSh : Bool)
    (v_z v_ni v_norm v_sub v_fb : α) :
    (if p_asm then
       (if p_gt && !false && ptxSetpLtF32 mabs 0x447F8000#32 then v_norm
        else if ptxSetpEqF32 m 0xFF800000#32 then v_ni
        else if p_eq0 && ptxSetpLtF32 mabs 0x447F8000#32 then v_z
        else if false && p_gt && ptxSetpLtF32 mabs 0x447F8000#32 then
          (if p_eqSh then v_norm else v_sub)
        else v_fb)
     else
       (if p_gt && !(ptxSetpGeuF32 dabs 0x41000000#32) &&
             ptxSetpLtF32 mabs 0x447F8000#32 then v_norm
        else if ptxSetpEqF32 m 0xFF800000#32 then v_ni
        else if p_eq0 && ptxSetpLtF32 mabs 0x447F8000#32 then v_z
        else if ptxSetpGeuF32 dabs 0x41000000#32 && p_gt &&
                  ptxSetpLtF32 mabs 0x447F8000#32 then
          (if p_eqSh then v_norm else v_sub)
        else v_fb)) =
    (if !(!p_asm && ptxSetpGeuF32 dabs 0x41000000#32) && p_gt &&
          ptxSetpLtF32 mabs 0x447F8000#32 then v_norm
     else if ptxSetpNeuF32 m 0xFF800000#32 then
       (if p_eq0 && ptxSetpLtF32 mabs 0x447F8000#32 then v_z
        else if !(!p_asm && ptxSetpGeuF32 dabs 0x41000000#32) || !p_gt ||
                  ptxSetpGeuF32 mabs 0x447F8000#32 then v_fb
        else if p_eqSh then v_norm else v_sub)
     else v_ni) := by
  rw [setpNeuF32_eq_not_eq, setpGeuF32_eq_not_lt, setpGeuF32_eq_not_lt]
  cases p_asm <;> cases ptxSetpLtF32 dabs 0x41000000#32 <;> cases p_gt <;>
    cases ptxSetpLtF32 mabs 0x447F8000#32 <;> cases ptxSetpEqF32 m 0xFF800000#32 <;>
    cases p_eq0 <;> cases p_eqSh <;> rfl

private theorem cmp_sel_eq {α : Type} (b : Bool) (x : α) (f : α → α) (p : α → Bool)
    (hp : ∀ y, p (f y) = p y) :
    p (if b then f x else x) = p x := by
  cases b <;> simp [hp]

/-! ## Equivalence theorems for all 11 lifted functions -/

theorem sm86_eq_sm120_from_double (x : BitVec 64) :
    PtxLiftedSm86.ptx_ufp64_from_double x = PtxLifted.ptx_ufp64_from_double x := by
  simp only [PtxLiftedSm86.ptx_ufp64_from_double, PtxLifted.ptx_ufp64_from_double,
    mov64Hi_eq, ltS32_hi32, bfi64_32_32, range_check_0x7FE, shl64_add_trunc]

theorem sm86_eq_sm120_to_double (am : BitVec 64) (ae : BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_to_double am ae = PtxLifted.ptx_ufp64_to_double am ae := by
  simp only [PtxLiftedSm86.ptx_ufp64_to_double, PtxLifted.ptx_ufp64_to_double,
    absS64_eq_maxS64_neg, range_check_to_double]

theorem sm86_eq_sm120_mul (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_mul am ae bm be fb = PtxLifted.ptx_ufp64_mul am ae bm be fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_mul, PtxLifted.ptx_ufp64_mul,
    mov64Hi_eq, bfi64_32_32_comm, big_check_lt, big_check_gt, setpEq32_eq_not_ne]
  generalize ptxCvtU32U64 am = r_lo
  generalize ptxShrU32 r_lo 0x1F#32 + ptxMov64Hi am = r_hi
  generalize ptxCvtU32U64 bm = b_lo
  generalize ptxShrU32 b_lo 0x1F#32 + ptxMov64Hi bm = b_hi
  generalize ptxMulWideS32 r_lo b_lo = p0
  generalize ptxMadWideS32 r_lo b_hi (ptxMadWideS32 r_hi b_lo (ptxShrS64' p0 0x20#32)) = p1
  generalize ptxMadWideS32 r_hi b_hi (ptxShrS64' p1 0x20#32) = p2
  generalize ptxSetpLtU32 (ptxMov64Hi p2 + 0xFE000000#32) 0xFC000000#32 = p_big
  cases p_big <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;>
    exact mul_inner_eq _ _ _ _ _ _ _ _

theorem sm86_eq_sm120_sqr (am : BitVec 64) (ae : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_sqr am ae fb = PtxLifted.ptx_ufp64_sqr am ae fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_sqr, PtxLifted.ptx_ufp64_sqr,
    mov64Hi_eq, bfi64_32_32_comm, big_check_lt, big_check_gt, setpEq32_eq_not_ne]
  generalize ptxCvtU32U64 am = r_lo
  generalize ptxShrU32 r_lo 0x1F#32 + ptxMov64Hi am = r_hi
  generalize ptxMulWideS32 r_lo r_lo = p0
  generalize ptxMadWideS32 (ptxShl32 r_hi 0x1#32) r_lo (ptxShrS64' p0 0x20#32) = p1
  generalize ptxMadWideS32 r_hi r_hi (ptxShrS64' p1 0x20#32) = p2
  generalize ptxSetpLtU32 (ptxMov64Hi p2 + 0xFE000000#32) 0xFC000000#32 = p_big
  cases p_big <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;>
    exact mul_inner_eq _ _ _ _ _ _ _ _

theorem sm86_eq_sm120_mul_rz (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_mul_rz am ae bm be fb = PtxLifted.ptx_ufp64_mul_rz am ae bm be fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_mul_rz, PtxLifted.ptx_ufp64_mul_rz,
    mov64Hi_eq, bfi64_32_32, ltS64_hi_or_lo, and_mask_hi_lo, big_check_lt, big_check_gt]
  generalize ptxCvtU32U64 am = r_lo
  generalize ptxShrU32 r_lo 0x1F#32 + ptxMov64Hi am = r_hi
  generalize ptxCvtU32U64 bm = b_lo
  generalize ptxShrU32 b_lo 0x1F#32 + ptxMov64Hi bm = b_hi
  generalize ptxMulWideS32 r_lo b_lo = p0
  generalize ptxMadWideS32 r_lo b_hi (ptxMadWideS32 r_hi b_lo (ptxShrS64' p0 0x20#32)) = p1
  generalize ptxMadWideS32 r_hi b_hi (ptxShrS64' p1 0x20#32) = p2
  generalize ptxSetpLtU32 (ptxMov64Hi p2 + 0xFE000000#32) 0xFC000000#32 = p_big
  cases p_big <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;>
    exact mul_rz_inner_eq _ _ _ _ _ _ _ _

theorem sm86_eq_sm120_mul_rd (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_mul_rd am ae bm be fb = PtxLifted.ptx_ufp64_mul_rd am ae bm be fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_mul_rd, PtxLifted.ptx_ufp64_mul_rd,
    mov64Hi_eq, bfi64_32_32, big_check_lt, big_check_gt]
  generalize ptxCvtU32U64 am = r_lo
  generalize ptxShrU32 r_lo 0x1F#32 + ptxMov64Hi am = r_hi
  generalize ptxCvtU32U64 bm = b_lo
  generalize ptxShrU32 b_lo 0x1F#32 + ptxMov64Hi bm = b_hi
  generalize ptxMulWideS32 r_lo b_lo = p0
  generalize ptxMadWideS32 r_lo b_hi (ptxMadWideS32 r_hi b_lo (ptxShrS64' p0 0x20#32)) = p1
  generalize ptxMadWideS32 r_hi b_hi (ptxShrS64' p1 0x20#32) = p2
  generalize ptxSetpLtU32 (ptxMov64Hi p2 + 0xFE000000#32) 0xFC000000#32 = p_big
  cases p_big <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;>
    exact mul_rd_inner_eq _ _ _ _ _

theorem sm86_eq_sm120_mul_ru (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_mul_ru am ae bm be fb = PtxLifted.ptx_ufp64_mul_ru am ae bm be fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_mul_ru, PtxLifted.ptx_ufp64_mul_ru,
    mov64Hi_eq, bfi64_32_32, big_check_lt, big_check_gt]
  generalize ptxCvtU32U64 am = r_lo
  generalize ptxShrU32 r_lo 0x1F#32 + ptxMov64Hi am = r_hi
  generalize ptxCvtU32U64 bm = b_lo
  generalize ptxShrU32 b_lo 0x1F#32 + ptxMov64Hi bm = b_hi
  generalize ptxMulWideS32 r_lo b_lo = p0
  generalize ptxMadWideS32 r_lo b_hi (ptxMadWideS32 r_hi b_lo (ptxShrS64' p0 0x20#32)) = p1
  generalize ptxMadWideS32 r_hi b_hi (ptxShrS64' p1 0x20#32) = p2
  generalize ptxSetpLtU32 (ptxMov64Hi p2 + 0xFE000000#32) 0xFC000000#32 = p_big
  cases p_big <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;>
    exact mul_ru_inner_eq _ _ _ _ _ _ _

theorem sm86_eq_sm120_add (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_add am ae bm be fb = PtxLifted.ptx_ufp64_add am ae bm be fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_add, PtxLifted.ptx_ufp64_add,
    mov64Hi_eq, bfi64_32_32, setpEq32_eq_not_ne, setpNe32_ite_1_0,
    ltU32_2_eq_not_gtU32_1, Bool.not_not]
  exact add_main_eq _ _ _ _ _ _ _ _ _ _ _ _

theorem sm86_eq_sm120_sub (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_sub am ae bm be fb = PtxLifted.ptx_ufp64_sub am ae bm be fb := by
  simp only [PtxLiftedSm86.ptx_ufp64_sub, PtxLifted.ptx_ufp64_sub,
    mov64Hi_eq, bfi64_32_32, setpEq32_eq_not_ne, setpNe32_ite_1_0,
    ltU32_2_eq_not_gtU32_1, Bool.not_not]
  exact add_main_eq _ _ _ _ _ _ _ _ _ _ _ _

theorem sm86_eq_sm120_lt (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_lt am ae bm be = PtxLifted.ptx_ufp64_lt am ae bm be := by
  simp only [PtxLiftedSm86.ptx_ufp64_lt, PtxLifted.ptx_ufp64_lt,
    mov64Hi_eq, bfi64_32_mask32, ltS32_hi32, setpEq32_eq_not_ne,
    cmp_sel_eq _ _ ptxNegF32 (fun y => ptxSetpNeuF32 y 0x0#32) setpNeuF32_neg_zero]
  cases ptxSetpNe32 ((ptxMov64Hi am &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 am) 0x0#32 <;>
    cases ptxSetpNe32 ((ptxMov64Hi bm &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 bm) 0x0#32 <;>
    rfl

theorem sm86_eq_sm120_eq (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32) :
    PtxLiftedSm86.ptx_ufp64_eq am ae bm be = PtxLifted.ptx_ufp64_eq am ae bm be := by
  simp only [PtxLiftedSm86.ptx_ufp64_eq, PtxLifted.ptx_ufp64_eq,
    mov64Hi_eq, bfi64_32_mask32, ltS32_hi32, setpEq32_eq_not_ne,
    cmp_sel_eq _ _ ptxNegF32 (fun y => ptxSetpEqF32 y 0x0#32) setpEqF32_neg_zero]
  cases ptxSetpNe32 ((ptxMov64Hi am &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 am) 0x0#32 <;>
    cases ptxSetpNe32 ((ptxMov64Hi bm &&& 0x1FFFFFFF#32) ||| ptxCvtU32U64 bm) 0x0#32 <;>
    rfl

end Ufp64Proofs.PtxArchEquiv
