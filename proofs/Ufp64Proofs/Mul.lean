import Ufp64Proofs.Spec

/-!
# Bit-exactness proofs for `ufp64_mul_exact`, `ufp64_mul_hi96`, `ufp64_mul`, and `ufp64_sqr`

Models lines 177–250 of `include/fp64_emu/ufp64.cuh` and proves:
1. `ufp64MulExact_spec`: exact 128-bit product identity `top * 2^64 + mid * 2^32 + low = a * b`
   and no intermediate signed overflow for `|a|, |b| ≤ 2^61`.
2. `ufp64MulHi96_eq`: `ufp64_mul_hi96` equals `{top, mid}` of `ufp64_mul_exact`, giving
   `0 ≤ a * b - (top * 2^64 + mid * 2^32) < 2^32` and `2^56 ≤ |top| ≤ 2^58`.
3. `ufp64Mul_valid` & `ufp64Mul_correct`: for every valid `a, b`, every `StdPolicy P`,
   and every warp-uniform cold-path outcome `warpCold1, warpCold2`,
   `ufp64Mul` preserves `Valid` and satisfies `bitsEq (ufp64ToDouble r) (Spec.mul P .binary64 .nearestEven ...)`.
4. `ufp64Sqr_valid` & `ufp64Sqr_correct`: the 3-IMAD squaring path is bit-identical to `ufp64Mul a a`.
-/

namespace Ufp64Proofs.Mul

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec

/-! ## Balanced signed radix-`2^32` multiplication -/

structure Product128 where
  top : BitVec 64
  mid : BitVec 32
  low : BitVec 32
  deriving DecidableEq, Repr

structure Product96 where
  top : BitVec 64
  mid : BitVec 32
  deriving DecidableEq, Repr

/-- Exact model of PTX `mul.wide.s32`: 64-bit signed product of two `int32_t`. -/
def mulWideS32 (x y : BitVec 32) : BitVec 64 :=
  BitVec.ofInt 64 (x.toInt * y.toInt)

/-- Exact model of CUDA `__mulhi(int32_t, int32_t)`: upper 32 bits of signed 32x32 product. -/
def mulHiS32 (x y : BitVec 32) : BitVec 32 :=
  hi32 (mulWideS32 x y)

/-- Sign-extend a 32-bit signed integer to 64 bits. -/
def sext32to64 (x : BitVec 32) : BitVec 64 :=
  BitVec.ofInt 64 x.toInt

-- Clean nonlinear bound helper for `|x| ≤ B1, |y| ≤ B2 → |x * y| ≤ B1 * B2`.
private theorem int_mul_bounds {x y B1 B2 : Int}
    (hx : -B1 ≤ x ∧ x ≤ B1) (hy : -B2 ≤ y ∧ y ≤ B2) :
    -(B1 * B2) ≤ x * y ∧ x * y ≤ B1 * B2 := by
  have h1 : 0 ≤ (B1 - x) * (B2 - y) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (B1 + x) * (B2 + y) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ (B1 - x) * (B2 + y) := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0 ≤ (B1 + x) * (B2 - y) := Int.mul_nonneg (by omega) (by omega)
  constructor <;> grind

theorem mulWideS32_toInt' (x y : BitVec 32) :
    (mulWideS32 x y).toInt = x.toInt * y.toInt := by
  have ⟨hx_lo, hx_hi⟩ := bv32_toInt_bounds x
  have ⟨hy_lo, hy_hi⟩ := bv32_toInt_bounds y
  have ⟨hlo, hhi⟩ := int_mul_bounds (B1 := 2 ^ 31) (B2 := 2 ^ 31)
    ⟨hx_lo, by omega⟩ ⟨hy_lo, by omega⟩
  unfold mulWideS32
  rw [BitVec.toInt_ofInt]
  exact Int.bmod_eq_of_le (by omega) (by omega)

theorem sext32to64_toInt (x : BitVec 32) :
    (sext32to64 x).toInt = x.toInt := by
  have ⟨hx_lo, hx_hi⟩ := bv32_toInt_bounds x
  unfold sext32to64
  rw [BitVec.toInt_ofInt]
  exact Int.bmod_eq_of_le (by omega) (by omega)

theorem bv64_add_toInt {x y : BitVec 64}
    (hlo : -(2 ^ 63 : Int) ≤ x.toInt + y.toInt) (hhi : x.toInt + y.toInt < (2 ^ 63 : Int)) :
    (x + y).toInt = x.toInt + y.toInt := by
  rw [BitVec.toInt_add]
  exact Int.bmod_eq_of_le (by omega) (by omega)

private theorem bv64_add_toInt_of_bounds {x y : BitVec 64} {bx by_ : Int}
    (hx : -bx ≤ x.toInt ∧ x.toInt ≤ bx) (hy : -by_ ≤ y.toInt ∧ y.toInt ≤ by_)
    (hsum : bx + by_ < (2 ^ 63 : Int)) :
    (x + y).toInt = x.toInt + y.toInt :=
  bv64_add_toInt (by omega) (by omega)

