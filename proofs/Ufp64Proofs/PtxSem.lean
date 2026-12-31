import IEEEFloat
import Std.Tactic.BVDecide
import Ufp64Proofs.Ptx
import Ufp64Proofs.Spec
import Ufp64Proofs.Mul

/-!
# PTX Virtual ISA semantics and IEEE-754 binary32 exponent bridge

Defines the bit-level semantics of the PTX virtual ISA instructions emitted by `nvcc -O3`
for core `ufp64` operations (`BitVec 32`, `BitVec 64`, `Bool`, and `IEEEFloat.Format.binary32`),
and proves the bridge lemmas relating real IEEE-754 binary32 exponent registers to `Ufp64Proofs.Spec.Exp`.
-/

namespace Ufp64Proofs.PtxSem

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul

/-! ## Integer and bitwise PTX instruction semantics -/

def ptxShl32 (a b : BitVec 32) : BitVec 32 := a <<< b.toNat
def ptxShrU32 (a b : BitVec 32) : BitVec 32 := a >>> b.toNat
def ptxShrS32' (a b : BitVec 32) : BitVec 32 := a.sshiftRight b.toNat
def ptxShl64 (a : BitVec 64) (b : BitVec 32) : BitVec 64 := a <<< b.toNat
def ptxShrU64 (a : BitVec 64) (b : BitVec 32) : BitVec 64 := a >>> b.toNat
def ptxShrS64' (a : BitVec 64) (b : BitVec 32) : BitVec 64 := a.sshiftRight b.toNat

def ptxShfLClamp (lo hi sh : BitVec 32) : BitVec 32 :=
  ptxFunnelShl lo hi (min sh.toNat 32)

def ptxShfRClamp (lo hi sh : BitVec 32) : BitVec 32 :=
  ptxFunnelShr lo hi (min sh.toNat 32)

def ptxMulWideS32 (a b : BitVec 32) : BitVec 64 := mulWideS32 a b
def ptxMadWideS32 (a b : BitVec 32) (c : BitVec 64) : BitVec 64 := mulWideS32 a b + c

def ptxCvtU32U64 (x : BitVec 64) : BitVec 32 := lo32 x
def ptxCvtU64U32 (x : BitVec 32) : BitVec 64 := x.setWidth 64
def ptxCvtS64S32 (x : BitVec 32) : BitVec 64 := sext32to64 x
def ptxMov64Hi (x : BitVec 64) : BitVec 32 := hi32 x
def ptxMov64Lo (x : BitVec 64) : BitVec 32 := lo32 x

def ptxMaxS64 (a b : BitVec 64) : BitVec 64 := if a.toInt < b.toInt then b else a
def ptxAbsS32 (a : BitVec 32) : BitVec 32 := if a.toInt < 0 then -a else a
def ptxAbsS64 (a : BitVec 64) : BitVec 64 := if a.toInt < 0 then -a else a

def ptxSetpEq32 (a b : BitVec 32) : Bool := a == b
def ptxSetpNe32 (a b : BitVec 32) : Bool := a != b
def ptxSetpLtU32 (a b : BitVec 32) : Bool := decide (a.toNat < b.toNat)
def ptxSetpGtU32 (a b : BitVec 32) : Bool := decide (a.toNat > b.toNat)
def ptxSetpLeU32 (a b : BitVec 32) : Bool := decide (a.toNat ≤ b.toNat)
def ptxSetpGeU32 (a b : BitVec 32) : Bool := decide (a.toNat ≥ b.toNat)
def ptxSetpLtS32 (a b : BitVec 32) : Bool := decide (a.toInt < b.toInt)
def ptxSetpGtS32 (a b : BitVec 32) : Bool := decide (a.toInt > b.toInt)
def ptxSetpEq64 (a b : BitVec 64) : Bool := a == b
def ptxSetpNe64 (a b : BitVec 64) : Bool := a != b
def ptxSetpLtS64 (a b : BitVec 64) : Bool := decide (a.toInt < b.toInt)
def ptxSetpGtS64 (a b : BitVec 64) : Bool := decide (a.toInt > b.toInt)
def ptxSetpLtU64 (a b : BitVec 64) : Bool := decide (a.toNat < b.toNat)
def ptxSetpGtU64 (a b : BitVec 64) : Bool := decide (a.toNat > b.toNat)

