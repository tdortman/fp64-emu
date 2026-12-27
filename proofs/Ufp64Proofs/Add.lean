import Ufp64Proofs.Mul

/-!
# Bit-exactness proofs for `ufp64_add`, `ufp64_sub`, and `ufp64_add_cancelling`

Models lines 256–365 of `include/fp64_emu/ufp64.cuh` and proves:
1. `ufp64Add_valid` & `ufp64Add_correct`: for every valid `a, b`, every `StdPolicy P`,
   and every warp-uniform cold-path outcome `warpCold1, warpCold2`, `ufp64Add` preserves
   `Valid` and is bit-identical (`bitsEq`) to `IEEEFloat.Spec.add P .binary64 .nearestEven`.
2. `ufp64Sub_valid` & `ufp64Sub_correct`: `ufp64Sub` preserves `Valid` and is bit-identical
   to `IEEEFloat.Spec.sub P .binary64 .nearestEven`.
3. `ufp64AddCancelling_valid` & `ufp64AddCancelling_correct`: `ufp64AddCancelling` preserves
   `Valid` (including exact Sterbenz cancellation into subnormals down to `-DBL_TRUE_MIN` at
   `e = -1075, m = -2^61`, exact zero cancellation, all four signed-zero pairs, and the
   `shl(aligned, n) != small` tie fix) and is bit-identical to `IEEEFloat.Spec.add`.
-/

namespace Ufp64Proofs.Add

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul

/-! ## Models of `ufp64_add`, `ufp64_sub`, and `ufp64_add_cancelling` -/