/-- Balanced signed radix-`2^32` decomposition used by `ufp64_mul_exact`, `ufp64_mul_hi96`,
and `ufp64_sqr`: for `|a| ≤ 2^61`, `a = a1 * 2^32 + a0` with `|a1| ≤ 2^29` and `-2^31 ≤ a0 < 2^31`. -/
theorem balanced_split (a : BitVec 64) (hlo : -(2 ^ 61 : Int) ≤ a.toInt) (hhi : a.toInt ≤ (2 ^ 61 : Int)) :
    let a0 : BitVec 32 := lo32 a
    let a1 : BitVec 32 := hi32 (a + 0x80000000#64)
    a.toInt = a1.toInt * 2 ^ 32 + a0.toInt ∧
    -(2 ^ 29 : Int) ≤ a1.toInt ∧ a1.toInt ≤ (2 ^ 29 : Int) := by
  intro a0 a1
  have h8 : (0x80000000#64).toInt = (2 ^ 31 : Int) := by decide
  have hadd : (a + 0x80000000#64).toInt = a.toInt + 2 ^ 31 := by
    rw [bv64_add_toInt (by rw [h8]; omega) (by rw [h8]; omega), h8]
  have ha1 : a1.toInt = (a.toInt + 2 ^ 31) / 2 ^ 32 := by
    dsimp [a1]; rw [hi32_toInt, hadd]; omega
  have ha_split := makeI64_toInt (lo32 a) (hi32 a)
  rw [makeI64_split] at ha_split
  have ha0_cond := BitVec.toInt_eq_toNat_cond (lo32 a)
  have ha0_lt : (lo32 a).toNat < 2 ^ 32 := (lo32 a).isLt
  have hhi_i := hi32_toInt a
  refine ⟨?_, ?_, ?_⟩
  · rw [ha1]
    have ha0_eq : a0.toInt = (lo32 a).toInt := rfl
    rw [ha0_eq]
    split at ha0_cond <;> omega
  · rw [ha1]; omega
  · rw [ha1]; omega

/-- Exact model of `ufp64_mul_exact` (`ufp64.cuh` lines 183–196). -/
def ufp64MulExact (a b : BitVec 64) : Product128 :=
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  let b0 := lo32 b
  let b1 := hi32 (b + 0x80000000#64)
  let low := mulWideS32 a0 b0
  let mid := sext32to64 (hi32 low) + mulWideS32 a1 b0 + mulWideS32 a0 b1
  let top := sext32to64 (hi32 mid) + mulWideS32 a1 b1
  ⟨top, lo32 mid, lo32 low⟩

/-- Exact model of `ufp64_mul_hi96` (`ufp64.cuh` lines 204–214). -/
def ufp64MulHi96 (a b : BitVec 64) : Product96 :=
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  let b0 := lo32 b
  let b1 := hi32 (b + 0x80000000#64)
  let mid := sext32to64 (mulHiS32 a0 b0) + mulWideS32 a1 b0 + mulWideS32 a0 b1
  let top := sext32to64 (hi32 mid) + mulWideS32 a1 b1
  ⟨top, lo32 mid⟩

theorem ufp64MulHi96_eq (a b : BitVec 64) :
    ufp64MulHi96 a b = ⟨(ufp64MulExact a b).top, (ufp64MulExact a b).mid⟩ := rfl

theorem ufp64MulExact_spec (a b : BitVec 64)
    (ha : -(2 ^ 61 : Int) ≤ a.toInt ∧ a.toInt ≤ (2 ^ 61 : Int))
    (hb : -(2 ^ 61 : Int) ≤ b.toInt ∧ b.toInt ≤ (2 ^ 61 : Int)) :
    let p := ufp64MulExact a b
    p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32 + (p.low.toNat : Int) = a.toInt * b.toInt := by
  intro p
  obtain ⟨ha_eq, ha1_lo, ha1_hi⟩ := balanced_split a ha.1 ha.2
  obtain ⟨hb_eq, hb1_lo, hb1_hi⟩ := balanced_split b hb.1 hb.2
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  let b0 := lo32 b
  let b1 := hi32 (b + 0x80000000#64)
  have ⟨ha0_lo, ha0_hi⟩ := bv32_toInt_bounds a0
  have ⟨hb0_lo, hb0_hi⟩ := bv32_toInt_bounds b0
  have ha1_lo' : -(2 ^ 29 : Int) ≤ a1.toInt := ha1_lo
  have ha1_hi' : a1.toInt ≤ (2 ^ 29 : Int) := ha1_hi
  have hb1_lo' : -(2 ^ 29 : Int) ≤ b1.toInt := hb1_lo
  have hb1_hi' : b1.toInt ≤ (2 ^ 29 : Int) := hb1_hi
  let low := mulWideS32 a0 b0
  have hlow_i : low.toInt = a0.toInt * b0.toInt := mulWideS32_toInt' a0 b0
  have hlow_b := int_mul_bounds (B1 := 2 ^ 31) (B2 := 2 ^ 31)
    ⟨ha0_lo, by omega⟩ ⟨hb0_lo, by omega⟩
  have hlow_hi_b := bv32_toInt_bounds (hi32 low)
  have hlow_split : low.toInt = (hi32 low).toInt * 2 ^ 32 + (lo32 low).toNat := by
    have := makeI64_toInt (lo32 low) (hi32 low); rwa [makeI64_split] at this
  have h1_b := int_mul_bounds (B1 := 2 ^ 29) (B2 := 2 ^ 31)
    ⟨ha1_lo', ha1_hi'⟩ ⟨hb0_lo, by omega⟩
  have h2_b := int_mul_bounds (B1 := 2 ^ 31) (B2 := 2 ^ 29)
    ⟨ha0_lo, by omega⟩ ⟨hb1_lo', hb1_hi'⟩
  have h3_b := int_mul_bounds (B1 := 2 ^ 29) (B2 := 2 ^ 29)
    ⟨ha1_lo', ha1_hi'⟩ ⟨hb1_lo', hb1_hi'⟩
  let mid1 := sext32to64 (hi32 low) + mulWideS32 a1 b0
  have hmid1_i : mid1.toInt = (hi32 low).toInt + a1.toInt * b0.toInt := by
    dsimp [mid1]
    rw [bv64_add_toInt_of_bounds (bx := 2 ^ 31) (by_ := 2 ^ 29 * 2 ^ 31)
          (by rw [sext32to64_toInt]; exact ⟨hlow_hi_b.1, Int.le_of_lt hlow_hi_b.2⟩)
          (by rw [mulWideS32_toInt']; exact h1_b) (by decide),
        sext32to64_toInt, mulWideS32_toInt']
  have hmid1_b : -(2 ^ 31 + 2 ^ 29 * 2 ^ 31 : Int) ≤ mid1.toInt ∧
      mid1.toInt ≤ (2 ^ 31 + 2 ^ 29 * 2 ^ 31 : Int) := by
    rw [hmid1_i]
    exact ⟨Int.add_le_add hlow_hi_b.1 h1_b.1, Int.add_le_add (Int.le_of_lt hlow_hi_b.2) h1_b.2⟩
  let mid := mid1 + mulWideS32 a0 b1
  have hmid_i : mid.toInt = (hi32 low).toInt + a1.toInt * b0.toInt + a0.toInt * b1.toInt := by
    dsimp [mid]
    rw [bv64_add_toInt_of_bounds (bx := 2 ^ 31 + 2 ^ 29 * 2 ^ 31) (by_ := 2 ^ 31 * 2 ^ 29)
          hmid1_b (by rw [mulWideS32_toInt']; exact h2_b) (by decide),
        hmid1_i, mulWideS32_toInt']
  have hmid_split : mid.toInt = (hi32 mid).toInt * 2 ^ 32 + (lo32 mid).toNat := by
    have := makeI64_toInt (lo32 mid) (hi32 mid); rwa [makeI64_split] at this
  have hmid_hi_b := bv32_toInt_bounds (hi32 mid)
  let top := sext32to64 (hi32 mid) + mulWideS32 a1 b1
  have htop_i : top.toInt = (hi32 mid).toInt + a1.toInt * b1.toInt := by
    dsimp [top]
    rw [bv64_add_toInt_of_bounds (bx := 2 ^ 31) (by_ := 2 ^ 29 * 2 ^ 29)
          (by rw [sext32to64_toInt]; exact ⟨hmid_hi_b.1, Int.le_of_lt hmid_hi_b.2⟩)
          (by rw [mulWideS32_toInt']; exact h3_b) (by decide),
        sext32to64_toInt, mulWideS32_toInt']
  have hp_top : p.top = top := rfl
  have hp_mid : p.mid = lo32 mid := rfl
  have hp_low : p.low = lo32 low := rfl
  rw [hp_top, hp_mid, hp_low, htop_i, ha_eq, hb_eq]
  have h_re : ((hi32 mid).toInt + a1.toInt * b1.toInt) * 2 ^ 64 +
      ((lo32 mid).toNat : Int) * 2 ^ 32 + ((lo32 low).toNat : Int) =
      a1.toInt * b1.toInt * 2 ^ 64 + mid.toInt * 2 ^ 32 + ((lo32 low).toNat : Int) := by
    rw [hmid_split]; grind
  rw [h_re, hmid_i]
  have h_re2 : a1.toInt * b1.toInt * 2 ^ 64 +
      ((hi32 low).toInt + a1.toInt * b0.toInt + a0.toInt * b1.toInt) * 2 ^ 32 +
      ((lo32 low).toNat : Int) =
      a1.toInt * b1.toInt * 2 ^ 64 + (a1.toInt * b0.toInt + a0.toInt * b1.toInt) * 2 ^ 32 +
      low.toInt := by
    rw [hlow_split]; grind
  rw [h_re2, hlow_i]
  grind

/-- Exact bounds for `ufp64_mul_hi96` (used by `ufp64_fma`):
`0 ≤ a * b - (top * 2^64 + mid * 2^32) < 2^32`, plus `2^56 ≤ |top| ≤ 2^58` and sign bounds. -/
theorem ufp64MulHi96_spec (a b : BitVec 64)
    (ha_lo : 2 ^ 60 ≤ a.toInt.natAbs) (ha_hi : a.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ b.toInt.natAbs) (hb_hi : b.toInt.natAbs ≤ 2 ^ 61) :
    let p := ufp64MulHi96 a b
    let rem := a.toInt * b.toInt - (p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32)
    0 ≤ rem ∧ rem < 2 ^ 32 ∧
    (a.toInt * b.toInt > 0 → (2 ^ 56 : Int) ≤ p.top.toInt ∧ p.top.toInt ≤ (2 ^ 58 : Int)) ∧
    (a.toInt * b.toInt < 0 → -(2 ^ 58 : Int) ≤ p.top.toInt ∧ p.top.toInt ≤ -(2 ^ 56 : Int)) := by
  have hex := ufp64MulExact_spec a b (by omega) (by omega)
  intro p rem
  have hmid_lt : (ufp64MulExact a b).mid.toNat < 2 ^ 32 := (ufp64MulExact a b).mid.isLt
  have hlow_lt : (ufp64MulExact a b).low.toNat < 2 ^ 32 := (ufp64MulExact a b).low.isLt
  have hrem_eq : rem = ((ufp64MulExact a b).low.toNat : Int) := by
    dsimp [rem, p]; rw [ufp64MulHi96_eq]; dsimp only; omega
  have hab_abs : (a.toInt * b.toInt).natAbs = a.toInt.natAbs * b.toInt.natAbs := Int.natAbs_mul _ _
  have hab_lo : 2 ^ 120 ≤ (a.toInt * b.toInt).natAbs := by
    rw [hab_abs]
    calc 2 ^ 120 = 2 ^ 60 * 2 ^ 60 := by decide
      _ ≤ a.toInt.natAbs * b.toInt.natAbs := Nat.mul_le_mul ha_lo hb_lo
  have hab_hi : (a.toInt * b.toInt).natAbs ≤ 2 ^ 122 := by
    rw [hab_abs]
    calc a.toInt.natAbs * b.toInt.natAbs ≤ 2 ^ 61 * 2 ^ 61 := Nat.mul_le_mul ha_hi hb_hi
      _ = 2 ^ 122 := by decide
  refine ⟨by omega, by omega, fun hpos => ?_, fun hneg => ?_⟩
  · have hpos_b : (2 ^ 120 : Int) ≤ a.toInt * b.toInt ∧ a.toInt * b.toInt ≤ (2 ^ 122 : Int) := by
      omega
    have hp_top : p.top.toInt = (ufp64MulExact a b).top.toInt := rfl
    rw [hp_top]; omega
  · have hneg_b : -(2 ^ 122 : Int) ≤ a.toInt * b.toInt ∧ a.toInt * b.toInt ≤ -(2 ^ 120 : Int) := by
      omega
    have hp_top : p.top.toInt = (ufp64MulExact a b).top.toInt := rfl
    rw [hp_top]; omega

/-! ## Exact model of `ufp64_round_product`, `ufp64_mul`, and `ufp64_sqr` -/

/-- Exact model of `ufp64_round_product` (`ufp64.cuh` lines 217–237), parameterized by
warp-uniform `ufp64_any` outcomes `warpCold1` and `warpCold2`. -/
def ufp64RoundProduct (P : Policy) (p : Product128) (a b : Ufp64)
    (warpCold1 warpCold2 : Bool) : Ufp64 :=
  let topHi := hi32 p.top
  let topLo := lo32 p.top
  let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
  let sh : Nat := if big then 3 else 4
  let lo := ptxFunnelShl p.mid topLo sh
  let m := makeI64 lo (ptxFunnelShl topLo topHi sh)
  let e0 := a.exp.add b.exp
  let e := if big then e0.add (.finite 1) else e0
  let r0 : Ufp64 := ⟨(m + 0x80#64) &&& (~~~0xFF#64), e⟩
  let tie := ((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32
  if warpCold1 then
    let r1 : Ufp64 :=
      if tie && (((p.mid <<< sh) ||| p.low) == 0#32) then
        ⟨r0.m &&& (~~~0x100#64), r0.exp⟩
      else r0
    if warpCold2 then
      ufp64FromDouble ((Spec.mul P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1)
    else r1
  else r0

def ufp64Mul (P : Policy) (a b : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  ufp64RoundProduct P (ufp64MulExact a.m b.m) a b warpCold1 warpCold2

/-- Exact 3-IMAD squaring product (`ufp64.cuh` lines 244–253). -/
def ufp64SqrProduct (a : BitVec 64) : Product128 :=
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  let low := mulWideS32 a0 a0
  let mid := sext32to64 (hi32 low) + mulWideS32 (a1 * 2#32) a0
  let top := sext32to64 (hi32 mid) + mulWideS32 a1 a1
  ⟨top, lo32 mid, lo32 low⟩

/-- Exact model of `ufp64_sqr` (`ufp64.cuh` lines 244–253). -/
def ufp64Sqr (P : Policy) (a : Ufp64) (warpCold1 warpCold2 : Bool) : Ufp64 :=
  ufp64RoundProduct P (ufp64SqrProduct a.m) a a warpCold1 warpCold2

/-! ## Helper bit-level lemmas for `ufp64RoundProduct` -/

private theorem big_iff (topHi : BitVec 32)
    (hlo : -(2 ^ 26 : Int) ≤ topHi.toInt) (hhi : topHi.toInt ≤ (2 ^ 26 : Int)) :
    (topHi + 0x02000000#32).toNat ≥ 0x04000000 ↔
    (topHi.toInt ≥ (2 ^ 25 : Int) ∨ topHi.toInt < -(2 ^ 25 : Int)) := by
  have hc := BitVec.toInt_eq_toNat_cond topHi
  have hlt := topHi.isLt
  rw [BitVec.toNat_add]
  have h2 : (0x02000000#32).toNat = 2 ^ 25 := by decide
  rw [h2]
  split at hc <;> omega

private theorem round_add_and_toInt (m : BitVec 64)
    (hlo : -(2 ^ 61 : Int) ≤ m.toInt) (hhi : m.toInt ≤ (2 ^ 61 : Int)) :
    ((m + 0x80#64) &&& (~~~0xFF#64)).toInt = ((m.toInt + 128) / 256) * 256 := by
  have h80 : (0x80#64).toInt = 128 := by decide
  have hadd : (m + 0x80#64).toInt = m.toInt + 128 := by
    rw [bv64_add_toInt (by rw [h80]; omega) (by rw [h80]; omega), h80]
  have hmask : ∀ x : BitVec 64, (x &&& (~~~0xFF#64)).toNat = (x.toNat / 256) * 256 := by
    intro x
    have hbv : (x &&& (~~~0xFF#64)) = (x >>> 8) <<< 8 := by bv_decide
    rw [hbv, BitVec.toNat_shiftLeft, BitVec.toNat_ushiftRight, Nat.shiftLeft_eq,
        Nat.shiftRight_eq_div_pow]
    have hx := x.isLt
    have h256 : (2 ^ 8 : Nat) = 256 := by decide
    rw [h256, Nat.mod_eq_of_lt (by omega)]
  let x := m + 0x80#64
  have hx_i : x.toInt = m.toInt + 128 := hadd
  have hxm := BitVec.toInt_eq_toNat_cond x
  have hrm := BitVec.toInt_eq_toNat_cond (x &&& (~~~0xFF#64))
  have hxl := x.isLt
  have hrn : (x &&& (~~~0xFF#64)).toNat = (x.toNat / 256) * 256 := hmask x
  rw [hrn] at hrm
  change (x &&& (~~~0xFF#64)).toInt = ((m.toInt + 128) / 256) * 256
  split at hxm <;> split at hrm <;> omega

private theorem clear_bit8_toInt (r : BitVec 64)
    (hlo : -(2 ^ 61 : Int) ≤ r.toInt) (hhi : r.toInt ≤ (2 ^ 61 : Int))
    (h256 : 256 ∣ r.toInt.natAbs) :
    (r &&& (~~~0x100#64)).toInt =
      if (r.toInt / 256) % 2 = 0 then r.toInt else r.toInt - 256 := by
  have hrm := BitVec.toInt_eq_toNat_cond r
  have hcm := BitVec.toInt_eq_toNat_cond (r &&& (~~~0x100#64))
  have hrl := r.isLt
  have hclr : ∀ x : BitVec 64, (x &&& 0xFF#64) = 0#64 →
      (x &&& (~~~0x100#64)).toNat = (x.toNat / 512) * 512 := by
    intro x hlow
    have hbv : (x &&& (~~~0x100#64)) = (x >>> 9) <<< 9 := by
      have : ∀ y : BitVec 64, (y &&& 0xFF#64) = 0#64 → (y &&& (~~~0x100#64)) = (y >>> 9) <<< 9 := by
        bv_decide
      exact this x hlow
    rw [hbv, BitVec.toNat_shiftLeft, BitVec.toNat_ushiftRight, Nat.shiftLeft_eq,
        Nat.shiftRight_eq_div_pow]
    have hx := x.isLt
    have h512 : (2 ^ 9 : Nat) = 512 := by decide
    rw [h512, Nat.mod_eq_of_lt (by omega)]
  have hlow : (r &&& 0xFF#64) = 0#64 := (ufp64_low8_zero_iff r).mpr h256
  have hcn : (r &&& (~~~0x100#64)).toNat = (r.toNat / 512) * 512 := hclr r hlow
  rw [hcn] at hcm
  split at hrm <;> split at hcm <;> split <;> omega

private theorem tie_flag_iff (lo : BitVec 32) :
    (((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) = true ↔ lo.toNat % 256 = 128 := by
  have hbv : ∀ x : BitVec 32, (((x ^^^ 0x80#32) &&& 0xFF#32) == 0#32) = ((x &&& 0xFF#32) == 0x80#32) := by
    bv_decide
  rw [hbv lo]
  simp only [beq_iff_eq]
  constructor
  · intro h
    have hn := congrArg BitVec.toNat h
    rw [BitVec.toNat_and] at hn
    have hff : (0xFF#32).toNat = 2 ^ 8 - 1 := by decide
    have h80 : (0x80#32).toNat = 128 := by decide
    rw [hff, h80, Nat.and_two_pow_sub_one_eq_mod] at hn
    exact hn
  · intro h
    apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_and]
    have hff : (0xFF#32).toNat = 2 ^ 8 - 1 := by decide
    have h80 : (0x80#32).toNat = 128 := by decide
    rw [hff, h80, Nat.and_two_pow_sub_one_eq_mod]
    exact h

private theorem sticky_zero_iff (mid low : BitVec 32) (sh : Nat) :
    (((mid <<< sh) ||| low) == 0#32) = true ↔
    (mid.toNat * 2 ^ sh) % 2 ^ 32 = 0 ∧ low.toNat = 0 := by
  simp only [beq_iff_eq]
  constructor
  · intro h
    have hor : ∀ x y : BitVec 32, (x ||| y) = 0#32 → x = 0#32 ∧ y = 0#32 := by bv_decide
    obtain ⟨h1, h2⟩ := hor _ _ h
    have h1n := congrArg BitVec.toNat h1
    have h2n := congrArg BitVec.toNat h2
    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq] at h1n
    exact ⟨h1n, h2n⟩
  · rintro ⟨h1, h2⟩
    have h1bv : mid <<< sh = 0#32 := by
      apply BitVec.eq_of_toNat_eq; rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]; exact h1
    have h2bv : low = 0#32 := BitVec.eq_of_toNat_eq h2
    rw [h1bv, h2bv]; decide

theorem dvd_256_of_mul {z q : Int} (h : z = q * 256) : 256 ∣ z.natAbs := by omega
theorem dvd_256_of_mul_sub {z q : Int} (h : z = q * 256 - 256) : 256 ∣ z.natAbs := by omega

private theorem round256_pos_bounds {m : Int} (hlo : (2 ^ 60 : Int) ≤ m) (hhi : m ≤ (2 ^ 61 : Int)) :
    (2 ^ 60 : Int) ≤ ((m + 128) / 256) * 256 ∧ ((m + 128) / 256) * 256 ≤ (2 ^ 61 : Int) ∧
    (m % 256 = 128 → (2 ^ 60 : Int) ≤ ((m + 128) / 256) * 256 - 256 ∧
      ((m + 128) / 256) * 256 - 256 ≤ (2 ^ 61 : Int)) := by
  refine ⟨by omega, by omega, fun _ => ⟨by omega, by omega⟩⟩

private theorem round256_neg_bounds {m : Int} (hlo : -(2 ^ 61 : Int) ≤ m) (hhi : m ≤ -(2 ^ 60 : Int)) :
    -(2 ^ 61 : Int) ≤ ((m + 128) / 256) * 256 ∧ ((m + 128) / 256) * 256 ≤ -(2 ^ 60 : Int) ∧
    (m % 256 = 128 → -(2 ^ 61 : Int) ≤ ((m + 128) / 256) * 256 - 256 ∧
      ((m + 128) / 256) * 256 - 256 ≤ -(2 ^ 60 : Int)) := by
  refine ⟨by omega, by omega, fun _ => ⟨by omega, by omega⟩⟩

private theorem hm_bounds_big {P top mid low m : Int}
    (hprod : top * 2 ^ 64 + mid * 2 ^ 32 + low = P)
    (hmid : 0 ≤ mid ∧ mid < 2 ^ 32) (hlow : 0 ≤ low ∧ low < 2 ^ 32)
    (hP_lo : 2 ^ 120 ≤ P.natAbs) (hP_hi : P.natAbs ≤ 2 ^ 122)
    (hbig : top ≥ 2 ^ 57 ∨ top < -(2 ^ 57 : Int))
    (hrem0 : 0 ≤ P - m * 2 ^ 61) (hrem1 : P - m * 2 ^ 61 < 2 ^ 61) :
    (P > 0 → (2 ^ 60 : Int) ≤ m ∧ m ≤ (2 ^ 61 : Int) ∧ (m = 2 ^ 61 → P - m * 2 ^ 61 = 0)) ∧
    (P < 0 → -(2 ^ 61 : Int) ≤ m ∧ m ≤ -(2 ^ 60 : Int) ∧ (m = -(2 ^ 60 : Int) → P - m * 2 ^ 61 = 0)) := by
  constructor <;> intro hsg <;> refine ⟨by omega, by omega, fun _ => by omega⟩

private theorem hm_bounds_small {P top mid low m : Int}
    (hprod : top * 2 ^ 64 + mid * 2 ^ 32 + low = P)
    (hmid : 0 ≤ mid ∧ mid < 2 ^ 32) (hlow : 0 ≤ low ∧ low < 2 ^ 32)
    (hP_lo : 2 ^ 120 ≤ P.natAbs) (hP_hi : P.natAbs ≤ 2 ^ 122)
    (hnbig : -(2 ^ 57 : Int) ≤ top ∧ top < 2 ^ 57)
    (hrem0 : 0 ≤ P - m * 2 ^ 60) (hrem1 : P - m * 2 ^ 60 < 2 ^ 60) :
    (P > 0 → (2 ^ 60 : Int) ≤ m ∧ m ≤ (2 ^ 61 : Int) ∧ (m = 2 ^ 61 → P - m * 2 ^ 60 = 0)) ∧
    (P < 0 → -(2 ^ 61 : Int) ≤ m ∧ m ≤ -(2 ^ 60 : Int) ∧ (m = -(2 ^ 60 : Int) → P - m * 2 ^ 60 = 0)) := by
  constructor <;> intro hsg <;> refine ⟨by omega, by omega, fun _ => by omega⟩

private theorem rem_split_3 {P top : Int} {mid low : Nat}
    (hprod : top * 2 ^ 64 + (mid : Int) * 2 ^ 32 + (low : Int) = P)
    (_hmid : mid < 2 ^ 32) (hlow : low < 2 ^ 32) :
    let m := ((top * 2 ^ 32 + (mid : Int)) * (2 ^ 3 : Int)) / 2 ^ 32
    let rem := P - m * (2 ^ 61 : Int)
    0 ≤ rem ∧ rem < (2 ^ 61 : Int) ∧ (rem = 0 ↔ ((mid * 2 ^ 3) % 2 ^ 32 = 0 ∧ low = 0)) := by
  intro m rem
  have h1 : m = top * 8 + ((mid * 8 / 2 ^ 32 : Nat) : Int) := by
    have hrew : (top * 2 ^ 32 + (mid : Int)) * (2 ^ 3 : Int) =
        ((mid * 8 : Nat) : Int) + (2 ^ 32 : Int) * (top * 8) := by
      rw [Int.natCast_mul]; grind
    have hdiv : ((top * 2 ^ 32 + (mid : Int)) * (2 ^ 3 : Int)) / (2 ^ 32 : Int) =
        top * 8 + ((mid * 8 / 2 ^ 32 : Nat) : Int) := by
      rw [hrew, Int.add_mul_ediv_left _ _ (by decide), Int.add_comm]
      have hc : (2 ^ 32 : Int) = ((2 ^ 32 : Nat) : Int) := by decide
      rw [hc, ← Int.natCast_ediv]
    exact hdiv
  have hdm := Nat.div_add_mod (mid * 8) (2 ^ 32)
  have hrm := Nat.mod_lt (mid * 8) (by decide : 0 < 2 ^ 32)
  have h2 : rem = (((mid * 8) % 2 ^ 32 : Nat) : Int) * 2 ^ 29 + (low : Int) := by
    have hrem_def : rem = P - m * (2 ^ 61 : Int) := rfl
    rw [hrem_def, h1, ← hprod]
    have hdm_i : (2 ^ 32 : Int) * ((mid * 8 / 2 ^ 32 : Nat) : Int) + (((mid * 8) % 2 ^ 32 : Nat) : Int) =
        (mid : Int) * 8 := by omega
    have hmul : ((2 ^ 32 : Int) * ((mid * 8 / 2 ^ 32 : Nat) : Int) + (((mid * 8) % 2 ^ 32 : Nat) : Int)) * 2 ^ 29 =
        ((mid : Int) * 8) * 2 ^ 29 := congrArg (· * (2 ^ 29 : Int)) hdm_i
    grind
  rw [h2]
  have hrm_lt : ((mid * 8) % 2 ^ 32 : Nat) ≤ 2 ^ 32 - 1 := by omega
  refine ⟨by omega, by omega, ?_⟩
  constructor <;> intro h <;> omega

private theorem rem_split_4 {P top : Int} {mid low : Nat}
    (hprod : top * 2 ^ 64 + (mid : Int) * 2 ^ 32 + (low : Int) = P)
    (_hmid : mid < 2 ^ 32) (hlow : low < 2 ^ 32) :
    let m := ((top * 2 ^ 32 + (mid : Int)) * (2 ^ 4 : Int)) / 2 ^ 32
    let rem := P - m * (2 ^ 60 : Int)
    0 ≤ rem ∧ rem < (2 ^ 60 : Int) ∧ (rem = 0 ↔ ((mid * 2 ^ 4) % 2 ^ 32 = 0 ∧ low = 0)) := by
  intro m rem
  have h1 : m = top * 16 + ((mid * 16 / 2 ^ 32 : Nat) : Int) := by
    have hrew : (top * 2 ^ 32 + (mid : Int)) * (2 ^ 4 : Int) =
        ((mid * 16 : Nat) : Int) + (2 ^ 32 : Int) * (top * 16) := by
      rw [Int.natCast_mul]; grind
    have hdiv : ((top * 2 ^ 32 + (mid : Int)) * (2 ^ 4 : Int)) / (2 ^ 32 : Int) =
        top * 16 + ((mid * 16 / 2 ^ 32 : Nat) : Int) := by
      rw [hrew, Int.add_mul_ediv_left _ _ (by decide), Int.add_comm]
      have hc : (2 ^ 32 : Int) = ((2 ^ 32 : Nat) : Int) := by decide
      rw [hc, ← Int.natCast_ediv]
    exact hdiv
  have hdm := Nat.div_add_mod (mid * 16) (2 ^ 32)
  have hrm := Nat.mod_lt (mid * 16) (by decide : 0 < 2 ^ 32)
  have h2 : rem = (((mid * 16) % 2 ^ 32 : Nat) : Int) * 2 ^ 28 + (low : Int) := by
    have hrem_def : rem = P - m * (2 ^ 60 : Int) := rfl
    rw [hrem_def, h1, ← hprod]
    have hdm_i : (2 ^ 32 : Int) * ((mid * 16 / 2 ^ 32 : Nat) : Int) + (((mid * 16) % 2 ^ 32 : Nat) : Int) =
        (mid : Int) * 16 := by omega
    have hmul : ((2 ^ 32 : Int) * ((mid * 16 / 2 ^ 32 : Nat) : Int) + (((mid * 16) % 2 ^ 32 : Nat) : Int)) * 2 ^ 28 =
        ((mid : Int) * 16) * 2 ^ 28 := congrArg (· * (2 ^ 28 : Int)) hdm_i
    grind
  rw [h2]
  have hrm_lt : ((mid * 16) % 2 ^ 32 : Nat) ≤ 2 ^ 32 - 1 := by omega
  refine ⟨by omega, by omega, ?_⟩
  constructor <;> intro h <;> omega

/-- Pure integer nearest-even property: given `P = m * 2^k + rem` with `0 ≤ rem < 2^k` and
`P ≠ 0`, rounding `m` to a multiple of 256 (clearing bit 8 when `m % 256 = 128 ∧ rem = 0`)
gives `S = |rm| / 256` whose integer distance to `|P| / 2^(k+8)` satisfies `NearEven`! -/
theorem int_round256_spec {P m rem rm : Int} {k : Nat}
    (_hP_nz : P ≠ 0) (hP_eq : P = m * (2 ^ k : Int) + rem)
    (hrem0 : 0 ≤ rem) (hrem1 : rem < (2 ^ k : Int))
    (hrm_eq : rm =
      if m % 256 = 128 ∧ rem = 0 then
        if ((m + 128) / 256) % 2 = 0 then ((m + 128) / 256) * 256
        else ((m + 128) / 256) * 256 - 256
      else ((m + 128) / 256) * 256)
    (hsign : (P > 0 ∧ rm > 0) ∨ (P < 0 ∧ rm < 0)) :
    let D : Nat := 2 ^ (k + 8)
    let H : Nat := 2 ^ (k + 7)
    let S : Nat := rm.natAbs / 256
    ((P.natAbs : Int) - (S : Int) * (D : Int) > -(H : Int) ∧
     (P.natAbs : Int) - (S : Int) * (D : Int) < (H : Int)) ∨
    (((P.natAbs : Int) - (S : Int) * (D : Int) = -(H : Int) ∨
      (P.natAbs : Int) - (S : Int) * (D : Int) = (H : Int)) ∧ S % 2 = 0) := by
  intro D H S
  have h256k : (2 ^ k : Int) * 256 = (D : Int) := by
    have hD_def : D = 2 ^ (k + 8) := rfl
    rw [hD_def, Nat.pow_add, Int.natCast_mul, Int.natCast_pow]; rfl
  have hhalf_k : (2 ^ k : Int) * 128 = (H : Int) := by
    have hH_def : H = 2 ^ (k + 7) := rfl
    rw [hH_def, Nat.pow_add, Int.natCast_mul, Int.natCast_pow]; rfl
  have hD2 : (D : Int) = 2 * (H : Int) := by
    have hD_def : D = 2 ^ (k + 8) := rfl
    have hH_def : H = 2 ^ (k + 7) := rfl
    rw [hD_def, hH_def, show k + 8 = (k + 7) + 1 from rfl, Nat.pow_succ, Int.natCast_mul]; omega
  have h2k_pos : (0 : Int) < (2 ^ k : Int) := by
    have := Int.ofNat_lt.mpr (Nat.two_pow_pos k); simpa [Int.natCast_pow] using this
  have hm_div := Int.mul_ediv_add_emod m 256
  have hm_mod0 := Int.emod_nonneg m (by decide : (256 : Int) ≠ 0)
  have hm_mod1 := Int.emod_lt_of_pos m (by decide : (0 : Int) < 256)
  have hmul_dk : ∀ q0 : Int, (q0 * 256) * (2 ^ k : Int) = q0 * (D : Int) := by
    intro q0; rw [Int.mul_assoc, Int.mul_comm 256, h256k]
  let Q := m / 256
  let r := m % 256
  have hm_qr : m = 256 * Q + r := hm_div.symm
  have hq1_div : (m + 128) / 256 = if r < 128 then Q else Q + 1 := by
    dsimp [Q, r]; split <;> omega
  rcases hsign with ⟨hpos, hrm_p⟩ | ⟨hneg, hrm_n⟩
  · have hP_nat : (P.natAbs : Int) = P := by omega
    have hS_eq : (S : Int) = rm / 256 := by dsimp [S]; omega
    rw [hP_nat, hP_eq, hS_eq]
    have hprod_qr : m * (2 ^ k : Int) + rem = Q * (D : Int) + (r * (2 ^ k : Int) + rem) := by
      rw [hm_qr]; have := hmul_dk Q; grind
    rw [hprod_qr]
    by_cases hlt128 : r < 128
    · have hrm_val : rm / 256 = Q := by
        rw [hrm_eq, ite_eq_right (by omega), hq1_div, ite_eq_left hlt128]; omega
      rw [hrm_val]
      have hdiff : Q * (D : Int) + (r * (2 ^ k : Int) + rem) - Q * (D : Int) =
          r * (2 ^ k : Int) + rem := by grind
      rw [hdiff]; left
      have hle127 : r * (2 ^ k : Int) ≤ 127 * (2 ^ k : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2k_pos)
      have hge0 : 0 ≤ r * (2 ^ k : Int) := Int.mul_nonneg (by omega) (Int.le_of_lt h2k_pos)
      omega
    · by_cases hgt128 : r > 128 ∨ (r = 128 ∧ rem > 0)
      · have hntie : ¬(m % 256 = 128 ∧ rem = 0) := by dsimp [r] at hgt128; omega
        have hrm_val : rm / 256 = Q + 1 := by
          rw [hrm_eq, ite_eq_right hntie, hq1_div, ite_eq_right hlt128]; omega
        rw [hrm_val]
        have hdiff : Q * (D : Int) + (r * (2 ^ k : Int) + rem) - (Q + 1) * (D : Int) =
            (r * (2 ^ k : Int) + rem) - (D : Int) := by grind
        rw [hdiff]; left
        have hlo128 : (H : Int) < r * (2 ^ k : Int) + rem := by
          rcases hgt128 with h1 | ⟨h1, h2⟩
          · have : 129 * (2 ^ k : Int) ≤ r * (2 ^ k : Int) :=
              Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2k_pos)
            omega
          · rw [h1]; omega
        have hhi255 : r * (2 ^ k : Int) ≤ 255 * (2 ^ k : Int) :=
          Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2k_pos)
        omega
      · have hr128 : r = 128 := by omega
        have hremz : rem = 0 := by omega
        have htie' : m % 256 = 128 ∧ rem = 0 := ⟨hr128, hremz⟩
        right
        by_cases hev : (Q + 1) % 2 = 0
        · have hrm_val : rm / 256 = Q + 1 := by
            rw [hrm_eq, ite_eq_left htie', hq1_div, ite_eq_right hlt128, ite_eq_left hev]; omega
          rw [hrm_val]
          refine ⟨Or.inl ?_, ?_⟩
          · rw [hr128, hremz]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega
        · have hrm_val : rm / 256 = Q := by
            rw [hrm_eq, ite_eq_left htie', hq1_div, ite_eq_right hlt128, ite_eq_right hev]; omega
          rw [hrm_val]
          refine ⟨Or.inr ?_, ?_⟩
          · rw [hr128, hremz]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega
  · have hP_nat : (P.natAbs : Int) = -P := by omega
    have hS_eq : (S : Int) = -(rm / 256) := by dsimp [S]; omega
    rw [hP_nat, hP_eq, hS_eq]
    have hprod_qr : -(m * (2 ^ k : Int) + rem) = (-Q) * (D : Int) - (r * (2 ^ k : Int) + rem) := by
      rw [hm_qr]; have := hmul_dk Q; grind
    rw [hprod_qr]
    by_cases hlt128 : r < 128
    · have hrm_val : rm / 256 = Q := by
        rw [hrm_eq, ite_eq_right (by omega), hq1_div, ite_eq_left hlt128]; omega
      rw [hrm_val]
      have hdiff : (-Q) * (D : Int) - (r * (2 ^ k : Int) + rem) - (-Q) * (D : Int) =
          -(r * (2 ^ k : Int) + rem) := by grind
      rw [hdiff]; left
      have hle127 : r * (2 ^ k : Int) ≤ 127 * (2 ^ k : Int) :=
        Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2k_pos)
      have hge0 : 0 ≤ r * (2 ^ k : Int) := Int.mul_nonneg (by omega) (Int.le_of_lt h2k_pos)
      omega
    · by_cases hgt128 : r > 128 ∨ (r = 128 ∧ rem > 0)
      · have hntie : ¬(m % 256 = 128 ∧ rem = 0) := by dsimp [r] at hgt128; omega
        have hrm_val : rm / 256 = Q + 1 := by
          rw [hrm_eq, ite_eq_right hntie, hq1_div, ite_eq_right hlt128]; omega
        rw [hrm_val]
        have hdiff : (-Q) * (D : Int) - (r * (2 ^ k : Int) + rem) - (-(Q + 1)) * (D : Int) =
            (D : Int) - (r * (2 ^ k : Int) + rem) := by grind
        rw [hdiff]; left
        have hlo128 : (H : Int) < r * (2 ^ k : Int) + rem := by
          rcases hgt128 with h1 | ⟨h1, h2⟩
          · have : 129 * (2 ^ k : Int) ≤ r * (2 ^ k : Int) :=
              Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2k_pos)
            omega
          · rw [h1]; omega
        have hhi255 : r * (2 ^ k : Int) ≤ 255 * (2 ^ k : Int) :=
          Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h2k_pos)
        omega
      · have hr128 : r = 128 := by omega
        have hremz : rem = 0 := by omega
        have htie' : m % 256 = 128 ∧ rem = 0 := ⟨hr128, hremz⟩
        right
        by_cases hev : (Q + 1) % 2 = 0
        · have hrm_val : rm / 256 = Q + 1 := by
            rw [hrm_eq, ite_eq_left htie', hq1_div, ite_eq_right hlt128, ite_eq_left hev]; omega
          rw [hrm_val]
          refine ⟨Or.inr ?_, ?_⟩
          · rw [hr128, hremz]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega
        · have hrm_val : rm / 256 = Q := by
            rw [hrm_eq, ite_eq_left htie', hq1_div, ite_eq_right hlt128, ite_eq_right hev]; omega
          rw [hrm_val]
          refine ⟨Or.inl ?_, ?_⟩
          · rw [hr128, hremz]; grind
          · have : (S : Int) % 2 = 0 := by rw [hS_eq, hrm_val]; omega
            omega

private theorem lo32_mod256_eq (m : BitVec 64) :
    (lo32 m).toNat % 256 = (m.toInt % 256).toNat := by
  have h1 := lo32_toNat m
  have hdiv : (m.toInt % 2 ^ 32) % 256 = m.toInt % 256 := by
    have h32 : (2 ^ 32 : Int) = 256 * 2 ^ 24 := by decide
    have hdm := Int.mul_ediv_add_emod m.toInt (2 ^ 32)
    have hrew : m.toInt = m.toInt % 2 ^ 32 + 256 * (2 ^ 24 * (m.toInt / 2 ^ 32)) := by
      rw [← Int.mul_assoc, ← h32, Int.add_comm]; exact hdm.symm
    conv => rhs; rw [hrew]
    rw [Int.add_mul_emod_self_left]
  have hnn32 := Int.emod_nonneg m.toInt (by decide : (2 ^ 32 : Int) ≠ 0)
  rw [h1, show (256 : Nat) = (256 : Int).toNat from rfl,
      ← Int.toNat_emod hnn32 (by decide : (0 : Int) ≤ 256), hdiv]

private theorem mod256_toNat_eq_128 (x : Int) :
    (x % 256).toNat = 128 ↔ x % 256 = 128 := by
  have h0 := Int.emod_nonneg x (by decide : (256 : Int) ≠ 0)
  omega

private theorem mul_sign_xor (a b : BitVec 64)
    (ha : 2 ^ 60 ≤ a.toInt.natAbs) (hb : 2 ^ 60 ≤ b.toInt.natAbs) :
    (a.toInt * b.toInt < 0) ↔ (a.msb != b.msb) = true := by
  rw [BitVec.msb_eq_toInt, BitVec.msb_eq_toInt]
  have ha_nz : a.toInt ≠ 0 := by omega
  have hb_nz : b.toInt ≠ 0 := by omega
  by_cases ha_n : a.toInt < 0 <;> by_cases hb_n : b.toInt < 0 <;> simp [ha_n, hb_n]
  · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg ha_n hb_n)
  · exact Int.mul_neg_of_neg_of_pos ha_n (by omega)
  · exact Int.mul_neg_of_pos_of_neg (by omega) hb_n
  · exact Int.le_of_lt (Int.mul_pos (by omega) (by omega))

private theorem int_eq_add_sub (a b : Int) : a = b + (a - b) := by omega

private theorem rat_lt_of_mul_lt_mul_pos {a b d : Rat} (hd : 0 < d) (h : a * d < b * d) :
    a < b := by
  have hinv : 0 < d⁻¹ := Rat.inv_pos.mpr hd
  have hne : d ≠ 0 := Rat.ne_of_gt hd
  have h1 := Rat.mul_lt_mul_of_pos_right h hinv
  rw [Rat.mul_assoc, Rat.mul_inv_cancel d hne, Rat.mul_one,
      Rat.mul_assoc, Rat.mul_inv_cancel d hne, Rat.mul_one] at h1
  exact h1

private theorem rat_le_of_mul_le_mul_pos {a b d : Rat} (hd : 0 < d) (h : a * d ≤ b * d) :
    a ≤ b := by
  by_cases heq : a * d = b * d
  · have hne : d ≠ 0 := Rat.ne_of_gt hd
    have h1 := congrArg (· * d⁻¹) heq
    simp only [Rat.mul_assoc, Rat.mul_inv_cancel d hne, Rat.mul_one] at h1
    rw [h1]; exact Rat.le_refl
  · exact Rat.le_of_lt (rat_lt_of_mul_lt_mul_pos hd (by grind))

private theorem rat_mul_neg_of_neg_of_pos {a b : Rat} (ha : a < 0) (hb : 0 < b) :
    a * b < 0 := by
  have h1 := Rat.mul_pos (a := -a) (b := b) (by grind) hb
  grind

private theorem int_abs_bounds_60_61 {x : Int}
    (h : ((2 ^ 60 : Int) ≤ x ∧ x ≤ (2 ^ 61 : Int)) ∨
         (-(2 ^ 61 : Int) ≤ x ∧ x ≤ -(2 ^ 60 : Int))) :
    2 ^ 60 ≤ x.natAbs ∧ x.natAbs ≤ 2 ^ 61 := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega

private theorem big_abs_ge_121 {P top : Int} {mid low : Nat}
    (hprod : top * 2 ^ 64 + (mid : Int) * 2 ^ 32 + (low : Int) = P)
    (hmid : mid < 2 ^ 32) (hlow : low < 2 ^ 32)
    (hbig : top ≥ (2 ^ 57 : Int) ∨ top < -(2 ^ 57 : Int)) :
    2 ^ 121 ≤ P.natAbs := by
  omega

private theorem neg2_60_le_2_61 : -(2 ^ 60 : Int) ≤ (2 ^ 61 : Int) := by omega
private theorem neg2_61_le_2_60 : -(2 ^ 61 : Int) ≤ (2 ^ 60 : Int) := by omega
private theorem zero_lt_2_60 : (0 : Int) < (2 ^ 60 : Int) := by omega
private theorem neg2_60_lt_zero : -(2 ^ 60 : Int) < 0 := by omega
private theorem zero_le_2_60 : (0 : Int) ≤ (2 ^ 60 : Int) := by omega
private theorem neg2_60_le_zero : -(2 ^ 60 : Int) ≤ 0 := by omega
private theorem pow61_div_256_le : 2 ^ 61 / 256 ≤ 2 ^ 53 := by omega

/-! ## Core fast-path theorem for `ufp64RoundProduct` -/

/-- For any valid `a, b` with exact product `p` of `a.m * b.m`, the integer-rounded value `r_int`
(either `r0` if `¬tie ∨ sticky ≠ 0`, or `r0` with bit 8 cleared if exact tie) satisfies:
1. `2^60 ≤ |r_int.m| ≤ 2^61` and `(r_int.m &&& 0xFF) = 0`,
2. `r_int.m.msb = (a.m.msb != b.m.msb)`,
3. When `e` is finite with `-1022 < e < 1022` (so `a, b` are finite),
   `(roundBits .binary64 .nearestEven ((a.m * 2^(ea - 60)) * (b.m * 2^(eb - 60)))).1 = ufp64ToDouble r_int`. -/
private theorem roundProduct_core (p : Product128) (a b : Ufp64)
    (ha_lo : 2 ^ 60 ≤ a.m.toInt.natAbs) (ha_hi : a.m.toInt.natAbs ≤ 2 ^ 61)
    (hb_lo : 2 ^ 60 ≤ b.m.toInt.natAbs) (hb_hi : b.m.toInt.natAbs ≤ 2 ^ 61)
    (hprod : p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32 + (p.low.toNat : Int) =
      a.m.toInt * b.m.toInt) :
    let topHi := hi32 p.top
    let topLo := lo32 p.top
    let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
    let sh : Nat := if big then 3 else 4
    let lo := ptxFunnelShl p.mid topLo sh
    let m := makeI64 lo (ptxFunnelShl topLo topHi sh)
    let r0m := (m + 0x80#64) &&& (~~~0xFF#64)
    let tie := ((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32
    let exactTie := tie && (((p.mid <<< sh) ||| p.low) == 0#32)
    let rm := if exactTie then r0m &&& (~~~0x100#64) else r0m
    (2 ^ 60 ≤ r0m.toInt.natAbs ∧ r0m.toInt.natAbs ≤ 2 ^ 61 ∧ (r0m &&& 0xFF#64) = 0#64 ∧
      r0m.msb = (a.m.msb != b.m.msb)) ∧
    (2 ^ 60 ≤ rm.toInt.natAbs ∧ rm.toInt.natAbs ≤ 2 ^ 61 ∧ (rm &&& 0xFF#64) = 0#64 ∧
      rm.msb = (a.m.msb != b.m.msb)) ∧
    (∀ ea eb : Int, let e := ea + eb + (if big then 1 else 0);
      -1022 < e → e < 1022 →
      (IEEEFloat.roundBits Format.binary64 .nearestEven
        (((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
         ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)))).1 =
      ufp64ToDouble ⟨rm, .finite e⟩) := by
  intro topHi topLo big sh lo m r0m tie exactTie rm
  have hmid_lt : p.mid.toNat < 2 ^ 32 := p.mid.isLt
  have hlow_lt : p.low.toNat < 2 ^ 32 := p.low.isLt
  have hab_abs : (a.m.toInt * b.m.toInt).natAbs = a.m.toInt.natAbs * b.m.toInt.natAbs := Int.natAbs_mul _ _
  have hab_lo : 2 ^ 120 ≤ (a.m.toInt * b.m.toInt).natAbs := by
    rw [hab_abs]
    calc 2 ^ 120 = 2 ^ 60 * 2 ^ 60 := by rw [← Nat.pow_add]
      _ ≤ a.m.toInt.natAbs * b.m.toInt.natAbs := Nat.mul_le_mul ha_lo hb_lo
  have hab_hi : (a.m.toInt * b.m.toInt).natAbs ≤ 2 ^ 122 := by
    rw [hab_abs]
    calc a.m.toInt.natAbs * b.m.toInt.natAbs ≤ 2 ^ 61 * 2 ^ 61 := Nat.mul_le_mul ha_hi hb_hi
      _ = 2 ^ 122 := by rw [← Nat.pow_add]
  have htop_b : -(2 ^ 58 : Int) ≤ p.top.toInt ∧ p.top.toInt ≤ (2 ^ 58 : Int) := by omega
  have htopHi_i : topHi.toInt = p.top.toInt / 2 ^ 32 := hi32_toInt p.top
  have hbig_iff : big ↔ (p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int)) := by
    have h1 : big ↔ (topHi + 0x02000000#32).toNat ≥ 0x04000000 := Iff.rfl
    rw [h1, big_iff topHi (by omega) (by omega), htopHi_i]
    omega
  have hsh_cases : (big ∧ sh = 3) ∨ (¬big ∧ sh = 4) := by
    by_cases h : big
    · left; exact ⟨h, by simp [sh, h]⟩
    · right; exact ⟨h, by simp [sh, h]⟩
  have hsh_le : sh ≤ 32 := by rcases hsh_cases with ⟨_, h⟩ | ⟨_, h⟩ <;> omega
  have htop_split : makeI64 topLo topHi = p.top := makeI64_split p.top
  -- Exact value of `m.toInt` via `funnelShl_pair_toInt`.
  have hnum_b :
      -(2 ^ 95 : Int) ≤ (p.top.toInt * 2 ^ 32 + p.mid.toNat) * (2 ^ sh : Int) ∧
      (p.top.toInt * 2 ^ 32 + p.mid.toNat) * (2 ^ sh : Int) < (2 ^ 95 : Int) := by
    rcases hsh_cases with ⟨_, hs⟩ | ⟨_, hs⟩ <;> rw [hs] <;> omega
  have hm_eq : m.toInt = ((p.top.toInt * 2 ^ 32 + p.mid.toNat) * (2 ^ sh : Int)) / 2 ^ 32 := by
    have hf := funnelShl_pair_toInt p.mid topLo topHi sh hsh_le
      (by rw [htop_split]; exact hnum_b.1) (by rw [htop_split]; exact hnum_b.2)
    rw [htop_split] at hf; exact hf
  -- Relate `a.m * b.m` to `m.toInt * 2^(64 - sh) + rem_m` with `0 ≤ rem_m < 2^(64 - sh)`.
  let k : Nat := 64 - sh
  let rem_m : Int := a.m.toInt * b.m.toInt - m.toInt * (2 ^ k : Int)
  have hrem_b : 0 ≤ rem_m ∧ rem_m < (2 ^ k : Int) ∧
      (rem_m = 0 ↔ ((p.mid.toNat * 2 ^ sh) % 2 ^ 32 = 0 ∧ p.low.toNat = 0)) := by
    rcases hsh_cases with ⟨_, hs⟩ | ⟨_, hs⟩
    · have hk : k = 61 := by simp only [k, hs]
      have hrem_eq : rem_m = a.m.toInt * b.m.toInt - m.toInt * (2 ^ 61 : Int) := by
        show a.m.toInt * b.m.toInt - m.toInt * (2 ^ k : Int) = _; rw [hk]
      rw [hrem_eq, hk, hs]
      rw [hs] at hm_eq
      rw [hm_eq]; exact rem_split_3 hprod hmid_lt hlow_lt
    · have hk : k = 60 := by simp only [k, hs]
      have hrem_eq : rem_m = a.m.toInt * b.m.toInt - m.toInt * (2 ^ 60 : Int) := by
        show a.m.toInt * b.m.toInt - m.toInt * (2 ^ k : Int) = _; rw [hk]
      rw [hrem_eq, hk, hs]
      rw [hs] at hm_eq
      rw [hm_eq]; exact rem_split_4 hprod hmid_lt hlow_lt
  -- Exact bounds on `m.toInt` by sign of `a.m * b.m`.
  have hm_bounds :
      (a.m.toInt * b.m.toInt > 0 → (2 ^ 60 : Int) ≤ m.toInt ∧ m.toInt ≤ (2 ^ 61 : Int) ∧
        (m.toInt = (2 ^ 61 : Int) → rem_m = 0)) ∧
      (a.m.toInt * b.m.toInt < 0 → -(2 ^ 61 : Int) ≤ m.toInt ∧ m.toInt ≤ -(2 ^ 60 : Int) ∧
        (m.toInt = -(2 ^ 60 : Int) → rem_m = 0)) := by
    have hrem0 := hrem_b.1
    have hrem1 := hrem_b.2.1
    rcases hsh_cases with ⟨hb, hs⟩ | ⟨hb, hs⟩
    · have hbig' : p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int) :=
        hbig_iff.mp hb
      have hk : k = 61 := by simp only [k, hs]
      have hrem_eq : rem_m = a.m.toInt * b.m.toInt - m.toInt * (2 ^ 61 : Int) := by
        show a.m.toInt * b.m.toInt - m.toInt * (2 ^ k : Int) = _; rw [hk]
      rw [hrem_eq] at hrem0 hrem1 ⊢; rw [hk] at hrem1
      exact hm_bounds_big hprod ⟨Int.natCast_nonneg _, Int.ofNat_lt.mpr hmid_lt⟩
        ⟨Int.natCast_nonneg _, Int.ofNat_lt.mpr hlow_lt⟩ hab_lo hab_hi hbig' hrem0 hrem1
    · have hnbig' : -(2 ^ 57 : Int) ≤ p.top.toInt ∧ p.top.toInt < (2 ^ 57 : Int) := by
        have hnot : ¬(p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int)) :=
          fun h => hb (hbig_iff.mpr h)
        omega
      have hk : k = 60 := by simp only [k, hs]
      have hrem_eq : rem_m = a.m.toInt * b.m.toInt - m.toInt * (2 ^ 60 : Int) := by
        show a.m.toInt * b.m.toInt - m.toInt * (2 ^ k : Int) = _; rw [hk]
      rw [hrem_eq] at hrem0 hrem1 ⊢; rw [hk] at hrem1
      exact hm_bounds_small hprod ⟨Int.natCast_nonneg _, Int.ofNat_lt.mpr hmid_lt⟩
        ⟨Int.natCast_nonneg _, Int.ofNat_lt.mpr hlow_lt⟩ hab_lo hab_hi hnbig' hrem0 hrem1
  have hab_nz : a.m.toInt * b.m.toInt ≠ 0 := by
    intro h; rw [h] at hab_lo; exact Nat.not_le.mpr (Nat.two_pow_pos 120) hab_lo
  have hm_all_b : -(2 ^ 61 : Int) ≤ m.toInt ∧ m.toInt ≤ (2 ^ 61 : Int) := by
    rcases Int.lt_or_gt_of_ne hab_nz with h | h
    · have := hm_bounds.2 h; exact ⟨this.1, Int.le_trans this.2.1 neg2_60_le_2_61⟩
    · have := hm_bounds.1 h; exact ⟨Int.le_trans neg2_61_le_2_60 this.1, this.2.1⟩
  have hr0_i : r0m.toInt = ((m.toInt + 128) / 256) * 256 :=
    round_add_and_toInt m hm_all_b.1 hm_all_b.2
  have hlo_mod : lo.toNat % 256 = (m.toInt % 256).toNat := by
    have h2 : lo32 m = lo := makeI64_lo32 _ _
    rw [← h2]; exact lo32_mod256_eq m
  have htie_iff : tie = true ↔ m.toInt % 256 = 128 := by
    show (((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) = true ↔ _
    rw [tie_flag_iff, hlo_mod, mod256_toNat_eq_128]
  have hsticky_iff : (((p.mid <<< sh) ||| p.low) == 0#32) = true ↔ rem_m = 0 := by
    rw [sticky_zero_iff p.mid p.low sh, ← hrem_b.2.2]
  have hexactTie_iff : exactTie = true ↔ (m.toInt % 256 = 128 ∧ rem_m = 0) := by
    show (tie && (((p.mid <<< sh) ||| p.low) == 0#32)) = true ↔ _
    rw [Bool.and_eq_true, htie_iff, hsticky_iff]
  have hr0_256 : 256 ∣ r0m.toInt.natAbs := dvd_256_of_mul hr0_i
  have hr0_low : (r0m &&& 0xFF#64) = 0#64 := (ufp64_low8_zero_iff r0m).mpr hr0_256
  have hr0_bounds :
      (a.m.toInt * b.m.toInt > 0 → (2 ^ 60 : Int) ≤ r0m.toInt ∧ r0m.toInt ≤ (2 ^ 61 : Int)) ∧
      (a.m.toInt * b.m.toInt < 0 → -(2 ^ 61 : Int) ≤ r0m.toInt ∧ r0m.toInt ≤ -(2 ^ 60 : Int)) := by
    constructor <;> intro hsg
    · have hm := hm_bounds.1 hsg; have rb := round256_pos_bounds hm.1 hm.2.1
      rw [hr0_i]; exact ⟨rb.1, rb.2.1⟩
    · have hm := hm_bounds.2 hsg; have rb := round256_neg_bounds hm.1 hm.2.1
      rw [hr0_i]; exact ⟨rb.1, rb.2.1⟩
  have hsign_xor : (a.m.toInt * b.m.toInt < 0) ↔ (a.m.msb != b.m.msb) = true :=
    mul_sign_xor a.m b.m ha_lo hb_lo
  have hr0_msb : r0m.msb = (a.m.msb != b.m.msb) := by
    rw [BitVec.msb_eq_toInt]
    cases hxor : (a.m.msb != b.m.msb)
    · simp only [decide_eq_false_iff_not]
      have hpos : a.m.toInt * b.m.toInt > 0 := by
        have hnot : ¬(a.m.toInt * b.m.toInt < 0) := by rw [hsign_xor, hxor]; decide
        rcases Int.lt_or_gt_of_ne hab_nz with h | h
        · exact absurd h hnot
        · exact h
      have hge := (hr0_bounds.1 hpos).1
      exact Int.not_lt.mpr (Int.le_trans zero_le_2_60 hge)
    · simp only [decide_eq_true_eq]
      have hneg : a.m.toInt * b.m.toInt < 0 := hsign_xor.mpr hxor
      have hle := (hr0_bounds.2 hneg).2
      exact Int.lt_of_le_of_lt hle neg2_60_lt_zero
  have hrm_i : rm.toInt =
      if m.toInt % 256 = 128 ∧ rem_m = 0 then
        if ((m.toInt + 128) / 256) % 2 = 0 then ((m.toInt + 128) / 256) * 256
        else ((m.toInt + 128) / 256) * 256 - 256
      else ((m.toInt + 128) / 256) * 256 := by
    show (if exactTie = true then r0m &&& ~~~0x100#64 else r0m).toInt = _
    by_cases ht : exactTie = true
    · have ht' := hexactTie_iff.mp ht
      simp only [ht, ht', and_self, ↓reduceIte]
      have hr0_all : -(2 ^ 61 : Int) ≤ r0m.toInt ∧ r0m.toInt ≤ (2 ^ 61 : Int) := by
        rcases Int.lt_or_gt_of_ne hab_nz with h | h
        · have := hr0_bounds.2 h; exact ⟨this.1, Int.le_trans this.2 neg2_60_le_2_61⟩
        · have := hr0_bounds.1 h; exact ⟨Int.le_trans neg2_61_le_2_60 this.1, this.2⟩
      rw [clear_bit8_toInt r0m hr0_all.1 hr0_all.2 hr0_256, hr0_i,
          Int.mul_ediv_cancel _ (by decide : (256 : Int) ≠ 0)]
    · have ht' : ¬(m.toInt % 256 = 128 ∧ rem_m = 0) := fun h => ht (hexactTie_iff.mpr h)
      simp only [ht, ht', ↓reduceIte]; exact hr0_i
  have hrm_bounds :
      (a.m.toInt * b.m.toInt > 0 → (2 ^ 60 : Int) ≤ rm.toInt ∧ rm.toInt ≤ (2 ^ 61 : Int)) ∧
      (a.m.toInt * b.m.toInt < 0 → -(2 ^ 61 : Int) ≤ rm.toInt ∧ rm.toInt ≤ -(2 ^ 60 : Int)) := by
    constructor <;> intro hsg
    · have hm := hm_bounds.1 hsg; have rb := round256_pos_bounds hm.1 hm.2.1
      rw [hrm_i]; split
      · rename_i ht; split
        · exact ⟨rb.1, rb.2.1⟩
        · exact rb.2.2 ht.1
      · exact ⟨rb.1, rb.2.1⟩
    · have hm := hm_bounds.2 hsg; have rb := round256_neg_bounds hm.1 hm.2.1
      rw [hrm_i]; split
      · rename_i ht; split
        · exact ⟨rb.1, rb.2.1⟩
        · exact rb.2.2 ht.1
      · exact ⟨rb.1, rb.2.1⟩
  have hrm_256 : 256 ∣ rm.toInt.natAbs := by
    by_cases ht : m.toInt % 256 = 128 ∧ rem_m = 0
    · by_cases hev : ((m.toInt + 128) / 256) % 2 = 0
      · exact dvd_256_of_mul (by rw [hrm_i, ite_eq_left ht, ite_eq_left hev])
      · exact dvd_256_of_mul_sub (by rw [hrm_i, ite_eq_left ht, ite_eq_right hev])
    · exact dvd_256_of_mul (by rw [hrm_i, ite_eq_right ht])
  have hrm_low : (rm &&& 0xFF#64) = 0#64 := (ufp64_low8_zero_iff rm).mpr hrm_256
  have hrm_msb : rm.msb = (a.m.msb != b.m.msb) := by
    rw [BitVec.msb_eq_toInt]
    cases hxor : (a.m.msb != b.m.msb)
    · simp only [decide_eq_false_iff_not]
      have hpos : a.m.toInt * b.m.toInt > 0 := by
        have hnot : ¬(a.m.toInt * b.m.toInt < 0) := by rw [hsign_xor, hxor]; decide
        rcases Int.lt_or_gt_of_ne hab_nz with h | h
        · exact absurd h hnot
        · exact h
      have hge := (hrm_bounds.1 hpos).1
      exact Int.not_lt.mpr (Int.le_trans zero_le_2_60 hge)
    · simp only [decide_eq_true_eq]
      have hneg : a.m.toInt * b.m.toInt < 0 := hsign_xor.mpr hxor
      have hle := (hrm_bounds.2 hneg).2
      exact Int.lt_of_le_of_lt hle neg2_60_lt_zero
  have hr0_abs : 2 ^ 60 ≤ r0m.toInt.natAbs ∧ r0m.toInt.natAbs ≤ 2 ^ 61 :=
    int_abs_bounds_60_61 (by
      rcases Int.lt_or_gt_of_ne hab_nz with h | h
      · exact Or.inr (hr0_bounds.2 h)
      · exact Or.inl (hr0_bounds.1 h))
  have hrm_abs : 2 ^ 60 ≤ rm.toInt.natAbs ∧ rm.toInt.natAbs ≤ 2 ^ 61 :=
    int_abs_bounds_60_61 (by
      rcases Int.lt_or_gt_of_ne hab_nz with h | h
      · exact Or.inr (hrm_bounds.2 h)
      · exact Or.inl (hrm_bounds.1 h))
  refine ⟨⟨hr0_abs.1, hr0_abs.2, hr0_low, hr0_msb⟩,
          ⟨hrm_abs.1, hrm_abs.2, hrm_low, hrm_msb⟩, ?_⟩
  intro ea eb e he_lo he_hi
  let q : Rat := ((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
                 ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60))
  have hk_add : (ea - 60) + (eb - 60) = (e - 52) - ((k + 8 : Nat) : Int) := by
    have he_def : e = ea + eb + (if big then 1 else 0) := rfl
    have hk_def : k = 64 - sh := rfl
    rw [he_def, hk_def]
    rcases hsh_cases with ⟨hb, hs⟩ | ⟨hb, hs⟩ <;> simp only [hb, hs, ↓reduceIte] <;> omega
  have hq_eq : q = ((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) *
      (2 : Rat) ^ (e - 52) := by
    have hq_def : q = ((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
        ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) := rfl
    rw [hq_def]
    have hpow : (2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60) =
        (2 : Rat) ^ (e - 52) / ((2 ^ (k + 8) : Nat) : Rat) := by
      rw [← RoundInterval.zpow_add' (by decide), hk_add, RoundInterval.zpow_sub' (by decide),
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    rw [Rat.intCast_mul]
    calc (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) * ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60))
        = ((a.m.toInt : Rat) * (b.m.toInt : Rat)) * ((2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60)) := by
          grind
      _ = ((a.m.toInt : Rat) * (b.m.toInt : Rat)) * ((2 : Rat) ^ (e - 52) / ((2 ^ (k + 8) : Nat) : Rat)) := by
          rw [hpow]
      _ = ((a.m.toInt : Rat) * (b.m.toInt : Rat)) / ((2 ^ (k + 8) : Nat) : Rat) * (2 : Rat) ^ (e - 52) := by
          grind
  have hden_pos : (0 : Rat) < ((2 ^ (k + 8) : Nat) : Rat) :=
    Rat.natCast_pos.mpr (Nat.two_pow_pos _)
  have hpow_pos : (0 : Rat) < (2 : Rat) ^ (e - 52) := RoundInterval.zpow_pos' (by decide) _
  have hq_sign : (rm.toInt > 0 ∧ 0 < q) ∨ (rm.toInt < 0 ∧ q < 0) := by
    rcases Int.lt_or_gt_of_ne hab_nz with hneg | hpos
    · right
      have hrm_n := Int.lt_of_le_of_lt (hrm_bounds.2 hneg).2 neg2_60_lt_zero
      refine ⟨hrm_n, ?_⟩
      rw [hq_eq]
      have hnum_n : ((a.m.toInt * b.m.toInt : Int) : Rat) < 0 := by
        have := Rat.intCast_lt_intCast.mpr hneg; simpa using this
      have hdiv_n : ((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) < 0 := by
        rw [Rat.div_def]; exact rat_mul_neg_of_neg_of_pos hnum_n (Rat.inv_pos.mpr hden_pos)
      exact rat_mul_neg_of_neg_of_pos hdiv_n hpow_pos
    · left
      have hrm_p := Int.lt_of_lt_of_le zero_lt_2_60 (hrm_bounds.1 hpos).1
      refine ⟨hrm_p, ?_⟩
      rw [hq_eq]
      have hnum_p : (0 : Rat) < ((a.m.toInt * b.m.toInt : Int) : Rat) := by
        have := Rat.intCast_lt_intCast.mpr hpos; simpa using this
      have hdiv_p : 0 < ((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) := by
        rw [Rat.div_def]; exact Rat.mul_pos hnum_p (Rat.inv_pos.mpr hden_pos)
      exact Rat.mul_pos hdiv_p hpow_pos
  apply roundBits_ufp64 hrm_abs.1 hrm_abs.2 hrm_low (Int.le_of_lt he_lo) (Int.le_of_lt he_hi) hq_sign
  dsimp only
  let S := rm.toInt.natAbs / 256
  let x := (if q < 0 then -q else q) / (2 : Rat) ^ (e - 52)
  have hx_eq : x = ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) := by
    have hx_def : x = (if q < 0 then -q else q) / (2 : Rat) ^ (e - 52) := rfl
    rw [hx_def]
    rcases hq_sign with ⟨hrm_p, hq_p⟩ | ⟨hrm_n, hq_n⟩
    · have hn : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hq_p)
      rw [ite_eq_right hn, hq_eq, Rat.mul_div_cancel (Rat.ne_of_gt hpow_pos)]
      apply congrArg (· / ((2 ^ (k + 8) : Nat) : Rat))
      have hpos : 0 ≤ a.m.toInt * b.m.toInt := by
        rcases Int.lt_or_gt_of_ne hab_nz with h | h
        · exfalso; have := (hrm_bounds.2 h).2
          exact Int.not_lt.mpr (Int.le_trans this neg2_60_le_zero) hrm_p
        · exact Int.le_of_lt h
      rw [← Rat.intCast_natCast, Int.ofNat_natAbs_of_nonneg hpos]
    · rw [ite_eq_left hq_n, hq_eq]
      have hneg_div : -(((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) *
          (2 : Rat) ^ (e - 52)) / (2 : Rat) ^ (e - 52) =
          -(((a.m.toInt * b.m.toInt : Int) : Rat)) / ((2 ^ (k + 8) : Nat) : Rat) := by
        have hne := Rat.ne_of_gt hpow_pos; grind
      rw [hneg_div]
      apply congrArg (· / ((2 ^ (k + 8) : Nat) : Rat))
      have hneg : a.m.toInt * b.m.toInt < 0 := by
        rcases Int.lt_or_gt_of_ne hab_nz with h | h
        · exact h
        · exfalso; have := (hrm_bounds.1 h).1
          exact Int.not_lt.mpr (Int.le_trans zero_le_2_60 this) hrm_n
      have habs_neg : ((a.m.toInt * b.m.toInt).natAbs : Int) = -(a.m.toInt * b.m.toInt) :=
        Int.ofNat_natAbs_of_nonpos (Int.le_of_lt hneg)
      rw [← Rat.intCast_natCast, habs_neg, Rat.intCast_neg]
  -- Now compare `x * 2^(k+8) = |a*b|` against `S * 2^(k+8)` using integer arithmetic!
  let D : Nat := 2 ^ (k + 8)
  let H : Nat := 2 ^ (k + 7)
  have hD_eq : D = 2 * H := by
    show 2 ^ (k + 8) = 2 * 2 ^ (k + 7)
    rw [show k + 8 = (k + 7) + 1 from rfl, Nat.pow_succ, Nat.mul_comm]
  have hD_pos : 0 < D := Nat.two_pow_pos _
  have hD_rat : (0 : Rat) < (D : Rat) := Rat.natCast_pos.mpr hD_pos
  have hD_ne : (D : Rat) ≠ 0 := Rat.ne_of_gt hD_rat
  -- Express `|a*b|` vs `S * D` directly in `Int` via `int_round256_spec`!
  have hS_int :
      (((a.m.toInt * b.m.toInt).natAbs : Int) - (S : Int) * (D : Int) > -(H : Int) ∧
       ((a.m.toInt * b.m.toInt).natAbs : Int) - (S : Int) * (D : Int) < (H : Int)) ∨
      ((((a.m.toInt * b.m.toInt).natAbs : Int) - (S : Int) * (D : Int) = -(H : Int) ∨
        ((a.m.toInt * b.m.toInt).natAbs : Int) - (S : Int) * (D : Int) = (H : Int)) ∧ S % 2 = 0) := by
    have hprod_m : a.m.toInt * b.m.toInt = m.toInt * (2 ^ k : Int) + rem_m :=
      int_eq_add_sub (a.m.toInt * b.m.toInt) (m.toInt * (2 ^ k : Int))
    have hsg_pm : (a.m.toInt * b.m.toInt > 0 ∧ rm.toInt > 0) ∨
        (a.m.toInt * b.m.toInt < 0 ∧ rm.toInt < 0) := by
      rcases Int.lt_or_gt_of_ne hab_nz with hneg | hpos
      · right; exact ⟨hneg, Int.lt_of_le_of_lt (hrm_bounds.2 hneg).2 neg2_60_lt_zero⟩
      · left; exact ⟨hpos, Int.lt_of_lt_of_le zero_lt_2_60 (hrm_bounds.1 hpos).1⟩
    exact int_round256_spec hab_nz hprod_m hrem_b.1 hrem_b.2.1 hrm_i hsg_pm
  -- Convert integer `hS_int` into rational `NearEven` / top-of-binade bounds!
  have h_mul_D : x * (D : Rat) = ((a.m.toInt * b.m.toInt).natAbs : Rat) := by
    rw [hx_eq]; exact Rat.div_mul_cancel hD_ne
  have hH_rat : (H : Rat) = (D : Rat) / 2 := by
    have h2 : ((2 : Nat) : Rat) = 2 := rfl
    have : (D : Rat) = 2 * (H : Rat) := by rw [hD_eq, Rat.natCast_mul, h2]
    grind
  have hNearEven : RoundInterval.NearEven x S := by
    unfold RoundInterval.NearEven
    rcases hS_int with ⟨h1, h2⟩ | ⟨h1 | h1, hev⟩
    · left
      have h1r : -((H : Int) : Rat) < (((a.m.toInt * b.m.toInt).natAbs : Int) : Rat) -
          ((S : Int) : Rat) * ((D : Int) : Rat) := by
        have := Rat.intCast_lt_intCast.mpr h1
        simpa [Rat.intCast_neg, Rat.intCast_sub, Rat.intCast_mul] using this
      have h2r : (((a.m.toInt * b.m.toInt).natAbs : Int) : Rat) -
          ((S : Int) : Rat) * ((D : Int) : Rat) < ((H : Int) : Rat) := by
        have := Rat.intCast_lt_intCast.mpr h2
        simpa [Rat.intCast_sub, Rat.intCast_mul] using this
      simp only [Rat.intCast_natCast] at h1r h2r
      rw [← h_mul_D, hH_rat] at h1r h2r
      constructor
      · exact rat_lt_of_mul_lt_mul_pos hD_rat (by grind)
      · exact rat_lt_of_mul_lt_mul_pos hD_rat (by grind)
    · right
      refine ⟨Or.inl ?_, hev⟩
      have h1r : (((a.m.toInt * b.m.toInt).natAbs : Int) : Rat) -
          ((S : Int) : Rat) * ((D : Int) : Rat) = -((H : Int) : Rat) := by
        have := congrArg (fun z : Int => (z : Rat)) h1
        simpa [Rat.intCast_neg, Rat.intCast_sub, Rat.intCast_mul] using this
      simp only [Rat.intCast_natCast] at h1r
      rw [← h_mul_D, hH_rat] at h1r
      grind
    · right
      refine ⟨Or.inr ?_, hev⟩
      have h1r : (((a.m.toInt * b.m.toInt).natAbs : Int) : Rat) -
          ((S : Int) : Rat) * ((D : Int) : Rat) = ((H : Int) : Rat) := by
        have := congrArg (fun z : Int => (z : Rat)) h1
        simpa [Rat.intCast_sub, Rat.intCast_mul] using this
      simp only [Rat.intCast_natCast] at h1r
      rw [← h_mul_D, hH_rat] at h1r
      grind
  -- Lower bound `2^52 ≤ x` ALWAYS holds because `|a * b| ≥ 2^(k + 60) = 2^52 * D`!
  have hx_ge_52 : ((2 ^ 52 : Nat) : Rat) ≤ x := by
    have hge_nat : 2 ^ 52 * D ≤ (a.m.toInt * b.m.toInt).natAbs := by
      rcases hsh_cases with ⟨hb, hs⟩ | ⟨hb, hs⟩
      · have hbig' : p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int) :=
          hbig_iff.mp hb
        have hD69 : D = 2 ^ 69 := by show 2 ^ (64 - sh + 8) = 2 ^ 69; rw [hs]
        rw [hD69]
        have h2121 : 2 ^ 52 * 2 ^ 69 = 2 ^ 121 := by rw [← Nat.pow_add]
        rw [h2121]; exact big_abs_ge_121 hprod hmid_lt hlow_lt hbig'
      · have hD68 : D = 2 ^ 68 := by show 2 ^ (64 - sh + 8) = 2 ^ 68; rw [hs]
        rw [hD68]
        have h2120 : 2 ^ 52 * 2 ^ 68 = 2 ^ 120 := by rw [← Nat.pow_add]
        rw [h2120]; exact hab_lo
    have hge_rat : ((2 ^ 52 : Nat) : Rat) * (D : Rat) ≤ ((a.m.toInt * b.m.toInt).natAbs : Rat) := by
      have := Rat.natCast_le_natCast.mpr hge_nat
      rwa [Rat.natCast_mul] at this
    rw [← h_mul_D] at hge_rat
    exact rat_le_of_mul_le_mul_pos hD_rat hge_rat
  by_cases hSlt : S < 2 ^ 53
  · rw [ite_eq_left hSlt]
    exact ⟨hNearEven, fun _ => by grind⟩
  · rw [ite_eq_right hSlt]
    have hSeq : S = 2 ^ 53 := by
      have hle : S ≤ 2 ^ 53 := by
        show rm.toInt.natAbs / 256 ≤ 2 ^ 53
        exact Nat.le_trans (Nat.div_le_div_right (c := 256) hrm_abs.2) pow61_div_256_le
      exact Nat.le_antisymm hle (Nat.le_of_not_lt hSlt)
    rw [← hSeq]
    have h1 := hNearEven.sub_half_le
    have h2 := hNearEven.le_add_half
    grind

/-! ## Top-level validity and bit-exactness theorems for `ufp64Mul` and `ufp64Sqr` -/

theorem ufp64RoundProduct_valid (P : Policy) (p : Product128) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid)
    (hprod : a.exp ≠ .nan → b.exp ≠ .nan →
      p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32 + (p.low.toNat : Int) =
      a.m.toInt * b.m.toInt)
    (warpCold1 warpCold2 : Bool)
    (hw1 : let topHi := hi32 p.top
           let topLo := lo32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let sh : Nat := if big then 3 else 4
           let lo := ptxFunnelShl p.mid topLo sh
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → warpCold1 = true)
    (hw2 : let topHi := hi32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           (!(e.absLt 1022) && (e != .negInf)) = true → warpCold2 = true) :
    (ufp64RoundProduct P p a b warpCold1 warpCold2).Valid := by
  unfold ufp64RoundProduct
  dsimp only
  let topHi := hi32 p.top
  let topLo := lo32 p.top
  let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
  let sh : Nat := if big then 3 else 4
  let lo := ptxFunnelShl p.mid topLo sh
  let e0 := a.exp.add b.exp
  let e := if big then e0.add (.finite 1) else e0
  cases hae : a.exp <;> cases hbe : b.exp
  all_goals
    try (
      -- Any NaN, posInf, or (negInf + posInf) forces `e` to be `nan` or `posInf`,
      -- hence `range = true` and `e != negInf`, so `warpCold1 = true` and `warpCold2 = true`!
      have he_not_fin : e.absLt 1022 = false := by
        dsimp [e, e0]; rw [hae, hbe]; split <;> rfl
      have he_ne_neg : (e != .negInf) = true := by
        dsimp [e, e0]; rw [hae, hbe]; split <;> rfl
      have hwc1 : warpCold1 = true := hw1 (by
        change ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true
        rw [he_not_fin]; simp)
      have hwc2 : warpCold2 = true := hw2 (by
        change (!(e.absLt 1022) && (e != .negInf)) = true
        rw [he_not_fin, he_ne_neg]; rfl)
      simp only [hwc1, hwc2, ↓reduceIte]
      exact ufp64FromDouble_valid _)
  -- Remaining 4 cases: `(finite, finite)`, `(finite, negInf)`, `(negInf, finite)`, `(negInf, negInf)`.
  · -- `(finite ea, finite eb)`
    rename_i ea eb
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64FromDouble_valid _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        have hlt : e.absLt 1022 = true := by
          by_cases h : e.absLt 1022 = true
          · exact h
          · exfalso
            have hne : (e != .negInf) = true := by
              dsimp [e, e0]; rw [hae, hbe]; split <;> rfl
            have := hw2 (by
              change (!(e.absLt 1022) && (e != .negInf)) = true
              simp [h, hne])
            exact hwc2 this
        have he_eq : e = .finite (ea + eb + (if big then 1 else 0)) := by
          dsimp [e, e0]; rw [hae, hbe]; split <;> simp [Exp.add]
        have he_b : -1022 < ea + eb + (if big then 1 else 0) ∧
            ea + eb + (if big then 1 else 0) < 1022 := by
          rw [he_eq] at hlt; simp [Exp.absLt] at hlt; exact hlt
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm he_b ⊢
          split
          · rename_i hcond
            simp only [hcond, ↓reduceIte] at hrm
            unfold Ufp64.Valid
            exact ⟨hrm.1, hrm.2.1, hrm.2.2.1, by omega, by omega, fun h => by omega, fun h => by omega⟩
          · rename_i hcond
            simp only [hcond] at hrm
            unfold Ufp64.Valid
            exact ⟨hrm.1, hrm.2.1, hrm.2.2.1, by omega, by omega, fun h => by omega, fun h => by omega⟩
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      have hlt : e.absLt 1022 = true := by
        by_cases h : e.absLt 1022 = true
        · exact h
        · exfalso; exact hwc1 (hw1 (by
            change ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true
            simp [h]))
      have he_eq : e = .finite (ea + eb + (if big then 1 else 0)) := by
        dsimp [e, e0]; rw [hae, hbe]; split <;> simp [Exp.add]
      have he_b : -1022 < ea + eb + (if big then 1 else 0) ∧
          ea + eb + (if big then 1 else 0) < 1022 := by
        rw [he_eq] at hlt; simp [Exp.absLt] at hlt; exact hlt
      have hr0 := hcore.1
      have h_exp : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then
            ((Exp.finite ea).add (Exp.finite eb)).add (Exp.finite 1)
          else (Exp.finite ea).add (Exp.finite eb)) =
          .finite (ea + eb + (if big then 1 else 0)) := by
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
          simp only [big, topHi, hbig, ↓reduceIte, Exp.add, Int.add_zero]
      rw [h_exp]
      exact ⟨hr0.1, hr0.2.1, hr0.2.2.1, by omega, by omega, fun h => by omega, fun h => by omega⟩
  · -- `(finite ea, negInf)`
    rename_i ea
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64FromDouble_valid _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm ⊢
          split
          · rename_i hcond; simp only [hcond, ↓reduceIte] at hrm
            unfold Ufp64.Valid; dsimp only; exact ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
          · rename_i hcond; simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hrm
            unfold Ufp64.Valid; dsimp only; exact ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      have hr0 := hcore.1
      have h_exp : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then
            ((Exp.finite ea).add Exp.negInf).add (Exp.finite 1)
          else (Exp.finite ea).add Exp.negInf) = .negInf := by
        split <;> rfl
      rw [h_exp]
      exact ⟨hr0.1, hr0.2.1, hr0.2.2.1⟩
  · -- `(negInf, finite eb)`
    rename_i eb
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64FromDouble_valid _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm ⊢
          split
          · rename_i hcond; simp only [hcond, ↓reduceIte] at hrm
            unfold Ufp64.Valid; dsimp only; exact ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
          · rename_i hcond; simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hrm
            unfold Ufp64.Valid; dsimp only; exact ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      have hr0 := hcore.1
      have h_exp : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then
            (Exp.negInf.add (Exp.finite eb)).add (Exp.finite 1)
          else Exp.negInf.add (Exp.finite eb)) = .negInf := by
        split <;> rfl
      rw [h_exp]
      exact ⟨hr0.1, hr0.2.1, hr0.2.2.1⟩
  · -- `(negInf, negInf)`
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64FromDouble_valid _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm ⊢
          split
          · rename_i hcond; simp only [hcond, ↓reduceIte] at hrm
            unfold Ufp64.Valid; dsimp only; exact ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
          · rename_i hcond; simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hrm
            unfold Ufp64.Valid; dsimp only; exact ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      have hr0 := hcore.1
      have h_exp : (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then
            (Exp.negInf.add Exp.negInf).add (Exp.finite 1)
          else Exp.negInf.add Exp.negInf) = .negInf := by
        split <;> rfl
      rw [h_exp]
      exact ⟨hr0.1, hr0.2.1, hr0.2.2.1⟩

/-- Helper: `Spec.mul` on two non-NaN finite values (including zeros). -/
private theorem spec_mul_finite {P : Policy} (hP : StdPolicy P) {x y : Bits Format.binary64}
    (hx_fin : x.isFinite = true)
    (hy_fin : y.isFinite = true) :
    (Spec.mul P Format.binary64 .nearestEven x y).1 =
    let s := x.sign != y.sign
    let q := (decode x).rat * (decode y).rat
    if q = 0 then Spec.zero Format.binary64 s
    else (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 := by
  have hx_nn : x.isNaN = false := Spec.isNaN_of_isFinite hx_fin
  have hy_nn : y.isNaN = false := Spec.isNaN_of_isFinite hy_fin
  unfold Spec.mul Policy.unpack2
  rw [hP.no_flush_in]
  dsimp only
  rw [hP.nan_lawful.nan2_none x y hx_nn hy_nn]
  dsimp only
  unfold Bits.isFinite at hx_fin hy_fin
  cases hdx : decode x <;>
    cases hdy : decode y <;>
    simp_all [Value.isFinite]
  exact stdPolicy_finite_fst hP _ _

theorem ufp64RoundProduct_correct (P : Policy) (hP : StdPolicy P)
    (p : Product128) (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (hprod : a.exp ≠ .nan → b.exp ≠ .nan →
      p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32 + (p.low.toNat : Int) =
      a.m.toInt * b.m.toInt)
    (warpCold1 warpCold2 : Bool)
    (hw1 : let topHi := hi32 p.top
           let topLo := lo32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let sh : Nat := if big then 3 else 4
           let lo := ptxFunnelShl p.mid topLo sh
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → warpCold1 = true)
    (hw2 : let topHi := hi32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           (!(e.absLt 1022) && (e != .negInf)) = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64RoundProduct P p a b warpCold1 warpCold2))
           ((Spec.mul P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  unfold ufp64RoundProduct
  dsimp only
  let topHi := hi32 p.top
  let topLo := lo32 p.top
  let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
  let sh : Nat := if big then 3 else 4
  let lo := ptxFunnelShl p.mid topLo sh
  let e0 := a.exp.add b.exp
  let e := if big then e0.add (.finite 1) else e0
  cases hae : a.exp <;> cases hbe : b.exp
  all_goals
    try (
      have he_not_fin : e.absLt 1022 = false := by
        dsimp [e, e0]; rw [hae, hbe]; split <;> rfl
      have he_ne_neg : (e != .negInf) = true := by
        dsimp [e, e0]; rw [hae, hbe]; split <;> rfl
      have hwc1 : warpCold1 = true := hw1 (by
        change ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true
        rw [he_not_fin]; simp)
      have hwc2 : warpCold2 = true := hw2 (by
        change (!(e.absLt 1022) && (e != .negInf)) = true
        rw [he_not_fin, he_ne_neg]; rfl)
      simp only [hwc1, hwc2, ↓reduceIte]
      exact ufp64ToDouble_fromDouble _)
  · -- `(finite ea, finite eb)`
    rename_i ea eb
    have ha_fin := ufp64ToDouble_finite_isFinite ha hae
    have hb_fin := ufp64ToDouble_finite_isFinite hb hbe
    have ha_rat := ufp64ToDouble_rat ha hae
    have hb_rat := ufp64ToDouble_rat hb hbe
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    have hq_nz : ((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
        ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)) ≠ 0 := by
      have ha_nz : (a.m.toInt : Rat) ≠ 0 := by
        intro h
        have : a.m.toInt = 0 := Rat.intCast_inj.mp (by simpa using h)
        omega
      have hb_nz : (b.m.toInt : Rat) ≠ 0 := by
        intro h
        have : b.m.toInt = 0 := Rat.intCast_inj.mp (by simpa using h)
        omega
      have hp1 := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (ea - 60))
      have hp2 := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (eb - 60))
      grind
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64ToDouble_fromDouble _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        have hlt : e.absLt 1022 = true := by
          by_cases h : e.absLt 1022 = true
          · exact h
          · exfalso
            have hne : (e != .negInf) = true := by dsimp [e, e0]; rw [hae, hbe]; split <;> rfl
            exact hwc2 (hw2 (by
              change (!(e.absLt 1022) && (e != .negInf)) = true; simp [h, hne]))
        have he_eq : e = .finite (ea + eb + (if big then 1 else 0)) := by
          dsimp [e, e0]; rw [hae, hbe]; split <;> simp [Exp.add]
        have he_b : -1022 < ea + eb + (if big then 1 else 0) ∧
            ea + eb + (if big then 1 else 0) < 1022 := by
          rw [he_eq] at hlt; simp [Exp.absLt] at hlt; exact hlt
        apply Or.inr
        rw [spec_mul_finite hP ha_fin.1 hb_fin.1]
        dsimp only; rw [ha_rat, hb_rat, ite_eq_right hq_nz]
        have hrb := hcore.2.2 ea eb he_b.1 he_b.2
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add, Int.add_zero] at hrb ⊢
          split
          · rename_i hcond
            simp only [hcond, ↓reduceIte] at hrb
            exact hrb.symm
          · rename_i hcond
            simp only [hcond] at hrb
            exact hrb.symm
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      have hntie : (((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) = false := by
        cases h : (((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32)
        · rfl
        · exfalso; exact hwc1 (hw1 (by
            change ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true; simp [h]))
      have hlt : e.absLt 1022 = true := by
        by_cases h : e.absLt 1022 = true
        · exact h
        · exfalso; exact hwc1 (hw1 (by
            change ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true; simp [h]))
      have he_eq : e = .finite (ea + eb + (if big then 1 else 0)) := by
        dsimp [e, e0]; rw [hae, hbe]; split <;> simp [Exp.add]
      have he_b : -1022 < ea + eb + (if big then 1 else 0) ∧
          ea + eb + (if big then 1 else 0) < 1022 := by
        rw [he_eq] at hlt; simp [Exp.absLt] at hlt; exact hlt
      apply Or.inr
      rw [spec_mul_finite hP ha_fin.1 hb_fin.1]
      dsimp only; rw [ha_rat, hb_rat, ite_eq_right hq_nz]
      have hrb := hcore.2.2 ea eb he_b.1 he_b.2
      by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
      · have hntie' :
            (((ptxFunnelShl p.mid (lo32 p.top) (if (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 then 3 else 4) ^^^ 0x80#32) &&& 0xFF#32) == 0#32) = false :=
          hntie
        simp only [hbig, ↓reduceIte] at hntie'
        simp only [hbig, ↓reduceIte, Exp.add, Int.add_zero] at hrb ⊢
        rw [hntie'] at hrb
        simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte] at hrb
        exact hrb.symm
  · -- `(finite ea, negInf)`
    have ha_fin := ufp64ToDouble_finite_isFinite ha hae
    have hb_z := ufp64ToDouble_negInf hb hbe
    have hb_fin : Bits.isFinite (f := Format.binary64) (ufp64ToDouble b) = true := by
      rw [hb_z]; unfold Bits.isFinite Spec.zero Value.zero
      have hzv : (Value.finite b.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; rfl
    have hb_rat : (decode (f := Format.binary64) (ufp64ToDouble b)).rat = 0 := by
      rw [hb_z]; unfold Spec.zero Value.zero Value.rat Value.toRat?
      have hzv : (Value.finite b.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; simp [Value.sig]
    have hb_sgn : Bits.sign (f := Format.binary64) (ufp64ToDouble b) = b.m.msb := by
      rw [hb_z, b64_zero_bits, b64_sign_eq_msb]; cases b.m.msb <;> decide
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64ToDouble_fromDouble _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        apply Or.inr
        rw [spec_mul_finite hP ha_fin.1 hb_fin]
        dsimp only; rw [hb_rat, Rat.mul_zero, ite_eq_left rfl, ha_fin.2.2, hb_sgn]
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm ⊢
          split
          · rename_i hcond; simp only [hcond, ↓reduceIte] at hrm
            have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
            rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hrm.2.2.2]
          · rename_i hcond; simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hrm
            have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
            rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hrm.2.2.2]
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      apply Or.inr
      rw [spec_mul_finite hP ha_fin.1 hb_fin]
      dsimp only; rw [hb_rat, Rat.mul_zero, ite_eq_left rfl, ha_fin.2.2, hb_sgn]
      have hr0 := hcore.1
      by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
      · simp only [hbig, ↓reduceIte, Exp.add] at hr0 ⊢
        have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hr0.1, hr0.2.1, hr0.2.2.1⟩
        rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hr0.2.2.2]
  · -- `(negInf, finite eb)`
    have hb_fin := ufp64ToDouble_finite_isFinite hb hbe
    have ha_z := ufp64ToDouble_negInf ha hae
    have ha_fin : Bits.isFinite (f := Format.binary64) (ufp64ToDouble a) = true := by
      rw [ha_z]; unfold Bits.isFinite Spec.zero Value.zero
      have hzv : (Value.finite a.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; rfl
    have ha_rat : (decode (f := Format.binary64) (ufp64ToDouble a)).rat = 0 := by
      rw [ha_z]; unfold Spec.zero Value.zero Value.rat Value.toRat?
      have hzv : (Value.finite a.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; simp [Value.sig]
    have ha_sgn : Bits.sign (f := Format.binary64) (ufp64ToDouble a) = a.m.msb := by
      rw [ha_z, b64_zero_bits, b64_sign_eq_msb]; cases a.m.msb <;> decide
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64ToDouble_fromDouble _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        apply Or.inr
        rw [spec_mul_finite hP ha_fin hb_fin.1]
        dsimp only; rw [ha_rat, Rat.zero_mul, ite_eq_left rfl, ha_sgn, hb_fin.2.2]
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm ⊢
          split
          · rename_i hcond; simp only [hcond, ↓reduceIte] at hrm
            have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
            rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hrm.2.2.2]
          · rename_i hcond; simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hrm
            have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
            rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hrm.2.2.2]
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      apply Or.inr
      rw [spec_mul_finite hP ha_fin hb_fin.1]
      dsimp only; rw [ha_rat, Rat.zero_mul, ite_eq_left rfl, ha_sgn, hb_fin.2.2]
      have hr0 := hcore.1
      by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
      · simp only [hbig, ↓reduceIte, Exp.add] at hr0 ⊢
        have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hr0.1, hr0.2.1, hr0.2.2.1⟩
        rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hr0.2.2.2]
  · -- `(negInf, negInf)`
    have ha_z := ufp64ToDouble_negInf ha hae
    have hb_z := ufp64ToDouble_negInf hb hbe
    have ha_fin : Bits.isFinite (f := Format.binary64) (ufp64ToDouble a) = true := by
      rw [ha_z]; unfold Bits.isFinite Spec.zero Value.zero
      have hzv : (Value.finite a.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; rfl
    have hb_fin : Bits.isFinite (f := Format.binary64) (ufp64ToDouble b) = true := by
      rw [hb_z]; unfold Bits.isFinite Spec.zero Value.zero
      have hzv : (Value.finite b.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; rfl
    have ha_rat : (decode (f := Format.binary64) (ufp64ToDouble a)).rat = 0 := by
      rw [ha_z]; unfold Spec.zero Value.zero Value.rat Value.toRat?
      have hzv : (Value.finite a.m.msb 0 0 : Value Format.binary64).Valid := ⟨by decide, by decide⟩
      rw [decode_encode (f := Format.binary64) hzv]; simp [Value.sig]
    have ha_sgn : Bits.sign (f := Format.binary64) (ufp64ToDouble a) = a.m.msb := by
      rw [ha_z, b64_zero_bits, b64_sign_eq_msb]; cases a.m.msb <;> decide
    have hb_sgn : Bits.sign (f := Format.binary64) (ufp64ToDouble b) = b.m.msb := by
      rw [hb_z, b64_zero_bits, b64_sign_eq_msb]; cases b.m.msb <;> decide
    unfold Ufp64.Valid at ha hb; rw [hae] at ha; rw [hbe] at hb
    have hcore := roundProduct_core p a b ha.1 ha.2.1 hb.1 hb.2.1
      (hprod (by rw [hae]; intro h; cases h) (by rw [hbe]; intro h; cases h))
    by_cases hwc1 : warpCold1 = true
    · simp only [hwc1, ↓reduceIte]
      by_cases hwc2 : warpCold2 = true
      · simp only [hwc2, ↓reduceIte]; exact ufp64ToDouble_fromDouble _
      · simp only [hwc2, Bool.false_eq_true, ↓reduceIte]
        apply Or.inr
        rw [spec_mul_finite hP ha_fin hb_fin]
        dsimp only; rw [ha_rat, Rat.zero_mul, ite_eq_left rfl, ha_sgn, hb_sgn]
        have hrm := hcore.2.1
        by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
        · simp only [hbig, ↓reduceIte, Exp.add] at hrm ⊢
          split
          · rename_i hcond; simp only [hcond, ↓reduceIte] at hrm
            have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
            rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hrm.2.2.2]
          · rename_i hcond; simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hrm
            have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hrm.1, hrm.2.1, hrm.2.2.1⟩
            rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hrm.2.2.2]
    · simp only [hwc1, Bool.false_eq_true, ↓reduceIte]
      apply Or.inr
      rw [spec_mul_finite hP ha_fin hb_fin]
      dsimp only; rw [ha_rat, Rat.zero_mul, ite_eq_left rfl, ha_sgn, hb_sgn]
      have hr0 := hcore.1
      by_cases hbig : (hi32 p.top + 0x02000000#32).toNat ≥ 0x04000000 <;>
      · simp only [hbig, ↓reduceIte, Exp.add] at hr0 ⊢
        have hv : Ufp64.Valid ⟨_, .negInf⟩ := ⟨hr0.1, hr0.2.1, hr0.2.2.1⟩
        rw [ufp64ToDouble_negInf hv rfl]; dsimp only; rw [hr0.2.2.2]

/-- **`ufp64_mul` preserves `Valid`.** -/
theorem ufp64Mul_valid (P : Policy) (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (warpCold1 warpCold2 : Bool)
    (hw1 : let p := ufp64MulExact a.m b.m
           let topHi := hi32 p.top
           let topLo := lo32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let sh : Nat := if big then 3 else 4
           let lo := ptxFunnelShl p.mid topLo sh
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → warpCold1 = true)
    (hw2 : let p := ufp64MulExact a.m b.m
           let topHi := hi32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           (!(e.absLt 1022) && (e != .negInf)) = true → warpCold2 = true) :
    (ufp64Mul P a b warpCold1 warpCold2).Valid := by
  apply ufp64RoundProduct_valid P (ufp64MulExact a.m b.m) a b ha hb _ warpCold1 warpCold2 hw1 hw2
  intro ha_nn hb_nn
  have ha_b : -(2 ^ 61 : Int) ≤ a.m.toInt ∧ a.m.toInt ≤ (2 ^ 61 : Int) := by
    unfold Ufp64.Valid at ha; cases he : a.exp <;> rw [he] at ha ha_nn
    · omega
    · omega
    · omega
    · exact absurd rfl ha_nn
  have hb_b : -(2 ^ 61 : Int) ≤ b.m.toInt ∧ b.m.toInt ≤ (2 ^ 61 : Int) := by
    unfold Ufp64.Valid at hb; cases he : b.exp <;> rw [he] at hb hb_nn
    · omega
    · omega
    · omega
    · exact absurd rfl hb_nn
  exact ufp64MulExact_spec a.m b.m ha_b hb_b

/-- **`ufp64_mul` is bit-exact against `IEEEFloat.Spec.mul`.** -/
theorem ufp64Mul_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : let p := ufp64MulExact a.m b.m
           let topHi := hi32 p.top
           let topLo := lo32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let sh : Nat := if big then 3 else 4
           let lo := ptxFunnelShl p.mid topLo sh
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → warpCold1 = true)
    (hw2 : let p := ufp64MulExact a.m b.m
           let topHi := hi32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let e0 := a.exp.add b.exp
           let e := if big then e0.add (.finite 1) else e0
           (!(e.absLt 1022) && (e != .negInf)) = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64Mul P a b warpCold1 warpCold2))
           ((Spec.mul P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  apply ufp64RoundProduct_correct P hP (ufp64MulExact a.m b.m) a b ha hb _ warpCold1 warpCold2 hw1 hw2
  intro ha_nn hb_nn
  have ha_b : -(2 ^ 61 : Int) ≤ a.m.toInt ∧ a.m.toInt ≤ (2 ^ 61 : Int) := by
    unfold Ufp64.Valid at ha; cases he : a.exp <;> rw [he] at ha ha_nn
    · omega
    · omega
    · omega
    · exact absurd rfl ha_nn
  have hb_b : -(2 ^ 61 : Int) ≤ b.m.toInt ∧ b.m.toInt ≤ (2 ^ 61 : Int) := by
    unfold Ufp64.Valid at hb; cases he : b.exp <;> rw [he] at hb hb_nn
    · omega
    · omega
    · omega
    · exact absurd rfl hb_nn
  exact ufp64MulExact_spec a.m b.m ha_b hb_b

/-- The 3-IMAD product in `ufp64_sqr` equals `ufp64MulExact a a` whenever `|a| ≤ 2^61`. -/
theorem ufp64Sqr_product_eq (a : BitVec 64)
    (ha_lo : -(2 ^ 61 : Int) ≤ a.toInt) (ha_hi : a.toInt ≤ (2 ^ 61 : Int)) :
    ufp64SqrProduct a = ufp64MulExact a a := by
  unfold ufp64SqrProduct ufp64MulExact
  dsimp only
  obtain ⟨_, ha1_lo, ha1_hi⟩ := balanced_split a ha_lo ha_hi
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  have ⟨ha0_lo, ha0_hi⟩ := bv32_toInt_bounds a0
  have ha1_lo' : -(2 ^ 29 : Int) ≤ a1.toInt := ha1_lo
  have ha1_hi' : a1.toInt ≤ (2 ^ 29 : Int) := ha1_hi
  let low := mulWideS32 a0 a0
  let mid := sext32to64 (hi32 low) + mulWideS32 (a1 * 2#32) a0
  have ha12 : (a1 * 2#32).toInt = 2 * a1.toInt := by
    rw [BitVec.toInt_mul]
    have h2 : (2#32).toInt = 2 := by decide
    rw [h2]
    have hbmod : Int.bmod (a1.toInt * 2) (2 ^ 32) = a1.toInt * 2 :=
      Int.bmod_eq_of_le (by omega) (by omega)
    omega
  have hmid_eq : mid = sext32to64 (hi32 low) + mulWideS32 a1 a0 + mulWideS32 a0 a1 := by
    apply BitVec.eq_of_toInt_eq
    have hlow_hi_b := bv32_toInt_bounds (hi32 low)
    have h1_b := int_mul_bounds (B1 := 2 ^ 29) (B2 := 2 ^ 31)
      ⟨ha1_lo', ha1_hi'⟩ ⟨ha0_lo, by omega⟩
    have h2_b := int_mul_bounds (B1 := 2 ^ 30) (B2 := 2 ^ 31)
      (x := (a1 * 2#32).toInt) ⟨by omega, by omega⟩ ⟨ha0_lo, by omega⟩
    have hlhs : mid.toInt = (hi32 low).toInt + (2 * a1.toInt) * a0.toInt := by
      dsimp [mid]
      rw [bv64_add_toInt_of_bounds (bx := 2 ^ 31) (by_ := 2 ^ 30 * 2 ^ 31)
            (by rw [sext32to64_toInt]; exact ⟨hlow_hi_b.1, Int.le_of_lt hlow_hi_b.2⟩)
            (by rw [mulWideS32_toInt']; exact h2_b) (by omega),
          sext32to64_toInt, mulWideS32_toInt', ha12]
    have hrhs1 : (sext32to64 (hi32 low) + mulWideS32 a1 a0).toInt =
        (hi32 low).toInt + a1.toInt * a0.toInt := by
      rw [bv64_add_toInt_of_bounds (bx := 2 ^ 31) (by_ := 2 ^ 29 * 2 ^ 31)
            (by rw [sext32to64_toInt]; exact ⟨hlow_hi_b.1, Int.le_of_lt hlow_hi_b.2⟩)
            (by rw [mulWideS32_toInt']; exact h1_b) (by omega),
          sext32to64_toInt, mulWideS32_toInt']
    have hrhs1_b : -(2 ^ 31 + 2 ^ 29 * 2 ^ 31 : Int) ≤
        (sext32to64 (hi32 low) + mulWideS32 a1 a0).toInt ∧
        (sext32to64 (hi32 low) + mulWideS32 a1 a0).toInt ≤ (2 ^ 31 + 2 ^ 29 * 2 ^ 31 : Int) := by
      rw [hrhs1]
      exact ⟨Int.add_le_add hlow_hi_b.1 h1_b.1, Int.add_le_add (Int.le_of_lt hlow_hi_b.2) h1_b.2⟩
    have h1_b' : -(2 ^ 29 * 2 ^ 31) ≤ a0.toInt * a1.toInt ∧ a0.toInt * a1.toInt ≤ 2 ^ 29 * 2 ^ 31 := by
      rw [Int.mul_comm a0.toInt a1.toInt]; exact h1_b
    have hrhs : (sext32to64 (hi32 low) + mulWideS32 a1 a0 + mulWideS32 a0 a1).toInt =
        (hi32 low).toInt + a1.toInt * a0.toInt + a0.toInt * a1.toInt := by
      rw [bv64_add_toInt_of_bounds (bx := 2 ^ 31 + 2 ^ 29 * 2 ^ 31) (by_ := 2 ^ 29 * 2 ^ 31)
            hrhs1_b (by rw [mulWideS32_toInt']; exact h1_b') (by omega),
          hrhs1, mulWideS32_toInt']
    rw [hlhs, hrhs]; grind
  have hmid_eq' : sext32to64 (hi32 (mulWideS32 a0 a0)) + mulWideS32 (a1 * 2#32) a0 =
      sext32to64 (hi32 (mulWideS32 a0 a0)) + mulWideS32 a1 a0 + mulWideS32 a0 a1 := hmid_eq
  rw [hmid_eq']

/-- **`ufp64_sqr` preserves `Valid`.** -/
theorem ufp64Sqr_valid (P : Policy) (a : Ufp64) (ha : a.Valid) (warpCold1 warpCold2 : Bool)
    (hw1 : let p := ufp64SqrProduct a.m
           let topHi := hi32 p.top
           let topLo := lo32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let sh : Nat := if big then 3 else 4
           let lo := ptxFunnelShl p.mid topLo sh
           let e0 := a.exp.add a.exp
           let e := if big then e0.add (.finite 1) else e0
           ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → warpCold1 = true)
    (hw2 : let p := ufp64SqrProduct a.m
           let topHi := hi32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let e0 := a.exp.add a.exp
           let e := if big then e0.add (.finite 1) else e0
           (!(e.absLt 1022) && (e != .negInf)) = true → warpCold2 = true) :
    (ufp64Sqr P a warpCold1 warpCold2).Valid := by
  apply ufp64RoundProduct_valid P (ufp64SqrProduct a.m) a a ha ha _ warpCold1 warpCold2 hw1 hw2
  intro ha_nn _
  have ha_b : -(2 ^ 61 : Int) ≤ a.m.toInt ∧ a.m.toInt ≤ (2 ^ 61 : Int) := by
    unfold Ufp64.Valid at ha; cases he : a.exp <;> rw [he] at ha ha_nn
    · omega
    · omega
    · omega
    · exact absurd rfl ha_nn
  rw [ufp64Sqr_product_eq a.m ha_b.1 ha_b.2]
  exact ufp64MulExact_spec a.m a.m ha_b ha_b

/-- **`ufp64_sqr` is bit-exact against `IEEEFloat.Spec.mul a a`.** -/
theorem ufp64Sqr_correct (P : Policy) (hP : StdPolicy P) (a : Ufp64) (ha : a.Valid)
    (warpCold1 warpCold2 : Bool)
    (hw1 : let p := ufp64SqrProduct a.m
           let topHi := hi32 p.top
           let topLo := lo32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let sh : Nat := if big then 3 else 4
           let lo := ptxFunnelShl p.mid topLo sh
           let e0 := a.exp.add a.exp
           let e := if big then e0.add (.finite 1) else e0
           ((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → warpCold1 = true)
    (hw2 : let p := ufp64SqrProduct a.m
           let topHi := hi32 p.top
           let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
           let e0 := a.exp.add a.exp
           let e := if big then e0.add (.finite 1) else e0
           (!(e.absLt 1022) && (e != .negInf)) = true → warpCold2 = true) :
    bitsEq (ufp64ToDouble (ufp64Sqr P a warpCold1 warpCold2))
           ((Spec.mul P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble a)).1) := by
  apply ufp64RoundProduct_correct P hP (ufp64SqrProduct a.m) a a ha ha _ warpCold1 warpCold2 hw1 hw2
  intro ha_nn _
  have ha_b : -(2 ^ 61 : Int) ≤ a.m.toInt ∧ a.m.toInt ≤ (2 ^ 61 : Int) := by
    unfold Ufp64.Valid at ha; cases he : a.exp <;> rw [he] at ha ha_nn
    · omega
    · omega
    · omega
    · exact absurd rfl ha_nn
  rw [ufp64Sqr_product_eq a.m ha_b.1 ha_b.2]
  exact ufp64MulExact_spec a.m a.m ha_b ha_b

end Ufp64Proofs.Mul
