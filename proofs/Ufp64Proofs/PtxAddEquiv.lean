import Std.Tactic.BVDecide
import Ufp64Proofs.PtxSem
import Ufp64Proofs.PtxLifted
import Ufp64Proofs.Spec

/-!
# Direct PTX-to-IEEE-754 Translation Validation for `ufp64` Addition and Subtraction

Proves bit-exact IEEE-754 binary64 RNE correctness directly on the lifted `nvcc -O3` PTX
(`ptx_ufp64_add`, `ptx_ufp64_sub` in `Ufp64Proofs.PtxLifted`) against `IEEEFloat.Spec.add`
and `IEEEFloat.Spec.sub`, without an intermediate hand-written Lean `Add` model.
-/

namespace Ufp64Proofs.PtxAddEquiv

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.PtxSem
open Ufp64Proofs.PtxLifted

/-! ## Additional FP32 `PtxSem` lemmas for `add` / `sub` -/

private theorem f32_decode_finite_cases (b : BitVec 32)
    (h : Bits.isFinite (f := Format.binary32) b = true) :
    ∃ s be m, decode (f := Format.binary32) b = Value.finite s be m := by
  unfold Bits.isFinite at h
  cases hdec : decode (f := Format.binary32) b
  · exact ⟨_, _, _, rfl⟩
  · simp [hdec, Value.isFinite] at h
  · simp [hdec, Value.isFinite] at h

private theorem f32_finite_not_nan (b : BitVec 32)
    (h : Bits.isFinite (f := Format.binary32) b = true) :
    Bits.isNaN (f := Format.binary32) b = false := by
  obtain ⟨s, be, m, hdec⟩ := f32_decode_finite_cases b h
  unfold Bits.isNaN; rw [hdec]; rfl