/-- Exact model of `ufp64_norm_shift` (`ufp64.cuh` lines 257–261). -/
def ufp64NormShift (hi : BitVec 32) : Nat :=
  (ptxBfindShiftAmtS32 hi - 1#32).toNat

/-- Shared normalization + rounding core of `ufp64_add` / `ufp64_add_cancelling`:
given `sum`, `hi = hi32 sum`, shift `s`, and tie-clear flag `clearTie`, computes the
packed 64-bit mantissa `{r_lo, r_hi}`. -/
def ufp64AddRoundMant (sum : BitVec 64) (hi : BitVec 32) (s : Nat) (clearTie : Bool) : BitVec 64 :=
  let m : BitVec 64 := ptxShlB64 sum s + 0x200#64
  let m_lo := lo32 m
  let m_hi := hi32 m
  let tie : Bool := (m_lo &&& 1023#32) == 0#32
  let mask : BitVec 32 := if clearTie && tie then 0xFFFFFE00#32 else 0xFFFFFF00#32
  let r_lo := ptxFunnelShr m_lo m_hi 2 &&& mask
  let r_hi := ptxFunnelShr m_hi (ptxShrS32 hi 31) 2
  makeI64 r_lo r_hi

/-- Exact model of `ufp64_add` (`detail/ufp64/add.cuh`), parameterized by warp-uniform
`ufp64_any` outcomes `warpCold1` and `warpCold2`. -/
def ufp64Add (P : Policy) (a b : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  let diff := a.exp.sub b.exp
  let swap := a.exp.lt b.exp
  let bigM := if swap then b.m else a.m
  let smallM := if swap then a.m else b.m
  let n := diff.shiftCount
  let aligned := ptxShrS64 smallM n
  let sum := bigM + aligned
  let e := a.exp.maxNaN b.exp
  let hi := hi32 sum
  let s := ufp64NormShift hi
  let r0 : Ufp64 := ⟨ufp64AddRoundMant sum hi s true, e.add (.finite (2 - (s : Int)))⟩
  let tie := (lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32
  let inexact_tie := tie && !(diff.absLt 8)
  let deep := decide ((hi + 1#32).toNat < 2)
  let range := !(e.absLt 1022)
  if warpCold1 then
    let zeros := e == .negInf
    let r1 : Ufp64 :=
      if zeros then
        ⟨if (a.m ^^^ b.m).msb then kUfp64One else a.m, e⟩
      else if sum == 0#64 then
        ⟨kUfp64One, .negInf⟩
      else if inexact_tie && !deep && !range then
        if ptxShlB64 aligned n != smallM then
          ⟨ufp64AddRoundMant sum hi s false, r0.exp⟩
        else r0
      else r0
    if warpCold2 then
      ufp64FromDouble ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
    else r1
  else r0

/-- Exact model of `ufp64_sub` (`ufp64.cuh` lines 321–323). -/
def ufp64Sub (P : Policy) (a b : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  ufp64Add P a ⟨-b.m, b.exp⟩ warpCold1 warpCold2

/-- Exact model of `ufp64_add_cancelling` (`ufp64.cuh` lines 328–365), parameterized by
warp-uniform `ufp64_any` outcomes `warpCold1` and `warpCold2`. -/
def ufp64AddCancelling (P : Policy) (a b : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  let diff := a.exp.sub b.exp
  let swap := a.exp.lt b.exp || (a.exp.eq b.exp && decide ((hi32 a.m).toInt < (hi32 b.m).toInt))
  let small := if swap then a.m else b.m
  let n := diff.shiftCount
  let aligned := ptxShrS64 small n
  let sum := (if swap then b.m else a.m) + aligned
  let e := a.exp.maxNaN b.exp
  let hi := hi32 sum
  let deep : Bool := decide ((hi + 1#32).toNat < 2)
  let amt := ptxBfindShiftAmtS32 (if deep then lo32 (ptxShrS64 sum 1) else hi)
  let s : Nat := ((BitVec.ofNat 32 (min amt.toNat 32)) + (if deep then 30#32 else 0xFFFFFFFF#32)).toNat
  let m : BitVec 64 := ptxShlB64 sum s + 0x200#64
  let m_lo := lo32 m
  let tie : Bool := (m_lo &&& 1023#32) == 0#32
  let zero : Bool := sum == 0#64
  let rmTie := ufp64AddRoundMant sum hi s true
  let r_hi := hi32 rmTie
  let r_lo := lo32 rmTie
  let r0 : Ufp64 :=
    ⟨makeI64 r_lo (if zero then 0x10000000#32 else r_hi),
     if zero then .negInf else e.add (.finite (2 - (s : Int)))⟩
  let inexact_tie : Bool := tie && !(diff.absLt 8)
  if warpCold1 then
    let r1 : Ufp64 :=
      if inexact_tie && (ptxShlB64 aligned n != small) then
        ⟨ufp64AddRoundMant sum hi s false, r0.exp⟩
      else r0
    if warpCold2 then
      ufp64FromDouble ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
    else r1
  else r0

/-! ## Small bitvector and integer helper lemmas -/

private theorem int_two_pow_le {a b : Nat} (h : a ≤ b) : (2 ^ a : Int) ≤ (2 ^ b : Int) := by
  have := Nat.pow_le_pow_right (by decide : 0 < 2) h
  simpa [Int.natCast_pow] using Int.ofNat_le.mpr this

private theorem int_two_pow_pos (n : Nat) : (0 : Int) < (2 ^ n : Int) := by
  simpa [Int.natCast_pow] using Int.ofNat_lt.mpr (Nat.two_pow_pos n)

private theorem int_ediv_pow_neg1 {x : Int} {n : Nat}
    (hx_lo : -(2 ^ n : Int) ≤ x) (hx_neg : x < 0) :
    x / (2 ^ n : Int) = -1 := by
  have h2n := int_two_pow_pos n
  have hdiv : x = (2 ^ n : Int) * (-1) + (x + (2 ^ n : Int)) := by grind
  conv => lhs; rw [hdiv]
  rw [Int.mul_add_ediv_left _ _ (by omega)]
  have h0 : (x + (2 ^ n : Int)) / (2 ^ n : Int) = 0 :=
    Int.ediv_eq_zero_of_lt (by omega) (by omega)
  omega

private theorem bv32_and_not_ff (v : BitVec 32) : (v &&& 0xFFFFFF00#32).toNat = (v.toNat / 256) * 256 := by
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

private theorem bv32_and_not_1ff (v : BitVec 32) : (v &&& 0xFFFFFE00#32).toNat = (v.toNat / 512) * 512 := by
  have hsum : (v &&& 0xFFFFFE00#32) + (v &&& 0x1FF#32) = v := by bv_decide
  have hlo : (v &&& 0x1FF#32).toNat = v.toNat % 512 := by
    rw [BitVec.toNat_and, show (0x1FF#32).toNat = 2 ^ 9 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
  have hdiv : (v &&& 0xFFFFFE00#32).toNat % 512 = 0 := by
    have h0 : ((v &&& 0xFFFFFE00#32) &&& 0x1FF#32) = 0#32 := by bv_decide
    have h0' := congrArg BitVec.toNat h0
    rw [BitVec.toNat_and, show (0x1FF#32).toNat = 2 ^ 9 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod] at h0'
    exact h0'
  have hlt := v.isLt; have hlt1 := (v &&& 0xFFFFFE00#32).isLt
  have hadd := congrArg BitVec.toNat hsum; rw [BitVec.toNat_add, hlo] at hadd; omega

private theorem bv64_and_not_ff (v : BitVec 64) : (v &&& ~~~0xFF#64).toNat = (v.toNat / 256) * 256 := by
  have hsum : (v &&& ~~~0xFF#64) + (v &&& 0xFF#64) = v := by bv_decide
  have hlo : (v &&& 0xFF#64).toNat = v.toNat % 256 := by
    rw [BitVec.toNat_and, show (0xFF#64).toNat = 2 ^ 8 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
  have hdiv : (v &&& ~~~0xFF#64).toNat % 256 = 0 := by
    have h0 : ((v &&& ~~~0xFF#64) &&& 0xFF#64) = 0#64 := by bv_decide
    have h0' := congrArg BitVec.toNat h0
    rw [BitVec.toNat_and, show (0xFF#64).toNat = 2 ^ 8 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod] at h0'
    exact h0'
  have hlt := v.isLt; have hlt1 := (v &&& ~~~0xFF#64).isLt
  have hadd := congrArg BitVec.toNat hsum; rw [BitVec.toNat_add, hlo] at hadd; omega

private theorem bv64_and_not_1ff (v : BitVec 64) : (v &&& ~~~0x1FF#64).toNat = (v.toNat / 512) * 512 := by
  have hsum : (v &&& ~~~0x1FF#64) + (v &&& 0x1FF#64) = v := by bv_decide
  have hlo : (v &&& 0x1FF#64).toNat = v.toNat % 512 := by
    rw [BitVec.toNat_and, show (0x1FF#64).toNat = 2 ^ 9 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
  have hdiv : (v &&& ~~~0x1FF#64).toNat % 512 = 0 := by
    have h0 : ((v &&& ~~~0x1FF#64) &&& 0x1FF#64) = 0#64 := by bv_decide
    have h0' := congrArg BitVec.toNat h0
    rw [BitVec.toNat_and, show (0x1FF#64).toNat = 2 ^ 9 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod] at h0'
    exact h0'
  have hlt := v.isLt; have hlt1 := (v &&& ~~~0x1FF#64).isLt
  have hadd := congrArg BitVec.toNat hsum; rw [BitVec.toNat_add, hlo] at hadd; omega

private theorem deep_iff (hi : BitVec 32) :
    (hi + 1#32).toNat < 2 ↔ (hi = 0#32 ∨ hi = -1#32) := by
  have hlt := hi.isLt
  rw [BitVec.toNat_add]
  have h1 : (1#32).toNat = 1 := by decide
  have hm1 : (-1#32).toNat = 2 ^ 32 - 1 := by decide
  rw [h1]
  constructor
  · intro h
    by_cases h0 : hi.toNat = 0
    · left; exact BitVec.eq_of_toNat_eq h0
    · right; apply BitVec.eq_of_toNat_eq; rw [hm1]; omega
  · intro h; rcases h with rfl | rfl <;> decide

private theorem not_deep_iff {hi : BitVec 32} (h : ¬((hi + 1#32).toNat < 2)) :
    hi ≠ 0#32 ∧ hi ≠ -1#32 :=
  ⟨fun h0 => h ((deep_iff hi).mpr (Or.inl h0)),
   fun hm1 => h ((deep_iff hi).mpr (Or.inr hm1))⟩

private theorem hi32_zero_or_neg1_iff (sum : BitVec 64) :
    (hi32 sum = 0#32 ∨ hi32 sum = -1#32) ↔ (-(2 ^ 32 : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ 32 : Int)) := by
  have hhi := hi32_toInt sum
  have h0 : (0#32).toInt = 0 := by decide
  have hm1 : (-1#32).toInt = -1 := by decide
  constructor
  · intro h
    rcases h with h | h <;> rw [h] at hhi
    · rw [h0] at hhi; omega
    · rw [hm1] at hhi; omega
  · intro h
    have hdiv : (hi32 sum).toInt = 0 ∨ (hi32 sum).toInt = -1 := by omega
    rcases hdiv with hd | hd
    · left; exact BitVec.eq_of_toInt_eq (by rw [hd, h0])
    · right; exact BitVec.eq_of_toInt_eq (by rw [hd, hm1])

private theorem ptxShrS64_eq_ediv (x : BitVec 64) (n : Nat)
    (_hlo : -(2 ^ 61 : Int) ≤ x.toInt) (_hhi : x.toInt ≤ (2 ^ 61 : Int)) :
    (ptxShrS64 x n).toInt = x.toInt / (2 ^ n : Int) :=
  ptxShrS64_toInt x n

private theorem add_sar_bounds (bigM smallM : BitVec 64) (n : Nat)
    (hb : bigM.toInt.natAbs ≤ 2 ^ 61) (hs : smallM.toInt.natAbs ≤ 2 ^ 61) :
    -(2 ^ 62 : Int) ≤ (bigM + ptxShrS64 smallM n).toInt ∧
    (bigM + ptxShrS64 smallM n).toInt ≤ (2 ^ 62 : Int) := by
  have hsar := ptxShrS64_eq_ediv smallM n (by omega) (by omega)
  have h2n := int_two_pow_pos n
  have hge1 : (1 : Int) ≤ (2 ^ n : Int) := int_two_pow_le (Nat.zero_le n)
  have hal_lo : -(2 ^ 61 : Int) ≤ smallM.toInt / (2 ^ n : Int) :=
    Int.le_ediv_of_mul_le h2n (by
      have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 61 : Int) ≤ 0) hge1; omega)
  have hal_hi : smallM.toInt / (2 ^ n : Int) ≤ (2 ^ 61 : Int) :=
    Int.ediv_le_of_le_mul h2n (by
      have := Int.mul_le_mul_of_nonneg_left hge1 (by omega : (0 : Int) ≤ 2 ^ 61); omega)
  rw [bv64_add_toInt (by rw [hsar]; omega) (by rw [hsar]; omega), hsar]
  omega

private theorem sar_huge_zero_or_neg1 (x : BitVec 64) (n : Nat)
    (hx : x.toInt.natAbs ≤ 2 ^ 61) (hn : 64 ≤ n) :
    ptxShrS64 x n = 0#64 ∨ ptxShrS64 x n = -1#64 := by
  have hsar := ptxShrS64_eq_ediv x n (by omega) (by omega)
  have hpow : (2 ^ 64 : Int) ≤ (2 ^ n : Int) := int_two_pow_le hn
  by_cases hneg : x.toInt < 0
  · right; apply BitVec.eq_of_toInt_eq; rw [hsar, int_ediv_pow_neg1 (by omega) hneg]; decide
  · left; apply BitVec.eq_of_toInt_eq; rw [hsar, Int.ediv_eq_zero_of_lt (by omega) (by omega)]; decide

private theorem sar_ge2_bounds (smallM : BitVec 64) (n : Nat)
    (hs : smallM.toInt.natAbs ≤ 2 ^ 61) (hn : 2 ≤ n) :
    -(2 ^ 59 : Int) ≤ smallM.toInt / (2 ^ n : Int) ∧
    smallM.toInt / (2 ^ n : Int) ≤ (2 ^ 59 : Int) := by
  have h2n := int_two_pow_pos n
  have h4 : (4 : Int) ≤ (2 ^ n : Int) := int_two_pow_le hn
  have hlo : -(2 ^ 59 : Int) * (2 ^ n : Int) ≤ smallM.toInt := by
    have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 59 : Int) ≤ 0) h4; omega
  have hhi : smallM.toInt ≤ (2 ^ 59 : Int) * (2 ^ n : Int) := by
    have := Int.mul_le_mul_of_nonneg_left h4 (by omega : (0 : Int) ≤ 2 ^ 59); omega
  exact ⟨Int.le_ediv_of_mul_le h2n hlo, Int.ediv_le_of_le_mul h2n hhi⟩

private theorem ptxShlB64_sar_ne_iff (small : BitVec 64) (n : Nat)
    (hlo : 2 ^ 60 ≤ small.toInt.natAbs) (hhi : small.toInt.natAbs ≤ 2 ^ 61) :
    (ptxShlB64 (ptxShrS64 small n) n != small) = true ↔
    small.toInt - (small.toInt / (2 ^ n : Int)) * (2 ^ n : Int) ≠ 0 := by
  have hsar := ptxShrS64_eq_ediv small n (by omega) (by omega)
  have hsmall_nz : small ≠ 0#64 := by
    intro h; rw [h] at hlo
    have h0 : (0#64).toInt.natAbs = 0 := by decide
    rw [h0] at hlo; exact Nat.not_le.mpr (Nat.two_pow_pos 60) hlo
  by_cases hn : n < 64
  · have hshl : (ptxShlB64 (ptxShrS64 small n) n).toInt =
        ((small.toInt / (2 ^ n : Int)) * (2 ^ n : Int)) := by
      have hnat := ptxShlB64_toNat (ptxShrS64 small n) n
      have h2n := int_two_pow_pos n
      have hprod_b : -(2 ^ 63 : Int) ≤ (small.toInt / (2 ^ n : Int)) * (2 ^ n : Int) ∧
          (small.toInt / (2 ^ n : Int)) * (2 ^ n : Int) < (2 ^ 63 : Int) := by
        have hdm := Int.mul_ediv_add_emod small.toInt (2 ^ n : Int)
        have hm0 := Int.emod_nonneg small.toInt (Int.ne_of_gt h2n)
        have hm1 := Int.emod_lt_of_pos small.toInt h2n
        have hpow63 : (2 ^ n : Int) ≤ (2 ^ 63 : Int) := int_two_pow_le (by omega)
        rw [Int.mul_comm (2 ^ n : Int)] at hdm
        by_cases hneg : small.toInt < 0
        · by_cases hn61 : n ≤ 61
          · have hpow61 : (2 ^ n : Int) ≤ (2 ^ 61 : Int) := int_two_pow_le hn61
            omega
          · have hpow62 : (2 ^ 62 : Int) ≤ (2 ^ n : Int) := int_two_pow_le (by omega)
            have hq : small.toInt / (2 ^ n : Int) = -1 := int_ediv_pow_neg1 (by omega) hneg
            rw [hq]; omega
        · have hge0 : 0 ≤ small.toInt := by omega
          have hq0 : 0 ≤ small.toInt / (2 ^ n : Int) := Int.ediv_nonneg hge0 (Int.le_of_lt h2n)
          have hmul0 : 0 ≤ (small.toInt / (2 ^ n : Int)) * (2 ^ n : Int) := Int.mul_nonneg hq0 (Int.le_of_lt h2n)
          omega
      have htoInt_nat : ∀ y : BitVec 64, (y.toNat : Int) % 2 ^ 64 = (y.toInt % 2 ^ 64) := by
        intro y
        have hc := BitVec.toInt_eq_toNat_cond y; have hl := y.isLt
        split at hc <;> omega
      have h1 : ((ptxShlB64 (ptxShrS64 small n) n).toNat : Int) =
          (((ptxShrS64 small n).toNat : Int) * (2 ^ n : Int)) % 2 ^ 64 := by
        rw [hnat, Int.natCast_emod, Int.natCast_mul, Int.natCast_pow]; rfl
      have h2 : (((ptxShrS64 small n).toNat : Int) * (2 ^ n : Int)) % 2 ^ 64 =
          ((ptxShrS64 small n).toInt * (2 ^ n : Int)) % 2 ^ 64 := by
        have hc := BitVec.toInt_eq_toNat_cond (ptxShrS64 small n)
        have hl := (ptxShrS64 small n).isLt
        split at hc
        · rw [hc]
        · have hsub : ((ptxShrS64 small n).toNat : Int) = (ptxShrS64 small n).toInt + 2 ^ 64 := by omega
          rw [hsub, Int.add_mul, Int.mul_comm (2 ^ 64 : Int), Int.add_mul_emod_self_right]
      rw [hsar] at h2
      have h3 : ((ptxShlB64 (ptxShrS64 small n) n).toInt % 2 ^ 64) =
          ((small.toInt / (2 ^ n : Int)) * (2 ^ n : Int)) % 2 ^ 64 := by
        rw [← htoInt_nat, h1, h2, Int.emod_emod]
      have hlt64 := (ptxShlB64 (ptxShrS64 small n) n).isLt
      have hc2 := BitVec.toInt_eq_toNat_cond (ptxShlB64 (ptxShrS64 small n) n)
      have hb_shl : -(2 ^ 63 : Int) ≤ (ptxShlB64 (ptxShrS64 small n) n).toInt ∧
          (ptxShlB64 (ptxShrS64 small n) n).toInt < (2 ^ 63 : Int) := by
        split at hc2 <;> omega
      omega
    constructor
    · intro hne heq
      apply bne_iff_ne.mp hne
      apply BitVec.eq_of_toInt_eq; rw [hshl]; omega
    · intro hne
      apply bne_iff_ne.mpr
      intro heq; apply hne
      have := congrArg BitVec.toInt heq
      rw [hshl] at this; omega
  · have hshl0 : ptxShlB64 (ptxShrS64 small n) n = 0#64 := by
      apply BitVec.eq_of_toNat_eq
      rw [ptxShlB64_toNat]
      have hdvd : 2 ^ 64 ∣ 2 ^ n := Nat.pow_dvd_pow 2 (by omega)
      rcases hdvd with ⟨c, hc⟩
      rw [hc, ← Nat.mul_assoc, Nat.mul_comm _ (2 ^ 64), Nat.mul_assoc, Nat.mul_mod_right]; rfl
    rw [hshl0]
    have hpow64 : (2 ^ 64 : Int) ≤ (2 ^ n : Int) := int_two_pow_le (by omega)
    have hrem_nz : small.toInt - (small.toInt / (2 ^ n : Int)) * (2 ^ n : Int) ≠ 0 := by
      by_cases hneg : small.toInt < 0
      · rw [int_ediv_pow_neg1 (by omega) hneg]; omega
      · rw [Int.ediv_eq_zero_of_lt (by omega) (by omega)]; omega
    constructor
    · intro _; exact hrem_nz
    · intro _; exact bne_iff_ne.mpr (Ne.symm hsmall_nz)

private theorem ptxShrS32_31 (hi : BitVec 32) :
    ptxShrS32 hi 31 = if hi.toInt < 0 then 0xFFFFFFFF#32 else 0#32 := by
  apply BitVec.eq_of_toInt_eq
  rw [ptxShrS32_toInt]
  have ⟨hlo, hhi⟩ := bv32_toInt_bounds hi
  have hm : (0xFFFFFFFF#32).toInt = -1 := by decide
  have h0 : (0#32).toInt = 0 := by decide
  by_cases hneg : hi.toInt < 0
  · simp only [hneg, ↓reduceIte, hm]; omega
  · simp only [hneg, ↓reduceIte, h0]; omega

/-- Core 64-bit unsigned-plus-carry rounding lemma for `ufp64AddRoundMant`. -/
private theorem addRoundMant_spec (sum : BitVec 64) (hi : BitVec 32) (s : Nat) (_hs : s < 64)
    (hsign : (hi.toInt ≥ 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
              sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int)) ∨
             (hi.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
              sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int))) :
    let X : Int := sum.toInt * (2 ^ s : Int)
    let m : BitVec 64 := ptxShlB64 sum s + 0x200#64
    let tie : Bool := (lo32 m &&& 1023#32) == 0#32
    (tie = true ↔ (X + 512) % 1024 = 0) ∧
    (ufp64AddRoundMant sum hi s false).toInt = ((X + 512) / 1024) * 256 ∧
    (ufp64AddRoundMant sum hi s true).toInt =
      if (X + 512) % 1024 = 0 then
        if ((X + 512) / 1024) % 2 = 0 then ((X + 512) / 1024) * 256
        else ((X + 512) / 1024) * 256 - 256
      else ((X + 512) / 1024) * 256 := by
  intro X m tie
  have hshl_nat : (ptxShlB64 sum s).toNat = (sum.toNat * 2 ^ s) % 2 ^ 64 := ptxShlB64_toNat sum s
  have hsum_c := BitVec.toInt_eq_toNat_cond sum
  have hsum_l := sum.isLt
  have hshl_mod : ((ptxShlB64 sum s).toNat : Int) = X % 2 ^ 64 := by
    rw [hshl_nat, Int.natCast_emod, Int.natCast_mul, Int.natCast_pow]
    change ((sum.toNat : Int) * (2 ^ s : Int)) % 2 ^ 64 = (sum.toInt * (2 ^ s : Int)) % 2 ^ 64
    split at hsum_c
    · rw [hsum_c]
    · have hsub : (sum.toNat : Int) = sum.toInt + 2 ^ 64 := by omega
      rw [hsub, Int.add_mul, Int.mul_comm (2 ^ 64 : Int), Int.add_mul_emod_self_right]
  have hm_nat_int : (m.toNat : Int) = (X + 512) % 2 ^ 64 := by
    show ((ptxShlB64 sum s + 0x200#64).toNat : Int) = (X + 512) % 2 ^ 64
    rw [BitVec.toNat_add, Int.natCast_emod, Int.natCast_add, hshl_mod]
    have h200 : ((0x200#64).toNat : Int) = 512 := by decide
    have h64c : ((2 ^ 64 : Nat) : Int) = (2 ^ 64 : Int) := by rw [Int.natCast_pow]; rfl
    rw [h200, h64c, Int.emod_add_emod]
  have htie_iff : tie = true ↔ (X + 512) % 1024 = 0 := by
    dsimp [tie]
    have hlo_n : (lo32 m).toNat = m.toNat % 2 ^ 32 := by
      rw [lo32_toNat]
      have hm_c := BitVec.toInt_eq_toNat_cond m; have hm_l := m.isLt
      split at hm_c <;> omega
    have hand : (lo32 m &&& 1023#32).toNat = m.toNat % 1024 := by
      rw [BitVec.toNat_and, hlo_n]
      have h1023 : (1023#32).toNat = 2 ^ 10 - 1 := by decide
      rw [h1023, Nat.and_two_pow_sub_one_eq_mod]
      have h232 : 2 ^ 32 = 1024 * 2 ^ 22 := by decide
      rw [h232, Nat.mod_mul_right_mod]
    have hmod : ((m.toNat % 1024 : Nat) : Int) = (X + 512) % 1024 := by
      rw [Int.natCast_emod, hm_nat_int]
      have h64 : (2 ^ 64 : Int) = 1024 * 2 ^ 54 := by decide
      have hdm := Int.mul_ediv_add_emod (X + 512) (2 ^ 64)
      have hrew : X + 512 = (X + 512) % 2 ^ 64 + 1024 * (2 ^ 54 * ((X + 512) / 2 ^ 64)) := by
        rw [← Int.mul_assoc, ← h64]; omega
      have h1024c : ((1024 : Nat) : Int) = 1024 := rfl
      rw [h1024c]
      conv => rhs; rw [hrew]
      rw [Int.add_mul_emod_self_left]
    rw [beq_iff_eq]
    constructor
    · intro h
      have h0 : m.toNat % 1024 = 0 := by
        have := congrArg BitVec.toNat h; rw [hand] at this; exact this
      rw [← hmod, h0]; rfl
    · intro h
      apply BitVec.eq_of_toNat_eq; rw [hand]
      have h0 : ((m.toNat % 1024 : Nat) : Int) = 0 := by rw [hmod, h]
      exact Int.ofNat.inj h0
  have hraw_i :
      (makeI64 (ptxFunnelShr (lo32 m) (hi32 m) 2) (ptxFunnelShr (hi32 m) (ptxShrS32 hi 31) 2)).toInt =
      (X + 512) / 4 := by
    have hlo_sh : (ptxFunnelShr (lo32 m) (hi32 m) 2).toNat = (m.toNat / 4) % 2 ^ 32 := by
      rw [ptxFunnelShr_toNat _ _ 2 (by decide)]
      have hms := makeI64_toNat (lo32 m) (hi32 m)
      rw [makeI64_split] at hms
      rw [← hms]
    rw [ptxShrS32_31]
    rcases hsign with ⟨hge, hx_lo, hx_hi⟩ | ⟨hlt, hx_lo, hx_hi⟩
    · have hnn : ¬(hi.toInt < 0) := by omega
      simp only [hnn, ↓reduceIte]
      have hm_eq : (m.toNat : Int) = X + 512 := by
        rw [hm_nat_int]; exact Int.emod_eq_of_lt (by omega) (by omega)
      have hhi_sh : (ptxFunnelShr (hi32 m) 0#32 2).toNat = m.toNat / 2 ^ 34 := by
        rw [ptxFunnelShr_toNat _ _ 2 (by decide), hi32_toNat]
        have h0 : (0#32).toNat = 0 := by decide
        have hm_l := m.isLt
        rw [h0]; omega
      have hpair_nat : (makeI64 (ptxFunnelShr (lo32 m) (hi32 m) 2)
          (ptxFunnelShr (hi32 m) 0#32 2)).toNat = m.toNat / 4 := by
        rw [makeI64_toNat, hlo_sh, hhi_sh]
        have hm_l := m.isLt; omega
      have hc := BitVec.toInt_eq_toNat_cond
        (makeI64 (ptxFunnelShr (lo32 m) (hi32 m) 2) (ptxFunnelShr (hi32 m) 0#32 2))
      rw [hpair_nat] at hc
      split at hc <;> omega
    · simp only [hlt, ↓reduceIte]
      have hm_eq : (m.toNat : Int) = X + 512 + 2 ^ 64 := by
        rw [hm_nat_int]
        have hrew : X + 512 = (X + 512 + 2 ^ 64) + 2 ^ 64 * (-1) := by omega
        conv => lhs; rw [hrew]
        rw [Int.add_mul_emod_self_left]
        exact Int.emod_eq_of_lt (by omega) (by omega)
      have hhi_sh : (ptxFunnelShr (hi32 m) 0xFFFFFFFF#32 2).toNat =
          3 * 2 ^ 30 + m.toNat / 2 ^ 34 := by
        rw [ptxFunnelShr_toNat _ _ 2 (by decide), hi32_toNat]
        have hff : (0xFFFFFFFF#32).toNat = 2 ^ 32 - 1 := by decide
        have hm_l := m.isLt
        rw [hff]; omega
      have hpair_nat : (makeI64 (ptxFunnelShr (lo32 m) (hi32 m) 2)
          (ptxFunnelShr (hi32 m) 0xFFFFFFFF#32 2)).toNat = 3 * 2 ^ 62 + m.toNat / 4 := by
        rw [makeI64_toNat, hlo_sh, hhi_sh]
        have hm_l := m.isLt; omega
      have hc := BitVec.toInt_eq_toNat_cond
        (makeI64 (ptxFunnelShr (lo32 m) (hi32 m) 2) (ptxFunnelShr (hi32 m) 0xFFFFFFFF#32 2))
      rw [hpair_nat] at hc
      split at hc <;> omega
  let rawLo := ptxFunnelShr (lo32 m) (hi32 m) 2
  let rawHi := ptxFunnelShr (hi32 m) (ptxShrS32 hi 31) 2
  have hraw_b : -(2 ^ 61 : Int) ≤ (makeI64 rawLo rawHi).toInt ∧
      (makeI64 rawLo rawHi).toInt ≤ (2 ^ 61 + 128 : Int) := by
    rw [hraw_i]
    rcases hsign with ⟨_, h1, h2⟩ | ⟨_, h1, h2⟩ <;> omega
  have hmask256 : (makeI64 (rawLo &&& 0xFFFFFF00#32) rawHi).toInt =
      ((makeI64 rawLo rawHi).toInt / 256) * 256 := by
    have heq : makeI64 (rawLo &&& 0xFFFFFF00#32) rawHi =
        makeI64 rawLo rawHi &&& (~~~0xFF#64) := by
      apply BitVec.eq_of_toNat_eq
      rw [makeI64_toNat, bv64_and_not_ff, makeI64_toNat, bv32_and_not_ff]
      have hlo_lt := rawLo.isLt; have hhi_lt := rawHi.isLt; omega
    rw [heq]
    have hnat := bv64_and_not_ff (makeI64 rawLo rawHi)
    have hc1 := BitVec.toInt_eq_toNat_cond (makeI64 rawLo rawHi)
    have hc2 := BitVec.toInt_eq_toNat_cond (makeI64 rawLo rawHi &&& ~~~0xFF#64)
    have hl1 := (makeI64 rawLo rawHi).isLt
    rw [hnat] at hc2
    split at hc1 <;> split at hc2 <;> omega
  have hmask512 : (makeI64 (rawLo &&& 0xFFFFFE00#32) rawHi).toInt =
      if ((makeI64 rawLo rawHi).toInt / 256) % 2 = 0 then
        ((makeI64 rawLo rawHi).toInt / 256) * 256
      else ((makeI64 rawLo rawHi).toInt / 256) * 256 - 256 := by
    have heq : makeI64 (rawLo &&& 0xFFFFFE00#32) rawHi =
        makeI64 rawLo rawHi &&& (~~~0x1FF#64) := by
      apply BitVec.eq_of_toNat_eq
      rw [makeI64_toNat, bv64_and_not_1ff, makeI64_toNat, bv32_and_not_1ff]
      have hlo_lt := rawLo.isLt; have hhi_lt := rawHi.isLt; omega
    rw [heq]
    have hnat := bv64_and_not_1ff (makeI64 rawLo rawHi)
    have hc1 := BitVec.toInt_eq_toNat_cond (makeI64 rawLo rawHi)
    have hc2 := BitVec.toInt_eq_toNat_cond (makeI64 rawLo rawHi &&& ~~~0x1FF#64)
    have hl1 := (makeI64 rawLo rawHi).isLt
    rw [hnat] at hc2
    split <;> split at hc1 <;> split at hc2 <;> omega
  have hdiv_chain : ((X + 512) / 4) / 256 = (X + 512) / 1024 := by omega
  refine ⟨htie_iff, ?_, ?_⟩
  · unfold ufp64AddRoundMant
    simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte]
    exact hmask256.trans (by rw [hraw_i, hdiv_chain])
  · unfold ufp64AddRoundMant
    simp only [Bool.true_and]
    by_cases ht : tie = true
    · have ht' := htie_iff.mp ht
      dsimp only [tie, m] at ht
      simp only [ht, ht', ↓reduceIte]
      exact hmask512.trans (by rw [hraw_i, hdiv_chain])
    · have ht' : ¬((X + 512) % 1024 = 0) := fun h => ht (htie_iff.mpr h)
      dsimp only [tie, m] at ht
      simp only [ht, ht', ↓reduceIte]
      exact hmask256.trans (by rw [hraw_i, hdiv_chain])

/-- Bounds on `((X + 512) / 1024) * 256` (and with tie-even bit-8 clear) for normalized `X`. -/
private theorem round1024_bounds {X : Int}
    (hX : ((2 ^ 62 : Int) ≤ X ∧ X < (2 ^ 63 : Int)) ∨
          (-(2 ^ 63 : Int) ≤ X ∧ X < -(2 ^ 62 : Int))) :
    let q := (X + 512) / 1024
    let r0 := q * 256
    let rt := if (X + 512) % 1024 = 0 then (if q % 2 = 0 then r0 else r0 - 256) else r0
    (X > 0 → (2 ^ 60 : Int) ≤ r0 ∧ r0 ≤ (2 ^ 61 : Int) ∧
              (2 ^ 60 : Int) ≤ rt ∧ rt ≤ (2 ^ 61 : Int)) ∧
    (X < 0 → -(2 ^ 61 : Int) ≤ r0 ∧ r0 ≤ -(2 ^ 60 : Int) ∧
              -(2 ^ 61 : Int) ≤ rt ∧ rt ≤ -(2 ^ 60 : Int)) := by
  intro q r0 rt
  rcases hX with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · constructor
    · intro _; dsimp [rt, r0, q]; split <;> (try split) <;> omega
    · intro hneg; omega
  · constructor
    · intro hpos; omega
    · intro _; dsimp [rt, r0, q]; split <;> (try split) <;> omega

/-- Pure integer nearest-even theorem for addition/cancellation:
given exact value `P = sum * 2^n + rem` with `0 ≤ rem < 2^n`, shift `s ≤ 30`,
`X = sum * 2^s`, and either `rem = 0` OR (`s ≤ 9` and `(X + 512) % 1024 ≠ 0` or `clearTie = false`),
rounding `X` to a multiple of `1024` (scaled by `256`) gives `S = |rm| / 256` satisfying `NearEven`
for `|P * 2^s| / 2^(n + 10)`! -/
private theorem int_round1024_spec {P sum rem rm : Int} {n s : Nat}
    (hP_eq : P = sum * (2 ^ n : Int) + rem)
    (hrem0 : 0 ≤ rem) (hrem1 : rem < (2 ^ n : Int))
    (hs_gap : rem = 0 ∨ s ≤ 9)
    (hsign : (P > 0 ∧ rm > 0) ∨ (P < 0 ∧ rm < 0))
    (hrm_eq :
      let X := sum * (2 ^ s : Int)
      let q := (X + 512) / 1024
      if (X + 512) % 1024 = 0 ∧ rem = 0 then
        rm = (if q % 2 = 0 then q * 256 else q * 256 - 256)
      else rm = q * 256) :
    let D : Nat := 2 ^ (n + 10)
    let H : Nat := 2 ^ (n + 9)
    let S : Nat := rm.natAbs / 256
    (((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) > -(H : Int) ∧
     ((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) < (H : Int)) ∨
    ((((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) = -(H : Int) ∨
      ((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) = (H : Int)) ∧ S % 2 = 0) := by
  intro D H S
  let X : Int := sum * (2 ^ s : Int)
  let Q : Int := X / 1024
  let r : Int := X % 1024
  have h1024n : (2 ^ n : Int) * 1024 = (D : Int) := by
    have hD_def : D = 2 ^ (n + 10) := rfl
    rw [hD_def, Nat.pow_add, Int.natCast_mul, Int.natCast_pow]; rfl
  have h512n : (2 ^ n : Int) * 512 = (H : Int) := by
    have hH_def : H = 2 ^ (n + 9) := rfl
    rw [hH_def, Nat.pow_add, Int.natCast_mul, Int.natCast_pow]; rfl
  have hD2 : (D : Int) = 2 * (H : Int) := by
    have hD_def : D = 2 ^ (n + 10) := rfl
    have hH_def : H = 2 ^ (n + 9) := rfl
    rw [hD_def, hH_def, show n + 10 = (n + 9) + 1 from rfl, Nat.pow_succ, Int.natCast_mul]; omega
  have h2n_pos : (0 : Int) < (2 ^ n : Int) := by
    simpa [Int.natCast_pow] using Int.ofNat_lt.mpr (Nat.two_pow_pos n)
  have h2s_pos : (0 : Int) < (2 ^ s : Int) := by
    simpa [Int.natCast_pow] using Int.ofNat_lt.mpr (Nat.two_pow_pos s)
  have hX_div := Int.mul_ediv_add_emod X 1024
  have hr0 := Int.emod_nonneg X (by decide : (1024 : Int) ≠ 0)
  have hr1 := Int.emod_lt_of_pos X (by decide : (0 : Int) < 1024)
  have hX_qr : X = 1024 * Q + r := hX_div.symm
  have hq_eq : (X + 512) / 1024 = if r < 512 then Q else Q + 1 := by
    dsimp [Q, r]; split <;> omega
  have htie_iff : (X + 512) % 1024 = 0 ↔ r = 512 := by
    dsimp [r]; omega
  -- Key quantization gap: `0 ≤ rem * 2^s < 2^(n + s)` and when `rem > 0`, `s ≤ 9` so `2^s ∣ r`!
  have hrem_s0 : 0 ≤ rem * (2 ^ s : Int) := Int.mul_nonneg hrem0 (Int.le_of_lt h2s_pos)
  have hrem_s1 : rem * (2 ^ s : Int) < (2 ^ n : Int) * (2 ^ s : Int) :=
    Int.mul_lt_mul_of_pos_right hrem1 h2s_pos
  have hgap_lt : r < 512 → r * (2 ^ n : Int) + rem * (2 ^ s : Int) < (H : Int) := by
    intro hlt
    rcases hs_gap with hrz | hs9
    · rw [hrz, Int.zero_mul, Int.add_zero]
      have : r * (2 ^ n : Int) ≤ 511 * (2 ^ n : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2n_pos)
      omega
    · have h2s_dvd_1024 : (2 ^ s : Int) ∣ 1024 := by
        have hnat : 2 ^ s ∣ 2 ^ 10 := Nat.pow_dvd_pow 2 (by omega)
        rcases hnat with ⟨c, hc⟩
        refine ⟨(c : Int), ?_⟩
        have hc' := congrArg (fun k : Nat => (k : Int)) hc
        simpa [Int.natCast_mul, Int.natCast_pow] using hc'
      have h2s_dvd_r : (2 ^ s : Int) ∣ r := by
        have h1 : (2 ^ s : Int) ∣ X := ⟨sum, Int.mul_comm _ _⟩
        have h2 : (2 ^ s : Int) ∣ 1024 * Q := Int.dvd_mul_of_dvd_left h2s_dvd_1024
        have h3 : r = X - 1024 * Q := by omega
        rw [h3]; exact Int.dvd_sub h1 h2
      have h2s_dvd_512 : (2 ^ s : Int) ∣ 512 := by
        have hnat : 2 ^ s ∣ 2 ^ 9 := Nat.pow_dvd_pow 2 hs9
        rcases hnat with ⟨c, hc⟩
        refine ⟨(c : Int), ?_⟩
        have hc' := congrArg (fun k : Nat => (k : Int)) hc
        simpa [Int.natCast_mul, Int.natCast_pow] using hc'
      have h2s_dvd_diff : (2 ^ s : Int) ∣ (512 - r) := Int.dvd_sub h2s_dvd_512 h2s_dvd_r
      have hle_diff : (2 ^ s : Int) ≤ 512 - r := Int.le_of_dvd (by omega) h2s_dvd_diff
      have hmul : r * (2 ^ n : Int) ≤ (512 - (2 ^ s : Int)) * (2 ^ n : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2n_pos)
      rw [Int.sub_mul, Int.mul_comm (2 ^ s : Int) (2 ^ n : Int)] at hmul
      omega
  have hgap_gt : r > 512 →
      (H : Int) < r * (2 ^ n : Int) + rem * (2 ^ s : Int) ∧
      r * (2 ^ n : Int) + rem * (2 ^ s : Int) < (D : Int) := by
    intro hgt
    have hlo : (H : Int) < r * (2 ^ n : Int) + rem * (2 ^ s : Int) := by
      have : 513 * (2 ^ n : Int) ≤ r * (2 ^ n : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2n_pos)
      omega
    refine ⟨hlo, ?_⟩
    rcases hs_gap with hrz | hs9
    · rw [hrz, Int.zero_mul, Int.add_zero]
      have : r * (2 ^ n : Int) ≤ 1023 * (2 ^ n : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2n_pos)
      omega
    · have h2s_dvd_1024 : (2 ^ s : Int) ∣ 1024 := by
        have hnat : 2 ^ s ∣ 2 ^ 10 := Nat.pow_dvd_pow 2 (by omega)
        rcases hnat with ⟨c, hc⟩
        refine ⟨(c : Int), ?_⟩
        have hc' := congrArg (fun k : Nat => (k : Int)) hc
        simpa [Int.natCast_mul, Int.natCast_pow] using hc'
      have h2s_dvd_r : (2 ^ s : Int) ∣ r := by
        have h1 : (2 ^ s : Int) ∣ X := ⟨sum, Int.mul_comm _ _⟩
        have h2 : (2 ^ s : Int) ∣ 1024 * Q := Int.dvd_mul_of_dvd_left h2s_dvd_1024
        have h3 : r = X - 1024 * Q := by omega
        rw [h3]; exact Int.dvd_sub h1 h2
      have h2s_dvd_diff : (2 ^ s : Int) ∣ (1024 - r) := Int.dvd_sub h2s_dvd_1024 h2s_dvd_r
      have hle_diff : (2 ^ s : Int) ≤ 1024 - r := Int.le_of_dvd (by omega) h2s_dvd_diff
      have hmul : r * (2 ^ n : Int) ≤ (1024 - (2 ^ s : Int)) * (2 ^ n : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2n_pos)
      rw [Int.sub_mul, Int.mul_comm (2 ^ s : Int) (2 ^ n : Int)] at hmul
      omega
  have hrem_lt_H : rem > 0 → rem * (2 ^ s : Int) < (H : Int) := by
    intro hpos
    rcases hs_gap with hrz | hs9
    · omega
    · have h2s_le : (2 ^ s : Int) ≤ 512 := int_two_pow_le hs9
      have : (2 ^ n : Int) * (2 ^ s : Int) ≤ (2 ^ n : Int) * 512 :=
        Int.mul_le_mul_of_nonneg_left h2s_le (Int.le_of_lt h2n_pos)
      omega
  have hPs_eq : P * (2 ^ s : Int) = Q * (D : Int) + (r * (2 ^ n : Int) + rem * (2 ^ s : Int)) := by
    have hmul : P * (2 ^ s : Int) = X * (2 ^ n : Int) + rem * (2 ^ s : Int) := by
      rw [hP_eq, Int.add_mul]
      have : (sum * (2 ^ n : Int)) * (2 ^ s : Int) = X * (2 ^ n : Int) := by dsimp [X]; grind
      rw [this]
    have h1024q : (1024 * Q) * (2 ^ n : Int) = Q * (D : Int) := by
      rw [Int.mul_comm 1024 Q, Int.mul_assoc, Int.mul_comm 1024, h1024n]
    rw [hmul, hX_qr, Int.add_mul, h1024q]; grind
  have hge0 : 0 ≤ r * (2 ^ n : Int) := Int.mul_nonneg hr0 (Int.le_of_lt h2n_pos)
  dsimp only at hrm_eq
  rcases hsign with ⟨hP_p, hrm_p⟩ | ⟨hP_n, hrm_n⟩
  · have hPs_pos : 0 < P * (2 ^ s : Int) := Int.mul_pos hP_p h2s_pos
    have hP_nat : ((P * (2 ^ s : Int)).natAbs : Int) = P * (2 ^ s : Int) := by omega
    have hS_eq : (S : Int) = rm / 256 := by dsimp [S]; omega
    rw [hP_nat, hPs_eq, hS_eq]
    by_cases hlt512 : r < 512
    · have hnt : ¬((X + 512) % 1024 = 0 ∧ rem = 0) := by rw [htie_iff]; omega
      rw [ite_eq_right hnt, hq_eq, ite_eq_left hlt512] at hrm_eq
      have hrm_val : rm / 256 = Q := by rw [hrm_eq]; omega
      rw [hrm_val]
      have hdiff : Q * (D : Int) + (r * (2 ^ n : Int) + rem * (2 ^ s : Int)) - Q * (D : Int) =
          r * (2 ^ n : Int) + rem * (2 ^ s : Int) := by grind
      rw [hdiff]; left; have := hgap_lt hlt512; omega
    · by_cases hgt512 : r > 512 ∨ (r = 512 ∧ rem > 0)
      · have hnt : ¬((X + 512) % 1024 = 0 ∧ rem = 0) := by rw [htie_iff]; omega
        rw [ite_eq_right hnt, hq_eq, ite_eq_right hlt512] at hrm_eq
        have hrm_val : rm / 256 = Q + 1 := by rw [hrm_eq]; omega
        rw [hrm_val]
        have hdiff : Q * (D : Int) + (r * (2 ^ n : Int) + rem * (2 ^ s : Int)) - (Q + 1) * (D : Int) =
            (r * (2 ^ n : Int) + rem * (2 ^ s : Int)) - (D : Int) := by grind
        rw [hdiff]; left
        rcases hgt512 with hgt | ⟨hr512, hremp⟩
        · have := hgap_gt hgt; omega
        · have := hrem_lt_H hremp
          have h512e : r * (2 ^ n : Int) = (H : Int) := by rw [hr512, Int.mul_comm, h512n]
          have hrem_sp : 0 < rem * (2 ^ s : Int) := Int.mul_pos hremp h2s_pos
          omega
      · have hr512 : r = 512 := by omega
        have hremz : rem = 0 := by omega
        have htie' : (X + 512) % 1024 = 0 ∧ rem = 0 := ⟨htie_iff.mpr hr512, hremz⟩
        rw [ite_eq_left htie', hq_eq, ite_eq_right hlt512] at hrm_eq
        right
        by_cases hev : (Q + 1) % 2 = 0
        · rw [ite_eq_left hev] at hrm_eq
          have hrm_val : rm / 256 = Q + 1 := by rw [hrm_eq]; omega
          rw [hrm_val]
          refine ⟨Or.inl ?_, ?_⟩
          · rw [hr512, hremz, Int.zero_mul, Int.add_zero, Int.mul_comm 512, h512n]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega
        · rw [ite_eq_right hev] at hrm_eq
          have hrm_val : rm / 256 = Q := by rw [hrm_eq]; omega
          rw [hrm_val]
          refine ⟨Or.inr ?_, ?_⟩
          · rw [hr512, hremz, Int.zero_mul, Int.add_zero, Int.mul_comm 512, h512n]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega
  · have hPs_neg : P * (2 ^ s : Int) < 0 := Int.mul_neg_of_neg_of_pos hP_n h2s_pos
    have hP_nat : ((P * (2 ^ s : Int)).natAbs : Int) = -(P * (2 ^ s : Int)) := by omega
    have hrm_mod : rm % 256 = 0 := by
      split at hrm_eq
      · split at hrm_eq <;> omega
      · omega
    have hS_eq : (S : Int) = -(rm / 256) := by dsimp [S]; omega
    rw [hP_nat, hPs_eq, hS_eq]
    by_cases hlt512 : r < 512
    · have hnt : ¬((X + 512) % 1024 = 0 ∧ rem = 0) := by rw [htie_iff]; omega
      rw [ite_eq_right hnt, hq_eq, ite_eq_left hlt512] at hrm_eq
      have hrm_val : rm / 256 = Q := by rw [hrm_eq]; omega
      rw [hrm_val]
      have hdiff : -(Q * (D : Int) + (r * (2 ^ n : Int) + rem * (2 ^ s : Int))) - (-Q) * (D : Int) =
          -(r * (2 ^ n : Int) + rem * (2 ^ s : Int)) := by grind
      rw [hdiff]; left; have := hgap_lt hlt512; omega
    · by_cases hgt512 : r > 512 ∨ (r = 512 ∧ rem > 0)
      · have hnt : ¬((X + 512) % 1024 = 0 ∧ rem = 0) := by rw [htie_iff]; omega
        rw [ite_eq_right hnt, hq_eq, ite_eq_right hlt512] at hrm_eq
        have hrm_val : rm / 256 = Q + 1 := by rw [hrm_eq]; omega
        rw [hrm_val]
        have hdiff : -(Q * (D : Int) + (r * (2 ^ n : Int) + rem * (2 ^ s : Int))) - (-(Q + 1)) * (D : Int) =
            (D : Int) - (r * (2 ^ n : Int) + rem * (2 ^ s : Int)) := by grind
        rw [hdiff]; left
        rcases hgt512 with hgt | ⟨hr512, hremp⟩
        · have := hgap_gt hgt; omega
        · have := hrem_lt_H hremp
          have h512e : r * (2 ^ n : Int) = (H : Int) := by rw [hr512, Int.mul_comm, h512n]
          have hrem_sp : 0 < rem * (2 ^ s : Int) := Int.mul_pos hremp h2s_pos
          omega
      · have hr512 : r = 512 := by omega
        have hremz : rem = 0 := by omega
        have htie' : (X + 512) % 1024 = 0 ∧ rem = 0 := ⟨htie_iff.mpr hr512, hremz⟩
        rw [ite_eq_left htie', hq_eq, ite_eq_right hlt512] at hrm_eq
        right
        by_cases hev : (Q + 1) % 2 = 0
        · rw [ite_eq_left hev] at hrm_eq
          have hrm_val : rm / 256 = Q + 1 := by rw [hrm_eq]; omega
          rw [hrm_val]
          refine ⟨Or.inr ?_, ?_⟩
          · rw [hr512, hremz, Int.zero_mul, Int.add_zero, Int.mul_comm 512, h512n]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega
        · rw [ite_eq_right hev] at hrm_eq
          have hrm_val : rm / 256 = Q := by rw [hrm_eq]; omega
          rw [hrm_val]
          refine ⟨Or.inl ?_, ?_⟩
          · rw [hr512, hremz, Int.zero_mul, Int.add_zero, Int.mul_comm 512, h512n]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega

/-! ## Normalization helpers for `¬deep` and `deep` -/

private theorem norm_nondeep_bounds (sum : BitVec 64)
    (hsum_lo : -(2 ^ 62 : Int) ≤ sum.toInt) (hsum_hi : sum.toInt ≤ (2 ^ 62 : Int))
    (h0 : hi32 sum ≠ 0#32) (hm1 : hi32 sum ≠ -1#32) :
    let hi := hi32 sum
    let s := ufp64NormShift hi
    s ≤ 30 ∧
    (hi.toInt > 0 ∧ sum.toInt > 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∧
      (s = 0 → sum.toInt = (2 ^ 62 : Int)) ∨
     hi.toInt < 0 ∧ sum.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int) ∧ 1 ≤ s) := by
  intro hi s
  have hspec := ptxBfindShiftAmtS32_spec hi h0 hm1
  let k := (ptxBfindShiftAmtS32 hi).toNat
  have hk_lo : 1 ≤ k := hspec.1
  have hk_hi : k ≤ 31 := hspec.2.1
  have hs_eq : s = k - 1 := by
    dsimp [s, ufp64NormShift, k]
    have hlt := (ptxBfindShiftAmtS32 hi).isLt
    omega
  have hhi_i : hi.toInt = sum.toInt / 2 ^ 32 := hi32_toInt sum
  have hhi_nz : hi.toInt ≠ 0 := by
    intro h; apply h0; exact BitVec.eq_of_toInt_eq (by rw [h]; decide)
  have hhi_nm1 : hi.toInt ≠ -1 := by
    intro h; apply hm1; exact BitVec.eq_of_toInt_eq (by rw [h]; decide)
  have hsplit : sum.toInt = hi.toInt * 2 ^ 32 + (lo32 sum).toNat := by
    have := makeI64_toInt (lo32 sum) (hi32 sum); rwa [makeI64_split] at this
  have hlo_lt : (lo32 sum).toNat < 2 ^ 32 := (lo32 sum).isLt
  have h2s_pos : (0 : Int) < (2 ^ s : Int) := int_two_pow_pos s
  have hpow_lo : (2 ^ (31 - k) : Int) * 2 ^ 32 * (2 ^ s : Int) = (2 ^ 62 : Int) := by
    rw [← Int.pow_add, ← Int.pow_add]
    have : 31 - k + 32 + s = 62 := by omega
    rw [this]
  have hpow_hi : (2 ^ (32 - k) : Int) * 2 ^ 32 * (2 ^ s : Int) = (2 ^ 63 : Int) := by
    rw [← Int.pow_add, ← Int.pow_add]
    have : 32 - k + 32 + s = 63 := by omega
    rw [this]
  refine ⟨by omega, ?_⟩
  by_cases hpos : hi.toInt > 0
  · left
    have hb : (2 ^ (31 - k) : Int) ≤ hi.toInt ∧ hi.toInt < (2 ^ (32 - k) : Int) := hspec.2.2.1 hpos
    have h1 := Int.mul_le_mul_of_nonneg_right hb.1 (by omega : (0 : Int) ≤ 2 ^ 32)
    have h2 := Int.mul_le_mul_of_nonneg_right (show hi.toInt + 1 ≤ (2 ^ (32 - k) : Int) by omega) (by omega : (0 : Int) ≤ 2 ^ 32)
    have hsum_lo' : (2 ^ (31 - k) : Int) * 2 ^ 32 ≤ sum.toInt := by omega
    have hsum_hi' : sum.toInt < (2 ^ (32 - k) : Int) * 2 ^ 32 := by
      rw [Int.add_mul, Int.one_mul] at h2; omega
    have hmul_lo := Int.mul_le_mul_of_nonneg_right hsum_lo' (Int.le_of_lt h2s_pos)
    have hmul_hi := Int.mul_lt_mul_of_pos_right hsum_hi' h2s_pos
    rw [hpow_lo] at hmul_lo
    rw [hpow_hi] at hmul_hi
    refine ⟨hpos, by omega, hmul_lo, hmul_hi, ?_⟩
    intro hs0
    have hk1 : k = 1 := by omega
    rw [hk1] at hsum_lo'
    have h262 : (2 ^ (31 - 1) : Int) * 2 ^ 32 = (2 ^ 62 : Int) := by decide
    omega
  · right
    have hneg : hi.toInt < 0 := by omega
    have hb : -((2 ^ (32 - k) : Int)) ≤ hi.toInt ∧ hi.toInt < -((2 ^ (31 - k) : Int)) := hspec.2.2.2 hneg
    have h1 := Int.mul_le_mul_of_nonneg_right hb.1 (by omega : (0 : Int) ≤ 2 ^ 32)
    have h2 := Int.mul_le_mul_of_nonneg_right (show hi.toInt + 1 ≤ -((2 ^ (31 - k) : Int)) by omega) (by omega : (0 : Int) ≤ 2 ^ 32)
    rw [Int.neg_mul] at h1 h2
    have hsum_lo' : -((2 ^ (32 - k) : Int) * 2 ^ 32) ≤ sum.toInt := by omega
    have hsum_hi' : sum.toInt < -((2 ^ (31 - k) : Int) * 2 ^ 32) := by
      rw [Int.add_mul, Int.one_mul] at h2; omega
    have hmul_lo := Int.mul_le_mul_of_nonneg_right hsum_lo' (Int.le_of_lt h2s_pos)
    have hmul_hi := Int.mul_lt_mul_of_pos_right hsum_hi' h2s_pos
    rw [Int.neg_mul, hpow_hi] at hmul_lo
    rw [Int.neg_mul, hpow_lo] at hmul_hi
    have hs_ge1 : 1 ≤ s := by
      by_cases hs0 : s = 0
      · exfalso
        have hk1 : k = 1 := by omega
        rw [hk1] at hsum_hi'
        have h262 : (2 ^ (31 - 1) : Int) * 2 ^ 32 = (2 ^ 62 : Int) := by decide
        omega
      · omega
    exact ⟨hneg, by omega, hmul_lo, hmul_hi, hs_ge1⟩

private theorem norm_deep_bounds (sum : BitVec 64)
    (hdeep : -(2 ^ 32 : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ 32 : Int))
    (h128 : 128 ∣ sum.toInt.natAbs) (hnz : sum.toInt ≠ 0) :
    let half : BitVec 32 := lo32 (ptxShrS64 sum 1)
    let amt := ptxBfindShiftAmtS32 half
    let s : Nat := ((BitVec.ofNat 32 (min amt.toNat 32)) + 30#32).toNat
    31 ≤ s ∧ s ≤ 56 ∧
    ((hi32 sum).toInt ≥ 0 ∧ sum.toInt > 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∨
     (hi32 sum).toInt < 0 ∧ sum.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int)) := by
  intro half amt s
  have hsar1 : (ptxShrS64 sum 1).toInt = sum.toInt / 2 := by
    rw [ptxShrS64_toInt]; rfl
  have hhalf_i : half.toInt = sum.toInt / 2 := by
    dsimp [half]
    have h1 := lo32_toNat (ptxShrS64 sum 1)
    have hc := BitVec.toInt_eq_toNat_cond (lo32 (ptxShrS64 sum 1))
    have hl := (lo32 (ptxShrS64 sum 1)).isLt
    rw [hsar1] at h1
    split at hc <;> omega
  have h2dvd : 2 ∣ sum.toInt.natAbs := Nat.dvd_trans (by decide : 2 ∣ 128) h128
  have hge128 : 128 ≤ sum.toInt.natAbs := Nat.le_of_dvd (by omega) h128
  have hhalf_0 : half ≠ 0#32 := by
    intro h; have := congrArg BitVec.toInt h
    have h0 : (0#32).toInt = 0 := by decide
    rw [hhalf_i, h0] at this; omega
  have hhalf_m1 : half ≠ -1#32 := by
    intro h; have := congrArg BitVec.toInt h
    have hm1 : (-1#32).toInt = -1 := by decide
    rw [hhalf_i, hm1] at this; omega
  have hspec := ptxBfindShiftAmtS32_spec half hhalf_0 hhalf_m1
  let k := amt.toNat
  have hk_lo : 1 ≤ k := hspec.1
  have hk_hi : k ≤ 31 := hspec.2.1
  have hs_eq : s = k + 30 := by
    dsimp [s, k]
    rw [Nat.min_eq_left (by omega), BitVec.toNat_ofNat]
    omega
  have hk_le26 : k ≤ 26 := by
    by_cases hp : half.toInt > 0
    · have hb : (2 ^ (31 - k) : Int) ≤ half.toInt ∧ half.toInt < (2 ^ (32 - k) : Int) := hspec.2.2.1 hp
      have hge64 : (64 : Int) ≤ half.toInt := by omega
      by_cases hgt : k ≥ 27
      · exfalso
        have hpow : (2 ^ (32 - k) : Int) ≤ (2 ^ 5 : Int) := int_two_pow_le (by omega)
        omega
      · omega
    · have hb : -((2 ^ (32 - k) : Int)) ≤ half.toInt ∧ half.toInt < -((2 ^ (31 - k) : Int)) := hspec.2.2.2 (by omega)
      have hle64 : half.toInt ≤ -64 := by omega
      by_cases hgt : k ≥ 27
      · exfalso
        have hpow : (2 ^ (32 - k) : Int) ≤ (2 ^ 5 : Int) := int_two_pow_le (by omega)
        omega
      · omega
  have h2s_pos : (0 : Int) < (2 ^ s : Int) := int_two_pow_pos s
  have hpow_lo : (2 ^ (31 - k) : Int) * 2 * (2 ^ s : Int) = (2 ^ 62 : Int) := by
    have h2 : (2 ^ (31 - k) : Int) * 2 = (2 ^ (31 - k + 1) : Int) := by rw [Int.pow_succ]
    rw [h2, ← Int.pow_add, show 31 - k + 1 + s = 62 by omega]
  have hpow_hi : (2 ^ (32 - k) : Int) * 2 * (2 ^ s : Int) = (2 ^ 63 : Int) := by
    have h2 : (2 ^ (32 - k) : Int) * 2 = (2 ^ (32 - k + 1) : Int) := by rw [Int.pow_succ]
    rw [h2, ← Int.pow_add, show 32 - k + 1 + s = 63 by omega]
  have hhi_i : (hi32 sum).toInt = sum.toInt / 2 ^ 32 := hi32_toInt sum
  refine ⟨by omega, by omega, ?_⟩
  by_cases hpos : sum.toInt > 0
  · left
    have hhp : half.toInt > 0 := by omega
    have hb : (2 ^ (31 - k) : Int) ≤ half.toInt ∧ half.toInt < (2 ^ (32 - k) : Int) := hspec.2.2.1 hhp
    have h1 := Int.mul_le_mul_of_nonneg_right hb.1 (by omega : (0 : Int) ≤ 2)
    have h2 := Int.mul_lt_mul_of_pos_right hb.2 (by omega : (0 : Int) < 2)
    have hsum_lo' : (2 ^ (31 - k) : Int) * 2 ≤ sum.toInt := by omega
    have hsum_hi' : sum.toInt < (2 ^ (32 - k) : Int) * 2 := by omega
    have hmul_lo := Int.mul_le_mul_of_nonneg_right hsum_lo' (Int.le_of_lt h2s_pos)
    have hmul_hi := Int.mul_lt_mul_of_pos_right hsum_hi' h2s_pos
    rw [hpow_lo] at hmul_lo; rw [hpow_hi] at hmul_hi
    exact ⟨by omega, hpos, hmul_lo, hmul_hi⟩
  · right
    have hhn : half.toInt < 0 := by omega
    have hb : -((2 ^ (32 - k) : Int)) ≤ half.toInt ∧ half.toInt < -((2 ^ (31 - k) : Int)) := hspec.2.2.2 hhn
    have h1 := Int.mul_le_mul_of_nonneg_right hb.1 (by omega : (0 : Int) ≤ 2)
    have h2 := Int.mul_lt_mul_of_pos_right hb.2 (by omega : (0 : Int) < 2)
    rw [Int.neg_mul] at h1 h2
    have hsum_lo' : -((2 ^ (32 - k) : Int) * 2) ≤ sum.toInt := by omega
    have hsum_hi' : sum.toInt < -((2 ^ (31 - k) : Int) * 2) := by omega
    have hmul_lo := Int.mul_le_mul_of_nonneg_right hsum_lo' (Int.le_of_lt h2s_pos)
    have hmul_hi := Int.mul_lt_mul_of_pos_right hsum_hi' h2s_pos
    rw [Int.neg_mul, hpow_hi] at hmul_lo; rw [Int.neg_mul, hpow_lo] at hmul_hi
    exact ⟨by omega, by omega, hmul_lo, hmul_hi⟩

/-! ## IEEEFloat `Spec.add` and `Spec.sub` simplification helpers -/

/-- For any finite nonzero binary64 bit pattern `x`, `roundBits` on its exact rational value
returns `x` itself (handling both positive and negative signs). -/
theorem roundBits_exact_bits (x : Bits Format.binary64)
    (hfin : x.isFinite = true) (_hnz : x.isZero = false) :
    (IEEEFloat.roundBits Format.binary64 .nearestEven (decode (f := Format.binary64) x).rat).1 = x := by
  have hdec_valid := decode_valid (f := Format.binary64) x
  cases hdx : decode (f := Format.binary64) x with
  | nan _ _ => unfold Bits.isFinite at hfin; rw [hdx] at hfin; cases hfin
  | inf _ => unfold Bits.isFinite at hfin; rw [hdx] at hfin; cases hfin
  | finite s be m =>
    rw [hdx] at hdec_valid
    have hbe : be < Format.binary64.maxBExp := hdec_valid.1
    have hm : m < 2 ^ Format.binary64.fracBits := hdec_valid.2
    have hpos_rat : (Value.finite false be m : Value Format.binary64).rat =
        ((Value.finite false be m : Value Format.binary64).sig : Rat) *
        (2 : Rat) ^ (Value.finite false be m : Value Format.binary64).qexp := by
      unfold Value.rat Value.toRat? Value.signRat; simp
    have hpos_ex := RoundInterval.roundBits_exact Format.binary64_wf hbe hm
    rw [← hpos_rat] at hpos_ex
    cases s
    · rw [hpos_ex, ← hdx, encode_decode]
    · have hneg_rat : (Value.finite true be m : Value Format.binary64).rat =
          -(Value.finite false be m : Value Format.binary64).rat := by
        unfold Value.rat Value.toRat? Value.signRat Value.sig Value.qexp; simp; grind
      have hpos_nz : (Value.finite false be m : Value Format.binary64).rat ≠ 0 := by
        rw [hpos_rat]
        have hnz' : ¬(be = 0 ∧ m = 0) := by
          unfold Bits.isZero Value.isZero Value.cls at _hnz; rw [hdx] at _hnz
          intro h; rcases h with ⟨rfl, rfl⟩; simp at _hnz
        have hsig_pos : 0 < (Value.finite false be m : Value Format.binary64).sig := by
          unfold Value.sig
          by_cases hbe0 : be = 0
          · simp only [hbe0, ↓reduceIte]; omega
          · simp only [hbe0, ↓reduceIte]; exact Nat.add_pos_left (Nat.two_pow_pos _) _
        have h1 : (((Value.finite false be m : Value Format.binary64).sig : Rat)) ≠ 0 :=
          Rat.ne_of_gt (Rat.natCast_pos.mpr hsig_pos)
        have h2 := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2)
          (Value.finite false be m : Value Format.binary64).qexp)
        grind
      rw [hneg_rat, RoundInterval.roundBits_ne_neg Format.binary64_wf hpos_nz, hpos_ex]
      have hv_pos : (Value.finite false be m : Value Format.binary64).Valid := ⟨hbe, hm⟩
      have henc := RoundInterval.encode_negate (f := Format.binary64) hv_pos
      have hneg_val : (Value.finite false be m : Value Format.binary64).negate =
          Value.finite true be m := rfl
      rw [hneg_val] at henc
      rw [← henc, ← hdx, encode_decode]

private theorem spec_add_finite {P : Policy} (hP : StdPolicy P) {x y : Bits Format.binary64}
    (hx_fin : x.isFinite = true) (hy_fin : y.isFinite = true) :
    (Spec.add P Format.binary64 .nearestEven x y).1 =
    let q := (decode x).rat + (decode y).rat
    let zs := Spec.sumZeroSign Format.binary64 .nearestEven (decode x) (decode y)
    if q = 0 then Spec.zero Format.binary64 zs
    else (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 := by
  have hx_nn : x.isNaN = false := Spec.isNaN_of_isFinite hx_fin
  have hy_nn : y.isNaN = false := Spec.isNaN_of_isFinite hy_fin
  unfold Spec.add Policy.unpack2
  rw [hP.no_flush_in]; dsimp only
  rw [hP.nan_lawful.nan2_none x y hx_nn hy_nn]; dsimp only
  unfold Bits.isFinite at hx_fin hy_fin
  cases hdx : decode x <;> cases hdy : decode y <;> simp_all [Value.isFinite]
  exact stdPolicy_finite_fst hP _ _

/-- Zero-mantissa helper for `ufp64ToDouble` when `exp = .negInf`. -/
private theorem ufp64ToDouble_zero_props {u : Ufp64} (hv : u.Valid) (he : u.exp = .negInf) :
    Bits.isFinite (f := Format.binary64) (ufp64ToDouble u) = true ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)) = .finite u.m.msb 0 0 ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat = 0 := by
  have hz := ufp64ToDouble_negInf hv he
  have hzv : (Value.finite u.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
  have hdec : decode (f := Format.binary64) (ufp64ToDouble u) = .finite u.m.msb 0 0 := by
    rw [hz]; unfold Spec.zero Value.zero; exact decode_encode (f := Format.binary64) hzv
  refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, hdec, ?_⟩
  unfold Value.rat Value.toRat?; rw [hdec]; simp [Value.sig]

/-- Adding a finite valid `u` (`-1022 < eu < 1022`) to `±0.0` (where `aligned ∈ {0, -1}`)
produces `r` with `r.Valid` and `ufp64ToDouble r = ufp64ToDouble u` (and never triggers a tie)! -/
private theorem add_finite_plus_zero_core (u : Ufp64) (eu : Int) (hu : u.Valid)
    (heu : u.exp = .finite eu) (he_lo : -1022 < eu) (he_hi : eu < 1022)
    (aligned : BitVec 64) (haligned : aligned = 0#64 ∨ aligned = -1#64) (clearTie : Bool) :
    let sum := u.m + aligned
    let hi := hi32 sum
    let s := ufp64NormShift hi
    let r : Ufp64 := ⟨ufp64AddRoundMant sum hi s clearTie, .finite (eu + (2 - (s : Int)))⟩
    hi ≠ 0#32 ∧ hi ≠ -1#32 ∧
    ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = false ∧
    r.Valid ∧
    ufp64ToDouble r = ufp64ToDouble u := by
  intro sum hi s r
  have hu' := hu
  unfold Ufp64.Valid at hu; rw [heu] at hu
  rcases hu with ⟨hlo, hhi, hlow, _, _, _, _⟩
  have h256 : 256 ∣ u.m.toInt.natAbs := (ufp64_low8_zero_iff u.m).mp hlow
  have hal_i : aligned.toInt = 0 ∨ aligned.toInt = -1 := by
    rcases haligned with rfl | rfl
    · left; decide
    · right; decide
  have hsum_i : sum.toInt = u.m.toInt + aligned.toInt :=
    bv64_add_toInt (by rcases hal_i with h | h <;> omega) (by rcases hal_i with h | h <;> omega)
  have hsum_b : -(2 ^ 62 : Int) ≤ sum.toInt ∧ sum.toInt ≤ (2 ^ 62 : Int) := by
    rcases hal_i with h | h <;> omega
  have hnd : hi ≠ 0#32 ∧ hi ≠ -1#32 := by
    have hiff := hi32_zero_or_neg1_iff sum
    constructor <;> intro h <;> have := hiff.mp (by first | exact Or.inl h | exact Or.inr h) <;>
      rcases hal_i with ha | ha <;> omega
  have hnorm := norm_nondeep_bounds sum hsum_b.1 hsum_b.2 hnd.1 hnd.2
  have hs_le30 : s ≤ 30 := hnorm.1
  have hs_b : 1 ≤ s ∧ s ≤ 3 := by
    rcases hnorm.2 with ⟨_, _, hx_lo, hx_hi, hs0⟩ | ⟨_, _, hx_lo, hx_hi, hs1⟩
    · have hs_ge1 : 1 ≤ s := by
        by_cases h0 : s = 0
        · exfalso; have := hs0 h0; rcases hal_i with ha | ha <;> omega
        · omega
      have hs_le3 : s ≤ 3 := by
        by_cases h4 : s ≥ 4
        · exfalso
          have hpow : (16 : Int) ≤ (2 ^ s : Int) := int_two_pow_le h4
          have h1 : (2 ^ 60 - 1 : Int) * 16 ≤ sum.toInt * (2 ^ s : Int) := by
            have hge : (2 ^ 60 - 1 : Int) ≤ sum.toInt := by rcases hal_i with ha | ha <;> omega
            calc (2 ^ 60 - 1 : Int) * 16 ≤ sum.toInt * 16 := Int.mul_le_mul_of_nonneg_right hge (by decide)
              _ ≤ sum.toInt * (2 ^ s : Int) := Int.mul_le_mul_of_nonneg_left hpow (by omega)
          have hx_hi' : sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int) := hx_hi
          omega
        · omega
      exact ⟨hs_ge1, hs_le3⟩
    · have hs_le3 : s ≤ 3 := by
        by_cases h4 : s ≥ 4
        · exfalso
          have hpow : (16 : Int) ≤ (2 ^ s : Int) := int_two_pow_le h4
          have h1 : sum.toInt * (2 ^ s : Int) ≤ -(2 ^ 60 : Int) * 16 := by
            have hle : sum.toInt ≤ -(2 ^ 60 : Int) := by rcases hal_i with ha | ha <;> omega
            calc sum.toInt * (2 ^ s : Int) ≤ (-(2 ^ 60 : Int)) * (2 ^ s : Int) :=
                  Int.mul_le_mul_of_nonneg_right hle (by omega)
              _ ≤ (-(2 ^ 60 : Int)) * 16 := Int.mul_le_mul_of_nonpos_left (by omega) hpow
          have hx_lo' : -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) := hx_lo
          omega
        · omega
      exact ⟨hs1, hs_le3⟩
  have h1024_dvd : 1024 ∣ (u.m.toInt * (2 ^ s : Int)) := by
    by_cases hs1 : s = 1
    · rw [hs1]
      have hum61 : u.m.toInt = 2 ^ 61 ∨ u.m.toInt = -(2 ^ 61 : Int) := by
        rcases hnorm.2 with ⟨_, _, hx_lo, _, _⟩ | ⟨_, _, _, hx_hi, _⟩
        · have hx_lo' : (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) := hx_lo
          rw [hs1] at hx_lo'; left; rcases hal_i with ha | ha <;> omega
        · have hx_hi' : sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int) := hx_hi
          rw [hs1] at hx_hi'; right; rcases hal_i with ha | ha <;> omega
      rcases hum61 with h | h <;> rw [h]
      · exact ⟨2 ^ 52, by omega⟩
      · exact ⟨-(2 ^ 52 : Int), by omega⟩
    · have hs2 : 2 ≤ s := by omega
      have h4 : (4 : Int) ∣ (2 ^ s : Int) := by
        have := Nat.pow_dvd_pow 2 hs2
        rcases this with ⟨c, hc⟩
        exact ⟨(c : Int), by have := congrArg (fun k : Nat => (k : Int)) hc; simpa [Int.natCast_mul, Int.natCast_pow] using this⟩
      have h256i : (256 : Int) ∣ u.m.toInt := by
        rcases h256 with ⟨c, hc⟩
        by_cases hneg : u.m.toInt < 0
        · exact ⟨-(c : Int), by omega⟩
        · exact ⟨(c : Int), by omega⟩
      rcases h256i with ⟨c1, hc1⟩
      rcases h4 with ⟨c2, hc2⟩
      exact ⟨c1 * c2, by rw [hc1, hc2]; grind⟩
  have hX_eq : sum.toInt * (2 ^ s : Int) = u.m.toInt * (2 ^ s : Int) + aligned.toInt * (2 ^ s : Int) := by
    rw [hsum_i, Int.add_mul]
  have h2s_le8 : (2 ^ s : Int) ≤ 8 := int_two_pow_le hs_b.2
  have h2s_ge2 : (2 : Int) ≤ (2 ^ s : Int) := int_two_pow_le hs_b.1
  have hX_div : (sum.toInt * (2 ^ s : Int) + 512) / 1024 = (u.m.toInt * (2 ^ s : Int)) / 1024 := by
    rcases h1024_dvd with ⟨q, hq⟩
    rw [hX_eq, hq]
    have hq_div : (1024 * q) / 1024 = q := by omega
    rw [hq_div]
    have hoff : -8 ≤ aligned.toInt * (2 ^ s : Int) ∧ aligned.toInt * (2 ^ s : Int) ≤ 0 := by
      rcases hal_i with h | h <;> rw [h] <;> omega
    have hrew : 1024 * q + aligned.toInt * (2 ^ s : Int) + 512 =
        1024 * q + (aligned.toInt * (2 ^ s : Int) + 512) := by omega
    rw [hrew, Int.mul_add_ediv_left _ _ (by decide)]
    have : (aligned.toInt * (2 ^ s : Int) + 512) / 1024 = 0 := by omega
    omega
  have hX_ntie : (sum.toInt * (2 ^ s : Int) + 512) % 1024 ≠ 0 := by
    rcases h1024_dvd with ⟨q, hq⟩
    rw [hX_eq, hq]
    have hoff : -8 ≤ aligned.toInt * (2 ^ s : Int) ∧ aligned.toInt * (2 ^ s : Int) ≤ 0 := by
      rcases hal_i with h | h <;> rw [h] <;> omega
    omega
  have hsign_rm :
      (hi.toInt ≥ 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧ sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int)) ∨
      (hi.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧ sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int)) := by
    rcases hnorm.2 with ⟨h1, _, h2, h3, _⟩ | ⟨h1, _, h2, h3, _⟩
    · exact Or.inl ⟨Int.le_of_lt h1, h2, h3⟩
    · exact Or.inr ⟨h1, h2, h3⟩
  have hrm_spec := addRoundMant_spec sum hi s (by omega) hsign_rm
  have htie_false : ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = false := by
    cases h : ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32)
    · rfl
    · exact absurd (hrm_spec.1.mp h) hX_ntie
  have hrm_val : r.m.toInt = ((u.m.toInt * (2 ^ s : Int)) / 1024) * 256 := by
    dsimp [r]
    cases clearTie
    · rw [hrm_spec.2.1, hX_div]
    · rw [hrm_spec.2.2, ite_eq_right hX_ntie, hX_div]
  have hrm_exact : r.m.toInt * 4 = u.m.toInt * (2 ^ s : Int) := by
    rcases h1024_dvd with ⟨q, hq⟩
    rw [hrm_val, hq]; omega
  have hrb := round1024_bounds (by
    rcases hsign_rm with ⟨_, h1, h2⟩ | ⟨_, h1, h2⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2⟩)
  have hrm_abs : 2 ^ 60 ≤ r.m.toInt.natAbs ∧ r.m.toInt.natAbs ≤ 2 ^ 61 := by
    have heq0 : r.m.toInt = ((sum.toInt * (2 ^ s : Int) + 512) / 1024) * 256 := by
      rw [hrm_val, hX_div]
    rcases hsign_rm with ⟨_, h1, h2⟩ | ⟨_, h1, h2⟩
    · have h1' := hrb.1 (by omega); omega
    · have h2' := hrb.2 (by omega); omega
  have hrm_low : (r.m &&& 0xFF#64) = 0#64 :=
    (ufp64_low8_zero_iff r.m).mpr (dvd_256_of_mul hrm_val)
  have hr_valid : r.Valid := by
    unfold Ufp64.Valid; dsimp only [r]
    exact ⟨hrm_abs.1, hrm_abs.2, hrm_low, by omega, by omega, fun h => by omega, fun h => by omega⟩
  have hrat_eq : (decode (f := Format.binary64) (ufp64ToDouble r)).rat =
      (decode (f := Format.binary64) (ufp64ToDouble u)).rat := by
    rw [ufp64ToDouble_rat hr_valid rfl, ufp64ToDouble_rat hu' heu]
    have h4 : (r.m.toInt : Rat) * 4 = (u.m.toInt : Rat) * ((2 ^ s : Nat) : Rat) := by
      have := congrArg (fun z : Int => (z : Rat)) hrm_exact
      simpa [Rat.intCast_mul, Int.natCast_pow] using this
    have hpow : (2 : Rat) ^ (eu + (2 - (s : Int)) - 60) =
        (2 : Rat) ^ (eu - 60) * 4 / ((2 ^ s : Nat) : Rat) := by
      have hexp : eu + (2 - (s : Int)) - 60 = (eu - 60 + 2) - (s : Int) := by omega
      rw [hexp, RoundInterval.zpow_sub' (by decide), RoundInterval.zpow_add' (by decide),
          show (2 : Rat) ^ (2 : Int) = 4 by decide,
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    have h2s_ne : ((2 ^ s : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos s))
    rw [hpow]; grind
  have htoD_eq : ufp64ToDouble r = ufp64ToDouble u := by
    have hr_fin := ufp64ToDouble_finite_isFinite hr_valid rfl
    have hu_fin := ufp64ToDouble_finite_isFinite hu' heu
    have h1 := roundBits_exact_bits (ufp64ToDouble r) hr_fin.1 hr_fin.2.1
    have h2 := roundBits_exact_bits (ufp64ToDouble u) hu_fin.1 hu_fin.2.1
    rw [hrat_eq] at h1
    exact h1.symm.trans h2
  exact ⟨hnd.1, hnd.2, htie_false, hr_valid, htoD_eq⟩

/-! ## Core finite + finite theorem shared by `ufp64Add` and `ufp64AddCancelling` -/

private theorem int_two_pow_dvd_of_nat {k : Nat} {x : Int} (h : 2 ^ k ∣ x.natAbs) :
    (2 ^ k : Int) ∣ x := by
  rcases h with ⟨c, hc⟩
  have hpow : ((2 ^ k : Nat) : Int) = (2 ^ k : Int) := Int.natCast_pow 2 k
  have hc' : (x.natAbs : Int) = (2 ^ k : Int) * (c : Int) := by
    have := congrArg (fun n : Nat => (n : Int)) hc
    rw [Int.natCast_mul, hpow] at this
    exact this
  by_cases hneg : x < 0
  · exact ⟨-(c : Int), by have h1 : (x.natAbs : Int) = -x := Int.ofNat_natAbs_of_nonpos (Int.le_of_lt hneg); rw [Int.mul_neg]; omega⟩
  · exact ⟨(c : Int), by have h1 : (x.natAbs : Int) = x := Int.ofNat_natAbs_of_nonneg (Int.not_lt.mp hneg); omega⟩

private theorem rem_zero_of_le8 {smallM : BitVec 64} {n : Nat}
    (hlow : (smallM &&& 0xFF#64) = 0#64) (hle8 : n ≤ 8) :
    smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int) = 0 := by
  have h256 : 2 ^ 8 ∣ smallM.toInt.natAbs := (ufp64_low8_zero_iff smallM).mp hlow
  have hdvd : (2 ^ n : Int) ∣ smallM.toInt :=
    int_two_pow_dvd_of_nat (Nat.dvd_trans (Nat.pow_dvd_pow 2 hle8) h256)
  have hpos := int_two_pow_pos n
  rcases hdvd with ⟨c, hc⟩
  rw [hc, Int.mul_ediv_cancel_left _ (Int.ne_of_gt hpos)]
  grind

private theorem round1024_of_2_62 {x : Int} (hx : x = 2 ^ 62) :
    (x * (2 ^ 0 : Int) + 512) % 1024 ≠ 0 ∧
    ((x * (2 ^ 0 : Int) + 512) / 1024) * 256 = (2 ^ 60 : Int) := by
  subst hx; constructor <;> omega

private theorem int_div_le_pow60_of_ge1 {x : Int} {n : Nat}
    (hx : x ≤ 2 ^ 61) (hn : 1 ≤ n) : x / (2 ^ n : Int) ≤ 2 ^ 60 := by
  have h2n := int_two_pow_pos n
  have hpow2 : (2 : Int) ≤ (2 ^ n : Int) := int_two_pow_le hn
  exact Int.ediv_le_of_le_mul h2n (by
    have := Int.mul_le_mul_of_nonneg_left hpow2 (by omega : (0 : Int) ≤ 2 ^ 60); omega)

private theorem int_sar_ge3_bounds {x : Int} {n : Nat}
    (hx : x.natAbs ≤ 2 ^ 61) (hn : 3 ≤ n) :
    -(2 ^ 58 : Int) ≤ x / (2 ^ n : Int) ∧ x / (2 ^ n : Int) ≤ (2 ^ 58 : Int) := by
  have h2n := int_two_pow_pos n
  have h8 : (8 : Int) ≤ (2 ^ n : Int) := int_two_pow_le hn
  exact ⟨Int.le_ediv_of_mul_le h2n (by
           have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 58 : Int) ≤ 0) h8; omega),
         Int.ediv_le_of_le_mul h2n (by
           have := Int.mul_le_mul_of_nonneg_left h8 (by omega : (0 : Int) ≤ 2 ^ 58); omega)⟩

private theorem add_finite_core_valid (bigM smallM rm : BitVec 64) (eBig sumInt : Int)
    (hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hbig_low : (bigM &&& 0xFF#64) = 0#64)
    (hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61)
    (hsm_low : (smallM &&& 0xFF#64) = 0#64)
    (he_lo : -1022 < eBig) (he_hi : eBig < 1022)
    (n s : Nat) (hs_le56 : s ≤ 56)
    (hsum_i : sumInt = bigM.toInt + smallM.toInt / (2 ^ n : Int))
    (hnorm_sign :
      (sumInt > 0 ∧ (2 ^ 62 : Int) ≤ sumInt * (2 ^ s : Int) ∧
        sumInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∧ (s = 0 → sumInt = (2 ^ 62 : Int))) ∨
      (sumInt < 0 ∧ -(2 ^ 63 : Int) ≤ sumInt * (2 ^ s : Int) ∧
        sumInt * (2 ^ s : Int) < -(2 ^ 62 : Int) ∧ 1 ≤ s))
    (hrm_eq :
      let rem := smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int)
      let X := sumInt * (2 ^ s : Int)
      let q := (X + 512) / 1024
      if (X + 512) % 1024 = 0 ∧ rem = 0 then
        rm.toInt = (if q % 2 = 0 then q * 256 else q * 256 - 256)
      else rm.toInt = q * 256) :
    let rem := smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int)
    let r : Ufp64 := ⟨rm, .finite (eBig + (2 - (s : Int)))⟩
    r.Valid ∧
    (rem = 0 ∨ s ≤ 9) ∧
    (sumInt > 0 → (2 ^ 60 : Int) ≤ rm.toInt ∧ rm.toInt ≤ (2 ^ 61 : Int)) ∧
    (sumInt < 0 → -(2 ^ 61 : Int) ≤ rm.toInt ∧ rm.toInt ≤ -(2 ^ 60 : Int)) ∧
    (s = 0 → rm.toInt = (2 ^ 60 : Int) ∧ rem = 0 ∧ sumInt = (2 ^ 62 : Int)) ∧
    (4 ≤ s → rem = 0 ∧ rm.toInt = sumInt * (2 ^ (s - 2) : Int)) := by
  intro rem r
  have hbig_256 : 256 ∣ bigM.toInt.natAbs := (ufp64_low8_zero_iff bigM).mp hbig_low
  have hsm_256 : 256 ∣ smallM.toInt.natAbs := (ufp64_low8_zero_iff smallM).mp hsm_low
  have h2s_pos : (0 : Int) < (2 ^ s : Int) := int_two_pow_pos s
  have hn_lt8_rem : n < 8 → rem = 0 := fun hlt8 =>
    rem_zero_of_le8 hsm_low (Nat.le_of_lt hlt8)
  have hn_ge2_s : 2 ≤ n → s ≤ 4 ∧ (s = 4 → sumInt = -(2 ^ 59 : Int)) := by
    intro hge2
    have hal_small := sar_ge2_bounds smallM n hsm_hi hge2
    have hsum_big : (2 ^ 59 : Int) ≤ sumInt.natAbs := by omega
    refine ⟨?_, ?_⟩
    · by_cases h5 : s ≥ 5
      · exfalso
        have hpow32 : (32 : Int) ≤ (2 ^ s : Int) := int_two_pow_le h5
        rcases hnorm_sign with ⟨hpos, _, hx_hi, _⟩ | ⟨hneg, hx_lo, _, _⟩
        · have hge : (2 ^ 59 : Int) ≤ sumInt := by omega
          have h1 : (2 ^ 59 : Int) * 32 ≤ sumInt * (2 ^ s : Int) :=
            Int.mul_le_mul hge hpow32 (by decide) (by omega)
          omega
        · have hle : sumInt ≤ -(2 ^ 59 : Int) := by omega
          have h1 : sumInt * (2 ^ s : Int) ≤ (-(2 ^ 59 : Int)) * (2 ^ s : Int) :=
            Int.mul_le_mul_of_nonneg_right hle (Int.le_of_lt h2s_pos)
          have h2 : (-(2 ^ 59 : Int)) * (2 ^ s : Int) ≤ (-(2 ^ 59 : Int)) * 32 :=
            Int.mul_le_mul_of_nonpos_left (by omega) hpow32
          omega
      · omega
    · intro hs4
      rcases hnorm_sign with ⟨hpos, _, hx_hi, _⟩ | ⟨hneg, hx_lo, _, _⟩
      · exfalso; rw [hs4] at hx_hi; omega
      · rw [hs4] at hx_lo; omega
  have hs_gap : rem = 0 ∨ s ≤ 9 := by
    by_cases hn8 : n < 8
    · exact Or.inl (hn_lt8_rem hn8)
    · exact Or.inr (Nat.le_trans (hn_ge2_s (by omega)).1 (by decide))
  have hrb := round1024_bounds (by
    rcases hnorm_sign with ⟨_, h1, h2, _⟩ | ⟨_, h1, h2, _⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2⟩)
  have hrm_b_sign :
      (sumInt > 0 → (2 ^ 60 : Int) ≤ rm.toInt ∧ rm.toInt ≤ (2 ^ 61 : Int)) ∧
      (sumInt < 0 → -(2 ^ 61 : Int) ≤ rm.toInt ∧ rm.toInt ≤ -(2 ^ 60 : Int)) := by
    constructor <;> intro hsg
    · have hposX : sumInt * (2 ^ s : Int) > 0 := Int.mul_pos hsg h2s_pos
      have hb := hrb.1 hposX
      dsimp only at hrm_eq hb
      by_cases ht : (sumInt * (2 ^ s : Int) + 512) % 1024 = 0 ∧ rem = 0
      · rw [ite_eq_left ht] at hrm_eq; rw [hrm_eq]
        have h1 := hb.2.2; rw [ite_eq_left ht.1] at h1; exact h1
      · rw [ite_eq_right ht] at hrm_eq; rw [hrm_eq]; exact ⟨hb.1, hb.2.1⟩
    · have hnegX : sumInt * (2 ^ s : Int) < 0 := Int.mul_neg_of_neg_of_pos hsg h2s_pos
      have hb := hrb.2 hnegX
      dsimp only at hrm_eq hb
      by_cases ht : (sumInt * (2 ^ s : Int) + 512) % 1024 = 0 ∧ rem = 0
      · rw [ite_eq_left ht] at hrm_eq; rw [hrm_eq]
        have h1 := hb.2.2; rw [ite_eq_left ht.1] at h1; exact h1
      · rw [ite_eq_right ht] at hrm_eq; rw [hrm_eq]; exact ⟨hb.1, hb.2.1⟩
  have hrm_abs : 2 ^ 60 ≤ rm.toInt.natAbs ∧ rm.toInt.natAbs ≤ 2 ^ 61 := by
    rcases hnorm_sign with ⟨hpos, _, _, _⟩ | ⟨hneg, _, _, _⟩
    · have := hrm_b_sign.1 hpos; omega
    · have := hrm_b_sign.2 hneg; omega
  have hrm_256 : 256 ∣ rm.toInt.natAbs := by
    dsimp only at hrm_eq
    split at hrm_eq
    · split at hrm_eq
      · exact dvd_256_of_mul hrm_eq
      · exact dvd_256_of_mul_sub hrm_eq
    · exact dvd_256_of_mul hrm_eq
  have hrm_low : (rm &&& 0xFF#64) = 0#64 := (ufp64_low8_zero_iff rm).mpr hrm_256
  have hs0_exact : s = 0 → rm.toInt = (2 ^ 60 : Int) ∧ rem = 0 ∧ sumInt = (2 ^ 62 : Int) := by
    intro hs0
    rcases hnorm_sign with ⟨_, _, _, h62⟩ | ⟨_, _, _, hs1⟩
    · have hsum62 : sumInt = 2 ^ 62 := h62 hs0
      have hn0 : n = 0 := by
        by_cases h1 : n ≥ 1
        · exfalso
          have hle := int_div_le_pow60_of_ge1 (by omega : smallM.toInt ≤ 2 ^ 61) h1
          omega
        · omega
      have hrz : rem = 0 := hn_lt8_rem (by omega)
      have hrm60 : rm.toInt = 2 ^ 60 := by
        have h62' := round1024_of_2_62 hsum62
        dsimp only at hrm_eq
        rw [hs0] at hrm_eq
        have hnt : ¬((sumInt * (2 ^ 0 : Int) + 512) % 1024 = 0 ∧ rem = 0) :=
          fun h => h62'.1 h.1
        rw [ite_eq_right hnt] at hrm_eq
        exact hrm_eq.trans h62'.2
      exact ⟨hrm60, hrz, hsum62⟩
    · omega
  have hs_ge4_exact : 4 ≤ s →
      rem = 0 ∧ 128 ∣ sumInt.natAbs ∧ rm.toInt = sumInt * (2 ^ (s - 2) : Int) := by
    intro hs4
    have hn_le2_and_128 : n ≤ 2 ∧ 128 ∣ sumInt.natAbs := by
      by_cases hge2 : 2 ≤ n
      · have h4 := hn_ge2_s hge2
        have hs4eq : s = 4 := by omega
        have hsum59 : sumInt = -(2 ^ 59 : Int) := h4.2 hs4eq
        have hn2 : n = 2 := by
          by_cases h3 : 3 ≤ n
          · exfalso
            have := int_sar_ge3_bounds hsm_hi h3
            omega
          · omega
        exact ⟨by omega, by rw [hsum59]; exact ⟨2 ^ 52, by omega⟩⟩
      · have hbig_128 : (128 : Int) ∣ bigM.toInt :=
          int_two_pow_dvd_of_nat (Nat.dvd_trans (by decide : 2 ^ 7 ∣ 256) hbig_256)
        have hal_128 : (128 : Int) ∣ (smallM.toInt / (2 ^ n : Int)) := by
          rcases int_two_pow_dvd_of_nat (k := 8) hsm_256 with ⟨c, hc⟩
          by_cases hn0 : n = 0
          · rw [hn0, hc]; exact ⟨2 * c, by omega⟩
          · have hn1 : n = 1 := by omega
            rw [hn1, hc]; exact ⟨c, by omega⟩
        have hdvd_i : (128 : Int) ∣ sumInt := by rw [hsum_i]; exact Int.dvd_add hbig_128 hal_128
        rcases hdvd_i with ⟨c, hc⟩
        exact ⟨by omega, ⟨c.natAbs, by omega⟩⟩
    have hrz : rem = 0 := hn_lt8_rem (by omega)
    have h128_sum : 128 ∣ sumInt.natAbs := hn_le2_and_128.2
    have h1024_X : (1024 : Int) ∣ (sumInt * (2 ^ s : Int)) := by
      have h128_i : (128 : Int) ∣ sumInt := int_two_pow_dvd_of_nat (k := 7) h128_sum
      have h8 : (8 : Int) ∣ (2 ^ s : Int) := by
        have h1 : 2 ^ 3 ∣ (2 ^ s : Int).natAbs := by
          rw [Int.natAbs_pow]; exact Nat.pow_dvd_pow 2 (by omega)
        exact int_two_pow_dvd_of_nat h1
      rcases h128_i with ⟨c1, hc1⟩; rcases h8 with ⟨c2, hc2⟩
      exact ⟨c1 * c2, by rw [hc1, hc2]; grind⟩
    have hrm_ex : rm.toInt = sumInt * (2 ^ (s - 2) : Int) := by
      rcases h1024_X with ⟨q, hq⟩
      dsimp only at hrm_eq
      rw [hq] at hrm_eq
      have hnt : ¬((1024 * q + 512) % 1024 = 0 ∧ rem = 0) := fun h => by have := h.1; omega
      rw [ite_eq_right hnt] at hrm_eq
      have hdiv : (1024 * q + 512) / 1024 = q := by omega
      rw [hdiv] at hrm_eq
      have h4pow : (2 ^ s : Int) = (2 ^ (s - 2) : Int) * 4 := by
        have h4 : (4 : Int) = 2 ^ 2 := rfl
        rw [h4, ← Int.pow_add, show s - 2 + 2 = s by omega]
      rw [h4pow, ← Int.mul_assoc] at hq
      omega
    exact ⟨hrz, h128_sum, hrm_ex⟩
  have hr_valid : r.Valid := by
    unfold Ufp64.Valid; dsimp only [r]
    refine ⟨hrm_abs.1, hrm_abs.2, hrm_low, by omega, by omega, ?_, ?_⟩
    · intro h1023
      have hs0 : s = 0 := by omega
      have := (hs0_exact hs0).1; omega
    · intro hsub
      have hs4 : 4 ≤ s := by omega
      obtain ⟨_, h128_sum, hrm_ex⟩ := hs_ge4_exact hs4
      have hrm_abs_eq : rm.toInt.natAbs = sumInt.natAbs * 2 ^ (s - 2) := by
        rw [hrm_ex, Int.natAbs_mul]; simp [Int.natAbs_pow]
      have hdvd_s5 : 2 ^ (s + 5) ∣ rm.toInt.natAbs := by
        rw [hrm_abs_eq]
        have h2 : 2 ^ 7 * 2 ^ (s - 2) ∣ sumInt.natAbs * 2 ^ (s - 2) := Nat.mul_dvd_mul_right h128_sum _
        rwa [← Nat.pow_add, show 7 + (s - 2) = s + 5 by omega] at h2
      exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hdvd_s5
  exact ⟨hr_valid, hs_gap, hrm_b_sign.1, hrm_b_sign.2, hs0_exact,
    fun hs4 => ⟨(hs_ge4_exact hs4).1, (hs_ge4_exact hs4).2.2⟩⟩

private theorem add_finite_core_round (bigM smallM rm : BitVec 64) (eBig eSmall sumInt : Int)
    (hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hbig_low : (bigM &&& 0xFF#64) = 0#64)
    (hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61)
    (hsm_low : (smallM &&& 0xFF#64) = 0#64)
    (he_ge : eSmall ≤ eBig) (he_lo : -1022 < eBig) (he_hi : eBig < 1022)
    (n : Nat) (hn_eq : n = (eBig - eSmall).toNat)
    (s : Nat) (hs_le56 : s ≤ 56)
    (hsum_i : sumInt = bigM.toInt + smallM.toInt / (2 ^ n : Int))
    (hnorm_int :
      (sumInt > 0 ∧ (2 ^ 62 : Int) ≤ sumInt * (2 ^ s : Int) ∧
        sumInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∧ (s = 0 → sumInt = (2 ^ 62 : Int))) ∨
      (sumInt < 0 ∧ -(2 ^ 63 : Int) ≤ sumInt * (2 ^ s : Int) ∧
        sumInt * (2 ^ s : Int) < -(2 ^ 62 : Int) ∧ 1 ≤ s))
    (hrm_eq :
      let rem := smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int)
      let X := sumInt * (2 ^ s : Int)
      let q := (X + 512) / 1024
      if (X + 512) % 1024 = 0 ∧ rem = 0 then
        rm.toInt = (if q % 2 = 0 then q * 256 else q * 256 - 256)
      else rm.toInt = q * 256) :
    let r : Ufp64 := ⟨rm, .finite (eBig + (2 - (s : Int)))⟩
    r.Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      ((bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) +
       (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60))).1 = ufp64ToDouble r := by
  intro r
  have h2n_pos : (0 : Int) < (2 ^ n : Int) := int_two_pow_pos n
  have h2s_pos : (0 : Int) < (2 ^ s : Int) := int_two_pow_pos s
  let rem : Int := smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int)
  have hrem_b : 0 ≤ rem ∧ rem < (2 ^ n : Int) := by
    have hdm := Int.mul_ediv_add_emod smallM.toInt (2 ^ n : Int)
    have h0 := Int.emod_nonneg smallM.toInt (Int.ne_of_gt h2n_pos)
    have h1 := Int.emod_lt_of_pos smallM.toInt h2n_pos
    have hrem_eq : rem = smallM.toInt % (2 ^ n : Int) := by
      show smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int) = smallM.toInt % (2 ^ n : Int)
      rw [Int.mul_comm (smallM.toInt / (2 ^ n : Int))]; omega
    rw [hrem_eq]; exact ⟨h0, h1⟩
  obtain ⟨hr_valid, hs_gap, hrm_pos, hrm_neg, hs0_exact, hs_ge4_exact⟩ :=
    add_finite_core_valid bigM smallM rm eBig sumInt hbig_lo hbig_hi hbig_low hsm_hi hsm_low
      he_lo he_hi n s hs_le56 hsum_i hnorm_int hrm_eq
  refine ⟨hr_valid, ?_⟩
  let P : Int := bigM.toInt * (2 ^ n : Int) + smallM.toInt
  have hP_eq : P = sumInt * (2 ^ n : Int) + rem := by
    dsimp [P, rem]; rw [hsum_i]; grind
  let e_r : Int := eBig + (2 - (s : Int))
  let q : Rat := (bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) +
                 (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60)
  have hq_P : q = (P : Rat) / ((2 ^ n : Nat) : Rat) * (2 : Rat) ^ (eBig - 60) := by
    dsimp [q, P]
    have hexp : eSmall - 60 = (eBig - 60) - (n : Int) := by omega
    have hpow_sub : (2 : Rat) ^ ((eBig - 60) - (n : Int)) =
        (2 : Rat) ^ (eBig - 60) / ((2 ^ n : Nat) : Rat) := by
      rw [RoundInterval.zpow_sub' (by decide),
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    rw [hexp, hpow_sub, Rat.intCast_add, Rat.intCast_mul, Rat.intCast_pow]
    have h2n_ne : ((2 ^ n : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n))
    have h2n_c : ((2 : Int) : Rat) ^ n = ((2 ^ n : Nat) : Rat) := by
      rw [show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
    rw [h2n_c]; grind
  by_cases hmid_e : -1022 ≤ e_r ∧ e_r ≤ 1022
  · have hrm_v := hr_valid; unfold Ufp64.Valid at hrm_v; dsimp only [r] at hrm_v
    have hP_sign : (P > 0 ∧ rm.toInt > 0) ∨ (P < 0 ∧ rm.toInt < 0) := by
      rcases hnorm_int with ⟨hpos, _, _, _⟩ | ⟨hneg, _, _, _⟩
      · left
        have hP_p : P > 0 := by
          rw [hP_eq]; have : 0 < sumInt * (2 ^ n : Int) := Int.mul_pos hpos h2n_pos; omega
        exact ⟨hP_p, by have := (hrm_pos hpos).1; omega⟩
      · right
        have hP_n : P < 0 := by
          rw [hP_eq]
          have : sumInt * (2 ^ n : Int) ≤ -(2 ^ n : Int) := by
            have := Int.mul_le_mul_of_nonneg_right (by omega : sumInt ≤ -1) (Int.le_of_lt h2n_pos)
            omega
          omega
        exact ⟨hP_n, by have := (hrm_neg hneg).2; omega⟩
    have hden_pos : (0 : Rat) < ((2 ^ (n + 10) : Nat) : Rat) :=
      Rat.natCast_pos.mpr (Nat.two_pow_pos _)
    have hpow_pos : (0 : Rat) < (2 : Rat) ^ (e_r - 52) :=
      RoundInterval.zpow_pos' (by decide) _
    have hq_er : q = ((P * (2 ^ s : Int) : Int) : Rat) / ((2 ^ (n + 10) : Nat) : Rat) *
        (2 : Rat) ^ (e_r - 52) := by
      rw [hq_P, Rat.intCast_mul, Rat.intCast_pow]
      have hexp : eBig - 60 = (e_r - 52) + ((s : Int) - 10) := by dsimp [e_r]; omega
      have hpow : (2 : Rat) ^ (eBig - 60) =
          (2 : Rat) ^ (e_r - 52) * ((2 ^ s : Nat) : Rat) / ((2 ^ 10 : Nat) : Rat) := by
        have hs10 : (2 : Rat) ^ ((s : Int) - 10) = ((2 ^ s : Nat) : Rat) / ((2 ^ 10 : Nat) : Rat) := by
          rw [RoundInterval.zpow_sub' (by decide), show (2 : Rat) = ((2 : Nat) : Rat) from rfl,
              RoundInterval.zpow_natCast', show (10 : Int) = ((10 : Nat) : Int) from rfl,
              RoundInterval.zpow_natCast']
        rw [hexp, RoundInterval.zpow_add' (by decide), hs10]
        grind
      have h2s_c : ((2 : Int) : Rat) ^ s = ((2 ^ s : Nat) : Rat) := by
        rw [show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
      have h2n10 : ((2 ^ (n + 10) : Nat) : Rat) = ((2 ^ n : Nat) : Rat) * ((2 ^ 10 : Nat) : Rat) := by
        rw [Nat.pow_add, Rat.natCast_mul]
      have h1 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n))
      have h2 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 10))
      rw [hpow, h2s_c, h2n10]; grind
    have hq_sign : (rm.toInt > 0 ∧ 0 < q) ∨ (rm.toInt < 0 ∧ q < 0) := by
      rcases hP_sign with ⟨hPp, hrmp⟩ | ⟨hPn, hrmn⟩
      · left; refine ⟨hrmp, ?_⟩
        rw [hq_er]
        have hPs : (0 : Int) < P * (2 ^ s : Int) := Int.mul_pos hPp h2s_pos
        have hnum : (0 : Rat) < ((P * (2 ^ s : Int) : Int) : Rat) := by
          have := Rat.intCast_lt_intCast.mpr hPs; simpa using this
        have hdiv : 0 < ((P * (2 ^ s : Int) : Int) : Rat) / ((2 ^ (n + 10) : Nat) : Rat) := by
          rw [Rat.div_def]; exact Rat.mul_pos hnum (Rat.inv_pos.mpr hden_pos)
        exact Rat.mul_pos hdiv hpow_pos
      · right; refine ⟨hrmn, ?_⟩
        rw [hq_er]
        have hPs : P * (2 ^ s : Int) < 0 := Int.mul_neg_of_neg_of_pos hPn h2s_pos
        have hnum : ((P * (2 ^ s : Int) : Int) : Rat) < 0 := by
          have := Rat.intCast_lt_intCast.mpr hPs; simpa using this
        have hdiv : ((P * (2 ^ s : Int) : Int) : Rat) / ((2 ^ (n + 10) : Nat) : Rat) < 0 := by
          rw [Rat.div_def]
          have h1 := Rat.mul_pos (a := -((P * (2 ^ s : Int) : Int) : Rat))
            (b := ((2 ^ (n + 10) : Nat) : Rat)⁻¹) (by grind) (Rat.inv_pos.mpr hden_pos)
          grind
        have h2 := Rat.mul_pos (a := -(((P * (2 ^ s : Int) : Int) : Rat) / ((2 ^ (n + 10) : Nat) : Rat)))
          (b := (2 : Rat) ^ (e_r - 52)) (by grind) hpow_pos
        grind
    apply roundBits_ufp64 hrm_v.1 hrm_v.2.1 hrm_v.2.2.1 hmid_e.1 hmid_e.2 hq_sign
    dsimp only
    let S := rm.toInt.natAbs / 256
    let D : Nat := 2 ^ (n + 10)
    let H : Nat := 2 ^ (n + 9)
    let x := (if q < 0 then -q else q) / (2 : Rat) ^ (e_r - 52)
    have hD_eq : D = 2 * H := by
      show 2 ^ (n + 10) = 2 * 2 ^ (n + 9)
      rw [show n + 10 = (n + 9) + 1 from rfl, Nat.pow_succ, Nat.mul_comm]
    have hD_rat : (0 : Rat) < (D : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos _)
    have hD_ne : (D : Rat) ≠ 0 := Rat.ne_of_gt hD_rat
    have hx_eq : x = ((P * (2 ^ s : Int)).natAbs : Rat) / (D : Rat) := by
      have hx_def : x = (if q < 0 then -q else q) / (2 : Rat) ^ (e_r - 52) := rfl
      rw [hx_def]
      rcases hq_sign with ⟨_, hq_p⟩ | ⟨_, hq_n⟩
      · have hn : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hq_p)
        rw [ite_eq_right hn, hq_er, Rat.mul_div_cancel (Rat.ne_of_gt hpow_pos)]
        apply congrArg (· / (D : Rat))
        have hpos : 0 ≤ P * (2 ^ s : Int) := by
          rcases hP_sign with ⟨hPp, _⟩ | ⟨_, hrm_n'⟩
          · exact Int.le_of_lt (Int.mul_pos hPp h2s_pos)
          · omega
        rw [← Rat.intCast_natCast, Int.ofNat_natAbs_of_nonneg hpos]
      · rw [ite_eq_left hq_n, hq_er]
        have hneg_div : -(((P * (2 ^ s : Int) : Int) : Rat) / (D : Rat) *
            (2 : Rat) ^ (e_r - 52)) / (2 : Rat) ^ (e_r - 52) =
            -(((P * (2 ^ s : Int) : Int) : Rat)) / (D : Rat) := by
          have hne := Rat.ne_of_gt hpow_pos; grind
        rw [hneg_div]
        apply congrArg (· / (D : Rat))
        have hneg : P * (2 ^ s : Int) < 0 := by
          rcases hP_sign with ⟨_, hrm_p'⟩ | ⟨hPn, _⟩
          · omega
          · exact Int.mul_neg_of_neg_of_pos hPn h2s_pos
        have habs_neg : ((P * (2 ^ s : Int)).natAbs : Int) = -(P * (2 ^ s : Int)) :=
          Int.ofNat_natAbs_of_nonpos (Int.le_of_lt hneg)
        rw [← Rat.intCast_natCast, habs_neg, Rat.intCast_neg]
    have h_mul_D : x * (D : Rat) = ((P * (2 ^ s : Int)).natAbs : Rat) := by
      rw [hx_eq]; exact Rat.div_mul_cancel hD_ne
    have hH_rat : (H : Rat) = (D : Rat) / 2 := by
      have h2 : ((2 : Nat) : Rat) = 2 := rfl
      have : (D : Rat) = 2 * (H : Rat) := by rw [hD_eq, Rat.natCast_mul, h2]
      grind
    have hS_int := int_round1024_spec hP_eq hrem_b.1 hrem_b.2 hs_gap hP_sign hrm_eq
    have hNearEven : RoundInterval.NearEven x S := by
      unfold RoundInterval.NearEven
      have hlt_mul : ∀ a b : Rat, a * (D : Rat) < b * (D : Rat) → a < b := by
        intro a b h
        have h1 := Rat.mul_lt_mul_of_pos_right h (Rat.inv_pos.mpr hD_rat)
        rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ hD_ne, Rat.mul_one,
             Rat.mul_assoc, Rat.mul_inv_cancel _ hD_ne, Rat.mul_one] at h1
      have hS_int' :
          (((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) > -(H : Int) ∧
           ((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) < (H : Int)) ∨
          ((((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) = -(H : Int) ∨
            ((P * (2 ^ s : Int)).natAbs : Int) - (S : Int) * (D : Int) = (H : Int)) ∧ S % 2 = 0) := hS_int
      rcases hS_int' with ⟨h1, h2⟩ | ⟨h1 | h1, hev⟩
      · left
        have h1r : -((H : Int) : Rat) < (((P * (2 ^ s : Int)).natAbs : Int) : Rat) -
            ((S : Int) : Rat) * ((D : Int) : Rat) := by
          have := Rat.intCast_lt_intCast.mpr h1
          rwa [Rat.intCast_neg, Rat.intCast_sub, Rat.intCast_mul] at this
        have h2r : (((P * (2 ^ s : Int)).natAbs : Int) : Rat) -
            ((S : Int) : Rat) * ((D : Int) : Rat) < ((H : Int) : Rat) := by
          have := Rat.intCast_lt_intCast.mpr h2
          rwa [Rat.intCast_sub, Rat.intCast_mul] at this
        simp only [Rat.intCast_natCast] at h1r h2r
        rw [← h_mul_D, hH_rat] at h1r h2r
        exact ⟨hlt_mul _ _ (by grind), hlt_mul _ _ (by grind)⟩
      · right; refine ⟨Or.inl ?_, hev⟩
        have h1r : (((P * (2 ^ s : Int)).natAbs : Int) : Rat) -
            ((S : Int) : Rat) * ((D : Int) : Rat) = -((H : Int) : Rat) := by
          have := congrArg (fun z : Int => (z : Rat)) h1
          rwa [Rat.intCast_neg, Rat.intCast_sub, Rat.intCast_mul] at this
        simp only [Rat.intCast_natCast] at h1r
        rw [← h_mul_D, hH_rat] at h1r; grind
      · right; refine ⟨Or.inr ?_, hev⟩
        have h1r : (((P * (2 ^ s : Int)).natAbs : Int) : Rat) -
            ((S : Int) : Rat) * ((D : Int) : Rat) = ((H : Int) : Rat) := by
          have := congrArg (fun z : Int => (z : Rat)) h1
          rwa [Rat.intCast_sub, Rat.intCast_mul] at this
        simp only [Rat.intCast_natCast] at h1r
        rw [← h_mul_D, hH_rat] at h1r; grind
    have hx_ge_52 : ((2 ^ 52 : Nat) : Rat) ≤ x := by
      have hge_int : (2 ^ 52 : Int) * (D : Int) ≤ ((P * (2 ^ s : Int)).natAbs : Int) := by
        have h262n : (2 ^ 52 : Int) * (D : Int) = (2 ^ 62 : Int) * (2 ^ n : Int) := by
          have hD_def : D = 2 ^ (n + 10) := rfl
          rw [hD_def, Nat.pow_add, Int.natCast_mul, Int.natCast_pow]
          have h1 : (2 ^ 52 : Int) * ((2 ^ 10 : Nat) : Int) = (2 ^ 62 : Int) := by omega
          grind
        rw [h262n]
        have hPs : P * (2 ^ s : Int) = sumInt * (2 ^ s : Int) * (2 ^ n : Int) + rem * (2 ^ s : Int) := by
          rw [hP_eq, Int.add_mul]; grind
        rcases hnorm_int with ⟨_, hx_lo, _, _⟩ | ⟨_, _, hx_hi, _⟩
        · have h1 : (2 ^ 62 : Int) * (2 ^ n : Int) ≤ sumInt * (2 ^ s : Int) * (2 ^ n : Int) :=
            Int.mul_le_mul_of_nonneg_right hx_lo (Int.le_of_lt h2n_pos)
          have hrem_s0 : 0 ≤ rem * (2 ^ s : Int) := Int.mul_nonneg hrem_b.1 (Int.le_of_lt h2s_pos)
          omega
        · rcases hs_gap with hrz | hs9
          · have hrz' : rem = 0 := hrz
            rw [hrz', Int.zero_mul, Int.add_zero] at hPs
            have h1 : sumInt * (2 ^ s : Int) * (2 ^ n : Int) < -(2 ^ 62 : Int) * (2 ^ n : Int) :=
              Int.mul_lt_mul_of_pos_right hx_hi h2n_pos
            omega
          · have h2s_dvd_62 : (2 ^ s : Int) ∣ (2 ^ 62 : Int) :=
              int_two_pow_dvd_of_nat (by rw [Int.natAbs_pow]; exact Nat.pow_dvd_pow 2 (by omega))
            have h2s_dvd_X : (2 ^ s : Int) ∣ (sumInt * (2 ^ s : Int)) := ⟨sumInt, Int.mul_comm _ _⟩
            have h2s_dvd_d : (2 ^ s : Int) ∣ (-(2 ^ 62 : Int) - sumInt * (2 ^ s : Int)) :=
              Int.dvd_sub (Int.dvd_neg.mpr h2s_dvd_62) h2s_dvd_X
            have hle_d : (2 ^ s : Int) ≤ -(2 ^ 62 : Int) - sumInt * (2 ^ s : Int) :=
              Int.le_of_dvd (by omega) h2s_dvd_d
            have h1 : sumInt * (2 ^ s : Int) * (2 ^ n : Int) ≤
                (-(2 ^ 62 : Int) - (2 ^ s : Int)) * (2 ^ n : Int) :=
              Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2n_pos)
            have hrem_s1 : rem * (2 ^ s : Int) < (2 ^ n : Int) * (2 ^ s : Int) :=
              Int.mul_lt_mul_of_pos_right hrem_b.2 h2s_pos
            rw [Int.sub_mul, Int.mul_comm (2 ^ s : Int) (2 ^ n : Int)] at h1
            omega
      have hge_rat : ((2 ^ 52 : Nat) : Rat) * (D : Rat) ≤ x * (D : Rat) := by
        rw [h_mul_D]
        have := Rat.intCast_le_intCast.mpr hge_int
        simpa [Rat.intCast_mul, Rat.intCast_natCast, Rat.intCast_pow] using this
      by_cases heq : ((2 ^ 52 : Nat) : Rat) * (D : Rat) = x * (D : Rat)
      · have h1 := congrArg (· * (D : Rat)⁻¹) heq
        simp only [Rat.mul_assoc, Rat.mul_inv_cancel _ hD_ne, Rat.mul_one] at h1
        rw [h1]; exact Rat.le_refl
      · have hlt : ((2 ^ 52 : Nat) : Rat) * (D : Rat) < x * (D : Rat) := by grind
        have h1 := Rat.mul_lt_mul_of_pos_right hlt (Rat.inv_pos.mpr hD_rat)
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hD_ne, Rat.mul_one,
            Rat.mul_assoc, Rat.mul_inv_cancel _ hD_ne, Rat.mul_one] at h1
        exact Rat.le_of_lt h1
    by_cases hSlt : S < 2 ^ 53
    · rw [ite_eq_left hSlt]
      exact ⟨hNearEven, fun _ => by grind⟩
    · rw [ite_eq_right hSlt]
      have hSeq : S = 2 ^ 53 := by
        have hle : S ≤ 2 ^ 53 := Nat.le_trans (Nat.div_le_div_right (c := 256) hrm_v.2.1) (by omega)
        exact Nat.le_antisymm hle (Nat.le_of_not_lt hSlt)
      rw [← hSeq]
      have h1 := hNearEven.sub_half_le
      have h2 := hNearEven.le_add_half
      grind
  · have hrat_eq : (decode (f := Format.binary64) (ufp64ToDouble r)).rat = q := by
      rw [ufp64ToDouble_rat hr_valid rfl, hq_P]
      have hrem_z_and_ex : rem = 0 ∧ rm.toInt * 4 = sumInt * (2 ^ s : Int) := by
        by_cases h1023 : e_r > 1022
        · have hs0 : s = 0 := by omega
          obtain ⟨hrm60, hrz, hsum62⟩ := hs0_exact hs0
          refine ⟨hrz, ?_⟩
          rw [hs0, hrm60, hsum62]
          exact show (2 ^ 60 : Int) * 4 = (2 ^ 62 : Int) * (2 ^ 0 : Int) by omega
        · have hs4 : 4 ≤ s := by omega
          obtain ⟨hrz, hrm_ex⟩ := hs_ge4_exact hs4
          refine ⟨hrz, ?_⟩
          have h4pow : (2 ^ (s - 2) : Int) * 4 = (2 ^ s : Int) := by
            have h4 : (4 : Int) = 2 ^ 2 := rfl
            rw [h4, ← Int.pow_add, show s - 2 + 2 = s by omega]
          rw [hrm_ex, Int.mul_assoc, h4pow]
      have hP_sum : (P : Rat) / ((2 ^ n : Nat) : Rat) = (sumInt : Rat) := by
        have hrz' : rem = 0 := hrem_z_and_ex.1
        rw [hP_eq, hrz', Int.add_zero, Rat.intCast_mul, Rat.intCast_pow]
        have h2n_c : ((2 : Int) : Rat) ^ n = ((2 ^ n : Nat) : Rat) := by
          rw [show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
        rw [h2n_c, Rat.mul_div_cancel (Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n)))]
      rw [hP_sum]
      have hrm4 : (rm.toInt : Rat) * 4 = (sumInt : Rat) * ((2 ^ s : Nat) : Rat) := by
        have := congrArg (fun z : Int => (z : Rat)) hrem_z_and_ex.2
        simpa [Rat.intCast_mul, Int.natCast_pow] using this
      have hpow : (2 : Rat) ^ (eBig + (2 - (s : Int)) - 60) =
          (2 : Rat) ^ (eBig - 60) * 4 / ((2 ^ s : Nat) : Rat) := by
        have hexp : eBig + (2 - (s : Int)) - 60 = (eBig - 60 + 2) - (s : Int) := by omega
        rw [hexp, RoundInterval.zpow_sub' (by decide), RoundInterval.zpow_add' (by decide),
            show (2 : Rat) ^ (2 : Int) = 4 by decide,
            show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
      have h2s_ne : ((2 ^ s : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos s))
      rw [hpow]; grind
    have hr_fin := ufp64ToDouble_finite_isFinite hr_valid rfl
    have hex := roundBits_exact_bits (ufp64ToDouble r) hr_fin.1 hr_fin.2.1
    rw [hrat_eq] at hex
    exact hex

/-- For two valid finite operands with `e_big ≥ e_small`, `-1022 < e_big < 1022`, and `sum ≠ 0`:
if `s` normalizes `sum`, and either `rem = 0` or (`¬tie` or `clearTie = false`), then the rounded
result `r` is `Valid` and matches `roundBits .binary64 .nearestEven`. -/
private theorem add_finite_core (bigM smallM : BitVec 64) (eBig eSmall : Int)
    (hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hbig_low : (bigM &&& 0xFF#64) = 0#64)
    (_hsm_lo : 2 ^ 60 ≤ smallM.toInt.natAbs) (hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61)
    (hsm_low : (smallM &&& 0xFF#64) = 0#64)
    (he_ge : eSmall ≤ eBig) (he_lo : -1022 < eBig) (he_hi : eBig < 1022)
    (n : Nat) (hn_eq : n = (eBig - eSmall).toNat)
    (s : Nat) (hs_lt : s < 64) (hs_le56 : s ≤ 56)
    (clearTie : Bool)
    (hnorm_sign :
      let sum := bigM + ptxShrS64 smallM n
      let hi := hi32 sum
      (hi.toInt ≥ 0 ∧ sum.toInt > 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
        sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∧ (s = 0 → sum.toInt = (2 ^ 62 : Int))) ∨
      (hi.toInt < 0 ∧ sum.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
        sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int) ∧ 1 ≤ s))
    (htie_ok :
      let sum := bigM + ptxShrS64 smallM n
      let rem := smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int)
      let X := sum.toInt * (2 ^ s : Int)
      ((X + 512) % 1024 = 0 ∧ rem ≠ 0 → clearTie = false) ∧
      ((X + 512) % 1024 = 0 ∧ rem = 0 → clearTie = true)) :
    let sum := bigM + ptxShrS64 smallM n
    let hi := hi32 sum
    let r : Ufp64 := ⟨ufp64AddRoundMant sum hi s clearTie, .finite (eBig + (2 - (s : Int)))⟩
    r.Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      ((bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) +
       (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60))).1 = ufp64ToDouble r := by
  intro sum hi r
  have hsar := ptxShrS64_eq_ediv smallM n (by omega) (by omega)
  have h2n_pos : (0 : Int) < (2 ^ n : Int) := int_two_pow_pos n
  have hsum_i : sum.toInt = bigM.toInt + smallM.toInt / (2 ^ n : Int) := by
    have hge1 : (1 : Int) ≤ (2 ^ n : Int) := int_two_pow_le (Nat.zero_le n)
    have hal1 : -(2 ^ 61 : Int) ≤ (ptxShrS64 smallM n).toInt ∧ (ptxShrS64 smallM n).toInt ≤ (2 ^ 61 : Int) := by
      rw [hsar]
      exact ⟨Int.le_ediv_of_mul_le h2n_pos (by
               have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 61 : Int) ≤ 0) hge1; omega),
             Int.ediv_le_of_le_mul h2n_pos (by
               have := Int.mul_le_mul_of_nonneg_left hge1 (by omega : (0 : Int) ≤ 2 ^ 61); omega)⟩
    dsimp [sum]; rw [bv64_add_toInt (by omega) (by omega), hsar]
  have hsign_rm :
      (hi.toInt ≥ 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧ sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int)) ∨
      (hi.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧ sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int)) := by
    rcases hnorm_sign with ⟨h1, _, h2, h3, _⟩ | ⟨h1, _, h2, h3, _⟩
    · exact Or.inl ⟨h1, h2, h3⟩
    · exact Or.inr ⟨h1, h2, h3⟩
  have hrm_spec := addRoundMant_spec sum hi s hs_lt hsign_rm
  have hrm_eq :
      let rem := smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int)
      let X := sum.toInt * (2 ^ s : Int)
      let q := (X + 512) / 1024
      if (X + 512) % 1024 = 0 ∧ rem = 0 then
        (ufp64AddRoundMant sum hi s clearTie).toInt = (if q % 2 = 0 then q * 256 else q * 256 - 256)
      else (ufp64AddRoundMant sum hi s clearTie).toInt = q * 256 := by
    by_cases ht : (sum.toInt * (2 ^ s : Int) + 512) % 1024 = 0
    · by_cases hrz : smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int) = 0
      · simp only [ht, hrz, and_self, ↓reduceIte]
        have hc : clearTie = true := htie_ok.2 ⟨ht, hrz⟩
        rw [hc, hrm_spec.2.2, ite_eq_left ht]
      · simp only [ht, hrz, and_false, ↓reduceIte]
        have hc : clearTie = false := htie_ok.1 ⟨ht, hrz⟩
        rw [hc, hrm_spec.2.1]
    · have hnt : ¬((sum.toInt * (2 ^ s : Int) + 512) % 1024 = 0 ∧
          smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int) = 0) := fun h => ht h.1
      simp only [hnt, ↓reduceIte]
      cases clearTie
      · exact hrm_spec.2.1
      · rw [hrm_spec.2.2, ite_eq_right ht]
  have hnorm_int :
      (sum.toInt > 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
        sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∧ (s = 0 → sum.toInt = (2 ^ 62 : Int))) ∨
      (sum.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
        sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int) ∧ 1 ≤ s) := by
    rcases hnorm_sign with ⟨_, h1, h2, h3, h4⟩ | ⟨_, h1, h2, h3, h4⟩
    · exact Or.inl ⟨h1, h2, h3, h4⟩
    · exact Or.inr ⟨h1, h2, h3, h4⟩
  exact add_finite_core_round bigM smallM (ufp64AddRoundMant sum hi s clearTie) eBig eSmall sum.toInt
    hbig_lo hbig_hi hbig_low hsm_hi hsm_low he_ge he_lo he_hi n hn_eq s hs_le56 hsum_i hnorm_int hrm_eq

/-! ## Shared branch helpers for `ufp64Add` and `ufp64AddCancelling` -/

private theorem add_zero_sum_eq_zero (bigM smallM : BitVec 64) (eB eS : Int)
    (hb_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hb_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hs_hi : smallM.toInt.natAbs ≤ 2 ^ 61) (hs_low : (smallM &&& 0xFF#64) = 0#64)
    (he_ge : eS ≤ eB) (n : Nat) (hn_eq : n = (eB - eS).toNat)
    (hsum0 : bigM + ptxShrS64 smallM n = 0#64) :
    (bigM.toInt : Rat) * (2 : Rat) ^ (eB - 60) + (smallM.toInt : Rat) * (2 : Rat) ^ (eS - 60) = 0 := by
  have hsar := ptxShrS64_eq_ediv smallM n (by omega) (by omega)
  have h2n_pos := int_two_pow_pos n
  have hge1 : (1 : Int) ≤ (2 ^ n : Int) := int_two_pow_le (Nat.zero_le n)
  have hsum_i : bigM.toInt + smallM.toInt / (2 ^ n : Int) = 0 := by
    have hal_lo : -(2 ^ 61 : Int) ≤ smallM.toInt / (2 ^ n : Int) :=
      Int.le_ediv_of_mul_le h2n_pos (by
        have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 61 : Int) ≤ 0) hge1; omega)
    have hal_hi : smallM.toInt / (2 ^ n : Int) ≤ (2 ^ 61 : Int) :=
      Int.ediv_le_of_le_mul h2n_pos (by
        have := Int.mul_le_mul_of_nonneg_left hge1 (by omega : (0 : Int) ≤ 2 ^ 61); omega)
    have h1 := congrArg BitVec.toInt hsum0
    rw [bv64_add_toInt (by rw [hsar]; omega) (by rw [hsar]; omega), hsar] at h1
    have h0i : (0#64).toInt = 0 := by decide
    rw [h0i] at h1; exact h1
  have hn_le1 : n ≤ 1 := by
    by_cases h2 : 2 ≤ n
    · exfalso
      have := sar_ge2_bounds smallM n hs_hi h2
      omega
    · omega
  have hrem0 : smallM.toInt - (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int) = 0 :=
    rem_zero_of_le8 hs_low (by omega)
  have hex : bigM.toInt * (2 ^ n : Int) + smallM.toInt = 0 := by
    have : smallM.toInt = (smallM.toInt / (2 ^ n : Int)) * (2 ^ n : Int) := by omega
    rw [this]; grind
  have hpow : (2 : Rat) ^ (eS - 60) = (2 : Rat) ^ (eB - 60) / ((2 ^ n : Nat) : Rat) := by
    have : eS - 60 = (eB - 60) - (n : Int) := by omega
    rw [this, RoundInterval.zpow_sub' (by decide),
        show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
  have hex_r : (bigM.toInt : Rat) * ((2 ^ n : Nat) : Rat) + (smallM.toInt : Rat) = 0 := by
    have := congrArg (fun z : Int => (z : Rat)) hex
    simpa [Rat.intCast_add, Rat.intCast_mul, Int.natCast_pow] using this
  have hne := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos n))
  rw [hpow]; grind

private theorem spec_add_finite_zero_right {P : Policy} (hP : StdPolicy P) {a b : Ufp64} {ea : Int}
    (ha : a.Valid) (hae : a.exp = .finite ea) (hb : b.Valid) (hbe : b.exp = .negInf) :
    (Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
    ufp64ToDouble a := by
  have ha_fin := ufp64ToDouble_finite_isFinite ha hae
  have hb_z := ufp64ToDouble_zero_props hb hbe
  rw [spec_add_finite hP ha_fin.1 hb_z.1]; dsimp only
  rw [hb_z.2.2, Rat.add_zero]
  have ha_rat_nz : (decode (f := Format.binary64) (ufp64ToDouble a)).rat ≠ 0 := by
    rw [ufp64ToDouble_rat ha hae]
    unfold Ufp64.Valid at ha; rw [hae] at ha
    have h1 : (a.m.toInt : Rat) ≠ 0 := by
      intro h; have : a.m.toInt = 0 := Rat.intCast_inj.mp (by simpa using h); omega
    have h2 := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (ea - 60))
    grind
  rw [ite_eq_right ha_rat_nz]
  exact roundBits_exact_bits (ufp64ToDouble a) ha_fin.1 ha_fin.2.1

private theorem spec_add_finite_zero_left {P : Policy} (hP : StdPolicy P) {a b : Ufp64} {eb : Int}
    (ha : a.Valid) (hae : a.exp = .negInf) (hb : b.Valid) (hbe : b.exp = .finite eb) :
    (Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
    ufp64ToDouble b := by
  have hb_fin := ufp64ToDouble_finite_isFinite hb hbe
  have ha_z := ufp64ToDouble_zero_props ha hae
  rw [spec_add_finite hP ha_z.1 hb_fin.1]; dsimp only
  rw [ha_z.2.2, Rat.zero_add]
  have hb_rat_nz : (decode (f := Format.binary64) (ufp64ToDouble b)).rat ≠ 0 := by
    rw [ufp64ToDouble_rat hb hbe]
    unfold Ufp64.Valid at hb; rw [hbe] at hb
    have h1 : (b.m.toInt : Rat) ≠ 0 := by
      intro h; have : b.m.toInt = 0 := Rat.intCast_inj.mp (by simpa using h); omega
    have h2 := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (eb - 60))
    grind
  rw [ite_eq_right hb_rat_nz]
  exact roundBits_exact_bits (ufp64ToDouble b) hb_fin.1 hb_fin.2.1

private theorem roundBits_ne_zero_of_ufp64 {r : Ufp64} {e : Int} {q : Rat}
    (hr : r.Valid) (hre : r.exp = .finite e)
    (heq : (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 = ufp64ToDouble r) :
    q ≠ 0 := by
  intro h0
  rw [h0] at heq
  have hr_fin := ufp64ToDouble_finite_isFinite hr hre
  have hz : (IEEEFloat.roundBits Format.binary64 .nearestEven 0).1 = Spec.zero Format.binary64 false := rfl
  rw [hz] at heq
  have hiz := hr_fin.2.1; rw [← heq] at hiz
  have : Bits.isZero (f := Format.binary64) (Spec.zero Format.binary64 false) = true := by decide
  rw [this] at hiz; cases hiz

private theorem add_finite_nondeep_helper (bigM smallM : BitVec 64) (eBig eSmall : Int)
    (hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hbig_low : (bigM &&& 0xFF#64) = 0#64)
    (hsm_lo : 2 ^ 60 ≤ smallM.toInt.natAbs) (hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61)
    (hsm_low : (smallM &&& 0xFF#64) = 0#64)
    (he_ge : eSmall ≤ eBig) (he_lo : -1022 < eBig) (he_hi : eBig < 1022)
    (n : Nat) (hn_eq : n = (eBig - eSmall).toNat)
    (hnd : hi32 (bigM + ptxShrS64 smallM n) ≠ 0#32 ∧ hi32 (bigM + ptxShrS64 smallM n) ≠ -1#32)
    (tieEven : Bool)
    (htie_cond :
      let sum := bigM + ptxShrS64 smallM n
      let s := ufp64NormShift (hi32 sum)
      let rem := smallM.toInt - smallM.toInt / (2 ^ n : Int) * (2 ^ n : Int)
      (((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = true ∧ rem ≠ 0 → tieEven = false) ∧
      (((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = true ∧ rem = 0 → tieEven = true)) :
    let sum := bigM + ptxShrS64 smallM n
    let hi := hi32 sum
    let s := ufp64NormShift hi
    let r : Ufp64 := ⟨ufp64AddRoundMant sum hi s tieEven, .finite (eBig + (2 - (s : Int)))⟩
    r.Valid ∧
    (bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) + (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60) ≠ 0 ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      ((bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) +
       (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60))).1 = ufp64ToDouble r := by
  intro sum hi s r
  have hsum_b := add_sar_bounds bigM smallM n hbig_hi hsm_hi
  have hnorm := norm_nondeep_bounds sum hsum_b.1 hsum_b.2 hnd.1 hnd.2
  have hs_le30 : s ≤ 30 := hnorm.1
  have hs_lt64 : s < 64 := Nat.lt_of_le_of_lt hs_le30 (by decide)
  have hs_le56 : s ≤ 56 := Nat.le_trans hs_le30 (by decide)
  have hspec := addRoundMant_spec sum hi s hs_lt64
    (by rcases hnorm.2 with ⟨h1, _, h3, h4, _⟩ | ⟨h1, _, h3, h4, _⟩
        · exact Or.inl ⟨Int.le_of_lt h1, h3, h4⟩
        · exact Or.inr ⟨h1, h3, h4⟩)
  have hcore := add_finite_core bigM smallM eBig eSmall hbig_lo hbig_hi hbig_low
    hsm_lo hsm_hi hsm_low he_ge he_lo he_hi n hn_eq s hs_lt64 hs_le56 tieEven
    (by rcases hnorm.2 with ⟨h1, h2, h3, h4, h5⟩ | ⟨h1, h2, h3, h4, h5⟩
        · exact Or.inl ⟨Int.le_of_lt h1, h2, h3, h4, h5⟩
        · exact Or.inr ⟨h1, h2, h3, h4, h5⟩)
    ⟨fun ⟨ht, hrem⟩ => htie_cond.1 ⟨hspec.1.mpr ht, hrem⟩,
     fun ⟨ht, hrem⟩ => htie_cond.2 ⟨hspec.1.mpr ht, hrem⟩⟩
  exact ⟨hcore.1, roundBits_ne_zero_of_ufp64 hcore.1 rfl hcore.2, hcore.2⟩

/-! ## Top-level theorems for `ufp64Add` -/

private theorem exp_maxNaN_inf_or_nan {e1 e2 : Exp}
    (h : e1 = .posInf ∨ e1 = .nan ∨ e2 = .posInf ∨ e2 = .nan) :
    e1.maxNaN e2 = .posInf ∨ e1.maxNaN e2 = .nan := by
  cases e1 <;> cases e2 <;> simp [Exp.maxNaN] at h ⊢

/-- Exact warp-uniform cold predicate 1 for `ufp64_add`. -/
def ufp64AddCold1 (a b : Ufp64) : Bool :=
  let diff := a.exp.sub b.exp
  let swap := a.exp.lt b.exp
  let sum := (if swap then b.m else a.m) + ptxShrS64 (if swap then a.m else b.m) diff.shiftCount
  let e := a.exp.maxNaN b.exp
  let hi := hi32 sum
  let s := ufp64NormShift hi
  let m := ptxShlB64 sum s + 0x200#64
  let tie := (lo32 m &&& 1023#32) == 0#32
  let inexact_tie := tie && !(diff.absLt 8)
  let deep := decide ((hi + 1#32).toNat < 2)
  let range := !(e.absLt 1022)
  inexact_tie || deep || range

private theorem add_inline_tie_eq {α : Type} (wc1 wc2 z0 s0 c_tie d0 rg c_ne : Bool)
    (fb rz rs r_t r_f : α) (hnb : ¬(wc1 = true ∧ wc2 = true))
    (hz : z0 = false) (hs : s0 = false) (hd : d0 = false) (hrg : rg = true) :
    (if wc1 = true then
      if wc2 = true then fb
      else if z0 = true then rz
      else if s0 = true then rs
      else if (c_tie && !d0 && !(!rg)) = true then
        if c_ne = true then r_f else r_t
      else r_t
    else r_t) = (if !(wc1 && c_tie && c_ne) then r_t else r_f) := by
  subst hz; subst hs; subst hd; subst hrg
  cases wc1 <;> cases wc2 <;> cases c_tie <;> cases c_ne <;> simp_all

private theorem deep_false_of_ne (hi : BitVec 32) (h0 : hi ≠ 0#32) (hm1 : hi ≠ -1#32) :
    decide ((hi + 1#32).toNat < 2) = false := by
  rw [decide_eq_false_iff_not]
  intro hlt
  have h := hi.isLt
  rw [BitVec.toNat_add, show (1#32).toNat = 1 by decide] at hlt
  by_cases hz : hi.toNat = 0
  · exact h0 (BitVec.eq_of_toNat_eq hz)
  · exact hm1 (BitVec.eq_of_toNat_eq (by rw [show (-1#32).toNat = 2 ^ 32 - 1 by decide]; omega))

/-- Exact warp-uniform cold predicate 2 for `ufp64_add`. -/
def ufp64AddCold2 (a b : Ufp64) : Bool :=
  let diff := a.exp.sub b.exp
  let swap := a.exp.lt b.exp
  let sum := (if swap then b.m else a.m) + ptxShrS64 (if swap then a.m else b.m) diff.shiftCount
  let e := a.exp.maxNaN b.exp
  let hi := hi32 sum
  let deep := decide ((hi + 1#32).toNat < 2)
  let range := !(e.absLt 1022)
  let zeros := e == .negInf
  (deep && (sum != 0#64)) || (range && !zeros)

/-- **`ufp64_add` preserves `Valid` AND is bit-exact against `IEEEFloat.Spec.add`!** -/
theorem ufp64Add_spec (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a b = true → warpCold2 = true) :
    (ufp64Add P a b warpCold1 warpCold2).Valid ∧
    bitsEq (ufp64ToDouble (ufp64Add P a b warpCold1 warpCold2))
           ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  by_cases hin : a.exp = .posInf ∨ a.exp = .nan ∨ b.exp = .posInf ∨ b.exp = .nan
  · have hmax := exp_maxNaN_inf_or_nan hin
    have hwc1 : warpCold1 = true := hw1 (by
      unfold ufp64AddCold1; dsimp only; rw [Bool.or_eq_true]; right
      rcases hmax with hm | hm <;> rw [hm] <;> rfl)
    have hwc2 : warpCold2 = true := hw2 (by
      unfold ufp64AddCold2; dsimp only; rw [Bool.or_eq_true]; right
      rcases hmax with hm | hm <;> rw [hm] <;> rfl)
    unfold ufp64Add; simp only [hwc1, hwc2, ↓reduceIte]
    exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  unfold ufp64Add
  cases hae : a.exp <;> cases hbe : b.exp
  any_goals (exfalso; apply hin; simp [hae, hbe]; done)
  · -- `(finite ea, finite eb)`
    rename_i ea eb
    have ha_fin := ufp64ToDouble_finite_isFinite ha hae
    have hb_fin := ufp64ToDouble_finite_isFinite hb hbe
    have ha_rat := ufp64ToDouble_rat ha hae
    have hb_rat := ufp64ToDouble_rat hb hbe
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    let swap : Bool := decide (ea < eb)
    let bigM := if swap then b.m else a.m
    let smallM := if swap then a.m else b.m
    let eBig := if swap then eb else ea
    let eSmall := if swap then ea else eb
    let n : Nat := (ea - eb).natAbs
    let sum := bigM + ptxShrS64 smallM n
    let hi := hi32 sum
    let s := ufp64NormShift hi
    have heBig_eq : eBig = max ea eb := by
      dsimp [eBig, swap]; by_cases h : ea < eb <;> simp [h] <;> omega
    have he_ge : eSmall ≤ eBig := by
      dsimp [eBig, eSmall, swap]; by_cases h : ea < eb <;> simp [h] <;> omega
    have hn_eq : n = (eBig - eSmall).toNat := by
      dsimp [n, eBig, eSmall, swap]; by_cases h : ea < eb <;> simp [h] <;> omega
    have hbig_p : 2 ^ 60 ≤ bigM.toInt.natAbs ∧ bigM.toInt.natAbs ≤ 2 ^ 61 ∧ (bigM &&& 0xFF#64) = 0#64 := by
      dsimp [bigM]; split
      · exact ⟨hb.1, hb.2.1, hb.2.2.1⟩
      · exact ⟨ha.1, ha.2.1, ha.2.2.1⟩
    have hsm_p : 2 ^ 60 ≤ smallM.toInt.natAbs ∧ smallM.toInt.natAbs ≤ 2 ^ 61 ∧ (smallM &&& 0xFF#64) = 0#64 := by
      dsimp [smallM]; split
      · exact ⟨ha.1, ha.2.1, ha.2.2.1⟩
      · exact ⟨hb.1, hb.2.1, hb.2.2.1⟩
    have hq_comm : (bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) +
        (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60) =
        (decode (f := Format.binary64) (ufp64ToDouble a)).rat +
        (decode (f := Format.binary64) (ufp64ToDouble b)).rat := by
      rw [ha_rat, hb_rat]; dsimp [bigM, smallM, eBig, eSmall]; split
      · exact Rat.add_comm _ _
      · rfl
    by_cases hboth : warpCold1 = true ∧ warpCold2 = true
    · simp only [hboth.1, hboth.2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · have hrange_ntie : (-1022 < max ea eb ∧ max ea eb < 1022) ∧
          (sum = 0#64 ∨ (hi ≠ 0#32 ∧ hi ≠ -1#32)) ∧
          (sum = 0#64 → warpCold1 = true ∧ warpCold2 = false) := by
        by_cases hwc1 : warpCold1 = true
        · have hwc2 : warpCold2 = false := by
            cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
          have hnc2 : ufp64AddCold2 a b = false := by
            cases h : ufp64AddCold2 a b; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
          unfold ufp64AddCold2 at hnc2
          simp only [hae, hbe, Exp.sub, Exp.lt, Exp.maxNaN, Exp.absLt, Exp.shiftCount,
            Bool.or_eq_false_iff, Bool.and_eq_false_iff, Bool.not_eq_false'] at hnc2
          have hrange : -1022 < max ea eb ∧ max ea eb < 1022 := by
            rcases hnc2.2 with h | h
            · simp only [decide_eq_true_eq] at h; exact h
            · exfalso; exact absurd (show (Exp.finite (max ea eb) == .negInf) = false from rfl) (by simp [h])
          have hsum_or : sum = 0#64 ∨ (hi ≠ 0#32 ∧ hi ≠ -1#32) := by
            rcases hnc2.1 with h | h
            · exact Or.inr (not_deep_iff (decide_eq_false_iff_not.mp h))
            · left; by_cases hne : sum = 0#64
              · exact hne
              · exfalso
                have h1 : (sum != 0#64) = true := bne_iff_ne.mpr hne
                exact absurd h1 (by change (sum != 0#64) = false at h; rw [h]; decide)
          exact ⟨hrange, hsum_or, fun _ => ⟨hwc1, hwc2⟩⟩
        · have hnc1 : ufp64AddCold1 a b = false := by
            cases h : ufp64AddCold1 a b; rfl; exact absurd (hw1 h) hwc1
          unfold ufp64AddCold1 at hnc1
          simp only [hae, hbe, Exp.sub, Exp.lt, Exp.maxNaN, Exp.absLt, Exp.shiftCount,
            Bool.or_eq_false_iff, Bool.and_eq_false_iff, Bool.not_eq_false'] at hnc1
          have hrange : -1022 < max ea eb ∧ max ea eb < 1022 := by
            have h := hnc1.2; simp only [decide_eq_true_eq] at h; exact h
          have hnd : hi ≠ 0#32 ∧ hi ≠ -1#32 := not_deep_iff (decide_eq_false_iff_not.mp hnc1.1.2)
          refine ⟨hrange, Or.inr hnd, fun hsum0 => ?_⟩
          exfalso; have := congrArg hi32 hsum0; rw [show hi32 0#64 = 0#32 from by decide] at this
          exact hnd.1 this
      dsimp only [Exp.sub, Exp.lt, Exp.maxNaN, Exp.shiftCount]
      by_cases hsum0 : sum = 0#64
      · obtain ⟨hwc1, hwc2⟩ := hrange_ntie.2.2 hsum0
        have hnz_inf : (Exp.finite (max ea eb) == .negInf) = false := rfl
        have hsum0_beq : (sum == 0#64) = true := beq_iff_eq.mpr hsum0
        have hr_zero :
            (if warpCold1 = true then
              if warpCold2 = true then
                ufp64FromDouble ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
              else if (Exp.finite (max ea eb) == .negInf) = true then
                ⟨if (a.m ^^^ b.m).msb = true then kUfp64One else a.m, Exp.finite (max ea eb)⟩
              else if (sum == 0#64) = true then ⟨kUfp64One, .negInf⟩
              else if ((((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) &&
                  !((Exp.finite (ea - eb)).absLt 8)) &&
                  !decide ((hi + 1#32).toNat < 2) &&
                  !(!((Exp.finite (max ea eb)).absLt 1022))) = true then
                if (ptxShlB64 (ptxShrS64 smallM n) n != smallM) = true then
                  ⟨ufp64AddRoundMant sum hi s false, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
                else ⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
              else ⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
            else ⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩) =
            ⟨kUfp64One, .negInf⟩ := by
          simp only [hwc1, hwc2, hnz_inf, hsum0_beq, Bool.false_eq_true, ↓reduceIte]
        change Ufp64.Valid _ ∧ bitsEq (ufp64ToDouble _) _
        rw [hr_zero]
        have hv1 : Ufp64.Valid ⟨kUfp64One, .negInf⟩ := ⟨by decide, by decide, by decide⟩
        have hq0 : (decode (f := Format.binary64) (ufp64ToDouble a)).rat +
            (decode (f := Format.binary64) (ufp64ToDouble b)).rat = 0 := by
          rw [← hq_comm]
          exact add_zero_sum_eq_zero bigM smallM eBig eSmall hbig_p.1 hbig_p.2.1 hsm_p.2.1 hsm_p.2.2
            he_ge n hn_eq hsum0
        refine ⟨hv1, Or.inr ?_⟩
        rw [spec_add_finite hP ha_fin.1 hb_fin.1]; dsimp only
        rw [ite_eq_left hq0, ufp64ToDouble_negInf hv1 rfl]
        have ha_nz : (decode (f := Format.binary64) (ufp64ToDouble a)).isZero = false := ha_fin.2.1
        unfold Spec.sumZeroSign
        rw [ha_nz]; rfl
      · have hnd : hi ≠ 0#32 ∧ hi ≠ -1#32 := by
          rcases hrange_ntie.2.1 with h | h
          · exact absurd h hsum0
          · exact h
        have hnd_deep : decide ((hi + 1#32).toNat < 2) = false :=
          deep_false_of_ne hi hnd.1 hnd.2
        have hrange_t : (Exp.finite (max ea eb)).absLt 1022 = true := by
          simp only [Exp.absLt, decide_eq_true_eq]; exact hrange_ntie.1
        let aligned := ptxShrS64 smallM n
        let tieFix : Bool :=
          warpCold1 &&
          (((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) && !((Exp.finite (ea - eb)).absLt 8)) &&
          (ptxShlB64 aligned n != smallM)
        have hshl_iff := ptxShlB64_sar_ne_iff smallM n hsm_p.1 hsm_p.2.1
        have hhelp := add_finite_nondeep_helper bigM smallM eBig eSmall
          hbig_p.1 hbig_p.2.1 hbig_p.2.2 hsm_p.1 hsm_p.2.1 hsm_p.2.2
          he_ge (by rw [heBig_eq]; exact hrange_ntie.1.1) (by rw [heBig_eq]; exact hrange_ntie.1.2)
          n hn_eq hnd (!tieFix)
          ⟨by intro ⟨htie_t, hrem⟩
              have hne_t : (ptxShlB64 aligned n != smallM) = true := hshl_iff.mpr hrem
              have hge8 : ((Exp.finite (ea - eb)).absLt 8) = false := by
                simp only [Exp.absLt, decide_eq_false_iff_not]
                intro hlt
                exact hrem (rem_zero_of_le8 hsm_p.2.2 (by dsimp [n]; omega))
              have htie_t' : ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = true := htie_t
              have hwc1_t : warpCold1 = true := hw1 (by
                unfold ufp64AddCold1
                rw [hae, hbe]
                dsimp only [Exp.sub, Exp.lt, Exp.maxNaN, Exp.shiftCount]
                rw [Bool.or_eq_true]; left; rw [Bool.or_eq_true]; left
                rw [htie_t', hge8]; rfl)
              dsimp [tieFix]; simp [hwc1_t, htie_t', hge8, hne_t],
           by intro ⟨_, hrem⟩
              have hne_f : (ptxShlB64 aligned n != smallM) = false := by
                cases h : (ptxShlB64 aligned n != smallM); rfl
                exact absurd hrem (hshl_iff.mp h)
              dsimp [tieFix]; simp [hne_f]⟩
        have hsum_ne : (sum == 0#64) = false := beq_false_of_ne hsum0
        have hnz_inf : (Exp.finite (max ea eb) == .negInf) = false := rfl
        have hr_eq :
            (if warpCold1 = true then
              if warpCold2 = true then
                ufp64FromDouble ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
              else if (Exp.finite (max ea eb) == .negInf) = true then
                ⟨if (a.m ^^^ b.m).msb = true then kUfp64One else a.m, Exp.finite (max ea eb)⟩
              else if (sum == 0#64) = true then ⟨kUfp64One, .negInf⟩
              else if ((((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) &&
                  !((Exp.finite (ea - eb)).absLt 8)) &&
                  !decide ((hi + 1#32).toNat < 2) &&
                  !(!((Exp.finite (max ea eb)).absLt 1022))) = true then
                if (ptxShlB64 aligned n != smallM) = true then
                  ⟨ufp64AddRoundMant sum hi s false, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
                else ⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
              else ⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
            else ⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩) =
            ⟨ufp64AddRoundMant sum hi s (!tieFix), .finite (eBig + (2 - (s : Int)))⟩ := by
          rw [add_inline_tie_eq _ _ _ _ _ _ _ _ _ _ _ _ _ hboth hnz_inf hsum_ne hnd_deep hrange_t]
          change (if (!tieFix) = true then
              (⟨ufp64AddRoundMant sum hi s true, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩ : Ufp64)
            else (⟨ufp64AddRoundMant sum hi s false, (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩ : Ufp64)) = _
          cases (!tieFix) <;> simp [Exp.add, heBig_eq]
        change Ufp64.Valid _ ∧ bitsEq (ufp64ToDouble _) _
        rw [hr_eq]
        refine ⟨hhelp.1, Or.inr ?_⟩
        rw [spec_add_finite hP ha_fin.1 hb_fin.1]; dsimp only
        rw [← hq_comm, ite_eq_right hhelp.2.1]
        exact hhelp.2.2.symm
  · -- `(finite ea, negInf)`
    rename_i ea
    by_cases hboth : warpCold1 = true ∧ warpCold2 = true
    · simp only [hboth.1, hboth.2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · have hrange : -1022 < ea ∧ ea < 1022 := by
        by_cases hwc1 : warpCold1 = true
        · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
          have hnc2 : ufp64AddCold2 a b = false := by
            cases h : ufp64AddCold2 a b; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
          unfold ufp64AddCold2 at hnc2
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.and_eq_false_iff,
            Bool.not_eq_false'] at hnc2
          rcases hnc2.2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite ea == .negInf) = false from rfl) (by simp [h])
        · have hnc1 : ufp64AddCold1 a b = false := by
            cases h : ufp64AddCold1 a b; rfl; exact absurd (hw1 h) hwc1
          unfold ufp64AddCold1 at hnc1
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.not_eq_false'] at hnc1
          have h := hnc1.2; simp only [decide_eq_true_eq] at h; exact h
      have hbv : b.m.toInt.natAbs ≤ 2 ^ 61 := by unfold Ufp64.Valid at hb; rw [hbe] at hb; exact hb.2.1
      have hal := sar_huge_zero_or_neg1 b.m Exp.posInf.shiftCount hbv (by decide)
      have hcore := add_finite_plus_zero_core a ea ha hae hrange.1 hrange.2 _ hal true
      have hadd_eq := spec_add_finite_zero_right hP ha hae hb hbe
      have hsum_ne : (a.m + ptxShrS64 b.m Exp.posInf.shiftCount == 0#64) = false := by
        apply beq_false_of_ne; intro h
        have := congrArg hi32 h; rw [show hi32 0#64 = 0#32 from by decide] at this
        exact hcore.1 this
      have hnz : (Exp.finite ea == .negInf) = false := rfl
      by_cases hwc1 : warpCold1 = true
      · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
        have hcore_f := add_finite_plus_zero_core a ea ha hae hrange.1 hrange.2 _ hal false
        simp only [hwc1, hwc2, Exp.sub, Exp.lt, Exp.maxNaN, hnz, hsum_ne,
          Bool.false_eq_true, ↓reduceIte, Exp.add]
        split
        · split
          · exact ⟨hcore_f.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore_f.2.2.2.2)⟩
          · exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
        · exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
      · simp only [hwc1, Exp.sub, Exp.lt, Exp.maxNaN, Bool.false_eq_true, ↓reduceIte, Exp.add]
        exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
  · -- `(negInf, finite eb)`
    rename_i eb
    by_cases hboth : warpCold1 = true ∧ warpCold2 = true
    · simp only [hboth.1, hboth.2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · have hrange : -1022 < eb ∧ eb < 1022 := by
        by_cases hwc1 : warpCold1 = true
        · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
          have hnc2 : ufp64AddCold2 a b = false := by
            cases h : ufp64AddCold2 a b; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
          unfold ufp64AddCold2 at hnc2
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.and_eq_false_iff,
            Bool.not_eq_false'] at hnc2
          rcases hnc2.2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite eb == .negInf) = false from rfl) (by simp [h])
        · have hnc1 : ufp64AddCold1 a b = false := by
            cases h : ufp64AddCold1 a b; rfl; exact absurd (hw1 h) hwc1
          unfold ufp64AddCold1 at hnc1
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.not_eq_false'] at hnc1
          have h := hnc1.2; simp only [decide_eq_true_eq] at h; exact h
      have hav : a.m.toInt.natAbs ≤ 2 ^ 61 := by unfold Ufp64.Valid at ha; rw [hae] at ha; exact ha.2.1
      have hal := sar_huge_zero_or_neg1 a.m Exp.negInf.shiftCount hav (by decide)
      have hcore := add_finite_plus_zero_core b eb hb hbe hrange.1 hrange.2 _ hal true
      have hadd_eq := spec_add_finite_zero_left hP ha hae hb hbe
      have hsum_ne : (b.m + ptxShrS64 a.m Exp.negInf.shiftCount == 0#64) = false := by
        apply beq_false_of_ne; intro h
        have := congrArg hi32 h; rw [show hi32 0#64 = 0#32 from by decide] at this
        exact hcore.1 this
      have hnz : (Exp.finite eb == .negInf) = false := rfl
      by_cases hwc1 : warpCold1 = true
      · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
        have hcore_f := add_finite_plus_zero_core b eb hb hbe hrange.1 hrange.2 _ hal false
        simp only [hwc1, hwc2, Exp.sub, Exp.lt, Exp.maxNaN, hnz, hsum_ne,
          Bool.false_eq_true, ↓reduceIte, Exp.add]
        split
        · split
          · exact ⟨hcore_f.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore_f.2.2.2.2)⟩
          · exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
        · exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
      · simp only [hwc1, Exp.sub, Exp.lt, Exp.maxNaN, Bool.false_eq_true, ↓reduceIte, Exp.add]
        exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
  · -- `(negInf, negInf)`
    have hwc1 : warpCold1 = true := hw1 (by
      unfold ufp64AddCold1; rw [hae, hbe]; simp [Exp.maxNaN, Exp.absLt])
    by_cases hwc2 : warpCold2 = true
    · simp only [hwc1, hwc2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · simp only [hwc1, hwc2, Bool.false_eq_true, ↓reduceIte, Exp.maxNaN, beq_self_eq_true]
      have ha_z := ufp64ToDouble_zero_props ha hae
      have hb_z := ufp64ToDouble_zero_props hb hbe
      have ha_eq : (⟨a.m, .negInf⟩ : Ufp64) = a := by cases a; simp only at hae; subst hae; rfl
      have hv_one : Ufp64.Valid ⟨kUfp64One, .negInf⟩ := ⟨by decide, by decide, by decide⟩
      refine ⟨?_, Or.inr ?_⟩
      · split
        · exact hv_one
        · rw [ha_eq]; exact ha
      · rw [spec_add_finite hP ha_z.1 hb_z.1]; dsimp only
        rw [ha_z.2.2, hb_z.2.2, Rat.add_zero, ite_eq_left rfl, ha_z.2.1, hb_z.2.1]
        unfold Spec.sumZeroSign Value.isZero Value.cls Value.sign
        rw [BitVec.msb_xor]
        cases has : a.m.msb <;> cases hbs : b.m.msb
        · simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true, Bool.and_self]
          rw [ha_eq, ufp64ToDouble_negInf ha hae, has]
        · simp only [Bool.bne_true, Bool.not_false, ↓reduceIte]
          rw [ufp64ToDouble_negInf hv_one rfl]; rfl
        · simp only [Bool.bne_false, ↓reduceIte]
          rw [ufp64ToDouble_negInf hv_one rfl]; rfl
        · simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true, Bool.and_self]
          rw [ha_eq, ufp64ToDouble_negInf ha hae, has]

/-- **`ufp64_add` preserves `Valid`.** -/
theorem ufp64Add_valid (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a b = true → warpCold2 = true) :
    (ufp64Add P a b warpCold1 warpCold2).Valid :=
  (ufp64Add_spec P hP a b ha hb warpCold1 warpCold2 hw1 hw2).1

/-- **`ufp64_add` is bit-exact against `IEEEFloat.Spec.add`.** -/
theorem ufp64Add_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a b = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64Add P a b warpCold1 warpCold2))
           ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) :=
  (ufp64Add_spec P hP a b ha hb warpCold1 warpCold2 hw1 hw2).2

/-! ## Top-level theorems for `ufp64Sub` -/

private theorem neg_valid {b : Ufp64} (hb : b.Valid) : (⟨-b.m, b.exp⟩ : Ufp64).Valid := by
  unfold Ufp64.Valid at hb ⊢
  cases he : b.exp
  · rw [he] at hb; dsimp only at hb ⊢
    have hneg_i : (-b.m).toInt = -b.m.toInt := by
      rw [BitVec.toInt_neg]; exact Int.bmod_eq_of_le (by omega) (by omega)
    have habs : (-b.m).toInt.natAbs = b.m.toInt.natAbs := by rw [hneg_i, Int.natAbs_neg]
    have hlow : (-b.m &&& 0xFF#64) = 0#64 :=
      (ufp64_low8_zero_iff (-b.m)).mpr (by rw [habs]; exact (ufp64_low8_zero_iff b.m).mp hb.2.2.1)
    rw [habs]
    exact ⟨hb.1, hb.2.1, hlow, hb.2.2.2.1, hb.2.2.2.2.1, hb.2.2.2.2.2.1, hb.2.2.2.2.2.2⟩
  · rw [he] at hb; dsimp only at hb ⊢
    have hneg_i : (-b.m).toInt = -b.m.toInt := by
      rw [BitVec.toInt_neg]; exact Int.bmod_eq_of_le (by omega) (by omega)
    have habs : (-b.m).toInt.natAbs = b.m.toInt.natAbs := by rw [hneg_i, Int.natAbs_neg]
    have hlow : (-b.m &&& 0xFF#64) = 0#64 :=
      (ufp64_low8_zero_iff (-b.m)).mpr (by rw [habs]; exact (ufp64_low8_zero_iff b.m).mp hb.2.2)
    rw [habs]; exact ⟨hb.1, hb.2.1, hlow⟩
  · rw [he] at hb; dsimp only at hb ⊢
    have hneg_i : (-b.m).toInt = -b.m.toInt := by
      rw [BitVec.toInt_neg]; exact Int.bmod_eq_of_le (by omega) (by omega)
    have habs : (-b.m).toInt.natAbs = b.m.toInt.natAbs := by rw [hneg_i, Int.natAbs_neg]
    have hlow : (-b.m &&& 0xFF#64) = 0#64 :=
      (ufp64_low8_zero_iff (-b.m)).mpr (by rw [habs]; exact (ufp64_low8_zero_iff b.m).mp hb.2.2)
    rw [habs]; exact ⟨hb.1, hb.2.1, hlow⟩
  · trivial

private theorem ufp64ToDouble_neg_eq {b : Ufp64} (hb : b.Valid) (hnn : b.exp ≠ .nan) :
    ufp64ToDouble ⟨-b.m, b.exp⟩ = Spec.neg Format.binary64 (ufp64ToDouble b) := by
  have hbv : (⟨-b.m, b.exp⟩ : Ufp64).Valid := neg_valid hb
  have hb_abs : 2 ^ 60 ≤ b.m.toInt.natAbs ∧ b.m.toInt.natAbs ≤ 2 ^ 61 := by
    unfold Ufp64.Valid at hb; cases he : b.exp <;> rw [he] at hb
    · exact ⟨hb.1, hb.2.1⟩
    · exact ⟨hb.1, hb.2.1⟩
    · exact ⟨hb.1, hb.2.1⟩
    · exact absurd he hnn
  have hneg_i : (-b.m).toInt = -b.m.toInt := by
    rw [BitVec.toInt_neg]; exact Int.bmod_eq_of_le (by omega) (by omega)
  have hmsb : (-b.m).msb = !b.m.msb := by
    rw [BitVec.msb_eq_toInt, BitVec.msb_eq_toInt, hneg_i]
    by_cases h : b.m.toInt < 0 <;> simp [h] <;> omega
  cases he : b.exp
  · rename_i eb
    have hbv' : (⟨-b.m, .finite eb⟩ : Ufp64).Valid := by rwa [← he]
    have hb_fin := ufp64ToDouble_finite_isFinite hb he
    have hbv_fin := ufp64ToDouble_finite_isFinite hbv' rfl
    have h1 := roundBits_exact_bits (ufp64ToDouble ⟨-b.m, .finite eb⟩) hbv_fin.1 hbv_fin.2.1
    have h2 := roundBits_exact_bits (ufp64ToDouble b) hb_fin.1 hb_fin.2.1
    have hrat_neg : (decode (f := Format.binary64) (ufp64ToDouble ⟨-b.m, .finite eb⟩)).rat =
        -(decode (f := Format.binary64) (ufp64ToDouble b)).rat := by
      rw [ufp64ToDouble_rat hbv' rfl, ufp64ToDouble_rat hb he, hneg_i, Rat.intCast_neg]; grind
    have hrat_nz : (decode (f := Format.binary64) (ufp64ToDouble b)).rat ≠ 0 := by
      rw [ufp64ToDouble_rat hb he]
      have h1' : (b.m.toInt : Rat) ≠ 0 := by
        intro h; have : b.m.toInt = 0 := Rat.intCast_inj.mp (by simpa using h); omega
      have h2' := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (eb - 60))
      grind
    rw [← h1, hrat_neg, RoundInterval.roundBits_ne_neg Format.binary64_wf hrat_nz, h2]
  · have hbv' : (⟨-b.m, .negInf⟩ : Ufp64).Valid := by rwa [← he]
    rw [ufp64ToDouble_negInf hbv' rfl, ufp64ToDouble_negInf hb he, hmsb]
    cases b.m.msb <;> rfl
  · have hbv' : (⟨-b.m, .posInf⟩ : Ufp64).Valid := by rwa [← he]
    rw [ufp64ToDouble_posInf hbv' rfl, ufp64ToDouble_posInf hb he, hmsb]
    cases b.m.msb <;> rfl
  · exact absurd he hnn

private theorem spec_sub_eq_add_neg {P : Policy} (hP : StdPolicy P)
    (x y : Bits Format.binary64) :
    bitsEq ((Spec.add P Format.binary64 .nearestEven x (Spec.neg Format.binary64 y)).1)
           ((Spec.sub P Format.binary64 .nearestEven x y).1) := by
  have hdec_neg : decode (f := Format.binary64) (Spec.neg Format.binary64 y) =
      (decode (f := Format.binary64) y).negate := RoundInterval.decode_neg y
  have hnan_iff : Bits.isNaN (f := Format.binary64) (Spec.neg Format.binary64 y) =
      Bits.isNaN (f := Format.binary64) y := by
    unfold Bits.isNaN; rw [hdec_neg]; cases decode y <;> rfl
  by_cases hnan : Bits.isNaN (f := Format.binary64) x = true ∨ Bits.isNaN (f := Format.binary64) y = true
  · have h1 : Bits.isNaN (f := Format.binary64)
        (Spec.add P Format.binary64 .nearestEven x (Spec.neg Format.binary64 y)).1 = true := by
      unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only
      obtain ⟨r, hr, hrin⟩ := hP.nan2_some x (Spec.neg Format.binary64 y) (by rwa [hnan_iff])
      rw [hr]; exact hrin
    have h2 : Bits.isNaN (f := Format.binary64)
        (Spec.sub P Format.binary64 .nearestEven x y).1 = true := by
      unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only
      obtain ⟨r, hr, hrin⟩ := hP.nan2_some x y hnan
      rw [hr]; exact hrin
    exact bitsEq_of_isNaN h1 h2
  · have hx_nn : Bits.isNaN (f := Format.binary64) x = false := by
      cases h : Bits.isNaN (f := Format.binary64) x; rfl; exact absurd (Or.inl h) hnan
    have hy_nn : Bits.isNaN (f := Format.binary64) y = false := by
      cases h : Bits.isNaN (f := Format.binary64) y; rfl; exact absurd (Or.inr h) hnan
    have hyx_nn : Bits.isNaN (f := Format.binary64) (Spec.neg Format.binary64 y) = false := by
      rw [hnan_iff, hy_nn]
    unfold Spec.add Spec.sub Policy.unpack2
    rw [hP.no_flush_in]; dsimp only
    rw [hP.nan_lawful.nan2_none x (Spec.neg Format.binary64 y) hx_nn hyx_nn,
        hP.nan_lawful.nan2_none x y hx_nn hy_nn]
    dsimp only
    rw [hdec_neg]
    cases hdx : decode x with
    | nan _ _ => exfalso; unfold Bits.isNaN at hx_nn; rw [hdx] at hx_nn; cases hx_nn
    | inf sx =>
      cases hdy : decode y with
      | nan _ _ => exfalso; unfold Bits.isNaN at hy_nn; rw [hdy] at hy_nn; cases hy_nn
      | inf sy =>
        dsimp only [Value.negate]
        cases sx <;> cases sy
        · exact bitsEq_of_isNaN (stdPolicy_invalid_isNaN hP) (stdPolicy_invalid_isNaN hP)
        · exact bitsEq_refl _
        · exact bitsEq_refl _
        · exact bitsEq_of_isNaN (stdPolicy_invalid_isNaN hP) (stdPolicy_invalid_isNaN hP)
      | finite _ _ _ => exact bitsEq_refl _
    | finite sx bx mx =>
      cases hdy : decode y with
      | nan _ _ => exfalso; unfold Bits.isNaN at hy_nn; rw [hdy] at hy_nn; cases hy_nn
      | inf _ => exact bitsEq_refl _
      | finite sy by_ my =>
        dsimp only [Value.negate]
        apply Or.inr
        rw [stdPolicy_finite_fst hP, stdPolicy_finite_fst hP]
        have hrat_neg : (Value.finite (!sy) by_ my : Value Format.binary64).rat =
            -(Value.finite sy by_ my : Value Format.binary64).rat := by
          unfold Value.rat Value.toRat? Value.signRat Value.sig Value.qexp
          cases sy <;> simp only [Bool.not_false, Bool.not_true, Bool.false_eq_true,
            ↓reduceIte, Option.getD_some] <;> grind
        have hsub_eq : (Value.finite sx bx mx : Value Format.binary64).rat +
            -(Value.finite sy by_ my : Value Format.binary64).rat =
            (Value.finite sx bx mx : Value Format.binary64).rat -
            (Value.finite sy by_ my : Value Format.binary64).rat := by grind
        rw [hrat_neg, hsub_eq]

/-- **`ufp64_sub` preserves `Valid`.** -/
theorem ufp64Sub_valid (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a ⟨-b.m, b.exp⟩ = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a ⟨-b.m, b.exp⟩ = true → warpCold2 = true) :
    (ufp64Sub P a b warpCold1 warpCold2).Valid :=
  ufp64Add_valid P hP a ⟨-b.m, b.exp⟩ ha (neg_valid hb) warpCold1 warpCold2 hw1 hw2

/-- **`ufp64_sub` is bit-exact against `IEEEFloat.Spec.sub`.** -/
theorem ufp64Sub_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a ⟨-b.m, b.exp⟩ = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a ⟨-b.m, b.exp⟩ = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64Sub P a b warpCold1 warpCold2))
           ((Spec.sub P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  have h1 := ufp64Add_correct P hP a ⟨-b.m, b.exp⟩ ha (neg_valid hb) warpCold1 warpCold2 hw1 hw2
  by_cases hnan : b.exp = .nan
  · have hbn : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = true := by
      rw [ufp64ToDouble_nan hnan]; decide
    have hbn' : Bits.isNaN (f := Format.binary64) (ufp64ToDouble ⟨-b.m, b.exp⟩) = true := by
      rw [ufp64ToDouble_nan (u := ⟨-b.m, b.exp⟩) hnan]; decide
    have hadd_nan : Bits.isNaN (f := Format.binary64)
        (Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble ⟨-b.m, b.exp⟩)).1 = true := by
      unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only
      obtain ⟨r, hr, hrin⟩ := hP.nan2_some (ufp64ToDouble a) (ufp64ToDouble ⟨-b.m, b.exp⟩) (Or.inr hbn')
      rw [hr]; exact hrin
    have hsub_nan : Bits.isNaN (f := Format.binary64)
        (Spec.sub P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 = true := by
      unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only
      obtain ⟨r, hr, hrin⟩ := hP.nan2_some (ufp64ToDouble a) (ufp64ToDouble b) (Or.inr hbn)
      rw [hr]; exact hrin
    exact bitsEq_trans h1 (bitsEq_of_isNaN hadd_nan hsub_nan)
  · rw [ufp64ToDouble_neg_eq hb hnan] at h1
    exact bitsEq_trans h1 (spec_sub_eq_add_neg hP (ufp64ToDouble a) (ufp64ToDouble b))

/-! ## Top-level theorems for `ufp64AddCancelling` -/

/-- Exact warp-uniform cold predicate 1 for `ufp64_add_cancelling`. -/
def ufp64AddCancellingCold1 (a b : Ufp64) : Bool :=
  let diff := a.exp.sub b.exp
  let swap := a.exp.lt b.exp || (a.exp.eq b.exp && decide ((hi32 a.m).toInt < (hi32 b.m).toInt))
  let small := if swap then a.m else b.m
  let n := diff.shiftCount
  let aligned := ptxShrS64 small n
  let sum := (if swap then b.m else a.m) + aligned
  let e := a.exp.maxNaN b.exp
  let hi := hi32 sum
  let deep : Bool := decide ((hi + 1#32).toNat < 2)
  let amt := ptxBfindShiftAmtS32 (if deep then lo32 (ptxShrS64 sum 1) else hi)
  let s : Nat := ((BitVec.ofNat 32 (min amt.toNat 32)) + (if deep then 30#32 else 0xFFFFFFFF#32)).toNat
  let m := ptxShlB64 sum s + 0x200#64
  let tie := (lo32 m &&& 1023#32) == 0#32
  let inexact_tie := tie && !(diff.absLt 8)
  let range := !(e.absLt 1022) && (e != .negInf)
  inexact_tie || range

/-- Exact warp-uniform cold predicate 2 for `ufp64_add_cancelling`. -/
def ufp64AddCancellingCold2 (a b : Ufp64) : Bool :=
  let e := a.exp.maxNaN b.exp
  !(e.absLt 1022) && (e != .negInf)

private theorem cancelling_s_nondeep (hi : BitVec 32) (h0 : hi ≠ 0#32) (hm1 : hi ≠ -1#32) :
    ((BitVec.ofNat 32 (min (ptxBfindShiftAmtS32 hi).toNat 32)) + 0xFFFFFFFF#32).toNat =
    ufp64NormShift hi := by
  have hspec := ptxBfindShiftAmtS32_spec hi h0 hm1
  have hk_lo := hspec.1
  have hk_hi := hspec.2.1
  rw [Nat.min_eq_left (by omega)]
  unfold ufp64NormShift
  rw [BitVec.toNat_add, BitVec.toNat_sub, BitVec.toNat_ofNat]
  have hff : (0xFFFFFFFF#32).toNat = 2 ^ 32 - 1 := by decide
  have h1 : (1#32).toNat = 1 := by decide
  have hlt := (ptxBfindShiftAmtS32 hi).isLt
  rw [hff, h1]; omega

private theorem cancelling_norm_bounds (bigM smallM : BitVec 64) (n : Nat)
    (hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hbig_low : (bigM &&& 0xFF#64) = 0#64)
    (hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61) (hsm_low : (smallM &&& 0xFF#64) = 0#64)
    (hsum_nz : bigM + ptxShrS64 smallM n ≠ 0#64) :
    let sum := bigM + ptxShrS64 smallM n
    let hi := hi32 sum
    let deep : Bool := decide ((hi + 1#32).toNat < 2)
    let amt := ptxBfindShiftAmtS32 (if deep then lo32 (ptxShrS64 sum 1) else hi)
    let s : Nat := ((BitVec.ofNat 32 (min amt.toNat 32)) + (if deep then 30#32 else 0xFFFFFFFF#32)).toNat
    s < 64 ∧ s ≤ 56 ∧
    ((hi.toInt ≥ 0 ∧ sum.toInt > 0 ∧ (2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int) ∧ (s = 0 → sum.toInt = (2 ^ 62 : Int))) ∨
     (hi.toInt < 0 ∧ sum.toInt < 0 ∧ -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int) ∧ 1 ≤ s)) := by
  intro sum hi deep amt s
  have hsum_b := add_sar_bounds bigM smallM n hbig_hi hsm_hi
  by_cases hd : deep = true
  · have hdeep_b : -(2 ^ 32 : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ 32 : Int) :=
      (hi32_zero_or_neg1_iff sum).mp ((deep_iff hi).mp (of_decide_eq_true hd))
    have hsar := ptxShrS64_eq_ediv smallM n (by omega) (by omega)
    have hsum_i : sum.toInt = bigM.toInt + smallM.toInt / (2 ^ n : Int) := by
      have hge1 : (1 : Int) ≤ (2 ^ n : Int) := int_two_pow_le (Nat.zero_le n)
      have h2n := int_two_pow_pos n
      have hal1 : -(2 ^ 61 : Int) ≤ smallM.toInt / (2 ^ n : Int) :=
        Int.le_ediv_of_mul_le h2n (by
          have := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 61 : Int) ≤ 0) hge1; omega)
      have hal2 : smallM.toInt / (2 ^ n : Int) ≤ 2 ^ 61 :=
        Int.ediv_le_of_le_mul h2n (by
          have := Int.mul_le_mul_of_nonneg_left hge1 (by omega : (0 : Int) ≤ 2 ^ 61); omega)
      dsimp [sum]; rw [bv64_add_toInt (by rw [hsar]; omega) (by rw [hsar]; omega), hsar]
    have hn_le1 : n ≤ 1 := by
      by_cases h2 : 2 ≤ n
      · exfalso; have := sar_ge2_bounds smallM n hsm_hi h2; omega
      · omega
    have h128_sum : 128 ∣ sum.toInt.natAbs := by
      have hbig128 : (128 : Int) ∣ bigM.toInt :=
        int_two_pow_dvd_of_nat (Nat.dvd_trans (by decide : 2 ^ 7 ∣ 256) ((ufp64_low8_zero_iff bigM).mp hbig_low))
      have hal128 : (128 : Int) ∣ (smallM.toInt / (2 ^ n : Int)) := by
        rcases int_two_pow_dvd_of_nat (k := 8) ((ufp64_low8_zero_iff smallM).mp hsm_low) with ⟨c, hc⟩
        by_cases hn0 : n = 0
        · rw [hn0, hc]; exact ⟨2 * c, by omega⟩
        · have hn1 : n = 1 := by omega
          rw [hn1, hc]; exact ⟨c, by omega⟩
      have hdvd : (128 : Int) ∣ sum.toInt := by rw [hsum_i]; exact Int.dvd_add hbig128 hal128
      rcases hdvd with ⟨c, hc⟩; exact ⟨c.natAbs, by omega⟩
    have hsum_nz' : sum.toInt ≠ 0 := by
      intro h; apply hsum_nz; exact BitVec.eq_of_toInt_eq (by rw [h]; decide)
    have hnd := norm_deep_bounds sum hdeep_b h128_sum hsum_nz'
    have hs_eq : s = ((BitVec.ofNat 32 (min (ptxBfindShiftAmtS32 (lo32 (ptxShrS64 sum 1))).toNat 32)) + 30#32).toNat := by
      dsimp only [s, amt]; rw [hd]; simp only [↓reduceIte]
    rw [hs_eq]
    have hge30 := hnd.1
    have hle56 := hnd.2.1
    refine ⟨Nat.lt_of_le_of_lt hle56 (by decide), hle56, ?_⟩
    rcases hnd.2.2 with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
    · exact Or.inl ⟨h1, h2, h3, h4, fun h => absurd h (Nat.ne_of_gt (Nat.lt_of_lt_of_le (by decide : 0 < 31) hge30))⟩
    · exact Or.inr ⟨h1, h2, h3, h4, Nat.le_trans (by decide : 1 ≤ 31) hge30⟩
  · have hnd_hi := not_deep_iff (fun h => hd (decide_eq_true h))
    have hs_eq : s = ufp64NormShift hi := by
      dsimp only [s, amt]; rw [ite_eq_right hd, ite_eq_right hd]
      exact cancelling_s_nondeep hi hnd_hi.1 hnd_hi.2
    have hnb := norm_nondeep_bounds sum hsum_b.1 hsum_b.2 hnd_hi.1 hnd_hi.2
    rw [hs_eq]
    have hle30 : ufp64NormShift hi ≤ 30 := hnb.1
    refine ⟨Nat.lt_of_le_of_lt hle30 (by decide), Nat.le_trans hle30 (by decide), ?_⟩
    rcases hnb.2 with ⟨h1, h2, h3, h4, h5⟩ | ⟨h1, h2, h3, h4, h5⟩
    · exact Or.inl ⟨Int.le_of_lt h1, h2, h3, h4, h5⟩
    · exact Or.inr ⟨h1, h2, h3, h4, h5⟩

private theorem cancelling_bigM_msb (am bm : BitVec 64)
    (_ha_lo : 2 ^ 60 ≤ am.toInt.natAbs) (_hb_lo : 2 ^ 60 ≤ bm.toInt.natAbs) :
    (if decide ((hi32 am).toInt < (hi32 bm).toInt) then bm else am).msb = (am.msb && bm.msb) := by
  have hha := hi32_toInt am; have hhb := hi32_toInt bm
  rw [BitVec.msb_eq_toInt, BitVec.msb_eq_toInt, BitVec.msb_eq_toInt]
  by_cases ha_n : am.toInt < 0 <;> by_cases hb_n : bm.toInt < 0
  · split <;> simp [ha_n, hb_n]
  · have hlt : (hi32 am).toInt < (hi32 bm).toInt := by omega
    simp [hlt, ha_n, hb_n]
  · have hnlt : ¬((hi32 am).toInt < (hi32 bm).toInt) := by omega
    simp [hnlt, ha_n, hb_n]
  · split <;> simp [ha_n, hb_n]

/-- Core lemma for `ufp64_add_cancelling` on two signed zeros (`a.exp = b.exp = .negInf`). -/
private theorem cancelling_two_zeros_core (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hae : a.exp = .negInf) (hbe : b.exp = .negInf)
    (n : Nat) (hn : 64 ≤ n) :
    let swap := decide ((hi32 a.m).toInt < (hi32 b.m).toInt)
    let small := if swap then a.m else b.m
    let bigM := if swap then b.m else a.m
    let aligned := ptxShrS64 small n
    let sum := bigM + aligned
    let hi := hi32 sum
    let deep : Bool := decide ((hi + 1#32).toNat < 2)
    let amt := ptxBfindShiftAmtS32 (if deep then lo32 (ptxShrS64 sum 1) else hi)
    let s : Nat := ((BitVec.ofNat 32 (min amt.toNat 32)) + (if deep then 30#32 else 0xFFFFFFFF#32)).toNat
    let rmTie := ufp64AddRoundMant sum hi s true
    let r : Ufp64 :=
      ⟨makeI64 (lo32 rmTie) (if (sum == 0#64) then 0x10000000#32 else hi32 rmTie),
       if (sum == 0#64) then .negInf else .negInf⟩
    deep = false ∧ (sum == 0#64) = false ∧
    ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = false ∧
    r.Valid ∧
    r.m.msb = (a.m.msb && b.m.msb) := by
  intro swap small bigM aligned sum hi deep amt s rmTie r
  unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
  have hbig_valid : (⟨bigM, .finite 0⟩ : Ufp64).Valid := by
    unfold Ufp64.Valid; dsimp only [bigM]
    split
    · exact ⟨hb.1, hb.2.1, hb.2.2, by omega, by omega, fun h => by omega, fun h => by omega⟩
    · exact ⟨ha.1, ha.2.1, ha.2.2, by omega, by omega, fun h => by omega, fun h => by omega⟩
  have hsm_hi : small.toInt.natAbs ≤ 2 ^ 61 := by
    dsimp only [small]; split
    · exact ha.2.1
    · exact hb.2.1
  have hal := sar_huge_zero_or_neg1 small n hsm_hi hn
  have hcore := add_finite_plus_zero_core ⟨bigM, .finite 0⟩ 0 hbig_valid rfl (by decide) (by decide) aligned hal true
  have hdeep_f : deep = false := by
    dsimp only [deep]; rw [decide_eq_false_iff_not, deep_iff]
    intro h; rcases h with h | h; exact hcore.1 h; exact hcore.2.1 h
  have hs_eq : s = ufp64NormShift hi := by
    dsimp only [s, amt]; rw [hdeep_f]; simp only [Bool.false_eq_true, ↓reduceIte]
    exact cancelling_s_nondeep hi hcore.1 hcore.2.1
  have hsum_ne : (sum == 0#64) = false := by
    apply beq_false_of_ne; intro h
    have := congrArg hi32 h; rw [show hi32 0#64 = 0#32 from by decide] at this
    exact hcore.1 this
  have htie_f : ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = false := by
    rw [hs_eq]; exact hcore.2.2.1
  have hr_eq : r = ⟨ufp64AddRoundMant sum hi (ufp64NormShift hi) true, .negInf⟩ := by
    dsimp only [r, rmTie]; rw [hsum_ne, hs_eq]; simp only [Bool.false_eq_true, ↓reduceIte, makeI64_split]
  have hrv := hcore.2.2.2.1
  unfold Ufp64.Valid at hrv; dsimp only at hrv
  have hr_valid : r.Valid := by
    rw [hr_eq]; unfold Ufp64.Valid; dsimp only; exact ⟨hrv.1, hrv.2.1, hrv.2.2.1⟩
  have hrm_msb : r.m.msb = bigM.msb := by
    have h1 := ufp64ToDouble_finite_isFinite hcore.2.2.2.1 rfl
    have h2 := ufp64ToDouble_finite_isFinite hbig_valid rfl
    have heq := hcore.2.2.2.2
    rw [heq] at h1
    rw [hr_eq]; exact h1.2.2.symm.trans h2.2.2
  have hbig_msb : bigM.msb = (a.m.msb && b.m.msb) :=
    cancelling_bigM_msb a.m b.m ha.1 hb.1
  exact ⟨hdeep_f, hsum_ne, htie_f, hr_valid, hrm_msb.trans hbig_msb⟩

/-- **`ufp64_add_cancelling` preserves `Valid` AND is bit-exact against `IEEEFloat.Spec.add`!** -/
theorem ufp64AddCancelling_spec (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCancellingCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCancellingCold2 a b = true → warpCold2 = true) :
    (ufp64AddCancelling P a b warpCold1 warpCold2).Valid ∧
    bitsEq (ufp64ToDouble (ufp64AddCancelling P a b warpCold1 warpCold2))
           ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  by_cases hin : a.exp = .posInf ∨ a.exp = .nan ∨ b.exp = .posInf ∨ b.exp = .nan
  · have hmax := exp_maxNaN_inf_or_nan hin
    have hwc1 : warpCold1 = true := hw1 (by
      unfold ufp64AddCancellingCold1; dsimp only; rw [Bool.or_eq_true]; right
      rcases hmax with hm | hm <;> rw [hm] <;> rfl)
    have hwc2 : warpCold2 = true := hw2 (by
      unfold ufp64AddCancellingCold2; dsimp only
      rcases hmax with hm | hm <;> rw [hm] <;> rfl)
    unfold ufp64AddCancelling; simp only [hwc1, hwc2, ↓reduceIte]
    exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  unfold ufp64AddCancelling
  cases hae : a.exp <;> cases hbe : b.exp
  any_goals (exfalso; apply hin; simp [hae, hbe]; done)
  · -- `(finite ea, finite eb)`
    rename_i ea eb
    by_cases hboth : warpCold1 = true ∧ warpCold2 = true
    · simp only [hboth.1, hboth.2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · have ha_fin := ufp64ToDouble_finite_isFinite ha hae
      have hb_fin := ufp64ToDouble_finite_isFinite hb hbe
      have ha_rat := ufp64ToDouble_rat ha hae
      have hb_rat := ufp64ToDouble_rat hb hbe
      unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
      let swap : Bool := decide (ea < eb) || (decide (ea = eb) && decide ((hi32 a.m).toInt < (hi32 b.m).toInt))
      let bigM := if swap then b.m else a.m
      let smallM := if swap then a.m else b.m
      let eBig := if swap then eb else ea
      let eSmall := if swap then ea else eb
      let n : Nat := (ea - eb).natAbs
      let aligned := ptxShrS64 smallM n
      let sum := bigM + aligned
      let hi := hi32 sum
      let deep : Bool := decide ((hi + 1#32).toNat < 2)
      let amt := ptxBfindShiftAmtS32 (if deep then lo32 (ptxShrS64 sum 1) else hi)
      let s : Nat := ((BitVec.ofNat 32 (min amt.toNat 32)) + (if deep then 30#32 else 0xFFFFFFFF#32)).toNat
      have heBig_eq : eBig = max ea eb := by
        dsimp [eBig, swap]
        by_cases hlt : ea < eb
        · simp [hlt]; omega
        · by_cases heq : ea = eb
          · subst heq; split <;> simp
          · simp [hlt, heq]; omega
      have he_ge : eSmall ≤ eBig := by
        dsimp [eBig, eSmall, swap]
        by_cases hlt : ea < eb
        · simp [hlt]; omega
        · by_cases heq : ea = eb
          · subst heq; split <;> omega
          · simp [hlt, heq]; omega
      have hn_eq : n = (eBig - eSmall).toNat := by
        dsimp [n, eBig, eSmall, swap]
        by_cases hlt : ea < eb
        · simp [hlt]; omega
        · by_cases heq : ea = eb
          · subst heq; split <;> simp
          · simp [hlt, heq]; omega
      have hbig_p : 2 ^ 60 ≤ bigM.toInt.natAbs ∧ bigM.toInt.natAbs ≤ 2 ^ 61 ∧ (bigM &&& 0xFF#64) = 0#64 := by
        dsimp [bigM]; split
        · exact ⟨hb.1, hb.2.1, hb.2.2.1⟩
        · exact ⟨ha.1, ha.2.1, ha.2.2.1⟩
      have hsm_p : 2 ^ 60 ≤ smallM.toInt.natAbs ∧ smallM.toInt.natAbs ≤ 2 ^ 61 ∧ (smallM &&& 0xFF#64) = 0#64 := by
        dsimp [smallM]; split
        · exact ⟨ha.1, ha.2.1, ha.2.2.1⟩
        · exact ⟨hb.1, hb.2.1, hb.2.2.1⟩
      have hq_comm : (bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) +
          (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60) =
          (decode (f := Format.binary64) (ufp64ToDouble a)).rat +
          (decode (f := Format.binary64) (ufp64ToDouble b)).rat := by
        rw [ha_rat, hb_rat]; dsimp [bigM, smallM, eBig, eSmall]; split
        · exact Rat.add_comm _ _
        · rfl
      have hrange : -1022 < max ea eb ∧ max ea eb < 1022 := by
        by_cases hwc1 : warpCold1 = true
        · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
          have hnc2 : ufp64AddCancellingCold2 a b = false := by
            cases h : ufp64AddCancellingCold2 a b; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
          unfold ufp64AddCancellingCold2 at hnc2
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.and_eq_false_iff, Bool.not_eq_false'] at hnc2
          rcases hnc2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite (max ea eb) != .negInf) = true from rfl) (by rw [h]; decide)
        · have hnc1 : ufp64AddCancellingCold1 a b = false := by
            cases h : ufp64AddCancellingCold1 a b; rfl; exact absurd (hw1 h) hwc1
          unfold ufp64AddCancellingCold1 at hnc1
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.and_eq_false_iff,
            Bool.not_eq_false'] at hnc1
          rcases hnc1.2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite (max ea eb) != .negInf) = true from rfl) (by rw [h]; decide)
      dsimp only [Exp.sub, Exp.lt, Exp.eq, Exp.maxNaN, Exp.shiftCount]
      by_cases hsum0 : sum = 0#64
      · have hhi0 : hi = 0#32 := by dsimp [hi]; rw [hsum0]; decide
        have hshl0 : ptxShlB64 0#64 s = 0#64 := by
          apply BitVec.eq_of_toNat_eq; rw [ptxShlB64_toNat]; simp
        have htie_f : ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = false := by
          rw [hsum0, hshl0]; decide
        have hrlo0 : lo32 (ufp64AddRoundMant sum hi s true) = 0#32 := by
          unfold ufp64AddRoundMant; rw [hsum0, hhi0, hshl0]; decide
        have hm_one : makeI64 (lo32 (ufp64AddRoundMant sum hi s true)) 0x10000000#32 = kUfp64One := by
          rw [hrlo0]; decide
        have hq0 : (decode (f := Format.binary64) (ufp64ToDouble a)).rat +
            (decode (f := Format.binary64) (ufp64ToDouble b)).rat = 0 := by
          rw [← hq_comm]
          exact add_zero_sum_eq_zero bigM smallM eBig eSmall hbig_p.1 hbig_p.2.1 hsm_p.2.1 hsm_p.2.2
            he_ge n hn_eq hsum0
        have hres :
            (if warpCold1 = true then
              if warpCold2 = true then
                ufp64FromDouble ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
              else
                if (((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) &&
                    !((Exp.finite (ea - eb)).absLt 8)) && (ptxShlB64 aligned n != smallM) then
                  ⟨ufp64AddRoundMant sum hi s false,
                    if (sum == 0#64) = true then .negInf else (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
                else
                  ⟨makeI64 (lo32 (ufp64AddRoundMant sum hi s true))
                      (if (sum == 0#64) = true then 0x10000000#32 else hi32 (ufp64AddRoundMant sum hi s true)),
                    if (sum == 0#64) = true then .negInf else (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
            else
              ⟨makeI64 (lo32 (ufp64AddRoundMant sum hi s true))
                  (if (sum == 0#64) = true then 0x10000000#32 else hi32 (ufp64AddRoundMant sum hi s true)),
                if (sum == 0#64) = true then .negInf else (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩ : Ufp64) =
            ⟨kUfp64One, .negInf⟩ := by
          have hsum_beq : (sum == 0#64) = true := beq_iff_eq.mpr hsum0
          by_cases hwc1 : warpCold1 = true
          · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
            simp only [hwc1, hwc2, htie_f, Bool.false_and, Bool.false_eq_true, ↓reduceIte,
              hsum_beq, hm_one]
          · simp only [hwc1, Bool.false_eq_true, ↓reduceIte, hsum_beq, hm_one]
        change Ufp64.Valid _ ∧ bitsEq (ufp64ToDouble _) _
        have hv1 : Ufp64.Valid ⟨kUfp64One, .negInf⟩ := ⟨by decide, by decide, by decide⟩
        rw [hres]
        refine ⟨hv1, Or.inr ?_⟩
        rw [spec_add_finite hP ha_fin.1 hb_fin.1]; dsimp only
        rw [ite_eq_left hq0, ufp64ToDouble_negInf hv1 rfl]
        have ha_nz : (decode (f := Format.binary64) (ufp64ToDouble a)).isZero = false := ha_fin.2.1
        unfold Spec.sumZeroSign
        rw [ha_nz]; rfl
      · have hsum_ne : (sum == 0#64) = false := beq_false_of_ne hsum0
        have hnorm_s := cancelling_norm_bounds bigM smallM n hbig_p.1 hbig_p.2.1 hbig_p.2.2
          hsm_p.2.1 hsm_p.2.2 hsum0
        let tieFix : Bool :=
          warpCold1 &&
          (((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) && !((Exp.finite (ea - eb)).absLt 8)) &&
          (ptxShlB64 aligned n != smallM)
        have hres :
            (if warpCold1 = true then
              if warpCold2 = true then
                ufp64FromDouble ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
              else
                if (((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) &&
                    !((Exp.finite (ea - eb)).absLt 8)) && (ptxShlB64 aligned n != smallM) then
                  ⟨ufp64AddRoundMant sum hi s false,
                    if (sum == 0#64) = true then .negInf else (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
                else
                  ⟨makeI64 (lo32 (ufp64AddRoundMant sum hi s true))
                      (if (sum == 0#64) = true then 0x10000000#32 else hi32 (ufp64AddRoundMant sum hi s true)),
                    if (sum == 0#64) = true then .negInf else (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩
            else
              ⟨makeI64 (lo32 (ufp64AddRoundMant sum hi s true))
                  (if (sum == 0#64) = true then 0x10000000#32 else hi32 (ufp64AddRoundMant sum hi s true)),
                if (sum == 0#64) = true then .negInf else (Exp.finite (max ea eb)).add (.finite (2 - (s : Int)))⟩ : Ufp64) =
            ⟨ufp64AddRoundMant sum hi s (!tieFix), .finite (eBig + (2 - (s : Int)))⟩ := by
          dsimp [tieFix]
          by_cases hwc1 : warpCold1 = true
          · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
            simp only [hwc1, hwc2, hsum_ne, Bool.false_eq_true, ↓reduceIte, makeI64_split, Exp.add,
              heBig_eq, Bool.true_and]
            split <;> rename_i hc <;> simp [hc]
          · simp only [hwc1, hsum_ne, Bool.false_eq_true, ↓reduceIte, makeI64_split, Exp.add,
              heBig_eq, Bool.false_and, Bool.not_false]
        have hspec_rm := addRoundMant_spec sum hi s hnorm_s.1 (by
          rcases hnorm_s.2.2 with ⟨h1, _, h3, h4, _⟩ | ⟨h1, _, h3, h4, _⟩
          · exact Or.inl ⟨h1, h3, h4⟩
          · exact Or.inr ⟨h1, h3, h4⟩)
        have hshl_iff := ptxShlB64_sar_ne_iff smallM n hsm_p.1 hsm_p.2.1
        have hcore := add_finite_core bigM smallM eBig eSmall hbig_p.1 hbig_p.2.1 hbig_p.2.2
          hsm_p.1 hsm_p.2.1 hsm_p.2.2 he_ge (by rw [heBig_eq]; exact hrange.1) (by rw [heBig_eq]; exact hrange.2)
          n hn_eq s hnorm_s.1 hnorm_s.2.1 (!tieFix) hnorm_s.2.2
          ⟨by intro ⟨ht, hrem⟩
              have htie_t := hspec_rm.1.mpr ht
              have hne_t : (ptxShlB64 aligned n != smallM) = true := hshl_iff.mpr hrem
              have hge8 : ((Exp.finite (ea - eb)).absLt 8) = false := by
                simp only [Exp.absLt, decide_eq_false_iff_not]
                intro hlt
                exact hrem (rem_zero_of_le8 hsm_p.2.2 (by dsimp [n]; omega))
              have hwc1_t : warpCold1 = true := hw1 (by
                unfold ufp64AddCancellingCold1
                rw [hae, hbe]
                dsimp only [Exp.sub, Exp.lt, Exp.eq, Exp.maxNaN, Exp.shiftCount]
                rw [Bool.or_eq_true]; left
                have htie_t' : ((lo32 (ptxShlB64 sum s + 0x200#64) &&& 1023#32) == 0#32) = true := htie_t
                rw [htie_t', hge8]; rfl)
              dsimp [tieFix]; simp [hwc1_t, htie_t, hge8, hne_t],
           by intro ⟨_, hrem⟩
              have hne_f : (ptxShlB64 aligned n != smallM) = false := by
                cases h : (ptxShlB64 aligned n != smallM); rfl
                exact absurd hrem (hshl_iff.mp h)
              dsimp [tieFix]; simp [hne_f]⟩
        change Ufp64.Valid _ ∧ bitsEq (ufp64ToDouble _) _
        rw [hres]
        refine ⟨hcore.1, Or.inr ?_⟩
        rw [spec_add_finite hP ha_fin.1 hb_fin.1]; dsimp only
        rw [← hq_comm, ite_eq_right (roundBits_ne_zero_of_ufp64 hcore.1 rfl hcore.2)]
        exact hcore.2.symm
  · -- `(finite ea, negInf)`
    rename_i ea
    by_cases hboth : warpCold1 = true ∧ warpCold2 = true
    · simp only [hboth.1, hboth.2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · have hrange : -1022 < ea ∧ ea < 1022 := by
        by_cases hwc1 : warpCold1 = true
        · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
          have hnc2 : ufp64AddCancellingCold2 a b = false := by
            cases h : ufp64AddCancellingCold2 a b; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
          unfold ufp64AddCancellingCold2 at hnc2
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.and_eq_false_iff, Bool.not_eq_false'] at hnc2
          rcases hnc2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite ea != .negInf) = true from rfl) (by rw [h]; decide)
        · have hnc1 : ufp64AddCancellingCold1 a b = false := by
            cases h : ufp64AddCancellingCold1 a b; rfl; exact absurd (hw1 h) hwc1
          unfold ufp64AddCancellingCold1 at hnc1
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.and_eq_false_iff,
            Bool.not_eq_false'] at hnc1
          rcases hnc1.2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite ea != .negInf) = true from rfl) (by rw [h]; decide)
      have hbv : b.m.toInt.natAbs ≤ 2 ^ 61 := by unfold Ufp64.Valid at hb; rw [hbe] at hb; exact hb.2.1
      have hal := sar_huge_zero_or_neg1 b.m Exp.posInf.shiftCount hbv (by decide)
      have hcore := add_finite_plus_zero_core a ea ha hae hrange.1 hrange.2 _ hal true
      have hadd_eq := spec_add_finite_zero_right hP ha hae hb hbe
      have hdeep_f : decide ((hi32 (a.m + ptxShrS64 b.m Exp.posInf.shiftCount) + 1#32).toNat < 2) = false := by
        rw [decide_eq_false_iff_not, deep_iff]
        intro h; rcases h with h | h; exact hcore.1 h; exact hcore.2.1 h
      have hs_eq := cancelling_s_nondeep (hi32 (a.m + ptxShrS64 b.m Exp.posInf.shiftCount)) hcore.1 hcore.2.1
      have hsum_ne : (a.m + ptxShrS64 b.m Exp.posInf.shiftCount == 0#64) = false := by
        apply beq_false_of_ne; intro h
        have := congrArg hi32 h; rw [show hi32 0#64 = 0#32 from by decide] at this
        exact hcore.1 this
      have htie_f := hcore.2.2.1
      simp only [Exp.sub, Exp.lt, Exp.eq, Exp.maxNaN, Bool.false_or, Bool.false_and,
        Bool.false_eq_true, ↓reduceIte, hdeep_f, hs_eq, htie_f, hsum_ne, makeI64_split, Exp.add]
      by_cases hwc1 : warpCold1 = true
      · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
        simp only [hwc1, hwc2, Bool.false_eq_true, ↓reduceIte]
        exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
      · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
        exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
  · -- `(negInf, finite eb)`
    rename_i eb
    by_cases hboth : warpCold1 = true ∧ warpCold2 = true
    · simp only [hboth.1, hboth.2, ↓reduceIte]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
    · have hrange : -1022 < eb ∧ eb < 1022 := by
        by_cases hwc1 : warpCold1 = true
        · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
          have hnc2 : ufp64AddCancellingCold2 a b = false := by
            cases h : ufp64AddCancellingCold2 a b; rfl; exact absurd (hw2 h) (by rw [hwc2]; decide)
          unfold ufp64AddCancellingCold2 at hnc2
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.and_eq_false_iff, Bool.not_eq_false'] at hnc2
          rcases hnc2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite eb != .negInf) = true from rfl) (by rw [h]; decide)
        · have hnc1 : ufp64AddCancellingCold1 a b = false := by
            cases h : ufp64AddCancellingCold1 a b; rfl; exact absurd (hw1 h) hwc1
          unfold ufp64AddCancellingCold1 at hnc1
          simp only [hae, hbe, Exp.maxNaN, Exp.absLt, Bool.or_eq_false_iff, Bool.and_eq_false_iff,
            Bool.not_eq_false'] at hnc1
          rcases hnc1.2 with h | h
          · simp only [decide_eq_true_eq] at h; exact h
          · exfalso; exact absurd (show (Exp.finite eb != .negInf) = true from rfl) (by rw [h]; decide)
      have hav : a.m.toInt.natAbs ≤ 2 ^ 61 := by unfold Ufp64.Valid at ha; rw [hae] at ha; exact ha.2.1
      have hal := sar_huge_zero_or_neg1 a.m Exp.negInf.shiftCount hav (by decide)
      have hcore := add_finite_plus_zero_core b eb hb hbe hrange.1 hrange.2 _ hal true
      have hadd_eq := spec_add_finite_zero_left hP ha hae hb hbe
      have hdeep_f : decide ((hi32 (b.m + ptxShrS64 a.m Exp.negInf.shiftCount) + 1#32).toNat < 2) = false := by
        rw [decide_eq_false_iff_not, deep_iff]
        intro h; rcases h with h | h; exact hcore.1 h; exact hcore.2.1 h
      have hs_eq := cancelling_s_nondeep (hi32 (b.m + ptxShrS64 a.m Exp.negInf.shiftCount)) hcore.1 hcore.2.1
      have hsum_ne : (b.m + ptxShrS64 a.m Exp.negInf.shiftCount == 0#64) = false := by
        apply beq_false_of_ne; intro h
        have := congrArg hi32 h; rw [show hi32 0#64 = 0#32 from by decide] at this
        exact hcore.1 this
      have htie_f := hcore.2.2.1
      simp only [Exp.sub, Exp.lt, Exp.eq, Exp.maxNaN, Bool.true_or, Bool.false_and,
        Bool.false_eq_true, ↓reduceIte, hdeep_f, hs_eq, htie_f, hsum_ne, makeI64_split, Exp.add]
      by_cases hwc1 : warpCold1 = true
      · have hwc2 : warpCold2 = false := by cases h : warpCold2; rfl; exact absurd ⟨hwc1, h⟩ hboth
        simp only [hwc1, hwc2, Bool.false_eq_true, ↓reduceIte]
        exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
      · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
        exact ⟨hcore.2.2.2.1, Or.inr (by rw [hadd_eq]; exact hcore.2.2.2.2)⟩
  · -- `(negInf, negInf)`
    have hcz := cancelling_two_zeros_core a b ha hb hae hbe Exp.nan.shiftCount (by decide)
    have ha_z := ufp64ToDouble_zero_props ha hae
    have hb_z := ufp64ToDouble_zero_props hb hbe
    have hspec_z : (Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
        Spec.zero Format.binary64 (a.m.msb && b.m.msb) := by
      rw [spec_add_finite hP ha_z.1 hb_z.1]; dsimp only
      rw [ha_z.2.2, hb_z.2.2, Rat.add_zero, ite_eq_left rfl, ha_z.2.1, hb_z.2.1]
      unfold Spec.sumZeroSign Value.isZero Value.cls Value.sign
      cases a.m.msb <;> cases b.m.msb <;> rfl
    by_cases hwc1 : warpCold1 = true
    · by_cases hwc2 : warpCold2 = true
      · simp only [hwc1, hwc2, ↓reduceIte]
        exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
      · simp only [hwc1, hwc2, Bool.false_eq_true, ↓reduceIte, Exp.sub, Exp.lt, Exp.eq,
          Exp.maxNaN, Exp.add, Bool.false_or, Bool.true_and]
        have htie_f := hcz.2.2.1
        simp only [htie_f, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
        have hr_v := hcz.2.2.2.1
        refine ⟨hr_v, Or.inr ?_⟩
        rw [hspec_z]
        have hexp_r : (if (if decide ((hi32 a.m).toInt < (hi32 b.m).toInt) = true then b.m else a.m) +
            ptxShrS64 (if decide ((hi32 a.m).toInt < (hi32 b.m).toInt) = true then a.m else b.m) Exp.nan.shiftCount == 0#64
            then Exp.negInf else Exp.negInf) = Exp.negInf := ite_self _
        rw [ufp64ToDouble_negInf hr_v hexp_r]
        exact congrArg (Spec.zero Format.binary64) hcz.2.2.2.2
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte, Exp.sub, Exp.lt, Exp.eq,
        Exp.maxNaN, Exp.add, Bool.false_or, Bool.true_and]
      have hr_v := hcz.2.2.2.1
      refine ⟨hr_v, Or.inr ?_⟩
      rw [hspec_z]
      have hexp_r : (if (if decide ((hi32 a.m).toInt < (hi32 b.m).toInt) = true then b.m else a.m) +
          ptxShrS64 (if decide ((hi32 a.m).toInt < (hi32 b.m).toInt) = true then a.m else b.m) Exp.nan.shiftCount == 0#64
          then Exp.negInf else Exp.negInf) = Exp.negInf := ite_self _
      rw [ufp64ToDouble_negInf hr_v hexp_r]
      exact congrArg (Spec.zero Format.binary64) hcz.2.2.2.2

/-- **`ufp64_add_cancelling` preserves `Valid`.** -/
theorem ufp64AddCancelling_valid (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCancellingCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCancellingCold2 a b = true → warpCold2 = true) :
    (ufp64AddCancelling P a b warpCold1 warpCold2).Valid :=
  (ufp64AddCancelling_spec P hP a b ha hb warpCold1 warpCold2 hw1 hw2).1

/-- **`ufp64_add_cancelling` is bit-exact against `IEEEFloat.Spec.add`.** -/
theorem ufp64AddCancelling_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCancellingCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCancellingCold2 a b = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64AddCancelling P a b warpCold1 warpCold2))
           ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) :=
  (ufp64AddCancelling_spec P hP a b ha hb warpCold1 warpCold2 hw1 hw2).2

/-- Exact model of `ufp64` pure-mode addition (`pure_add_fallback` in `pure_fallback.cuh`):
normal-range cold path delegates to `ufp64AddCancelling`; out-of-range delegates to SoftFloat. -/
def ufp64PureAdd (P : Policy) (a b : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  if warpCold1 && warpCold2 && a.exp.absLt 1022 && b.exp.absLt 1022 then
    ufp64AddCancelling P a b (ufp64AddCancellingCold1 a b) (ufp64AddCancellingCold2 a b)
  else
    ufp64Add P a b warpCold1 warpCold2

/-- Exact model of `ufp64` pure-mode subtraction (`add(a, -b)`). -/
def ufp64PureSub (P : Policy) (a b : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  ufp64PureAdd P a ⟨-b.m, b.exp⟩ warpCold1 warpCold2

theorem ufp64PureAdd_valid (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a b = true → warpCold2 = true) :
    (ufp64PureAdd P a b warpCold1 warpCold2).Valid := by
  unfold ufp64PureAdd
  split
  · exact ufp64AddCancelling_valid P hP a b ha hb _ _ (fun h => h) (fun h => h)
  · exact ufp64Add_valid P hP a b ha hb warpCold1 warpCold2 hw1 hw2

theorem ufp64PureAdd_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a b = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a b = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64PureAdd P a b warpCold1 warpCold2))
           ((Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  unfold ufp64PureAdd
  split
  · exact ufp64AddCancelling_correct P hP a b ha hb _ _ (fun h => h) (fun h => h)
  · exact ufp64Add_correct P hP a b ha hb warpCold1 warpCold2 hw1 hw2

theorem ufp64PureSub_valid (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a ⟨-b.m, b.exp⟩ = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a ⟨-b.m, b.exp⟩ = true → warpCold2 = true) :
    (ufp64PureSub P a b warpCold1 warpCold2).Valid :=
  ufp64PureAdd_valid P hP a ⟨-b.m, b.exp⟩ ha (neg_valid hb) warpCold1 warpCold2 hw1 hw2

theorem ufp64PureSub_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : ufp64AddCold1 a ⟨-b.m, b.exp⟩ = true → warpCold1 = true)
    (hw2 : ufp64AddCold2 a ⟨-b.m, b.exp⟩ = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64PureSub P a b warpCold1 warpCold2))
           ((Spec.sub P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  have h1 := ufp64PureAdd_correct P hP a ⟨-b.m, b.exp⟩ ha (neg_valid hb) warpCold1 warpCold2 hw1 hw2
  by_cases hnan : b.exp = .nan
  · have hbn : Bits.isNaN (f := Format.binary64) (ufp64ToDouble b) = true := by
      rw [ufp64ToDouble_nan hnan]; decide
    have hbn' : Bits.isNaN (f := Format.binary64) (ufp64ToDouble ⟨-b.m, b.exp⟩) = true := by
      rw [ufp64ToDouble_nan (u := ⟨-b.m, b.exp⟩) hnan]; decide
    have hadd_nan : Bits.isNaN (f := Format.binary64)
        (Spec.add P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble ⟨-b.m, b.exp⟩)).1 = true := by
      unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only
      obtain ⟨r, hr, hrin⟩ := hP.nan2_some (ufp64ToDouble a) (ufp64ToDouble ⟨-b.m, b.exp⟩) (Or.inr hbn')
      rw [hr]; exact hrin
    have hsub_nan : Bits.isNaN (f := Format.binary64)
        (Spec.sub P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 = true := by
      unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only
      obtain ⟨r, hr, hrin⟩ := hP.nan2_some (ufp64ToDouble a) (ufp64ToDouble b) (Or.inr hbn)
      rw [hr]; exact hrin
    exact bitsEq_trans h1 (bitsEq_of_isNaN hadd_nan hsub_nan)
  · rw [ufp64ToDouble_neg_eq hb hnan] at h1
    exact bitsEq_trans h1 (spec_sub_eq_add_neg hP (ufp64ToDouble a) (ufp64ToDouble b))

end Ufp64Proofs.Add