/-- PTX `prmt.b32 a, b, sel` (default mode): select 4 bytes from `{b, a}` (8 bytes total). -/
def ptxPrmtByte (a b : BitVec 32) (sel : BitVec 4) : BitVec 8 :=
  let src : BitVec 64 := b ++ a
  let idx := (sel &&& 7#4).toNat
  let byte := src.extractLsb' (idx * 8) 8
  if sel.msb then (if byte.msb then 0xFF#8 else 0x00#8) else byte

def ptxPrmt (a b sel : BitVec 32) : BitVec 32 :=
  let b3 := ptxPrmtByte a b (sel.extractLsb' 12 4)
  let b2 := ptxPrmtByte a b (sel.extractLsb' 8 4)
  let b1 := ptxPrmtByte a b (sel.extractLsb' 4 4)
  let b0 := ptxPrmtByte a b (sel.extractLsb' 0 4)
  b3 ++ b2 ++ b1 ++ b0

def ptxClz64 (x : BitVec 64) : BitVec 32 := BitVec.ofNat 32 (clz64 x)
def ptxBfindShiftamtS32 (x : BitVec 32) : BitVec 32 := ptxBfindShiftAmtS32 x

/-- PTX `bfi.b64 d, f, b, start, len`: insert `len` low bits of `f` into `b` at bit `start`. -/
def ptxBfi64 (f b : BitVec 64) (start len : BitVec 32) : BitVec 64 :=
  let s := start.toNat &&& 0xFF
  let l := len.toNat &&& 0xFF
  if s ≥ 64 || l = 0 then b
  else
    let mask : BitVec 64 :=
      if l ≥ 64 then BitVec.allOnes 64
      else ((1#64 <<< l) - 1#64) <<< s
    ((f <<< s) &&& mask) ||| (b &&& ~~~mask)

/-! ## IEEE-754 binary32 PTX instruction semantics -/

abbrev F32 := Bits Format.binary32

def ptxAddF32 (a b : BitVec 32) : BitVec 32 :=
  (Spec.add cudaPolicy Format.binary32 .nearestEven a b).1
def ptxSubF32 (a b : BitVec 32) : BitVec 32 :=
  (Spec.sub cudaPolicy Format.binary32 .nearestEven a b).1
def ptxMulF32 (a b : BitVec 32) : BitVec 32 :=
  (Spec.mul cudaPolicy Format.binary32 .nearestEven a b).1
def ptxAbsF32 (a : BitVec 32) : BitVec 32 := a &&& 0x7FFFFFFF#32
def ptxNegF32 (a : BitVec 32) : BitVec 32 := a ^^^ 0x80000000#32
def ptxMaxF32 (a b : BitVec 32) : BitVec 32 :=
  (Spec.minMaxNumber754 cudaPolicy Format.binary32 true a b).1
def ptxMaxNaNF32 (a b : BitVec 32) : BitVec 32 :=
  (Spec.minMax754 cudaPolicy Format.binary32 true a b).1
def ptxMinF32 (a b : BitVec 32) : BitVec 32 :=
  (Spec.minMaxNumber754 cudaPolicy Format.binary32 false a b).1

def ptxSetpEqF32 (a b : BitVec 32) : Bool := (Spec.eq cudaPolicy Format.binary32 a b).1
def ptxSetpNeF32 (a b : BitVec 32) : Bool :=
  let c := (Spec.compare cudaPolicy Format.binary32 false a b).1
  c == .lt || c == .gt
def ptxSetpNeuF32 (a b : BitVec 32) : Bool := !(Spec.eq cudaPolicy Format.binary32 a b).1
def ptxSetpLtF32 (a b : BitVec 32) : Bool := (Spec.lt cudaPolicy Format.binary32 a b).1
def ptxSetpLeF32 (a b : BitVec 32) : Bool := (Spec.le cudaPolicy Format.binary32 a b).1
def ptxSetpGtF32 (a b : BitVec 32) : Bool :=
  (Spec.compare cudaPolicy Format.binary32 true a b).1 == .gt
def ptxSetpGeF32 (a b : BitVec 32) : Bool :=
  let c := (Spec.compare cudaPolicy Format.binary32 true a b).1
  c == .gt || c == .eq
def ptxSetpGeuF32 (a b : BitVec 32) : Bool := !(Spec.lt cudaPolicy Format.binary32 a b).1
def ptxSetpNanF32 (a b : BitVec 32) : Bool := (Spec.unordered cudaPolicy Format.binary32 a b).1

/-- PTX `cvt.rzi.s32.f32`: round toward zero to signed 32-bit int (saturating). -/
def ptxCvtRziS32F32 (a : BitVec 32) : BitVec 32 :=
  match decode (f := Format.binary32) a with
  | .nan _ _ => 0#32
  | .inf s => if s then 0x80000000#32 else 0x7FFFFFFF#32
  | .finite s be m =>
    let q : Rat := (Value.finite s be m : Value Format.binary32).rat
    let t : Int := if q < 0 then -((-q).floor) else q.floor
    if t < -(2 ^ 31 : Int) then 0x80000000#32
    else if t ≥ (2 ^ 31 : Int) then 0x7FFFFFFF#32
    else BitVec.ofInt 32 t

/-- PTX `cvt.rn.f32.s32`: convert signed 32-bit int to IEEE-754 binary32 (RNE). -/
def ptxCvtRnF32S32 (a : BitVec 32) : BitVec 32 :=
  (cudaPolicy.finite Format.binary32 .nearestEven (a.toInt : Rat) false).1

/-! ## Relation `ExpMatchesF32` linking `Ufp64Proofs.Spec.Exp` to real `binary32` bits -/

def ExpMatchesF32 (e : Exp) (b : BitVec 32) : Prop :=
  match e with
  | .nan => Bits.isNaN (f := Format.binary32) b = true
  | .posInf => b = 0x7F800000#32
  | .negInf => b = 0xFF800000#32
  | .finite k =>
      Bits.isFinite (f := Format.binary32) b = true ∧
      (decode (f := Format.binary32) b).rat = (k : Rat)

def Ufp64MatchesPtx (u : Ufp64) (m : BitVec 64) (e : BitVec 32) : Prop :=
  m = u.m ∧ ExpMatchesF32 u.exp e

/-! ## Exact binary32 helpers & bridge theorems -/

private theorem f32_wf : Format.binary32.WF := Format.binary32_wf

private theorem two_zpow_nat (k : Nat) : ((2 : Rat) ^ (k : Int)) = ((2 ^ k : Nat) : Rat) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h1 : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [h1, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2), ih]
    have h2 : (2 : Rat) ^ (1 : Int) = 2 := by decide
    rw [h2, Nat.pow_succ, Rat.natCast_mul]
    rfl

private theorem two_zpow_neg_mul (k : Nat) :
    ((2 ^ k : Nat) : Rat) * ((2 : Rat) ^ (-(k : Int))) = 1 := by
  rw [← two_zpow_nat, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
  have : (k : Int) + -(k : Int) = 0 := by omega
  rw [this]; decide

private theorem rat_intCast_lt_iff {a b : Int} : ((a : Rat) < (b : Rat)) ↔ a < b := by
  constructor
  · intro h
    by_cases hlt : a < b
    · exact hlt
    · have hge : b ≤ a := by omega
      have hge_r : (b : Rat) ≤ (a : Rat) := by
        have hdiff : (0 : Int) ≤ a - b := by omega
        have hsub : (0 : Rat) ≤ ((a - b : Int) : Rat) := Rat.intCast_nonneg.mpr hdiff
        rw [Rat.intCast_sub] at hsub; grind
      grind
  · intro h
    have hpos : (0 : Int) < b - a := by omega
    have hge : (0 : Rat) ≤ ((b - a : Int) : Rat) := Rat.intCast_nonneg.mpr (by omega)
    have hne : ((b - a : Int) : Rat) ≠ 0 := fun hc => by
      have : b - a = 0 := Rat.intCast_inj.mp hc; omega
    rw [Rat.intCast_sub] at hge hne; grind

private theorem rat_intCast_eq_zero {z : Int} (h : (z : Rat) = 0) : z = 0 :=
  Rat.intCast_inj.mp h

private theorem rat_natCast_eq_zero {n : Nat} (h : (n : Rat) = 0) : n = 0 := by
  have : ((n : Int) : Rat) = 0 := by rwa [Rat.intCast_natCast]
  have := rat_intCast_eq_zero this
  omega

private theorem cuda_f32_finite_fst (q : Rat) (zs : Bool) :
    (cudaPolicy.finite Format.binary32 .nearestEven q zs).1 =
      if q = 0 then Spec.zero Format.binary32 zs
      else (IEEEFloat.roundBits Format.binary32 .nearestEven q).1 := by
  unfold Policy.finite Spec.zero Policy.roundBits Policy.round
  split
  · rfl
  · simp only [cudaPolicy, RoundInterval.roundBits_fst, Bool.false_and, Bool.cond_false]
    rfl

private theorem f32_decode_posInf :
    decode (f := Format.binary32) (0x7F800000#32 : F32) = .inf false := by
  rw [decode_eq_decodeFields]; decide

private theorem f32_decode_negInf :
    decode (f := Format.binary32) (0xFF800000#32 : F32) = .inf true := by
  rw [decode_eq_decodeFields]; decide

private theorem f32_decode_finite_rat (b : F32) (s : Bool) (be m : Nat)
    (hdec : decode (f := Format.binary32) b = Value.finite s be m) :
    Bits.isFinite (f := Format.binary32) b = true ∧
    (decode (f := Format.binary32) b).rat =
      (if s then -(((Value.finite false be m : Value Format.binary32).sig : Rat) *
        (2 : Rat) ^ (Value.finite false be m : Value Format.binary32).qexp)
      else ((Value.finite false be m : Value Format.binary32).sig : Rat) *
        (2 : Rat) ^ (Value.finite false be m : Value Format.binary32).qexp) := by
  refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_⟩
  rw [hdec]
  unfold Value.rat Value.toRat? Value.signRat
  cases s
  · simp [Value.sig, Value.qexp]
  · simp only [↓reduceIte, Value.sig, Value.qexp]; grind

private theorem f32_concrete_int (b : F32) (s : Bool) (be m : Nat) (k : Int)
    (hdec : decode (f := Format.binary32) b = Value.finite s be m)
    (hsig : (Value.finite false be m : Value Format.binary32).sig = k.natAbs * 2 ^ (23 - (be - 127)))
    (hbe_pos : 127 ≤ be ∧ be ≤ 150)
    (hs_ok : if s then k = -(k.natAbs : Int) else k = (k.natAbs : Int)) :
    Bits.isFinite (f := Format.binary32) b = true ∧
    (decode (f := Format.binary32) b).rat = (k : Rat) := by
  obtain ⟨h1, h2⟩ := f32_decode_finite_rat b s be m hdec
  refine ⟨h1, ?_⟩
  rw [h2, hsig]
  have hqexp : (Value.finite false be m : Value Format.binary32).qexp =
      -((23 - (be - 127) : Nat) : Int) := by
    have hne : be ≠ 0 := by omega
    simp only [Value.qexp, Format.bias, Format.fracBits, Format.binary32]
    omega
  rw [hqexp, Rat.natCast_mul, Rat.mul_assoc, two_zpow_neg_mul, Rat.mul_one]
  cases s
  · simp only [Bool.false_eq_true, ↓reduceIte] at hs_ok ⊢
    rw [← Rat.intCast_natCast, ← hs_ok]
  · simp only [↓reduceIte] at hs_ok ⊢
    rw [← Rat.intCast_natCast, ← Rat.intCast_neg, ← hs_ok]

private theorem f32_decode_zero :
    Bits.isFinite (f := Format.binary32) (0x00000000#32 : F32) = true ∧
    (decode (f := Format.binary32) (0x00000000#32 : F32)).rat = (0 : Rat) := by
  have hdec : decode (f := Format.binary32) (0x00000000#32 : F32) = Value.finite false 0 0 := by
    rw [decode_eq_decodeFields]; decide
  obtain ⟨h1, h2⟩ := f32_decode_finite_rat _ false 0 0 hdec
  refine ⟨h1, ?_⟩
  rw [h2]
  have hsig : (Value.finite false 0 0 : Value Format.binary32).sig = 0 := by decide
  rw [hsig]; simp

private theorem f32_decode_neg_zero :
    Bits.isFinite (f := Format.binary32) (0x80000000#32 : F32) = true ∧
    (decode (f := Format.binary32) (0x80000000#32 : F32)).rat = (0 : Rat) := by
  have hdec : decode (f := Format.binary32) (0x80000000#32 : F32) = Value.finite true 0 0 := by
    rw [decode_eq_decodeFields]; decide
  obtain ⟨h1, h2⟩ := f32_decode_finite_rat _ true 0 0 hdec
  refine ⟨h1, ?_⟩
  rw [h2]
  have hsig : (Value.finite false 0 0 : Value Format.binary32).sig = 0 := by decide
  rw [hsig]; simp

private theorem f32_decode_one :
    Bits.isFinite (f := Format.binary32) (0x3F800000#32 : F32) = true ∧
    (decode (f := Format.binary32) (0x3F800000#32 : F32)).rat = (1 : Rat) :=
  f32_concrete_int 0x3F800000#32 false 127 0 1
    (by rw [decode_eq_decodeFields]; decide) (by decide) (by omega) (by decide)

private theorem f32_decode_1022 :
    Bits.isFinite (f := Format.binary32) (0x447F8000#32 : F32) = true ∧
    (decode (f := Format.binary32) (0x447F8000#32 : F32)).rat = (1022 : Rat) :=
  f32_concrete_int 0x447F8000#32 false 136 8355840 1022
    (by rw [decode_eq_decodeFields]; decide) (by decide) (by omega) (by decide)

theorem f32_decode_magic_add :
    Bits.isFinite (f := Format.binary32) (0x4B0003FF#32 : F32) = true ∧
    (decode (f := Format.binary32) (0x4B0003FF#32 : F32)).rat = ((8389631 : Int) : Rat) :=
  f32_concrete_int 0x4B0003FF#32 false 150 1023 8389631
    (by rw [decode_eq_decodeFields]; decide) (by decide) (by omega) (by decide)

private theorem f32_decode_magic_sub :
    Bits.isFinite (f := Format.binary32) (0xCB0003FF#32 : F32) = true ∧
    (decode (f := Format.binary32) (0xCB0003FF#32 : F32)).rat = ((-8389631 : Int) : Rat) :=
  f32_concrete_int 0xCB0003FF#32 true 150 1023 (-8389631)
    (by rw [decode_eq_decodeFields]; decide) (by decide) (by omega) (by decide)

theorem expMatchesF32_one : ExpMatchesF32 (.finite 1) 0x3F800000#32 := f32_decode_one
theorem expMatchesF32_zero : ExpMatchesF32 (.finite 0) 0x00000000#32 := f32_decode_zero
theorem expMatchesF32_1022 : ExpMatchesF32 (.finite 1022) 0x447F8000#32 := f32_decode_1022
theorem expMatchesF32_posInf : ExpMatchesF32 .posInf 0x7F800000#32 := rfl
theorem expMatchesF32_negInf : ExpMatchesF32 .negInf 0xFF800000#32 := rfl
theorem expMatchesF32_qnan : ExpMatchesF32 .nan 0x7FC00000#32 := by
  unfold ExpMatchesF32 Bits.isNaN; rw [decode_eq_decodeFields]; decide

private theorem decode_isFinite_cases (b : F32)
    (h : Bits.isFinite (f := Format.binary32) b = true) :
    ∃ s be m, decode (f := Format.binary32) b = Value.finite s be m := by
  unfold Bits.isFinite at h
  cases hd : decode (f := Format.binary32) b with
  | finite s be m => exact ⟨s, be, m, rfl⟩
  | inf _ => rw [hd] at h; cases h
  | nan _ _ => rw [hd] at h; cases h

private theorem finite_not_isNaN (b : F32)
    (h : Bits.isFinite (f := Format.binary32) b = true) :
    Bits.isNaN (f := Format.binary32) b = false := by
  obtain ⟨s, be, m, hd⟩ := decode_isFinite_cases b h
  unfold Bits.isNaN; rw [hd]; rfl

/-- Any positive natural `n < 2^24` is exactly encoded in `Format.binary32`. -/
theorem f32_encode_nat_exact (n : Nat) (hpos : 0 < n) (hlt : n < 2 ^ 24) :
    let k := Nat.log2 n
    let be := k + 127
    let m := (n - 2 ^ k) * 2 ^ (23 - k)
    be < Format.binary32.maxBExp ∧ m < 2 ^ Format.binary32.fracBits ∧
    ((Value.finite false be m : Value Format.binary32).sig : Rat) *
      (2 : Rat) ^ (Value.finite false be m : Value Format.binary32).qexp = (n : Rat) := by
  intro k be m
  have hk_lo : 2 ^ k ≤ n := Nat.log2_self_le (by omega)
  have hk_hi : n < 2 ^ (k + 1) := (Nat.log2_lt (by omega)).mp (Nat.lt_succ_self k)
  have hk_le23 : k ≤ 23 := by
    have hlt24 : k < 24 := (Nat.log2_lt (by omega)).mpr hlt
    omega
  have hbe_lt : be < Format.binary32.maxBExp := by
    change k + 127 < 255; omega
  have hm_lt : m < 2 ^ Format.binary32.fracBits := by
    change (n - 2 ^ k) * 2 ^ (23 - k) < 2 ^ 23
    have hdiff : n - 2 ^ k < 2 ^ k := by
      have : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by rw [Nat.pow_succ]; omega
      omega
    have hpow_pos : 0 < 2 ^ (23 - k) := Nat.two_pow_pos _
    calc (n - 2 ^ k) * 2 ^ (23 - k)
        < 2 ^ k * 2 ^ (23 - k) := Nat.mul_lt_mul_of_pos_right hdiff hpow_pos
      _ = 2 ^ (k + (23 - k)) := (Nat.pow_add 2 k (23 - k)).symm
      _ = 2 ^ 23 := by congr 1; omega
  refine ⟨hbe_lt, hm_lt, ?_⟩
  have hsig : (Value.finite false be m : Value Format.binary32).sig = n * 2 ^ (23 - k) := by
    have hbe_ne : be ≠ 0 := by omega
    simp only [Value.sig, hbe_ne, ↓reduceIte, Format.fracBits, Format.binary32]
    have hpow : 2 ^ 23 = 2 ^ k * 2 ^ (23 - k) := by
      rw [← Nat.pow_add]; congr 1; omega
    have hsub : 2 ^ k * 2 ^ (23 - k) + (n - 2 ^ k) * 2 ^ (23 - k) = n * 2 ^ (23 - k) := by
      rw [← Nat.add_mul, Nat.add_sub_of_le hk_lo]
    omega
  have hqexp : (Value.finite false be m : Value Format.binary32).qexp = -((23 - k : Nat) : Int) := by
    have hbe_ne : be ≠ 0 := by omega
    simp only [Value.qexp, Format.bias, Format.fracBits, Format.binary32]
    omega
  rw [hsig, hqexp, Rat.natCast_mul, Rat.mul_assoc, two_zpow_neg_mul, Rat.mul_one]

/-- Exact rounding in `binary32` of any integer `z` with `|z| < 2^24`. -/
theorem f32_finite_int_exact (z : Int) (habs : z.natAbs < 2 ^ 24) (zs : Bool) :
    let r := (cudaPolicy.finite Format.binary32 .nearestEven (z : Rat) zs).1
    Bits.isFinite (f := Format.binary32) r = true ∧
    (decode (f := Format.binary32) r).rat = (z : Rat) := by
  intro r
  have hr := cuda_f32_finite_fst (z : Rat) zs
  by_cases hz : z = 0
  · subst hz
    have h0 : r = Spec.zero Format.binary32 zs := by
      change (cudaPolicy.finite Format.binary32 .nearestEven ((0 : Int) : Rat) zs).1 = _
      rw [hr]; simp
    rw [h0]
    cases zs
    · have hzero : Spec.zero Format.binary32 false = (0x00000000#32 : F32) := by
        unfold Spec.zero Value.zero
        rw [encode_eq_encodeFields, encodeFields]
        apply BitVec.eq_of_toNat_eq
        rw [Bits.toNat_ofFields (by decide) (by decide)]; decide
      rw [hzero]; exact f32_decode_zero
    · have hzero : Spec.zero Format.binary32 true = (0x80000000#32 : F32) := by
        unfold Spec.zero Value.zero
        rw [encode_eq_encodeFields, encodeFields]
        apply BitVec.eq_of_toNat_eq
        rw [Bits.toNat_ofFields (by decide) (by decide)]; decide
      rw [hzero]; exact f32_decode_neg_zero
  · have hqnz : (z : Rat) ≠ 0 := fun hc => hz (rat_intCast_eq_zero hc)
    have hr' : r = (IEEEFloat.roundBits Format.binary32 .nearestEven (z : Rat)).1 := by
      change (cudaPolicy.finite Format.binary32 .nearestEven (z : Rat) zs).1 = _
      rw [hr, ite_eq_right hqnz]
    have hpos : 0 < z.natAbs := Int.natAbs_pos.mpr hz
    obtain ⟨hbe, hm, hval⟩ := f32_encode_nat_exact z.natAbs hpos habs
    let k := Nat.log2 z.natAbs
    let be := k + 127
    let m := (z.natAbs - 2 ^ k) * 2 ^ (23 - k)
    have hrb_pos : (IEEEFloat.roundBits Format.binary32 .nearestEven (z.natAbs : Rat)).1 =
        encode (Value.finite false be m : Value Format.binary32) := by
      rw [← hval]
      exact RoundInterval.roundBits_exact f32_wf hbe hm
    by_cases hneg : z < 0
    · have hz_eq : (z : Rat) = -((z.natAbs : Rat)) := by
        have hzi : z = -(z.natAbs : Int) := by omega
        calc (z : Rat) = ((-(z.natAbs : Int) : Int) : Rat) := congrArg (Int.cast (R := Rat)) hzi
          _ = -((z.natAbs : Rat)) := by rw [Rat.intCast_neg, Rat.intCast_natCast]
      have hpos_ne : (z.natAbs : Rat) ≠ 0 := fun hc => by
        have := rat_natCast_eq_zero hc; omega
      have hrb_neg := RoundInterval.roundBits_ne_neg f32_wf hpos_ne
      rw [hr', hz_eq, hrb_neg, hrb_pos]
      have hdec_neg : decode (f := Format.binary32)
          (Spec.neg Format.binary32 (encode (Value.finite false be m : Value Format.binary32))) =
          Value.finite true be m := by
        rw [RoundInterval.decode_neg,
            decode_encode (f := Format.binary32) (v := Value.finite false be m) ⟨hbe, hm⟩]
        rfl
      obtain ⟨h1, h2⟩ := f32_decode_finite_rat _ true be m hdec_neg
      exact ⟨h1, by rw [h2]; simp only [↓reduceIte]; exact congrArg Neg.neg hval⟩
    · have hz_eq : (z : Rat) = (z.natAbs : Rat) := by
        have hzi : z = (z.natAbs : Int) := by omega
        calc (z : Rat) = (((z.natAbs : Int) : Int) : Rat) := congrArg (Int.cast (R := Rat)) hzi
          _ = (z.natAbs : Rat) := Rat.intCast_natCast _
      rw [hr', hz_eq, hrb_pos]
      obtain ⟨h1, h2⟩ := f32_decode_finite_rat _ false be m
        (decode_encode (f := Format.binary32) (v := Value.finite false be m) ⟨hbe, hm⟩)
      exact ⟨h1, by rw [h2]; simp only [Bool.false_eq_true, ↓reduceIte]; exact hval⟩

/-- Exact bit pattern of `binary32` encoding for `n ∈ [2^23, 2^24)`: `0x4B000000 + (n - 2^23)`. -/
theorem f32_roundBits_2p23_band (n : Nat) (hlo : 2 ^ 23 ≤ n) (hhi : n < 2 ^ 24) :
    ((IEEEFloat.roundBits Format.binary32 .nearestEven (n : Rat)).1 : BitVec 32) =
      BitVec.ofNat 32 (0x4B000000 + (n - 2 ^ 23)) := by
  have hk : Nat.log2 n = 23 := by
    have h1 : 23 ≤ Nat.log2 n := (Nat.le_log2 (by omega)).mpr hlo
    have h2 : Nat.log2 n < 24 := (Nat.log2_lt (by omega)).mpr hhi
    omega
  obtain ⟨hbe, hm, hval⟩ := f32_encode_nat_exact n (by omega) hhi
  have hbe' : 23 + 127 < Format.binary32.maxBExp := by rw [← hk]; exact hbe
  have hm' : n - 2 ^ 23 < 2 ^ Format.binary32.fracBits := by
    change n - 2 ^ 23 < 2 ^ 23; omega
  have hval' : ((Value.finite false (23 + 127) (n - 2 ^ 23) : Value Format.binary32).sig : Rat) *
      (2 : Rat) ^ (Value.finite false (23 + 127) (n - 2 ^ 23) : Value Format.binary32).qexp =
      (n : Rat) := by
    have hmul : (n - 2 ^ 23) * 2 ^ (23 - 23) = n - 2 ^ 23 := by omega
    rw [hk, hmul] at hval; exact hval
  have hrb : (IEEEFloat.roundBits Format.binary32 .nearestEven (n : Rat)).1 =
      encode (Value.finite false (23 + 127) (n - 2 ^ 23) : Value Format.binary32) := by
    rw [← hval']; exact RoundInterval.roundBits_exact f32_wf hbe' hm'
  rw [hrb, encode_eq_encodeFields, encodeFields]
  apply BitVec.eq_of_toNat_eq
  have hnat := Bits.toNat_ofFields (f := Format.binary32) (s := false) (be := 150)
    (m := n - 2 ^ 23) (by decide) hm'
  change (Bits.ofFields (f := Format.binary32) false 150 (n - 2 ^ 23)).toNat =
    (BitVec.ofNat 32 (0x4B000000 + (n - 2 ^ 23))).toNat
  rw [hnat, BitVec.toNat_ofNat]
  simp only [Bool.false_eq_true, ↓reduceIte, Format.binary32, Format.fracBits]
  omega

/-- Exact bit pattern upper bound for `n ∈ [2^22, 2^23)`: strictly below `0x4B000000`. -/
theorem f32_roundBits_below_2p23 (n : Nat) (hlo : 2 ^ 22 ≤ n) (hhi : n < 2 ^ 23) :
    ((IEEEFloat.roundBits Format.binary32 .nearestEven (n : Rat)).1 : BitVec 32).toNat < 0x4B000000 := by
  have hk : Nat.log2 n = 22 := by
    have h1 : 22 ≤ Nat.log2 n := (Nat.le_log2 (by omega)).mpr hlo
    have h2 : Nat.log2 n < 23 := (Nat.log2_lt (by omega)).mpr hhi
    omega
  obtain ⟨hbe, hm, hval⟩ := f32_encode_nat_exact n (by omega) (by omega)
  have hbe' : 22 + 127 < Format.binary32.maxBExp := by rw [← hk]; exact hbe
  have hm' : (n - 2 ^ 22) * 2 < 2 ^ Format.binary32.fracBits := by
    change (n - 2 ^ 22) * 2 < 2 ^ 23; omega
  have hval' : ((Value.finite false (22 + 127) ((n - 2 ^ 22) * 2) : Value Format.binary32).sig : Rat) *
      (2 : Rat) ^ (Value.finite false (22 + 127) ((n - 2 ^ 22) * 2) : Value Format.binary32).qexp =
      (n : Rat) := by
    rw [hk] at hval; exact hval
  have hrb : (IEEEFloat.roundBits Format.binary32 .nearestEven (n : Rat)).1 =
      encode (Value.finite false (22 + 127) ((n - 2 ^ 22) * 2) : Value Format.binary32) := by
    rw [← hval']; exact RoundInterval.roundBits_exact f32_wf hbe' hm'
  rw [hrb, encode_eq_encodeFields, encodeFields]
  have hnat := Bits.toNat_ofFields (f := Format.binary32) (s := false) (be := 149)
    (m := (n - 2 ^ 22) * 2) (by decide) hm'
  change (Bits.ofFields (f := Format.binary32) false 149 ((n - 2 ^ 22) * 2)).toNat < 0x4B000000
  rw [hnat]
  simp only [Bool.false_eq_true, ↓reduceIte, Format.binary32, Format.fracBits]
  omega

private theorem f32_posInf_not_nan :
    Bits.isNaN (f := Format.binary32) (0x7F800000#32 : F32) = false := by
  unfold Bits.isNaN; rw [f32_decode_posInf]; rfl

private theorem f32_negInf_not_nan :
    Bits.isNaN (f := Format.binary32) (0xFF800000#32 : F32) = false := by
  unfold Bits.isNaN; rw [f32_decode_negInf]; rfl

private theorem f32_cuda_qnan_isNaN :
    Bits.isNaN (f := Format.binary32)
      (encode (Value.nan false (Value.quietBit Format.binary32))) = true := by
  unfold Bits.isNaN
  rw [decode_encode (f := Format.binary32) (by decide)]; rfl

private theorem f32_inf_pos_eq :
    (Spec.inf Format.binary32 false : BitVec 32) = 0x7F800000#32 := by
  unfold Spec.inf
  rw [encode_eq_encodeFields, encodeFields]
  apply BitVec.eq_of_toNat_eq
  rw [Bits.toNat_ofFields (by decide) (by decide)]; decide

private theorem f32_inf_neg_eq :
    (Spec.inf Format.binary32 true : BitVec 32) = 0xFF800000#32 := by
  unfold Spec.inf
  rw [encode_eq_encodeFields, encodeFields]
  apply BitVec.eq_of_toNat_eq
  rw [Bits.toNat_ofFields (by decide) (by decide)]; decide

/-- Helper: `ptxAddF32` on two finite inputs reduces to `cudaPolicy.finite` of their rational sum. -/
private theorem ptxAddF32_finite_eq {b1 b2 : BitVec 32}
    (h1 : Bits.isFinite (f := Format.binary32) b1 = true)
    (h2 : Bits.isFinite (f := Format.binary32) b2 = true) :
    ∃ zs, ptxAddF32 b1 b2 =
      (cudaPolicy.finite Format.binary32 .nearestEven
        ((decode (f := Format.binary32) b1).rat + (decode (f := Format.binary32) b2).rat) zs).1 := by
  have hnan1 := finite_not_isNaN b1 h1
  have hnan2 := finite_not_isNaN b2 h2
  obtain ⟨s1, be1, m1, hdec1⟩ := decode_isFinite_cases b1 h1
  obtain ⟨s2, be2, m2, hdec2⟩ := decode_isFinite_cases b2 h2
  refine ⟨Spec.sumZeroSign Format.binary32 .nearestEven (Value.finite s1 be1 m1) (Value.finite s2 be2 m2), ?_⟩
  unfold ptxAddF32 Spec.add Policy.unpack2
  have hfl : cudaPolicy.flushInput Format.binary32 = none := rfl
  have hnan_none : cudaPolicy.nan.nan2 (f := Format.binary32) b1 b2 = none := by
    change (if (Bits.isNaN (f := Format.binary32) b1 || Bits.isNaN (f := Format.binary32) b2) = true
      then _ else none) = none
    rw [hnan1, hnan2]; rfl
  simp only [hfl, hnan_none, hdec1, hdec2]; rfl

/-- Exact IEEE-754 binary32 addition matches `Exp.add` for bounded finite exponents (`|k1 + k2| < 2^24`). -/
theorem expMatchesF32_add {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2)
    (hbnd : ∀ k1 k2, e1 = .finite k1 → e2 = .finite k2 → (k1 + k2).natAbs < 2 ^ 24) :
    ExpMatchesF32 (e1.add e2) (ptxAddF32 b1 b2) := by
  cases e1 with
  | nan =>
    have hnan : Bits.isNaN (f := Format.binary32) b1 = true := h1
    unfold ptxAddF32 Spec.add Policy.unpack2
    simp only [cudaPolicy, cudaNaNRules, hnan, Bool.true_or, ↓reduceIte, Exp.add, ExpMatchesF32]
    exact f32_cuda_qnan_isNaN
  | posInf =>
    subst h1
    cases e2 with
    | nan =>
      have hnan : Bits.isNaN (f := Format.binary32) b2 = true := h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, hnan, Bool.or_true, ↓reduceIte, Exp.add, ExpMatchesF32]
      exact f32_cuda_qnan_isNaN
    | posInf =>
      subst h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, f32_posInf_not_nan, Bool.or_false, ↓reduceIte,
        f32_decode_posInf, Bool.false_eq_true, Exp.add, ExpMatchesF32]
      exact f32_inf_pos_eq
    | negInf =>
      subst h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, f32_posInf_not_nan, f32_negInf_not_nan, Bool.or_false,
        ↓reduceIte, f32_decode_posInf, f32_decode_negInf, Bool.false_eq_true,
        Exp.add, ExpMatchesF32, Policy.invalid]
      exact f32_cuda_qnan_isNaN
    | finite k2 =>
      obtain ⟨hfin, _⟩ := h2
      have hnan2 := finite_not_isNaN b2 hfin
      obtain ⟨s2, be2, m2, hdec2⟩ := decode_isFinite_cases b2 hfin
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, f32_posInf_not_nan, hnan2, Bool.or_false,
        f32_decode_posInf, hdec2, Exp.add, ExpMatchesF32]
      exact f32_inf_pos_eq
  | negInf =>
    subst h1
    cases e2 with
    | nan =>
      have hnan : Bits.isNaN (f := Format.binary32) b2 = true := h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, hnan, Bool.or_true, ↓reduceIte, Exp.add, ExpMatchesF32]
      exact f32_cuda_qnan_isNaN
    | posInf =>
      subst h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, f32_negInf_not_nan, f32_posInf_not_nan, Bool.or_false,
        f32_decode_negInf, f32_decode_posInf, Exp.add, ExpMatchesF32, Policy.invalid]
      exact f32_cuda_qnan_isNaN
    | negInf =>
      subst h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, f32_negInf_not_nan, Bool.or_false, ↓reduceIte,
        f32_decode_negInf, Bool.false_eq_true, Exp.add, ExpMatchesF32]
      exact f32_inf_neg_eq
    | finite k2 =>
      obtain ⟨hfin, _⟩ := h2
      have hnan2 := finite_not_isNaN b2 hfin
      obtain ⟨s2, be2, m2, hdec2⟩ := decode_isFinite_cases b2 hfin
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, f32_negInf_not_nan, hnan2, Bool.or_false,
        f32_decode_negInf, hdec2, Exp.add, ExpMatchesF32]
      exact f32_inf_neg_eq
  | finite k1 =>
    obtain ⟨hfin1, hrat1⟩ := h1
    have hnan1 := finite_not_isNaN b1 hfin1
    obtain ⟨s1, be1, m1, hdec1⟩ := decode_isFinite_cases b1 hfin1
    cases e2 with
    | nan =>
      have hnan2 : Bits.isNaN (f := Format.binary32) b2 = true := h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, hnan2, Bool.or_true, ↓reduceIte, Exp.add, ExpMatchesF32]
      exact f32_cuda_qnan_isNaN
    | posInf =>
      subst h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, hnan1, f32_posInf_not_nan, Bool.or_false,
        hdec1, f32_decode_posInf, Exp.add, ExpMatchesF32]
      exact f32_inf_pos_eq
    | negInf =>
      subst h2
      unfold ptxAddF32 Spec.add Policy.unpack2
      simp only [cudaPolicy, cudaNaNRules, hnan1, f32_negInf_not_nan, Bool.or_false,
        hdec1, f32_decode_negInf, Exp.add, ExpMatchesF32]
      exact f32_inf_neg_eq
    | finite k2 =>
      obtain ⟨hfin2, hrat2⟩ := h2
      obtain ⟨zs, heq⟩ := ptxAddF32_finite_eq hfin1 hfin2
      rw [heq, hrat1, hrat2, ← Rat.intCast_add]
      exact f32_finite_int_exact (k1 + k2) (hbnd k1 k2 rfl rfl) zs

/-- `abs.f32` clears sign bit; for finite `k`, gives `|k|`; for `±Inf`, gives `+Inf`; for `NaN`, stays `NaN`. -/
theorem expMatchesF32_abs {e : Exp} {b : BitVec 32} (h : ExpMatchesF32 e b) :
    ExpMatchesF32 (match e with | .finite k => .finite (k.natAbs : Int) | .negInf => .posInf | x => x)
      (ptxAbsF32 b) := by
  unfold ptxAbsF32
  have hbe : Bits.bexp (f := Format.binary32) (b &&& 0x7FFFFFFF#32) =
      Bits.bexp (f := Format.binary32) b := by
    unfold Bits.bexp
    change (b &&& 0x7FFFFFFF#32).toNat / 2 ^ 23 % 2 ^ 8 = b.toNat / 2 ^ 23 % 2 ^ 8
    have hbv : ((b &&& 0x7FFFFFFF#32) >>> 23) &&& 0xFF#32 = (b >>> 23) &&& 0xFF#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_and, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] at h1
    have hm : ∀ n : Nat, n &&& 255 = n % 256 := fun n => Nat.and_two_pow_sub_one_eq_mod n 8
    change _ % 256 = _ % 256
    simpa [hm] using h1
  have hfr : Bits.frac (f := Format.binary32) (b &&& 0x7FFFFFFF#32) =
      Bits.frac (f := Format.binary32) b := by
    unfold Bits.frac
    change (b &&& 0x7FFFFFFF#32).toNat % 2 ^ 23 = b.toNat % 2 ^ 23
    have hbv : (b &&& 0x7FFFFFFF#32) &&& 0x7FFFFF#32 = b &&& 0x7FFFFF#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_and] at h1
    have hm : ∀ n : Nat, n &&& (2 ^ 23 - 1) = n % 2 ^ 23 := fun n => Nat.and_two_pow_sub_one_eq_mod n 23
    simpa [hm] using h1
  have hs : Bits.sign (f := Format.binary32) (b &&& 0x7FFFFFFF#32) = false := by
    unfold Bits.sign
    change ((b &&& 0x7FFFFFFF#32).toNat / 2 ^ 31 % 2 == 1) = false
    have hbv : (b &&& 0x7FFFFFFF#32) >>> 31 = 0#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] at h1
    change ((b &&& 0x7FFFFFFF#32).toNat / 2 ^ 31 % 2 == 1) = false
    rw [show (b &&& 0x7FFFFFFF#32).toNat / 2 ^ 31 = 0 from h1]
    rfl
  cases e with
  | nan =>
    have hnan : Bits.isNaN (f := Format.binary32) b = true := h
    simp only [ExpMatchesF32, Bits.isNaN] at hnan ⊢
    rw [decode_eq_decodeFields] at hnan ⊢
    unfold decodeFields at hnan ⊢
    rw [hbe, hfr, hs]
    split at hnan
    · split at hnan <;> simp_all [Value.isNaN]
    · simp_all [Value.isNaN]
  | posInf => subst h; simp only [ExpMatchesF32]; decide
  | negInf => subst h; simp only [ExpMatchesF32]; decide
  | finite k =>
    obtain ⟨hfin, hrat⟩ := h
    obtain ⟨s, be, m, hdec⟩ := decode_isFinite_cases b hfin
    have hdec_abs : decode (f := Format.binary32) (b &&& 0x7FFFFFFF#32) = Value.finite false be m := by
      rw [decode_eq_decodeFields] at hdec ⊢
      unfold decodeFields at hdec ⊢
      rw [hbe, hfr, hs]
      split at hdec
      · split at hdec <;> cases hdec
      · cases hdec; simp [*]
    refine ⟨by unfold Bits.isFinite; rw [hdec_abs]; rfl, ?_⟩
    obtain ⟨_, hrat_b⟩ := f32_decode_finite_rat b s be m hdec
    obtain ⟨_, hrat_a⟩ := f32_decode_finite_rat (b &&& 0x7FFFFFFF#32) false be m hdec_abs
    rw [hrat_a]
    simp only [Bool.false_eq_true, ↓reduceIte]
    let mag : Rat := ((Value.finite false be m : Value Format.binary32).sig : Rat) *
      (2 : Rat) ^ (Value.finite false be m : Value Format.binary32).qexp
    have hmag_nn : (0 : Rat) ≤ mag := by
      have h1 : (0 : Rat) ≤ ((Value.finite false be m : Value Format.binary32).sig : Rat) :=
        Rat.natCast_nonneg
      have h2 : (0 : Rat) < (2 : Rat) ^ (Value.finite false be m : Value Format.binary32).qexp :=
        Rat.zpow_pos (by decide : (0 : Rat) < 2)
      exact Rat.mul_nonneg h1 (Rat.le_of_lt h2)
    rw [hrat] at hrat_b
    cases s
    · simp only [Bool.false_eq_true, ↓reduceIte] at hrat_b
      have hk_nn : 0 ≤ k := Rat.intCast_nonneg.mp (by grind : (0 : Rat) ≤ (k : Rat))
      have : (k.natAbs : Int) = k := Int.natAbs_of_nonneg hk_nn
      rw [this]; exact hrat_b.symm
    · simp only [↓reduceIte] at hrat_b
      have hk_np : k ≤ 0 := by
        have : (0 : Rat) ≤ ((-k : Int) : Rat) := by rw [Rat.intCast_neg]; grind
        have := Rat.intCast_nonneg.mp this
        omega
      have : (k.natAbs : Int) = -k := by omega
      rw [this, Rat.intCast_neg]; grind

/-- `setp.lt.f32 (abs.f32 b) bBound` matches `Exp.absLt e bound`. -/
theorem expMatchesF32_absLt {e : Exp} {b bBound : BitVec 32} {bound : Int}
    (h : ExpMatchesF32 e b) (hbound : ExpMatchesF32 (.finite bound) bBound) :
    ptxSetpLtF32 (ptxAbsF32 b) bBound = e.absLt bound := by
  have habs := expMatchesF32_abs h
  unfold ptxSetpLtF32 Spec.lt Spec.compare Policy.unpack2
  simp only [cudaPolicy]
  obtain ⟨hfinB, hratB⟩ := hbound
  have hnanB := finite_not_isNaN bBound hfinB
  cases e with
  | nan =>
    have hcmp : Spec.cmp Format.binary32 (ptxAbsF32 b) bBound = .unordered :=
      (Spec.cmp_unordered_iff _ _).mpr (Or.inl habs)
    simp [hcmp, Exp.absLt]
  | posInf =>
    have hinf : ptxAbsF32 b = 0x7F800000#32 := habs
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (ptxAbsF32 b : F32))
      (b := (bBound : F32)) (s := false) (by rw [hinf]; exact f32_decode_posInf) hnanB
    obtain ⟨sB, beB, mB, hdecB⟩ := decode_isFinite_cases bBound hfinB
    simp [hcmp, hdecB, Exp.absLt]
  | negInf =>
    have hinf : ptxAbsF32 b = 0x7F800000#32 := habs
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (ptxAbsF32 b : F32))
      (b := (bBound : F32)) (s := false) (by rw [hinf]; exact f32_decode_posInf) hnanB
    obtain ⟨sB, beB, mB, hdecB⟩ := decode_isFinite_cases bBound hfinB
    simp [hcmp, hdecB, Exp.absLt]
  | finite k =>
    obtain ⟨hfinA, hratA⟩ := habs
    rw [Spec.cmp_of_finite hfinA hfinB, hratA, hratB]
    simp only [Exp.absLt]
    by_cases hlt : ((k.natAbs : Int) : Rat) < (bound : Rat)
    · have hlt_i : (k.natAbs : Int) < bound := rat_intCast_lt_iff.mp hlt
      simp only [hlt, ↓reduceIte, beq_self_eq_true]
      have h1 : -bound < k := by omega
      have h2 : k < bound := by omega
      simp [h1, h2]
    · have hge_i : ¬ ((k.natAbs : Int) < bound) := fun hc => hlt (rat_intCast_lt_iff.mpr hc)
      have hnot : ¬ (-bound < k ∧ k < bound) := by omega
      by_cases hgt : (bound : Rat) < ((k.natAbs : Int) : Rat)
      · simp [hlt, hgt, hnot]
      · simp [hlt, hgt, hnot]

/-- `setp.eq.f32 b 0xFF800000` matches `e == .negInf`. -/
theorem expMatchesF32_eq_negInf {e : Exp} {b : BitVec 32} (h : ExpMatchesF32 e b) :
    ptxSetpEqF32 b 0xFF800000#32 = (e == .negInf) := by
  unfold ptxSetpEqF32 Spec.eq Spec.compare Policy.unpack2
  simp only [cudaPolicy]
  cases e with
  | nan =>
    have hcmp : Spec.cmp Format.binary32 b 0xFF800000#32 = .unordered :=
      (Spec.cmp_unordered_iff _ _).mpr (Or.inl h)
    rw [hcmp]; rfl
  | posInf =>
    subst h
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (0x7F800000#32 : F32))
      (b := (0xFF800000#32 : F32)) (s := false) f32_decode_posInf f32_negInf_not_nan
    rw [hcmp, f32_decode_negInf]; rfl
  | negInf =>
    subst h
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (0xFF800000#32 : F32))
      (b := (0xFF800000#32 : F32)) (s := true) f32_decode_negInf f32_negInf_not_nan
    rw [hcmp, f32_decode_negInf]; rfl
  | finite k =>
    obtain ⟨hfin, _⟩ := h
    have hnan := finite_not_isNaN b hfin
    have hcmp := Spec.cmp_inf_right (f := Format.binary32) (a := (b : F32))
      (b := (0xFF800000#32 : F32)) (s := true) hnan f32_decode_negInf
    obtain ⟨s, be, m, hdec⟩ := decode_isFinite_cases b hfin
    rw [hcmp, hdec]; rfl

/-- `setp.nan.f32 b b` matches `e == .nan`. -/
theorem expMatchesF32_isNaN {e : Exp} {b : BitVec 32} (h : ExpMatchesF32 e b) :
    ptxSetpNanF32 b b = (e == .nan) := by
  unfold ptxSetpNanF32 Spec.unordered Spec.compare Policy.unpack2
  simp only [cudaPolicy]
  cases e with
  | nan =>
    have hcmp : Spec.cmp Format.binary32 b b = .unordered :=
      (Spec.cmp_unordered_iff _ _).mpr (Or.inl h)
    rw [hcmp]; rfl
  | posInf =>
    subst h
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (0x7F800000#32 : F32))
      (b := (0x7F800000#32 : F32)) (s := false) f32_decode_posInf f32_posInf_not_nan
    rw [hcmp, f32_decode_posInf]; rfl
  | negInf =>
    subst h
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (0xFF800000#32 : F32))
      (b := (0xFF800000#32 : F32)) (s := true) f32_decode_negInf f32_negInf_not_nan
    rw [hcmp, f32_decode_negInf]; rfl
  | finite k =>
    obtain ⟨hfin, _⟩ := h
    rw [Spec.cmp_of_finite hfin hfin]
    simp only [Rat.lt_irrefl, ↓reduceIte]; rfl

/-- `setp.gt.f32 b 0.0f` matches `(e = .posInf) ∨ (e = .finite k ∧ k > 0)`. -/
theorem expMatchesF32_gt_zero {e : Exp} {b : BitVec 32} (h : ExpMatchesF32 e b) :
    ptxSetpGtF32 b 0x00000000#32 =
      (match e with | .posInf => true | .finite k => decide (0 < k) | _ => false) := by
  unfold ptxSetpGtF32 Spec.compare Policy.unpack2
  simp only [cudaPolicy]
  cases e with
  | nan =>
    have hcmp : Spec.cmp Format.binary32 b 0x00000000#32 = .unordered :=
      (Spec.cmp_unordered_iff _ _).mpr (Or.inl h)
    rw [hcmp]; rfl
  | posInf =>
    subst h
    have hnan0 := finite_not_isNaN 0x00000000#32 f32_decode_zero.1
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (0x7F800000#32 : F32))
      (b := (0x00000000#32 : F32)) (s := false) f32_decode_posInf hnan0
    obtain ⟨s0, be0, m0, hdec0⟩ := decode_isFinite_cases 0x00000000#32 f32_decode_zero.1
    rw [hcmp, hdec0]; rfl
  | negInf =>
    subst h
    have hnan0 := finite_not_isNaN 0x00000000#32 f32_decode_zero.1
    have hcmp := Spec.cmp_inf_left (f := Format.binary32) (a := (0xFF800000#32 : F32))
      (b := (0x00000000#32 : F32)) (s := true) f32_decode_negInf hnan0
    obtain ⟨s0, be0, m0, hdec0⟩ := decode_isFinite_cases 0x00000000#32 f32_decode_zero.1
    rw [hcmp, hdec0]; rfl
  | finite k =>
    obtain ⟨hfin, hrat⟩ := h
    have hcmp : Spec.cmp Format.binary32 (b : F32) (0x00000000#32 : F32) =
        if (k : Rat) < 0 then .lt else if 0 < (k : Rat) then .gt else .eq := by
      rw [Spec.cmp_of_finite hfin f32_decode_zero.1, hrat, f32_decode_zero.2]
    rw [hcmp]
    by_cases hpos : (0 : Rat) < (k : Rat)
    · have hpos_i : 0 < k := rat_intCast_lt_iff.mp hpos
      have hnlt : ¬ ((k : Rat) < 0) := by grind
      simp [hpos, hnlt, hpos_i]
    · have hnp_i : ¬ (0 < k) := fun hc => hpos (rat_intCast_lt_iff.mpr hc)
      by_cases hlt : (k : Rat) < 0 <;> simp [hpos, hlt, hnp_i]

/-- Magic-add in `ufp64_to_double`: for normal exponents `-1022 ≤ k ≤ 1023`,
`add.rn.f32 b 0f4B0003FF = 0x4B0003FF + k`. -/
theorem expMatchesF32_magic_add_normal {k : Int} {b : BitVec 32}
    (h : ExpMatchesF32 (.finite k) b) (hlo : -1022 ≤ k) (hhi : k ≤ 1023) :
    ptxAddF32 b 0x4B0003FF#32 = BitVec.ofInt 32 (0x4B0003FF + k) := by
  obtain ⟨hfin, hrat⟩ := h
  obtain ⟨zs, heq⟩ := ptxAddF32_finite_eq hfin f32_decode_magic_add.1
  rw [heq, hrat, f32_decode_magic_add.2, ← Rat.intCast_add]
  have hcast : k + 8389631 = ((8389631 + k).toNat : Int) := by omega
  rw [hcast, Rat.intCast_natCast, cuda_f32_finite_fst]
  have hpos_n : (((8389631 + k).toNat : Nat) : Rat) ≠ 0 := fun hc => by
    have := rat_natCast_eq_zero hc; omega
  rw [ite_eq_right hpos_n]
  change ((IEEEFloat.roundBits Format.binary32 .nearestEven ((8389631 + k).toNat : Rat)).1 : BitVec 32) = _
  rw [f32_roundBits_2p23_band (8389631 + k).toNat (by omega) (by omega)]
  apply BitVec.eq_of_toNat_eq
  simp only [BitVec.toNat_ofNat, BitVec.toNat_ofInt]
  omega

/-- Magic-add in `ufp64_to_double`: for subnormal exponents `-1075 ≤ k ≤ -1023`,
`add.rn.f32 b 0f4B0003FF` has `toNat ≤ 0x4B000000`, so the normal-range test fails. -/
theorem expMatchesF32_magic_add_subnormal {k : Int} {b : BitVec 32}
    (h : ExpMatchesF32 (.finite k) b) (hlo : -1075 ≤ k) (hhi : k ≤ -1023) :
    (ptxAddF32 b 0x4B0003FF#32).toNat ≤ 0x4B000000 := by
  obtain ⟨hfin, hrat⟩ := h
  obtain ⟨zs, heq⟩ := ptxAddF32_finite_eq hfin f32_decode_magic_add.1
  rw [heq, hrat, f32_decode_magic_add.2, ← Rat.intCast_add]
  have hcast : k + 8389631 = ((8389631 + k).toNat : Int) := by omega
  rw [hcast, Rat.intCast_natCast, cuda_f32_finite_fst]
  have hpos_n : (((8389631 + k).toNat : Nat) : Rat) ≠ 0 := fun hc => by
    have := rat_natCast_eq_zero hc; omega
  rw [ite_eq_right hpos_n]
  by_cases htop : k = -1023
  · subst htop
    have hn : (8389631 + (-1023 : Int)).toNat = 2 ^ 23 := by omega
    rw [hn]
    have hb := f32_roundBits_2p23_band (2 ^ 23) (by omega) (by omega)
    change ((IEEEFloat.roundBits Format.binary32 .nearestEven ((2 ^ 23 : Nat) : Rat)).1 : BitVec 32).toNat ≤ _
    rw [hb]; decide
  · have hlt := f32_roundBits_below_2p23 (8389631 + k).toNat (by omega) (by omega)
    exact Nat.le_of_lt hlt

/-- Magic-sub in `ufp64_from_double`: `(rawE | 0x4B000000) + (-8389631.0f)` equals `rawE - 1023`. -/
theorem expMatchesF32_magic_sub (rawE : BitVec 32) (hlt : rawE.toNat < 2048) :
    ExpMatchesF32 (.finite ((rawE.toNat : Int) - 1023))
      (ptxAddF32 (rawE ||| 0x4B000000#32) 0xCB0003FF#32) := by
  have hbits : (rawE ||| 0x4B000000#32) =
      ((IEEEFloat.roundBits Format.binary32 .nearestEven (((2 ^ 23 + rawE.toNat : Nat) : Rat))).1 : BitVec 32) := by
    rw [f32_roundBits_2p23_band (2 ^ 23 + rawE.toNat) (by omega) (by omega)]
    apply BitVec.eq_of_toNat_eq
    have hor : (rawE ||| 0x4B000000#32).toNat = rawE.toNat + 0x4B000000 := by
      have hlt_bv : rawE < 2048#32 := by rw [BitVec.lt_def]; exact hlt
      have hsum : rawE ||| 0x4B000000#32 = rawE + 0x4B000000#32 := by bv_decide
      rw [hsum, BitVec.toNat_add]
      have : (0x4B000000#32).toNat = 0x4B000000 := by decide
      omega
    simp only [hor, BitVec.toNat_ofNat]
    omega
  have h1 : ExpMatchesF32 (.finite ((2 ^ 23 + rawE.toNat : Nat) : Int)) (rawE ||| 0x4B000000#32) := by
    have hex := f32_finite_int_exact ((2 ^ 23 + rawE.toNat : Nat) : Int) (by omega) false
    have hpos : (((2 ^ 23 + rawE.toNat : Nat) : Int) : Rat) ≠ 0 := fun hc => by
      have := rat_intCast_eq_zero hc; omega
    have hfeq : ((cudaPolicy.finite Format.binary32 .nearestEven
        (((2 ^ 23 + rawE.toNat : Nat) : Int) : Rat) false).1 : BitVec 32) = rawE ||| 0x4B000000#32 := by
      rw [cuda_f32_finite_fst, ite_eq_right hpos, Rat.intCast_natCast, hbits]
    rw [← hfeq]; exact hex
  have h2 : ExpMatchesF32 (.finite (-8389631)) 0xCB0003FF#32 := f32_decode_magic_sub
  have hadd := expMatchesF32_add h1 h2 (by
    intro k1 k2 hk1 hk2
    cases hk1; cases hk2; omega)
  have heq : (Exp.finite ((2 ^ 23 + rawE.toNat : Nat) : Int)).add (.finite (-8389631)) =
      .finite ((rawE.toNat : Int) - 1023) := by
    simp only [Exp.add]; congr 1; omega
  rwa [heq] at hadd

/-- `cvt.rzi.s32.f32` extracts exact integer `k` for bounded `ExpMatchesF32 (.finite k) b`. -/
theorem expMatchesF32_cvtRziS32 {k : Int} {b : BitVec 32}
    (h : ExpMatchesF32 (.finite k) b) (hlo : -(2 ^ 31 : Int) ≤ k) (hhi : k < (2 ^ 31 : Int)) :
    ptxCvtRziS32F32 b = BitVec.ofInt 32 k := by
  obtain ⟨hfin, hrat⟩ := h
  obtain ⟨s, be, m, hdec⟩ := decode_isFinite_cases b hfin
  unfold ptxCvtRziS32F32
  rw [hdec]
  dsimp only
  have hr : (Value.finite s be m : Value Format.binary32).rat = (k : Rat) := by
    rw [← hdec, hrat]
  rw [hr]
  have ht : (if (k : Rat) < 0 then -((-(k : Rat)).floor) else (k : Rat).floor) = k := by
    by_cases hneg : (k : Rat) < 0
    · rw [ite_eq_left hneg, ← Rat.intCast_neg, Rat.floor_intCast]; omega
    · rw [ite_eq_right hneg, Rat.floor_intCast]
  rw [ht]
  rw [ite_eq_right (by omega : ¬ (k < -(2 ^ 31 : Int))),
      ite_eq_right (by omega : ¬ (k ≥ (2 ^ 31 : Int)))]

/-- `cvt.rn.f32.s32` produces `ExpMatchesF32 (.finite x.toInt)` for `|x| < 2^24`. -/
theorem expMatchesF32_cvtRnF32S32 (x : BitVec 32) (habs : x.toInt.natAbs < 2 ^ 24) :
    ExpMatchesF32 (.finite x.toInt) (ptxCvtRnF32S32 x) :=
  f32_finite_int_exact x.toInt habs false

/-- `2048.0f` = `0x45000000`. -/
theorem expMatchesF32_2048 : ExpMatchesF32 (.finite 2048) 0x45000000#32 :=
  f32_concrete_int 0x45000000#32 false 138 0 2048
    (by rw [decode_eq_decodeFields]; decide) (by decide) (by omega) (by decide)

/-- `neg.f32` flips the sign bit: negates finite `k`, swaps `±Inf`, preserves `NaN`. -/
theorem expMatchesF32_neg {e : Exp} {b : BitVec 32} (h : ExpMatchesF32 e b) :
    ExpMatchesF32 (match e with | .finite k => .finite (-k) | .posInf => .negInf | .negInf => .posInf | .nan => .nan)
      (ptxNegF32 b) := by
  unfold ptxNegF32
  have hbe : Bits.bexp (f := Format.binary32) (b ^^^ 0x80000000#32) =
      Bits.bexp (f := Format.binary32) b := by
    unfold Bits.bexp
    change (b ^^^ 0x80000000#32).toNat / 2 ^ 23 % 2 ^ 8 = b.toNat / 2 ^ 23 % 2 ^ 8
    have hbv : ((b ^^^ 0x80000000#32) >>> 23) &&& 0xFF#32 = (b >>> 23) &&& 0xFF#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_and, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] at h1
    have hm : ∀ n : Nat, n &&& 255 = n % 256 := fun n => Nat.and_two_pow_sub_one_eq_mod n 8
    change _ % 256 = _ % 256
    simpa [hm] using h1
  have hfr : Bits.frac (f := Format.binary32) (b ^^^ 0x80000000#32) =
      Bits.frac (f := Format.binary32) b := by
    unfold Bits.frac
    change (b ^^^ 0x80000000#32).toNat % 2 ^ 23 = b.toNat % 2 ^ 23
    have hbv : (b ^^^ 0x80000000#32) &&& 0x7FFFFF#32 = b &&& 0x7FFFFF#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_and] at h1
    have hm : ∀ n : Nat, n &&& (2 ^ 23 - 1) = n % 2 ^ 23 := fun n => Nat.and_two_pow_sub_one_eq_mod n 23
    simpa [hm] using h1
  have hs : Bits.sign (f := Format.binary32) (b ^^^ 0x80000000#32) =
      !(Bits.sign (f := Format.binary32) b) := by
    unfold Bits.sign
    change ((b ^^^ 0x80000000#32).toNat / 2 ^ 31 % 2 == 1) = !(b.toNat / 2 ^ 31 % 2 == 1)
    have hbv : (b ^^^ 0x80000000#32) >>> 31 = (b >>> 31) ^^^ 1#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] at h1
    have hb2 : b.toNat / 2 ^ 31 < 2 := by have := b.isLt; omega
    have hxor : ((b >>> 31) ^^^ 1#32).toNat = 1 - b.toNat / 2 ^ 31 := by
      have : b >>> 31 = 0#32 ∨ b >>> 31 = 1#32 := by
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hb2) with hlt | heq
        · left; apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]; omega
        · right; apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]; omega
      rcases this with h0 | h1'
      · rw [h0]
        have h0n : b.toNat / 2 ^ 31 = 0 := by
          have := congrArg BitVec.toNat h0
          simpa [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] using this
        rw [h0n]; decide
      · rw [h1']
        have h1n : b.toNat / 2 ^ 31 = 1 := by
          have := congrArg BitVec.toNat h1'
          simpa [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] using this
        rw [h1n]; decide
    rw [h1, hxor]
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hb2) with hlt | heq
    · have h0 : b.toNat / 2 ^ 31 = 0 := by omega
      rw [h0]; rfl
    · rw [heq]; rfl
  cases e with
  | nan =>
    have hnan : Bits.isNaN (f := Format.binary32) b = true := h
    simp only [ExpMatchesF32, Bits.isNaN] at hnan ⊢
    rw [decode_eq_decodeFields] at hnan ⊢
    unfold decodeFields at hnan ⊢
    rw [hbe, hfr, hs]
    split at hnan
    · split at hnan <;> simp_all [Value.isNaN]
    · simp_all [Value.isNaN]
  | posInf => subst h; simp only [ExpMatchesF32]; decide
  | negInf => subst h; simp only [ExpMatchesF32]; decide
  | finite k =>
    obtain ⟨hfin, hrat⟩ := h
    obtain ⟨s, be, m, hdec⟩ := decode_isFinite_cases b hfin
    have hdec_neg : decode (f := Format.binary32) (b ^^^ 0x80000000#32) = Value.finite (!s) be m := by
      rw [decode_eq_decodeFields] at hdec ⊢
      unfold decodeFields at hdec ⊢
      rw [hbe, hfr, hs]
      split at hdec
      · split at hdec <;> cases hdec
      · cases hdec; simp [*]
    refine ⟨by unfold Bits.isFinite; rw [hdec_neg]; rfl, ?_⟩
    obtain ⟨_, hrat_b⟩ := f32_decode_finite_rat b s be m hdec
    obtain ⟨_, hrat_n⟩ := f32_decode_finite_rat (b ^^^ 0x80000000#32) (!s) be m hdec_neg
    rw [hrat_n, Rat.intCast_neg]
    rw [hrat] at hrat_b
    cases s <;> simp only [Bool.not_false, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hrat_b ⊢ <;> grind

/-- Expected `Spec.Cmp` outcome for two `Exp` values. -/
private def expCmp : Exp → Exp → Spec.Cmp
  | .nan, _ | _, .nan => .unordered
  | .negInf, .negInf | .posInf, .posInf => .eq
  | .negInf, _ | _, .posInf => .lt
  | .posInf, _ | _, .negInf => .gt
  | .finite k1, .finite k2 =>
      if k1 < k2 then .lt else if k2 < k1 then .gt else .eq

/-- `Spec.cmp` on two `ExpMatchesF32` registers matches `expCmp`. -/
private theorem cmp_of_expMatchesF32 {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2) :
    Spec.cmp Format.binary32 b1 b2 = expCmp e1 e2 := by
  cases e1 with
  | nan =>
    exact (Spec.cmp_unordered_iff _ _).mpr (Or.inl h1)
  | posInf =>
    subst h1
    cases e2 with
    | nan => exact (Spec.cmp_unordered_iff _ _).mpr (Or.inr h2)
    | posInf =>
      subst h2
      have h := Spec.cmp_inf_left (f := Format.binary32) (a := (0x7F800000#32 : F32))
        (b := (0x7F800000#32 : F32)) (s := false) f32_decode_posInf f32_posInf_not_nan
      rw [h, f32_decode_posInf]; rfl
    | negInf =>
      subst h2
      have h := Spec.cmp_inf_left (f := Format.binary32) (a := (0x7F800000#32 : F32))
        (b := (0xFF800000#32 : F32)) (s := false) f32_decode_posInf f32_negInf_not_nan
      rw [h, f32_decode_negInf]; rfl
    | finite k2 =>
      obtain ⟨hfin2, _⟩ := h2
      have h := Spec.cmp_inf_left (f := Format.binary32) (a := (0x7F800000#32 : F32))
        (b := (b2 : F32)) (s := false) f32_decode_posInf (finite_not_isNaN b2 hfin2)
      obtain ⟨s2, be2, m2, hdec2⟩ := decode_isFinite_cases b2 hfin2
      rw [h, hdec2]; rfl
  | negInf =>
    subst h1
    cases e2 with
    | nan => exact (Spec.cmp_unordered_iff _ _).mpr (Or.inr h2)
    | posInf =>
      subst h2
      have h := Spec.cmp_inf_left (f := Format.binary32) (a := (0xFF800000#32 : F32))
        (b := (0x7F800000#32 : F32)) (s := true) f32_decode_negInf f32_posInf_not_nan
      rw [h, f32_decode_posInf]; rfl
    | negInf =>
      subst h2
      have h := Spec.cmp_inf_left (f := Format.binary32) (a := (0xFF800000#32 : F32))
        (b := (0xFF800000#32 : F32)) (s := true) f32_decode_negInf f32_negInf_not_nan
      rw [h, f32_decode_negInf]; rfl
    | finite k2 =>
      obtain ⟨hfin2, _⟩ := h2
      have h := Spec.cmp_inf_left (f := Format.binary32) (a := (0xFF800000#32 : F32))
        (b := (b2 : F32)) (s := true) f32_decode_negInf (finite_not_isNaN b2 hfin2)
      obtain ⟨s2, be2, m2, hdec2⟩ := decode_isFinite_cases b2 hfin2
      rw [h, hdec2]; rfl
  | finite k1 =>
    obtain ⟨hfin1, hrat1⟩ := h1
    cases e2 with
    | nan => exact (Spec.cmp_unordered_iff _ _).mpr (Or.inr h2)
    | posInf =>
      subst h2
      have h := Spec.cmp_inf_right (f := Format.binary32) (a := (b1 : F32))
        (b := (0x7F800000#32 : F32)) (s := false) (finite_not_isNaN b1 hfin1) f32_decode_posInf
      obtain ⟨s1, be1, m1, hdec1⟩ := decode_isFinite_cases b1 hfin1
      rw [h, hdec1]; rfl
    | negInf =>
      subst h2
      have h := Spec.cmp_inf_right (f := Format.binary32) (a := (b1 : F32))
        (b := (0xFF800000#32 : F32)) (s := true) (finite_not_isNaN b1 hfin1) f32_decode_negInf
      obtain ⟨s1, be1, m1, hdec1⟩ := decode_isFinite_cases b1 hfin1
      rw [h, hdec1]; rfl
    | finite k2 =>
      obtain ⟨hfin2, hrat2⟩ := h2
      rw [Spec.cmp_of_finite hfin1 hfin2, hrat1, hrat2]
      unfold expCmp
      by_cases hlt : k1 < k2
      · have hr : (k1 : Rat) < (k2 : Rat) := rat_intCast_lt_iff.mpr hlt
        simp [hlt, hr]
      · have hnr : ¬ ((k1 : Rat) < (k2 : Rat)) := fun hc => hlt (rat_intCast_lt_iff.mp hc)
        by_cases hgt : k2 < k1
        · have hr2 : (k2 : Rat) < (k1 : Rat) := rat_intCast_lt_iff.mpr hgt
          simp [hlt, hnr, hgt, hr2]
        · have hnr2 : ¬ ((k2 : Rat) < (k1 : Rat)) := fun hc => hgt (rat_intCast_lt_iff.mp hc)
          simp [hlt, hnr, hgt, hnr2]

/-- `setp.lt.f32 b1 b2` matches `Exp.lt e1 e2`. -/
theorem expMatchesF32_lt {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2) :
    ptxSetpLtF32 b1 b2 = e1.lt e2 := by
  unfold ptxSetpLtF32 Spec.lt Spec.compare Policy.unpack2
  simp only [cudaPolicy]
  rw [cmp_of_expMatchesF32 h1 h2]
  cases e1 <;> cases e2 <;> simp only [expCmp, Exp.lt] <;> try rfl
  rename_i k1 k2
  by_cases hlt : k1 < k2
  · simp [hlt]
  · by_cases hgt : k2 < k1 <;> simp [hlt, hgt]

/-- `setp.eq.f32 b1 b2` matches `Exp.eq e1 e2`. -/
theorem expMatchesF32_eq {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2) :
    ptxSetpEqF32 b1 b2 = e1.eq e2 := by
  unfold ptxSetpEqF32 Spec.eq Spec.compare Policy.unpack2
  simp only [cudaPolicy]
  rw [cmp_of_expMatchesF32 h1 h2]
  cases e1 <;> cases e2 <;> simp only [expCmp, Exp.eq] <;> try rfl
  rename_i k1 k2
  by_cases hlt : k1 < k2
  · have hne : ¬ (k1 = k2) := by omega
    simp [hlt, hne]
  · by_cases hgt : k2 < k1
    · have hne : ¬ (k1 = k2) := by omega
      simp [hlt, hgt, hne]
    · have heq : k1 = k2 := by omega
      simp [heq]

/-- `setp.neu.f32 b1 b2` matches `!(Exp.eq e1 e2)`. -/
theorem expMatchesF32_neu {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2) :
    ptxSetpNeuF32 b1 b2 = !(e1.eq e2) := by
  unfold ptxSetpNeuF32
  exact congrArg Bool.not (expMatchesF32_eq h1 h2)

/-- `max.NaN.f32 b1 b2` matches `Exp.maxNaN e1 e2`. -/
theorem expMatchesF32_maxNaN {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2) :
    ExpMatchesF32 (e1.maxNaN e2) (ptxMaxNaNF32 b1 b2) := by
  unfold ptxMaxNaNF32 Spec.minMax754 Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  have hnotnan : ∀ {e : Exp} {b : BitVec 32}, e ≠ .nan → ExpMatchesF32 e b →
      Bits.isNaN (f := Format.binary32) b = false := by
    intro e b hne he
    cases e with
    | nan => exact (hne rfl).elim
    | posInf => subst he; exact f32_posInf_not_nan
    | negInf => subst he; exact f32_negInf_not_nan
    | finite k => exact finite_not_isNaN b he.1
  have hnotzero_inf : ∀ {b : BitVec 32}, (b = 0x7F800000#32 ∨ b = 0xFF800000#32) →
      Bits.isZero (f := Format.binary32) b = false := by
    rintro b (rfl | rfl) <;> (unfold Bits.isZero; rw [decode_eq_decodeFields]; decide)
  have hzero_k : ∀ {k : Int} {b : BitVec 32}, ExpMatchesF32 (.finite k) b →
      Bits.isZero (f := Format.binary32) b = true → k = 0 := by
    intro k b ⟨hfin, hrat⟩ hz
    obtain ⟨s, be, m, hdec⟩ := decode_isFinite_cases b hfin
    have hcls : (Value.finite s be m : Value Format.binary32).cls = .zero := by
      simpa only [Bits.isZero, hdec, Value.isZero, beq_iff_eq] using hz
    have hbe0 : be = 0 ∧ m = 0 := by
      simp only [Value.cls] at hcls
      split at hcls
      · split at hcls <;> simp_all
      · cases hcls
    have hzr : (decode (f := Format.binary32) b).rat = 0 := by
      rw [hdec, hbe0.1, hbe0.2]; unfold Value.rat Value.toRat?; simp [Value.sig]
    rw [hrat] at hzr; exact Rat.intCast_inj.mp hzr
  cases e1 with
  | nan =>
    have hn1 : Bits.isNaN (f := Format.binary32) b1 = true := h1
    simp only [hn1, Bool.true_or, ↓reduceIte, Exp.maxNaN, ExpMatchesF32]
    exact f32_cuda_qnan_isNaN
  | _ =>
    have hn1 := hnotnan (by intro hc; cases hc) h1
    cases e2 with
    | nan =>
      have hn2 : Bits.isNaN (f := Format.binary32) b2 = true := h2
      simp only [hn1, hn2, Bool.false_or, ↓reduceIte, Exp.maxNaN, ExpMatchesF32]
      exact f32_cuda_qnan_isNaN
    | _ =>
      have hn2 := hnotnan (by intro hc; cases hc) h2
      simp only [hn1, hn2, Bool.or_false, Bool.false_eq_true, ↓reduceIte]
      unfold Spec.minMaxSel
      rw [cmp_of_expMatchesF32 h1 h2]
      first
      | (subst h1; simp only [expCmp, Exp.maxNaN, hnotzero_inf (Or.inl rfl), Bool.false_and,
          Bool.false_eq_true, ↓reduceIte, beq_self_eq_true];
         first | exact rfl | exact h2)
      | (subst h1; simp only [expCmp, Exp.maxNaN, hnotzero_inf (Or.inr rfl), Bool.false_and,
          Bool.false_eq_true, ↓reduceIte];
         exact h2)
      | (subst h2; simp only [expCmp, Exp.maxNaN, hnotzero_inf (Or.inl rfl), Bool.and_false,
          Bool.false_eq_true, ↓reduceIte];
         exact rfl)
      | (subst h2; simp only [expCmp, Exp.maxNaN, hnotzero_inf (Or.inr rfl), Bool.and_false,
          Bool.false_eq_true, ↓reduceIte, beq_self_eq_true];
         exact h1)
      | (rename_i k1 k2
         by_cases hz : Bits.isZero (f := Format.binary32) b1 && Bits.isZero (f := Format.binary32) b2
         · simp only [hz, ↓reduceIte]
           have hk1 := hzero_k h1 ((Bool.and_eq_true _ _).mp hz).1
           have hk2 := hzero_k h2 ((Bool.and_eq_true _ _).mp hz).2
           subst hk1; subst hk2; simp only [Exp.maxNaN, show max (0 : Int) 0 = 0 from rfl]
           cases Bits.sign (f := Format.binary32) b1
           · exact h1
           · exact h2
         · simp only [hz, Bool.false_eq_true, ↓reduceIte, Exp.maxNaN, expCmp]
           by_cases hlt : k1 < k2
           · have hmax : max k1 k2 = k2 := by omega
             simp only [hlt, ↓reduceIte, hmax]; exact h2
           · by_cases hgt : k2 < k1
             · have hmax : max k1 k2 = k1 := by omega
               simp only [hlt, hgt, ↓reduceIte, hmax, beq_self_eq_true]; exact h1
             · have heq : k1 = k2 := by omega
               subst heq
               have hmax : max k1 k1 = k1 := by omega
               simp only [hlt, ↓reduceIte, hmax]; exact h2)

end Ufp64Proofs.PtxSem