private theorem f32_decode_posInf' :
    decode (f := Format.binary32) (0x7F800000#32 : Bits Format.binary32) = Value.inf false := by
  rw [decode_eq_decodeFields]; decide

private theorem f32_decode_negInf' :
    decode (f := Format.binary32) (0xFF800000#32 : Bits Format.binary32) = Value.inf true := by
  rw [decode_eq_decodeFields]; decide

private theorem f32_posInf_not_nan' :
    Bits.isNaN (f := Format.binary32) (0x7F800000#32 : Bits Format.binary32) = false := by
  unfold Bits.isNaN; rw [f32_decode_posInf']; rfl

private theorem f32_negInf_not_nan' :
    Bits.isNaN (f := Format.binary32) (0xFF800000#32 : Bits Format.binary32) = false := by
  unfold Bits.isNaN; rw [f32_decode_negInf']; rfl

private theorem f32_inf_pos_eq' :
    Spec.inf Format.binary32 false = 0x7F800000#32 := by
  apply BitVec.eq_of_toNat_eq
  unfold Spec.inf
  rw [encode_eq_encodeFields, encodeFields, Bits.toNat_ofFields (by decide) (by decide)]
  decide

private theorem f32_inf_neg_eq' :
    Spec.inf Format.binary32 true = 0xFF800000#32 := by
  apply BitVec.eq_of_toNat_eq
  unfold Spec.inf
  rw [encode_eq_encodeFields, encodeFields, Bits.toNat_ofFields (by decide) (by decide)]
  decide

/-- `8.0f` = `0x41000000`. -/
theorem expMatchesF32_8 : ExpMatchesF32 (.finite 8) 0x41000000#32 := by
  have hdec : decode (f := Format.binary32) (0x41000000#32 : Bits Format.binary32) = Value.finite false 130 0 := by
    rw [decode_eq_decodeFields]; decide
  refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_⟩
  rw [hdec]; unfold Value.rat Value.toRat?; simp only [Option.getD_some]
  have hq : (Value.finite false 130 0 : Value Format.binary32).qexp = -20 := by decide
  have hs : (Value.finite false 130 0 : Value Format.binary32).sig = 2 ^ 23 := by decide
  rw [hq, hs]; simp only [Value.signRat, Bool.false_eq_true, ↓reduceIte, Rat.one_mul]
  have h23 : ((2 ^ 23 : Nat) : Rat) = ((8 * 2 ^ 20 : Nat) : Rat) := rfl
  rw [h23, Rat.natCast_mul, ← RoundInterval.zpow_natCast' 2 20, show ((2 : Nat) : Rat) = 2 from rfl,
      Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
  have h0 : ((20 : Nat) : Int) + (-20 : Int) = 0 := rfl
  rw [h0]; simp

/-- `12582912.0f` (`1.5 * 2^23`) = `0x4B400000`. -/
theorem expMatchesF32_12582912 : ExpMatchesF32 (.finite 12582912) 0x4B400000#32 := by
  have hdec : decode (f := Format.binary32) (0x4B400000#32 : Bits Format.binary32) = Value.finite false 150 4194304 := by
    rw [decode_eq_decodeFields]; decide
  refine ⟨by unfold Bits.isFinite; rw [hdec]; rfl, ?_⟩
  rw [hdec]; unfold Value.rat Value.toRat?; simp only [Option.getD_some]
  have hq : (Value.finite false 150 4194304 : Value Format.binary32).qexp = 0 := by decide
  have hs : (Value.finite false 150 4194304 : Value Format.binary32).sig = 12582912 := by decide
  rw [hq, hs]; simp only [Value.signRat, Bool.false_eq_true, ↓reduceIte, Rat.one_mul]
  have hz : (2 : Rat) ^ (0 : Int) = 1 := rfl
  rw [hz, Rat.mul_one]; rfl

/-- `0x4B400003 - k` for `1 ≤ k ≤ 31` encodes exact integer `12582915 - k` in binary32. -/
theorem expMatchesF32_exp_bias (k : Nat) (hk1 : 1 ≤ k) (hk31 : k ≤ 31) :
    ExpMatchesF32 (.finite (12582915 - (k : Int))) (0x4B400003#32 - BitVec.ofNat 32 k) := by
  let b32 : Bits Format.binary32 := 0x4B400003#32 - BitVec.ofNat 32 k
  have hval : b32.toNat = 0x4B400003 - k := by
    have h1 : (0x4B400003#32).toNat = 0x4B400003 := by decide
    have h2 : (BitVec.ofNat 32 k).toNat = k := by rw [BitVec.toNat_ofNat]; omega
    change (0x4B400003#32 - BitVec.ofNat 32 k).toNat = _
    rw [BitVec.toNat_sub, h1, h2]; omega
  have hdec : decode (f := Format.binary32) b32 = Value.finite false 150 (4194307 - k) := by
    rw [decode_eq_decodeFields]; unfold decodeFields Bits.sign Bits.bexp Bits.frac
    have hfe : Format.binary32.e = 8 := rfl
    have hff : Format.binary32.fracBits = 23 := rfl
    have hfm : Format.binary32.maxBExp = 255 := rfl
    rw [hfe, hff, hfm, hval]
    have hbe : (0x4B400003 - k) / 2 ^ 23 % 2 ^ 8 = 150 := by omega
    have hsg : (0x4B400003 - k) / 2 ^ (8 + 23) % 2 = 0 := by omega
    have hfr : (0x4B400003 - k) % 2 ^ 23 = 4194307 - k := by omega
    rw [hbe, hsg, hfr]; rfl
  refine ⟨by unfold Bits.isFinite; change (decode (f := Format.binary32) b32).isFinite = true; rw [hdec]; rfl, ?_⟩
  change (decode (f := Format.binary32) b32).rat = _
  rw [hdec]; unfold Value.rat Value.toRat?; simp only [Option.getD_some]
  have hq : (Value.finite false 150 (4194307 - k) : Value Format.binary32).qexp = 0 := by
    unfold Value.qexp Format.bias Format.fracBits; simp [Format.binary32]
  have hs : (Value.finite false 150 (4194307 - k) : Value Format.binary32).sig = 12582915 - k := by
    unfold Value.sig Format.fracBits; simp [Format.binary32]; omega
  rw [hq, hs]; simp only [Value.signRat, Bool.false_eq_true, ↓reduceIte, Rat.one_mul]
  have hz : (2 : Rat) ^ (0 : Int) = 1 := rfl
  rw [hz, Rat.mul_one, ← Rat.intCast_natCast]
  have hint : ((12582915 - k : Nat) : Int) = 12582915 - (k : Int) := by omega
  rw [hint]

/-- `sub.rn.f32` on finite integer `ExpMatchesF32` values. -/
theorem expMatchesF32_sub_finite {k1 k2 : Int} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 (.finite k1) b1) (h2 : ExpMatchesF32 (.finite k2) b2)
    (hbnd : (k1 - k2).natAbs < 2 ^ 24) :
    ExpMatchesF32 (.finite (k1 - k2)) (ptxSubF32 b1 b2) := by
  obtain ⟨hfin1, hrat1⟩ := h1
  obtain ⟨hfin2, hrat2⟩ := h2
  obtain ⟨s1, be1, m1, hdec1⟩ := f32_decode_finite_cases b1 hfin1
  obtain ⟨s2, be2, m2, hdec2⟩ := f32_decode_finite_cases b2 hfin2
  have hn1 : Bits.isNaN (f := Format.binary32) (b1 : Bits Format.binary32) = false := f32_finite_not_nan b1 hfin1
  have hn2 : Bits.isNaN (f := Format.binary32) (b2 : Bits Format.binary32) = false := f32_finite_not_nan b2 hfin2
  unfold ptxSubF32 Spec.sub Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  rw [hn1, hn2]; simp only [Bool.or_false, Bool.false_eq_true, ↓reduceIte]
  rw [hdec1, hdec2]
  have hsub_rat : (Value.finite s1 be1 m1 : Value Format.binary32).rat -
      (Value.finite s2 be2 m2 : Value Format.binary32).rat = ((k1 - k2 : Int) : Rat) := by
    rw [← hdec1, ← hdec2, hrat1, hrat2, ← Rat.intCast_sub]
  dsimp only
  rw [hsub_rat]
  exact f32_finite_int_exact (k1 - k2) hbnd _

/-- `sub.rn.f32` of a finite exponent and `-∞` gives `+∞`. -/
theorem expMatchesF32_sub_finite_negInf {k : Int} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 (.finite k) b1) (h2 : ExpMatchesF32 .negInf b2) :
    ExpMatchesF32 .posInf (ptxSubF32 b1 b2) := by
  obtain ⟨hfin1, _⟩ := h1
  subst h2
  obtain ⟨s1, be1, m1, hdec1⟩ := f32_decode_finite_cases b1 hfin1
  unfold ptxSubF32 Spec.sub Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules, f32_finite_not_nan b1 hfin1, f32_negInf_not_nan',
    Bool.or_false, hdec1, f32_decode_negInf', Bool.not_true, ExpMatchesF32]
  exact f32_inf_pos_eq'

/-- `sub.rn.f32` of `-∞` and a finite exponent gives `-∞`. -/
theorem expMatchesF32_sub_negInf_finite {k : Int} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 .negInf b1) (h2 : ExpMatchesF32 (.finite k) b2) :
    ExpMatchesF32 .negInf (ptxSubF32 b1 b2) := by
  obtain ⟨hfin2, _⟩ := h2
  subst h1
  obtain ⟨s2, be2, m2, hdec2⟩ := f32_decode_finite_cases b2 hfin2
  unfold ptxSubF32 Spec.sub Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules, f32_negInf_not_nan', f32_finite_not_nan b2 hfin2,
    Bool.or_false, f32_decode_negInf', hdec2, ExpMatchesF32]
  exact f32_inf_neg_eq'

/-- `mul.rn.f32 (abs.f32 b) 0x00000001`: the subnormal-multiply shift-count trick.
For finite integer `d` with `|d| < 2^23`, returns `BitVec.ofNat 32 d.natAbs`. -/
theorem expMatchesF32_shiftCount_finite {d : Int} {b : BitVec 32}
    (h : ExpMatchesF32 (.finite d) b) (hd : d.natAbs < 2 ^ 23) :
    ptxMulF32 (ptxAbsF32 b) 0x00000001#32 = BitVec.ofNat 32 d.natAbs := by
  have habs := expMatchesF32_abs h
  obtain ⟨hfinA, hratA⟩ := habs
  obtain ⟨sA, beA, mA, hdecA⟩ := f32_decode_finite_cases (ptxAbsF32 b) hfinA
  have hdec1 : decode (f := Format.binary32) (0x00000001#32 : Bits Format.binary32) = Value.finite false 0 1 := by
    rw [decode_eq_decodeFields]; decide
  have hn1 : Bits.isNaN (f := Format.binary32) (0x00000001#32 : Bits Format.binary32) = false := by
    unfold Bits.isNaN; rw [hdec1]; rfl
  have hrat1 : (decode (f := Format.binary32) (0x00000001#32 : Bits Format.binary32)).rat = (2 : Rat) ^ (-149 : Int) := by
    rw [hdec1]; unfold Value.rat Value.toRat?; simp only [Option.getD_some]
    have hq : (Value.finite false 0 1 : Value Format.binary32).qexp = -149 := by decide
    have hs : (Value.finite false 0 1 : Value Format.binary32).sig = 1 := by decide
    rw [hq, hs]; simp [Value.signRat]
  have hsgnA : Bits.sign (f := Format.binary32) (ptxAbsF32 b) = false := by
    unfold ptxAbsF32 Bits.sign
    change ((b &&& 0x7FFFFFFF#32).toNat / 2 ^ 31 % 2 == 1) = false
    have hbv : (b &&& 0x7FFFFFFF#32) >>> 31 = 0#32 := by bv_decide
    have h1 := congrArg BitVec.toNat hbv
    simp only [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow] at h1
    change ((b &&& 0x7FFFFFFF#32).toNat / 2 ^ 31 % 2 == 1) = false
    rw [show (b &&& 0x7FFFFFFF#32).toNat / 2 ^ 31 = 0 from h1]; rfl
  have hsgn1 : Bits.sign (f := Format.binary32) (0x00000001#32 : Bits Format.binary32) = false := by decide
  have hnA : Bits.isNaN (f := Format.binary32) (ptxAbsF32 b : Bits Format.binary32) = false :=
    f32_finite_not_nan _ hfinA
  unfold ptxMulF32 Spec.mul Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  rw [hnA, hn1]; simp only [Bool.or_false, Bool.false_eq_true, ↓reduceIte, hsgnA, hsgn1, bne_self_eq_false]
  rw [hdecA, hdec1]
  have hmul_rat : (Value.finite sA beA mA : Value Format.binary32).rat *
      (Value.finite false 0 1 : Value Format.binary32).rat =
      ((d.natAbs : Int) : Rat) * (2 : Rat) ^ (-149 : Int) := by
    rw [← hdecA, ← hdec1, hratA, hrat1]
  dsimp only
  rw [hmul_rat]
  unfold Policy.finite Policy.roundBits
  by_cases hd0 : d.natAbs = 0
  · rw [hd0]
    have hzero : (((0 : Nat) : Int) : Rat) * (2 : Rat) ^ (-149 : Int) = 0 := by simp
    simp only [hzero, ↓reduceIte]
    apply BitVec.eq_of_toNat_eq; unfold Value.zero
    rw [encode_eq_encodeFields, encodeFields, Bits.toNat_ofFields (by decide) (by decide)]; decide
  · have hpos : (0 : Rat) < ((d.natAbs : Int) : Rat) * (2 : Rat) ^ (-149 : Int) :=
      Rat.mul_pos (by exact_mod_cast (by omega : (0 : Int) < (d.natAbs : Int)))
        (RoundInterval.zpow_pos' (by decide) _)
    have hne : ((d.natAbs : Int) : Rat) * (2 : Rat) ^ (-149 : Int) ≠ 0 := Rat.ne_of_gt hpos
    simp only [hne, ↓reduceIte]
    have hv_valid : (Value.finite false 0 d.natAbs : Value Format.binary32).Valid := by
      refine ⟨by decide, hd⟩
    have hq : (Value.finite false 0 d.natAbs : Value Format.binary32).qexp = -149 := by
      unfold Value.qexp Format.bias Format.fracBits; simp [Format.binary32]
    have hs : (Value.finite false 0 d.natAbs : Value Format.binary32).sig = d.natAbs := by
      unfold Value.sig; simp
    have hrb := RoundInterval.roundBits_exact Format.binary32_wf (be := 0) (m := d.natAbs) (by decide) hd
    rw [hs, hq, ← Rat.intCast_natCast] at hrb
    have hround_eq : encode (roundWith .afterRounding Format.binary32 .nearestEven
        (((d.natAbs : Int) : Rat) * (2 : Rat) ^ (-149 : Int))).1 =
        encode (Value.finite false 0 d.natAbs : Value Format.binary32) := by
      rw [roundWith_fst_indep .afterRounding Format.binary32 .nearestEven]
      exact hrb
    change encode (roundWith .afterRounding Format.binary32 .nearestEven
        (((d.natAbs : Int) : Rat) * (2 : Rat) ^ (-149 : Int))).1 = _
    rw [hround_eq, encode_eq_encodeFields, encodeFields]
    apply BitVec.eq_of_toNat_eq
    rw [Bits.toNat_ofFields (by decide) hd]
    change _ = (BitVec.ofNat 32 d.natAbs).toNat
    rw [BitVec.toNat_ofNat]
    simp only [Bool.false_eq_true, ↓reduceIte, Nat.zero_mul, Nat.zero_add]
    omega

/-- `mul.rn.f32 (abs.f32 b) 0x00000001` on `±Inf` gives `+Inf = 0x7F800000`. -/
theorem expMatchesF32_shiftCount_inf {e : Exp} {b : BitVec 32}
    (h : ExpMatchesF32 e b) (he : e = .posInf ∨ e = .negInf) :
    ptxMulF32 (ptxAbsF32 b) 0x00000001#32 = 0x7F800000#32 := by
  have habs : ptxAbsF32 b = 0x7F800000#32 := by
    have h' := expMatchesF32_abs h
    rcases he with rfl | rfl <;> exact h'
  rw [habs]
  have hdec1 : decode (f := Format.binary32) (0x00000001#32 : Bits Format.binary32) = Value.finite false 0 1 := by
    rw [decode_eq_decodeFields]; decide
  have hn1 : Bits.isNaN (f := Format.binary32) (0x00000001#32 : Bits Format.binary32) = false := by
    unfold Bits.isNaN; rw [hdec1]; rfl
  have hs0 : Bits.sign (f := Format.binary32) (0x7F800000#32 : Bits Format.binary32) = false := by decide
  have hs1 : Bits.sign (f := Format.binary32) (0x00000001#32 : Bits Format.binary32) = false := by decide
  unfold ptxMulF32 Spec.mul Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules, f32_posInf_not_nan', hn1, Bool.or_false,
    hs0, hs1, bne_self_eq_false, f32_decode_posInf', hdec1]
  have hnz : (Value.finite false 0 1 : Value Format.binary32).isZero = false := by decide
  simp only [hnz, Bool.false_eq_true, ↓reduceIte]
  exact f32_inf_pos_eq'

/-- Exponent update in `add.cuh`: `(eb - 12582912) + (12582915 - k) = eb + 3 - k`. -/
theorem expMatchesF32_add_exp_update {eb : Int} {r7 : BitVec 32} {k : Nat}
    (h7 : ExpMatchesF32 (.finite eb) r7) (heb_lo : -1021 ≤ eb) (heb_hi : eb ≤ 1021)
    (hk1 : 1 ≤ k) (hk31 : k ≤ 31) :
    ExpMatchesF32 (.finite (eb + 3 - (k : Int)))
      (ptxAddF32 (ptxSubF32 r7 0x4B400000#32) (0x4B400003#32 - BitVec.ofNat 32 k)) := by
  have hsub : ExpMatchesF32 (.finite (eb - 12582912)) (ptxSubF32 r7 0x4B400000#32) :=
    expMatchesF32_sub_finite h7 expMatchesF32_12582912 (by omega)
  have hbias := expMatchesF32_exp_bias k hk1 hk31
  have hadd := expMatchesF32_add hsub hbias (fun a b ha hb => by cases ha; cases hb; omega)
  have heq : Exp.add (.finite (eb - 12582912)) (.finite (12582915 - (k : Int))) =
      .finite (eb + 3 - (k : Int)) := by
    change Exp.finite (eb - 12582912 + (12582915 - (k : Int))) = Exp.finite (eb + 3 - (k : Int))
    congr 1; omega
  rwa [heq] at hadd

/-! ## Core 65-bit shift-and-round `bv_decide` identities -/

/-- Exact 65-bit rounding identity for `ptx_ufp64_add`:
for any `shifted : BitVec 64` with `sumSign = if shifted.msb then -1#32 else 0#32`,
the PTX `shf.r.clamp` rounding sequence produces the exact 65-bit floor-shifted value
`((signExtend 65 shifted + 512#65).sshiftRight 10 <<< 8).truncate 64`. -/
private theorem bv_add_round65_raw (shifted : BitVec 64)
    (hnorm : (BitVec.slt shifted 0xC000000000000000#64 || BitVec.sle 0x4000000000000000#64 shifted) = true) :
    let mAdd := shifted + 0x200#64
    let mLo := ptxCvtU32U64 mAdd
    let mHi := ptxMov64Hi mAdd
    let sumSign : BitVec 32 := if shifted.msb then 0xFFFFFFFF#32 else 0x0#32
    let rHi := ptxShfRClamp mHi sumSign 0x2#32
    let rLo := (ptxShfRClamp mLo mHi 0x2#32) &&& 0xFFFFFF00#32
    (ptxShl64 (ptxCvtU64U32 rHi) 0x20#32) ||| (ptxCvtU64U32 rLo) =
      (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64 := by
  unfold ptxCvtU32U64 lo32 ptxMov64Hi hi32 ptxShfRClamp ptxFunnelShr ptxShl64 ptxCvtU64U32
  simp only [BitVec.toNat_ofNat, Nat.reducePow, Nat.reduceMod, show min 2 32 = 2 from rfl]
  bv_decide

/-- Tie flag identity: `(lo32 (shifted + 0x200) &&& 0x3FF) == 0` iff
`shifted + 512` is divisible by `1024`. -/
private theorem bv_add_round65_tie (shifted : BitVec 64) :
    ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32 =
      (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) := by
  unfold ptxSetpEq32 ptxCvtU32U64 lo32
  bv_decide

/-- Even-clearing identity on tie: clearing bit 8 of `rLo` clears bit 8 of the packed 64-bit result. -/
private theorem bv_add_round65_rne (shifted : BitVec 64)
    (hnorm : (BitVec.slt shifted 0xC000000000000000#64 || BitVec.sle 0x4000000000000000#64 shifted) = true) :
    let mAdd := shifted + 0x200#64
    let mLo := ptxCvtU32U64 mAdd
    let mHi := ptxMov64Hi mAdd
    let sumSign : BitVec 32 := if shifted.msb then 0xFFFFFFFF#32 else 0x0#32
    let rHi := ptxShfRClamp mHi sumSign 0x2#32
    let rLoRaw := (ptxShfRClamp mLo mHi 0x2#32) &&& 0xFFFFFF00#32
    let tie := ptxSetpEq32 (mLo &&& 0x3FF#32) 0x0#32
    let rLo := if tie then rLoRaw &&& 0xFFFFFE00#32 else rLoRaw
    let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
    (ptxShl64 (ptxCvtU64U32 rHi) 0x20#32) ||| (ptxCvtU64U32 rLo) =
      if tie then mRaw &&& 0xFFFFFFFFFFFFFEFF#64 else mRaw := by
  unfold ptxCvtU32U64 lo32 ptxMov64Hi hi32 ptxShfRClamp ptxFunnelShr ptxShl64 ptxCvtU64U32 ptxSetpEq32
  simp only [BitVec.toNat_ofNat, Nat.reducePow, Nat.reduceMod, show min 2 32 = 2 from rfl]
  bv_decide

/-! ## Integer semantics of `mRaw` and `mRne` -/

private theorem bv_shifted_toInt (sum : BitVec 64) (s : Nat) (hs : s ≤ 30)
    (hlo : -(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int))
    (hhi : sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int)) :
    (sum <<< s).toInt = sum.toInt * (2 ^ s : Int) := by
  have h1 := BitVec.toInt_eq_toNat_cond sum
  have h2 := BitVec.toInt_eq_toNat_cond (sum <<< s)
  have h3 : (sum <<< s).toNat = (sum.toNat * 2 ^ s) % 2 ^ 64 := by
    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
  have hlt := sum.isLt
  have hpow : (2 ^ s : Nat) ≤ 2 ^ 30 := Nat.pow_le_pow_right (by decide) hs
  have hpow_pos : (1 : Nat) ≤ 2 ^ s := Nat.one_le_two_pow
  have hcast : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
  rw [← hcast] at hlo hhi ⊢
  by_cases hneg : 2 * sum.toNat < 2 ^ 64
  · simp only [hneg, ↓reduceIte] at h1
    rw [h1] at hhi
    have hlt63 : sum.toNat * 2 ^ s < 2 ^ 63 := by omega
    have hmod : (sum.toNat * 2 ^ s) % 2 ^ 64 = sum.toNat * 2 ^ s := Nat.mod_eq_of_lt (by omega)
    rw [h3, hmod] at h2
    have hlt2 : 2 * (sum.toNat * 2 ^ s) < 2 ^ 64 := by omega
    simp only [hlt2, ↓reduceIte] at h2
    rw [h2, h1, Int.natCast_mul]
  · simp only [hneg, ↓reduceIte] at h1
    rw [h1] at hlo
    have hge : (2 ^ 64 - sum.toNat) * 2 ^ s ≤ 2 ^ 63 := by
      have hcast_eq : ((sum.toNat : Int) - ((2 ^ 64 : Nat) : Int)) * ((2 ^ s : Nat) : Int) =
          -(((2 ^ 64 - sum.toNat) * 2 ^ s : Nat) : Int) := by
        rw [Int.natCast_mul, Int.natCast_sub (by omega)]; grind
      rw [hcast_eq] at hlo
      omega
    have hpos_m : 1 ≤ (2 ^ 64 - sum.toNat) * 2 ^ s := Nat.mul_pos (by omega) hpow_pos
    have hmod_eq : (sum.toNat * 2 ^ s) % 2 ^ 64 = 2 ^ 64 - (2 ^ 64 - sum.toNat) * 2 ^ s := by
      have hdecomp : sum.toNat * 2 ^ s + (2 ^ 64 - sum.toNat) * 2 ^ s = 2 ^ 64 * 2 ^ s := by
        rw [← Nat.add_mul, Nat.add_sub_of_le (by omega)]
      have hmul : sum.toNat * 2 ^ s = (2 ^ s - 1) * 2 ^ 64 + (2 ^ 64 - (2 ^ 64 - sum.toNat) * 2 ^ s) := by
        have h1' : (2 ^ s - 1) * 2 ^ 64 + 2 ^ 64 = 2 ^ 64 * 2 ^ s := by
          rw [Nat.sub_mul, Nat.one_mul, Nat.mul_comm (2 ^ s) (2 ^ 64)]
          have : 2 ^ 64 ≤ 2 ^ 64 * 2 ^ s := Nat.le_mul_of_pos_right _ (by omega)
          omega
        omega
      rw [hmul, Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt (by omega)]
    rw [h3, hmod_eq] at h2
    have hnotlt : ¬ (2 * (2 ^ 64 - (2 ^ 64 - sum.toNat) * 2 ^ s) < 2 ^ 64) := by omega
    simp only [hnotlt, ↓reduceIte] at h2
    rw [h2, h1, Int.natCast_sub (by omega), Int.natCast_mul, Int.natCast_sub (by omega)]
    grind

private theorem bv_mRaw_spec (shifted : BitVec 64)
    (hlo : -(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int) ∨
           (2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int)) :
    let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
    let q : Int := (shifted.toInt + 512) / 1024
    mRaw.toInt = q * 256 ∧
    (mRaw &&& 0xFF#64) = 0#64 ∧
    2 ^ 60 ≤ mRaw.toInt.natAbs ∧ mRaw.toInt.natAbs ≤ 2 ^ 61 ∧
    (shifted.toInt > 0 → mRaw.toInt > 0) ∧
    (shifted.toInt < 0 → mRaw.toInt < 0) := by
  intro mRaw q
  have hse : (shifted.signExtend 65).toInt = shifted.toInt :=
    BitVec.toInt_signExtend_of_le (by omega)
  have hadd65 : (shifted.signExtend 65 + 0x200#65).toInt = shifted.toInt + 512 := by
    rw [BitVec.toInt_add, hse, show (0x200#65).toInt = 512 from by decide,
        Int.bmod_eq_of_le (by rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
          (by rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)]
  have hshr : ((shifted.signExtend 65 + 0x200#65).sshiftRight 10).toInt = q := by
    rw [BitVec.toInt_sshiftRight, hadd65, Int.shiftRight_eq_div_pow]; rfl
  have hq_bnds : (-(2 ^ 53 : Int) ≤ q ∧ q ≤ -(2 ^ 52 : Int)) ∨
                 ((2 ^ 52 : Int) ≤ q ∧ q ≤ (2 ^ 53 : Int)) := by
    rcases hlo with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left; refine ⟨?_, ?_⟩ <;> (dsimp [q]; omega)
    · right; refine ⟨?_, ?_⟩ <;> (dsimp [q]; omega)
  let qbv := (shifted.signExtend 65 + 0x200#65).sshiftRight 10
  have htrunc : mRaw.toInt = q * 256 := by
    have hqb := BitVec.toInt_eq_toNat_cond qbv
    have hql := qbv.isLt
    have hmt := BitVec.toInt_eq_toNat_cond mRaw
    have hmnat : mRaw.toNat = (qbv.toNat * 256) % 2 ^ 64 := by
      change (BitVec.setWidth 64 (qbv <<< 8)).toNat = _
      rw [BitVec.toNat_setWidth, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
      rw [show (2 ^ 8 : Nat) = 256 from rfl]
      have hdiv : 2 ^ 64 ∣ 2 ^ 65 := ⟨2, by decide⟩
      exact Nat.mod_mod_of_dvd _ hdiv
    rw [hshr] at hqb
    rcases hq_bnds with ⟨hq1, hq2⟩ | ⟨hq1, hq2⟩
    · have hnotlt : ¬ (2 * qbv.toNat < 2 ^ 65) := by
        split at hqb <;> omega
      simp only [hnotlt, ↓reduceIte] at hqb
      have hqnat : qbv.toNat = 2 ^ 65 - (-q).toNat := by omega
      have hmod : (qbv.toNat * 256) % 2 ^ 64 = 2 ^ 64 - (-q).toNat * 256 := by
        have hdecomp : qbv.toNat * 256 = (2 ^ 9 - 1) * 2 ^ 64 + (2 ^ 64 - (-q).toNat * 256) := by
          rw [hqnat]; omega
        rw [hdecomp, Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt (by omega)]
      rw [hmnat, hmod] at hmt
      have hnotlt2 : ¬ (2 * (2 ^ 64 - (-q).toNat * 256) < 2 ^ 64) := by omega
      simp only [hnotlt2, ↓reduceIte] at hmt
      omega
    · have hlt : 2 * qbv.toNat < 2 ^ 65 := by
        split at hqb <;> omega
      simp only [hlt, ↓reduceIte] at hqb
      have hmod : (qbv.toNat * 256) % 2 ^ 64 = qbv.toNat * 256 := Nat.mod_eq_of_lt (by omega)
      rw [hmnat, hmod] at hmt
      have hlt2 : 2 * (qbv.toNat * 256) < 2 ^ 64 := by omega
      simp only [hlt2, ↓reduceIte] at hmt
      omega
  have hlow : (mRaw &&& 0xFF#64) = 0#64 := by
    dsimp [mRaw]; bv_decide
  refine ⟨htrunc, hlow, ?_, ?_, ?_, ?_⟩
  · rw [htrunc]; rcases hq_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega
  · rw [htrunc]; rcases hq_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega
  · intro hp; rw [htrunc]; rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> dsimp [q] <;> omega
  · intro hn; rw [htrunc]; rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> dsimp [q] <;> omega

private theorem bv_clear_bit8_spec (mRaw : BitVec 64) (q : Int)
    (hmRaw : mRaw.toInt = q * 256) (hlowRaw : (mRaw &&& 0xFF#64) = 0#64)
    (hq_lo : -(2 ^ 53 : Int) ≤ q) (hq_hi : q ≤ 2 ^ 53) :
    (mRaw &&& 0xFFFFFFFFFFFFFEFF#64).toInt = (if q % 2 = 0 then q else q - 1) * 256 := by
  have hbv : (mRaw &&& 0xFF#64) = 0#64 →
      (mRaw &&& 0xFFFFFFFFFFFFFEFF#64) =
        if (mRaw &&& 0x100#64) == 0#64 then mRaw else mRaw - 0x100#64 := by
    bv_decide
  have hbit8 : ((mRaw &&& 0x100#64) == 0#64) = decide (q % 2 = 0) := by
    have hm_nat := BitVec.toInt_eq_toNat_cond mRaw
    have hml := mRaw.isLt
    have hand : (mRaw &&& 0x100#64).toNat = (mRaw.toNat / 256 % 2) * 256 := by
      have h1 : ((mRaw &&& 0x100#64) >>> 8) = ((mRaw >>> 8) &&& 1#64) := by bv_decide
      have h2 : (mRaw &&& 0x100#64) = ((mRaw &&& 0x100#64) >>> 8) <<< 8 := by bv_decide
      have h3 := congrArg BitVec.toNat h2
      rw [h1] at h3
      simp only [BitVec.toNat_shiftLeft, BitVec.toNat_and, BitVec.toNat_ushiftRight,
        Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq, show (1#64).toNat = 1 from rfl,
        Nat.and_one_is_mod] at h3
      have hlt : mRaw.toNat / 2 ^ 8 % 2 * 2 ^ 8 < 2 ^ 64 := by omega
      rw [Nat.mod_eq_of_lt hlt] at h3
      exact h3
    have h0 : ((mRaw &&& 0x100#64) == 0#64) = decide (mRaw.toNat / 256 % 2 = 0) := by
      by_cases hz : mRaw.toNat / 256 % 2 = 0
      · simp only [hz, decide_true, beq_iff_eq]
        apply BitVec.eq_of_toNat_eq; rw [hand, hz]; rfl
      · simp only [hz, decide_false, beq_eq_false_iff_ne]
        intro heq; have := congrArg BitVec.toNat heq; rw [hand] at this
        change mRaw.toNat / 256 % 2 * 256 = 0 at this; omega
    rw [h0, hmRaw] at *
    have hcast_div : ((mRaw.toNat / 256 : Nat) : Int) = (mRaw.toNat : Int) / 256 := by
      rw [Int.natCast_ediv]; rfl
    have hiff : (mRaw.toNat / 256 % 2 = 0) ↔ (q % 2 = 0) := by
      split at hm_nat <;> omega
    exact decide_eq_decide.mpr hiff
  rw [hbv hlowRaw, hbit8]
  by_cases hev : q % 2 = 0
  · simp only [hev, decide_true, ↓reduceIte, hmRaw]
  · simp only [hev, decide_false, Bool.false_eq_true, ↓reduceIte]
    have hsub : (mRaw - 0x100#64).toInt = mRaw.toInt - 256 := by
      rw [BitVec.toInt_sub, show (0x100#64).toInt = 256 from by decide, hmRaw,
          Int.bmod_eq_of_le (by omega) (by omega)]
    rw [hsub, hmRaw]; omega

private theorem bv_mRne_spec (shifted : BitVec 64)
    (hlo : -(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int) ∨
           (2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int)) :
    let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
    let mRne := mRaw &&& 0xFFFFFFFFFFFFFEFF#64
    let q : Int := (shifted.toInt + 512) / 1024
    mRne.toInt = (if q % 2 = 0 then q else q - 1) * 256 ∧
    (mRne &&& 0xFF#64) = 0#64 ∧
    2 ^ 60 ≤ mRne.toInt.natAbs ∧ mRne.toInt.natAbs ≤ 2 ^ 61 ∧
    (shifted.toInt > 0 → mRne.toInt > 0) ∧
    (shifted.toInt < 0 → mRne.toInt < 0) := by
  intro mRaw mRne q
  obtain ⟨hmRaw, hlowRaw, hloRaw, hhiRaw, hposRaw, hnegRaw⟩ := bv_mRaw_spec shifted hlo
  have hq_bnds : (-(2 ^ 53 : Int) ≤ q ∧ q ≤ -(2 ^ 52 : Int)) ∨
                 ((2 ^ 52 : Int) ≤ q ∧ q ≤ (2 ^ 53 : Int)) := by
    rcases hlo with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left; refine ⟨?_, ?_⟩ <;> (dsimp [q]; omega)
    · right; refine ⟨?_, ?_⟩ <;> (dsimp [q]; omega)
  have hclear : mRne.toInt = (if q % 2 = 0 then q else q - 1) * 256 :=
    bv_clear_bit8_spec mRaw q hmRaw hlowRaw
      (by rcases hq_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
      (by rcases hq_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
  have hlow : (mRne &&& 0xFF#64) = 0#64 := by
    dsimp [mRne, mRaw]; bv_decide
  -- When shifted = -2^63, q = (-2^63 + 512) / 1024 = -2^53 (even!), so q - 1 never underflows -2^53.
  -- When shifted < -2^62, shifted ≤ -2^62 - 1, wait: when shifted = -2^62 - 1, q = -2^52 (even!),
  -- and for positive, shifted ≥ 2^62 gives q ≥ 2^52 (even!).
  refine ⟨hclear, hlow, ?_, ?_, ?_, ?_⟩
  · rw [hclear]; split <;> (rcases hq_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
  · rw [hclear]; split <;> (rcases hq_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
  · intro hp; rw [hclear]; split <;> (rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> dsimp [q] <;> omega)
  · intro hn; rw [hclear]; split <;> (rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> dsimp [q] <;> omega)

private theorem bv_tie_iff (shifted : BitVec 64)
    (hlo : -(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int) ∨
           (2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int)) :
    (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) =
      decide ((shifted.toInt + 512) % 1024 = 0) := by
  let v := shifted.signExtend 65 + 0x200#65
  have hse : (shifted.signExtend 65).toInt = shifted.toInt :=
    BitVec.toInt_signExtend_of_le (by omega)
  have hv_int : v.toInt = shifted.toInt + 512 := by
    dsimp [v]; rw [BitVec.toInt_add, hse, show (0x200#65).toInt = 512 from by decide,
        Int.bmod_eq_of_le (by rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
          (by rcases hlo with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)]
  have hv_nat := BitVec.toInt_eq_toNat_cond v
  have hvl := v.isLt
  have hmask : (v &&& 0x3FF#65).toNat = v.toNat % 1024 := by
    rw [BitVec.toNat_and, show (0x3FF#65).toNat = 2 ^ 10 - 1 from by decide,
        Nat.and_two_pow_sub_one_eq_mod]
  by_cases hz : (shifted.toInt + 512) % 1024 = 0
  · simp only [hz, decide_true, beq_iff_eq]
    apply BitVec.eq_of_toNat_eq; rw [hmask]
    change v.toNat % 1024 = 0
    split at hv_nat <;> omega
  · simp only [hz, decide_false, beq_eq_false_iff_ne]
    intro heq
    have h0 : v.toNat % 1024 = 0 := by
      have := congrArg BitVec.toNat heq; rw [hmask] at this; exact this
    split at hv_nat <;> omega

/-! ## Exact binary64 value & subnormal helper -/

/-- If `u = ⟨m, .finite e⟩` is valid and `q = (m.toInt : Rat) * 2^(e - 60)`, then
`roundBits Format.binary64 .nearestEven q = ufp64ToDouble u` (works for BOTH normal and subnormal). -/
private theorem roundBits_ufp64_exact {m : BitVec 64} {e : Int}
    (hu : (⟨m, .finite e⟩ : Ufp64).Valid) :
    (IEEEFloat.roundBits Format.binary64 .nearestEven ((m.toInt : Rat) * (2 : Rat) ^ (e - 60))).1 =
      ufp64ToDouble ⟨m, .finite e⟩ := by
  have hrat := ufp64ToDouble_rat hu rfl
  have ⟨hfin, hnz, _⟩ := ufp64ToDouble_finite_isFinite hu rfl
  unfold Bits.isFinite at hfin
  cases hdec : decode (f := Format.binary64) (ufp64ToDouble ⟨m, .finite e⟩) with
  | inf _ => simp [hdec, Value.isFinite] at hfin
  | nan _ _ => simp [hdec, Value.isFinite] at hfin
  | finite s be mf =>
    have hvalid : (Value.finite s be mf : Value Format.binary64).Valid := by
      have hv := decode_valid (f := Format.binary64) (ufp64ToDouble ⟨m, .finite e⟩)
      rw [hdec] at hv; exact hv
    have hbe : be < Format.binary64.maxBExp := hvalid.1
    have hmf : mf < 2 ^ Format.binary64.fracBits := hvalid.2
    have hrb_pos := RoundInterval.roundBits_exact Format.binary64_wf hbe hmf
    have hrat_val : (Value.finite s be mf : Value Format.binary64).rat =
        (m.toInt : Rat) * (2 : Rat) ^ (e - 60) := by
      rw [← hdec, hrat]
    have henc : encode (Value.finite s be mf : Value Format.binary64) = ufp64ToDouble ⟨m, .finite e⟩ := by
      rw [← hdec]; exact encode_decode (f := Format.binary64) (ufp64ToDouble ⟨m, .finite e⟩)
    have hq_eq : ((Value.finite false be mf : Value Format.binary64).sig : Rat) *
        (2 : Rat) ^ (Value.finite false be mf : Value Format.binary64).qexp =
        ((Value.finite s be mf : Value Format.binary64).sig : Rat) *
        (2 : Rat) ^ (Value.finite s be mf : Value Format.binary64).qexp := rfl
    cases s
    · have hval_pos : (m.toInt : Rat) * (2 : Rat) ^ (e - 60) =
          ((Value.finite false be mf : Value Format.binary64).sig : Rat) *
          (2 : Rat) ^ (Value.finite false be mf : Value Format.binary64).qexp := by
        rw [← hrat_val]; unfold Value.rat Value.toRat?; simp [Value.signRat]
      rw [hval_pos, hrb_pos, henc]
    · have hval_neg : (m.toInt : Rat) * (2 : Rat) ^ (e - 60) =
          -(((Value.finite false be mf : Value Format.binary64).sig : Rat) *
          (2 : Rat) ^ (Value.finite false be mf : Value Format.binary64).qexp) := by
        rw [← hrat_val]; unfold Value.rat Value.toRat?; simp only [Option.getD_some, Value.signRat, ↓reduceIte]
        rw [hq_eq]; grind
      have hne0 : ((Value.finite false be mf : Value Format.binary64).sig : Rat) *
          (2 : Rat) ^ (Value.finite false be mf : Value Format.binary64).qexp ≠ 0 := by
        intro hz
        have : (m.toInt : Rat) * (2 : Rat) ^ (e - 60) = 0 := by rw [hval_neg, hz]; rfl
        have hpos : (0 : Rat) < (2 : Rat) ^ (e - 60) := RoundInterval.zpow_pos' (by decide) _
        have hm0 : (m.toInt : Rat) = 0 := by
          rcases Rat.mul_eq_zero.mp this with h1 | h2
          · exact h1
          · exact absurd h2 (Rat.ne_of_gt hpos)
        have : m.toInt = 0 := Rat.intCast_inj.mp hm0
        unfold Ufp64.Valid at hu; dsimp only at hu; omega
      rw [hval_neg, RoundInterval.roundBits_ne_neg Format.binary64_wf hne0, hrb_pos, ← henc]
      apply BitVec.eq_of_toNat_eq
      have hbe' : be < 2 ^ Format.binary64.e := by
        change be < 2048; change be < 2047 at hbe; omega
      have hlt : be * 2 ^ Format.binary64.fracBits + mf < 2 ^ (Format.binary64.e + Format.binary64.fracBits) := by
        change be * 2 ^ 52 + mf < 2 ^ 63; change be < 2047 at hbe; change mf < 2 ^ 52 at hmf; omega
      have hxor : ∀ (y : BitVec 64), y.toNat < 2 ^ 63 →
          (y ^^^ (BitVec.ofNat 64 (2 ^ 63))).toNat = 2 ^ 63 + y.toNat := by
        intro y hy
        have hult : BitVec.ult y 0x8000000000000000#64 = true := by
          simp only [BitVec.ult, decide_eq_true_eq]; exact hy
        have hbv : BitVec.ult y 0x8000000000000000#64 = true →
            y ^^^ 0x8000000000000000#64 = 0x8000000000000000#64 + y := by bv_decide
        have heq := hbv hult
        change (y ^^^ 0x8000000000000000#64).toNat = _
        rw [heq, BitVec.toNat_add, show (0x8000000000000000#64).toNat = 2 ^ 63 from by decide]
        exact Nat.mod_eq_of_lt (by omega)
      rw [encode_eq_encodeFields]
      let y : BitVec 64 := encodeFields (f := Format.binary64) (Value.finite false be mf)
      have hy_lt : y.toNat < 2 ^ 63 := by
        have h1 : y.toNat = (Bits.ofFields (f := Format.binary64) false be mf).toNat := rfl
        rw [h1, Bits.toNat_ofFields hbe' hmf]
        simp only [Bool.false_eq_true, ↓reduceIte, Nat.zero_add]; exact hlt
      have hneg_def : (Spec.neg Format.binary64 (encodeFields (f := Format.binary64) (Value.finite false be mf))).toNat =
          (y ^^^ BitVec.ofNat 64 (2 ^ 63)).toNat := by
        unfold Spec.neg; rfl
      rw [hneg_def, hxor y hy_lt]
      have h1 : y.toNat = (Bits.ofFields (f := Format.binary64) false be mf).toNat := rfl
      have h2 : (encodeFields (f := Format.binary64) (Value.finite true be mf)).toNat =
          (Bits.ofFields (f := Format.binary64) true be mf).toNat := rfl
      rw [h1, h2, Bits.toNat_ofFields hbe' hmf, Bits.toNat_ofFields hbe' hmf]
      simp only [Bool.false_eq_true, ↓reduceIte, Nat.zero_add]
      change 2 ^ 63 + (be * 2 ^ 52 + mf) = 2 ^ 63 + be * 2 ^ 52 + mf
      omega

/-! ## Fallback contract, alignment & `bfind` specifications -/

/-- Exactness condition for an out-of-line fallback matching `IEEEFloat.Spec.add` under RNE. -/
def FallbackMatchesAdd
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) : Prop :=
  ∀ (a b : Ufp64) (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32),
    a.Valid → b.Valid → Ufp64MatchesPtx a am ae → Ufp64MatchesPtx b bm be →
    Ufp64MatchesPtx
      (ufp64FromDouble ((Spec.add cudaPolicy Format.binary64 .nearestEven
        (ufp64ToDouble a) (ufp64ToDouble b)).1))
      (fb am ae bm be).1 (fb am ae bm be).2

/-- Unified alignment + sticky-bit specification for `smallM.sshiftRight d` for ALL `d : Nat`. -/
private theorem bv_aligned_spec (smallM : BitVec 64) (d : Nat)
    (hlo : -(2 ^ 61 : Int) ≤ smallM.toInt) (hhi : smallM.toInt ≤ 2 ^ 61)
    (hnz : smallM.toInt ≠ 0) :
    let aligned := smallM.sshiftRight d
    let rem := smallM.toInt % (2 ^ d : Int)
    aligned.toInt = smallM.toInt / (2 ^ d : Int) ∧
    smallM.toInt = aligned.toInt * (2 ^ d : Int) + rem ∧
    0 ≤ rem ∧ rem < (2 ^ d : Int) ∧
    -(2 ^ 61 : Int) ≤ aligned.toInt ∧ aligned.toInt ≤ 2 ^ 61 ∧
    (8 ≤ d → -(2 ^ 53 : Int) ≤ aligned.toInt ∧ aligned.toInt ≤ 2 ^ 53) ∧
    ((aligned <<< d) == smallM) = decide (rem = 0) := by
  intro aligned rem
  have hcast_d : ((2 ^ d : Nat) : Int) = (2 ^ d : Int) := by rw [Int.natCast_pow]; rfl
  have hpow_pos : (0 : Int) < (2 ^ d : Int) := by
    have : (1 : Nat) ≤ 2 ^ d := Nat.one_le_two_pow
    omega
  have hdiv : aligned.toInt = smallM.toInt / (2 ^ d : Int) := by
    dsimp [aligned]; rw [BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow, hcast_d]
  have hdecomp : smallM.toInt = aligned.toInt * (2 ^ d : Int) + rem := by
    rw [hdiv, Int.mul_comm]; exact (Int.mul_ediv_add_emod smallM.toInt (2 ^ d : Int)).symm
  have hrem_nn : 0 ≤ rem := Int.emod_nonneg _ (Int.ne_of_gt hpow_pos)
  have hrem_lt : rem < (2 ^ d : Int) := Int.emod_lt_of_pos _ hpow_pos
  have hpow_ge1 : (1 : Int) ≤ (2 ^ d : Int) := by omega
  have hal_lo : -(2 ^ 61 : Int) ≤ aligned.toInt := by
    have h1 : -(2 ^ 61 : Int) * (2 ^ d : Int) ≤ -(2 ^ 61 : Int) * 1 :=
      Int.mul_le_mul_of_nonpos_left (by omega) hpow_ge1
    by_cases hok : -(2 ^ 61 : Int) ≤ aligned.toInt
    · exact hok
    · have hle : aligned.toInt ≤ -(2 ^ 61 : Int) - 1 := by omega
      have h2 : aligned.toInt * (2 ^ d : Int) ≤ (-(2 ^ 61 : Int) - 1) * (2 ^ d : Int) :=
        Int.mul_le_mul_of_nonneg_right hle (by omega)
      have h3 : (-(2 ^ 61 : Int) - 1) * (2 ^ d : Int) + rem < -(2 ^ 61 : Int) * (2 ^ d : Int) := by
        rw [Int.sub_mul, Int.one_mul]; omega
      omega
  have hal_hi : aligned.toInt ≤ 2 ^ 61 := by
    have h1 : (2 ^ 61 : Int) * 1 ≤ (2 ^ 61 : Int) * (2 ^ d : Int) :=
      Int.mul_le_mul_of_nonneg_left hpow_ge1 (by omega)
    by_cases hok : aligned.toInt ≤ 2 ^ 61
    · exact hok
    · have hge : (2 ^ 61 : Int) + 1 ≤ aligned.toInt := by omega
      have h2 : ((2 ^ 61 : Int) + 1) * (2 ^ d : Int) ≤ aligned.toInt * (2 ^ d : Int) :=
        Int.mul_le_mul_of_nonneg_right hge (by omega)
      rw [Int.add_mul, Int.one_mul] at h2
      omega
  have hal_d8 : 8 ≤ d → -(2 ^ 53 : Int) ≤ aligned.toInt ∧ aligned.toInt ≤ 2 ^ 53 := by
    intro hd8
    have hpow8 : (256 : Int) ≤ (2 ^ d : Int) := by
      have : 2 ^ 8 ≤ 2 ^ d := Nat.pow_le_pow_right (by decide) hd8
      omega
    constructor
    · by_cases hok : -(2 ^ 53 : Int) ≤ aligned.toInt
      · exact hok
      · have hle : aligned.toInt ≤ -(2 ^ 53 : Int) - 1 := by omega
        have h1 : aligned.toInt * (2 ^ d : Int) ≤ (-(2 ^ 53 : Int) - 1) * (2 ^ d : Int) :=
          Int.mul_le_mul_of_nonneg_right hle (by omega)
        have h2 : -(2 ^ 53 : Int) * (2 ^ d : Int) ≤ -(2 ^ 53 : Int) * 256 :=
          Int.mul_le_mul_of_nonpos_left (by omega) hpow8
        rw [Int.sub_mul, Int.one_mul] at h1
        omega
    · by_cases hok : aligned.toInt ≤ 2 ^ 53
      · exact hok
      · have hge : (2 ^ 53 : Int) + 1 ≤ aligned.toInt := by omega
        have h1 : ((2 ^ 53 : Int) + 1) * (2 ^ d : Int) ≤ aligned.toInt * (2 ^ d : Int) :=
          Int.mul_le_mul_of_nonneg_right hge (by omega)
        have h2 : (2 ^ 53 : Int) * 256 ≤ (2 ^ 53 : Int) * (2 ^ d : Int) :=
          Int.mul_le_mul_of_nonneg_left hpow8 (by omega)
        rw [Int.add_mul, Int.one_mul] at h1
        omega
  have hsticky : ((aligned <<< d) == smallM) = decide (rem = 0) := by
    by_cases hd64 : d < 64
    · have hpow_lt : 2 ^ d < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) hd64
      have hpow_dvd : 2 ^ d ∣ 2 ^ 64 := Nat.pow_dvd_pow 2 (by omega)
      have hcast_d : ((2 ^ d : Nat) : Int) = (2 ^ d : Int) := by rw [Int.natCast_pow]; rfl
      have hal_nat_eq : (aligned <<< d).toInt = aligned.toInt * (2 ^ d : Int) := by
        have h1 := BitVec.toInt_eq_toNat_cond aligned
        have h2 := BitVec.toInt_eq_toNat_cond (aligned <<< d)
        have h3 : (aligned <<< d).toNat = (aligned.toNat * 2 ^ d) % 2 ^ 64 := by
          rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
        have halt := aligned.isLt
        have hmul_bnds : -(2 ^ 63 : Int) ≤ aligned.toInt * (2 ^ d : Int) ∧
            aligned.toInt * (2 ^ d : Int) < 2 ^ 63 := by
          by_cases hd63 : d = 63
          · subst hd63
            have hpow63 : (2 ^ 63 : Int) = 9223372036854775808 := by decide
            have hdiv_b : aligned.toInt = 0 ∨ aligned.toInt = -1 := by
              rw [hdiv]; omega
            rcases hdiv_b with h0 | hm1
            · rw [h0]; omega
            · rw [hm1]; omega
          · have hpow62 : (2 ^ d : Int) ≤ 2 ^ 62 := by
              have : 2 ^ d ≤ 2 ^ 62 := Nat.pow_le_pow_right (by decide) (by omega)
              omega
            omega
        by_cases hneg : 2 * aligned.toNat < 2 ^ 64
        · simp only [hneg, ↓reduceIte] at h1
          have hlt63 : aligned.toNat * 2 ^ d < 2 ^ 63 := by
            rw [← hcast_d, h1] at hmul_bnds; omega
          have hmod : (aligned.toNat * 2 ^ d) % 2 ^ 64 = aligned.toNat * 2 ^ d :=
            Nat.mod_eq_of_lt (by omega)
          rw [h3, hmod] at h2
          have hlt2 : 2 * (aligned.toNat * 2 ^ d) < 2 ^ 64 := by omega
          simp only [hlt2, ↓reduceIte] at h2
          rw [h2, h1, ← hcast_d, Int.natCast_mul]
        · simp only [hneg, ↓reduceIte] at h1
          have hge : (2 ^ 64 - aligned.toNat) * 2 ^ d ≤ 2 ^ 63 := by
            have hc : ((aligned.toNat : Int) - ((2 ^ 64 : Nat) : Int)) * ((2 ^ d : Nat) : Int) =
                -(((2 ^ 64 - aligned.toNat) * 2 ^ d : Nat) : Int) := by
              rw [Int.natCast_mul, Int.natCast_sub (by omega)]; grind
            rw [← hcast_d, h1, hc] at hmul_bnds; omega
          have hpos_m : 1 ≤ (2 ^ 64 - aligned.toNat) * 2 ^ d :=
            Nat.mul_pos (by omega) Nat.one_le_two_pow
          have hmod_eq : (aligned.toNat * 2 ^ d) % 2 ^ 64 =
              2 ^ 64 - (2 ^ 64 - aligned.toNat) * 2 ^ d := by
            have hdecompN : aligned.toNat * 2 ^ d + (2 ^ 64 - aligned.toNat) * 2 ^ d =
                2 ^ 64 * 2 ^ d := by
              rw [← Nat.add_mul, Nat.add_sub_of_le (by omega)]
            have h1' : (2 ^ d - 1) * 2 ^ 64 + 2 ^ 64 = 2 ^ 64 * 2 ^ d := by
              rw [Nat.sub_mul, Nat.one_mul, Nat.mul_comm (2 ^ d) (2 ^ 64)]
              have : 2 ^ 64 ≤ 2 ^ 64 * 2 ^ d := Nat.le_mul_of_pos_right _ Nat.one_le_two_pow
              omega
            have hmul : aligned.toNat * 2 ^ d =
                (2 ^ d - 1) * 2 ^ 64 + (2 ^ 64 - (2 ^ 64 - aligned.toNat) * 2 ^ d) := by omega
            rw [hmul, Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt (by omega)]
          rw [h3, hmod_eq] at h2
          have hnotlt : ¬ (2 * (2 ^ 64 - (2 ^ 64 - aligned.toNat) * 2 ^ d) < 2 ^ 64) := by omega
          simp only [hnotlt, ↓reduceIte] at h2
          rw [h2, h1, ← hcast_d, Int.natCast_sub (by omega), Int.natCast_mul,
              Int.natCast_sub (by omega)]
          grind
      by_cases hrz : rem = 0
      · simp only [hrz, decide_true, beq_iff_eq]
        apply BitVec.eq_of_toInt_eq; rw [hal_nat_eq]; omega
      · simp only [hrz, decide_false, beq_eq_false_iff_ne]
        intro heq
        have := congrArg BitVec.toInt heq
        rw [hal_nat_eq] at this; omega
    · have hpow64 : (2 ^ 64 : Int) ≤ (2 ^ d : Int) := by
        have : 2 ^ 64 ≤ 2 ^ d := Nat.pow_le_pow_right (by decide) (by omega)
        have hcast : ((2 ^ d : Nat) : Int) = (2 ^ d : Int) := by rw [Int.natCast_pow]; rfl
        omega
      have hshl0 : aligned <<< d = 0#64 := by
        apply BitVec.eq_of_toNat_eq
        rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
        have hdiv : 2 ^ 64 ∣ 2 ^ d := Nat.pow_dvd_pow 2 (by omega)
        have : 2 ^ 64 ∣ aligned.toNat * 2 ^ d := Nat.dvd_trans hdiv (Nat.dvd_mul_left _ _)
        exact Nat.mod_eq_zero_of_dvd this
      have hne0 : smallM ≠ 0#64 := by
        intro h; apply hnz; rw [h]; rfl
      have hrem_ne : rem ≠ 0 := by
        intro hrz
        rw [hrz, Int.add_zero] at hdecomp
        by_cases hal0 : aligned.toInt = 0
        · rw [hal0, Int.zero_mul] at hdecomp; exact hnz hdecomp
        · by_cases halp : aligned.toInt > 0
          · have h1 : 1 * (2 ^ 64 : Int) ≤ aligned.toInt * (2 ^ d : Int) :=
              Int.le_trans (Int.mul_le_mul_of_nonneg_left hpow64 (by omega))
                (Int.mul_le_mul_of_nonneg_right (by omega) (by omega))
            omega
          · have h1 : aligned.toInt * (2 ^ d : Int) ≤ (-1) * (2 ^ 64 : Int) :=
              Int.le_trans (Int.mul_le_mul_of_nonneg_right (by omega) (by omega))
                (Int.mul_le_mul_of_nonpos_left (by omega) hpow64)
            omega
      rw [hshl0]
      simp only [hrem_ne, decide_false, beq_eq_false_iff_ne]
      exact Ne.symm hne0
  exact And.intro hdiv (And.intro hdecomp (And.intro hrem_nn (And.intro hrem_lt
    (And.intro hal_lo (And.intro hal_hi (And.intro hal_d8 hsticky))))))

private theorem bv64_hi_eq (sum : BitVec 64) :
    ptxCvtU32U64 (ptxShrU64 sum 0x20#32) = hi32 sum := by
  unfold ptxCvtU32U64 lo32 ptxShrU64 hi32; bv_decide

private theorem bv32_ult1_add1 (x : BitVec 32) (h : ptxSetpGtU32 (x + 1#32) 1#32 = true) :
    x ≠ 0#32 ∧ x ≠ -1#32 := by
  have hult : BitVec.ult 1#32 (x + 1#32) = true := by
    unfold ptxSetpGtU32 at h
    simp only [BitVec.ult, decide_eq_true_eq] at h ⊢; exact h
  have h1 : (x == 0#32) = false := by revert hult; bv_decide
  have h2 : (x == -1#32) = false := by revert hult; bv_decide
  exact ⟨by simpa using h1, by simpa using h2⟩

private theorem bv32_sshiftRight31 (x : BitVec 32) :
    x.sshiftRight 31 = if x.msb then 0xFFFFFFFF#32 else 0x0#32 := by bv_decide

private theorem bv_hi_bfind_bounds (sum : BitVec 64) (hi kbv : BitVec 32)
    (hhi_eq : hi = hi32 sum) (hkbv_def : kbv = ptxBfindShiftAmtS32 hi)
    (hhi0 : hi ≠ 0#32) (hhim1 : hi ≠ -1#32) :
    let k := kbv.toNat
    1 ≤ k ∧ k ≤ 31 ∧
    kbv = BitVec.ofNat 32 k ∧
    kbv + 0xFFFFFFFF#32 = BitVec.ofNat 32 (k - 1) ∧
    (sum.toInt > 0 → (2 ^ (63 - k) : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ (64 - k) : Int)) ∧
    (sum.toInt < 0 → -(2 ^ (64 - k) : Int) ≤ sum.toInt ∧ sum.toInt < -(2 ^ (63 - k) : Int)) ∧
    sum.toInt ≠ 0 := by
  intro k
  have hspec := ptxBfindShiftAmtS32_spec hi hhi0 hhim1
  rw [← hkbv_def] at hspec
  obtain ⟨hk1, hk31, hpos_hi, hneg_hi⟩ := hspec
  change 1 ≤ k at hk1
  change k ≤ 31 at hk31
  change hi.toInt > 0 → (2 ^ (31 - k) : Int) ≤ hi.toInt ∧ hi.toInt < (2 ^ (32 - k) : Int) at hpos_hi
  change hi.toInt < 0 → -(2 ^ (32 - k) : Int) ≤ hi.toInt ∧ hi.toInt < -(2 ^ (31 - k) : Int) at hneg_hi
  have hkbv_eq : kbv = BitVec.ofNat 32 k := by
    apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
  have hs_bv : kbv + 0xFFFFFFFF#32 = BitVec.ofNat 32 (k - 1) := by
    apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_add, BitVec.toNat_ofNat, BitVec.toNat_ofNat]
    change (k + (0xFFFFFFFF % 2 ^ 32)) % 2 ^ 32 = (k - 1) % 2 ^ 32
    omega
  have hsum_decomp : sum.toInt = hi.toInt * 2 ^ 32 + (lo32 sum).toNat := by
    rw [hhi_eq]; have := makeI64_toInt (lo32 sum) (hi32 sum); rwa [makeI64_split] at this
  have hlo_lt : (lo32 sum).toNat < 2 ^ 32 := (lo32 sum).isLt
  have hhi_nz : hi.toInt ≠ 0 := by
    intro h0; apply hhi0; apply BitVec.eq_of_toInt_eq; rw [h0]; rfl
  have hpos_sum : sum.toInt > 0 →
      (2 ^ (63 - k) : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ (64 - k) : Int) := by
    intro hp
    have hhi_pos : hi.toInt > 0 := by omega
    obtain ⟨h1, h2⟩ := hpos_hi hhi_pos
    have hpow1 : (2 ^ (31 - k) : Int) * 2 ^ 32 = (2 ^ (63 - k) : Int) := by
      rw [← Int.pow_add]; congr 1; omega
    have hpow2 : (2 ^ (32 - k) : Int) * 2 ^ 32 = (2 ^ (64 - k) : Int) := by
      rw [← Int.pow_add]; congr 1; omega
    have hm1 : (2 ^ (63 - k) : Int) ≤ hi.toInt * 2 ^ 32 := by
      rw [← hpow1]; exact Int.mul_le_mul_of_nonneg_right h1 (by omega)
    have hm2 : (hi.toInt + 1) * 2 ^ 32 ≤ (2 ^ (64 - k) : Int) := by
      rw [← hpow2]; exact Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    rw [Int.add_mul, Int.one_mul] at hm2
    omega
  have hneg_sum : sum.toInt < 0 →
      -(2 ^ (64 - k) : Int) ≤ sum.toInt ∧ sum.toInt < -(2 ^ (63 - k) : Int) := by
    intro hn
    have hhi_neg : hi.toInt < 0 := by omega
    obtain ⟨h1, h2⟩ := hneg_hi hhi_neg
    have hpow1 : (2 ^ (31 - k) : Int) * 2 ^ 32 = (2 ^ (63 - k) : Int) := by
      rw [← Int.pow_add]; congr 1; omega
    have hpow2 : (2 ^ (32 - k) : Int) * 2 ^ 32 = (2 ^ (64 - k) : Int) := by
      rw [← Int.pow_add]; congr 1; omega
    have hm1 : -(2 ^ (64 - k) : Int) ≤ hi.toInt * 2 ^ 32 := by
      rw [← hpow2, ← Int.neg_mul]; exact Int.mul_le_mul_of_nonneg_right h1 (by omega)
    have hm2 : (hi.toInt + 1) * 2 ^ 32 ≤ -(2 ^ (63 - k) : Int) := by
      rw [← hpow1, ← Int.neg_mul]; exact Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    rw [Int.add_mul, Int.one_mul] at hm2
    omega
  have hsum_nz : sum.toInt ≠ 0 := by omega
  exact ⟨hk1, hk31, hkbv_eq, hs_bv, hpos_sum, hneg_sum, hsum_nz⟩

private theorem bv_hi_bfind_shift (sum : BitVec 64) (hi : BitVec 32) (k : Nat)
    (hhi_eq : hi = hi32 sum) (hk1 : 1 ≤ k) (hk31 : k ≤ 31)
    (hpos_sum : sum.toInt > 0 → (2 ^ (63 - k) : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ (64 - k) : Int))
    (hneg_sum : sum.toInt < 0 → -(2 ^ (64 - k) : Int) ≤ sum.toInt ∧ sum.toInt < -(2 ^ (63 - k) : Int))
    (hsum_nz : sum.toInt ≠ 0) :
    let s := k - 1
    let shifted := sum <<< s
    shifted.toInt = sum.toInt * (2 ^ s : Int) ∧
    ((-(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int)) ∨
     ((2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int))) ∧
    ptxShrS32' hi 0x1F#32 = (if shifted.msb then 0xFFFFFFFF#32 else 0x0#32) ∧
    (BitVec.slt shifted 0xC000000000000000#64 ||
      BitVec.sle 0x4000000000000000#64 shifted) = true := by
  intro s shifted
  have hpow_lo : (2 ^ (63 - k) : Int) * (2 ^ s : Int) = (2 ^ 62 : Int) := by
    rw [← Int.pow_add]; congr 1; omega
  have hpow_hi : (2 ^ (64 - k) : Int) * (2 ^ s : Int) = (2 ^ 63 : Int) := by
    rw [← Int.pow_add]; congr 1; omega
  have hpow_s_pos : (0 : Int) < (2 ^ s : Int) := by
    have : (1 : Nat) ≤ 2 ^ s := Nat.one_le_two_pow
    have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
    omega
  have hmul_bnds : (-(2 ^ 63 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < -(2 ^ 62 : Int)) ∨
      ((2 ^ 62 : Int) ≤ sum.toInt * (2 ^ s : Int) ∧
      sum.toInt * (2 ^ s : Int) < (2 ^ 63 : Int)) := by
    by_cases hp : sum.toInt > 0
    · right; obtain ⟨h1, h2⟩ := hpos_sum hp
      refine ⟨?_, ?_⟩
      · have h := Int.mul_le_mul_of_nonneg_right h1 (Int.le_of_lt hpow_s_pos)
        rwa [hpow_lo] at h
      · have h := Int.mul_lt_mul_of_pos_right h2 hpow_s_pos
        rwa [hpow_hi] at h
    · left; obtain ⟨h1, h2⟩ := hneg_sum (by omega)
      refine ⟨?_, ?_⟩
      · have h := Int.mul_le_mul_of_nonneg_right h1 (Int.le_of_lt hpow_s_pos)
        rwa [Int.neg_mul, hpow_hi] at h
      · have h := Int.mul_lt_mul_of_pos_right h2 hpow_s_pos
        rwa [Int.neg_mul, hpow_lo] at h
  have hsh_int : shifted.toInt = sum.toInt * (2 ^ s : Int) :=
    bv_shifted_toInt sum s (by omega)
      (by rcases hmul_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
      (by rcases hmul_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega)
  have hsh_bnds : (-(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int)) ∨
      ((2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int)) := by
    rwa [hsh_int]
  have hsum_decomp : sum.toInt = hi.toInt * 2 ^ 32 + (lo32 sum).toNat := by
    rw [hhi_eq]; have := makeI64_toInt (lo32 sum) (hi32 sum); rwa [makeI64_split] at this
  have hlo_lt : (lo32 sum).toNat < 2 ^ 32 := (lo32 sum).isLt
  have hsign : ptxShrS32' hi 0x1F#32 = (if shifted.msb then 0xFFFFFFFF#32 else 0x0#32) := by
    have hmsb : hi.msb = shifted.msb := by
      rw [BitVec.msb_eq_toInt, BitVec.msb_eq_toInt, hsh_int]
      by_cases hneg : hi.toInt < 0
      · have hsn : sum.toInt * (2 ^ s : Int) < 0 := by
          have h := Int.mul_lt_mul_of_pos_right (by omega : sum.toInt < 0) hpow_s_pos
          rw [Int.zero_mul] at h; exact h
        simp only [hneg, hsn, decide_true]
      · have hsp : ¬ (sum.toInt * (2 ^ s : Int) < 0) := by
          have h := Int.mul_lt_mul_of_pos_right (by omega : (0 : Int) < sum.toInt) hpow_s_pos
          rw [Int.zero_mul] at h; omega
        simp only [hneg, hsp, decide_false]
    rw [← hmsb]
    unfold ptxShrS32'
    exact bv32_sshiftRight31 hi
  have hnorm : (BitVec.slt shifted 0xC000000000000000#64 ||
      BitVec.sle 0x4000000000000000#64 shifted) = true := by
    have hc1 : (0xC000000000000000#64).toInt = -(2 ^ 62 : Int) := by
      rw [BitVec.toInt_eq_toNat_cond]; simp only [BitVec.toNat_ofNat]; omega
    have hc2 : (0x4000000000000000#64).toInt = (2 ^ 62 : Int) := by
      rw [BitVec.toInt_eq_toNat_cond]; simp only [BitVec.toNat_ofNat]; omega
    simp only [Bool.or_eq_true, BitVec.slt, BitVec.sle, decide_eq_true_eq, hc1, hc2]
    rcases hsh_bnds with ⟨_, h2⟩ | ⟨h1, _⟩
    · exact Or.inl h2
    · exact Or.inr h1
  exact ⟨hsh_int, hsh_bnds, hsign, hnorm⟩

/-! ## Unified normal RNE rounding bridge -/

private theorem rat_intCast_lt {a b : Int} (h : a < b) : (a : Rat) < (b : Rat) := by
  have hpos : (0 : Rat) < ((b - a : Int) : Rat) := by
    have hba : 0 < b - a := by omega
    show Rat.blt (Rat.ofInt 0) (Rat.ofInt (b - a)) = true
    unfold Rat.blt Rat.ofInt
    simp only [Int.lt_irrefl, decide_false, Bool.false_and, Bool.false_eq_true, ↓reduceIte,
      decide_eq_true_eq]
    exact hba
  rw [Rat.intCast_sub] at hpos
  grind

private theorem rat_intCast_le {a b : Int} (h : a ≤ b) : (a : Rat) ≤ (b : Rat) := by
  by_cases heq : a = b
  · rw [heq]; exact Rat.le_refl
  · exact Rat.le_of_lt (rat_intCast_lt (by omega))

private theorem rat_neg_div (a b : Rat) : (-a) / b = -(a / b) := by
  rw [Rat.div_def, Rat.div_def, Rat.neg_mul]

private theorem rat_div_1024_lt {a b : Rat} (h : a < b) : a / 1024 < b / 1024 := by
  have h1024 : (0 : Rat) < 1024 := by decide
  rw [Rat.div_lt_iff h1024, Rat.div_def, Rat.mul_assoc,
      Rat.inv_mul_cancel (1024 : Rat) (by decide), Rat.mul_one]
  exact h

private theorem rat_div_1024_le {a b : Rat} (h : a ≤ b) : a / 1024 ≤ b / 1024 := by
  by_cases heq : a = b
  · rw [heq]; exact Rat.le_refl
  · exact Rat.le_of_lt (rat_div_1024_lt (by grind))

private theorem add_round_normal_mRaw_core (m : BitVec 64) (e_out sh q r : Int)
    (frac q_exact : Rat)
    (hm : m.toInt = q * 256) (hlow : (m &&& 0xFF#64) = 0#64)
    (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61)
    (hsh : (-(2 ^ 63 : Int) ≤ sh ∧ sh < -(2 ^ 62 : Int)) ∨
           ((2 ^ 62 : Int) ≤ sh ∧ sh < (2 ^ 63 : Int)))
    (hq_def : q = (sh + 512) / 1024) (hr_def : r = (sh + 512) % 1024)
    (he_lo : -1022 ≤ e_out) (he_hi : e_out ≤ 1022)
    (hfrac_nn : 0 ≤ frac)
    (hq_eq : q_exact / (2 : Rat) ^ (e_out - 52) = ((sh : Rat) + frac) / 1024)
    (hr_lo : (0 : Rat) < (r : Rat) + frac)
    (hr_hi : (r : Rat) + frac < 1024)
    (hneg_bound : sh < 0 → (sh : Rat) + frac < -(2 ^ 62 : Rat)) :
    (⟨m, .finite e_out⟩ : Ufp64).Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven q_exact).1 =
      ufp64ToDouble ⟨m, .finite e_out⟩ := by
  have hvalid : (⟨m, .finite e_out⟩ : Ufp64).Valid :=
    ⟨hlo, hhi, hlow, by omega, by omega, fun h => by omega, fun h => by omega⟩
  have h2pow_pos : (0 : Rat) < (2 : Rat) ^ (e_out - 52) :=
    RoundInterval.zpow_pos' (by decide) _
  have hdecomp : (sh : Rat) + 512 = (q : Rat) * 1024 + (r : Rat) := by
    have h1 : sh + 512 = 1024 * q + r := by
      rw [hq_def, hr_def]; exact (Int.mul_ediv_add_emod _ _).symm
    have h2 : ((sh + 512 : Int) : Rat) = ((1024 * q + r : Int) : Rat) := congrArg Int.cast h1
    simp only [Rat.intCast_add, Rat.intCast_mul] at h2
    grind
  have hy_eq : ((sh : Rat) + frac) / 1024 = (q : Rat) + ((r : Rat) + frac - 512) / 1024 := by
    have h1 : (sh : Rat) + frac = (q : Rat) * 1024 + ((r : Rat) + frac - 512) := by grind
    rw [h1, Rat.div_def, Rat.add_mul, ← Rat.div_def, ← Rat.div_def, Rat.mul_div_cancel (by decide)]
  have hdelta_lo : -(1 / 2 : Rat) < ((r : Rat) + frac - 512) / 1024 := by grind
  have hdelta_hi : ((r : Rat) + frac - 512) / 1024 < (1 / 2 : Rat) := by grind
  have hq_mul : q_exact = (q_exact / (2 : Rat) ^ (e_out - 52)) * (2 : Rat) ^ (e_out - 52) := by
    rw [Rat.div_mul_cancel (Rat.ne_of_gt h2pow_pos)]
  have hq_lt0 : q_exact / (2 : Rat) ^ (e_out - 52) < 0 → q_exact < 0 := by
    intro h; rw [hq_mul]
    have hneg : 0 < (-(q_exact / (2 : Rat) ^ (e_out - 52))) * (2 : Rat) ^ (e_out - 52) :=
      Rat.mul_pos (by grind) h2pow_pos
    rw [Rat.neg_mul] at hneg; grind
  have hq_gt0 : 0 < q_exact / (2 : Rat) ^ (e_out - 52) → 0 < q_exact := by
    intro h; rw [hq_mul]; exact Rat.mul_pos h h2pow_pos
  have h252_eq : ((2 ^ 52 : Nat) : Rat) = (2 ^ 62 : Rat) / 1024 := by
    have hmul : ((2 ^ 52 : Nat) : Rat) * 1024 = (2 ^ 62 : Rat) := by
      rw [show (1024 : Rat) = ((2 ^ 10 : Nat) : Rat) from rfl, ← Rat.natCast_mul, ← Nat.pow_add]
      rw [show (2 ^ 62 : Rat) = ((2 ^ 62 : Nat) : Rat) from by rw [Rat.natCast_pow]; rfl]
    rw [← hmul, Rat.mul_div_cancel (by decide)]
  refine ⟨hvalid, ?_⟩
  apply roundBits_ufp64 hlo hhi hlow he_lo he_hi
  · rcases hsh with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · right
      have hmn : m.toInt < 0 := by omega
      have hnb := hneg_bound (by omega)
      have hqn : q_exact / (2 : Rat) ^ (e_out - 52) < 0 := by
        rw [hq_eq]
        have hlt0 : (sh : Rat) + frac < 0 := by
          have hpos62 : (0 : Rat) < (2 ^ 62 : Rat) := by
            rw [show (2 ^ 62 : Rat) = ((2 ^ 62 : Nat) : Rat) from by rw [Rat.natCast_pow]; rfl]
            exact rat_intCast_lt (by omega : (0 : Int) < (2 ^ 62 : Nat))
          grind
        exact Rat.div_lt_iff (by decide : (0 : Rat) < 1024) |>.mpr (by simpa using hlt0)
      exact ⟨hmn, hq_lt0 hqn⟩
    · left
      have hmp : m.toInt > 0 := by omega
      have hsh_pos : (0 : Rat) < (sh : Rat) := rat_intCast_lt (by omega : (0 : Int) < sh)
      have hqp : 0 < q_exact / (2 : Rat) ^ (e_out - 52) := by
        rw [hq_eq]
        exact Rat.lt_div_iff (by decide : (0 : Rat) < 1024) |>.mpr (by grind)
      exact ⟨hmp, hq_gt0 hqp⟩
  · dsimp only
    rcases hsh with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have hnb := hneg_bound (by omega)
      have hlt0 : (sh : Rat) + frac < 0 := by
        have hpos62 : (0 : Rat) < (2 ^ 62 : Rat) := by
          rw [show (2 ^ 62 : Rat) = ((2 ^ 62 : Nat) : Rat) from by rw [Rat.natCast_pow]; rfl]
          exact rat_intCast_lt (by omega : (0 : Int) < (2 ^ 62 : Nat))
        grind
      have hqn : q_exact < 0 :=
        hq_lt0 (by rw [hq_eq]; exact Rat.div_lt_iff (by decide : (0 : Rat) < 1024) |>.mpr (by simpa using hlt0))
      simp only [hqn, ↓reduceIte]
      have hx_eq : (-q_exact) / (2 : Rat) ^ (e_out - 52) =
          ((-q : Int) : Rat) - ((r : Rat) + frac - 512) / 1024 := by
        rw [rat_neg_div, hq_eq, hy_eq, Rat.intCast_neg]; grind
      have hqneg : q < 0 := by omega
      have hS_nat : m.toInt.natAbs / 256 = (-q).toNat := by omega
      have hS_eq : ((m.toInt.natAbs / 256 : Nat) : Rat) = ((-q : Int) : Rat) := by
        rw [hS_nat, ← Rat.intCast_natCast]; congr 1; omega
      split
      · rename_i hSlt
        refine ⟨?_, ?_⟩
        · unfold RoundInterval.NearEven
          rw [hx_eq, hS_eq]
          exact Or.inl ⟨by grind, by grind⟩
        · intro _; rw [rat_neg_div, hq_eq, h252_eq]
          have h1' : (2 ^ 62 : Rat) < -((sh : Rat) + frac) := by grind
          have h2' := rat_div_1024_lt h1'
          rw [← rat_neg_div] at *; grind
      · rename_i hSnlt
        rw [hx_eq]
        have hq_val : -q = 2 ^ 53 := by omega
        have hq_rat : ((-q : Int) : Rat) = ((2 ^ 53 : Nat) : Rat) := by
          rw [hq_val]; rfl
        rw [hq_rat]; exact ⟨by grind, by grind⟩
    · have hsh_ge : (2 ^ 62 : Rat) ≤ (sh : Rat) := by
        have h1' : ((2 ^ 62 : Int) : Rat) ≤ (sh : Rat) := rat_intCast_le h1
        rwa [show ((2 ^ 62 : Int) : Rat) = (2 ^ 62 : Rat) from by
          rw [show (2 ^ 62 : Int) = ((2 ^ 62 : Nat) : Int) from rfl, Rat.intCast_natCast,
              Rat.natCast_pow]; rfl] at h1'
      have hpos62 : (0 : Rat) < (2 ^ 62 : Rat) := by
        rw [show (2 ^ 62 : Rat) = ((2 ^ 62 : Nat) : Rat) from by rw [Rat.natCast_pow]; rfl]
        exact rat_intCast_lt (by omega : (0 : Int) < (2 ^ 62 : Nat))
      have hqp : ¬ (q_exact < 0) :=
        Rat.not_lt.mpr (Rat.le_of_lt (hq_gt0 (by
          rw [hq_eq]; exact Rat.lt_div_iff (by decide : (0 : Rat) < 1024) |>.mpr (by grind))))
      simp only [hqp, ↓reduceIte]
      have hx_eq : q_exact / (2 : Rat) ^ (e_out - 52) =
          (q : Rat) + ((r : Rat) + frac - 512) / 1024 := by rw [hq_eq, hy_eq]
      have hqpos : 0 < q := by omega
      have hS_nat : m.toInt.natAbs / 256 = q.toNat := by omega
      have hS_eq : ((m.toInt.natAbs / 256 : Nat) : Rat) = (q : Rat) := by
        rw [hS_nat, ← Rat.intCast_natCast]; congr 1; omega
      split
      · rename_i hSlt
        refine ⟨?_, ?_⟩
        · unfold RoundInterval.NearEven
          rw [hx_eq, hS_eq]
          exact Or.inl ⟨by grind, by grind⟩
        · intro _; rw [hq_eq, h252_eq]
          have h2' := rat_div_1024_le (by grind : (2 ^ 62 : Rat) ≤ (sh : Rat) + frac)
          grind
      · rename_i hSnlt
        rw [hx_eq]
        have hq_val : q = 2 ^ 53 := by omega
        have hq_rat : (q : Rat) = ((2 ^ 53 : Nat) : Rat) := by rw [hq_val]; rfl
        rw [hq_rat]; exact ⟨by grind, by grind⟩

private theorem add_round_normal_mRaw (shifted : BitVec 64) (e_out : Int)
    (frac q_exact : Rat)
    (hsh : (-(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int)) ∨
           ((2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int)))
    (he_lo : -1022 ≤ e_out) (he_hi : e_out ≤ 1022)
    (hfrac_nn : 0 ≤ frac)
    (hq_eq : q_exact / (2 : Rat) ^ (e_out - 52) = ((shifted.toInt : Rat) + frac) / 1024)
    (hr_lo : (0 : Rat) < (((shifted.toInt + 512) % 1024 : Int) : Rat) + frac)
    (hr_hi : (((shifted.toInt + 512) % 1024 : Int) : Rat) + frac < 1024)
    (hneg_bound : shifted.toInt < 0 → (shifted.toInt : Rat) + frac < -(2 ^ 62 : Rat)) :
    let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
    (⟨mRaw, .finite e_out⟩ : Ufp64).Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven q_exact).1 =
      ufp64ToDouble ⟨mRaw, .finite e_out⟩ := by
  obtain ⟨hmRaw, hlowRaw, hloRaw, hhiRaw, _, _⟩ := bv_mRaw_spec shifted hsh
  exact add_round_normal_mRaw_core _ e_out shifted.toInt _ _ frac q_exact
    hmRaw hlowRaw hloRaw hhiRaw hsh rfl rfl he_lo he_hi hfrac_nn hq_eq hr_lo hr_hi hneg_bound

private theorem add_round_normal_mRne_tie_core (m : BitVec 64) (e_out sh q : Int) (q_exact : Rat)
    (hm : m.toInt = (if q % 2 = 0 then q else q - 1) * 256) (hlow : (m &&& 0xFF#64) = 0#64)
    (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61)
    (hsh : (-(2 ^ 63 : Int) ≤ sh ∧ sh < -(2 ^ 62 : Int)) ∨
           ((2 ^ 62 : Int) ≤ sh ∧ sh < (2 ^ 63 : Int)))
    (hq_def : q = (sh + 512) / 1024) (htie : (sh + 512) % 1024 = 0)
    (he_lo : -1022 ≤ e_out) (he_hi : e_out ≤ 1022)
    (hq_eq : q_exact / (2 : Rat) ^ (e_out - 52) = (sh : Rat) / 1024) :
    (⟨m, .finite e_out⟩ : Ufp64).Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven q_exact).1 =
      ufp64ToDouble ⟨m, .finite e_out⟩ := by
  let qEven : Int := if q % 2 = 0 then q else q - 1
  change m.toInt = qEven * 256 at hm
  have hvalid : (⟨m, .finite e_out⟩ : Ufp64).Valid :=
    ⟨hlo, hhi, hlow, by omega, by omega, fun h => by omega, fun h => by omega⟩
  have h2pow_pos : (0 : Rat) < (2 : Rat) ^ (e_out - 52) :=
    RoundInterval.zpow_pos' (by decide) _
  have hsh_eq : (sh : Rat) / 1024 = (q : Rat) - 1 / 2 := by
    have h1 : sh + 512 = 1024 * q := by
      have := Int.mul_ediv_add_emod (sh + 512) 1024; omega
    have h2 : ((sh + 512 : Int) : Rat) = ((1024 * q : Int) : Rat) := congrArg Int.cast h1
    simp only [Rat.intCast_add, Rat.intCast_mul] at h2
    have h3 : (sh : Rat) = (q : Rat) * 1024 - 512 := by grind
    rw [h3]; grind
  have hq_mul : q_exact = (q_exact / (2 : Rat) ^ (e_out - 52)) * (2 : Rat) ^ (e_out - 52) := by
    rw [Rat.div_mul_cancel (Rat.ne_of_gt h2pow_pos)]
  have hq_lt0 : q_exact / (2 : Rat) ^ (e_out - 52) < 0 → q_exact < 0 := by
    intro h; rw [hq_mul]
    have hneg : 0 < (-(q_exact / (2 : Rat) ^ (e_out - 52))) * (2 : Rat) ^ (e_out - 52) :=
      Rat.mul_pos (by grind) h2pow_pos
    rw [Rat.neg_mul] at hneg; grind
  have hq_gt0 : 0 < q_exact / (2 : Rat) ^ (e_out - 52) → 0 < q_exact := by
    intro h; rw [hq_mul]; exact Rat.mul_pos h h2pow_pos
  have h252_eq : ((2 ^ 52 : Nat) : Rat) = (2 ^ 62 : Rat) / 1024 := by
    have hmul : ((2 ^ 52 : Nat) : Rat) * 1024 = (2 ^ 62 : Rat) := by
      rw [show (1024 : Rat) = ((2 ^ 10 : Nat) : Rat) from rfl, ← Rat.natCast_mul, ← Nat.pow_add]
      rw [show (2 ^ 62 : Rat) = ((2 ^ 62 : Nat) : Rat) from by rw [Rat.natCast_pow]; rfl]
    rw [← hmul, Rat.mul_div_cancel (by decide)]
  refine ⟨hvalid, ?_⟩
  apply roundBits_ufp64 hlo hhi hlow he_lo he_hi
  · rcases hsh with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · right
      have hmn : m.toInt < 0 := by dsimp [qEven] at hm; split at hm <;> omega
      have hsh_neg : (sh : Rat) < 0 := rat_intCast_lt (by omega : sh < (0 : Int))
      have hqn : q_exact / (2 : Rat) ^ (e_out - 52) < 0 := by
        rw [hq_eq]; exact Rat.div_lt_iff (by decide : (0 : Rat) < 1024) |>.mpr (by simpa using hsh_neg)
      exact ⟨hmn, hq_lt0 hqn⟩
    · left
      have hmp : m.toInt > 0 := by dsimp [qEven] at hm; split at hm <;> omega
      have hsh_pos : (0 : Rat) < (sh : Rat) := rat_intCast_lt (by omega : (0 : Int) < sh)
      have hqp : 0 < q_exact / (2 : Rat) ^ (e_out - 52) := by
        rw [hq_eq]; exact Rat.lt_div_iff (by decide : (0 : Rat) < 1024) |>.mpr (by simpa using hsh_pos)
      exact ⟨hmp, hq_gt0 hqp⟩
  · dsimp only
    rcases hsh with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have hsh_neg : (sh : Rat) < 0 := rat_intCast_lt (by omega : sh < (0 : Int))
      have hsh_lt : (sh : Rat) < -(2 ^ 62 : Rat) := by
        have h1' : (sh : Rat) < ((-(2 ^ 62 : Int)) : Rat) := rat_intCast_lt h2
        rwa [show ((2 ^ 62 : Int) : Rat) = (2 ^ 62 : Rat) from by
          rw [show (2 ^ 62 : Int) = ((2 ^ 62 : Nat) : Int) from rfl, Rat.intCast_natCast,
              Rat.natCast_pow]; rfl] at h1'
      have hqn : q_exact < 0 :=
        hq_lt0 (by rw [hq_eq]; exact Rat.div_lt_iff (by decide : (0 : Rat) < 1024) |>.mpr (by simpa using hsh_neg))
      simp only [hqn, ↓reduceIte]
      have hx_eq : (-q_exact) / (2 : Rat) ^ (e_out - 52) = ((-q : Int) : Rat) + 1 / 2 := by
        rw [rat_neg_div, hq_eq, hsh_eq, Rat.intCast_neg]; grind
      have hqEven_neg : qEven < 0 := by dsimp [qEven]; split <;> omega
      have hS_nat : m.toInt.natAbs / 256 = (-qEven).toNat := by omega
      have hS_even : (m.toInt.natAbs / 256) % 2 = 0 := by
        rw [hS_nat]; dsimp [qEven] at *; split at * <;> omega
      have hS_rat : ((m.toInt.natAbs / 256 : Nat) : Rat) = ((-qEven : Int) : Rat) := by
        rw [hS_nat, ← Rat.intCast_natCast]; congr 1; omega
      split
      · rename_i hSlt
        refine ⟨?_, ?_⟩
        · unfold RoundInterval.NearEven
          rw [hx_eq, hS_rat]
          refine Or.inr ⟨?_, hS_even⟩
          dsimp [qEven]; split
          · right; rfl
          · left; rw [Rat.intCast_sub]; grind
        · intro _; rw [rat_neg_div, hq_eq, h252_eq]
          have h2' := rat_div_1024_lt (by grind : (2 ^ 62 : Rat) < -(sh : Rat))
          rw [← rat_neg_div] at *; grind
      · rename_i hSnlt
        rw [hx_eq]
        have hq_val : q = -(2 ^ 53 : Int) ∨ q = -(2 ^ 53 : Int) + 1 := by
          dsimp [qEven] at *; split at hS_nat <;> omega
        rcases hq_val with hq0 | hq1
        · have : ((-q : Int) : Rat) = ((2 ^ 53 : Nat) : Rat) := by rw [hq0]; rfl
          rw [this]; exact ⟨by grind, by grind⟩
        · have : ((-q : Int) : Rat) = ((2 ^ 53 : Nat) : Rat) - 1 := by
            rw [hq1]
            have h1' : -(-(2 ^ 53 : Int) + 1) = ((2 ^ 53 : Nat) : Int) - 1 := by omega
            rw [h1', Rat.intCast_sub, Rat.intCast_natCast]; rfl
          rw [this]; exact ⟨by grind, by grind⟩
    · have hsh_pos : (0 : Rat) < (sh : Rat) := rat_intCast_lt (by omega : (0 : Int) < sh)
      have hsh_ge : (2 ^ 62 : Rat) ≤ (sh : Rat) := by
        have h1' : ((2 ^ 62 : Int) : Rat) ≤ (sh : Rat) := rat_intCast_le h1
        rwa [show ((2 ^ 62 : Int) : Rat) = (2 ^ 62 : Rat) from by
          rw [show (2 ^ 62 : Int) = ((2 ^ 62 : Nat) : Int) from rfl, Rat.intCast_natCast,
              Rat.natCast_pow]; rfl] at h1'
      have hqp : ¬ (q_exact < 0) :=
        Rat.not_lt.mpr (Rat.le_of_lt (hq_gt0 (by
          rw [hq_eq]; exact Rat.lt_div_iff (by decide : (0 : Rat) < 1024) |>.mpr (by simpa using hsh_pos))))
      simp only [hqp, ↓reduceIte]
      have hx_eq : q_exact / (2 : Rat) ^ (e_out - 52) = (q : Rat) - 1 / 2 := by
        rw [hq_eq, hsh_eq]
      have hqEven_pos : qEven > 0 := by dsimp [qEven]; split <;> omega
      have hS_nat : m.toInt.natAbs / 256 = qEven.toNat := by omega
      have hS_even : (m.toInt.natAbs / 256) % 2 = 0 := by
        rw [hS_nat]; dsimp [qEven] at *; split at * <;> omega
      have hS_rat : ((m.toInt.natAbs / 256 : Nat) : Rat) = (qEven : Rat) := by
        rw [hS_nat, ← Rat.intCast_natCast]; congr 1; omega
      split
      · rename_i hSlt
        refine ⟨?_, ?_⟩
        · unfold RoundInterval.NearEven
          rw [hx_eq, hS_rat]
          refine Or.inr ⟨?_, hS_even⟩
          dsimp [qEven]; split
          · left; rfl
          · right; rw [Rat.intCast_sub]; grind
        · intro _; rw [hq_eq, h252_eq]
          have h2' := rat_div_1024_le hsh_ge
          grind
      · rename_i hSnlt
        rw [hx_eq]
        have hq_val : q = 2 ^ 53 := by
          dsimp [qEven] at *; split at hS_nat <;> omega
        have : (q : Rat) = ((2 ^ 53 : Nat) : Rat) := by rw [hq_val]; rfl
        rw [this]; exact ⟨by grind, by grind⟩

private theorem add_round_normal_mRne_tie (shifted : BitVec 64) (e_out : Int) (q_exact : Rat)
    (hsh : (-(2 ^ 63 : Int) ≤ shifted.toInt ∧ shifted.toInt < -(2 ^ 62 : Int)) ∨
           ((2 ^ 62 : Int) ≤ shifted.toInt ∧ shifted.toInt < (2 ^ 63 : Int)))
    (he_lo : -1022 ≤ e_out) (he_hi : e_out ≤ 1022)
    (hq_eq : q_exact / (2 : Rat) ^ (e_out - 52) = (shifted.toInt : Rat) / 1024)
    (htie : (shifted.toInt + 512) % 1024 = 0) :
    let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
    let mRne := mRaw &&& 0xFFFFFFFFFFFFFEFF#64
    (⟨mRne, .finite e_out⟩ : Ufp64).Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven q_exact).1 =
      ufp64ToDouble ⟨mRne, .finite e_out⟩ := by
  obtain ⟨hmRne, hlowRne, hloRne, hhiRne, _, _⟩ := bv_mRne_spec shifted hsh
  exact add_round_normal_mRne_tie_core _ e_out shifted.toInt _ q_exact
    hmRne hlowRne hloRne hhiRne hsh rfl htie he_lo he_hi hq_eq

/-! ## `IEEEFloat.Spec.add` simplification helpers -/

private theorem b64_finite_not_nan {u : Ufp64} {e : Int} (hu : u.Valid) (he : u.exp = .finite e) :
    Bits.isNaN (f := Format.binary64) (ufp64ToDouble u) = false := by
  have hfin := (ufp64ToDouble_finite_isFinite hu he).1
  unfold Bits.isFinite at hfin; unfold Bits.isNaN
  cases h : decode (f := Format.binary64) (ufp64ToDouble u) <;> simp [h, Value.isFinite, Value.isNaN] at hfin ⊢

private theorem b64_negInf_not_nan {u : Ufp64} (hu : u.Valid) (he : u.exp = .negInf) :
    Bits.isNaN (f := Format.binary64) (ufp64ToDouble u) = false := by
  rw [ufp64ToDouble_negInf hu he, b64_zero_bits]
  cases u.m.msb <;> decide

private theorem b64_decode_zero (s : Bool) :
    decode (f := Format.binary64) (Spec.zero Format.binary64 s) = Value.finite s 0 0 := by
  rw [b64_zero_bits]; cases s <;> (rw [decode_eq_decodeFields]; decide)

private theorem b64_finite_decode_cases {u : Ufp64} {e : Int} (hu : u.Valid) (he : u.exp = .finite e) :
    ∃ s be mf, decode (f := Format.binary64) (ufp64ToDouble u) = Value.finite s be mf ∧
      (be ≠ 0 ∨ mf ≠ 0) := by
  obtain ⟨hfin, hnz, _⟩ := ufp64ToDouble_finite_isFinite hu he
  unfold Bits.isFinite at hfin; unfold Bits.isZero at hnz
  cases hdec : decode (f := Format.binary64) (ufp64ToDouble u) with
  | finite s be mf =>
    refine ⟨s, be, mf, rfl, ?_⟩
    rw [hdec] at hnz
    unfold Value.isZero Value.cls at hnz
    by_cases hbe : be = 0
    · by_cases hmf : mf = 0
      · simp [hbe, hmf] at hnz
      · exact Or.inr hmf
    · exact Or.inl hbe
  | inf _ => simp [hdec, Value.isFinite] at hfin
  | nan _ _ => simp [hdec, Value.isFinite] at hfin

private theorem spec_add_negInf_negInf {a b : Ufp64} (ha : a.Valid) (hb : b.Valid)
    (hea : a.exp = .negInf) (heb : b.exp = .negInf) :
    (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
      Spec.zero Format.binary64 (a.m.msb && b.m.msb) := by
  have ha0 := ufp64ToDouble_negInf ha hea
  have hb0 := ufp64ToDouble_negInf hb heb
  rw [ha0, hb0]
  unfold Spec.add Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  have hna : Bits.isNaN (f := Format.binary64) (Spec.zero Format.binary64 a.m.msb) = false := by
    rw [b64_zero_bits]; cases a.m.msb <;> decide
  have hnb : Bits.isNaN (f := Format.binary64) (Spec.zero Format.binary64 b.m.msb) = false := by
    rw [b64_zero_bits]; cases b.m.msb <;> decide
  rw [hna, hnb]; simp only [Bool.or_false, Bool.false_eq_true, ↓reduceIte]
  rw [b64_decode_zero, b64_decode_zero]
  dsimp only
  have hrat0 : ∀ s : Bool, (Value.finite s 0 0 : Value Format.binary64).rat = 0 := by
    intro s; unfold Value.rat Value.toRat? Value.sig; simp
  rw [hrat0, hrat0]
  have hfin := stdPolicy_finite_fst cudaPolicy_std (0 + 0)
    (Spec.sumZeroSign Format.binary64 .nearestEven (Value.finite a.m.msb 0 0) (Value.finite b.m.msb 0 0))
  change (cudaPolicy.finite Format.binary64 .nearestEven (0 + 0) _).1 = _
  rw [hfin]
  simp only [Rat.add_zero, ↓reduceIte]
  unfold Spec.sumZeroSign
  cases a.m.msb <;> cases b.m.msb <;> rfl

private theorem spec_add_finite_negInf {a b : Ufp64} {ea : Int} (ha : a.Valid) (hb : b.Valid)
    (hea : a.exp = .finite ea) (heb : b.exp = .negInf) :
    (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
      ufp64ToDouble a := by
  obtain ⟨sa, bea, mfa, hdeca, hne0⟩ := b64_finite_decode_cases ha hea
  have hb0 := ufp64ToDouble_negInf hb heb
  unfold Spec.add Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  rw [b64_finite_not_nan ha hea, b64_negInf_not_nan hb heb]
  simp only [Bool.or_false, Bool.false_eq_true, ↓reduceIte]
  rw [hb0, hdeca, b64_decode_zero]
  dsimp only
  have hrat0 : (Value.finite b.m.msb 0 0 : Value Format.binary64).rat = 0 := by
    unfold Value.rat Value.toRat? Value.sig; simp
  rw [hrat0, Rat.add_zero]
  have hrat_a : (Value.finite sa bea mfa : Value Format.binary64).rat =
      (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) := by
    rw [← hdeca]; exact ufp64ToDouble_rat ha hea
  have hnz_rat : (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) ≠ 0 := by
    intro hz
    have hpos : (0 : Rat) < (2 : Rat) ^ (ea - 60) := RoundInterval.zpow_pos' (by decide) _
    rcases Rat.mul_eq_zero.mp hz with hm0 | hp0
    · have : a.m.toInt = 0 := Rat.intCast_inj.mp hm0
      rw [Ufp64.Valid, hea] at ha; omega
    · exact Rat.ne_of_gt hpos hp0
  have hfin := stdPolicy_finite_fst cudaPolicy_std
    (Value.finite sa bea mfa : Value Format.binary64).rat
    (Spec.sumZeroSign Format.binary64 .nearestEven (Value.finite sa bea mfa) (Value.finite b.m.msb 0 0))
  change (cudaPolicy.finite Format.binary64 .nearestEven _ _).1 = _
  rw [hfin, hrat_a]
  simp only [hnz_rat, ↓reduceIte]
  have ha' : (⟨a.m, .finite ea⟩ : Ufp64).Valid := by cases a; simp_all
  have := roundBits_ufp64_exact ha'
  cases a; simp_all; rfl

private theorem spec_add_negInf_finite {a b : Ufp64} {eb : Int} (ha : a.Valid) (hb : b.Valid)
    (hea : a.exp = .negInf) (heb : b.exp = .finite eb) :
    (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
      ufp64ToDouble b := by
  obtain ⟨sb, beb, mfb, hdecb, _⟩ := b64_finite_decode_cases hb heb
  have ha0 := ufp64ToDouble_negInf ha hea
  unfold Spec.add Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  rw [b64_negInf_not_nan ha hea, b64_finite_not_nan hb heb]
  simp only [Bool.or_false, Bool.false_eq_true, ↓reduceIte]
  rw [ha0, hdecb, b64_decode_zero]
  dsimp only
  have hrat0 : (Value.finite a.m.msb 0 0 : Value Format.binary64).rat = 0 := by
    unfold Value.rat Value.toRat? Value.sig; simp
  rw [hrat0, Rat.zero_add]
  have hrat_b : (Value.finite sb beb mfb : Value Format.binary64).rat =
      (b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60) := by
    rw [← hdecb]; exact ufp64ToDouble_rat hb heb
  have hnz_rat : (b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60) ≠ 0 := by
    intro hz
    have hpos : (0 : Rat) < (2 : Rat) ^ (eb - 60) := RoundInterval.zpow_pos' (by decide) _
    rcases Rat.mul_eq_zero.mp hz with hm0 | hp0
    · have : b.m.toInt = 0 := Rat.intCast_inj.mp hm0
      rw [Ufp64.Valid, heb] at hb; omega
    · exact Rat.ne_of_gt hpos hp0
  have hfin := stdPolicy_finite_fst cudaPolicy_std
    (Value.finite sb beb mfb : Value Format.binary64).rat
    (Spec.sumZeroSign Format.binary64 .nearestEven (Value.finite a.m.msb 0 0) (Value.finite sb beb mfb))
  change (cudaPolicy.finite Format.binary64 .nearestEven _ _).1 = _
  rw [hfin, hrat_b]
  simp only [hnz_rat, ↓reduceIte]
  have hb' : (⟨b.m, .finite eb⟩ : Ufp64).Valid := by cases b; simp_all
  have := roundBits_ufp64_exact hb'
  cases b; simp_all; rfl

private theorem spec_add_finite_finite {a b : Ufp64} {ea eb : Int} (ha : a.Valid) (hb : b.Valid)
    (hea : a.exp = .finite ea) (heb : b.exp = .finite eb) :
    let q : Rat := (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) + (b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60)
    (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
      if q = 0 then Spec.zero Format.binary64 false
      else (IEEEFloat.roundBits Format.binary64 .nearestEven q).1 := by
  intro q
  obtain ⟨sa, bea, mfa, hdeca, hne_a⟩ := b64_finite_decode_cases ha hea
  obtain ⟨sb, beb, mfb, hdecb, hne_b⟩ := b64_finite_decode_cases hb heb
  unfold Spec.add Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules]
  rw [b64_finite_not_nan ha hea, b64_finite_not_nan hb heb]
  simp only [Bool.or_false, Bool.false_eq_true, ↓reduceIte]
  rw [hdeca, hdecb]
  dsimp only
  have hrat_a : (Value.finite sa bea mfa : Value Format.binary64).rat =
      (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) := by
    rw [← hdeca]; exact ufp64ToDouble_rat ha hea
  have hrat_b : (Value.finite sb beb mfb : Value Format.binary64).rat =
      (b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60) := by
    rw [← hdecb]; exact ufp64ToDouble_rat hb heb
  have hsum_q : (Value.finite sa bea mfa : Value Format.binary64).rat +
      (Value.finite sb beb mfb : Value Format.binary64).rat = q := by
    rw [hrat_a, hrat_b]
  have hzs : Spec.sumZeroSign Format.binary64 .nearestEven
      (Value.finite sa bea mfa) (Value.finite sb beb mfb) = false := by
    unfold Spec.sumZeroSign
    have hna : (Value.finite sa bea mfa : Value Format.binary64).isZero = false := by
      unfold Value.isZero Value.cls
      rcases hne_a with h1 | h2
      · simp [h1]
      · by_cases h1 : bea = 0 <;> simp [h1, h2]
    simp [hna]
  have hfin := stdPolicy_finite_fst cudaPolicy_std q false
  change (cudaPolicy.finite Format.binary64 .nearestEven _ _).1 = _
  rw [hsum_q, hzs, hfin]

/-! ## Fast-path arithmetic lemmas for `ptx_ufp64_add` -/

private theorem bv64_shr_ge64 (m : BitVec 64) (sh : Nat) (hsh : 64 ≤ sh) :
    m.sshiftRight sh = if m.msb then 0xFFFFFFFFFFFFFFFF#64 else 0#64 := by
  apply BitVec.eq_of_toInt_eq
  rw [BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow]
  have hge64 : (2 ^ 64 : Int) ≤ ((2 ^ sh : Nat) : Int) := by
    have : 2 ^ 64 ≤ 2 ^ sh := Nat.pow_le_pow_right (by decide) hsh
    omega
  have ⟨hlo, hhi⟩ := bv64_toInt_bounds m
  have hmsb := BitVec.msb_eq_toInt (x := m)
  by_cases hneg : m.toInt < 0
  · simp only [hmsb, hneg, decide_true, ↓reduceIte]
    have h_m1 : (0xFFFFFFFFFFFFFFFF#64).toInt = -1 := by decide
    rw [h_m1]
    have hdm := Int.mul_ediv_add_emod m.toInt ((2 ^ sh : Nat) : Int)
    have hnn := Int.emod_nonneg m.toInt (by omega : ((2 ^ sh : Nat) : Int) ≠ 0)
    have hlt := Int.emod_lt_of_pos m.toInt (by omega : (0 : Int) < ((2 ^ sh : Nat) : Int))
    by_cases hgt : m.toInt / ((2 ^ sh : Nat) : Int) ≥ 0
    · have := Int.mul_nonneg (by omega : (0 : Int) ≤ ((2 ^ sh : Nat) : Int)) hgt
      omega
    · by_cases hlt2 : m.toInt / ((2 ^ sh : Nat) : Int) ≤ -2
      · have := Int.mul_le_mul_of_nonneg_left hlt2 (by omega : (0 : Int) ≤ ((2 ^ sh : Nat) : Int))
        omega
      · omega
  · simp only [hmsb, hneg, decide_false, Bool.false_eq_true, ↓reduceIte]
    change m.toInt / ((2 ^ sh : Nat) : Int) = 0
    exact Int.ediv_eq_zero_of_lt (by omega) (by omega)

private theorem bv64_shr_7f800000 (m : BitVec 64) :
    ptxShrS64' m 0x7F800000#32 = if m.msb then 0xFFFFFFFFFFFFFFFF#64 else 0#64 :=
  bv64_shr_ge64 m (0x7F800000#32).toNat (by decide)

private theorem bv32_ne0_nem1_ult1 (x : BitVec 32)
    (h0 : x ≠ 0#32) (hm1 : x ≠ -1#32) :
    ptxSetpGtU32 (x + 1#32) 1#32 = true := by
  unfold ptxSetpGtU32
  have hlt := x.isLt
  have h0' : x.toNat ≠ 0 := fun h => h0 (BitVec.eq_of_toNat_eq h)
  have hm1' : x.toNat ≠ 2 ^ 32 - 1 := fun h => hm1 (BitVec.eq_of_toNat_eq (by rw [h]; decide))
  have hadd : (x + 1#32).toNat = x.toNat + 1 := by
    rw [BitVec.toNat_add, show (1#32).toNat = 1 from rfl]; omega
  rw [hadd, show (1#32).toNat = 1 from rfl]
  exact decide_eq_true (by omega)

private theorem rat_mul_two_eq {a b p : Rat} (h : a * 2 = b) : a * (p * 2) = b * p := by grind
private theorem rat_eq_mul_two {a b p : Rat} (h : a = b * 2) : a * p = b * (p * 2) := by grind
private theorem rat_div_1024_mul_256 {m s p : Rat} (h : m * 4 = s) :
    m * p = s / 1024 * (p * 256) := by grind
private theorem rat_div_1024_eq_zero {x : Rat} (h : x / 1024 = 0) : x = 0 := by grind
private theorem rat_add_lt_of_le_of_lt {x y z w : Rat} (h1 : x + y ≤ z) (h2 : w < y) :
    x + w < z := by grind
private theorem rat_add_pos_nonneg_ne0 {x y : Rat} (hx : 0 < x) (hy : 0 ≤ y) : x + y ≠ 0 := by grind
private theorem rat_add_pos_nonneg_gt0 {x y : Rat} (hx : 0 < x) (hy : 0 ≤ y) : 0 < x + y := by grind
private theorem rat_lt_of_lt_of_le {x y z : Rat} (h1 : x < y) (h2 : y ≤ z) : x < z := by grind
private theorem rat_scaled_ident {b a r d s p : Rat} (hd : d ≠ 0) (hs : s ≠ 0) (hp : p ≠ 0) :
    (b * p + (a * d + r) * (p / d)) / (p * (1024 / s)) =
      ((b + a) * s + r * s / d) / 1024 := by grind
private theorem rat_neg_cancel1 {x p : Rat} : x * p + (-x) * p = 0 := by grind
private theorem rat_neg_cancel2 {x p : Rat} : x * (p * 2) + (-x * 2) * p = 0 := by grind

/-- Adding `0` or `-1` (from `negInf` right-shift) to a valid finite mantissa `m` ALWAYS
takes the fast path (`hi ∉ {0, -1}`, `tie = false`) and preserves the exact value of `⟨m, .finite e⟩`. -/
private theorem add_finite_plus_zero_step (m : BitVec 64) (e : Int) (aligned : BitVec 64)
    (sum shifted mRaw : BitVec 64) (hi kbv : BitVec 32)
    (hsum_def : sum = m + aligned)
    (hhi_def : hi = ptxCvtU32U64 (ptxShrU64 sum 0x20#32))
    (hkbv_def : kbv = ptxBfindShiftamtS32 hi)
    (hsh_def : shifted = ptxShl64 sum (kbv + 0xFFFFFFFF#32))
    (hmRaw_def : mRaw = (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64)
    (hm_lo : 2 ^ 60 ≤ m.toInt.natAbs) (hm_hi : m.toInt.natAbs ≤ 2 ^ 61)
    (hm_low : (m &&& 0xFF#64) = 0#64)
    (he_lo : -1021 ≤ e) (he_hi : e ≤ 1021)
    (hal : aligned = 0#64 ∨ aligned = 0xFFFFFFFFFFFFFFFF#64) :
    ptxSetpGtU32 (hi + 1#32) 1#32 = true ∧
    (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) = false ∧
    1 ≤ kbv.toNat ∧ kbv.toNat ≤ 31 ∧
    (⟨mRaw, .finite (e + 3 - (kbv.toNat : Int))⟩ : Ufp64).Valid ∧
    (mRaw.toInt : Rat) * (2 : Rat) ^ ((e + 3 - (kbv.toNat : Int)) - 60) =
      (m.toInt : Rat) * (2 : Rat) ^ (e - 60) := by
  let k := kbv.toNat
  let eOut := e + 3 - (k : Int)
  have hm_dvd : 256 ∣ m.toInt.natAbs := (ufp64_low8_zero_iff m).mp hm_low
  have hm_mod : m.toInt % 256 = 0 := by omega
  have hal_int : aligned.toInt = 0 ∨ aligned.toInt = -1 := by
    rcases hal with rfl | rfl
    · left; rfl
    · right; decide
  have hsum_int : sum.toInt = m.toInt + aligned.toInt := by
    rw [hsum_def, BitVec.toInt_add, Int.bmod_eq_of_le (by omega) (by omega)]
  have hhi_eq : hi = hi32 sum := by rw [hhi_def]; exact bv64_hi_eq sum
  have hsum_decomp : sum.toInt = hi.toInt * 2 ^ 32 + (lo32 sum).toNat := by
    rw [hhi_eq]; have := makeI64_toInt (lo32 sum) (hi32 sum); rwa [makeI64_split] at this
  have hlo_lt : (lo32 sum).toNat < 2 ^ 32 := (lo32 sum).isLt
  have hhi_ne0 : hi ≠ 0#32 := by
    intro h; have : hi.toInt = 0 := by rw [h]; rfl
    omega
  have hhi_nem1 : hi ≠ -1#32 := by
    intro h; have : hi.toInt = -1 := by rw [h]; decide
    omega
  have hgt : ptxSetpGtU32 (hi + 1#32) 1#32 = true :=
    bv32_ne0_nem1_ult1 hi hhi_ne0 hhi_nem1
  obtain ⟨hk1, hk31, _, hs_bv, hpos_sum, hneg_sum, hsum_nz⟩ :=
    bv_hi_bfind_bounds sum hi kbv hhi_eq hkbv_def hhi_ne0 hhi_nem1
  change 1 ≤ k at hk1
  change k ≤ 31 at hk31
  change sum.toInt > 0 → (2 ^ (63 - k) : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ (64 - k) : Int) at hpos_sum
  change sum.toInt < 0 → -(2 ^ (64 - k) : Int) ≤ sum.toInt ∧ sum.toInt < -(2 ^ (63 - k) : Int) at hneg_sum
  have hsh_eq : shifted = sum <<< (k - 1) := by
    rw [hsh_def]; unfold ptxShl64
    rw [hs_bv, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
  obtain ⟨hsh_int, hsh_bnds, _, _⟩ :=
    bv_hi_bfind_shift sum hi k hhi_eq hk1 hk31 hpos_sum hneg_sum hsum_nz
  rw [← hsh_eq] at hsh_int hsh_bnds
  -- Determine k ∈ {2, 3, 4}:
  have hk_range : k = 2 ∨ k = 3 ∨ k = 4 := by
    by_cases hp : sum.toInt > 0
    · obtain ⟨h1, h2⟩ := hpos_sum hp
      have hge : (2 ^ 60 : Int) - 1 ≤ sum.toInt := by omega
      have hle : sum.toInt ≤ 2 ^ 61 := by omega
      -- 2^(63-k) ≤ 2^61 ⇒ 63-k ≤ 61 ⇒ k ≥ 2; 2^60 - 1 < 2^(64-k) ⇒ 64-k ≥ 60 ⇒ k ≤ 4
      have hk_ge2 : 2 ≤ k := by
        by_cases hlt : k < 2
        · have hk_eq : k = 1 := by omega
          rw [hk_eq] at h1; omega
        · omega
      have hk_le4 : k ≤ 4 := by
        by_cases hgt4 : 5 ≤ k
        · have hpow : (2 ^ (64 - k) : Int) ≤ 2 ^ 59 := by
            have : 2 ^ (64 - k) ≤ 2 ^ 59 := Nat.pow_le_pow_right (by decide) (by omega)
            have hc : ((2 ^ (64 - k) : Nat) : Int) = (2 ^ (64 - k) : Int) := by rw [Int.natCast_pow]; rfl
            omega
          omega
        · omega
      omega
    · obtain ⟨h1, h2⟩ := hneg_sum (by omega)
      have hge : -(2 ^ 61 : Int) - 1 ≤ sum.toInt := by omega
      have hle : sum.toInt ≤ -(2 ^ 60 : Int) := by omega
      have hk_ge2 : 2 ≤ k := by
        by_cases hlt : k < 2
        · have hk_eq : k = 1 := by omega
          rw [hk_eq] at h2; omega
        · omega
      have hk_le4 : k ≤ 4 := by
        by_cases hgt4 : 5 ≤ k
        · have hpow : (2 ^ (64 - k) : Int) ≤ 2 ^ 59 := by
            have : 2 ^ (64 - k) ≤ 2 ^ 59 := Nat.pow_le_pow_right (by decide) (by omega)
            have hc : ((2 ^ (64 - k) : Nat) : Int) = (2 ^ (64 - k) : Int) := by rw [Int.natCast_pow]; rfl
            omega
          omega
        · omega
      omega
  obtain ⟨hmRaw, hlowRaw, hloRaw, hhiRaw, _, _⟩ := bv_mRaw_spec shifted hsh_bnds
  rw [← hmRaw_def] at hmRaw hlowRaw hloRaw hhiRaw
  change mRaw.toInt = ((shifted.toInt + 512) / 1024) * 256 at hmRaw
  -- Exact tie=false AND exact value preservation for each k ∈ {2, 3, 4}:
  have htie_and_val : (shifted.toInt + 512) % 1024 ≠ 0 ∧
      (mRaw.toInt : Rat) * (2 : Rat) ^ (eOut - 60) = (m.toInt : Rat) * (2 : Rat) ^ (e - 60) := by
    rcases hk_range with hk2 | hk3 | hk4
    · -- k = 2, s = 1, eOut = e + 1: only |m| = 2^61
      rw [hk2] at hsh_int
      have hsh2 : shifted.toInt = sum.toInt * 2 := by simpa using hsh_int
      have hm_eq : m.toInt = 2 ^ 61 ∨ m.toInt = -(2 ^ 61 : Int) := by
        by_cases hp : sum.toInt > 0
        · obtain ⟨h1, _⟩ := hpos_sum hp; rw [hk2] at h1; omega
        · obtain ⟨_, h2⟩ := hneg_sum (by omega); rw [hk2] at h2; omega
      have hmRaw_val : mRaw.toInt * 2 = m.toInt := by omega
      have he_eq : eOut - 60 = (e - 60) + (1 : Int) := by dsimp [eOut]; omega
      refine ⟨by omega, ?_⟩
      rw [he_eq, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
          show (2 : Rat) ^ (1 : Int) = 2 from rfl]
      have hcast : (mRaw.toInt : Rat) * 2 = (m.toInt : Rat) := by
        have := congrArg (Int.cast (R := Rat)) hmRaw_val
        simpa [Rat.intCast_mul] using this
      exact rat_mul_two_eq hcast
    · -- k = 3, s = 2, eOut = e: shifted = sum * 4, mRaw = m!
      rw [hk3] at hsh_int
      have hsh4 : shifted.toInt = sum.toInt * 4 := by simpa using hsh_int
      have hmRaw_eq : mRaw.toInt = m.toInt := by omega
      have he_eq : eOut - 60 = e - 60 := by dsimp [eOut]; omega
      refine ⟨by omega, ?_⟩
      rw [hmRaw_eq, he_eq]
    · -- k = 4, s = 3, eOut = e - 1: only m = +2^60, aligned = -1!
      rw [hk4] at hsh_int
      have hsh8 : shifted.toInt = sum.toInt * 8 := by simpa using hsh_int
      have hm_eq : (m.toInt = 2 ^ 60 ∧ aligned.toInt = -1) ∨
          (m.toInt = -(2 ^ 60 : Int) ∧ aligned.toInt = 0) := by
        by_cases hp : sum.toInt > 0
        · left; obtain ⟨_, h2⟩ := hpos_sum hp; rw [hk4] at h2; omega
        · right; obtain ⟨h1, _⟩ := hneg_sum (by omega); rw [hk4] at h1; omega
      have hmRaw_val : mRaw.toInt = m.toInt * 2 := by
        rcases hm_eq with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
      have he_eq : e - 60 = (eOut - 60) + (1 : Int) := by dsimp [eOut]; omega
      refine ⟨by omega, ?_⟩
      rw [he_eq, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
          show (2 : Rat) ^ (1 : Int) = 2 from rfl]
      have hcast : (mRaw.toInt : Rat) = (m.toInt : Rat) * 2 := by
        have := congrArg (Int.cast (R := Rat)) hmRaw_val
        simpa [Rat.intCast_mul] using this
      exact rat_eq_mul_two hcast
  have htie_false : (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) = false := by
    rw [bv_tie_iff shifted hsh_bnds]; simp [htie_and_val.1]
  have hvalid_out : (⟨mRaw, .finite eOut⟩ : Ufp64).Valid := by
    have he_bnds : -1022 ≤ eOut ∧ eOut ≤ 1022 := by dsimp [eOut]; omega
    exact ⟨hloRaw, hhiRaw, hlowRaw, by omega, by omega, fun h => by omega, fun h => by omega⟩
  exact ⟨hgt, htie_false, hk1, hk31, hvalid_out, htie_and_val.2⟩

/-- Core fast-path correctness for `finite + finite` when `|max ea eb| < 1022` and `hi ∉ {0, -1}`. -/
private theorem add_finite_finite_core (bigM smallM : BitVec 64) (eBig eSmall : Int)
    (aligned sum shifted mRaw mRne : BitVec 64) (hi kbv : BitVec 32)
    (hal_def : aligned = smallM.sshiftRight (eBig - eSmall).toNat)
    (hsum_def : sum = bigM + aligned)
    (hhi_def : hi = ptxCvtU32U64 (ptxShrU64 sum 0x20#32))
    (hkbv_def : kbv = ptxBfindShiftamtS32 hi)
    (hsh_def : shifted = ptxShl64 sum (kbv + 0xFFFFFFFF#32))
    (hmRaw_def : mRaw = (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64)
    (hmRne_def : mRne = mRaw &&& 0xFFFFFFFFFFFFFEFF#64)
    (hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs) (hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61)
    (hbig_low : (bigM &&& 0xFF#64) = 0#64)
    (hsm_lo : 2 ^ 60 ≤ smallM.toInt.natAbs) (hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61)
    (hsm_low : (smallM &&& 0xFF#64) = 0#64)
    (hsm_sub : eSmall < -1022 → (2 ^ (-1014 - eSmall).toNat : Nat) ∣ smallM.toInt.natAbs)
    (he_lo : -1021 ≤ eBig) (he_hi : eBig ≤ 1021)
    (hle : eSmall ≤ eBig) (hsm_eb : -1075 ≤ eSmall)
    (hgt : ptxSetpGtU32 (hi + 1#32) 1#32 = true) :
    let d := (eBig - eSmall).toNat
    let k := kbv.toNat
    let tie := (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65)
    let eOut := eBig + 3 - (k : Int)
    let sticky := !((aligned <<< d) == smallM)
    let mOut := if tie && (decide (8 ≤ d) && sticky) then mRaw
                else if tie then mRne else mRaw
    let qExact : Rat :=
      (bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) + (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60)
    1 ≤ k ∧ k ≤ 31 ∧
    qExact ≠ 0 ∧
    (⟨mOut, .finite eOut⟩ : Ufp64).Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven qExact).1 =
      ufp64ToDouble ⟨mOut, .finite eOut⟩ := by
  intro d k tie eOut sticky mOut qExact
  have hbig_dvd : 256 ∣ bigM.toInt.natAbs := (ufp64_low8_zero_iff bigM).mp hbig_low
  have hsm_dvd : 256 ∣ smallM.toInt.natAbs := (ufp64_low8_zero_iff smallM).mp hsm_low
  obtain ⟨hal_div, hsm_decomp, hrem_nn, hrem_lt, hal_lo, hal_hi, hal_d8, hsticky_eq⟩ :=
    bv_aligned_spec smallM d (by omega) (by omega) (by omega)
  let rem : Int := smallM.toInt % (2 ^ d : Int)
  rw [← hal_def] at hal_div hsm_decomp hal_lo hal_hi hal_d8 hsticky_eq
  change aligned.toInt = smallM.toInt / (2 ^ d : Int) at hal_div
  change smallM.toInt = aligned.toInt * (2 ^ d : Int) + rem at hsm_decomp
  change 0 ≤ rem at hrem_nn
  change rem < (2 ^ d : Int) at hrem_lt
  change ((aligned <<< d) == smallM) = decide (rem = 0) at hsticky_eq
  have hsum_int : sum.toInt = bigM.toInt + aligned.toInt := by
    rw [hsum_def, BitVec.toInt_add, Int.bmod_eq_of_le (by omega) (by omega)]
  have hhi_eq : hi = hi32 sum := by rw [hhi_def]; exact bv64_hi_eq sum
  have hhi_ne := bv32_ult1_add1 hi hgt
  obtain ⟨hk1, hk31, _, hs_bv, hpos_sum, hneg_sum, hsum_nz⟩ :=
    bv_hi_bfind_bounds sum hi kbv hhi_eq hkbv_def hhi_ne.1 hhi_ne.2
  change 1 ≤ k at hk1
  change k ≤ 31 at hk31
  change sum.toInt > 0 → (2 ^ (63 - k) : Int) ≤ sum.toInt ∧ sum.toInt < (2 ^ (64 - k) : Int) at hpos_sum
  change sum.toInt < 0 → -(2 ^ (64 - k) : Int) ≤ sum.toInt ∧ sum.toInt < -(2 ^ (63 - k) : Int) at hneg_sum
  let s := k - 1
  have hsh_eq : shifted = sum <<< s := by
    rw [hsh_def]; unfold ptxShl64
    rw [hs_bv, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
  obtain ⟨hsh_int, hsh_bnds, _, _⟩ :=
    bv_hi_bfind_shift sum hi k hhi_eq hk1 hk31 hpos_sum hneg_sum hsum_nz
  rw [← hsh_eq] at hsh_int hsh_bnds
  have htie_eq : tie = decide ((shifted.toInt + 512) % 1024 = 0) := bv_tie_iff shifted hsh_bnds
  -- Exact scaled rational relation: qExact / 2^(eOut - 52) = (shifted.toInt + frac) / 1024
  let frac : Rat := (rem : Rat) * (2 : Rat) ^ s / (2 : Rat) ^ d
  have hpow_d_pos : (0 : Rat) < (2 : Rat) ^ d := by
    rw [show (2 : Rat) ^ d = (2 : Rat) ^ (d : Int) from rfl]
    exact RoundInterval.zpow_pos' (by decide) _
  have hpow_s_pos : (0 : Rat) < (2 : Rat) ^ s := by
    rw [show (2 : Rat) ^ s = (2 : Rat) ^ (s : Int) from rfl]
    exact RoundInterval.zpow_pos' (by decide) _
  have hfrac_nn : 0 ≤ frac := by
    dsimp [frac]
    have hr_nn : (0 : Rat) ≤ (rem : Rat) := rat_intCast_le hrem_nn
    have hmul_nn : (0 : Rat) ≤ (rem : Rat) * (2 : Rat) ^ s :=
      Rat.mul_nonneg hr_nn (Rat.le_of_lt hpow_s_pos)
    rw [Rat.div_def]
    exact Rat.mul_nonneg hmul_nn (Rat.le_of_lt (Rat.inv_pos.mpr hpow_d_pos))
  have hfrac_lt : frac < (2 : Rat) ^ s := by
    dsimp [frac]
    rw [Rat.div_lt_iff hpow_d_pos]
    have hr_lt : (rem : Rat) < (2 : Rat) ^ d := by
      have h1 : (rem : Rat) < ((2 ^ d : Int) : Rat) := rat_intCast_lt hrem_lt
      rwa [show ((2 ^ d : Int) : Rat) = (2 : Rat) ^ d from by
        rw [show (2 ^ d : Int) = ((2 ^ d : Nat) : Int) from by rw [Int.natCast_pow]; rfl,
            Rat.intCast_natCast, Rat.natCast_pow]; rfl] at h1
    have := Rat.mul_lt_mul_of_pos_right hr_lt hpow_s_pos
    rwa [Rat.mul_comm ((2 : Rat) ^ d) ((2 : Rat) ^ s)] at this
  have hq_scaled : qExact / (2 : Rat) ^ (eOut - 52) = ((shifted.toInt : Rat) + frac) / 1024 := by
    have he_sm : eSmall - 60 = (eBig - 60) - (d : Int) := by dsimp [d]; omega
    have h2eb_ne : (2 : Rat) ^ (eBig - 60) ≠ 0 :=
      Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide) _)
    have h2d_ne : (2 : Rat) ^ d ≠ 0 := Rat.ne_of_gt hpow_d_pos
    have h2s_ne : (2 : Rat) ^ s ≠ 0 := Rat.ne_of_gt hpow_s_pos
    have h2eout_eq : (2 : Rat) ^ (eOut - 52) =
        (2 : Rat) ^ (eBig - 60) * ((1024 : Rat) / (2 : Rat) ^ s) := by
      have h1 : eOut - 52 = (eBig - 60) + (10 - (s : Int)) := by dsimp [eOut, s]; omega
      rw [h1, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
          RoundInterval.zpow_sub' (by decide : (0 : Rat) < 2) (a := 10) (b := (s : Int))]
      have h210 : (2 : Rat) ^ (10 : Int) = 1024 := by decide
      rw [h210]; rfl
    have hsm_cast : (smallM.toInt : Rat) = (aligned.toInt : Rat) * (2 : Rat) ^ d + (rem : Rat) := by
      have hcast := congrArg (Int.cast (R := Rat)) hsm_decomp
      simp only [Rat.intCast_add, Rat.intCast_mul] at hcast
      have h2dc : ((2 ^ d : Int) : Rat) = (2 : Rat) ^ d := by
        rw [show (2 ^ d : Int) = ((2 ^ d : Nat) : Int) from by rw [Int.natCast_pow]; rfl,
            Rat.intCast_natCast, Rat.natCast_pow]; rfl
      rwa [h2dc] at hcast
    have hsh_rat : (shifted.toInt : Rat) = ((bigM.toInt : Rat) + (aligned.toInt : Rat)) * (2 : Rat) ^ s := by
      have hcast := congrArg (Int.cast (R := Rat)) hsh_int
      simp only [Rat.intCast_mul] at hcast
      have h2sc : ((2 ^ s : Int) : Rat) = (2 : Rat) ^ s := by
        rw [show (2 ^ s : Int) = ((2 ^ s : Nat) : Int) from by rw [Int.natCast_pow]; rfl,
            Rat.intCast_natCast, Rat.natCast_pow]; rfl
      have hsc := congrArg (Int.cast (R := Rat)) hsum_int
      simp only [Rat.intCast_add] at hsc
      rw [h2sc, hsc] at hcast; exact hcast
    dsimp [qExact, frac]
    rw [he_sm, RoundInterval.zpow_sub' (by decide : (0 : Rat) < 2) (a := eBig - 60) (b := (d : Int)),
        h2eout_eq, hsm_cast, hsh_rat]
    have hpow_d_eq : (2 : Rat) ^ (d : Int) = (2 : Rat) ^ d := rfl
    rw [hpow_d_eq]
    exact rat_scaled_ident h2d_ne h2s_ne h2eb_ne
  -- Split into d < 8 (exact rem = 0, frac = 0) vs d ≥ 8 (k ∈ [2..4], s ≤ 3, normal eOut ∈ [-1022..1022]):
  by_cases hd8 : d < 8
  · -- Case A: d < 8 ⇒ 2^d ∣ 256 ∣ smallM ⇒ rem = 0, frac = 0!
    have hrem0 : rem = 0 := by
      have hpow_dvd : 2 ^ d ∣ 256 := by
        have : 2 ^ d ∣ 2 ^ 8 := Nat.pow_dvd_pow 2 (by omega)
        exact this
      have hsm_dvd_d : 2 ^ d ∣ smallM.toInt.natAbs := Nat.dvd_trans hpow_dvd hsm_dvd
      have hcast_d : ((2 ^ d : Nat) : Int) = (2 ^ d : Int) := by rw [Int.natCast_pow]; rfl
      have hdiv_int : (2 ^ d : Int) ∣ smallM.toInt := by
        rw [← hcast_d]; exact Int.ofNat_dvd_left.mpr hsm_dvd_d
      exact Int.emod_eq_zero_of_dvd hdiv_int
    have hfrac0 : frac = 0 := by
      dsimp [frac]; rw [hrem0]
      change (0 : Rat) * (2 : Rat) ^ s / (2 : Rat) ^ d = 0
      rw [Rat.zero_mul, Rat.div_def, Rat.zero_mul]
    have hq_scaled0 : qExact / (2 : Rat) ^ (eOut - 52) = (shifted.toInt : Rat) / 1024 := by
      rw [hq_scaled, hfrac0, Rat.add_zero]
    have hq_nz : qExact ≠ 0 := by
      intro hz; rw [hz, Rat.div_def, Rat.zero_mul] at hq_scaled0
      have hsh0 : (shifted.toInt : Rat) = 0 := rat_div_1024_eq_zero hq_scaled0.symm
      have : shifted.toInt = 0 := Rat.intCast_inj.mp hsh0
      rcases hsh_bnds with ⟨_, _⟩ | ⟨_, _⟩ <;> omega
    have hmOut_eq : mOut = if tie then mRne else mRaw := by
      dsimp [mOut]; have : decide (8 ≤ d) = false := by simp; omega
      simp [this]
    rw [hmOut_eq]
    -- Subcase A1: eOut = 1023 (only eBig = 1021, k = 1, sum = +2^62)
    by_cases he_hi_ok : eOut ≤ 1022
    · -- Subcase A2: eOut < -1022 (subnormal: k ≥ 5 ⇒ d ≤ 2 ⇒ 1024 ∣ shifted, exact!)
      by_cases he_lo_ok : -1022 ≤ eOut
      · -- Normal case: -1022 ≤ eOut ≤ 1022
        by_cases htie_p : (shifted.toInt + 512) % 1024 = 0
        · have htie_t : tie = true := by rw [htie_eq]; simp [htie_p]
          rw [htie_t]; simp only [↓reduceIte]
          obtain ⟨hv, hrb⟩ := add_round_normal_mRne_tie shifted eOut qExact hsh_bnds
            he_lo_ok he_hi_ok hq_scaled0 htie_p
          rw [← hmRaw_def, ← hmRne_def] at hv hrb
          exact ⟨hk1, hk31, hq_nz, hv, hrb⟩
        · have htie_f : tie = false := by rw [htie_eq]; simp [htie_p]
          rw [htie_f]; simp only [Bool.false_eq_true, ↓reduceIte]
          have hr_pos : 0 < (shifted.toInt + 512) % 1024 := by
            have := Int.emod_nonneg (shifted.toInt + 512) (by decide : (1024 : Int) ≠ 0)
            omega
          have hr_lt : (shifted.toInt + 512) % 1024 < 1024 :=
            Int.emod_lt_of_pos _ (by decide)
          obtain ⟨hv, hrb⟩ := add_round_normal_mRaw shifted eOut 0 qExact hsh_bnds
            he_lo_ok he_hi_ok Rat.le_refl (by rw [Rat.add_zero]; exact hq_scaled0)
            (by rw [Rat.add_zero]; exact rat_intCast_lt hr_pos)
            (by rw [Rat.add_zero]; exact rat_intCast_lt hr_lt)
            (fun hneg => by
              rw [Rat.add_zero]
              have hlt : shifted.toInt < -(2 ^ 62 : Int) := by
                rcases hsh_bnds with ⟨_, h2⟩ | ⟨h1, _⟩ <;> omega
              have h1 := rat_intCast_lt hlt
              rw [Rat.intCast_neg] at h1
              rwa [show ((2 ^ 62 : Int) : Rat) = (2 ^ 62 : Rat) from by
                rw [show (2 ^ 62 : Int) = ((2 ^ 62 : Nat) : Int) from rfl,
                    Rat.intCast_natCast, Rat.natCast_pow]; rfl] at h1)
          rw [← hmRaw_def] at hv hrb
          exact ⟨hk1, hk31, hq_nz, hv, hrb⟩
      · -- Subnormal exact case: eOut < -1022 ⇒ k ≥ 5 ⇒ d ≤ 2 ⇒ 1024 ∣ shifted!
        have hk5 : 5 ≤ k := by dsimp [eOut] at he_lo_ok; omega
        have hsum_abs_le : sum.toInt.natAbs ≤ 2 ^ 59 := by
          have hpow59 : (2 ^ (64 - k) : Int) ≤ 2 ^ 59 := by
            have : 2 ^ (64 - k) ≤ 2 ^ 59 := Nat.pow_le_pow_right (by decide) (by omega)
            have hc : ((2 ^ (64 - k) : Nat) : Int) = (2 ^ (64 - k) : Int) := by rw [Int.natCast_pow]; rfl
            omega
          by_cases hp : sum.toInt > 0
          · obtain ⟨_, h2⟩ := hpos_sum hp; omega
          · obtain ⟨h1, _⟩ := hneg_sum (by omega); omega
        have hd_le2 : d ≤ 2 := by
          by_cases hd3 : 3 ≤ d
          · have hpow8 : (8 : Int) ≤ (2 ^ d : Int) := by
              have : 2 ^ 3 ≤ 2 ^ d := Nat.pow_le_pow_right (by decide) hd3
              have hc : ((2 ^ d : Nat) : Int) = (2 ^ d : Int) := by rw [Int.natCast_pow]; rfl
              omega
            have hal_b : -(2 ^ 58 : Int) ≤ aligned.toInt ∧ aligned.toInt ≤ 2 ^ 58 := by
              constructor
              · by_cases hok : -(2 ^ 58 : Int) ≤ aligned.toInt
                · exact hok
                · have h1 := Int.mul_le_mul_of_nonneg_right (by omega : aligned.toInt ≤ -(2 ^ 58 : Int) - 1)
                    (by omega : (0 : Int) ≤ (2 ^ d : Int))
                  have h2 := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 58 : Int) ≤ 0) hpow8
                  rw [Int.sub_mul, Int.one_mul] at h1; omega
              · by_cases hok : aligned.toInt ≤ 2 ^ 58
                · exact hok
                · have h1 := Int.mul_le_mul_of_nonneg_right (by omega : (2 ^ 58 : Int) + 1 ≤ aligned.toInt)
                    (by omega : (0 : Int) ≤ (2 ^ d : Int))
                  have h2 := Int.mul_le_mul_of_nonneg_left hpow8 (by omega : (0 : Int) ≤ (2 ^ 58 : Int))
                  rw [Int.add_mul, Int.one_mul] at h1; omega
            omega
          · omega
        have h64_sum : (64 : Int) ∣ sum.toInt := by
          have hb64 : (64 : Int) ∣ bigM.toInt :=
            Int.dvd_trans (by decide : (64 : Int) ∣ (256 : Int)) (Int.ofNat_dvd_left.mpr hbig_dvd)
          have ha64 : (64 : Int) ∣ aligned.toInt := by
            obtain ⟨c, hc⟩ := Int.ofNat_dvd_left.mpr hsm_dvd
            have hc' : smallM.toInt = 256 * c := hc
            have hd_cases : d = 0 ∨ d = 1 ∨ d = 2 := by omega
            rcases hd_cases with h0 | h1 | h2
            · rw [h0, show (2 ^ 0 : Int) = 1 from rfl, hrem0, hc'] at hsm_decomp
              exact ⟨4 * c, by omega⟩
            · rw [h1, show (2 ^ 1 : Int) = 2 from rfl, hrem0, hc'] at hsm_decomp
              exact ⟨2 * c, by omega⟩
            · rw [h2, show (2 ^ 2 : Int) = 4 from rfl, hrem0, hc'] at hsm_decomp
              exact ⟨c, by omega⟩
          rw [hsum_int]; exact Int.dvd_add hb64 ha64
        have h1024_sh : (1024 : Int) ∣ shifted.toInt := by
          have h16 : (16 : Int) ∣ (2 ^ s : Int) := by
            have : 2 ^ 4 ∣ 2 ^ s := Nat.pow_dvd_pow 2 (by dsimp [s]; omega)
            have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
            rw [← hc]; exact Int.ofNat_dvd.mpr this
          rw [hsh_int]
          obtain ⟨a1, ha1⟩ := h64_sum
          obtain ⟨a2, ha2⟩ := h16
          exact ⟨a1 * a2, by
            rw [ha1, ha2, show (1024 : Int) = 64 * 16 from rfl]
            simp only [Int.mul_assoc, Int.mul_left_comm]⟩
        have htie_f : tie = false := by
          rw [htie_eq]; obtain ⟨t, ht⟩ := h1024_sh; rw [ht]
          exact decide_eq_false (by omega)
        rw [htie_f]; simp only [Bool.false_eq_true, ↓reduceIte]
        obtain ⟨hmRaw, hlowRaw, hloRaw, hhiRaw, _, _⟩ := bv_mRaw_spec shifted hsh_bnds
        rw [← hmRaw_def] at hmRaw hlowRaw hloRaw hhiRaw
        change mRaw.toInt = ((shifted.toInt + 512) / 1024) * 256 at hmRaw
        have hmRaw_exact : (mRaw.toInt : Rat) * (2 : Rat) ^ (eOut - 60) = qExact := by
          have hm4 : mRaw.toInt * 4 = shifted.toInt := by
            obtain ⟨t, ht⟩ := h1024_sh; omega
          have h2e_ne : (2 : Rat) ^ (eOut - 52) ≠ 0 :=
            Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide) _)
          have hq_eq' : qExact = ((shifted.toInt : Rat) / 1024) * (2 : Rat) ^ (eOut - 52) := by
            rw [← hq_scaled0, Rat.div_mul_cancel h2e_ne]
          have hpow8 : (2 : Rat) ^ (eOut - 52) = (2 : Rat) ^ (eOut - 60) * 256 := by
            have : eOut - 52 = (eOut - 60) + (8 : Int) := by omega
            rw [this, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
            have : (2 : Rat) ^ (8 : Int) = 256 := by decide
            rw [this]
          have hm4r : (mRaw.toInt : Rat) * 4 = (shifted.toInt : Rat) := by
            have := congrArg (Int.cast (R := Rat)) hm4
            simpa [Rat.intCast_mul] using this
          rw [hq_eq', hpow8]
          exact rat_div_1024_mul_256 hm4r
        -- Verify subnormal divisibility: 2^(-1014 - eOut) ∣ mRaw.toInt.natAbs
        have hsub_dvd : (2 ^ (-1014 - eOut).toNat : Nat) ∣ mRaw.toInt.natAbs := by
          have hpow_k3 : (2 ^ s : Int) = (2 ^ (k - 3) : Int) * 4 := by
            have : s = (k - 3) + 2 := by dsimp [s]; omega
            rw [this, Int.pow_add]; rfl
          have hm_sum : mRaw.toInt = sum.toInt * (2 ^ (k - 3) : Int) := by
            obtain ⟨t, ht⟩ := h1024_sh
            have hm4 : mRaw.toInt * 4 = shifted.toInt := by omega
            rw [hpow_k3, ← Int.mul_assoc] at hsh_int
            omega
          let p := (-1014 - eOut).toNat
          -- We know p ≤ k + 4 (since eBig ≥ -1021 and eOut = eBig + 3 - k ⇒ -1014 - eOut = k - 1017 - eBig ≤ k + 4)
          -- and 2^8 ∣ bigM ⇒ 2^(8 + k - 3) = 2^(k + 5) ∣ bigM * 2^(k - 3)
          -- and for aligned: if eSmall ≥ -1022, 2^(8 - d) ∣ aligned, and 8 - d + k - 3 = k + 5 - d ≥ k - 1017 - eBig = p;
          -- if eSmall < -1022, 2^(-1014 - eSmall) ∣ smallM, so 2^(-1014 - eSmall - d) ∣ aligned,
          -- and -1014 - eSmall - d + k - 3 = -1014 - eBig + k - 3 = p!
          have hp_le_big : p ≤ (k - 3) + 8 := by dsimp [p, eOut]; omega
          have hbig_p : (2 ^ p : Int) ∣ bigM.toInt * (2 ^ (k - 3) : Int) := by
            have h1 : (2 ^ 8 : Int) ∣ bigM.toInt := by
              rw [show (2 ^ 8 : Int) = ((256 : Nat) : Int) from by decide]
              exact Int.ofNat_dvd_left.mpr hbig_dvd
            have h2 : (2 ^ ((k - 3) + 8) : Int) ∣ bigM.toInt * (2 ^ (k - 3) : Int) := by
              rw [Int.pow_add, Int.mul_comm (2 ^ (k - 3) : Int)]
              obtain ⟨c, hc⟩ := h1
              exact ⟨c, by rw [hc, Int.mul_assoc, Int.mul_comm c (2 ^ (k - 3) : Int), ← Int.mul_assoc]⟩
            have h3 : (2 ^ p : Int) ∣ (2 ^ ((k - 3) + 8) : Int) := by
              have : 2 ^ p ∣ 2 ^ ((k - 3) + 8) := Nat.pow_dvd_pow 2 hp_le_big
              have hc1 : ((2 ^ p : Nat) : Int) = (2 ^ p : Int) := by rw [Int.natCast_pow]; rfl
              have hc2 : ((2 ^ ((k - 3) + 8) : Nat) : Int) = (2 ^ ((k - 3) + 8) : Int) := by rw [Int.natCast_pow]; rfl
              rw [← hc1, ← hc2]; exact Int.ofNat_dvd.mpr this
            exact Int.dvd_trans h3 h2
          have hal_p : (2 ^ p : Int) ∣ aligned.toInt * (2 ^ (k - 3) : Int) := by
            -- Let q = p - (k - 3) (wait: could p < k - 3? Then 2^p ∣ 2^(k-3)!)
            by_cases hp_lt : p ≤ k - 3
            · have h3 : (2 ^ p : Int) ∣ (2 ^ (k - 3) : Int) := by
                have : 2 ^ p ∣ 2 ^ (k - 3) := Nat.pow_dvd_pow 2 hp_lt
                have hc1 : ((2 ^ p : Nat) : Int) = (2 ^ p : Int) := by rw [Int.natCast_pow]; rfl
                have hc2 : ((2 ^ (k - 3) : Nat) : Int) = (2 ^ (k - 3) : Int) := by rw [Int.natCast_pow]; rfl
                rw [← hc1, ← hc2]; exact Int.ofNat_dvd.mpr this
              exact Int.dvd_mul_of_dvd_right h3
            · let r := p - (k - 3)
              have hpr : p = r + (k - 3) := by omega
              have hr_dvd_sm : (2 ^ (r + d) : Int) ∣ smallM.toInt := by
                by_cases hsm_sub_c : eSmall < -1022
                · have hsd := hsm_sub hsm_sub_c
                  have hrd_le : r + d ≤ (-1014 - eSmall).toNat := by dsimp [r, p, eOut, d]; omega
                  have h1 : 2 ^ (r + d) ∣ smallM.toInt.natAbs :=
                    Nat.dvd_trans (Nat.pow_dvd_pow 2 hrd_le) hsd
                  have hc : ((2 ^ (r + d) : Nat) : Int) = (2 ^ (r + d) : Int) := by rw [Int.natCast_pow]; rfl
                  rw [← hc]; exact Int.ofNat_dvd_left.mpr h1
                · have hrd_le : r + d ≤ 8 := by dsimp [r, p, eOut, d]; omega
                  have h1 : 2 ^ (r + d) ∣ smallM.toInt.natAbs :=
                    Nat.dvd_trans (Nat.pow_dvd_pow 2 hrd_le) hsm_dvd
                  have hc : ((2 ^ (r + d) : Nat) : Int) = (2 ^ (r + d) : Int) := by rw [Int.natCast_pow]; rfl
                  rw [← hc]; exact Int.ofNat_dvd_left.mpr h1
              have hr_dvd_al : (2 ^ r : Int) ∣ aligned.toInt := by
                obtain ⟨c, hc⟩ := hr_dvd_sm
                rw [hrem0, Int.add_zero] at hsm_decomp
                rw [Int.pow_add] at hc
                have h2d_pos : (0 : Int) < (2 ^ d : Int) := by
                  have : (1 : Nat) ≤ 2 ^ d := Nat.one_le_two_pow
                  have hcd : ((2 ^ d : Nat) : Int) = (2 ^ d : Int) := by rw [Int.natCast_pow]; rfl
                  omega
                have heq : aligned.toInt = (2 ^ r : Int) * c := by
                  have hmul : aligned.toInt * (2 ^ d : Int) = ((2 ^ r : Int) * c) * (2 ^ d : Int) := by
                    rw [← hsm_decomp, hc, Int.mul_assoc, Int.mul_comm (2 ^ d : Int) c, ← Int.mul_assoc]
                  exact Int.eq_of_mul_eq_mul_right (Int.ne_of_gt h2d_pos) hmul
                exact ⟨c, heq⟩
              rw [hpr, Int.pow_add]
              obtain ⟨c, hc⟩ := hr_dvd_al
              exact ⟨c, by rw [hc, Int.mul_assoc, Int.mul_comm c (2 ^ (k - 3) : Int), ← Int.mul_assoc]⟩
          have hm_dvd_p : (2 ^ p : Int) ∣ mRaw.toInt := by
            rw [hm_sum, hsum_int, Int.add_mul]
            exact Int.dvd_add hbig_p hal_p
          have hc : ((2 ^ p : Nat) : Int) = (2 ^ p : Int) := by rw [Int.natCast_pow]; rfl
          rw [← hc] at hm_dvd_p
          exact Int.ofNat_dvd_left.mp hm_dvd_p
        have hvalid_sub : (⟨mRaw, .finite eOut⟩ : Ufp64).Valid :=
          ⟨hloRaw, hhiRaw, hlowRaw, by dsimp [eOut]; omega, by dsimp [eOut]; omega,
           fun h => by omega, fun _ => hsub_dvd⟩
        have hrb := roundBits_ufp64_exact hvalid_sub
        rw [hmRaw_exact] at hrb
        exact ⟨hk1, hk31, hq_nz, hvalid_sub, hrb⟩
    · -- Subcase A3: eOut = 1023 (only eBig = 1021, k = 1, sum = +2^62, exact mRaw = +2^60!)
      have hk1_eq : k = 1 := by dsimp [eOut] at he_hi_ok; omega
      have hsum_pos : sum.toInt > 0 := by
        by_cases hp : sum.toInt > 0
        · exact hp
        · obtain ⟨_, h2⟩ := hneg_sum (by omega); rw [hk1_eq] at h2; omega
      obtain ⟨h1, _⟩ := hpos_sum hsum_pos
      rw [hk1_eq] at h1
      have hsum_eq : sum.toInt = 2 ^ 62 := by omega
      have hsh_eq_val : shifted.toInt = 2 ^ 62 := by rw [hsh_int, hk1_eq]; simpa [s] using hsum_eq
      have htie_f : tie = false := by rw [htie_eq, hsh_eq_val]; decide
      rw [htie_f]; simp only [Bool.false_eq_true, ↓reduceIte]
      obtain ⟨hmRaw, hlowRaw, hloRaw, hhiRaw, _, _⟩ := bv_mRaw_spec shifted hsh_bnds
      rw [← hmRaw_def] at hmRaw hlowRaw hloRaw hhiRaw
      change mRaw.toInt = ((shifted.toInt + 512) / 1024) * 256 at hmRaw
      have hmRaw_val : mRaw.toInt = 2 ^ 60 := by rw [hmRaw, hsh_eq_val]; omega
      have hvalid_max : (⟨mRaw, .finite eOut⟩ : Ufp64).Valid :=
        ⟨hloRaw, hhiRaw, hlowRaw, by dsimp [eOut]; omega, by dsimp [eOut]; omega,
         fun _ => by rw [hmRaw_val]; decide, fun h => by omega⟩
      have hmRaw_exact : (mRaw.toInt : Rat) * (2 : Rat) ^ (eOut - 60) = qExact := by
        have h2e_ne : (2 : Rat) ^ (eOut - 52) ≠ 0 :=
          Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide) _)
        have hq_eq' : qExact = ((shifted.toInt : Rat) / 1024) * (2 : Rat) ^ (eOut - 52) := by
          rw [← hq_scaled0, Rat.div_mul_cancel h2e_ne]
        have hpow8 : (2 : Rat) ^ (eOut - 52) = (2 : Rat) ^ (eOut - 60) * 256 := by
          have : eOut - 52 = (eOut - 60) + (8 : Int) := by omega
          rw [this, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
          have : (2 : Rat) ^ (8 : Int) = 256 := by decide
          rw [this]
        have hm4r : (mRaw.toInt : Rat) * 4 = (shifted.toInt : Rat) := by
          have : mRaw.toInt * 4 = shifted.toInt := by omega
          have := congrArg (Int.cast (R := Rat)) this
          simpa [Rat.intCast_mul] using this
        rw [hq_eq', hpow8]
        exact rat_div_1024_mul_256 hm4r
      have hrb := roundBits_ufp64_exact hvalid_max
      rw [hmRaw_exact] at hrb
      exact ⟨hk1, hk31, hq_nz, hvalid_max, hrb⟩
  · -- Case B: d ≥ 8 ⇒ |aligned| ≤ 2^53 ⇒ 2 ≤ k ≤ 4, s ≤ 3, -1022 ≤ eOut ≤ 1022, 0 ≤ frac < 2^s ≤ 8!
    obtain ⟨hal_lo8, hal_hi8⟩ := hal_d8 (by omega)
    have hk_ge2 : 2 ≤ k := by
      by_cases hlt : k < 2
      · have hk_eq : k = 1 := by omega
        by_cases hp : sum.toInt > 0
        · obtain ⟨h1, _⟩ := hpos_sum hp; rw [hk_eq] at h1; omega
        · obtain ⟨_, h2⟩ := hneg_sum (by omega); rw [hk_eq] at h2; omega
      · omega
    have hk_le4 : k ≤ 4 := by
      by_cases hgt4 : 5 ≤ k
      · have hpow : (2 ^ (64 - k) : Int) ≤ 2 ^ 59 := by
          have : 2 ^ (64 - k) ≤ 2 ^ 59 := Nat.pow_le_pow_right (by decide) (by omega)
          have hc : ((2 ^ (64 - k) : Nat) : Int) = (2 ^ (64 - k) : Int) := by rw [Int.natCast_pow]; rfl
          omega
        by_cases hp : sum.toInt > 0
        · obtain ⟨_, h2⟩ := hpos_sum hp; omega
        · obtain ⟨h1, _⟩ := hneg_sum (by omega); omega
      · omega
    have he_lo_ok : -1022 ≤ eOut := by dsimp [eOut]; omega
    have he_hi_ok : eOut ≤ 1022 := by dsimp [eOut]; omega
    have hs_le3 : s ≤ 3 := by dsimp [s]; omega
    have hpow_s_le8 : (2 ^ s : Int) ≤ 8 := by
      have : 2 ^ s ≤ 2 ^ 3 := Nat.pow_le_pow_right (by decide) hs_le3
      have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
      omega
    have h2s_dvd_sh : (2 ^ s : Int) ∣ shifted.toInt := ⟨sum.toInt, by rw [hsh_int, Int.mul_comm]⟩
    have h2s_dvd_512 : (2 ^ s : Int) ∣ 512 := by
      have : 2 ^ s ∣ 2 ^ 9 := Nat.pow_dvd_pow 2 (by omega)
      have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
      rw [← hc]; exact Int.ofNat_dvd.mpr this
    have h2s_dvd_1024 : (2 ^ s : Int) ∣ 1024 := by
      have : 2 ^ s ∣ 2 ^ 10 := Nat.pow_dvd_pow 2 (by omega)
      have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
      rw [← hc]; exact Int.ofNat_dvd.mpr this
    have hneg_bnd : shifted.toInt < 0 → (shifted.toInt : Rat) + frac < -(2 ^ 62 : Rat) := by
      intro hneg
      have hlt62 : shifted.toInt < -(2 ^ 62 : Int) := by
        rcases hsh_bnds with ⟨_, h2⟩ | ⟨h1, _⟩ <;> omega
      have h2s_dvd_62 : (2 ^ s : Int) ∣ -(2 ^ 62 : Int) := by
        have : 2 ^ s ∣ 2 ^ 62 := Nat.pow_dvd_pow 2 (by omega)
        have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
        rw [← hc]; exact Int.dvd_neg.mpr (Int.ofNat_dvd.mpr this)
      have hle_step : shifted.toInt + (2 ^ s : Int) ≤ -(2 ^ 62 : Int) := by
        obtain ⟨a1, ha1⟩ := h2s_dvd_sh
        obtain ⟨a2, ha2⟩ := h2s_dvd_62
        have hpos_2s : (0 : Int) < (2 ^ s : Int) := by
          have : (1 : Nat) ≤ 2 ^ s := Nat.one_le_two_pow
          have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
          omega
        have ha_lt : a1 < a2 := by
          by_cases hge : a2 ≤ a1
          · have := Int.mul_le_mul_of_nonneg_left hge (Int.le_of_lt hpos_2s); omega
          · omega
        have hmul := Int.mul_le_mul_of_nonneg_left (by omega : a1 + 1 ≤ a2) (Int.le_of_lt hpos_2s)
        rw [Int.mul_add, Int.mul_one, ← ha1, ← ha2] at hmul; exact hmul
      have hcast := rat_intCast_le hle_step
      simp only [Rat.intCast_add, Rat.intCast_neg] at hcast
      have h2sc : ((2 ^ s : Int) : Rat) = (2 : Rat) ^ s := by
        rw [show (2 ^ s : Int) = ((2 ^ s : Nat) : Int) from by rw [Int.natCast_pow]; rfl,
            Rat.intCast_natCast, Rat.natCast_pow]; rfl
      have h262c : ((2 ^ 62 : Int) : Rat) = (2 ^ 62 : Rat) := by
        rw [show (2 ^ 62 : Int) = ((2 ^ 62 : Nat) : Int) from rfl,
            Rat.intCast_natCast, Rat.natCast_pow]; rfl
      rw [h2sc, h262c] at hcast
      exact rat_add_lt_of_le_of_lt hcast hfrac_lt
    have hq_nz : qExact ≠ 0 := by
      intro hz; rw [hz, Rat.div_def, Rat.zero_mul] at hq_scaled
      have hsum0 : (shifted.toInt : Rat) + frac = 0 := rat_div_1024_eq_zero hq_scaled.symm
      rcases hsh_bnds with ⟨_, _⟩ | ⟨h1, _⟩
      · have hlt := hneg_bnd (by omega)
        rw [hsum0] at hlt
        have hpos62 : (0 : Rat) < (2 ^ 62 : Rat) := by
          rw [show (2 ^ 62 : Rat) = ((2 ^ 62 : Nat) : Rat) from by rw [Rat.natCast_pow]; rfl]
          exact rat_intCast_lt (by omega : (0 : Int) < (2 ^ 62 : Nat))
        exact Rat.not_lt.mpr (Rat.le_of_lt hpos62) (by
          have h1' : (0 : Rat) + (2 ^ 62 : Rat) < -(2 ^ 62 : Rat) + (2 ^ 62 : Rat) :=
            Rat.add_lt_add_right.mpr hlt
          rwa [Rat.zero_add, Rat.neg_add_cancel] at h1')
      · have hpos : (0 : Rat) < (shifted.toInt : Rat) := rat_intCast_lt (by omega : (0 : Int) < shifted.toInt)
        exact rat_add_pos_nonneg_ne0 hpos hfrac_nn hsum0
    have hd8_true : decide (8 ≤ d) = true := by simp; omega
    by_cases htie_p : (shifted.toInt + 512) % 1024 = 0
    · -- Tie with d ≥ 8: split on rem = 0 (sticky = false) vs rem > 0 (sticky = true)!
      have htie_t : tie = true := by rw [htie_eq]; simp [htie_p]
      by_cases hrem0 : rem = 0
      · have hst_f : sticky = false := by dsimp [sticky]; rw [hsticky_eq]; simp [hrem0]
        have hmOut_eq : mOut = mRne := by dsimp [mOut]; rw [htie_t, hd8_true, hst_f]; rfl
        rw [hmOut_eq]
        have hfrac0 : frac = 0 := by
          dsimp [frac]; rw [hrem0]
          change (0 : Rat) * (2 : Rat) ^ s / (2 : Rat) ^ d = 0
          rw [Rat.zero_mul, Rat.div_def, Rat.zero_mul]
        obtain ⟨hv, hrb⟩ := add_round_normal_mRne_tie shifted eOut qExact hsh_bnds
          he_lo_ok he_hi_ok (by rw [hq_scaled, hfrac0, Rat.add_zero]) htie_p
        rw [← hmRaw_def, ← hmRne_def] at hv hrb
        exact ⟨hk1, hk31, hq_nz, hv, hrb⟩
      · have hst_t : sticky = true := by dsimp [sticky]; rw [hsticky_eq]; simp [hrem0]
        have hmOut_eq : mOut = mRaw := by dsimp [mOut]; rw [htie_t, hd8_true, hst_t]; rfl
        rw [hmOut_eq]
        have hfrac_pos : 0 < frac := by
          dsimp [frac]
          have hr_pos : (0 : Rat) < (rem : Rat) := rat_intCast_lt (by omega : (0 : Int) < rem)
          rw [Rat.div_def]
          exact Rat.mul_pos (Rat.mul_pos hr_pos hpow_s_pos) (Rat.inv_pos.mpr hpow_d_pos)
        have hfrac_lt1024 : frac < 1024 := by
          have h2s_le : (2 : Rat) ^ s ≤ 1024 := by
            have h1 := rat_intCast_le (by omega : (2 ^ s : Int) ≤ 1024)
            rwa [show ((2 ^ s : Int) : Rat) = (2 : Rat) ^ s from by
              rw [show (2 ^ s : Int) = ((2 ^ s : Nat) : Int) from by rw [Int.natCast_pow]; rfl,
                  Rat.intCast_natCast, Rat.natCast_pow]; rfl] at h1
          exact rat_lt_of_lt_of_le hfrac_lt h2s_le
        obtain ⟨hv, hrb⟩ := add_round_normal_mRaw shifted eOut frac qExact hsh_bnds
          he_lo_ok he_hi_ok hfrac_nn hq_scaled
          (by rw [htie_p]; change (0 : Rat) < (0 : Rat) + frac; rw [Rat.zero_add]; exact hfrac_pos)
          (by rw [htie_p]; change (0 : Rat) + frac < 1024; rw [Rat.zero_add]; exact hfrac_lt1024)
          hneg_bnd
        rw [← hmRaw_def] at hv hrb
        exact ⟨hk1, hk31, hq_nz, hv, hrb⟩
    · -- Not a tie with d ≥ 8: 2^s ∣ r and 0 < r < 1024 ⇒ 2^s ≤ r ≤ 1024 - 2^s ⇒ 0 < r + frac < 1024!
      have htie_f : tie = false := by rw [htie_eq]; simp [htie_p]
      have hmOut_eq : mOut = mRaw := by dsimp [mOut]; rw [htie_f]; rfl
      rw [hmOut_eq]
      let r : Int := (shifted.toInt + 512) % 1024
      have hr_nn : 0 ≤ r := Int.emod_nonneg _ (by decide)
      have hr_lt : r < 1024 := Int.emod_lt_of_pos _ (by decide)
      have h2s_dvd_r : (2 ^ s : Int) ∣ r := by
        have h1 : r = (shifted.toInt + 512) - 1024 * ((shifted.toInt + 512) / 1024) := by
          have := Int.mul_ediv_add_emod (shifted.toInt + 512) 1024; omega
        rw [h1]
        exact Int.dvd_sub (Int.dvd_add h2s_dvd_sh h2s_dvd_512) (Int.dvd_mul_of_dvd_left h2s_dvd_1024)
      have hr_pos : 0 < r := by omega
      have hr_le : r + (2 ^ s : Int) ≤ 1024 := by
        obtain ⟨a1, ha1⟩ := h2s_dvd_r
        obtain ⟨a2, ha2⟩ := h2s_dvd_1024
        have hpos_2s : (0 : Int) < (2 ^ s : Int) := by
          have : (1 : Nat) ≤ 2 ^ s := Nat.one_le_two_pow
          have hc : ((2 ^ s : Nat) : Int) = (2 ^ s : Int) := by rw [Int.natCast_pow]; rfl
          omega
        have ha_lt : a1 < a2 := by
          by_cases hge : a2 ≤ a1
          · have := Int.mul_le_mul_of_nonneg_left hge (Int.le_of_lt hpos_2s); omega
          · omega
        have hmul := Int.mul_le_mul_of_nonneg_left (by omega : a1 + 1 ≤ a2) (Int.le_of_lt hpos_2s)
        rw [Int.mul_add, Int.mul_one, ← ha1, ← ha2] at hmul; exact hmul
      have hr_lo : (0 : Rat) < (r : Rat) + frac :=
        rat_add_pos_nonneg_gt0 (rat_intCast_lt hr_pos) hfrac_nn
      have hr_hi : (r : Rat) + frac < 1024 := by
        have hcast := rat_intCast_le hr_le
        simp only [Rat.intCast_add] at hcast
        have h2sc : ((2 ^ s : Int) : Rat) = (2 : Rat) ^ s := by
          rw [show (2 ^ s : Int) = ((2 ^ s : Nat) : Int) from by rw [Int.natCast_pow]; rfl,
              Rat.intCast_natCast, Rat.natCast_pow]; rfl
        rw [h2sc] at hcast
        exact rat_add_lt_of_le_of_lt hcast hfrac_lt
      obtain ⟨hv, hrb⟩ := add_round_normal_mRaw shifted eOut frac qExact hsh_bnds
        he_lo_ok he_hi_ok hfrac_nn hq_scaled hr_lo hr_hi hneg_bnd
      rw [← hmRaw_def] at hv hrb
      exact ⟨hk1, hk31, hq_nz, hv, hrb⟩

/-! ## Top-level theorem: `ptx_ufp64_add_correct` -/

private theorem expMatchesF32_geu {e1 e2 : Exp} {b1 b2 : BitVec 32}
    (h1 : ExpMatchesF32 e1 b1) (h2 : ExpMatchesF32 e2 b2) :
    ptxSetpGeuF32 b1 b2 = !(e1.lt e2) :=
  congrArg Bool.not (expMatchesF32_lt h1 h2)

private theorem ufp64MatchesPtx_negInf_zero (m : BitVec 64) (s : Bool)
    (hm : m = if s then 0xF000000000000000#64 else 0x1000000000000000#64) :
    Ufp64MatchesPtx (ufp64FromDouble (Spec.zero Format.binary64 s)) m 0xFF800000#32 := by
  subst hm
  cases s
  · refine ⟨?_, rfl⟩
    change (ufp64FromDouble (Spec.zero Format.binary64 false)).m = 0x1000000000000000#64
    rw [b64_zero_bits]; decide
  · refine ⟨?_, rfl⟩
    change (ufp64FromDouble (Spec.zero Format.binary64 true)).m = 0xF000000000000000#64
    rw [b64_zero_bits]; decide

private theorem b64_zero_xor_sign (am bm : BitVec 64)
    (ha_lo : 2 ^ 60 ≤ am.toInt.natAbs) (ha_hi : am.toInt.natAbs ≤ 2 ^ 61)
    (ha_low : (am &&& 0xFF#64) = 0#64) :
    let mOut := if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0x1000000000000000#64 else am
    (⟨mOut, .negInf⟩ : Ufp64).Valid ∧
    ufp64ToDouble ⟨mOut, .negInf⟩ = Spec.zero Format.binary64 (am.msb && bm.msb) := by
  intro mOut
  have hxor_lt : ptxSetpLtS64 (bm ^^^ am) 0x0#64 = (am.msb != bm.msb) := by
    unfold ptxSetpLtS64
    have hbv : ∀ x y : BitVec 64, BitVec.slt (y ^^^ x) 0#64 = (x.msb != y.msb) := by bv_decide
    exact hbv am bm
  have h1000_abs : (0x1000000000000000#64).toInt.natAbs = 2 ^ 60 := by decide
  have h1000_low : (0x1000000000000000#64 &&& 0xFF#64) = 0#64 := by decide
  have h1000_msb : (0x1000000000000000#64).msb = false := by decide
  by_cases hs : am.msb = bm.msb
  · have hne : (am.msb != bm.msb) = false := by cases ha : am.msb <;> cases hb : bm.msb <;> simp_all
    have hm : mOut = am := by dsimp [mOut]; rw [hxor_lt, hne]; rfl
    have hv : (⟨mOut, .negInf⟩ : Ufp64).Valid := by rw [hm]; exact ⟨ha_lo, ha_hi, ha_low⟩
    refine ⟨hv, ?_⟩
    rw [ufp64ToDouble_negInf hv rfl]
    dsimp only; rw [hm]
    cases ha : am.msb <;> cases hb : bm.msb <;> simp_all
    all_goals rfl
  · have hne : (am.msb != bm.msb) = true := by cases ha : am.msb <;> cases hb : bm.msb <;> simp_all
    have hm : mOut = 0x1000000000000000#64 := by dsimp [mOut]; rw [hxor_lt, hne]; rfl
    have hv : (⟨mOut, .negInf⟩ : Ufp64).Valid := by
      rw [hm]; unfold Ufp64.Valid; dsimp only; exact ⟨by omega, by omega, h1000_low⟩
    refine ⟨hv, ?_⟩
    rw [ufp64ToDouble_negInf hv rfl]
    dsimp only; rw [hm, h1000_msb]
    cases ha : am.msb <;> cases hb : bm.msb <;> simp_all
    all_goals rfl

private theorem bv32_lt2_eq_not_gt1 (x : BitVec 32) :
    ptxSetpLtU32 x 0x2#32 = !(ptxSetpGtU32 x 0x1#32) := by
  unfold ptxSetpLtU32 ptxSetpGtU32
  change decide (x.toNat < 2) = !(decide (x.toNat > 1))
  by_cases h : x.toNat < 2
  · have h2 : ¬ (x.toNat > 1) := by omega
    simp [h, h2]
  · have h2 : x.toNat > 1 := by omega
    simp [h, h2]

private theorem bv32_ne0_ite10 (b : Bool) :
    ptxSetpNe32 (if b then 0x1#32 else 0x0#32) 0x0#32 = b := by
  unfold ptxSetpNe32; cases b <;> decide

private theorem ptxSetpGeuF32_eq_not_lt (a b : BitVec 32) :
    ptxSetpGeuF32 a b = !(ptxSetpLtF32 a b) := rfl

/-- Parameterized normal form of the lifted `ptx_ufp64_add` CFG. -/
private def ptxAddBody (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (bigM smallM aligned : BitVec 64) (r5 eMax : BitVec 32) (dGe8 eOk : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    BitVec 64 × BitVec 32 :=
  let sum := bigM + aligned
  let hi := ptxCvtU32U64 (ptxShrU64 sum 0x20#32)
  let kbv := ptxBfindShiftamtS32 hi
  let shifted := ptxShl64 sum (kbv + 0xFFFFFFFF#32)
  let mAdd := shifted + 0x200#64
  let r13 := ptxCvtU32U64 mAdd
  let r15 := ptxMov64Hi mAdd
  let tie := ptxSetpEq32 (r13 &&& 0x3FF#32) 0x0#32
  let r12Raw := (ptxShfRClamp r13 r15 0x2#32) &&& 0xFFFFFF00#32
  let r12 := if tie then r12Raw &&& 0xFFFFFE00#32 else r12Raw
  let r14 := ptxShfRClamp r15 (ptxShrS32' hi 0x1F#32) 0x2#32
  let mHi64 := ptxShl64 (ptxCvtU64U32 r14) 0x20#32
  let mRne := mHi64 ||| ptxCvtU64U32 r12
  let mRaw := mHi64 ||| ptxCvtU64U32 r12Raw
  let eOut := ptxAddF32 (ptxSubF32 eMax 0x4B400000#32) (0x4B400003#32 - kbv)
  let p1 := tie && dGe8
  let hiOk := ptxSetpGtU32 (hi + 0x1#32) 0x1#32
  if (!p1 && hiOk) && eOk then (mRne, eOut)
  else if ptxSetpNeuF32 eMax 0xFF800000#32 then
    if ptxSetpEq64 sum 0x0#64 && eOk then (0x1000000000000000#64, 0xFF800000#32)
    else if ((!p1 || !hiOk) || !eOk) then fb am ae bm be
    else if ptxSetpEq64 (ptxShl64 aligned r5) smallM then (mRne, eOut)
    else (mRaw, eOut)
  else
    (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0x1000000000000000#64 else am, 0xFF800000#32)

private theorem ptxAddBody_dispatch_eq
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (smallM aligned sum mRne mRaw : BitVec 64) (r5 eMax eMaxAbs r4 eOut : BitVec 32)
    (tie dGe8 : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    (let r_p3 := ptxSetpNe32 (if tie then 0x1#32 else 0x0#32) 0x0#32
     let r_p1 := r_p3 && dGe8
     let r_p5 := !r_p1
     let r_p6 := ptxSetpGtU32 r4 0x1#32
     let r_p7 := ptxSetpLtF32 eMaxAbs 0x447F8000#32
     if (r_p5 && r_p6) && r_p7 then (mRne, eOut)
     else if ptxSetpNeuF32 eMax 0xFF800000#32 then
       if ptxSetpEq64 sum 0x0#64 && r_p7 then (0x1000000000000000#64, 0xFF800000#32)
       else if (r_p5 || ptxSetpLtU32 r4 0x2#32) || ptxSetpGeuF32 eMaxAbs 0x447F8000#32 then
         ((fb am ae bm be).1, (fb am ae bm be).2)
       else if ptxSetpEq64 (ptxShl64 aligned r5) smallM then (mRne, eOut)
       else (mRaw, eOut)
     else (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0x1000000000000000#64 else am, 0xFF800000#32)) =
    (let p1 := tie && dGe8
     let hiOk := ptxSetpGtU32 r4 0x1#32
     let eOk := ptxSetpLtF32 eMaxAbs 0x447F8000#32
     if (!p1 && hiOk) && eOk then (mRne, eOut)
     else if ptxSetpNeuF32 eMax 0xFF800000#32 then
       if ptxSetpEq64 sum 0x0#64 && eOk then (0x1000000000000000#64, 0xFF800000#32)
       else if ((!p1 || !hiOk) || !eOk) then fb am ae bm be
       else if ptxSetpEq64 (ptxShl64 aligned r5) smallM then (mRne, eOut)
       else (mRaw, eOut)
     else (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0x1000000000000000#64 else am, 0xFF800000#32)) := by
  simp only [bv32_ne0_ite10, bv32_lt2_eq_not_gt1, ptxSetpGeuF32_eq_not_lt, Prod.eta]

private theorem ptx_ufp64_add_unfold (am : BitVec 64) (ae : BitVec 32)
    (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    ptx_ufp64_add am ae bm be fb =
      ptxAddBody am ae bm be
        (if ptxSetpLtF32 ae be then bm else am)
        (if ptxSetpLtF32 ae be then am else bm)
        (ptxShrS64' (if ptxSetpLtF32 ae be then am else bm)
          (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32))
        (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32)
        (ptxMaxNaNF32 ae be)
        (ptxSetpGeuF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x41000000#32)
        (ptxSetpLtF32 (ptxAbsF32 (ptxMaxNaNF32 ae be)) 0x447F8000#32)
        fb :=
  ptxAddBody_dispatch_eq am ae bm be _ _ _ _ _ _ _ _ _ _ _ _ fb

private theorem ptxAddBody_eOk_false_neu
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (bigM smallM aligned : BitVec 64) (r5 eMax : BitVec 32) (dGe8 : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hneu : ptxSetpNeuF32 eMax 0xFF800000#32 = true) :
    ptxAddBody am ae bm be bigM smallM aligned r5 eMax dGe8 false fb = fb am ae bm be := by
  unfold ptxAddBody
  simp only [hneu, Bool.and_false, Bool.not_false, Bool.or_true, Bool.false_eq_true, ↓reduceIte]

private theorem ptxAddBody_eOk_false_negInf
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (bigM smallM aligned : BitVec 64) (r5 eMax : BitVec 32) (dGe8 : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hneu : ptxSetpNeuF32 eMax 0xFF800000#32 = false) :
    ptxAddBody am ae bm be bigM smallM aligned r5 eMax dGe8 false fb =
      (if ptxSetpLtS64 (bm ^^^ am) 0x0#64 then 0x1000000000000000#64 else am, 0xFF800000#32) := by
  unfold ptxAddBody
  simp only [hneu, Bool.and_false, Bool.false_eq_true, ↓reduceIte]

private theorem ptxAddBody_hiOk_false
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (bigM smallM aligned : BitVec 64) (r5 eMax : BitVec 32) (dGe8 : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hneu : ptxSetpNeuF32 eMax 0xFF800000#32 = true)
    (hhi : ptxSetpGtU32 (ptxCvtU32U64 (ptxShrU64 (bigM + aligned) 0x20#32) + 0x1#32) 0x1#32 = false) :
    ptxAddBody am ae bm be bigM smallM aligned r5 eMax dGe8 true fb =
      if ptxSetpEq64 (bigM + aligned) 0x0#64
      then (0x1000000000000000#64, 0xFF800000#32)
      else fb am ae bm be := by
  unfold ptxAddBody
  dsimp only
  rw [hhi, hneu]
  simp only [Bool.and_false, Bool.not_false, Bool.not_true, Bool.or_true,
    Bool.or_false, Bool.and_true, Bool.false_eq_true, ↓reduceIte]

private theorem ptxAddBody_fast_noTie
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (bigM smallM aligned sum shifted mRaw : BitVec 64) (r5 eMax hi kbv : BitVec 32) (dGe8 : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hsum : sum = bigM + aligned)
    (hhi : hi = ptxCvtU32U64 (ptxShrU64 sum 0x20#32))
    (hkbv : kbv = ptxBfindShiftamtS32 hi)
    (hsh : shifted = ptxShl64 sum (kbv + 0xFFFFFFFF#32))
    (hgt : ptxSetpGtU32 (hi + 0x1#32) 0x1#32 = true)
    (htie : ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32 = false)
    (hmRaw : (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
        (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
      (ptxCvtU64U32 ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
        (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) = mRaw) :
    ptxAddBody am ae bm be bigM smallM aligned r5 eMax dGe8 true fb =
      (mRaw, ptxAddF32 (ptxSubF32 eMax 0x4B400000#32) (0x4B400003#32 - kbv)) := by
  subst hsum hhi hkbv hsh
  unfold ptxAddBody
  dsimp only
  rw [htie, hgt]
  simp only [Bool.false_and, Bool.not_false, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
  exact Prod.ext hmRaw rfl

private theorem ptxAddBody_fast_general
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (bigM smallM aligned sum shifted mRaw mRne : BitVec 64) (r5 eMax hi kbv : BitVec 32)
    (dGe8 tie exactShift : Bool)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hsum : sum = bigM + aligned)
    (hhi : hi = ptxCvtU32U64 (ptxShrU64 sum 0x20#32))
    (hkbv : kbv = ptxBfindShiftamtS32 hi)
    (hsh : shifted = ptxShl64 sum (kbv + 0xFFFFFFFF#32))
    (hneu : ptxSetpNeuF32 eMax 0xFF800000#32 = true)
    (hgt : ptxSetpGtU32 (hi + 0x1#32) 0x1#32 = true)
    (hsum_ne0 : ptxSetpEq64 sum 0x0#64 = false)
    (htie : ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32 = tie)
    (hshl : ptxSetpEq64 (ptxShl64 aligned r5) smallM = exactShift)
    (hmRaw : (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
        (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
      (ptxCvtU64U32 ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
        (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) = mRaw)
    (hmRne : (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
        (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
      (ptxCvtU64U32 (if ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32
        then ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
          (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32) &&& 0xFFFFFE00#32
        else (ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
          (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) =
      if ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32
      then mRne else mRaw) :
    ptxAddBody am ae bm be bigM smallM aligned r5 eMax dGe8 true fb =
      (if (tie && (dGe8 && !exactShift)) then mRaw else if tie then mRne else mRaw,
       ptxAddF32 (ptxSubF32 eMax 0x4B400000#32) (0x4B400003#32 - kbv)) := by
  subst hsum hhi hkbv hsh
  unfold ptxAddBody
  dsimp only
  rw [hmRne, hmRaw, htie, hgt, hneu, hsum_ne0, hshl]
  cases tie <;> cases dGe8 <;> cases exactShift <;> rfl

private theorem expMatchesF32_maxNaN_not_negInf {e : Exp} {b : BitVec 32}
    (h : ExpMatchesF32 e b) (hne : e ≠ .negInf) :
    ptxSetpNeuF32 b 0xFF800000#32 = true := by
  rw [expMatchesF32_neu h (show ExpMatchesF32 .negInf 0xFF800000#32 from rfl)]
  cases e <;> simp [Exp.eq] at hne ⊢

private theorem ufp64_valid_fallback_result (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesAdd fb) :
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r (fb am ae bm be).1 (fb am ae bm be).2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  refine ⟨ufp64FromDouble ((Spec.add cudaPolicy Format.binary64 .nearestEven
    (ufp64ToDouble a) (ufp64ToDouble b)).1),
    ufp64FromDouble_valid _, hfb a b am ae bm be ha hb hma hmb, ?_⟩
  exact ufp64ToDouble_fromDouble _

/-- End-to-end IEEE-754 binary64 RNE correctness theorem for the live `nvcc -O3` lifted
PTX of `ufp64_add`. -/
theorem ptx_ufp64_add_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesAdd fb) :
    let res := ptx_ufp64_add am ae bm be fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  obtain ⟨rfl, hae⟩ := hma
  obtain ⟨rfl, hbe⟩ := hmb
  intro res
  have hbody : res =
      ptxAddBody a.m ae b.m be
        (if ptxSetpLtF32 ae be then b.m else a.m)
        (if ptxSetpLtF32 ae be then a.m else b.m)
        (ptxShrS64' (if ptxSetpLtF32 ae be then a.m else b.m)
          (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32))
        (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32)
        (ptxMaxNaNF32 ae be)
        (ptxSetpGeuF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x41000000#32)
        (ptxSetpLtF32 (ptxAbsF32 (ptxMaxNaNF32 ae be)) 0x447F8000#32)
        fb :=
    ptx_ufp64_add_unfold a.m ae b.m be fb
  have hemax : ExpMatchesF32 (a.exp.maxNaN b.exp) (ptxMaxNaNF32 ae be) :=
    expMatchesF32_maxNaN hae hbe
  have heok_eq : ptxSetpLtF32 (ptxAbsF32 (ptxMaxNaNF32 ae be)) 0x447F8000#32 =
      (a.exp.maxNaN b.exp).absLt 1022 :=
    expMatchesF32_absLt hemax expMatchesF32_1022
  cases hea : a.exp with
  | nan =>
    have hmax_nan : a.exp.maxNaN b.exp = .nan := by rw [hea]; rfl
    rw [hmax_nan] at hemax heok_eq
    have hneu : ptxSetpNeuF32 (ptxMaxNaNF32 ae be) 0xFF800000#32 = true :=
      expMatchesF32_maxNaN_not_negInf hemax (by decide)
    have hres : res = fb a.m ae b.m be := by
      rw [hbody, heok_eq, show Exp.nan.absLt 1022 = false from rfl]
      exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
    rw [hres]
    exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
  | posInf =>
    have hmax_inf : a.exp.maxNaN b.exp = .posInf ∨ a.exp.maxNaN b.exp = .nan := by
      rw [hea]; cases b.exp <;> simp [Exp.maxNaN]
    have hne : a.exp.maxNaN b.exp ≠ .negInf := by rcases hmax_inf with h | h <;> simp [h]
    have heok_f : (a.exp.maxNaN b.exp).absLt 1022 = false := by
      rcases hmax_inf with h | h <;> simp [h, Exp.absLt]
    have hneu : ptxSetpNeuF32 (ptxMaxNaNF32 ae be) 0xFF800000#32 = true :=
      expMatchesF32_maxNaN_not_negInf hemax hne
    have hres : res = fb a.m ae b.m be := by
      rw [hbody, heok_eq, heok_f]
      exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
    rw [hres]
    exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
  | negInf =>
    cases heb : b.exp with
    | nan =>
      have hmax : a.exp.maxNaN b.exp = .nan := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      have hres : res = fb a.m ae b.m be := by
        rw [hbody, heok_eq, show Exp.nan.absLt 1022 = false from rfl]
        exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
      rw [hres]
      exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
    | posInf =>
      have hmax : a.exp.maxNaN b.exp = .posInf := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      have hres : res = fb a.m ae b.m be := by
        rw [hbody, heok_eq, show Exp.posInf.absLt 1022 = false from rfl]
        exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
      rw [hres]
      exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
    | negInf =>
      -- Both are zero (.negInf): takes bb_ft_2!
      have hmax : a.exp.maxNaN b.exp = .negInf := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu : ptxSetpNeuF32 (ptxMaxNaNF32 ae be) 0xFF800000#32 = false := by
        rw [expMatchesF32_neu hemax (show ExpMatchesF32 .negInf 0xFF800000#32 from rfl)]; rfl
      have hres : res = (if ptxSetpLtS64 (b.m ^^^ a.m) 0x0#64 then 0x1000000000000000#64 else a.m, 0xFF800000#32) := by
        rw [hbody, heok_eq, show Exp.negInf.absLt 1022 = false from rfl]
        exact ptxAddBody_eOk_false_negInf _ _ _ _ _ _ _ _ _ _ _ hneu
      rw [hres]
      rw [Ufp64.Valid, hea] at ha
      obtain ⟨hv, htod⟩ := b64_zero_xor_sign a.m b.m ha.1 ha.2.1 ha.2.2
      refine ⟨⟨_, .negInf⟩, hv, ⟨rfl, rfl⟩, Or.inr ?_⟩
      rw [htod, spec_add_negInf_negInf (by rw [Ufp64.Valid, hea]; exact ha) hb hea heb]
    | finite eb =>
      -- negInf + finite eb
      have hmax : a.exp.maxNaN b.exp = .finite eb := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      by_cases heb_ok : -1021 ≤ eb ∧ eb ≤ 1021
      · have heok_t : (Exp.finite eb).absLt 1022 = true := by
          unfold Exp.absLt; simp only [decide_eq_true_eq]; omega
        have hp2 : ptxSetpLtF32 ae be = true := by
          rw [expMatchesF32_lt hae hbe, hea, heb]; rfl
        have hr6 : ExpMatchesF32 .negInf (ptxSubF32 ae be) :=
          expMatchesF32_sub_negInf_finite (by rwa [hea] at hae) (by rwa [heb] at hbe)
        have hr5 : ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32 = 0x7F800000#32 :=
          expMatchesF32_shiftCount_inf hr6 (Or.inr rfl)
        have hal_eq : ptxShrS64' a.m (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32) =
            if a.m.msb then 0xFFFFFFFFFFFFFFFF#64 else 0#64 := by
          rw [hr5]; exact bv64_shr_7f800000 a.m
        have hb_v := hb; rw [Ufp64.Valid, heb] at hb_v
        let aligned := ptxShrS64' a.m (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32)
        let sum := b.m + aligned
        let hi := ptxCvtU32U64 (ptxShrU64 sum 0x20#32)
        let kbv := ptxBfindShiftamtS32 hi
        let k := kbv.toNat
        let shifted := ptxShl64 sum (kbv + 0xFFFFFFFF#32)
        let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
        obtain ⟨hgt, htie_f, hk1, hk31, hvalid_out, hval_eq⟩ :=
          add_finite_plus_zero_step b.m eb aligned sum shifted mRaw hi kbv
            rfl rfl rfl rfl rfl
            hb_v.1 hb_v.2.1 hb_v.2.2.1 heb_ok.1 heb_ok.2
            (by dsimp [aligned]; rw [hal_eq]; cases a.m.msb <;> simp)
        have hhi_ne := bv32_ult1_add1 hi hgt
        obtain ⟨_, _, hkbv_eq, hs_bv, hpos_s, hneg_s, hsum_nz⟩ :=
          bv_hi_bfind_bounds sum hi kbv (bv64_hi_eq sum) rfl hhi_ne.1 hhi_ne.2
        have hsh_eq : shifted = sum <<< (k - 1) := by
          dsimp [shifted]; unfold ptxShl64
          rw [hs_bv, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
        obtain ⟨_, _, hsign_eq, hnorm⟩ :=
          bv_hi_bfind_shift sum hi k (bv64_hi_eq sum) hk1 hk31 hpos_s hneg_s hsum_nz
        rw [← hsh_eq] at hsign_eq hnorm
        have hptx_tie : ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32 = false := by
          rw [bv_add_round65_tie, htie_f]
        have hmRaw_eq :
            (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
              (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
            (ptxCvtU64U32 ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
              (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) =
            (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64 := by
          rw [hsign_eq]; exact bv_add_round65_raw shifted hnorm
        have heOut_match : ExpMatchesF32 (.finite (eb + 3 - (k : Int)))
            (ptxAddF32 (ptxSubF32 (ptxMaxNaNF32 ae be) 0x4B400000#32) (0x4B400003#32 - kbv)) := by
          rw [hkbv_eq]; exact expMatchesF32_add_exp_update hemax heb_ok.1 heb_ok.2 hk1 hk31
        have hres : res = (mRaw, ptxAddF32 (ptxSubF32 (ptxMaxNaNF32 ae be) 0x4B400000#32) (0x4B400003#32 - kbv)) := by
          rw [hbody, hp2, heok_eq, heok_t]; simp only [↓reduceIte]
          exact ptxAddBody_fast_noTie a.m ae b.m be b.m a.m aligned sum shifted mRaw _ _ hi kbv _ fb
            rfl rfl rfl rfl hgt hptx_tie hmRaw_eq
        rw [hres]
        refine ⟨⟨mRaw, .finite (eb + 3 - (k : Int))⟩,
                hvalid_out, ⟨rfl, heOut_match⟩, Or.inr ?_⟩
        rw [spec_add_negInf_finite ha hb hea heb]
        have hrb1 := roundBits_ufp64_exact hvalid_out
        have hb_eq : (⟨b.m, .finite eb⟩ : Ufp64) = b := by cases b; simp only [Ufp64.mk.injEq, true_and]; exact heb.symm
        have hb' : (⟨b.m, .finite eb⟩ : Ufp64).Valid := by rw [hb_eq]; exact hb
        have hrb2 := roundBits_ufp64_exact hb'
        rw [← hrb1, hval_eq, hrb2, hb_eq]
      · have heok_f : (Exp.finite eb).absLt 1022 = false := by
          unfold Exp.absLt; simp only [decide_eq_false_iff_not]; omega
        have hres : res = fb a.m ae b.m be := by
          rw [hbody, heok_eq, heok_f]
          exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
        rw [hres]
        exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
  | finite ea =>
    cases heb : b.exp with
    | nan =>
      have hmax : a.exp.maxNaN b.exp = .nan := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      have hres : res = fb a.m ae b.m be := by
        rw [hbody, heok_eq, show Exp.nan.absLt 1022 = false from rfl]
        exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
      rw [hres]
      exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
    | posInf =>
      have hmax : a.exp.maxNaN b.exp = .posInf := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      have hres : res = fb a.m ae b.m be := by
        rw [hbody, heok_eq, show Exp.posInf.absLt 1022 = false from rfl]
        exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
      rw [hres]
      exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
    | negInf =>
      -- finite ea + negInf
      have hmax : a.exp.maxNaN b.exp = .finite ea := by rw [hea, heb]; rfl
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      by_cases hea_ok : -1021 ≤ ea ∧ ea ≤ 1021
      · have heok_t : (Exp.finite ea).absLt 1022 = true := by
          unfold Exp.absLt; simp only [decide_eq_true_eq]; omega
        have hp2 : ptxSetpLtF32 ae be = false := by
          rw [expMatchesF32_lt hae hbe, hea, heb]; rfl
        have hr6 : ExpMatchesF32 .posInf (ptxSubF32 ae be) :=
          expMatchesF32_sub_finite_negInf (by rwa [hea] at hae) (by rwa [heb] at hbe)
        have hr5 : ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32 = 0x7F800000#32 :=
          expMatchesF32_shiftCount_inf hr6 (Or.inl rfl)
        have hal_eq : ptxShrS64' b.m (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32) =
            if b.m.msb then 0xFFFFFFFFFFFFFFFF#64 else 0#64 := by
          rw [hr5]; exact bv64_shr_7f800000 b.m
        have ha_v := ha; rw [Ufp64.Valid, hea] at ha_v
        let aligned := ptxShrS64' b.m (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32)
        let sum := a.m + aligned
        let hi := ptxCvtU32U64 (ptxShrU64 sum 0x20#32)
        let kbv := ptxBfindShiftamtS32 hi
        let k := kbv.toNat
        let shifted := ptxShl64 sum (kbv + 0xFFFFFFFF#32)
        let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
        obtain ⟨hgt, htie_f, hk1, hk31, hvalid_out, hval_eq⟩ :=
          add_finite_plus_zero_step a.m ea aligned sum shifted mRaw hi kbv
            rfl rfl rfl rfl rfl
            ha_v.1 ha_v.2.1 ha_v.2.2.1 hea_ok.1 hea_ok.2
            (by dsimp [aligned]; rw [hal_eq]; cases b.m.msb <;> simp)
        have hhi_ne := bv32_ult1_add1 hi hgt
        obtain ⟨_, _, hkbv_eq, hs_bv, hpos_s, hneg_s, hsum_nz⟩ :=
          bv_hi_bfind_bounds sum hi kbv (bv64_hi_eq sum) rfl hhi_ne.1 hhi_ne.2
        have hsh_eq : shifted = sum <<< (k - 1) := by
          dsimp [shifted]; unfold ptxShl64
          rw [hs_bv, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
        obtain ⟨_, _, hsign_eq, hnorm⟩ :=
          bv_hi_bfind_shift sum hi k (bv64_hi_eq sum) hk1 hk31 hpos_s hneg_s hsum_nz
        rw [← hsh_eq] at hsign_eq hnorm
        have hptx_tie : ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32 = false := by
          rw [bv_add_round65_tie, htie_f]
        have hmRaw_eq :
            (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
              (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
            (ptxCvtU64U32 ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
              (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) =
            (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64 := by
          rw [hsign_eq]; exact bv_add_round65_raw shifted hnorm
        have heOut_match : ExpMatchesF32 (.finite (ea + 3 - (k : Int)))
            (ptxAddF32 (ptxSubF32 (ptxMaxNaNF32 ae be) 0x4B400000#32) (0x4B400003#32 - kbv)) := by
          rw [hkbv_eq]; exact expMatchesF32_add_exp_update hemax hea_ok.1 hea_ok.2 hk1 hk31
        have hres : res = (mRaw, ptxAddF32 (ptxSubF32 (ptxMaxNaNF32 ae be) 0x4B400000#32) (0x4B400003#32 - kbv)) := by
          rw [hbody, hp2, heok_eq, heok_t]; simp only [Bool.false_eq_true, ↓reduceIte]
          exact ptxAddBody_fast_noTie a.m ae b.m be a.m b.m aligned sum shifted mRaw _ _ hi kbv _ fb
            rfl rfl rfl rfl hgt hptx_tie hmRaw_eq
        rw [hres]
        refine ⟨⟨mRaw, .finite (ea + 3 - (k : Int))⟩,
                hvalid_out, ⟨rfl, heOut_match⟩, Or.inr ?_⟩
        rw [spec_add_finite_negInf ha hb hea heb]
        have hrb1 := roundBits_ufp64_exact hvalid_out
        have ha_eq : (⟨a.m, .finite ea⟩ : Ufp64) = a := by cases a; simp only [Ufp64.mk.injEq, true_and]; exact hea.symm
        have ha' : (⟨a.m, .finite ea⟩ : Ufp64).Valid := by rw [ha_eq]; exact ha
        have hrb2 := roundBits_ufp64_exact ha'
        rw [← hrb1, hval_eq, hrb2, ha_eq]
      · have heok_f : (Exp.finite ea).absLt 1022 = false := by
          unfold Exp.absLt; simp only [decide_eq_false_iff_not]; omega
        have hres : res = fb a.m ae b.m be := by
          rw [hbody, heok_eq, heok_f]
          exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
        rw [hres]
        exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
    | finite eb =>
      -- finite ea + finite eb
      let eBig : Int := if ea < eb then eb else ea
      let eSmall : Int := if ea < eb then ea else eb
      let bigM : BitVec 64 := if ea < eb then b.m else a.m
      let smallM : BitVec 64 := if ea < eb then a.m else b.m
      have hmax : a.exp.maxNaN b.exp = .finite eBig := by
        rw [hea, heb]; unfold Exp.maxNaN; dsimp [eBig]; congr 1; omega
      rw [hmax] at hemax heok_eq
      have hneu := expMatchesF32_maxNaN_not_negInf hemax (by simp)
      by_cases hebig_ok : -1021 ≤ eBig ∧ eBig ≤ 1021
      · have heok_t : (Exp.finite eBig).absLt 1022 = true := by
          unfold Exp.absLt; simp only [decide_eq_true_eq]; omega
        have ha_v := ha; rw [Ufp64.Valid, hea] at ha_v
        have hb_v := hb; rw [Ufp64.Valid, heb] at hb_v
        have hp2 : ptxSetpLtF32 ae be = decide (ea < eb) := by
          rw [expMatchesF32_lt hae hbe, hea, heb]; rfl
        have hbigM_eq : (if ptxSetpLtF32 ae be then b.m else a.m) = bigM := by
          rw [hp2]; dsimp [bigM]; by_cases h : ea < eb <;> simp [h]
        have hsmallM_eq : (if ptxSetpLtF32 ae be then a.m else b.m) = smallM := by
          rw [hp2]; dsimp [smallM]; by_cases h : ea < eb <;> simp [h]
        have hr6 : ExpMatchesF32 (.finite (ea - eb)) (ptxSubF32 ae be) :=
          expMatchesF32_sub_finite (by rwa [hea] at hae) (by rwa [heb] at hbe) (by omega)
        have hd_eq : (ea - eb).natAbs = (eBig - eSmall).toNat := by
          dsimp [eBig, eSmall]; split <;> omega
        have hr5 : ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32 =
            BitVec.ofNat 32 (eBig - eSmall).toNat := by
          rw [← hd_eq]; exact expMatchesF32_shiftCount_finite hr6 (by omega)
        have hr5_nat : (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32).toNat =
            (eBig - eSmall).toNat := by
          rw [hr5, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by dsimp [eBig, eSmall]; split <;> omega)]
        have hal_eq : ptxShrS64' smallM (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32) =
            smallM.sshiftRight (eBig - eSmall).toNat := by
          unfold ptxShrS64'; rw [hr5_nat]
        have hdge8 : ptxSetpGeuF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x41000000#32 =
            decide (8 ≤ (eBig - eSmall).toNat) := by
          have habs : ExpMatchesF32 (.finite ((ea - eb).natAbs : Int)) (ptxAbsF32 (ptxSubF32 ae be)) :=
            expMatchesF32_abs hr6
          rw [expMatchesF32_geu habs expMatchesF32_8]
          unfold Exp.lt
          by_cases h8 : 8 ≤ (eBig - eSmall).toNat
          · have hlt : ¬ (((ea - eb).natAbs : Int) < 8) := by omega
            simp [hlt, h8]
          · have hlt : ((ea - eb).natAbs : Int) < 8 := by omega
            simp [hlt, h8]
        have hbig_lo : 2 ^ 60 ≤ bigM.toInt.natAbs := by dsimp [bigM]; split; exact hb_v.1; exact ha_v.1
        have hbig_hi : bigM.toInt.natAbs ≤ 2 ^ 61 := by dsimp [bigM]; split; exact hb_v.2.1; exact ha_v.2.1
        have hbig_low : (bigM &&& 0xFF#64) = 0#64 := by dsimp [bigM]; split; exact hb_v.2.2.1; exact ha_v.2.2.1
        have hsm_lo : 2 ^ 60 ≤ smallM.toInt.natAbs := by dsimp [smallM]; split; exact ha_v.1; exact hb_v.1
        have hsm_hi : smallM.toInt.natAbs ≤ 2 ^ 61 := by dsimp [smallM]; split; exact ha_v.2.1; exact hb_v.2.1
        have hsm_low : (smallM &&& 0xFF#64) = 0#64 := by dsimp [smallM]; split; exact ha_v.2.2.1; exact hb_v.2.2.1
        have hsm_sub : eSmall < -1022 → (2 ^ (-1014 - eSmall).toNat : Nat) ∣ smallM.toInt.natAbs := by
          dsimp [eSmall, smallM]; split; exact ha_v.2.2.2.2.2.2; exact hb_v.2.2.2.2.2.2
        have hle_e : eSmall ≤ eBig := by dsimp [eSmall, eBig]; split <;> omega
        have hsm_eb : -1075 ≤ eSmall := by dsimp [eSmall]; split <;> omega
        have hq_comm :
            (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) + (b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60) =
            (bigM.toInt : Rat) * (2 : Rat) ^ (eBig - 60) + (smallM.toInt : Rat) * (2 : Rat) ^ (eSmall - 60) := by
          dsimp [bigM, smallM, eBig, eSmall]; split; exact Rat.add_comm _ _; rfl
        -- Rewrite hbody arguments once before splitting on hiOk:
        rw [hbigM_eq, hsmallM_eq, hal_eq, hdge8, heok_eq, heok_t] at hbody
        -- Case split on hiOk = ptxSetpGtU32 (hi + 1) 1:
        let aligned := smallM.sshiftRight (eBig - eSmall).toNat
        let sum := bigM + aligned
        cases hgt : ptxSetpGtU32 (ptxCvtU32U64 (ptxShrU64 sum 0x20#32) + 0x1#32) 0x1#32 with
        | false =>
          -- Either exact cancellation (sum == 0 → +0.0) or fallback!
          have hres : res = (if ptxSetpEq64 sum 0x0#64
              then (0x1000000000000000#64, 0xFF800000#32) else fb a.m ae b.m be) := by
            rw [hbody]
            exact ptxAddBody_hiOk_false _ _ _ _ _ _ _ _ _ _ _ hneu hgt
          rw [hres]
          by_cases hsum0 : ptxSetpEq64 sum 0x0#64 = true
          · simp only [hsum0, ↓reduceIte]
            have hsum_eq0 : sum = 0#64 := by unfold ptxSetpEq64 at hsum0; simpa using hsum0
            -- Prove qExact = 0 (sum == 0 forces d ≤ 1 ⇒ exact shift ⇒ a.rat + b.rat = 0!)
            obtain ⟨_, hsm_dec, hrem_nn, hrem_lt, hal_lo, hal_hi, _, _⟩ :=
              bv_aligned_spec smallM (eBig - eSmall).toNat (by omega) (by omega) (by omega)
            have hsum_int : sum.toInt = bigM.toInt + (smallM.sshiftRight (eBig - eSmall).toNat).toInt := by
              dsimp [sum, aligned]; rw [BitVec.toInt_add, Int.bmod_eq_of_le (by omega) (by omega)]
            have hsum_int0 : sum.toInt = 0 := by rw [hsum_eq0]; rfl
            have hal_eq_neg : (smallM.sshiftRight (eBig - eSmall).toNat).toInt = -bigM.toInt := by omega
            have hd_le1 : (eBig - eSmall).toNat ≤ 1 := by
              by_cases hd2 : 2 ≤ (eBig - eSmall).toNat
              · have hpow4 : (4 : Int) ≤ (2 ^ (eBig - eSmall).toNat : Int) := by
                  have : 2 ^ 2 ≤ 2 ^ (eBig - eSmall).toNat := Nat.pow_le_pow_right (by decide) hd2
                  have hc : ((2 ^ (eBig - eSmall).toNat : Nat) : Int) = (2 ^ (eBig - eSmall).toNat : Int) := by
                    rw [Int.natCast_pow]; rfl
                  omega
                have hal_b : -(2 ^ 59 : Int) ≤ (smallM.sshiftRight (eBig - eSmall).toNat).toInt ∧
                    (smallM.sshiftRight (eBig - eSmall).toNat).toInt ≤ 2 ^ 59 := by
                  constructor
                  · by_cases hok : -(2 ^ 59 : Int) ≤ (smallM.sshiftRight (eBig - eSmall).toNat).toInt
                    · exact hok
                    · have h1 := Int.mul_le_mul_of_nonneg_right
                        (by omega : (smallM.sshiftRight (eBig - eSmall).toNat).toInt ≤ -(2 ^ 59 : Int) - 1)
                        (by omega : (0 : Int) ≤ (2 ^ (eBig - eSmall).toNat : Int))
                      have h2 := Int.mul_le_mul_of_nonpos_left (by omega : -(2 ^ 59 : Int) ≤ 0) hpow4
                      rw [Int.sub_mul, Int.one_mul] at h1; omega
                  · by_cases hok : (smallM.sshiftRight (eBig - eSmall).toNat).toInt ≤ 2 ^ 59
                    · exact hok
                    · have h1 := Int.mul_le_mul_of_nonneg_right
                        (by omega : (2 ^ 59 : Int) + 1 ≤ (smallM.sshiftRight (eBig - eSmall).toNat).toInt)
                        (by omega : (0 : Int) ≤ (2 ^ (eBig - eSmall).toNat : Int))
                      have h2 := Int.mul_le_mul_of_nonneg_left hpow4 (by omega : (0 : Int) ≤ (2 ^ 59 : Int))
                      rw [Int.add_mul, Int.one_mul] at h1; omega
                omega
              · omega
            have hrem0 : smallM.toInt % (2 ^ (eBig - eSmall).toNat : Int) = 0 := by
              have hsm_dvd : 256 ∣ smallM.toInt.natAbs := (ufp64_low8_zero_iff smallM).mp hsm_low
              have h1 : (eBig - eSmall).toNat = 0 ∨ (eBig - eSmall).toNat = 1 := by omega
              rcases h1 with h0 | h1'
              · rw [h0]; omega
              · rw [h1']; omega
            have hq0 : (a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60) +
                (b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60) = 0 := by
              rw [hq_comm]
              have h1 : (eBig - eSmall).toNat = 0 ∨ (eBig - eSmall).toNat = 1 := by omega
              rcases h1 with h0 | h1'
              · have heq_e : eSmall = eBig := by omega
                rw [h0] at hsm_dec hrem0 hal_eq_neg
                have hsm_neg : smallM.toInt = -bigM.toInt := by omega
                rw [heq_e, hsm_neg, Rat.intCast_neg]; exact rat_neg_cancel1
              · have heq_e : eBig - 60 = (eSmall - 60) + (1 : Int) := by omega
                rw [h1'] at hsm_dec hrem0 hal_eq_neg
                have hsm_neg : smallM.toInt = -bigM.toInt * 2 := by omega
                rw [heq_e, RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                    show (2 : Rat) ^ (1 : Int) = 2 from rfl, hsm_neg,
                    Rat.intCast_mul, Rat.intCast_neg]; exact rat_neg_cancel2
            have hv0 : (⟨0x1000000000000000#64, .negInf⟩ : Ufp64).Valid := by
              unfold Ufp64.Valid; decide
            refine ⟨⟨0x1000000000000000#64, .negInf⟩, hv0, ⟨rfl, rfl⟩, Or.inr ?_⟩
            have hspec0 := spec_add_finite_finite ha hb hea heb
            dsimp only at hspec0
            rw [ufp64ToDouble_negInf hv0 rfl, hspec0]
            simp only [hq0, ↓reduceIte]
            rfl
          · have hsum0_f : ptxSetpEq64 sum 0x0#64 = false := Bool.eq_false_iff.mpr hsum0
            rw [hsum0_f]; simp only [Bool.false_eq_true, ↓reduceIte]
            exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
        | true =>
          -- Fast path (both non-tie and tie+sticky)!
          let hi := ptxCvtU32U64 (ptxShrU64 sum 0x20#32)
          let kbv := ptxBfindShiftamtS32 hi
          let k := kbv.toNat
          let shifted := ptxShl64 sum (kbv + 0xFFFFFFFF#32)
          let mRaw := (((shifted.signExtend 65 + 0x200#65).sshiftRight 10) <<< 8).truncate 64
          let mRne := mRaw &&& 0xFFFFFFFFFFFFFEFF#64
          obtain ⟨hk1, hk31, hq_nz, hvalid_out, hrb_out⟩ :=
            add_finite_finite_core bigM smallM eBig eSmall aligned sum shifted mRaw mRne hi kbv
              rfl rfl rfl rfl rfl rfl rfl
              hbig_lo hbig_hi hbig_low hsm_lo hsm_hi hsm_low hsm_sub
              hebig_ok.1 hebig_ok.2 hle_e hsm_eb hgt
          have hhi_ne := bv32_ult1_add1 hi hgt
          obtain ⟨_, _, hkbv_eq, hs_bv, hpos_s, hneg_s, hsum_nz⟩ :=
            bv_hi_bfind_bounds sum hi kbv (bv64_hi_eq sum) rfl hhi_ne.1 hhi_ne.2
          have hsh_eq : shifted = sum <<< (k - 1) := by
            dsimp [shifted]; unfold ptxShl64
            rw [hs_bv, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
          obtain ⟨_, _, hsign_eq, hnorm⟩ :=
            bv_hi_bfind_shift sum hi k (bv64_hi_eq sum) hk1 hk31 hpos_s hneg_s hsum_nz
          rw [← hsh_eq] at hsign_eq hnorm
          have hsum_ne0 : ptxSetpEq64 sum 0x0#64 = false := by
            unfold ptxSetpEq64; simp only [beq_eq_false_iff_ne]
            intro h; apply hsum_nz; rw [h]; rfl
          have hptx_tie : ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32 =
              (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) :=
            bv_add_round65_tie shifted
          have hmRaw_eq :
              (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
                (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
              (ptxCvtU64U32 ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
                (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) = mRaw := by
            rw [hsign_eq]; exact bv_add_round65_raw shifted hnorm
          have hmRne_ite_eq :
              (ptxShl64 (ptxCvtU64U32 (ptxShfRClamp (ptxMov64Hi (shifted + 0x200#64))
                (ptxShrS32' hi 0x1F#32) 0x2#32)) 0x20#32) |||
              (ptxCvtU64U32 (if ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32
                then ((ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
                  (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32) &&& 0xFFFFFE00#32
                else (ptxShfRClamp (ptxCvtU32U64 (shifted + 0x200#64))
                  (ptxMov64Hi (shifted + 0x200#64)) 0x2#32) &&& 0xFFFFFF00#32)) =
              if ptxSetpEq32 ((ptxCvtU32U64 (shifted + 0x200#64)) &&& 0x3FF#32) 0x0#32
              then mRne else mRaw := by
            rw [hsign_eq]; exact bv_add_round65_rne shifted hnorm
          have heOut_match : ExpMatchesF32 (.finite (eBig + 3 - (k : Int)))
              (ptxAddF32 (ptxSubF32 (ptxMaxNaNF32 ae be) 0x4B400000#32) (0x4B400003#32 - kbv)) := by
            rw [hkbv_eq]; exact expMatchesF32_add_exp_update hemax hebig_ok.1 hebig_ok.2 hk1 hk31
          have hshl_sticky :
              ptxSetpEq64 (ptxShl64 aligned
                (ptxMulF32 (ptxAbsF32 (ptxSubF32 ae be)) 0x00000001#32)) smallM =
              ((aligned <<< (eBig - eSmall).toNat) == smallM) := by
            unfold ptxSetpEq64 ptxShl64; rw [hr5_nat]
          have hspec_add := spec_add_finite_finite ha hb hea heb
          dsimp only at hspec_add
          rw [hq_comm] at hspec_add
          simp only [hq_nz, ↓reduceIte] at hspec_add
          have hres : res =
              (if ((((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) &&
                   (decide (8 ≤ (eBig - eSmall).toNat) && !((aligned <<< (eBig - eSmall).toNat) == smallM)))
               then mRaw
               else if (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65) then mRne else mRaw,
               ptxAddF32 (ptxSubF32 (ptxMaxNaNF32 ae be) 0x4B400000#32) (0x4B400003#32 - kbv)) := by
            rw [hbody]
            exact ptxAddBody_fast_general a.m ae b.m be bigM smallM aligned sum shifted mRaw mRne _ _ hi kbv
              (decide (8 ≤ (eBig - eSmall).toNat))
              (((shifted.signExtend 65 + 0x200#65) &&& 0x3FF#65) == 0#65)
              ((aligned <<< (eBig - eSmall).toNat) == smallM)
              fb rfl rfl rfl rfl hneu hgt hsum_ne0 hptx_tie hshl_sticky hmRaw_eq hmRne_ite_eq
          rw [hres]
          refine ⟨⟨_, .finite (eBig + 3 - (k : Int))⟩, hvalid_out, ⟨rfl, heOut_match⟩, Or.inr ?_⟩
          rw [hspec_add, hrb_out]
      · have heok_f : (Exp.finite eBig).absLt 1022 = false := by
          unfold Exp.absLt; simp only [decide_eq_false_iff_not]; omega
        have hres : res = fb a.m ae b.m be := by
          rw [hbody, heok_eq, heok_f]
          exact ptxAddBody_eOk_false_neu _ _ _ _ _ _ _ _ _ _ _ hneu
        rw [hres]
        exact ufp64_valid_fallback_result a b ha hb a.m ae b.m be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb

/-! ## Top-level theorem: `ptx_ufp64_sub_correct` (corollary via `ptx_ufp64_add`) -/

private theorem ptx_ufp64_sub_eq_add (am : BitVec 64) (ae : BitVec 32)
    (bm : BitVec 64) (be : BitVec 32)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32) :
    ptx_ufp64_sub am ae bm be fb = ptx_ufp64_add am ae (-bm) be fb := by
  simp only [ptx_ufp64_sub, ptx_ufp64_add, BitVec.xor_comm am (-bm)]

private theorem ufp64_neg_valid {b : Ufp64} (hb : b.Valid) :
    (⟨-b.m, b.exp⟩ : Ufp64).Valid := by
  have hneg_abs : ∀ m : BitVec 64, 2 ^ 60 ≤ m.toInt.natAbs → m.toInt.natAbs ≤ 2 ^ 61 →
      (-m).toInt.natAbs = m.toInt.natAbs := by
    intro m h1 h2
    have h1' := BitVec.toInt_eq_toNat_cond m
    have h2' := BitVec.toInt_eq_toNat_cond (-m)
    rw [BitVec.toNat_neg] at h2'
    have hlt := m.isLt
    split at h1' <;> split at h2' <;> omega
  cases he : b.exp with
  | nan => trivial
  | negInf =>
    rw [Ufp64.Valid, he] at hb; unfold Ufp64.Valid; dsimp only
    have habs := hneg_abs b.m hb.1 hb.2.1
    exact ⟨by omega, by omega,
      (ufp64_low8_zero_iff (-b.m)).mpr (by rw [habs]; exact (ufp64_low8_zero_iff b.m).mp hb.2.2)⟩
  | posInf =>
    rw [Ufp64.Valid, he] at hb; unfold Ufp64.Valid; dsimp only
    have habs := hneg_abs b.m hb.1 hb.2.1
    exact ⟨by omega, by omega,
      (ufp64_low8_zero_iff (-b.m)).mpr (by rw [habs]; exact (ufp64_low8_zero_iff b.m).mp hb.2.2)⟩
  | finite e =>
    rw [Ufp64.Valid, he] at hb; unfold Ufp64.Valid; dsimp only
    have habs := hneg_abs b.m hb.1 hb.2.1
    refine ⟨by omega, by omega,
      (ufp64_low8_zero_iff (-b.m)).mpr (by rw [habs]; exact (ufp64_low8_zero_iff b.m).mp hb.2.2.1),
      hb.2.2.2.1, hb.2.2.2.2.1,
      fun h => by rw [habs]; exact hb.2.2.2.2.2.1 h,
      fun h => by rw [habs]; exact hb.2.2.2.2.2.2 h⟩

private theorem ufp64ToDouble_neg_bitsEq {b : Ufp64} (hb : b.Valid) :
    bitsEq (ufp64ToDouble ⟨-b.m, b.exp⟩) (Spec.neg Format.binary64 (ufp64ToDouble b)) := by
  have hmsb_neg : ∀ m : BitVec 64, 2 ^ 60 ≤ m.toInt.natAbs → m.toInt.natAbs ≤ 2 ^ 61 →
      (-m).msb = !m.msb ∧ (-m).toInt = -m.toInt := by
    intro m h1 h2
    have h1' := BitVec.toInt_eq_toNat_cond m
    have h2' := BitVec.toInt_eq_toNat_cond (-m)
    rw [BitVec.toNat_neg] at h2'
    have hlt := m.isLt
    have hti : (-m).toInt = -m.toInt := by split at h1' <;> split at h2' <;> omega
    refine ⟨?_, hti⟩
    rw [BitVec.msb_eq_toInt, BitVec.msb_eq_toInt, hti]
    by_cases hn : m.toInt < 0
    · have hp : ¬ (-m.toInt < 0) := by omega
      simp only [hn, hp, decide_true, decide_false]; rfl
    · have hp : -m.toInt < 0 := by omega
      simp only [hn, hp, decide_true, decide_false]; rfl
  have hv_neg := ufp64_neg_valid hb
  cases he : b.exp with
  | nan =>
    have h1 : ufp64ToDouble (⟨-b.m, .nan⟩ : Ufp64) = b64QNaN := ufp64ToDouble_nan rfl
    rw [ufp64ToDouble_nan he, h1]
    exact Or.inl ⟨b64QNaN_isNaN, by unfold Spec.neg Bits.isNaN; rw [decode_eq_decodeFields]; decide⟩
  | negInf =>
    have hb_v := hb; rw [Ufp64.Valid, he] at hb_v
    obtain ⟨hmsb, _⟩ := hmsb_neg b.m hb_v.1 hb_v.2.1
    rw [he] at hv_neg
    rw [ufp64ToDouble_negInf hv_neg rfl, ufp64ToDouble_negInf hb he]
    dsimp only; rw [hmsb, b64_zero_bits, b64_zero_bits]
    exact Or.inr (by cases b.m.msb <;> rfl)
  | posInf =>
    have hb_v := hb; rw [Ufp64.Valid, he] at hb_v
    obtain ⟨hmsb, _⟩ := hmsb_neg b.m hb_v.1 hb_v.2.1
    rw [he] at hv_neg
    rw [ufp64ToDouble_posInf hv_neg rfl, ufp64ToDouble_posInf hb he]
    dsimp only; rw [hmsb, b64_inf_bits, b64_inf_bits]
    exact Or.inr (by cases b.m.msb <;> rfl)
  | finite e =>
    have hb_v := hb; rw [Ufp64.Valid, he] at hb_v
    obtain ⟨_, hti⟩ := hmsb_neg b.m hb_v.1 hb_v.2.1
    have hrb1 := roundBits_ufp64_exact (by cases b; simp_all : (⟨-b.m, .finite e⟩ : Ufp64).Valid)
    have hrb2 := roundBits_ufp64_exact (by cases b; simp_all : (⟨b.m, .finite e⟩ : Ufp64).Valid)
    have hq_ne : (b.m.toInt : Rat) * (2 : Rat) ^ (e - 60) ≠ 0 := by
      intro hz
      have hpos : (0 : Rat) < (2 : Rat) ^ (e - 60) := RoundInterval.zpow_pos' (by decide) _
      rcases Rat.mul_eq_zero.mp hz with hm0 | hp0
      · have : b.m.toInt = 0 := Rat.intCast_inj.mp hm0; omega
      · exact Rat.ne_of_gt hpos hp0
    have hneg_rb := RoundInterval.roundBits_ne_neg Format.binary64_wf hq_ne
    rw [hti, Rat.intCast_neg, Rat.neg_mul, hneg_rb, hrb2] at hrb1
    exact Or.inr (by cases b; simp_all)

private theorem spec_sub_eq_add_neg (x y : F64Bits) :
    bitsEq
      (Spec.sub cudaPolicy Format.binary64 .nearestEven x y).1
      (Spec.add cudaPolicy Format.binary64 .nearestEven x (Spec.neg Format.binary64 y)).1 := by
  have hneg_dec : ∀ v : F64Bits,
      decode (f := Format.binary64) (Spec.neg Format.binary64 v) =
        match decode (f := Format.binary64) v with
        | .finite s be m => .finite (!s) be m
        | .inf s => .inf (!s)
        | .nan s m => .nan (!s) m := by
    intro v
    have hdec : ∀ w : F64Bits, decode (f := Format.binary64) w = decodeFields (f := Format.binary64) w :=
      fun w => congrFun (congrFun decode_eq_decodeFields Format.binary64) w
    rw [hdec (Spec.neg Format.binary64 v), hdec v]
    unfold decodeFields Spec.neg Bits.sign Bits.bexp Bits.frac Bits.signMask
    have hsign : ((v ^^^ 0x8000000000000000#64).toNat / 2 ^ 63 % 2 == 1) =
        !(v.toNat / 2 ^ 63 % 2 == 1) := by
      have hbv : ∀ w : BitVec 64,
          ((w ^^^ 0x8000000000000000#64) >>> 63 == 1#64) = !((w >>> 63) == 1#64) := by bv_decide
      have hw := hbv v
      have hsh : ∀ w : BitVec 64, (w.toNat / 2 ^ 63 % 2 == 1) = (w >>> 63 == 1#64) := by
        intro w
        have hlt := w.isLt
        have hnat : (w >>> 63).toNat = w.toNat / 2 ^ 63 := by
          rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
        by_cases h0 : w.toNat / 2 ^ 63 = 1
        · have : w >>> 63 = 1#64 := by apply BitVec.eq_of_toNat_eq; rw [hnat, h0]; rfl
          simp [h0, this]
        · have h0' : w.toNat / 2 ^ 63 = 0 := by omega
          have : w >>> 63 ≠ 1#64 := by
            intro heq; have h1 := congrArg BitVec.toNat heq
            rw [hnat, show (1#64).toNat = 1 from rfl] at h1; omega
          simp [h0', this]
      rw [hsh, hsh]; exact hw
    have hbexp : (v ^^^ 0x8000000000000000#64).toNat / 2 ^ 52 % 2 ^ 11 =
        v.toNat / 2 ^ 52 % 2 ^ 11 := by
      have hbv : ∀ w : BitVec 64,
          (((w ^^^ 0x8000000000000000#64) >>> 52) &&& 0x7FF#64) = ((w >>> 52) &&& 0x7FF#64) := by bv_decide
      have hw := congrArg BitVec.toNat (hbv v)
      simp only [BitVec.toNat_and, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow,
        show (0x7FF#64).toNat = 2 ^ 11 - 1 from by decide, Nat.and_two_pow_sub_one_eq_mod] at hw
      exact hw
    have hfrac : (v ^^^ 0x8000000000000000#64).toNat % 2 ^ 52 =
        v.toNat % 2 ^ 52 := by
      have hbv : ∀ w : BitVec 64,
          ((w ^^^ 0x8000000000000000#64) &&& 0x000FFFFFFFFFFFFF#64) = (w &&& 0x000FFFFFFFFFFFFF#64) := by bv_decide
      have hw := congrArg BitVec.toNat (hbv v)
      simp only [BitVec.toNat_and, show (0x000FFFFFFFFFFFFF#64).toNat = 2 ^ 52 - 1 from by decide,
        Nat.and_two_pow_sub_one_eq_mod] at hw
      exact hw
    change (let s := ((v ^^^ 0x8000000000000000#64).toNat / 2 ^ 63 % 2 == 1)
            let be := (v ^^^ 0x8000000000000000#64).toNat / 2 ^ 52 % 2 ^ 11
            let m := (v ^^^ 0x8000000000000000#64).toNat % 2 ^ 52
            (if be = 2047 then if m = 0 then Value.inf s else Value.nan s m else Value.finite s be m : Value Format.binary64)) =
           (match (let s := (v.toNat / 2 ^ 63 % 2 == 1)
                   let be := v.toNat / 2 ^ 52 % 2 ^ 11
                   let m := v.toNat % 2 ^ 52
                   (if be = 2047 then if m = 0 then Value.inf s else Value.nan s m else Value.finite s be m : Value Format.binary64)) with
            | Value.finite s be m => Value.finite (!s) be m
            | Value.inf s => Value.inf (!s)
            | Value.nan s m => Value.nan (!s) m)
    dsimp only
    rw [hsign, hbexp, hfrac]
    split
    · split <;> rfl
    · rfl
  have hneg_nan : Bits.isNaN (f := Format.binary64) (Spec.neg Format.binary64 y) =
      Bits.isNaN (f := Format.binary64) y := by
    unfold Bits.isNaN; rw [hneg_dec y]; cases decode (f := Format.binary64) y <;> rfl
  unfold Spec.sub Spec.add Policy.unpack2
  simp only [cudaPolicy, cudaNaNRules, hneg_nan]
  by_cases hnan : (Bits.isNaN (f := Format.binary64) x || Bits.isNaN (f := Format.binary64) y) = true
  · simp only [hnan, ↓reduceIte]
    exact Or.inl ⟨cudaPolicy_std.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf,
                  cudaPolicy_std.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf⟩
  · simp only [hnan, Bool.false_eq_true, ↓reduceIte, hneg_dec y]
    cases hx : decode (f := Format.binary64) x <;> cases hy : decode (f := Format.binary64) y
    · -- finite, finite
      rename_i s1 be1 m1 s2 be2 m2
      dsimp only
      have hneg_rat : (Value.finite (!s2) be2 m2 : Value Format.binary64).rat =
          -(Value.finite s2 be2 m2 : Value Format.binary64).rat := by
        unfold Value.rat Value.toRat? Value.signRat Value.sig Value.qexp
        cases s2 <;> simp only [Bool.not_false, Bool.not_true, Bool.false_eq_true, ↓reduceIte,
          Option.getD_some, Rat.one_mul, Rat.neg_mul, Rat.neg_neg]
      rw [hneg_rat, ← Rat.sub_eq_add_neg]; exact Or.inr rfl
    · exact Or.inr rfl
    · exfalso; unfold Bits.isNaN at hnan; rw [hy] at hnan; simp [Value.isNaN] at hnan
    · exact Or.inr rfl
    · rename_i sx sy; cases sx <;> cases sy <;> exact Or.inr rfl
    · exfalso; unfold Bits.isNaN at hnan; rw [hy] at hnan; simp [Value.isNaN] at hnan
    · exfalso; unfold Bits.isNaN at hnan; rw [hx] at hnan; simp [Value.isNaN] at hnan
    · exfalso; unfold Bits.isNaN at hnan; rw [hx] at hnan; simp [Value.isNaN] at hnan
    · exfalso; unfold Bits.isNaN at hnan; rw [hx] at hnan; simp [Value.isNaN] at hnan

/-- End-to-end IEEE-754 binary64 RNE correctness theorem for the live `nvcc -O3` lifted
PTX of `ufp64_sub`. -/
theorem ptx_ufp64_sub_correct (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (am : BitVec 64) (ae : BitVec 32) (bm : BitVec 64) (be : BitVec 32)
    (hma : Ufp64MatchesPtx a am ae) (hmb : Ufp64MatchesPtx b bm be)
    (fb : BitVec 64 → BitVec 32 → BitVec 64 → BitVec 32 → BitVec 64 × BitVec 32)
    (hfb : FallbackMatchesAdd fb) :
    let res := ptx_ufp64_sub am ae bm be fb
    ∃ r : Ufp64, r.Valid ∧ Ufp64MatchesPtx r res.1 res.2 ∧
      bitsEq (ufp64ToDouble r)
        (Spec.sub cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 := by
  obtain ⟨rfl, hae⟩ := hma
  obtain ⟨rfl, hbe⟩ := hmb
  intro res
  have hres_eq : res = ptx_ufp64_add a.m ae (-b.m) be fb := ptx_ufp64_sub_eq_add a.m ae b.m be fb
  rw [hres_eq]
  let bNeg : Ufp64 := ⟨-b.m, b.exp⟩
  have hbn_v : bNeg.Valid := ufp64_neg_valid hb
  obtain ⟨r, hr_v, hr_m, hr_eq⟩ :=
    ptx_ufp64_add_correct a bNeg ha hbn_v a.m ae (-b.m) be ⟨rfl, hae⟩ ⟨rfl, hbe⟩ fb hfb
  refine ⟨r, hr_v, hr_m, ?_⟩
  have hneg_b := ufp64ToDouble_neg_bitsEq hb
  have hsub_add := spec_sub_eq_add_neg (ufp64ToDouble a) (ufp64ToDouble b)
  rcases hneg_b with ⟨hnan1, hnan2⟩ | heq_b
  · -- Both bNeg and neg(b) are NaN ⇒ both Spec.add and Spec.sub return NaN!
    have h1 : Bits.isNaN (f := Format.binary64)
        (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble bNeg)).1 = true := by
      unfold Spec.add Policy.unpack2; simp only [cudaPolicy, cudaNaNRules]
      rw [hnan1]; simp only [Bool.or_true, ↓reduceIte]
      exact cudaPolicy_std.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf
    have h2 : Bits.isNaN (f := Format.binary64)
        (Spec.add cudaPolicy Format.binary64 .nearestEven (ufp64ToDouble a)
          (Spec.neg Format.binary64 (ufp64ToDouble b))).1 = true := by
      unfold Spec.add Policy.unpack2; simp only [cudaPolicy, cudaNaNRules]
      rw [hnan2]; simp only [Bool.or_true, ↓reduceIte]
      exact cudaPolicy_std.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf
    exact bitsEq_trans hr_eq (bitsEq_trans (Or.inl ⟨h1, h2⟩) (bitsEq_symm hsub_add))
  · rw [heq_b] at hr_eq
    exact bitsEq_trans hr_eq (bitsEq_symm hsub_add)

end Ufp64Proofs.PtxAddEquiv
