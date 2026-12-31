import Ufp64Proofs.Mul

/-!
# Bit-exactness proof for directed-rounding `ufp64` multiplication (`mul_rz`, `mul_rd`, `mul_ru`)

Models `detail/ufp64/directed.cuh` (`mul_dir<RM>`) for IEEE-754 directed rounding modes
(`.towardZero`, `.down`, `.up`) and proves:
- `ufp64MulDir_valid`: for every valid `a, b`, every `StdPolicy P`, and every directed mode
  `rm ∈ {.towardZero, .down, .up}`, `ufp64MulDir P rm a b` preserves `Valid`.
- `ufp64MulDir_correct`: `ufp64MulDir P rm a b` is bit-identical (`bitsEq`) to
  `IEEEFloat.Spec.mul P Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)`.
-/

namespace Ufp64Proofs.Directed

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul

private theorem rat_floor_div_nat {m d : Nat} (hd : 0 < d) :
    ((m : Rat) / (d : Rat)).floor = ((m / d : Nat) : Int) := by
  have hd_r : (0 : Rat) < (d : Rat) := Rat.natCast_pos.mpr hd
  have hle : (((m / d : Nat) : Int) : Rat) ≤ (m : Rat) / (d : Rat) := by
    rw [Rat.intCast_natCast,
        show ((m / d : Nat) : Rat) = ((m / d : Nat) : Rat) / ((1 : Nat) : Rat) by
          rw [Rat.div_def]; simp [show (1 : Rat)⁻¹ = 1 from Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1)],
        RoundInterval.natCast_div_le_iff (by decide : 0 < 1) hd, Nat.mul_one]
    exact Nat.div_mul_le_self m d
  have hlt : (m : Rat) / (d : Rat) < (((m / d : Nat) : Int) : Rat) + 1 := by
    rw [Rat.intCast_natCast,
        show ((m / d : Nat) : Rat) + 1 = ((m / d + 1 : Nat) : Rat) / ((1 : Nat) : Rat) by
          rw [Rat.natCast_add, Rat.div_def]; simp [show (1 : Rat)⁻¹ = 1 from Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1)],
        RoundInterval.natCast_div_lt_iff hd (by decide : 0 < 1),
        Nat.mul_one, Nat.add_mul, Nat.one_mul]
    have hdm := Nat.div_add_mod m d
    have hrm := Nat.mod_lt m hd
    rw [Nat.mul_comm d (m / d)] at hdm
    omega
  have h1 := Rat.le_floor_iff.mpr hle
  have h2 := Rat.floor_le ((m : Rat) / (d : Rat))
  have h3 : (((m : Rat) / (d : Rat)).floor : Rat) < (((m / d : Nat) : Int) + 1 : Int) := by
    rw [Rat.intCast_add, Rat.intCast_one]; grind
  have h4 : ((m : Rat) / (d : Rat)).floor < ((m / d : Nat) : Int) + 1 := by exact_mod_cast h3
  omega

private theorem rat_mul_lt_mul_right {a b c : Rat} (hab : a < b) (hc : 0 < c) : a * c < b * c := by
  have h1 : 0 < (b - a) * c := Rat.mul_pos (by grind) hc
  have h2 : (b - a) * c = b * c - a * c := by grind
  rw [h2] at h1; grind

private theorem rat_mul_le_mul_right {a b c : Rat} (hab : a ≤ b) (hc : 0 ≤ c) : a * c ≤ b * c := by
  have h1 : 0 ≤ (b - a) * c := Rat.mul_nonneg (by grind) hc
  have h2 : (b - a) * c = b * c - a * c := by grind
  rw [h2] at h1; grind

private theorem rat_div_mul_cancel_pos {a b : Rat} (hb : 0 < b) : (a / b) * b = a :=
  Rat.div_mul_cancel (Rat.ne_of_gt hb)

private theorem rat_mul_div_cancel_pos {a b : Rat} (hb : 0 < b) : (a * b) / b = a :=
  Rat.mul_div_cancel (Rat.ne_of_gt hb)

private theorem rat_div_lt_div_right {a b c : Rat} (hab : a < b) (hc : 0 < c) : a / c < b / c := by
  rw [Rat.div_def, Rat.div_def]
  exact rat_mul_lt_mul_right hab (Rat.inv_pos.mpr hc)

private theorem rat_div_le_div_right {a b c : Rat} (hab : a ≤ b) (hc : 0 < c) : a / c ≤ b / c := by
  rw [Rat.div_def, Rat.div_def]
  exact rat_mul_le_mul_right hab (Rat.le_of_lt (Rat.inv_pos.mpr hc))

private theorem rat_div_lt_iff {a b c : Rat} (hc : 0 < c) : a / c < b ↔ a < b * c := by
  constructor
  · intro h; have := rat_mul_lt_mul_right h hc; rwa [rat_div_mul_cancel_pos hc] at this
  · intro h; have := rat_div_lt_div_right h hc; rwa [rat_mul_div_cancel_pos hc] at this

private theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h; have := rat_mul_le_mul_right h (Rat.le_of_lt hc); rwa [rat_div_mul_cancel_pos hc] at this
  · intro h; have := rat_div_le_div_right h hc; rwa [rat_mul_div_cancel_pos hc] at this

/-- Directed IEEE-754 rounding modes supported by `detail/ufp64/directed.cuh`. -/
def isDirectedRM (rm : RoundingMode) : Prop :=
  rm = .towardZero ∨ rm = .down ∨ rm = .up

def ufp64MulDirAux (P : Policy) (rm : RoundingMode) (a b : Ufp64)
    (mOut : BitVec 64) (e : Exp) : Ufp64 :=
  if !(e.absLt 1022) then
    if e == .negInf then
      ⟨if (a.m ^^^ b.m).msb then -kUfp64One else kUfp64One, .negInf⟩
    else
      ufp64FromDouble ((Spec.mul P Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)).1)
  else ⟨mOut, e⟩

private theorem ufp64MulDirAux_inRange {P : Policy} {rm : RoundingMode} {a b : Ufp64}
    {mOut : BitVec 64} {e : Exp} (h : e.absLt 1022 = true) :
    ufp64MulDirAux P rm a b mOut e = ⟨mOut, e⟩ := by
  unfold ufp64MulDirAux; simp [h]

private theorem ufp64MulDirAux_negInf {P : Policy} {rm : RoundingMode} {a b : Ufp64}
    {mOut : BitVec 64} {e : Exp} (h : e = .negInf) :
    ufp64MulDirAux P rm a b mOut e =
    ⟨if (a.m ^^^ b.m).msb then -kUfp64One else kUfp64One, .negInf⟩ := by
  unfold ufp64MulDirAux; subst h; simp [Exp.absLt]

private theorem ufp64MulDirAux_fallback {P : Policy} {rm : RoundingMode} {a b : Ufp64}
    {mOut : BitVec 64} {e : Exp} (h1 : e.absLt 1022 = false) (h2 : (e == .negInf) = false) :
    ufp64MulDirAux P rm a b mOut e =
    ufp64FromDouble ((Spec.mul P Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  unfold ufp64MulDirAux; simp [h1, h2]
def dirMulRoundMant (rm : RoundingMode) (m m0 : BitVec 64) (inexact : Bool) : BitVec 64 :=
  match rm with
  | .up => if inexact then m0 + 0x100#64 else m0
  | .towardZero => if m.toInt < 0 && inexact then m0 + 0x100#64 else m0
  | _ => m0

def ufp64MulDir (P : Policy) (rm : RoundingMode) (a b : Ufp64) : Ufp64 :=
  let p := ufp64MulExact a.m b.m
  let topHi := hi32 p.top
  let topLo := lo32 p.top
  let big : Bool := ((topHi + 0x02000000#32) >>> 26) != 0#32
  let sh : Nat := if big then 3 else 4
  let lo := ptxFunnelShl p.mid topLo sh
  let m := makeI64 lo (ptxFunnelShl topLo topHi sh)
  let e0 := a.exp.add b.exp
  let e := if big then e0.add (.finite 1) else e0
  let inexact := (((lo &&& 0xFF#32) ||| (p.mid <<< sh) ||| p.low) != 0#32)
  let m0 := m &&& ~~~0xFF#64
  let mOut := dirMulRoundMant rm m m0 inexact
  ufp64MulDirAux P rm a b mOut e

/-! ## Helper lemmas for two's-complement directed rounding -/

private theorem bv64_and_not_ff_toInt (m : BitVec 64)
    (hlo : -(2 ^ 61 : Int) ≤ m.toInt) (hhi : m.toInt ≤ (2 ^ 61 : Int)) :
    (m &&& ~~~0xFF#64).toInt = (m.toInt / 256) * 256 := by
  have hnat : (m &&& ~~~0xFF#64).toNat = (m.toNat / 256) * 256 := by
    have hbv : (m &&& ~~~0xFF#64) = (m >>> 8) <<< 8 := by bv_decide
    rw [hbv, BitVec.toNat_shiftLeft, BitVec.toNat_ushiftRight, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow]
    have hlt := m.isLt
    have h256 : m.toNat / 256 * 256 < 2 ^ 64 := by omega
    simpa using Nat.mod_eq_of_lt h256
  have hm := BitVec.toInt_eq_toNat_cond m
  have ha := BitVec.toInt_eq_toNat_cond (m &&& ~~~0xFF#64)
  rw [hnat] at ha
  split at hm <;> split at ha <;> omega

private theorem floorLog2_eq_of_bounds {a : Rat} {e : Int}
    (hlo : (2 : Rat) ^ e ≤ a) (hhi : a < (2 : Rat) ^ (e + 1)) :
    floorLog2 a = e := by
  have h2p : (0 : Rat) < (2 : Rat) ^ e := RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) e
  have hpos : (0 : Rat) < a := by grind
  have hge : e ≤ floorLog2 a := by
    have h := Grid.floorLog2_mono h2p hlo
    rwa [Grid.floorLog2_pow] at h
  have hle : floorLog2 a ≤ e := Grid.floorLog2_le_of_lt_pow hpos hhi
  omega

/-- Direct IEEE-754 `roundBits` bridge for normal values in any directed rounding mode. -/
private theorem roundBits_ufp64_dir {rm : RoundingMode}
    {u : Ufp64} {e : Int} {q : Rat}
    (hv : u.Valid) (he : u.exp = .finite e) (he_lo : -1022 ≤ e) (he_hi : e ≤ 1021)
    (hq_nz : q ≠ 0)
    (hsign : (0 < u.m.toInt ∧ 0 < q) ∨ (u.m.toInt < 0 ∧ q < 0))
    (hbin : (2 : Rat) ^ e ≤ (if q < 0 then -q else q) ∧
            (if q < 0 then -q else q) < (2 : Rat) ^ (e + 1))
    (hround : roundToInt rm (decide (q < 0))
                ((if q < 0 then -q else q) / (2 : Rat) ^ (e - 52)) = u.m.toInt.natAbs / 256) :
    (roundBits Format.binary64 rm q).1 = ufp64ToDouble u := by
  let neg := decide (q < 0)
  let a := if neg then -q else q
  have ha_eq : a = if q < 0 then -q else q := by dsimp [a, neg]; split <;> simp_all
  have hfl : floorLog2 a = e := by rw [ha_eq]; exact floorLog2_eq_of_bounds hbin.1 hbin.2
  have hQ : Format.binary64.quantumExp (floorLog2 a) = e - 52 := by
    rw [hfl]
    change max e (-1022) - 52 = e - 52
    omega
  have hm_eq : roundToInt rm neg (a / (2 : Rat) ^ Format.binary64.quantumExp (floorLog2 a)) =
      u.m.toInt.natAbs / 256 := by
    rw [hQ, ha_eq]; exact hround
  have hu_b : 2 ^ 60 ≤ u.m.toInt.natAbs ∧ u.m.toInt.natAbs ≤ 2 ^ 61 := by
    have h := hv; unfold Ufp64.Valid at h; rw [he] at h; exact ⟨h.1, h.2.1⟩
  have hS_lo : 2 ^ 52 ≤ u.m.toInt.natAbs / 256 := by omega
  have hS_hi : u.m.toInt.natAbs / 256 ≤ 2 ^ 53 := by omega
  have hneg_msb : neg = u.m.msb := by
    dsimp only [neg]
    rw [BitVec.msb_eq_toInt]
    rcases hsign with ⟨hp, hqp⟩ | ⟨hn, hqn⟩
    · have h1 : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hqp)
      have h2 : ¬(u.m.toInt < 0) := by omega
      simp [h1, h2]
    · simp [hqn, hn]
  apply decode_injective (f := Format.binary64)
  have hfb : Format.binary64.fracBits = 52 := rfl
  have hp53 : Format.binary64.p = 53 := rfl
  have hemin : Format.binary64.emin = -1022 := rfl
  have hmaxq : Format.binary64.maxQuantumExp = 971 := rfl
  by_cases htop : u.m.toInt.natAbs = 2 ^ 61
  · have hdiv : u.m.toInt.natAbs / 256 = 2 ^ 53 := by omega
    have hdec := ufp64ToDouble_normal_eq61 hv he (by omega) htop
    rw [← hneg_msb] at hdec
    rw [hdec]
    have hm53 : roundToInt rm neg (a / (2 : Rat) ^ Format.binary64.quantumExp (floorLog2 a)) = 2 ^ 53 := by
      rw [hm_eq, hdiv]
    have hno : ¬(971 < e - 52 + 1) := by omega
    have hge52 : ¬((2 ^ 52 : Nat) < 2 ^ 52) := Nat.lt_irrefl _
    have hbe_eq : (e - 52 + 1 - (-1022 - ((52 : Nat) : Int)) + 1).toNat = (e + 1024).toNat := by congr 1; omega
    have hv_ok : (Value.finite neg (e + 1024).toNat 0 : Value Format.binary64).Valid := by
      unfold Value.Valid; change (e + 1024).toNat < 2047 ∧ 0 < 2 ^ 52; omega
    have hval : (roundWith .afterRounding Format.binary64 rm q).1 = Value.finite neg (e + 1024).toNat 0 := by
      unfold roundWith
      rw [ite_eq_right hq_nz]
      dsimp only
      have ha' : (if decide (q < 0) = true then -q else q) = a := rfl
      rw [ha', hm53, hQ, hp53, hfb, hemin, hmaxq, ite_eq_left rfl]
      dsimp only
      rw [ite_eq_right hno, ite_eq_right hge52, Nat.sub_self, hbe_eq]
    rw [RoundInterval.roundBits_fst]; unfold round; rw [hval, decode_encode hv_ok]
  · have hlt61 : u.m.toInt.natAbs < 2 ^ 61 := by omega
    have hdiv_ne : u.m.toInt.natAbs / 256 ≠ 2 ^ 53 := by omega
    have hge52 : ¬(u.m.toInt.natAbs / 256 < 2 ^ 52) := by omega
    have hno : ¬(971 < e - 52) := by omega
    have hdec := ufp64ToDouble_normal_lt61 hv he (by omega) hlt61
    rw [← hneg_msb] at hdec
    rw [hdec]
    have hbe_eq : (e - 52 - (-1022 - ((52 : Nat) : Int)) + 1).toNat = (e + 1023).toNat := by congr 1; omega
    have hv_ok : (Value.finite neg (e + 1023).toNat (u.m.toInt.natAbs / 256 - 2 ^ 52) : Value Format.binary64).Valid := by
      unfold Value.Valid; change (e + 1023).toNat < 2047 ∧ u.m.toInt.natAbs / 256 - 2 ^ 52 < 2 ^ 52; omega
    have hval : (roundWith .afterRounding Format.binary64 rm q).1 =
        Value.finite neg (e + 1023).toNat (u.m.toInt.natAbs / 256 - 2 ^ 52) := by
      unfold roundWith
      rw [ite_eq_right hq_nz]
      dsimp only
      have ha' : (if decide (q < 0) = true then -q else q) = a := rfl
      rw [ha', hm_eq, hQ, hp53, hfb, hemin, hmaxq, ite_eq_right hdiv_ne]
      dsimp only
      rw [ite_eq_right hno, ite_eq_right hge52, hbe_eq]
    rw [RoundInterval.roundBits_fst]; unfold round; rw [hval, decode_encode hv_ok]

/-- Pure integer directed-rounding specification matching `mul_dir<RM>` in two's complement. -/
private theorem int_mul_dir_spec {rm : RoundingMode} (hrm : isDirectedRM rm)
    {P m rem : Int} {k : Nat}
    (hP_nz : P ≠ 0) (hP_eq : P = m * (2 ^ k : Int) + rem)
    (hrem0 : 0 ≤ rem) (hrem1 : rem < (2 ^ k : Int))
    (hm_b : (P > 0 → 2 ^ 60 ≤ m ∧ m ≤ 2 ^ 61 ∧ (m = 2 ^ 61 → rem = 0)) ∧
            (P < 0 → -(2 ^ 61 : Int) ≤ m ∧ m ≤ -(2 ^ 60 : Int) ∧ (m = -(2 ^ 60 : Int) → rem = 0))) :
    let D : Nat := 2 ^ (k + 8)
    let inexact : Bool := decide (m % 256 ≠ 0 ∨ rem ≠ 0)
    let m0 : Int := (m / 256) * 256
    let mOut : Int :=
      match rm with
      | .up => if inexact then m0 + 256 else m0
      | .towardZero => if m < 0 && inexact then m0 + 256 else m0
      | _ => m0
    let x : Rat := (P.natAbs : Rat) / (D : Rat)
    (P > 0 → 2 ^ 60 ≤ mOut ∧ mOut ≤ 2 ^ 61) ∧
    (P < 0 → -(2 ^ 61 : Int) ≤ mOut ∧ mOut ≤ -(2 ^ 60 : Int)) ∧
    (mOut.natAbs / 256 = roundToInt rm (decide (P < 0)) x) := by
  intro D inexact m0 mOut x
  have hD_pos : 0 < D := Nat.two_pow_pos (k + 8)
  have hD_rat : (0 : Rat) < (D : Rat) := Rat.natCast_pos.mpr hD_pos
  have h2k_pos : (0 : Int) < (2 ^ k : Int) := Int.pow_pos (by decide : (0 : Int) < 2)
  have hD_int : (D : Int) = 256 * (2 ^ k : Int) := by
    dsimp only [D]; rw [Nat.pow_add, Nat.mul_comm, Int.natCast_mul, Int.natCast_pow]; rfl
  have hfl : x.floor = (P.natAbs / D : Nat) := rat_floor_div_nat hD_pos
  have hfl_toNat : x.floor.toNat = P.natAbs / D := by rw [hfl]; rfl
  have hrem_x_zero : (x - (x.floor.toNat : Rat) = 0) ↔ P.natAbs % D = 0 := by
    rw [hfl_toNat]
    have hnat : P.natAbs = (P.natAbs / D) * D + P.natAbs % D := by
      have := Nat.div_add_mod P.natAbs D; rw [Nat.mul_comm] at this; exact this.symm
    have hmul : (P.natAbs : Rat) = ((P.natAbs / D : Nat) : Rat) * (D : Rat) + ((P.natAbs % D : Nat) : Rat) := by
      calc (P.natAbs : Rat) = (((P.natAbs / D) * D + P.natAbs % D : Nat) : Rat) := congrArg _ hnat
        _ = _ := by rw [Rat.natCast_add, Rat.natCast_mul]
    have hsub : x - ((P.natAbs / D : Nat) : Rat) = ((P.natAbs % D : Nat) : Rat) / (D : Rat) := by
      dsimp only [x]
      rw [hmul, Rat.div_def, Rat.add_mul, Rat.mul_assoc,
          Rat.mul_inv_cancel _ (Rat.ne_of_gt hD_rat), Rat.mul_one, ← Rat.div_def]
      grind
    rw [hsub]
    constructor
    · intro h
      have h0 : ((P.natAbs % D : Nat) : Rat) = 0 := by
        have := congrArg (· * (D : Rat)) h
        rwa [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hD_rat),
             Rat.mul_one, Rat.zero_mul] at this
      exact Rat.natCast_inj.mp (by simpa using h0)
    · intro h; simp [h, Rat.div_def]
  have hm_div_mod : m = (m / 256) * 256 + m % 256 := by omega
  have hP_decomp : P = (m / 256) * (D : Int) + ((m % 256) * (2 ^ k : Int) + rem) := by
    rw [hP_eq, hm_div_mod, hD_int]; grind
  have htail_lo : 0 ≤ (m % 256) * (2 ^ k : Int) + rem := by
    have : 0 ≤ m % 256 := Int.emod_nonneg m (by decide)
    have := Int.mul_nonneg this (Int.le_of_lt h2k_pos)
    omega
  have htail_hi : (m % 256) * (2 ^ k : Int) + rem < (D : Int) := by
    have hlt255 : m % 256 ≤ 255 := by omega
    have hmul : (m % 256) * (2 ^ k : Int) ≤ 255 * (2 ^ k : Int) :=
      Int.mul_le_mul_of_nonneg_right hlt255 (Int.le_of_lt h2k_pos)
    rw [hD_int]; omega
  have hinexact_iff : inexact = true ↔ (m % 256) * (2 ^ k : Int) + rem ≠ 0 := by
    dsimp only [inexact]
    simp only [decide_eq_true_eq]
    constructor
    · rintro (hm0 | hr0)
      · have hpos : 1 ≤ m % 256 := by omega
        have hmul : 1 * (2 ^ k : Int) ≤ (m % 256) * (2 ^ k : Int) :=
          Int.mul_le_mul_of_nonneg_right hpos (Int.le_of_lt h2k_pos)
        omega
      · have h0 : 0 ≤ (m % 256) * (2 ^ k : Int) :=
          Int.mul_nonneg (Int.emod_nonneg m (by decide)) (Int.le_of_lt h2k_pos)
        omega
    · intro hne
      by_cases hm0 : m % 256 = 0
      · right; rw [hm0, Int.zero_mul, Int.zero_add] at hne; exact hne
      · left; exact hm0
  by_cases hP_pos : P > 0
  · rcases hm_b.1 hP_pos with ⟨hm_lo, hm_hi, hm_top⟩
    have hP_abs : (P.natAbs : Int) = P := by omega
    have hq_nat : ((P.natAbs / D : Nat) : Int) = m / 256 := by
      have h1 : (P.natAbs : Int) / (D : Int) = ((P.natAbs / D : Nat) : Int) := rfl
      rw [← h1, hP_abs, hP_decomp, Int.mul_add_ediv_right _ _ (by omega),
          Int.ediv_eq_zero_of_lt htail_lo htail_hi, Int.add_zero]
    have hmod_nat : ((P.natAbs % D : Nat) : Int) = (m % 256) * (2 ^ k : Int) + rem := by
      have h1 : (P.natAbs : Int) % (D : Int) = ((P.natAbs % D : Nat) : Int) := rfl
      rw [← h1, hP_abs, hP_decomp, Int.mul_add_emod_self_right,
          Int.emod_eq_of_lt htail_lo htail_hi]
    have hdec_f : decide (P < 0) = false := decide_eq_false (by omega)
    have hm_nlt : decide (m < 0) = false := decide_eq_false (by omega)
    have hmod0_iff : P.natAbs % D = 0 ↔ inexact = false := by
      have h0 : P.natAbs % D = 0 ↔ ((P.natAbs % D : Nat) : Int) = 0 := by omega
      rw [h0, hmod_nat, Bool.eq_false_iff]
      constructor
      · intro hz hi; exact hinexact_iff.mp hi hz
      · intro hne; by_cases hz : (m % 256) * (2 ^ k : Int) + rem = 0
        · exact hz
        · exact absurd (hinexact_iff.mpr hz) hne
    rcases hrm with rfl | rfl | rfl
    · -- `.towardZero`, `P > 0`: `mOut = m0`
      have hmOut : mOut = m0 := by dsimp only [mOut]; simp [hm_nlt]
      refine ⟨fun _ => by rw [hmOut]; dsimp [m0]; omega, fun h => by omega, ?_⟩
      rw [hmOut, hdec_f]; unfold roundToInt; rw [hfl_toNat]; dsimp [m0]; omega
    · -- `.down`, `P > 0`: `mOut = m0`
      have hmOut : mOut = m0 := rfl
      refine ⟨fun _ => by rw [hmOut]; dsimp [m0]; omega, fun h => by omega, ?_⟩
      rw [hmOut, hdec_f]; unfold roundToInt; rw [hfl_toNat]; simp; dsimp [m0]; omega
    · -- `.up`, `P > 0`: `mOut = if inexact then m0 + 256 else m0`
      refine ⟨fun _ => ?_, fun h => by omega, ?_⟩
      · dsimp only [mOut, m0]
        by_cases hi : inexact = true
        · simp only [hi, ite_true]
          have hlt61 : m < 2 ^ 61 := by
            by_cases hge : m < 2 ^ 61
            · exact hge
            · exfalso
              have heq61 : m = 2 ^ 61 := by omega
              have hrz : rem = 0 := hm_top heq61
              have hne := hinexact_iff.mp hi
              rw [heq61, hrz] at hne
              have : (2 ^ 61 : Int) % 256 = 0 := by decide
              rw [this] at hne; simp at hne
          omega
        · rw [ite_eq_right hi]; omega
      · rw [hdec_f]; unfold roundToInt; dsimp only [mOut, m0]
        by_cases hi : inexact = true
        · have hne0 : P.natAbs % D ≠ 0 := fun h => by rw [hmod0_iff.mp h] at hi; cases hi
          have hrx : ¬(x - (x.floor.toNat : Rat) = 0) := fun h => hne0 (hrem_x_zero.mp h)
          rw [ite_eq_left hi]
          have hcond_f : (decide (x - (x.floor.toNat : Rat) = 0) || false) = false := by
            simp [hrx]
          rw [hcond_f, ite_eq_right (by decide), hfl_toNat]; omega
        · have hif : inexact = false := Bool.eq_false_iff.mpr hi
          have hrx : x - (x.floor.toNat : Rat) = 0 := hrem_x_zero.mpr (hmod0_iff.mpr hif)
          rw [ite_eq_right hi]
          have hcond_t : (decide (x - (x.floor.toNat : Rat) = 0) || false) = true := by
            simp [hrx]
          rw [hcond_t, ite_eq_left rfl, hfl_toNat]; omega
  · -- `P < 0`
    have hP_neg : P < 0 := by omega
    rcases hm_b.2 hP_neg with ⟨hm_lo, hm_hi, hm_bot⟩
    have hP_abs : (P.natAbs : Int) = -P := by omega
    have hdec_t : decide (P < 0) = true := decide_eq_true hP_neg
    have hm_lt : decide (m < 0) = true := decide_eq_true (by omega)
    have hneg_decomp : (P.natAbs : Int) =
        if (m % 256) * (2 ^ k : Int) + rem = 0 then (-(m / 256)) * (D : Int)
        else (-(m / 256) - 1) * (D : Int) + ((D : Int) - ((m % 256) * (2 ^ k : Int) + rem)) := by
      split <;> rw [hP_abs, hP_decomp] <;> grind
    by_cases hi : inexact = true
    · have htail_nz : (m % 256) * (2 ^ k : Int) + rem ≠ 0 := hinexact_iff.mp hi
      have hrem_pos : 0 < (D : Int) - ((m % 256) * (2 ^ k : Int) + rem) ∧
          (D : Int) - ((m % 256) * (2 ^ k : Int) + rem) < (D : Int) := by omega
      have hq_nat : ((P.natAbs / D : Nat) : Int) = -(m / 256) - 1 := by
        have h1 : (P.natAbs : Int) / (D : Int) = ((P.natAbs / D : Nat) : Int) := rfl
        rw [← h1, hneg_decomp, ite_eq_right htail_nz, Int.mul_add_ediv_right _ _ (by omega),
            Int.ediv_eq_zero_of_lt (by omega) hrem_pos.2, Int.add_zero]
      have hmod_nz : P.natAbs % D ≠ 0 := by
        have h1 : (P.natAbs : Int) % (D : Int) = ((P.natAbs % D : Nat) : Int) := rfl
        have h2 : ((P.natAbs % D : Nat) : Int) = (D : Int) - ((m % 256) * (2 ^ k : Int) + rem) := by
          rw [← h1, hneg_decomp, ite_eq_right htail_nz, Int.mul_add_emod_self_right,
              Int.emod_eq_of_lt (by omega) hrem_pos.2]
        omega
      have hrx : ¬(x - (x.floor.toNat : Rat) = 0) := fun h => hmod_nz (hrem_x_zero.mp h)
      have hm_lt_bot : m < -(2 ^ 60 : Int) := by
        by_cases hlt : m < -(2 ^ 60 : Int)
        · exact hlt
        · exfalso
          have heq : m = -(2 ^ 60 : Int) := by omega
          have hrz : rem = 0 := hm_bot heq
          rw [heq, hrz] at htail_nz
          have : (-(2 ^ 60 : Int)) % 256 = 0 := by decide
          rw [this] at htail_nz; simp at htail_nz
      rcases hrm with rfl | rfl | rfl
      · -- `.towardZero`, `P < 0`, inexact
        have hmOut : mOut = m0 + 256 := by dsimp only [mOut]; simp [hm_lt, hi]
        refine ⟨fun h => by omega, fun _ => by rw [hmOut]; dsimp [m0]; omega, ?_⟩
        rw [hmOut, hdec_t]; unfold roundToInt; rw [hfl_toNat]; dsimp [m0]; omega
      · -- `.down`, `P < 0`, inexact
        have hmOut : mOut = m0 := rfl
        refine ⟨fun h => by omega, fun _ => by rw [hmOut]; dsimp [m0]; omega, ?_⟩
        rw [hmOut, hdec_t]; unfold roundToInt; dsimp only
        have hcond_f : (decide (x - (x.floor.toNat : Rat) = 0) || !true) = false := by simp [hrx]
        rw [hcond_f, ite_eq_right (by decide), hfl_toNat]; dsimp [m0]; omega
      · -- `.up`, `P < 0`, inexact
        have hmOut : mOut = m0 + 256 := by dsimp only [mOut]; simp [hi]
        refine ⟨fun h => by omega, fun _ => by rw [hmOut]; dsimp [m0]; omega, ?_⟩
        rw [hmOut, hdec_t]; unfold roundToInt; dsimp only
        simp only [Bool.or_true, ite_true, hfl_toNat]
        dsimp [m0]; omega
    · -- `P < 0`, exact (`inexact = false`)
      have hif : inexact = false := Bool.eq_false_iff.mpr hi
      have htail_z : (m % 256) * (2 ^ k : Int) + rem = 0 := by
        by_cases hz : (m % 256) * (2 ^ k : Int) + rem = 0
        · exact hz
        · exact absurd (hinexact_iff.mpr hz) hi
      have hq_nat : ((P.natAbs / D : Nat) : Int) = -(m / 256) := by
        have h1 : (P.natAbs : Int) / (D : Int) = ((P.natAbs / D : Nat) : Int) := rfl
        rw [← h1, hneg_decomp, ite_eq_left htail_z, Int.mul_ediv_cancel _ (by omega)]
      have hmod_z : P.natAbs % D = 0 := by
        have h1 : (P.natAbs : Int) % (D : Int) = ((P.natAbs % D : Nat) : Int) := rfl
        have h2 : ((P.natAbs % D : Nat) : Int) = 0 := by
          rw [← h1, hneg_decomp, ite_eq_left htail_z, Int.mul_emod_left]
        omega
      have hrx : x - (x.floor.toNat : Rat) = 0 := hrem_x_zero.mpr hmod_z
      have hmOut : mOut = m0 := by rcases hrm with rfl | rfl | rfl <;> simp [mOut, hif]
      refine ⟨fun h => by omega, fun _ => by rw [hmOut]; dsimp [m0]; omega, ?_⟩
      rw [hmOut, hdec_t]
      have hcond_t : decide (x - (x.floor.toNat : Rat) = 0) = true := decide_eq_true hrx
      rcases hrm with rfl | rfl | rfl
      · unfold roundToInt; dsimp only; rw [hfl_toNat]; dsimp [m0]; omega
      · unfold roundToInt; dsimp only; rw [hcond_t, Bool.true_or, ite_eq_left rfl, hfl_toNat]; dsimp [m0]; omega
      · unfold roundToInt; dsimp only; rw [hcond_t, Bool.true_or, ite_eq_left rfl, hfl_toNat]; dsimp [m0]; omega

private theorem stdPolicy_finite_dir_fst {P : Policy} (hP : StdPolicy P) (rm : RoundingMode)
    (q : Rat) (zs : Bool) :
    (P.finite Format.binary64 rm q zs).1 =
    if q = 0 then Spec.zero Format.binary64 zs
    else (IEEEFloat.roundBits Format.binary64 rm q).1 := by
  unfold Policy.finite Spec.zero
  split
  · rfl
  · unfold Policy.roundBits Policy.round
    rw [hP.no_flush_out, RoundInterval.roundBits_fst]
    dsimp only
    cases (P.exactTinyUnderflow && P.isTiny Format.binary64 rm q) <;>
      simp only [Bool.cond_false, Bool.cond_true, roundWith_fst_indep]

private theorem spec_mul_dir_finite {P : Policy} (hP : StdPolicy P) (rm : RoundingMode)
    {x y : Bits Format.binary64} (hx : x.isFinite = true) (hy : y.isFinite = true) :
    (Spec.mul P Format.binary64 rm x y).1 =
    let s := x.sign != y.sign
    let q := (decode (f := Format.binary64) x).rat * (decode (f := Format.binary64) y).rat
    if q = 0 then Spec.zero Format.binary64 s
    else (IEEEFloat.roundBits Format.binary64 rm q).1 := by
  have hx_nn : x.isNaN = false := Spec.isNaN_of_isFinite hx
  have hy_nn : y.isNaN = false := Spec.isNaN_of_isFinite hy
  unfold Spec.mul Policy.unpack2
  rw [hP.no_flush_in]; dsimp only
  rw [hP.nan_lawful.nan2_none x y hx_nn hy_nn]; dsimp only
  unfold Bits.isFinite at hx hy
  cases hdx : decode (f := Format.binary64) x <;>
    cases hdy : decode (f := Format.binary64) y <;>
    simp_all [Value.isFinite]
  exact stdPolicy_finite_dir_fst hP rm _ _

private theorem exp_negInf_cases (ea eb : Exp) (big : Bool)
    (h : (if big then (ea.add eb).add (.finite 1) else ea.add eb) = .negInf) :
    (ea = .negInf ∧ (eb = .negInf ∨ ∃ y, eb = .finite y)) ∨
    ((∃ x, ea = .finite x) ∧ eb = .negInf) := by
  cases big <;> cases ea <;> cases eb <;> simp [Exp.add] at h ⊢

private theorem exp_absLt_finite_cases (ea eb : Exp) (big : Bool)
    (h : (if big then (ea.add eb).add (.finite 1) else ea.add eb).absLt 1022 = true) :
    (∃ x, ea = .finite x) ∧ (∃ y, eb = .finite y) := by
  cases big <;> cases ea <;> cases eb <;> simp [Exp.add, Exp.absLt] at h ⊢

private theorem bv32_ushr26_ne_zero_iff (x : BitVec 32) :
    ((x >>> 26) != 0#32) = true ↔ x.toNat ≥ 2 ^ 26 := by
  simp only [bne_iff_ne, ne_eq]
  have hiff : (x >>> 26 = 0#32) ↔ (x >>> 26).toNat = 0 :=
    ⟨fun h => by rw [h]; rfl, fun h => BitVec.eq_of_toNat_eq (by simpa using h)⟩
  rw [not_congr hiff, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, Nat.div_eq_zero_iff]
  have hpos : (0 : Nat) < 2 ^ 26 := Nat.two_pow_pos 26
  constructor
  · intro h; by_cases hlt : x.toNat < 2 ^ 26
    · exact absurd (Or.inr hlt) h
    · exact Nat.le_of_not_lt hlt
  · intro hge h; rcases h with h0 | hlt
    · exact Nat.ne_of_gt hpos h0
    · exact Nat.not_lt.mpr hge hlt

private theorem topHi_big_iff (t : BitVec 32) :
    (((t + 0x02000000#32) >>> 26) != 0#32) = true ↔
    (t.toInt ≥ (2 ^ 25 : Int) ∨ t.toInt < -(2 ^ 25 : Int)) := by
  rw [bv32_ushr26_ne_zero_iff]
  have hlt := t.isLt
  have hc := BitVec.toInt_eq_toNat_cond t
  rw [BitVec.toNat_add, show (0x02000000#32).toNat = 2 ^ 25 by decide]
  split at hc <;> omega

private theorem prod_bin_le_3 {P top mid low : Int}
    (hprod : top * 2 ^ 64 + mid * 2 ^ 32 + low = P)
    (hmid0 : 0 ≤ mid) (hmid1 : mid < 2 ^ 32)
    (hlow0 : 0 ≤ low) (hlow1 : low < 2 ^ 32)
    (hP_hi : P.natAbs ≤ 2 ^ 122)
    (htop_bg : top ≥ 2 ^ 57 ∨ top < -(2 ^ 57)) :
    2 ^ 121 ≤ P.natAbs ∧ P.natAbs ≤ 2 ^ 122 := by
  omega

private theorem prod_bin_le_4 {P top mid low : Int}
    (hprod : top * 2 ^ 64 + mid * 2 ^ 32 + low = P)
    (hmid0 : 0 ≤ mid) (hmid1 : mid < 2 ^ 32)
    (hlow0 : 0 ≤ low) (hlow1 : low < 2 ^ 32)
    (hP_lo : 2 ^ 120 ≤ P.natAbs)
    (htop_nb : -(2 ^ 57 : Int) ≤ top ∧ top < 2 ^ 57) :
    2 ^ 120 ≤ P.natAbs ∧ P.natAbs ≤ 2 ^ 121 := by
  omega

private theorem roundToInt_nat (rm : RoundingMode) (neg : Bool) (n : Nat) :
    roundToInt rm neg (n : Rat) = n := by
  unfold roundToInt
  have hfl : ((n : Rat)).floor = (n : Int) := by
    have h := rat_floor_div_nat (m := n) (d := 1) (by decide)
    rw [Rat.div_def, show ((1 : Nat) : Rat) = 1 from rfl,
        show (1 : Rat)⁻¹ = 1 by grind, Rat.mul_one] at h
    simpa using h
  have hhalf : (0 : Rat) < 1 / 2 := by grind
  dsimp only; rw [hfl, Int.toNat_natCast, Rat.sub_self]
  cases rm <;> cases neg <;> simp [hhalf]

private theorem bv32_or3_eq_zero_iff (x y z : BitVec 32) :
    (x ||| y ||| z = 0#32) ↔ (x = 0#32 ∧ y = 0#32 ∧ z = 0#32) := by
  bv_decide

private theorem rem_split_3_bounds {P top mid low m : Int}
    (hprod : top * 2 ^ 64 + mid * 2 ^ 32 + low = P)
    (hmid0 : 0 ≤ mid) (hmid1 : mid < 2 ^ 32)
    (hlow0 : 0 ≤ low) (hlow1 : low < 2 ^ 32)
    (hP_lo : 2 ^ 120 ≤ P.natAbs) (hP_hi : P.natAbs ≤ 2 ^ 122)
    (htop_bg : top ≥ 2 ^ 57 ∨ top < -(2 ^ 57))
    (hm : m = ((top * 2 ^ 32 + mid) * 8) / 2 ^ 32) :
    let rem : Int := P - m * 2 ^ 61
    0 ≤ rem ∧ rem < 2 ^ 61 ∧
    (rem = 0 ↔ ((mid * 8) % 2 ^ 32 = 0 ∧ low = 0)) ∧
    (P > 0 → 2 ^ 60 ≤ m ∧ m ≤ 2 ^ 61 ∧ (m = 2 ^ 61 → rem = 0)) ∧
    (P < 0 → -(2 ^ 61 : Int) ≤ m ∧ m ≤ -(2 ^ 60 : Int) ∧ (m = -(2 ^ 60 : Int) → rem = 0)) := by
  intro rem
  have hm_simp : m = top * 8 + (mid * 8) / 2 ^ 32 := by omega
  have hrem_eq : rem = ((mid * 8) % 2 ^ 32) * 2 ^ 29 + low := by
    dsimp only [rem]; rw [← hprod, hm_simp]; omega
  have hrem0 : 0 ≤ rem := by omega
  have hrem1 : rem < 2 ^ 61 := by omega
  have hrem_def : P = m * 2 ^ 61 + rem := by dsimp only [rem]; omega
  refine ⟨hrem0, hrem1, ?_, ?_, ?_⟩
  · constructor <;> intro h <;> omega
  · intro hpos
    have hP_b : 2 ^ 120 ≤ P ∧ P ≤ 2 ^ 122 := by omega
    have hm_lo : 2 ^ 60 ≤ m := by omega
    have hm_hi : m ≤ 2 ^ 61 := by omega
    exact ⟨hm_lo, hm_hi, fun h => by omega⟩
  · intro hneg
    have hP_b : -(2 ^ 122 : Int) ≤ P ∧ P ≤ -(2 ^ 120 : Int) := by omega
    have hm_lo : -(2 ^ 61 : Int) ≤ m := by omega
    have hm_hi : m ≤ -(2 ^ 60 : Int) := by omega
    exact ⟨hm_lo, hm_hi, fun h => by omega⟩

private theorem rem_split_4_bounds {P top mid low m : Int}
    (hprod : top * 2 ^ 64 + mid * 2 ^ 32 + low = P)
    (hmid0 : 0 ≤ mid) (hmid1 : mid < 2 ^ 32)
    (hlow0 : 0 ≤ low) (hlow1 : low < 2 ^ 32)
    (hP_lo : 2 ^ 120 ≤ P.natAbs) (hP_hi : P.natAbs ≤ 2 ^ 122)
    (htop_nb : -(2 ^ 57 : Int) ≤ top ∧ top < 2 ^ 57)
    (hm : m = ((top * 2 ^ 32 + mid) * 16) / 2 ^ 32) :
    let rem : Int := P - m * 2 ^ 60
    0 ≤ rem ∧ rem < 2 ^ 60 ∧
    (rem = 0 ↔ ((mid * 16) % 2 ^ 32 = 0 ∧ low = 0)) ∧
    (P > 0 → 2 ^ 60 ≤ m ∧ m ≤ 2 ^ 61 ∧ (m = 2 ^ 61 → rem = 0)) ∧
    (P < 0 → -(2 ^ 61 : Int) ≤ m ∧ m ≤ -(2 ^ 60 : Int) ∧ (m = -(2 ^ 60 : Int) → rem = 0)) := by
  intro rem
  have hm_simp : m = top * 16 + (mid * 16) / 2 ^ 32 := by omega
  have hrem_eq : rem = ((mid * 16) % 2 ^ 32) * 2 ^ 28 + low := by
    dsimp only [rem]; rw [← hprod, hm_simp]; omega
  have hrem0 : 0 ≤ rem := by omega
  have hrem1 : rem < 2 ^ 60 := by omega
  have hrem_def : P = m * 2 ^ 60 + rem := by dsimp only [rem]; omega
  refine ⟨hrem0, hrem1, ?_, ?_, ?_⟩
  · constructor <;> intro h <;> omega
  · intro hpos
    have hP_b : 2 ^ 120 ≤ P ∧ P ≤ 2 ^ 122 := by omega
    have hm_lo : 2 ^ 60 ≤ m := by omega
    have hm_hi : m ≤ 2 ^ 61 := by omega
    exact ⟨hm_lo, hm_hi, fun h => by omega⟩
  · intro hneg
    have hP_b : -(2 ^ 122 : Int) ≤ P ∧ P ≤ -(2 ^ 120 : Int) := by omega
    have hm_lo : -(2 ^ 61 : Int) ≤ m := by omega
    have hm_hi : m ≤ -(2 ^ 60 : Int) := by omega
    exact ⟨hm_lo, hm_hi, fun h => by omega⟩

private theorem dir_inexact_eq (lo mid low : BitVec 32) (m : BitVec 64) (sh : Nat) (rem : Int)
    (hlo : lo = lo32 m)
    (hrem0 : rem = 0 ↔ ((mid.toNat * 2 ^ sh) % 2 ^ 32 = 0 ∧ low.toNat = 0)) :
    (((lo &&& 0xFF#32) ||| (mid <<< sh) ||| low) != 0#32) =
    decide (m.toInt % 256 ≠ 0 ∨ rem ≠ 0) := by
  have hlo_mod : (lo &&& 0xFF#32).toNat = (m.toInt % 256).toNat := by
    rw [hlo, BitVec.toNat_and, show (0xFF#32).toNat = 2 ^ 8 - 1 by decide,
        Nat.and_two_pow_sub_one_eq_mod, lo32_toNat]
    have h0 : 0 ≤ m.toInt % 2 ^ 32 := Int.emod_nonneg _ (by decide)
    omega
  have hlo_z : (lo &&& 0xFF#32 = 0#32) ↔ m.toInt % 256 = 0 := by
    constructor
    · intro h; have ht := congrArg BitVec.toNat h
      rw [hlo_mod, show (0#32).toNat = 0 by decide] at ht
      have h0 : 0 ≤ m.toInt % 256 := Int.emod_nonneg _ (by decide); omega
    · intro h; apply BitVec.eq_of_toNat_eq; rw [hlo_mod, h]; rfl
  have hshl_z : (mid <<< sh = 0#32) ↔ (mid.toNat * 2 ^ sh) % 2 ^ 32 = 0 := by
    constructor
    · intro h; have ht := congrArg BitVec.toNat h
      rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq] at ht; exact ht
    · intro h; apply BitVec.eq_of_toNat_eq
      rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]; exact h
  have hlow_z : (low = 0#32) ↔ low.toNat = 0 := by
    constructor
    · intro h; rw [h]; rfl
    · intro h; apply BitVec.eq_of_toNat_eq; exact h
  have hor_z : (((lo &&& 0xFF#32) ||| (mid <<< sh) ||| low) = 0#32) ↔
      (m.toInt % 256 = 0 ∧ rem = 0) := by
    rw [bv32_or3_eq_zero_iff, hlo_z, hshl_z, hlow_z, hrem0]
  apply Bool.eq_iff_iff.mpr
  simp only [bne_iff_ne, decide_eq_true_eq]
  rw [show ((((lo &&& 0xFF#32) ||| (mid <<< sh) ||| low) ≠ 0#32)) ↔
      ¬(m.toInt % 256 = 0 ∧ rem = 0) from not_congr hor_z]
  constructor
  · intro h; by_cases h1 : m.toInt % 256 = 0
    · right; intro h2; exact h ⟨h1, h2⟩
    · left; exact h1
  · rintro (h1 | h2) ⟨a1, a2⟩; exact h1 a1; exact h2 a2

private theorem ufp64ToDouble_zero_props {u : Ufp64} (hv : u.Valid) (he : u.exp = .negInf) :
    Bits.isFinite (f := Format.binary64) (ufp64ToDouble u) = true ∧
    Bits.sign (f := Format.binary64) (ufp64ToDouble u) = u.m.msb ∧
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat = 0 := by
  rw [ufp64ToDouble_negInf hv he]
  cases u.m.msb
  · refine ⟨by decide, by decide, ?_⟩
    unfold Spec.zero
    have hv0 : (Value.zero false : Value Format.binary64).Valid := by
      unfold Value.zero Value.Valid; decide
    rw [decode_encode hv0]; simp [Value.zero, Value.rat, Value.toRat?, Value.sig]
  · refine ⟨by decide, by decide, ?_⟩
    unfold Spec.zero
    have hv0 : (Value.zero true : Value Format.binary64).Valid := by
      unfold Value.zero Value.Valid; decide
    rw [decode_encode hv0]; simp [Value.zero, Value.rat, Value.toRat?, Value.sig]

private def dirMantOut (rm : RoundingMode) (m : Int) (inexact : Bool) : Int :=
  match rm with
  | .up => if inexact then (m / 256) * 256 + 256 else (m / 256) * 256
  | .towardZero => if m < 0 && inexact then (m / 256) * 256 + 256 else (m / 256) * 256
  | _ => (m / 256) * 256

private theorem dirMantOut_dvd256 (rm : RoundingMode) (m : Int) (inexact : Bool) :
    (256 : Int) ∣ dirMantOut rm m inexact := by
  unfold dirMantOut
  cases rm <;> simp only []
  all_goals first
    | exact ⟨m / 256, Int.mul_comm _ _⟩
    | (split
       · exact ⟨m / 256 + 1, by rw [Int.mul_add, Int.mul_comm]; rfl⟩
       · exact ⟨m / 256, Int.mul_comm _ _⟩)

private theorem m0_add_256_toInt (m : BitVec 64)
    (hlo : -(2 ^ 61 : Int) ≤ m.toInt) (hhi : m.toInt ≤ 2 ^ 61) :
    ((m &&& ~~~0xFF#64) + 0x100#64).toInt = (m.toInt / 256) * 256 + 256 := by
  have hm0 : (m &&& ~~~0xFF#64).toInt = (m.toInt / 256) * 256 := bv64_and_not_ff_toInt m hlo hhi
  have h100 : (0x100#64).toInt = 256 := by decide
  rw [bv64_add_toInt (by rw [hm0, h100]; omega) (by rw [hm0, h100]; omega), hm0, h100]

private theorem valid_of_finite_inRange {m : BitVec 64} {e : Exp} {ev : Int}
    (he : e = .finite ev) (hlo : 2 ^ 60 ≤ m.toInt.natAbs) (hhi : m.toInt.natAbs ≤ 2 ^ 61)
    (hlow : (m &&& 0xFF#64) = 0#64) (hev_lo : -1022 < ev) (hev_hi : ev < 1022) :
    (⟨m, e⟩ : Ufp64).Valid := by
  unfold Ufp64.Valid; dsimp only; rw [he]
  exact ⟨hlo, hhi, hlow, by omega, by omega, fun _ => by omega, fun _ => by omega⟩

/-- Abstract fast-path proof parameterized over `p` so `omega`/`grind` never unfold `ufp64MulExact`. -/
private theorem ufp64MulDir_fast_core (P : Policy) (hP : StdPolicy P) {rm : RoundingMode}
    (hrm : isDirectedRM rm) (a b : Ufp64) (ha : a.Valid) (hb : b.Valid)
    (ea eb : Int) (hae : a.exp = .finite ea) (hbe : b.exp = .finite eb)
    (p : Product128)
    (hprod : p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32 + (p.low.toNat : Int) =
      a.m.toInt * b.m.toInt)
    (helt : (if (((hi32 p.top + 0x02000000#32) >>> 26) != 0#32)
      then (a.exp.add b.exp).add (.finite 1) else a.exp.add b.exp).absLt 1022 = true) :
    let topHi := hi32 p.top
    let topLo := lo32 p.top
    let big : Bool := ((topHi + 0x02000000#32) >>> 26) != 0#32
    let sh : Nat := if big then 3 else 4
    let lo := ptxFunnelShl p.mid topLo sh
    let m := makeI64 lo (ptxFunnelShl topLo topHi sh)
    let e0 := a.exp.add b.exp
    let e := if big then e0.add (.finite 1) else e0
    let inexact := (((lo &&& 0xFF#32) ||| (p.mid <<< sh) ||| p.low) != 0#32)
    let m0 := m &&& ~~~0xFF#64
    let mOut := dirMulRoundMant rm m m0 inexact
    (⟨mOut, e⟩ : Ufp64).Valid ∧
    bitsEq (ufp64ToDouble ⟨mOut, e⟩)
           ((Spec.mul P Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  intro topHi topLo big sh lo m e0 e inexact m0 mOut
  let r : Ufp64 := ⟨mOut, e⟩
  have ha_abs : 2 ^ 60 ≤ a.m.toInt.natAbs ∧ a.m.toInt.natAbs ≤ 2 ^ 61 := by
    have h := ha; unfold Ufp64.Valid at h; rw [hae] at h; exact ⟨h.1, h.2.1⟩
  have hb_abs : 2 ^ 60 ≤ b.m.toInt.natAbs ∧ b.m.toInt.natAbs ≤ 2 ^ 61 := by
    have h := hb; unfold Ufp64.Valid at h; rw [hbe] at h; exact ⟨h.1, h.2.1⟩
  let ev : Int := ea + eb + (if big then 1 else 0)
  have he_eq : e = .finite ev := by
    dsimp only [e, e0, ev]; rw [hae, hbe]
    by_cases hbg : big = true
    · rw [ite_eq_left hbg, ite_eq_left hbg]; simp [Exp.add]
    · rw [ite_eq_right hbg, ite_eq_right hbg]; simp [Exp.add]
  have he_b : -1022 < ev ∧ ev < 1022 := by
    have helt' : e.absLt 1022 = true := helt
    rw [he_eq] at helt'; simpa [Exp.absLt] using helt'
  -- Integer decomposition of `a.m * b.m = m * 2^k + rem` (k = 61 if big else 60)
  have hmid_lt : p.mid.toNat < 2 ^ 32 := p.mid.isLt
  have hlow_lt : p.low.toNat < 2 ^ 32 := p.low.isLt
  have hab_abs : (a.m.toInt * b.m.toInt).natAbs = a.m.toInt.natAbs * b.m.toInt.natAbs :=
    Int.natAbs_mul _ _
  have hab_lo : 2 ^ 120 ≤ (a.m.toInt * b.m.toInt).natAbs := by
    rw [hab_abs]
    calc 2 ^ 120 = 2 ^ 60 * 2 ^ 60 := by rw [← Nat.pow_add]
      _ ≤ a.m.toInt.natAbs * b.m.toInt.natAbs := Nat.mul_le_mul ha_abs.1 hb_abs.1
  have hab_hi : (a.m.toInt * b.m.toInt).natAbs ≤ 2 ^ 122 := by
    rw [hab_abs]
    calc a.m.toInt.natAbs * b.m.toInt.natAbs ≤ 2 ^ 61 * 2 ^ 61 := Nat.mul_le_mul ha_abs.2 hb_abs.2
      _ = 2 ^ 122 := by rw [← Nat.pow_add]
  have hab_nz : a.m.toInt * b.m.toInt ≠ 0 := by omega
  have htop_b : -(2 ^ 58 : Int) ≤ p.top.toInt ∧ p.top.toInt ≤ (2 ^ 58 : Int) := by omega
  have htopHi_i : topHi.toInt = p.top.toInt / 2 ^ 32 := hi32_toInt p.top
  have hbig_iff : big = true ↔ (p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int)) := by
    have h1 := topHi_big_iff topHi
    dsimp only [big]; rw [h1]; omega
  have hsh_le : sh ≤ 32 := by
    dsimp only [sh]; by_cases hbg : big = true
    · rw [ite_eq_left hbg]; decide
    · rw [ite_eq_right hbg]; decide
  have hnum_b : -(2 ^ 95 : Int) ≤ (p.top.toInt * 2 ^ 32 + (p.mid.toNat : Int)) * (2 ^ sh : Int) ∧
      (p.top.toInt * 2 ^ 32 + (p.mid.toNat : Int)) * (2 ^ sh : Int) < (2 ^ 95 : Int) := by
    dsimp only [sh]; by_cases hbg : big = true
    · rw [ite_eq_left hbg]; omega
    · rw [ite_eq_right hbg]; omega
  have hm_eq : m.toInt = ((p.top.toInt * 2 ^ 32 + (p.mid.toNat : Int)) * (2 ^ sh : Int)) / 2 ^ 32 := by
    have htop_split : makeI64 topLo topHi = p.top := makeI64_split p.top
    have hfun := funnelShl_pair_toInt p.mid topLo topHi sh hsh_le
      (by rw [htop_split]; exact hnum_b.1) (by rw [htop_split]; exact hnum_b.2)
    rw [htop_split] at hfun; exact hfun
  let k : Nat := if big then 61 else 60
  let rem : Int := a.m.toInt * b.m.toInt - m.toInt * (2 ^ k : Int)
  have hrem_spec : 0 ≤ rem ∧ rem < (2 ^ k : Int) ∧
      (rem = 0 ↔ ((p.mid.toNat * 2 ^ sh) % 2 ^ 32 = 0 ∧ p.low.toNat = 0)) ∧
      (a.m.toInt * b.m.toInt > 0 → 2 ^ 60 ≤ m.toInt ∧ m.toInt ≤ 2 ^ 61 ∧ (m.toInt = 2 ^ 61 → rem = 0)) ∧
      (a.m.toInt * b.m.toInt < 0 → -(2 ^ 61 : Int) ≤ m.toInt ∧ m.toInt ≤ -(2 ^ 60 : Int) ∧ (m.toInt = -(2 ^ 60 : Int) → rem = 0)) := by
    by_cases hbg : big = true
    · have htop_bg : p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int) := hbig_iff.mp hbg
      have hk : k = 61 := ite_eq_left hbg
      have hsh : sh = 3 := ite_eq_left hbg
      have hm_v : m.toInt = ((p.top.toInt * 2 ^ 32 + (p.mid.toNat : Int)) * 8) / 2 ^ 32 := by
        simpa [hsh] using hm_eq
      have hrb := rem_split_3_bounds hprod (by omega) (by omega) (by omega) (by omega)
        hab_lo hab_hi htop_bg hm_v
      dsimp only [rem]; rw [hk, hsh]
      refine ⟨hrb.1, hrb.2.1, ?_, hrb.2.2.2.1, hrb.2.2.2.2⟩
      rw [hrb.2.2.1]; constructor <;> intro ⟨h1, h2⟩ <;> exact ⟨by omega, by omega⟩
    · have htop_nb : -(2 ^ 57 : Int) ≤ p.top.toInt ∧ p.top.toInt < (2 ^ 57 : Int) := by
        have := (not_congr hbig_iff).mp hbg; omega
      have hk : k = 60 := ite_eq_right hbg
      have hsh : sh = 4 := ite_eq_right hbg
      have hm_v : m.toInt = ((p.top.toInt * 2 ^ 32 + (p.mid.toNat : Int)) * 16) / 2 ^ 32 := by
        simpa [hsh] using hm_eq
      have hrb := rem_split_4_bounds hprod (by omega) (by omega) (by omega) (by omega)
        hab_lo hab_hi htop_nb hm_v
      dsimp only [rem]; rw [hk, hsh]
      refine ⟨hrb.1, hrb.2.1, ?_, hrb.2.2.2.1, hrb.2.2.2.2⟩
      rw [hrb.2.2.1]; constructor <;> intro ⟨h1, h2⟩ <;> exact ⟨by omega, by omega⟩
  have hm_abs : -(2 ^ 61 : Int) ≤ m.toInt ∧ m.toInt ≤ (2 ^ 61 : Int) := by
    by_cases hp : a.m.toInt * b.m.toInt > 0
    · have h := hrem_spec.2.2.2.1 hp
      exact ⟨Int.le_trans (by omega) h.1, h.2.1⟩
    · have hn : a.m.toInt * b.m.toInt < 0 := by
        rcases Int.le_iff_lt_or_eq.mp (Int.not_lt.mp hp) with hlt | heq
        · exact hlt
        · exact absurd heq hab_nz
      have h := hrem_spec.2.2.2.2 hn
      exact ⟨h.1, Int.le_trans h.2.1 (by omega)⟩
  have hinexact_eq : inexact = decide (m.toInt % 256 ≠ 0 ∨ rem ≠ 0) :=
    dir_inexact_eq lo p.mid p.low m sh rem (makeI64_lo32 _ _).symm hrem_spec.2.2.1
  have hm0_toInt : m0.toInt = (m.toInt / 256) * 256 := bv64_and_not_ff_toInt m hm_abs.1 hm_abs.2
  have hP_decomp : a.m.toInt * b.m.toInt = m.toInt * (2 ^ k : Int) + rem := by
    dsimp only [rem]
    rw [Int.add_comm]
    exact (Int.sub_add_cancel (a.m.toInt * b.m.toInt) (m.toInt * (2 ^ k : Int))).symm
  have hdir := int_mul_dir_spec hrm hab_nz hP_decomp hrem_spec.1 hrem_spec.2.1
    ⟨hrem_spec.2.2.2.1, hrem_spec.2.2.2.2⟩
  dsimp only at hdir
  have hab_bin_le : 2 ^ (k + 60) ≤ (a.m.toInt * b.m.toInt).natAbs ∧
      (a.m.toInt * b.m.toInt).natAbs ≤ 2 ^ (k + 61) := by
    by_cases hbg : big = true
    · have hk : k = 61 := ite_eq_left hbg
      have htop_bg : p.top.toInt ≥ (2 ^ 57 : Int) ∨ p.top.toInt < -(2 ^ 57 : Int) := hbig_iff.mp hbg
      rw [hk]
      exact prod_bin_le_3 hprod (Int.natCast_nonneg _) (Int.ofNat_lt.mpr hmid_lt)
        (Int.natCast_nonneg _) (Int.ofNat_lt.mpr hlow_lt) hab_hi htop_bg
    · have hk : k = 60 := ite_eq_right hbg
      have htop_nb : -(2 ^ 57 : Int) ≤ p.top.toInt ∧ p.top.toInt < (2 ^ 57 : Int) := by
        have := (not_congr hbig_iff).mp hbg; omega
      rw [hk]
      exact prod_bin_le_4 hprod (Int.natCast_nonneg _) (Int.ofNat_lt.mpr hmid_lt)
        (Int.natCast_nonneg _) (Int.ofNat_lt.mpr hlow_lt) hab_lo htop_nb
  clear hrem_spec hm_eq hnum_b hsh_le hprod hP_decomp
  have hmOut_toInt : mOut.toInt = dirMantOut rm m.toInt (decide (m.toInt % 256 ≠ 0 ∨ rem ≠ 0)) := by
    have hadd_ok : (m0 + 0x100#64).toInt = (m.toInt / 256) * 256 + 256 :=
      m0_add_256_toInt m hm_abs.1 hm_abs.2
    dsimp only [mOut]
    unfold dirMulRoundMant dirMantOut
    rcases hrm with rfl | rfl | rfl
    · rw [hinexact_eq]
      by_cases hc : (decide (m.toInt < 0) && decide (m.toInt % 256 ≠ 0 ∨ rem ≠ 0)) = true
      · rw [ite_eq_left hc, ite_eq_left hc, hadd_ok]
      · rw [ite_eq_right hc, ite_eq_right hc, hm0_toInt]
    · exact hm0_toInt
    · rw [hinexact_eq]
      by_cases hc : decide (m.toInt % 256 ≠ 0 ∨ rem ≠ 0) = true
      · rw [ite_eq_left hc, ite_eq_left hc, hadd_ok]
      · rw [ite_eq_right hc, ite_eq_right hc, hm0_toInt]
  have hmOut_b : (a.m.toInt * b.m.toInt > 0 → 2 ^ 60 ≤ mOut.toInt ∧ mOut.toInt ≤ 2 ^ 61) ∧
      (a.m.toInt * b.m.toInt < 0 → -(2 ^ 61 : Int) ≤ mOut.toInt ∧ mOut.toInt ≤ -(2 ^ 60 : Int)) := by
    rw [hmOut_toInt]; unfold dirMantOut; exact ⟨hdir.1, hdir.2.1⟩
  have hmOut_abs : 2 ^ 60 ≤ mOut.toInt.natAbs ∧ mOut.toInt.natAbs ≤ 2 ^ 61 := by
    by_cases hp : a.m.toInt * b.m.toInt > 0
    · have := hmOut_b.1 hp; omega
    · have := hmOut_b.2 (by omega); omega
  have hmOut_low : (mOut &&& 0xFF#64) = 0#64 := by
    apply (ufp64_low8_zero_iff mOut).mpr
    have ⟨q, hq⟩ := dirMantOut_dvd256 rm m.toInt (decide (m.toInt % 256 ≠ 0 ∨ rem ≠ 0))
    rw [← hmOut_toInt] at hq
    exact ⟨q.natAbs, by rw [hq, Int.natAbs_mul]; rfl⟩
  have hr_valid : (⟨mOut, e⟩ : Ufp64).Valid :=
    valid_of_finite_inRange he_eq hmOut_abs.1 hmOut_abs.2 hmOut_low he_b.1 he_b.2
  refine ⟨hr_valid, Or.inr ?_⟩
  rw [spec_mul_dir_finite hP rm (ufp64ToDouble_finite_isFinite ha hae).1
        (ufp64ToDouble_finite_isFinite hb hbe).1]
  dsimp only
  rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe]
  let q : Rat := ((a.m.toInt : Rat) * (2 : Rat) ^ (ea - 60)) *
                 ((b.m.toInt : Rat) * (2 : Rat) ^ (eb - 60))
  have hq_eq : q = ((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) *
      (2 : Rat) ^ (ev - 52) := by
    have hk_add : (ea - 60) + (eb - 60) = (ev - 52) - ((k + 8 : Nat) : Int) := by
      dsimp only [ev, k]; by_cases hbg : big = true
      · rw [ite_eq_left hbg, ite_eq_left hbg]; omega
      · rw [ite_eq_right hbg, ite_eq_right hbg]; omega
    have hpow : (2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60) =
        (2 : Rat) ^ (ev - 52) / ((2 ^ (k + 8) : Nat) : Rat) := by
      rw [← RoundInterval.zpow_add' (by decide), hk_add, RoundInterval.zpow_sub' (by decide),
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    calc q = ((a.m.toInt : Rat) * (b.m.toInt : Rat)) *
               ((2 : Rat) ^ (ea - 60) * (2 : Rat) ^ (eb - 60)) := by dsimp [q]; grind
      _ = ((a.m.toInt : Rat) * (b.m.toInt : Rat)) *
            ((2 : Rat) ^ (ev - 52) / ((2 ^ (k + 8) : Nat) : Rat)) := by rw [hpow]
      _ = ((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) *
            (2 : Rat) ^ (ev - 52) := by rw [Rat.intCast_mul]; grind
  have hD_pos : (0 : Rat) < ((2 ^ (k + 8) : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos _)
  have hpow_pos : (0 : Rat) < (2 : Rat) ^ (ev - 52) := RoundInterval.zpow_pos' (by decide) _
  have hq_sign : (0 < mOut.toInt ∧ 0 < q) ∨ (mOut.toInt < 0 ∧ q < 0) := by
    by_cases hp : a.m.toInt * b.m.toInt > 0
    · left
      refine ⟨by have := hmOut_b.1 hp; omega, ?_⟩
      rw [hq_eq, Rat.div_def]
      have hpos_r : (0 : Rat) < ((a.m.toInt * b.m.toInt : Int) : Rat) := by
        have := Rat.intCast_lt_intCast.mpr hp; simpa using this
      exact Rat.mul_pos (Rat.mul_pos hpos_r (Rat.inv_pos.mpr hD_pos)) hpow_pos
    · right
      have hn : a.m.toInt * b.m.toInt < 0 := by omega
      refine ⟨by have := hmOut_b.2 hn; omega, ?_⟩
      rw [hq_eq, Rat.div_def]
      have hneg_r : (0 : Rat) < ((-(a.m.toInt * b.m.toInt) : Int) : Rat) := by
        have := Rat.intCast_lt_intCast.mpr (by omega : (0 : Int) < -(a.m.toInt * b.m.toInt))
        simpa using this
      have hpos : (0 : Rat) < ((-(a.m.toInt * b.m.toInt) : Int) : Rat) *
          ((2 ^ (k + 8) : Nat) : Rat)⁻¹ * (2 : Rat) ^ (ev - 52) :=
        Rat.mul_pos (Rat.mul_pos hneg_r (Rat.inv_pos.mpr hD_pos)) hpow_pos
      rw [Rat.intCast_neg] at hpos; grind
  have hq_nz : q ≠ 0 := by
    rcases hq_sign with ⟨_, hp⟩ | ⟨_, hn⟩
    · exact Rat.ne_of_gt hp
    · exact Rat.ne_of_lt hn
  have hq_lt_iff : decide (q < 0) = decide (a.m.toInt * b.m.toInt < 0) := by
    rcases hq_sign with ⟨hp, hqp⟩ | ⟨hn, hqn⟩
    · have h1 : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hqp)
      have h2 : ¬(a.m.toInt * b.m.toInt < 0) := by
        intro h; have := hmOut_b.2 h; omega
      simp [h1, h2]
    · have h2 : a.m.toInt * b.m.toInt < 0 := by
        by_cases hlt : a.m.toInt * b.m.toInt < 0; exact hlt
        have := hmOut_b.1 (by omega); omega
      simp [hqn, h2]
  have hdiv_abs : (if q < 0 then -q else q) / (2 : Rat) ^ (ev - 52) =
      ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) := by
    have hdiv_er : q / (2 : Rat) ^ (ev - 52) =
        ((a.m.toInt * b.m.toInt : Int) : Rat) / ((2 ^ (k + 8) : Nat) : Rat) := by
      rw [hq_eq, Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hpow_pos), Rat.mul_one]
    rcases hq_sign with ⟨_, hqp⟩ | ⟨_, hqn⟩
    · have h1 : ¬(q < 0) := Rat.not_lt.mpr (Rat.le_of_lt hqp)
      have hpos : a.m.toInt * b.m.toInt > 0 := by
        by_cases hgt : a.m.toInt * b.m.toInt > 0; exact hgt
        have := hmOut_b.2 (by omega); omega
      rw [ite_eq_right h1, hdiv_er]
      have hna : ((a.m.toInt * b.m.toInt).natAbs : Rat) = ((a.m.toInt * b.m.toInt : Int) : Rat) := by
        rw [← Rat.intCast_natCast]; exact congrArg (fun z : Int => (z : Rat)) (by omega)
      rw [hna]
    · rw [ite_eq_left hqn]
      have hneg : a.m.toInt * b.m.toInt < 0 := by
        by_cases hlt : a.m.toInt * b.m.toInt < 0; exact hlt
        have := hmOut_b.1 (by omega); omega
      have hnq : -q / (2 : Rat) ^ (ev - 52) = -(q / (2 : Rat) ^ (ev - 52)) := by
        rw [Rat.div_def, Rat.div_def, Rat.neg_mul]
      rw [hnq, hdiv_er, Rat.div_def, ← Rat.neg_mul, ← Rat.div_def]
      have hna : ((a.m.toInt * b.m.toInt).natAbs : Rat) = -((a.m.toInt * b.m.toInt : Int) : Rat) := by
        rw [← Rat.intCast_natCast,
            show ((a.m.toInt * b.m.toInt).natAbs : Int) = -(a.m.toInt * b.m.toInt) by omega,
            Rat.intCast_neg]
      rw [hna]
  rw [ite_eq_right hq_nz]
  by_cases hmax : (a.m.toInt * b.m.toInt).natAbs = 2 ^ (k + 61)
  · have hmOut_61 : mOut.toInt.natAbs = 2 ^ 61 := by
      have h := hdir.2.2
      have hmOut' := hmOut_toInt; unfold dirMantOut at hmOut'
      rw [← hmOut'] at h
      have hx53 : ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) = ((2 ^ 53 : Nat) : Rat) := by
        rw [hmax, show k + 61 = 53 + (k + 8) by omega, Nat.pow_add, Rat.natCast_mul,
            Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hD_pos), Rat.mul_one]
      rw [hx53, roundToInt_nat] at h
      have hdvd := (ufp64_low8_zero_iff mOut).mp hmOut_low
      rcases hdvd with ⟨q, hq⟩
      have hq53 : q = 2 ^ 53 := by
        rw [hq, Nat.mul_div_right _ (by decide : 0 < 256)] at h; exact h
      rw [hq, hq53]
    let neg := decide (q < 0)
    let a_r := if neg then -q else q
    have ha_r_eq : a_r = (2 : Rat) ^ (ev + 1) := by
      have h1 : a_r = if q < 0 then -q else q := by
        dsimp only [a_r, neg]; by_cases hlt : q < 0 <;> simp [hlt]
      rw [h1]
      have h2 : (if q < 0 then -q else q) =
          ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) * (2 : Rat) ^ (ev - 52) := by
        rw [← hdiv_abs, Rat.div_def, Rat.mul_assoc,
            Rat.inv_mul_cancel _ (Rat.ne_of_gt hpow_pos), Rat.mul_one]
      have hdiv53 : ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) =
          ((2 ^ 53 : Nat) : Rat) := by
        rw [hmax, show k + 61 = 53 + (k + 8) by omega, Nat.pow_add, Rat.natCast_mul,
            Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hD_pos), Rat.mul_one]
      rw [h2, hdiv53,
          show ((2 ^ 53 : Nat) : Rat) = (2 : Rat) ^ (53 : Int) by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl,
                show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast'],
          ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
      congr 1; omega
    have hfl1 : floorLog2 a_r = ev + 1 := by
      rw [ha_r_eq]; exact floorLog2_eq_of_bounds Rat.le_refl (by
        have h2 : (2 : Rat) ^ (ev + 1 + 1) = (2 : Rat) ^ (ev + 1) * 2 := by
          rw [RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; simp
        have hp := RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (ev + 1)
        rw [h2]; grind)
    have hQ1 : Format.binary64.quantumExp (floorLog2 a_r) = ev + 1 - 52 := by
      rw [hfl1]; change max (ev + 1) (-1022) - 52 = ev + 1 - 52; omega
    have hdiv52 : a_r / (2 : Rat) ^ Format.binary64.quantumExp (floorLog2 a_r) = ((2 ^ 52 : Nat) : Rat) := by
      rw [hQ1, ha_r_eq, ← RoundInterval.zpow_sub' (by decide : (0 : Rat) < 2),
          show ev + 1 - (ev + 1 - 52) = ((52 : Nat) : Int) by omega,
          show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    have hm52 : roundToInt rm neg (a_r / (2 : Rat) ^ Format.binary64.quantumExp (floorLog2 a_r)) = 2 ^ 52 := by
      rw [hdiv52, roundToInt_nat]
    have hneg_msb : neg = mOut.msb := by
      dsimp only [neg]; rw [BitVec.msb_eq_toInt]
      rcases hq_sign with ⟨hp, hqp⟩ | ⟨hn, hqn⟩
      · simp [Rat.not_lt.mpr (Rat.le_of_lt hqp), show ¬(mOut.toInt < 0) by omega]
      · simp [hqn, hn]
    have hdec := ufp64ToDouble_normal_eq61 hr_valid he_eq (by omega) hmOut_61
    rw [← hneg_msb] at hdec
    have hfb : Format.binary64.fracBits = 52 := rfl
    have hp53 : Format.binary64.p = 53 := rfl
    have hemin : Format.binary64.emin = -1022 := rfl
    have hmaxq : Format.binary64.maxQuantumExp = 971 := rfl
    have hno : ¬(971 < ev + 1 - 52) := by omega
    have hbe_eq : (ev + 1 - 52 - (-1022 - ((52 : Nat) : Int)) + 1).toNat = (ev + 1024).toNat := by congr 1; omega
    have hv_ok : (Value.finite neg (ev + 1024).toNat 0 : Value Format.binary64).Valid := by
      unfold Value.Valid; change (ev + 1024).toNat < 2047 ∧ 0 < 2 ^ 52; omega
    have hval : (roundWith .afterRounding Format.binary64 rm q).1 =
        Value.finite neg (ev + 1024).toNat 0 := by
      unfold roundWith; rw [ite_eq_right hq_nz]; dsimp only
      have ha' : (if decide (q < 0) = true then -q else q) = a_r := rfl
      rw [ha', hm52, hQ1, hp53, hfb, hemin, hmaxq,
          ite_eq_right (by omega : (2 ^ 52 : Nat) ≠ 2 ^ 53)]
      dsimp only
      rw [ite_eq_right hno,
          ite_eq_right (Nat.lt_irrefl (2 ^ 52 : Nat)),
          Nat.sub_self, hbe_eq]
    apply decode_injective (f := Format.binary64)
    rw [hdec, RoundInterval.roundBits_fst]; unfold round; rw [hval, decode_encode hv_ok]
  · have hab_bin : 2 ^ (k + 60) ≤ (a.m.toInt * b.m.toInt).natAbs ∧
        (a.m.toInt * b.m.toInt).natAbs < 2 ^ (k + 61) := ⟨hab_bin_le.1, by omega⟩
    have hbin : (2 : Rat) ^ ev ≤ (if q < 0 then -q else q) ∧
        (if q < 0 then -q else q) < (2 : Rat) ^ (ev + 1) := by
      have h1 : (if q < 0 then -q else q) =
          ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) * (2 : Rat) ^ (ev - 52) := by
        rw [← hdiv_abs, Rat.div_def, Rat.mul_assoc,
            Rat.inv_mul_cancel _ (Rat.ne_of_gt hpow_pos), Rat.mul_one]
      have hlo_r : ((2 ^ 52 : Nat) : Rat) ≤
          ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) := by
        rw [rat_le_div_iff hD_pos, ← Rat.natCast_mul, ← Nat.pow_add,
            show 52 + (k + 8) = k + 60 by omega]
        exact Rat.natCast_le_natCast.mpr hab_bin.1
      have hhi_r : ((a.m.toInt * b.m.toInt).natAbs : Rat) / ((2 ^ (k + 8) : Nat) : Rat) <
          ((2 ^ 53 : Nat) : Rat) := by
        rw [rat_div_lt_iff hD_pos, ← Rat.natCast_mul, ← Nat.pow_add,
            show 53 + (k + 8) = k + 61 by omega]
        exact Rat.natCast_lt_natCast.mpr hab_bin.2
      have hmul_le : ∀ (u v w : Rat), u ≤ v → 0 < w → u * w ≤ v * w := fun u v w h hw => by
        by_cases he : u = v; rw [he]; exact Rat.le_refl
        have := Rat.mul_pos (by grind : 0 < v - u) hw; grind
      have hmul_lt : ∀ (u v w : Rat), u < v → 0 < w → u * w < v * w := fun u v w h hw => by
        have := Rat.mul_pos (by grind : 0 < v - u) hw; grind
      rw [h1]
      have h252 : ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (ev - 52) = (2 : Rat) ^ ev := by
        rw [show ((2 ^ 52 : Nat) : Rat) = (2 : Rat) ^ (52 : Int) by
              rw [show (52 : Int) = ((52 : Nat) : Int) from rfl,
                  show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast'],
            ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
        congr 1; omega
      have h253 : ((2 ^ 53 : Nat) : Rat) * (2 : Rat) ^ (ev - 52) = (2 : Rat) ^ (ev + 1) := by
        rw [show ((2 ^ 53 : Nat) : Rat) = (2 : Rat) ^ (53 : Int) by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl,
                  show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast'],
            ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
        congr 1; omega
      exact ⟨by rw [← h252]; exact hmul_le _ _ _ hlo_r hpow_pos,
             by rw [← h253]; exact hmul_lt _ _ _ hhi_r hpow_pos⟩
    have hround_eq : roundToInt rm (decide (q < 0))
        ((if q < 0 then -q else q) / (2 : Rat) ^ (ev - 52)) = r.m.toInt.natAbs / 256 := by
      rw [hq_lt_iff, hdiv_abs]
      have h := hdir.2.2
      have hmOut' := hmOut_toInt; unfold dirMantOut at hmOut'
      rw [← hmOut'] at h
      exact h.symm
    exact (roundBits_ufp64_dir hr_valid he_eq (by omega) (by omega) hq_nz hq_sign hbin hround_eq).symm

/-- Core fast-path + fallback proof for `ufp64MulDir`. -/
theorem ufp64MulDir_spec (P : Policy) (hP : StdPolicy P) {rm : RoundingMode} (hrm : isDirectedRM rm)
    (a b : Ufp64) (ha : a.Valid) (hb : b.Valid) :
    (ufp64MulDir P rm a b).Valid ∧
    bitsEq (ufp64ToDouble (ufp64MulDir P rm a b))
           ((Spec.mul P Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  unfold ufp64MulDir
  dsimp only
  let p := ufp64MulExact a.m b.m
  let topHi := hi32 p.top
  let topLo := lo32 p.top
  let big : Bool := ((topHi + 0x02000000#32) >>> 26) != 0#32
  let sh : Nat := if big then 3 else 4
  let lo := ptxFunnelShl p.mid topLo sh
  let m := makeI64 lo (ptxFunnelShl topLo topHi sh)
  let e0 := a.exp.add b.exp
  let e := if big then e0.add (.finite 1) else e0
  let inexact := (((lo &&& 0xFF#32) ||| (p.mid <<< sh) ||| p.low) != 0#32)
  let m0 := m &&& ~~~0xFF#64
  let mOut := dirMulRoundMant rm m m0 inexact
  by_cases helt : e.absLt 1022 = true
  · rw [ufp64MulDirAux_inRange helt]
    have hexp_fin := exp_absLt_finite_cases a.exp b.exp big helt
    rcases hexp_fin with ⟨⟨ea, hae⟩, ⟨eb, hbe⟩⟩
    have ha_abs : 2 ^ 60 ≤ a.m.toInt.natAbs ∧ a.m.toInt.natAbs ≤ 2 ^ 61 := by
      have h := ha; unfold Ufp64.Valid at h; rw [hae] at h; exact ⟨h.1, h.2.1⟩
    have hb_abs : 2 ^ 60 ≤ b.m.toInt.natAbs ∧ b.m.toInt.natAbs ≤ 2 ^ 61 := by
      have h := hb; unfold Ufp64.Valid at h; rw [hbe] at h; exact ⟨h.1, h.2.1⟩
    have hprod : p.top.toInt * 2 ^ 64 + (p.mid.toNat : Int) * 2 ^ 32 + (p.low.toNat : Int) =
        a.m.toInt * b.m.toInt := ufp64MulExact_spec a.m b.m (by omega) (by omega)
    exact ufp64MulDir_fast_core P hP hrm a b ha hb ea eb hae hbe p hprod helt
  · have helt_f : e.absLt 1022 = false := Bool.eq_false_iff.mpr helt
    by_cases hnegInf : (e == .negInf) = true
    · have he_neg : e = .negInf := beq_iff_eq.mp hnegInf
      rw [ufp64MulDirAux_negInf he_neg]
      have hzero_valid : (⟨if (a.m ^^^ b.m).msb then -kUfp64One else kUfp64One, .negInf⟩ : Ufp64).Valid := by
        cases (a.m ^^^ b.m).msb
        · exact ⟨by decide, by decide, by decide⟩
        · exact ⟨by decide, by decide, by decide⟩
      refine ⟨hzero_valid, Or.inr ?_⟩
      have hzero_cases := exp_negInf_cases a.exp b.exp big he_neg
      have ha_fin : Bits.isFinite (f := Format.binary64) (ufp64ToDouble a) = true ∧
          Bits.sign (f := Format.binary64) (ufp64ToDouble a) = a.m.msb := by
        rcases hzero_cases with ⟨hae, _⟩ | ⟨⟨ea, hae⟩, _⟩
        · have hz := ufp64ToDouble_zero_props ha hae
          exact ⟨hz.1, hz.2.1⟩
        · have hf := ufp64ToDouble_finite_isFinite ha hae
          exact ⟨hf.1, hf.2.2⟩
      have hb_fin : Bits.isFinite (f := Format.binary64) (ufp64ToDouble b) = true ∧
          Bits.sign (f := Format.binary64) (ufp64ToDouble b) = b.m.msb := by
        rcases hzero_cases with ⟨_, hbe | ⟨eb, hbe⟩⟩ | ⟨_, hbe⟩
        · have hz := ufp64ToDouble_zero_props hb hbe
          exact ⟨hz.1, hz.2.1⟩
        · have hf := ufp64ToDouble_finite_isFinite hb hbe
          exact ⟨hf.1, hf.2.2⟩
        · have hz := ufp64ToDouble_zero_props hb hbe
          exact ⟨hz.1, hz.2.1⟩
      have hprod0 : (decode (f := Format.binary64) (ufp64ToDouble a)).rat *
          (decode (f := Format.binary64) (ufp64ToDouble b)).rat = 0 := by
        rcases hzero_cases with ⟨hae, _⟩ | ⟨_, hbe⟩
        · rw [(ufp64ToDouble_zero_props ha hae).2.2, Rat.zero_mul]
        · rw [(ufp64ToDouble_zero_props hb hbe).2.2, Rat.mul_zero]
      rw [spec_mul_dir_finite hP rm ha_fin.1 hb_fin.1]
      dsimp only
      rw [hprod0, ite_eq_left rfl, ha_fin.2, hb_fin.2, ufp64ToDouble_negInf hzero_valid rfl]
      have hsign_eq : (if (a.m ^^^ b.m).msb = true then -kUfp64One else kUfp64One).msb =
          (a.m.msb != b.m.msb) := by
        rw [BitVec.msb_xor]
        cases a.m.msb <;> cases b.m.msb <;> decide
      rw [hsign_eq]
    · rw [ufp64MulDirAux_fallback helt_f (Bool.eq_false_iff.mpr hnegInf)]
      exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩

/-- **`ufp64_mul_{rz,rd,ru}` preserves `Valid`.** -/
theorem ufp64MulDir_valid (P : Policy) (hP : StdPolicy P) {rm : RoundingMode} (hrm : isDirectedRM rm)
    (a b : Ufp64) (ha : a.Valid) (hb : b.Valid) :
    (ufp64MulDir P rm a b).Valid :=
  (ufp64MulDir_spec P hP hrm a b ha hb).1

/-- **`ufp64_mul_{rz,rd,ru}` is bit-exact against `IEEEFloat.Spec.mul`.** -/
theorem ufp64MulDir_correct (P : Policy) (hP : StdPolicy P) {rm : RoundingMode} (hrm : isDirectedRM rm)
    (a b : Ufp64) (ha : a.Valid) (hb : b.Valid) :
    bitsEq (ufp64ToDouble (ufp64MulDir P rm a b))
           ((Spec.mul P Format.binary64 rm (ufp64ToDouble a) (ufp64ToDouble b)).1) :=
  (ufp64MulDir_spec P hP hrm a b ha hb).2

end Ufp64Proofs.Directed
