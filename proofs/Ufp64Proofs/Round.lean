import Ufp64Proofs.Cmp
import Ufp64Proofs.Spec

/-!
# Formal proof of `detail/ufp64/round.cuh`

Models and verifies `trunc`, `floor`, `ceil`, and `ldexp` on valid exact
`Ufp64` values against IEEE-754 binary64 `roundToIntegral*` and `scaleB`.
Also exports generic nearest-even rounding bridge lemmas (`roundBits_ne_*`)
reused by `Ufp64Proofs.Cvt` for `Format.binary32`.
-/

namespace Ufp64Proofs.Round

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Cmp

private theorem rat_neg_lt_zero {a : Rat} (ha : 0 < a) : -a < 0 := by
  have h := rat_mul_neg_of_neg_of_pos (by decide : (-1 : Rat) < 0) ha
  rwa [Rat.neg_mul, Rat.one_mul] at h

/-! ## Exact models of `detail/ufp64/round.cuh` -/

inductive RoundDir where
  | trunc | floor | ceil | roundAway | rintEven
  deriving DecidableEq, Repr

/-- Exact-mode `detail::unpacked::normalize_60` (`|m| = 2^61 -> (2^60, e + 1)`). -/
def normalize60Exact (x : Ufp64) : Bool × BitVec 64 × Int :=
  let neg := x.m.toInt < 0
  let mag := if neg then 0#64 - x.m else x.m
  match x.exp with
  | .finite e =>
      if mag == (1#64 <<< 61) then (neg, mag >>> 1, e + 1) else (neg, mag, e)
  | _ => (neg, mag, 0)

def ufp64RoundInt (dir : RoundDir) (x : Ufp64) : Ufp64 :=
  if ufp64IsNaN x || ufp64IsInf x || ufp64IsZero x then x
  else
    let (neg, mag, e) := normalize60Exact x
    if mag == 0#64 then ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
    else if e ≥ 52 then x
    else if e < 0 then
      match dir with
      | .trunc => ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
      | .floor => if neg then ⟨-kUfp64One, .finite 0⟩ else ⟨kUfp64One, .negInf⟩
      | .ceil  => if neg then ⟨-kUfp64One, .negInf⟩ else ⟨kUfp64One, .finite 0⟩
      | .roundAway =>
          if e == -1 then ⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩
          else ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
      | .rintEven =>
          if e == -1 && (1#64 <<< 60).ult mag then ⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩
          else ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
    else
      let fracBits := (60 - e).toNat
      let unit := 1#64 <<< fracBits
      let frac := mag &&& (unit - 1#64)
      let intMag0 := mag &&& ~~~(unit - 1#64)
      let half := unit >>> 1
      let intMag1 :=
        match dir with
        | .trunc => intMag0
        | .floor => if neg && frac != 0#64 then intMag0 + unit else intMag0
        | .ceil  => if !neg && frac != 0#64 then intMag0 + unit else intMag0
        | .roundAway => if !(frac.ult half) then intMag0 + unit else intMag0
        | .rintEven  => if half.ult frac || (frac == half && (intMag0 &&& unit) != 0#64)
                        then intMag0 + unit else intMag0
      let (intMag, eOut) :=
        if intMag1 == (1#64 <<< 61) then (intMag1 >>> 1, e + 1) else (intMag1, e)
      ⟨if neg then -intMag else intMag, .finite eOut⟩

def ufp64Trunc (x : Ufp64) : Ufp64 := ufp64RoundInt .trunc x
def ufp64Floor (x : Ufp64) : Ufp64 := ufp64RoundInt .floor x
def ufp64Ceil  (x : Ufp64) : Ufp64 := ufp64RoundInt .ceil x
def ufp64Round (x : Ufp64) : Ufp64 := ufp64RoundInt .roundAway x
def ufp64Rint  (x : Ufp64) : Ufp64 := ufp64RoundInt .rintEven x

/-- Exact model of `fp64_emu::ldexp(x, n)` for `n : BitVec 32`. -/
def ufp64Ldexp (x : Ufp64) (n : BitVec 32) : Ufp64 :=
  let ni : Int := n.toInt
  if ni = 0 || ufp64IsNaN x || ufp64IsZero x || ufp64IsInf x then x
  else
    let nc : Int := if ni > 4096 then 4096 else if ni < -4096 then -4096 else ni
    match x.exp with
    | .finite e0 =>
        let eSum := e0 + nc
        if -1022 < eSum ∧ eSum < 1022 then ⟨x.m, .finite eSum⟩
        else
          let (neg, mag, e) := normalize60Exact x
          if mag == 0#64 then ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
          else
            let newE := e + nc
            if newE > 1023 then ⟨if neg then -kUfp64One else kUfp64One, .posInf⟩
            else if newE < -1075 then ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
            else if newE ≥ -1022 then ⟨if neg then -mag else mag, .finite newE⟩
            else
              let drop := (-1014 - newE).toNat
              let half := 1#64 <<< (drop - 1)
              let mask := (1#64 <<< drop) - 1#64
              let rem := mag &&& mask
              let hi0 := mag >>> drop
              let hi := if half.ult rem || (rem == half && (hi0 &&& 1#64) != 0#64)
                        then hi0 + 1#64 else hi0
              if hi == 0#64 then ⟨if neg then -kUfp64One else kUfp64One, .negInf⟩
              else
                let rounded0 := hi <<< drop
                let rounded := if rounded0 == (1#64 <<< 61) then rounded0 >>> 1 else rounded0
                let eOut := if rounded0 == (1#64 <<< 61) then newE + 1 else newE
                ⟨if neg then -rounded else rounded, .finite eOut⟩
    | _ => x

/-! ## IEEE-754 specifications for `roundToIntegral*` and `scaleB` -/

def ieeeRoundIntBits (rm : RoundingMode) (x : F64Bits) : F64Bits :=
  match decode (f := Format.binary64) x with
  | .nan _ _ => x
  | .inf _ => x
  | .finite s be m =>
      let v : Value Format.binary64 := .finite s be m
      if v.rat = 0 then x
      else
        let r : Int := Spec.roundInt Format.binary64 rm v
        if r = 0 then Spec.zero Format.binary64 s
        else (IEEEFloat.roundBits Format.binary64 .nearestEven (r : Rat)).1

def ieeeScaleB {P : Policy} (x : F64Bits) (n : Int) : F64Bits :=
  match decode (f := Format.binary64) x with
  | .nan _ _ => x
  | .inf _ => x
  | .finite s be m =>
      let v : Value Format.binary64 := .finite s be m
      if v.rat = 0 then x
      else (P.finite Format.binary64 .nearestEven (v.rat * (2 : Rat) ^ n) s).1

/-! ## Small core Lean 4 arithmetic helpers -/

theorem rat_floor_div_nat {m d : Nat} (hd : 0 < d) :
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

theorem rat_lt_div_iff {a b c : Rat} (hc : 0 < c) : a < b / c ↔ a * c < b := by
  constructor
  · intro h; have := rat_mul_lt_mul_right h hc; rwa [rat_div_mul_cancel_pos hc] at this
  · intro h; have := rat_div_lt_div_right h hc; rwa [rat_mul_div_cancel_pos hc] at this

theorem rat_div_lt_iff {a b c : Rat} (hc : 0 < c) : a / c < b ↔ a < b * c := by
  constructor
  · intro h; have := rat_mul_lt_mul_right h hc; rwa [rat_div_mul_cancel_pos hc] at this
  · intro h; have := rat_div_lt_div_right h hc; rwa [rat_mul_div_cancel_pos hc] at this

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h; have := rat_mul_le_mul_right h (Rat.le_of_lt hc); rwa [rat_div_mul_cancel_pos hc] at this
  · intro h; have := rat_div_le_div_right h hc; rwa [rat_mul_div_cancel_pos hc] at this

theorem rat_div_le_iff {a b c : Rat} (hc : 0 < c) : a / c ≤ b ↔ a ≤ b * c := by
  constructor
  · intro h; have := rat_mul_le_mul_right h (Rat.le_of_lt hc); rwa [rat_div_mul_cancel_pos hc] at this
  · intro h; have := rat_div_le_div_right h hc; rwa [rat_mul_div_cancel_pos hc] at this

theorem rat_div_eq_iff {a b c : Rat} (hc : 0 < c) : a / c = b ↔ a = b * c := by
  constructor
  · intro h; rw [← h, rat_div_mul_cancel_pos hc]
  · intro h; rw [h, rat_mul_div_cancel_pos hc]

private theorem rat_div_pow2_eq (a : Rat) (z : Int) :
    a / (2 : Rat) ^ z = a * (2 : Rat) ^ (-z) := by
  rw [Rat.div_def, Rat.zpow_neg]

private theorem two_zpow_pos (z : Int) : (0 : Rat) < (2 : Rat) ^ z :=
  RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) z

private theorem two_zpow_nat (n : Nat) : (2 : Rat) ^ (n : Int) = ((2 ^ n : Nat) : Rat) :=
  RoundInterval.zpow_natCast' 2 n

private theorem two_zpow_neg_nat (n : Nat) : (2 : Rat) ^ (-(n : Int)) = 1 / ((2 ^ n : Nat) : Rat) :=
  RoundInterval.zpow_neg_natCast 2 n

private theorem rat_add_div (a b c : Rat) : (a + b) / c = a / c + b / c := by
  rw [Rat.div_def, Rat.div_def, Rat.div_def, Rat.add_mul]

/-! ## Generic nearest-even rounding bridge lemmas (for any well-formed `Format`) -/

private theorem neg_encode_finite {f : Format} (_hf : f.WF) {be m : Nat}
    (hbe : be < f.maxBExp) (hm : m < 2 ^ f.fracBits) :
    Spec.neg f (encode (Value.finite false be m : Value f)) =
    encode (Value.finite true be m : Value f) := by
  have hv : (Value.finite false be m : Value f).Valid := ⟨hbe, hm⟩
  rw [← RoundInterval.encode_negate hv]; rfl

private theorem neg_spec_inf {f : Format} :
    Spec.neg f (Spec.inf f false) = Spec.inf f true := by
  unfold Spec.inf
  rw [← RoundInterval.encode_negate (v := (Value.inf false : Value f)) trivial]; rfl

private theorem neg_spec_zero {f : Format} (hf : f.WF) :
    Spec.neg f (Spec.zero f false) = Spec.zero f true := by
  have hz : (Value.finite false 0 0 : Value f).Valid := by
    refine ⟨?_, Nat.two_pow_pos _⟩
    unfold Format.maxBExp
    have h2 : 2 ^ 2 ≤ 2 ^ f.e := Nat.pow_le_pow_right (by decide) hf.1
    omega
  unfold Spec.zero Value.zero
  rw [← RoundInterval.encode_negate (v := (Value.finite false 0 0 : Value f)) hz]; rfl

private theorem roundBits_ne_of_pos_sign {f : Format} (hf : f.WF) {q : Rat} (hq : q ≠ 0)
    (bPos bNeg : Bits f) (hpos : (roundBits f .nearestEven (ratAbs q)).1 = bPos)
    (hneg : Spec.neg f bPos = bNeg) :
    (roundBits f .nearestEven q).1 = if decide (q < 0) then bNeg else bPos := by
  by_cases hlt : q < 0
  · simp only [hlt, decide_true, ite_true]
    have hq_eq : q = -(ratAbs q) := by unfold ratAbs; simp [hlt]
    have hne : ratAbs q ≠ 0 := by unfold ratAbs; simp [hlt]; grind
    rw [hq_eq, RoundInterval.roundBits_ne_neg hf hne, hpos, hneg]
  · simp only [hlt, decide_false, Bool.false_eq_true, ite_false]
    have hr : ratAbs q = q := by unfold ratAbs; simp [hlt]
    rwa [hr] at hpos

/-- Overflow bridge: `|q| / 2^maxQuantumExp ≥ 2^p - 1/2` rounds to `±Inf` under nearest-even. -/
theorem roundBits_ne_overflow {f : Format} (hf : f.WF) {q : Rat}
    (hq : ((2 ^ f.p : Nat) : Rat) - 1 / 2 ≤ ratAbs q / (2 : Rat) ^ f.maxQuantumExp) :
    (roundBits f .nearestEven q).1 = Spec.inf f (decide (q < 0)) := by
  have h2p_ge : (2 : Nat) ≤ 2 ^ f.p := by
    have : 1 ≤ f.p := by have := hf.2; omega
    calc (2 : Nat) = 2 ^ 1 := by decide
      _ ≤ 2 ^ f.p := Nat.pow_le_pow_right (by decide) this
  have h2p_r : (2 : Rat) ≤ ((2 ^ f.p : Nat) : Rat) := by exact_mod_cast h2p_ge
  have hmq_pos := two_zpow_pos f.maxQuantumExp
  have hr_pos : 0 < ratAbs q := by
    have h1 : (0 : Rat) < ((2 ^ f.p : Nat) : Rat) - 1 / 2 := by grind
    have h2 : (0 : Rat) < ratAbs q / (2 : Rat) ^ f.maxQuantumExp := by grind
    have := (rat_lt_div_iff hmq_pos).mp h2; grind
  have hq_ne : q ≠ 0 := by
    intro h0; subst h0; unfold ratAbs at hr_pos; simp at hr_pos
  have hpos_inf : (roundBits f .nearestEven (ratAbs q)).1 = Spec.inf f false := by
    rw [RoundInterval.roundBits_fst, RoundInterval.round_pos_eq f hr_pos]
    simp only
    have hp_succ : f.p = f.fracBits + 1 := by unfold Format.fracBits; have := hf.2; omega
    have hE_ge : f.emax ≤ floorLog2 (ratAbs q) := by
      have hpow_le : (2 : Rat) ^ f.emax ≤ ratAbs q := by
        have hfrac_lt : ((2 ^ f.fracBits : Nat) : Rat) < ((2 ^ f.p : Nat) : Rat) - 1 / 2 := by
          have hp : 2 ^ f.p = 2 ^ f.fracBits + 2 ^ f.fracBits := by
            rw [hp_succ, Nat.pow_succ, Nat.mul_two]
          have hfp : (1 : Nat) ≤ 2 ^ f.fracBits := Nat.two_pow_pos _
          have hfp_r : (1 : Rat) ≤ ((2 ^ f.fracBits : Nat) : Rat) := by exact_mod_cast hfp
          rw [hp, Rat.natCast_add]; grind
        have heq : (2 : Rat) ^ f.emax = ((2 ^ f.fracBits : Nat) : Rat) * (2 : Rat) ^ f.maxQuantumExp := by
          rw [← two_zpow_nat f.fracBits, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
          unfold Format.maxQuantumExp; congr 1; omega
        have hle := (rat_le_div_iff hmq_pos).mp hq
        rw [heq]
        have := rat_mul_lt_mul_right hfrac_lt hmq_pos
        grind
      by_cases hlt : floorLog2 (ratAbs q) < f.emax
      · exfalso
        have hup : ratAbs q < (2 : Rat) ^ (floorLog2 (ratAbs q) + 1) :=
          (IEEEFloat.floorLog2_spec hr_pos).2
        have hle2 : (2 : Rat) ^ (floorLog2 (ratAbs q) + 1) ≤ (2 : Rat) ^ f.emax :=
          RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
        grind
      · omega
    have hbias_ge : 1 ≤ f.bias := by
      unfold Format.bias
      have : 2 ≤ 2 ^ (f.e - 1) := by
        calc (2 : Nat) = 2 ^ 1 := by decide
          _ ≤ 2 ^ (f.e - 1) := Nat.pow_le_pow_right (by decide) (by have := hf.1; omega)
      omega
    have hQ_ge : f.maxQuantumExp ≤ RoundInterval.qOf f (ratAbs q) := by
      unfold RoundInterval.qOf Format.quantumExp Format.maxQuantumExp
      omega
    by_cases hQ_gt : f.maxQuantumExp < RoundInterval.qOf f (ratAbs q)
    · have hgt1 : f.maxQuantumExp < RoundInterval.qOf f (ratAbs q) + 1 := by omega
      by_cases hn : roundToInt .nearestEven false (ratAbs q / (2 : Rat) ^ RoundInterval.qOf f (ratAbs q)) = 2 ^ f.p
      · simp only [hn, ite_true, hgt1]; rfl
      · simp only [hn, ite_false, hQ_gt, ite_true]; rfl
    · have hQ_eq : RoundInterval.qOf f (ratAbs q) = f.maxQuantumExp := by omega
      rw [hQ_eq]
      have hne_rat : RoundInterval.NearEven (ratAbs q / (2 : Rat) ^ f.maxQuantumExp) (2 ^ f.p) := by
        have hlt_top : ratAbs q / (2 : Rat) ^ f.maxQuantumExp < ((2 ^ f.p : Nat) : Rat) := by
          have hfl : floorLog2 (ratAbs q) = f.emax := by
            unfold RoundInterval.qOf Format.quantumExp Format.maxQuantumExp at hQ_eq
            have hemin_le : f.emin ≤ f.emax := by
              unfold Format.emin Format.emax; omega
            omega
          have hup : ratAbs q < (2 : Rat) ^ (f.emax + 1) := by
            rw [← hfl]; exact (IEEEFloat.floorLog2_spec hr_pos).2
          have heq : (2 : Rat) ^ (f.emax + 1) =
              ((2 ^ f.p : Nat) : Rat) * (2 : Rat) ^ f.maxQuantumExp := by
            rw [← two_zpow_nat f.p, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
            unfold Format.maxQuantumExp; congr 1; omega
          rw [heq] at hup
          exact (rat_div_lt_iff hmq_pos).mpr hup
        by_cases heq_tie : ratAbs q / (2 : Rat) ^ f.maxQuantumExp = ((2 ^ f.p : Nat) : Rat) - 1 / 2
        · right
          refine ⟨Or.inl heq_tie, ?_⟩
          rw [hp_succ, Nat.pow_succ]; omega
        · left; grind
      have hrn : roundToInt .nearestEven false (ratAbs q / (2 : Rat) ^ f.maxQuantumExp) = 2 ^ f.p :=
        (RoundInterval.roundToInt_ne_eq_iff (Rat.le_of_lt (by rw [Rat.div_def]; exact Rat.mul_pos hr_pos (Rat.inv_pos.mpr hmq_pos))) false (2 ^ f.p)).mpr hne_rat
      simp only [hrn, ite_true, show f.maxQuantumExp < f.maxQuantumExp + 1 by omega]; rfl
  have h := roundBits_ne_of_pos_sign hf hq_ne (Spec.inf f false) (Spec.inf f true) hpos_inf neg_spec_inf
  cases hs : decide (q < 0) <;> simpa [hs] using h

/-- Underflow bridge: `0 < |q| ≤ (1/2) * 2^(emin - fracBits)` rounds to `±0` under nearest-even. -/
theorem roundBits_ne_underflow {f : Format} (hf : f.WF) {q : Rat}
    (hpos : 0 < ratAbs q)
    (hle : ratAbs q ≤ (1 / 2 : Rat) * (2 : Rat) ^ (f.emin - f.fracBits)) :
    (roundBits f .nearestEven q).1 = Spec.zero f (decide (q < 0)) := by
  have hq_ne : q ≠ 0 := by intro h0; subst h0; unfold ratAbs at hpos; simp at hpos
  have hqexp_pos := two_zpow_pos (f.emin - f.fracBits)
  have hpos_zero : (roundBits f .nearestEven (ratAbs q)).1 = Spec.zero f false := by
    rw [RoundInterval.roundBits_fst, RoundInterval.round_pos_eq f hpos]
    simp only
    have hlt_emin : ratAbs q < (2 : Rat) ^ f.emin := by
      have heq : (2 : Rat) ^ f.emin = ((2 ^ f.fracBits : Nat) : Rat) * (2 : Rat) ^ (f.emin - f.fracBits) := by
        rw [← two_zpow_nat f.fracBits, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
        congr 1; omega
      have hhalf_lt : (1 / 2 : Rat) < ((2 ^ f.fracBits : Nat) : Rat) := by
        have : (1 : Nat) ≤ 2 ^ f.fracBits := Nat.two_pow_pos _
        have : (1 : Rat) ≤ ((2 ^ f.fracBits : Nat) : Rat) := by exact_mod_cast this
        grind
      rw [heq]
      have := rat_mul_lt_mul_right hhalf_lt hqexp_pos
      grind
    have hQ : RoundInterval.qOf f (ratAbs q) = f.emin - f.fracBits := by
      have hfl : floorLog2 (ratAbs q) < f.emin := by
        by_cases h : f.emin ≤ floorLog2 (ratAbs q)
        · exfalso
          have h1 := (IEEEFloat.floorLog2_spec hpos).1
          have h2 := RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) h
          grind
        · omega
      unfold RoundInterval.qOf Format.quantumExp; omega
    rw [hQ]
    have hx_le : ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits) ≤ 1 / 2 :=
      (rat_div_le_iff hqexp_pos).mpr hle
    have hx_pos : 0 < ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits) := by
      rw [Rat.div_def]; exact Rat.mul_pos hpos (Rat.inv_pos.mpr hqexp_pos)
    have hne : RoundInterval.NearEven (ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits)) 0 := by
      by_cases heq : ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits) = 1 / 2
      · right; exact ⟨Or.inr (by rw [heq, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_add]), rfl⟩
      · left; rw [show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_add]
        have hhalf : (0 : Rat) < 1 / 2 := by
          rw [Rat.div_def, Rat.one_mul]
          exact Rat.inv_pos.mpr (Rat.natCast_pos.mpr (by decide : 0 < 2))
        exact ⟨by grind, by grind⟩
    have hr0 : roundToInt .nearestEven false (ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits)) = 0 :=
      (RoundInterval.roundToInt_ne_eq_iff (Rat.le_of_lt hx_pos) false 0).mpr hne
    have h2p_ne : (0 : Nat) ≠ 2 ^ f.p := Nat.ne_of_lt (Nat.two_pow_pos _)
    have hbias_ge : 1 ≤ f.bias := by
      unfold Format.bias
      have : 2 ≤ 2 ^ (f.e - 1) := by
        calc (2 : Nat) = 2 ^ 1 := by decide
          _ ≤ 2 ^ (f.e - 1) := Nat.pow_le_pow_right (by decide) (by have := hf.1; omega)
      omega
    have hmq : ¬ f.maxQuantumExp < f.emin - f.fracBits := by
      unfold Format.maxQuantumExp Format.emin Format.emax; omega
    have hltF : (0 : Nat) < 2 ^ f.fracBits := Nat.two_pow_pos _
    rw [hr0, ite_eq_right h2p_ne, ite_eq_right hmq, ite_eq_left hltF]; rfl
  have h := roundBits_ne_of_pos_sign hf hq_ne (Spec.zero f false) (Spec.zero f true) hpos_zero (neg_spec_zero hf)
  cases hs : decide (q < 0)
  · rw [hs] at h; simpa [Spec.zero, Value.zero] using h
  · rw [hs] at h; simpa [Spec.zero, Value.zero] using h

/-- Subnormal bridge: nonzero `0 < m < 2^fracBits` matching `NearEven` at quantum `emin - fracBits`. -/
theorem roundBits_ne_subnormal {f : Format} (hf : f.WF) {q : Rat} {m : Nat}
    (hm_pos : 0 < m) (hm_lt : m < 2 ^ f.fracBits)
    (hne : RoundInterval.NearEven (ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits)) m) :
    (roundBits f .nearestEven q).1 = encode (Value.finite (decide (q < 0)) 0 m : Value f) := by
  have hqexp_pos := two_zpow_pos (f.emin - f.fracBits)
  have hr_pos : 0 < ratAbs q := by
    have hm1 : (1 : Rat) ≤ (m : Rat) := by exact_mod_cast hm_pos
    have hx_pos : (0 : Rat) < ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits) := by
      unfold RoundInterval.NearEven at hne; rcases hne with ⟨h1, _⟩ | ⟨h1 | h1, _⟩ <;> grind
    have := (rat_lt_div_iff hqexp_pos).mp hx_pos; grind
  have hq_ne : q ≠ 0 := by intro h0; subst h0; unfold ratAbs at hr_pos; simp at hr_pos
  have hbe_lt : 0 < f.maxBExp := by
    unfold Format.maxBExp
    have h2 : 2 ^ 2 ≤ 2 ^ f.e := Nat.pow_le_pow_right (by decide) hf.1
    omega
  have hpos_eq : (roundBits f .nearestEven (ratAbs q)).1 =
      encode (Value.finite false 0 m : Value f) := by
    have hv0 : (Value.finite false 0 m : Value f).Valid := ⟨hbe_lt, hm_lt⟩
    rw [RoundInterval.roundBits_ne_eq_iff hf (decode_encode hv0) (Or.inr (Nat.ne_of_gt hm_pos))]
    rw [decode_encode hv0]
    have hqx : ratAbs q = (ratAbs q / (2 : Rat) ^ (f.emin - f.fracBits)) * (2 : Rat) ^ (f.emin - f.fracBits) :=
      (rat_div_mul_cancel_pos hqexp_pos).symm
    have hsig : (Value.finite false 0 m : Value f).sig = m := by simp [Value.sig]
    have hqe : (Value.finite false 0 m : Value f).qexp = f.emin - f.fracBits := by
      simp [Value.qexp]; unfold Format.emin Format.bias; omega
    rw [hqx]
    unfold Value.roundLo Value.roundHi Value.roundClosed Value.lowerGapHalf
    rw [hsig, hqe, RoundInterval.inInterval_scale]
    unfold inInterval
    simp only [show ¬ (2 ≤ 0) by decide, decide_false, Bool.false_and, Bool.false_eq_true, ite_false]
    by_cases hev : m % 2 = 0
    · simp only [hev, beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq]
      exact ⟨hne.sub_half_le, hne.le_add_half⟩
    · simp only [show (m % 2 == 0) = false by simp [hev], Bool.false_eq_true, ↓reduceIte,
                 Bool.and_eq_true, decide_eq_true_eq]
      unfold RoundInterval.NearEven at hne
      rcases hne with ⟨h1, h2⟩ | ⟨_, h2⟩
      · exact ⟨h1, h2⟩
      · exact absurd h2 hev
  have h := roundBits_ne_of_pos_sign hf hq_ne
    (encode (Value.finite false 0 m : Value f)) (encode (Value.finite true 0 m : Value f))
    hpos_eq (neg_encode_finite hf hbe_lt hm_lt)
  cases hs : decide (q < 0)
  · rw [hs] at h; simpa using h
  · rw [hs] at h; simpa using h

/-- Normal bridge: `1 ≤ be < maxBExp`, `m < 2^fracBits`, matching `NearEven` at `be - bias - fracBits`. -/
theorem roundBits_ne_normal {f : Format} (hf : f.WF) {q : Rat} {be m : Nat}
    (hbe_lo : 1 ≤ be) (hbe_hi : be < f.maxBExp) (hm_lt : m < 2 ^ f.fracBits)
    (hne : RoundInterval.NearEven (ratAbs q / (2 : Rat) ^ ((be : Int) - f.bias - f.fracBits)) (2 ^ f.fracBits + m))
    (hbot : m = 0 → 2 ≤ be →
      ((2 ^ f.fracBits : Nat) : Rat) - 1 / 4 ≤ ratAbs q / (2 : Rat) ^ ((be : Int) - f.bias - f.fracBits)) :
    (roundBits f .nearestEven q).1 = encode (Value.finite (decide (q < 0)) be m : Value f) := by
  let Q : Int := (be : Int) - f.bias - f.fracBits
  have hqexp_pos := two_zpow_pos Q
  let S : Nat := 2 ^ f.fracBits + m
  have hS_pos : (1 : Nat) ≤ S := by have := Nat.two_pow_pos f.fracBits; omega
  have hr_pos : 0 < ratAbs q := by
    have hS1 : (1 : Rat) ≤ (S : Rat) := by exact_mod_cast hS_pos
    have hx_pos : (0 : Rat) < ratAbs q / (2 : Rat) ^ Q := by
      unfold RoundInterval.NearEven at hne; rcases hne with ⟨h1, _⟩ | ⟨h1 | h1, _⟩ <;> grind
    have := (rat_lt_div_iff hqexp_pos).mp hx_pos; grind
  have hq_ne : q ≠ 0 := by intro h0; subst h0; unfold ratAbs at hr_pos; simp at hr_pos
  have hpos_eq : (roundBits f .nearestEven (ratAbs q)).1 =
      encode (Value.finite false be m : Value f) := by
    have hvn : (Value.finite false be m : Value f).Valid := ⟨hbe_hi, hm_lt⟩
    rw [RoundInterval.roundBits_ne_eq_iff hf (decode_encode hvn) (Or.inl (by omega))]
    rw [decode_encode hvn]
    have hqexp_eq : (Value.finite false be m : Value f).qexp = Q := by
      simp [Value.qexp, Q]; omega
    have hsig_eq : (Value.finite false be m : Value f).sig = S := by
      simp [Value.sig, show be ≠ 0 by omega, S]
    have hqx : ratAbs q = (ratAbs q / (2 : Rat) ^ Q) * (2 : Rat) ^ Q :=
      (rat_div_mul_cancel_pos hqexp_pos).symm
    rw [hqx]
    unfold Value.roundLo Value.roundHi Value.roundClosed Value.lowerGapHalf
    rw [hsig_eq, hqexp_eq, RoundInterval.inInterval_scale]
    unfold inInterval
    by_cases hgap : 2 ≤ be ∧ m = 0
    · have hev : S % 2 = 0 := by
        dsimp [S]; rw [hgap.2, Nat.add_zero]
        have hf1 : 1 ≤ f.fracBits := by unfold Format.fracBits; have := hf.2; omega
        obtain ⟨k, hk⟩ : ∃ k, f.fracBits = k + 1 := ⟨f.fracBits - 1, by omega⟩
        rw [hk, Nat.pow_succ]; omega
      have hb := hbot hgap.2 hgap.1
      have hS_r : (S : Rat) = ((2 ^ f.fracBits : Nat) : Rat) := by dsimp [S]; rw [hgap.2, Nat.add_zero]
      simp only [hgap.1, hgap.2, decide_true, beq_self_eq_true, Bool.and_self, ↓reduceIte,
                 hev, Bool.and_eq_true, decide_eq_true_eq]
      exact ⟨by rwa [hS_r], hne.le_add_half⟩
    · have hgf : (decide (2 ≤ be) && (m == 0)) = false := by
        by_cases h1 : 2 ≤ be
        · have h2 : m ≠ 0 := fun h => hgap ⟨h1, h⟩
          simp [h1, h2]
        · simp [h1]
      simp only [hgf, Bool.false_eq_true, ↓reduceIte]
      by_cases hev : S % 2 = 0
      · simp only [hev, beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨hne.sub_half_le, hne.le_add_half⟩
      · simp only [show (S % 2 == 0) = false by simp [hev], Bool.false_eq_true, ↓reduceIte,
                   Bool.and_eq_true, decide_eq_true_eq]
        unfold RoundInterval.NearEven at hne
        rcases hne with ⟨h1, h2⟩ | ⟨_, h2⟩
        · exact ⟨h1, h2⟩
        · exact absurd h2 hev
  have h := roundBits_ne_of_pos_sign hf hq_ne
    (encode (Value.finite false be m : Value f)) (encode (Value.finite true be m : Value f))
    hpos_eq (neg_encode_finite hf hbe_hi hm_lt)
  cases hs : decide (q < 0)
  · rw [hs] at h; simpa using h
  · rw [hs] at h; simpa using h

theorem roundBits_exact_f64 {x : F64Bits}
    (hfin : Bits.isFinite (f := Format.binary64) x = true)
    (hnz : (decode (f := Format.binary64) x).rat ≠ 0) :
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      (decode (f := Format.binary64) x).rat).1 = x := by
  cases hd : decode (f := Format.binary64) x with
  | inf _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
  | nan _ _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
  | finite s be m =>
    rw [hd] at hnz
    have hv := decode_valid (f := Format.binary64) x; rw [hd] at hv
    have hsr : ∀ b : Bool, Value.signRat b = if b then -1 else 1 := fun b => by cases b <;> rfl
    have hpos_s : 0 < ((Value.finite false be m : Value Format.binary64).sig : Rat) *
        2 ^ (Value.finite false be m : Value Format.binary64).qexp := by
      have hsnz : (Value.finite false be m : Value Format.binary64).sig ≠ 0 := by
        intro h0; simp only [Value.rat, Value.toRat?, Option.getD_some, hsr] at hnz
        have h0' : (Value.finite s be m : Value Format.binary64).sig = 0 := by simpa [Value.sig] using h0
        rw [h0', show ((0 : Nat) : Rat) = 0 from rfl] at hnz
        cases s <;> simp at hnz
      exact Rat.mul_pos (Rat.natCast_pos.mpr (Nat.pos_of_ne_zero hsnz)) (two_zpow_pos _)
    have hval_abs : ratAbs (Value.finite s be m : Value Format.binary64).rat =
        ((Value.finite false be m : Value Format.binary64).sig : Rat) *
        2 ^ (Value.finite false be m : Value Format.binary64).qexp := by
      simp only [Value.rat, Value.toRat?, Option.getD_some, hsr]
      cases s
      · simp only [Bool.false_eq_true, ite_false, Rat.one_mul]; exact ratAbs_of_pos hpos_s
      · simp only [ite_true, Rat.neg_mul, Rat.one_mul]
        change ratAbs (-(((Value.finite false be m : Value Format.binary64).sig : Rat) *
          2 ^ (Value.finite false be m : Value Format.binary64).qexp)) =
          ((Value.finite false be m : Value Format.binary64).sig : Rat) *
          2 ^ (Value.finite false be m : Value Format.binary64).qexp
        unfold ratAbs
        rw [ite_eq_left (rat_neg_lt_zero hpos_s), Rat.neg_neg]
    have hsign := roundBits_ne_of_pos_sign Format.binary64_wf hnz
      (encode (Value.finite false be m : Value Format.binary64))
      (encode (Value.finite true be m : Value Format.binary64))
      (by rw [hval_abs]; exact RoundInterval.roundBits_exact Format.binary64_wf hv.1 hv.2)
      (neg_encode_finite Format.binary64_wf hv.1 hv.2)
    have hds : decide ((Value.finite s be m : Value Format.binary64).rat < 0) = s := by
      simp only [Value.rat, Value.toRat?, Option.getD_some, hsr]
      cases s
      · simp only [Bool.false_eq_true, ite_false, Rat.one_mul, decide_eq_false_iff_not]
        exact Rat.not_lt.mpr (Rat.le_of_lt hpos_s)
      · simp only [ite_true, Rat.neg_mul, Rat.one_mul, decide_eq_true_eq]
        exact rat_neg_lt_zero hpos_s
    rw [hds] at hsign; rw [hsign]
    apply decode_injective (f := Format.binary64)
    have hvs : (Value.finite s be m : Value Format.binary64).Valid := hv
    cases s <;> simp [hd, decode_encode hvs]

/-! ## Helpers for `normalize60Exact` and signed `BitVec 64` construction -/

private theorem bv64_neg_toInt_natAbs {m : BitVec 64} (hlo : 0 < m.toNat) (hhi : m.toNat ≤ 2 ^ 61) :
    (-m).toInt = -(m.toNat : Int) ∧ (-m).toInt.natAbs = m.toNat ∧ (-m).msb = true := by
  have hm_lt : m.toNat < 2 ^ 63 := by
    have : 2 ^ 61 < 2 ^ 63 := Nat.pow_lt_pow_right (by decide) (by decide)
    omega
  have h264 : (-m).toNat = 2 ^ 64 - m.toNat := by
    rw [BitVec.toNat_neg]
    have : m.toNat < 2 ^ 64 := by
      have : 2 ^ 63 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
      omega
    omega
  have htoInt : (-m).toInt = -(m.toNat : Int) := by
    rw [BitVec.toInt_eq_toNat_cond, h264]
    have : 2 * (2 ^ 64 - m.toNat) ≥ 2 ^ 64 := by
      have : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
      omega
    simp; omega
  refine ⟨htoInt, ?_, ?_⟩
  · rw [htoInt]; omega
  · rw [ufp64_m_msb_iff, htoInt]; omega

private theorem bv64_pos_toInt_natAbs {m : BitVec 64} (hhi : m.toNat ≤ 2 ^ 61) :
    m.toInt = (m.toNat : Int) ∧ m.toInt.natAbs = m.toNat ∧ m.msb = false := by
  have hm_lt : m.toNat < 2 ^ 63 := by
    have : 2 ^ 61 < 2 ^ 63 := Nat.pow_lt_pow_right (by decide) (by decide)
    omega
  have htoInt : m.toInt = (m.toNat : Int) := by
    rw [BitVec.toInt_eq_toNat_cond]
    have : 2 * m.toNat < 2 ^ 64 := by
      have : 2 ^ 64 = 2 * 2 ^ 63 := by rw [Nat.pow_succ, Nat.mul_comm]
      omega
    simp [this]
  refine ⟨htoInt, ?_, ?_⟩
  · rw [htoInt]; omega
  · rw [ufp64_m_msb_false_iff, htoInt]; omega

private theorem signed_mk_valid {mag : BitVec 64} {neg : Bool} {e : Int}
    (hlo : 2 ^ 60 ≤ mag.toNat) (hhi : mag.toNat ≤ 2 ^ 61)
    (hlow : mag.toNat % 256 = 0)
    (he_lo : -1075 ≤ e) (he_hi : e ≤ 1023)
    (h1023 : e = 1023 → mag.toNat < 2 ^ 61)
    (hsub : e < -1022 → 2 ^ (-1014 - e).toNat ∣ mag.toNat) :
    let m := if neg then -mag else mag
    (⟨m, .finite e⟩ : Ufp64).Valid ∧ m.msb = neg ∧ m.toInt.natAbs = mag.toNat := by
  have hpos : 0 < mag.toNat := Nat.lt_of_lt_of_le (Nat.two_pow_pos 60) hlo
  have hlow_bv : ∀ v : BitVec 64, v.toNat % 256 = 0 → v &&& 0xFF#64 = 0#64 := fun v hv => by
    rw [ufp64_low8_zero_iff]
    by_cases hb : v.toInt < 0
    · have := BitVec.toInt_eq_toNat_cond v
      by_cases hlt : 2 * v.toNat < 2 ^ 64
      · simp [hlt] at this; omega
      · simp [hlt] at this
        have h264 : 2 ^ 64 = 2 ^ 56 * 256 := by
          rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
        have : v.toInt.natAbs = 2 ^ 64 - v.toNat := by omega
        omega
    · have : v.toInt.natAbs = v.toNat := by
        have := BitVec.toInt_eq_toNat_cond v
        by_cases hlt : 2 * v.toNat < 2 ^ 64
        · simp [hlt] at this; omega
        · simp [hlt] at this; omega
      omega
  cases neg
  · have hb := bv64_pos_toInt_natAbs hhi
    simp only [Bool.false_eq_true, ite_false]
    refine ⟨⟨?_, ?_, hlow_bv mag hlow, he_lo, he_hi, ?_, ?_⟩, hb.2.2, hb.2.1⟩
    · rw [hb.2.1]; exact hlo
    · rw [hb.2.1]; exact hhi
    · intro h; rw [hb.2.1]; exact h1023 h
    · intro h; rw [hb.2.1]; exact hsub h
  · have hb := bv64_neg_toInt_natAbs hpos hhi
    simp only [ite_true]
    have hlow_neg : (-mag).toNat % 256 = 0 := by
      rw [BitVec.toNat_neg]
      have hm_lt : mag.toNat < 2 ^ 64 := by
        have : 2 ^ 61 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
        omega
      have h264 : 2 ^ 64 = 2 ^ 56 * 256 := by
        rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
      omega
    refine ⟨⟨?_, ?_, hlow_bv (-mag) hlow_neg, he_lo, he_hi, ?_, ?_⟩, hb.2.2, hb.2.1⟩
    · rw [hb.2.1]; exact hlo
    · rw [hb.2.1]; exact hhi
    · intro h; rw [hb.2.1]; exact h1023 h
    · intro h; rw [hb.2.1]; exact hsub h

private theorem normalize60Exact_spec {x : Ufp64} {e0 : Int} (hx : x.Valid) (he0 : x.exp = .finite e0) :
    let n := normalize60Exact x
    n.1 = x.m.msb ∧
    2 ^ 60 ≤ n.2.1.toNat ∧
    n.2.1.toNat < 2 ^ 61 ∧
    n.2.1.toNat % 256 = 0 ∧
    -1074 ≤ n.2.2 ∧
    n.2.2 ≤ 1023 ∧
    (n.2.2 < -1022 → 2 ^ (-1014 - n.2.2).toNat ∣ n.2.1.toNat) ∧
    (decode (f := Format.binary64) (ufp64ToDouble x)).rat =
      (if n.1 then -((n.2.1.toNat : Nat) : Rat) else ((n.2.1.toNat : Nat) : Rat)) *
      (2 : Rat) ^ (n.2.2 - 60) := by
  have hrat := ufp64ToDouble_rat hx he0
  unfold Ufp64.Valid at hx; rw [he0] at hx
  rcases hx with ⟨hlo, hhi, hlow, helo, hehi, h1023, hsub⟩
  have hmag0_eq : (if x.m.toInt < 0 then 0#64 - x.m else x.m).toNat = x.m.toInt.natAbs := by
    have h0sub : 0#64 - x.m = -x.m := by simp
    rw [h0sub]
    have hti := BitVec.toInt_eq_toNat_cond x.m
    by_cases hneg : x.m.toInt < 0
    · simp only [hneg, ite_true]
      rw [BitVec.toNat_neg]
      have hx_lt : x.m.toNat < 2 ^ 64 := x.m.isLt
      have hx_pos : 0 < x.m.toNat := by
        by_cases h0 : x.m.toNat = 0
        · simp [h0] at hti; omega
        · omega
      rw [Nat.mod_eq_of_lt (by omega)]
      by_cases hlt : 2 * x.m.toNat < 2 ^ 64 <;> simp [hlt] at hti <;> omega
    · simp only [hneg, ite_false]
      by_cases hlt : 2 * x.m.toNat < 2 ^ 64 <;> simp [hlt] at hti <;> omega
  have hlow_nat : x.m.toInt.natAbs % 256 = 0 := Nat.mod_eq_zero_of_dvd ((ufp64_low8_zero_iff x.m).mp hlow)
  have hneg_eq : decide (x.m.toInt < 0) = x.m.msb := by
    rw [BitVec.msb_eq_toInt]
  have h261_val : (1#64 <<< 61).toNat = 2 ^ 61 := by decide
  have hshr_261 : ((1#64 <<< 61) >>> 1).toNat = 2 ^ 60 := by decide
  have hbeq_261 : ∀ v : BitVec 64, (v == (1#64 <<< 61)) = decide (v.toNat = 2 ^ 61) := fun v => by
    apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
  unfold normalize60Exact
  rw [he0]
  dsimp only
  rw [hbeq_261]
  by_cases h261 : x.m.toInt.natAbs = 2 ^ 61
  · have hcond : (if x.m.toInt < 0 then 0#64 - x.m else x.m).toNat = 2 ^ 61 := by
      rw [hmag0_eq]; exact h261
    simp only [hcond, decide_true, ite_true]
    have hm1_eq : (if x.m.toInt < 0 then 0#64 - x.m else x.m) = 1#64 <<< 61 :=
      BitVec.eq_of_toNat_eq (by rw [hcond, h261_val])
    rw [hm1_eq, hshr_261]
    have he0_lt : e0 < 1023 := by
      by_cases h : e0 = 1023
      · exfalso; have := h1023 h; omega
      · omega
    refine ⟨hneg_eq, Nat.le_refl _, Nat.pow_lt_pow_right (by decide) (by decide), ?_, by omega, by omega, ?_, ?_⟩
    · have h2 : 2 ^ 60 = 2 ^ 52 * 256 := by
        rw [show (256 : Nat) = 2 ^ 8 by decide, ← Nat.pow_add]
      rw [h2]
    · intro he_sub
      have hdiv := hsub (by omega)
      rw [h261] at hdiv
      rcases hdiv with ⟨k, hk⟩
      have hpow : 2 ^ (-1014 - e0).toNat = 2 * 2 ^ (-1014 - (e0 + 1)).toNat := by
        rw [show (-1014 - e0).toNat = (-1014 - (e0 + 1)).toNat + 1 by omega,
            Nat.pow_succ, Nat.mul_comm]
      rw [hpow, Nat.mul_assoc] at hk
      have h61 : 2 ^ 61 = 2 * 2 ^ 60 := by rw [Nat.pow_succ, Nat.mul_comm]
      rw [h61] at hk
      exact ⟨k, Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) hk⟩
    · rw [hrat, hneg_eq]
      have h261_r : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) * (2 : Rat) ^ (1 : Int) := by
        rw [show (2 : Rat) ^ (1 : Int) = ((2 : Nat) : Rat) by simp, ← Rat.natCast_mul, ← Nat.pow_succ]
      have hcast_abs : (x.m.toInt : Rat) =
          if x.m.msb then -((x.m.toInt.natAbs : Nat) : Rat) else ((x.m.toInt.natAbs : Nat) : Rat) := by
        cases hms : x.m.msb
        · have hge : 0 ≤ x.m.toInt := (ufp64_m_msb_false_iff x.m).mp hms
          have heq : x.m.toInt = (x.m.toInt.natAbs : Int) := (Int.natAbs_of_nonneg hge).symm
          simp only [Bool.false_eq_true, ite_false]; rw [heq, Rat.intCast_natCast, Int.natAbs_natCast]
        · have hlt : x.m.toInt < 0 := (ufp64_m_msb_iff x.m).mp hms
          have heq : x.m.toInt = -((x.m.toInt.natAbs : Nat) : Int) := by
            have := Int.ofNat_natAbs_of_nonpos (Int.le_of_lt hlt)
            omega
          simp only [ite_true]; rw [heq, Rat.intCast_neg, Rat.intCast_natCast, Int.natAbs_neg, Int.natAbs_natCast]
      rw [hcast_abs, h261]
      cases x.m.msb
      · simp only [Bool.false_eq_true, ite_false]
        rw [h261_r, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
            show (1 : Int) + (e0 - 60) = e0 + 1 - 60 by omega]
      · simp only [ite_true]
        rw [h261_r, ← Rat.neg_mul, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
            show (1 : Int) + (e0 - 60) = e0 + 1 - 60 by omega]
  · have hcond : (if x.m.toInt < 0 then 0#64 - x.m else x.m).toNat ≠ 2 ^ 61 := by
      rw [hmag0_eq]; exact h261
    simp only [hcond, decide_false, Bool.false_eq_true, ite_false]
    rw [hmag0_eq]
    have he_ge : -1074 ≤ e0 := by
      by_cases h : e0 = -1075
      · exfalso
        have hdiv := hsub (by omega); rw [h] at hdiv
        have h61 : (-1014 - (-1075 : Int)).toNat = 61 := by decide
        rw [h61] at hdiv
        rcases hdiv with ⟨k, hk⟩
        have hlt : 2 ^ 60 < 2 ^ 61 := Nat.pow_lt_pow_right (by decide) (by decide)
        rw [hk] at hlo hhi
        cases k with
        | zero => simp at hlo
        | succ k' =>
          cases k' with
          | zero => exact h261 (by rw [hk, Nat.mul_one])
          | succ k'' =>
            have : 2 ^ 61 * 2 ≤ 2 ^ 61 * (k'' + 2) := Nat.mul_le_mul_left _ (by omega)
            omega
      · omega
    refine ⟨hneg_eq, hlo, by omega, hlow_nat, he_ge, hehi, hsub, ?_⟩
    rw [hrat, hneg_eq]
    congr 1
    cases hms : x.m.msb
    · have hge : 0 ≤ x.m.toInt := (ufp64_m_msb_false_iff x.m).mp hms
      have heq : x.m.toInt = (x.m.toInt.natAbs : Int) := (Int.natAbs_of_nonneg hge).symm
      simp only [Bool.false_eq_true, ite_false]; rw [heq, Rat.intCast_natCast, Int.natAbs_natCast]
    · have hlt : x.m.toInt < 0 := (ufp64_m_msb_iff x.m).mp hms
      have heq : x.m.toInt = -((x.m.toInt.natAbs : Nat) : Int) := by
        have := Int.ofNat_natAbs_of_nonpos (Int.le_of_lt hlt)
        omega
      simp only [ite_true]; rw [heq, Rat.intCast_neg, Rat.intCast_natCast, Int.natAbs_neg, Int.natAbs_natCast]

private theorem norm_exact_sign_zero {neg : Bool} :
    (⟨if neg then -kUfp64One else kUfp64One, .negInf⟩ : Ufp64).Valid ∧
    (if neg then -kUfp64One else kUfp64One).msb = neg := by
  have hk : kUfp64One.toNat = 2 ^ 60 := by decide
  have hle : 2 ^ 60 ≤ 2 ^ 61 := Nat.pow_le_pow_right (by decide) (by decide)
  have hb := bv64_pos_toInt_natAbs (m := kUfp64One) (by rw [hk]; exact hle)
  have hbn := bv64_neg_toInt_natAbs (m := kUfp64One) (by rw [hk]; exact Nat.two_pow_pos 60) (by rw [hk]; exact hle)
  cases neg
  · simp only [Bool.false_eq_true, ite_false]
    exact ⟨⟨by rw [hb.2.1, hk]; exact Nat.le_refl _, by rw [hb.2.1, hk]; exact hle, by decide⟩, hb.2.2⟩
  · simp only [ite_true]
    exact ⟨⟨by rw [hbn.2.1, hk]; exact Nat.le_refl _, by rw [hbn.2.1, hk]; exact hle, by decide⟩, hbn.2.2⟩

private theorem norm_exact_sign_one {neg : Bool} :
    (⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩ : Ufp64).Valid ∧
    (if neg then -kUfp64One else kUfp64One).msb = neg ∧
    ufp64ToDouble ⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩ =
      (IEEEFloat.roundBits Format.binary64 .nearestEven (if neg then (-1 : Rat) else 1)).1 := by
  have hk : kUfp64One.toNat = 2 ^ 60 := by decide
  have hsm := signed_mk_valid (mag := kUfp64One) (neg := neg) (e := 0)
    (by rw [hk]; exact Nat.le_refl _) (by rw [hk]; exact Nat.pow_le_pow_right (by decide) (by decide))
    (by rw [hk])
    (by omega) (by omega) (by intro h; omega) (by intro h; omega)
  refine ⟨hsm.1, hsm.2.1, ?_⟩
  have hdec := ufp64ToDouble_normal_lt61 hsm.1 rfl (by omega)
    (by rw [hsm.2.2, hk]; exact Nat.pow_lt_pow_right (by decide) (by decide))
  have hdiv : (2 ^ 60) / 256 = 2 ^ 52 := by
    rw [show (256 : Nat) = 2 ^ 8 by decide, show (60 : Nat) = 52 + 8 by decide,
        Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)]
  rw [hsm.2.1, hsm.2.2, hk, hdiv, Nat.sub_self] at hdec
  have hfin : Bits.isFinite (f := Format.binary64)
      (ufp64ToDouble ⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩) = true := by
    simp [Bits.isFinite, hdec, Value.isFinite]
  have hv_rat : (decode (f := Format.binary64)
      (ufp64ToDouble ⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩)).rat =
      if neg then (-1 : Rat) else 1 := by
    have hsig : (Value.finite neg 1023 0 : Value Format.binary64).sig = 2 ^ 52 := by
      simp [Value.sig, Format.binary64, Format.fracBits]
    have hqexp : (Value.finite neg 1023 0 : Value Format.binary64).qexp = -52 := by
      simp [Value.qexp, Format.binary64, Format.bias, Format.fracBits]
    have hprod : ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (-52 : Int) = 1 := by
      rw [← two_zpow_nat 52, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
      simp
    rw [hdec]; dsimp only [Value.rat, Value.toRat?, Option.getD_some]
    cases neg
    · change (1 : Rat) * ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (-52 : Int) = 1
      rw [Rat.one_mul, hprod]
    · change (-1 : Rat) * ((2 ^ 52 : Nat) : Rat) * (2 : Rat) ^ (-52 : Int) = -1
      rw [Rat.mul_assoc, hprod, Rat.mul_one]
  have hnz : (decode (f := Format.binary64)
      (ufp64ToDouble ⟨if neg then -kUfp64One else kUfp64One, .finite 0⟩)).rat ≠ 0 := by
    rw [hv_rat]; cases neg <;> decide
  have := roundBits_exact_f64 hfin hnz
  rw [hv_rat] at this
  exact this.symm

private theorem norm_exact_sign_inf {neg : Bool} :
    (⟨if neg then -kUfp64One else kUfp64One, .posInf⟩ : Ufp64).Valid ∧
    (if neg then -kUfp64One else kUfp64One).msb = neg := by
  have h := @norm_exact_sign_zero neg
  exact ⟨h.1, h.2⟩

/-! ## `trunc`, `floor`, and `ceil` validity and correctness -/

private theorem round_int_bv_decomp {mag : BitVec 64} {fb : Nat}
    (hlo : 2 ^ 60 ≤ mag.toNat) (hhi : mag.toNat < 2 ^ 61)
    (hfb_lo : 9 ≤ fb) (hfb_hi : fb ≤ 60) :
    let unit := 1#64 <<< fb
    let mask := unit - 1#64
    let frac := mag &&& mask
    let intMag0 := mag &&& ~~~mask
    let q := mag.toNat / 2 ^ fb
    let r := mag.toNat % 2 ^ fb
    unit.toNat = 2 ^ fb ∧
    frac.toNat = r ∧
    intMag0.toNat = q * 2 ^ fb ∧
    (frac != 0#64) = decide (r ≠ 0) ∧
    (intMag0 + unit).toNat = (q + 1) * 2 ^ fb ∧
    2 ^ 60 ≤ q * 2 ^ fb ∧
    q * 2 ^ fb ≤ mag.toNat ∧
    (r ≠ 0 → (q + 1) * 2 ^ fb ≤ 2 ^ 61) ∧
    (q * 2 ^ fb) % 256 = 0 ∧
    ((q + 1) * 2 ^ fb) % 256 = 0 := by
  have hfb_lt64 : fb < 64 := by omega
  have h2fb_lt : 2 ^ fb < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) hfb_lt64
  have hunit_nat : (1#64 <<< fb).toNat = 2 ^ fb := by
    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, show (1#64).toNat = 1 by decide, Nat.one_mul, Nat.mod_eq_of_lt h2fb_lt]
  have hmask_nat : ((1#64 <<< fb) - 1#64).toNat = 2 ^ fb - 1 := by
    rw [BitVec.toNat_sub, hunit_nat]
    have hp : 1 ≤ 2 ^ fb := Nat.two_pow_pos fb
    simp only [BitVec.toNat_ofNat]
    omega
  have hfrac_nat : (mag &&& ((1#64 <<< fb) - 1#64)).toNat = mag.toNat % 2 ^ fb := by
    rw [BitVec.toNat_and, hmask_nat, Nat.and_two_pow_sub_one_eq_mod]
  have hnot_nat : (mag &&& ~~~((1#64 <<< fb) - 1#64)).toNat = mag.toNat / 2 ^ fb * 2 ^ fb := by
    apply Nat.eq_of_testBit_eq
    intro i
    rw [BitVec.testBit_toNat, BitVec.getLsbD_and, BitVec.getLsbD_not]
    rw [show (mag.toNat / 2 ^ fb * 2 ^ fb).testBit i =
          (if i < fb then false else mag.toNat.testBit i) by
        by_cases hi : i < fb
        · simp only [hi, ite_true]
          rw [Nat.testBit_eq_decide_div_mod_eq]
          have hpow : 2 ^ fb = 2 ^ i * 2 ^ (fb - i) := by
            rw [← Nat.pow_add, show i + (fb - i) = fb by omega]
          rw [hpow]
          rw [show (mag.toNat / (2 ^ i * 2 ^ (fb - i)) * (2 ^ i * 2 ^ (fb - i))) / 2 ^ i =
                   mag.toNat / (2 ^ i * 2 ^ (fb - i)) * 2 ^ (fb - i) by
                rw [← Nat.mul_assoc, Nat.mul_comm (mag.toNat / (2 ^ i * 2 ^ (fb - i))) (2 ^ i),
                    Nat.mul_assoc, Nat.mul_div_right _ (Nat.two_pow_pos i)]]
          have h2 : 2 ^ (fb - i) = 2 ^ (fb - i - 1) * 2 := by
            calc 2 ^ (fb - i) = 2 ^ ((fb - i - 1) + 1) := congrArg (2 ^ ·) (by omega)
              _ = 2 ^ (fb - i - 1) * 2 := Nat.pow_succ _ _
          rw [h2, ← Nat.mul_assoc]
          exact decide_eq_false (by omega)
        · simp only [hi, ite_false]
          rw [Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq]
          have hpow : 2 ^ i = 2 ^ fb * 2 ^ (i - fb) := by
            rw [← Nat.pow_add, show fb + (i - fb) = i by omega]
          rw [hpow, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul,
              Nat.mul_div_cancel _ (Nat.two_pow_pos fb)]]
    have hmask_bit : ((1#64 <<< fb) - 1#64).getLsbD i = decide (i < fb) := by
      by_cases hi64 : i < 64
      · rw [BitVec.getLsbD, hmask_nat, Nat.testBit_two_pow_sub_one]
      · rw [BitVec.getLsbD_of_ge _ _ (by omega : 64 ≤ i)]
        exact (decide_eq_false (by omega)).symm
    rw [hmask_bit]
    by_cases hi : i < fb
    · simp [hi]
    · simp only [hi, decide_false, Bool.not_false, Bool.and_true, BitVec.testBit_toNat, ite_false]
      by_cases hi64 : i < 64
      · simp [BitVec.getLsbD, hi64]
      · rw [BitVec.getLsbD_of_ge _ _ (Nat.le_of_not_lt hi64)]
        simp only [Bool.false_and]
  have hq_le : mag.toNat / 2 ^ fb * 2 ^ fb ≤ mag.toNat := Nat.div_mul_le_self _ _
  have hq_ge : 2 ^ 60 ≤ mag.toNat / 2 ^ fb * 2 ^ fb := by
    have hpow : 2 ^ 60 = 2 ^ (60 - fb) * 2 ^ fb := by
      rw [← Nat.pow_add, show (60 - fb) + fb = 60 by omega]
    have hdiv : 2 ^ (60 - fb) ≤ mag.toNat / 2 ^ fb := by
      rw [hpow] at hlo
      exact (Nat.le_div_iff_mul_le (Nat.two_pow_pos fb)).mpr hlo
    calc 2 ^ 60 = 2 ^ (60 - fb) * 2 ^ fb := hpow
      _ ≤ mag.toNat / 2 ^ fb * 2 ^ fb := Nat.mul_le_mul_right _ hdiv
  have hq1_le : mag.toNat % 2 ^ fb ≠ 0 → (mag.toNat / 2 ^ fb + 1) * 2 ^ fb ≤ 2 ^ 61 := by
    intro hr
    have hpow : 2 ^ 61 = 2 ^ (61 - fb) * 2 ^ fb := by
      rw [← Nat.pow_add, show (61 - fb) + fb = 61 by omega]
    have hdiv_lt : mag.toNat / 2 ^ fb < 2 ^ (61 - fb) := by
      rw [hpow] at hhi
      exact (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos fb)).mpr hhi
    rw [hpow]
    exact Nat.mul_le_mul_right _ hdiv_lt
  have hadd_nat : ((mag &&& ~~~((1#64 <<< fb) - 1#64)) + (1#64 <<< fb)).toNat =
      (mag.toNat / 2 ^ fb + 1) * 2 ^ fb := by
    rw [BitVec.toNat_add, hnot_nat, hunit_nat, Nat.add_mul, Nat.one_mul]
    have hsum_lt : mag.toNat / 2 ^ fb * 2 ^ fb + 2 ^ fb < 2 ^ 64 := by
      have h1 : mag.toNat / 2 ^ fb * 2 ^ fb < 2 ^ 61 := Nat.lt_of_le_of_lt hq_le hhi
      have h2 : 2 ^ fb ≤ 2 ^ 60 := Nat.pow_le_pow_right (by decide) hfb_hi
      have h3 : 2 ^ 61 + 2 ^ 60 < 2 ^ 64 := by
        have : 2 ^ 60 ≤ 2 ^ 61 := Nat.pow_le_pow_right (by decide) (by decide)
        have : 2 ^ 64 = 2 ^ 61 * 8 := by rw [show (64 : Nat) = 61 + 3 by decide, Nat.pow_add]
        omega
      omega
    exact Nat.mod_eq_of_lt hsum_lt
  have hdiv256 : 256 ∣ 2 ^ fb := by
    rw [show (256 : Nat) = 2 ^ 8 by decide]
    exact Nat.pow_dvd_pow 2 (by omega)
  have hmod_mul : ∀ k : Nat, (k * 2 ^ fb) % 256 = 0 := fun k => by
    rcases hdiv256 with ⟨c, hc⟩
    rw [hc, ← Nat.mul_assoc, Nat.mul_comm k 256, Nat.mul_assoc, Nat.mul_mod_right]
  refine ⟨hunit_nat, hfrac_nat, hnot_nat, ?_, hadd_nat, hq_ge, hq_le, hq1_le, hmod_mul _, hmod_mul _⟩
  apply Bool.eq_iff_iff.mpr
  simp [BitVec.toNat_eq, hfrac_nat]

theorem ufp64RoundInt_valid (dir : RoundDir) {x : Ufp64} (hx : x.Valid) :
    (ufp64RoundInt dir x).Valid := by
  unfold ufp64RoundInt
  by_cases hspec : (ufp64IsNaN x || ufp64IsInf x || ufp64IsZero x) = true
  · simp [hspec]; exact hx
  · simp only [hspec, Bool.false_eq_true, ↓reduceIte]
    cases he0 : x.exp with
    | nan => simp [ufp64IsNaN, he0] at hspec
    | posInf => simp [ufp64IsInf, he0] at hspec
    | negInf => simp [ufp64IsZero, he0] at hspec
    | finite e0 =>
      have hn := normalize60Exact_spec hx he0
      dsimp only at hn
      rcases hn with ⟨_, hmag_lo, hmag_hi, _, he_lo, he_hi, _, _⟩
      have hmag_nz : ((normalize60Exact x).2.1 == 0#64) = false := by
        rw [Bool.eq_false_iff]; intro h
        have : (normalize60Exact x).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
        omega
      simp only [hmag_nz, Bool.false_eq_true, ↓reduceIte]
      by_cases hge52 : (normalize60Exact x).2.2 ≥ 52
      · simp [hge52]; exact hx
      · simp only [hge52, ite_false]
        by_cases hlt0 : (normalize60Exact x).2.2 < 0
        · simp only [hlt0, ite_true]
          cases dir
          · exact (norm_exact_sign_zero (neg := (normalize60Exact x).1)).1
          · cases (normalize60Exact x).1
            · exact (norm_exact_sign_zero (neg := false)).1
            · exact (norm_exact_sign_one (neg := true)).1
          · cases (normalize60Exact x).1
            · exact (norm_exact_sign_one (neg := false)).1
            · exact (norm_exact_sign_zero (neg := true)).1
          · by_cases he1 : ((normalize60Exact x).2.2 == -1) = true
            · simp only [he1, ite_true]
              exact (norm_exact_sign_one (neg := (normalize60Exact x).1)).1
            · simp only [he1]
              exact (norm_exact_sign_zero (neg := (normalize60Exact x).1)).1
          · by_cases hgt : (((normalize60Exact x).2.2 == -1) && (1#64 <<< 60).ult (normalize60Exact x).2.1) = true
            · simp only [hgt, ite_true]
              exact (norm_exact_sign_one (neg := (normalize60Exact x).1)).1
            · simp only [hgt]
              exact (norm_exact_sign_zero (neg := (normalize60Exact x).1)).1
        · simp only [hlt0, ite_false]
          have hd := round_int_bv_decomp hmag_lo hmag_hi (fb := (60 - (normalize60Exact x).2.2).toNat)
            (by omega) (by omega)
          dsimp only at hd
          rcases hd with ⟨hunit_nat, hfrac_nat, him0_nat, hfrac_ne, hadd_nat, hq_ge, hq_le, hq1_le, hmod0, hmod1⟩
          let fb := (60 - (normalize60Exact x).2.2).toNat
          let unit := 1#64 <<< fb
          let frac := (normalize60Exact x).2.1 &&& (unit - 1#64)
          let intMag0 := (normalize60Exact x).2.1 &&& ~~~(unit - 1#64)
          let half := unit >>> 1
          have hhalf_nat : half.toNat = 2 ^ (fb - 1) := by
            dsimp only [half, unit]
            rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, hunit_nat]
            have h1 : 2 ^ fb = 2 ^ (fb - 1) * 2 := by
              rw [← Nat.pow_succ]; congr 1; dsimp [fb]; omega
            rw [h1, Nat.pow_one, Nat.mul_div_cancel _ (by decide : 0 < 2)]
          let im1 :=
            match dir with
            | .trunc => intMag0
            | .floor => if (normalize60Exact x).1 && frac != 0#64 then intMag0 + unit else intMag0
            | .ceil  => if !(normalize60Exact x).1 && frac != 0#64 then intMag0 + unit else intMag0
            | .roundAway => if !(frac.ult half) then intMag0 + unit else intMag0
            | .rintEven  => if half.ult frac || (frac == half && (intMag0 &&& unit) != 0#64)
                            then intMag0 + unit else intMag0
          have him1_props : 2 ^ 60 ≤ im1.toNat ∧ im1.toNat ≤ 2 ^ 61 ∧ im1.toNat % 256 = 0 := by
            cases dir
            · change 2 ^ 60 ≤ intMag0.toNat ∧ _ ∧ _
              rw [him0_nat]; exact ⟨hq_ge, Nat.le_trans hq_le (Nat.le_of_lt hmag_hi), hmod0⟩
            · dsimp only [im1, frac, intMag0, unit, fb]; rw [hfrac_ne]
              by_cases hcond : ((normalize60Exact x).1 && decide ((normalize60Exact x).2.1.toNat % 2 ^ (60 - (normalize60Exact x).2.2).toNat ≠ 0)) = true
              · simp only [hcond, ite_true]; rw [hadd_nat]
                have hrne : (normalize60Exact x).2.1.toNat % 2 ^ (60 - (normalize60Exact x).2.2).toNat ≠ 0 := by
                  simp at hcond; exact hcond.2
                exact ⟨by rw [Nat.add_mul, Nat.one_mul]; omega, hq1_le hrne, hmod1⟩
              · simp only [hcond, Bool.false_eq_true, ite_false]; rw [him0_nat]
                exact ⟨hq_ge, Nat.le_trans hq_le (Nat.le_of_lt hmag_hi), hmod0⟩
            · dsimp only [im1, frac, intMag0, unit, fb]; rw [hfrac_ne]
              by_cases hcond : (!(normalize60Exact x).1 && decide ((normalize60Exact x).2.1.toNat % 2 ^ (60 - (normalize60Exact x).2.2).toNat ≠ 0)) = true
              · simp only [hcond, ite_true]; rw [hadd_nat]
                have hrne : (normalize60Exact x).2.1.toNat % 2 ^ (60 - (normalize60Exact x).2.2).toNat ≠ 0 := by
                  simp at hcond; exact hcond.2
                exact ⟨by rw [Nat.add_mul, Nat.one_mul]; omega, hq1_le hrne, hmod1⟩
              · simp only [hcond, Bool.false_eq_true, ite_false]; rw [him0_nat]
                exact ⟨hq_ge, Nat.le_trans hq_le (Nat.le_of_lt hmag_hi), hmod0⟩
            · dsimp only [im1]
              by_cases hcond : (!(frac.ult half)) = true
              · simp only [hcond, ite_true]; rw [hadd_nat]
                have hrne : (normalize60Exact x).2.1.toNat % 2 ^ (60 - (normalize60Exact x).2.2).toNat ≠ 0 := by
                  have hge : half.toNat ≤ frac.toNat := by
                    simp only [Bool.not_eq_true', BitVec.ult, decide_eq_false_iff_not, Nat.not_lt] at hcond
                    exact hcond
                  rw [hfrac_nat, hhalf_nat] at hge
                  have hpos : 0 < 2 ^ (fb - 1) := Nat.two_pow_pos _
                  dsimp only [fb] at hge hpos; omega
                exact ⟨by rw [Nat.add_mul, Nat.one_mul]; omega, hq1_le hrne, hmod1⟩
              · simp only [hcond, Bool.false_eq_true, ite_false]; rw [him0_nat]
                exact ⟨hq_ge, Nat.le_trans hq_le (Nat.le_of_lt hmag_hi), hmod0⟩
            · dsimp only [im1]
              by_cases hcond : (half.ult frac || (frac == half && (intMag0 &&& unit) != 0#64)) = true
              · simp only [hcond, ite_true]; rw [hadd_nat]
                have hrne : (normalize60Exact x).2.1.toNat % 2 ^ (60 - (normalize60Exact x).2.2).toNat ≠ 0 := by
                  have hge : half.toNat ≤ frac.toNat := by
                    simp only [Bool.or_eq_true, Bool.and_eq_true, BitVec.ult, decide_eq_true_eq, beq_iff_eq] at hcond
                    rcases hcond with hgt | ⟨heq, _⟩
                    · exact Nat.le_of_lt hgt
                    · rw [heq]; exact Nat.le_refl _
                  rw [hfrac_nat, hhalf_nat] at hge
                  have hpos : 0 < 2 ^ (fb - 1) := Nat.two_pow_pos _
                  dsimp only [fb] at hge hpos; omega
                exact ⟨by rw [Nat.add_mul, Nat.one_mul]; omega, hq1_le hrne, hmod1⟩
              · simp only [hcond, Bool.false_eq_true, ite_false]; rw [him0_nat]
                exact ⟨hq_ge, Nat.le_trans hq_le (Nat.le_of_lt hmag_hi), hmod0⟩
          have h261_val : (1#64 <<< 61).toNat = 2 ^ 61 := by decide
          have hshr_val : ((1#64 <<< 61) >>> 1).toNat = 2 ^ 60 := by decide
          have hbeq : (im1 == (1#64 <<< 61)) = decide (im1.toNat = 2 ^ 61) := by
            apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
          change (let (intMag, eOut) :=
                    if im1 == (1#64 <<< 61) then (im1 >>> 1, (normalize60Exact x).2.2 + 1)
                    else (im1, (normalize60Exact x).2.2)
                  (⟨if (normalize60Exact x).1 then -intMag else intMag, .finite eOut⟩ : Ufp64)).Valid
          rw [hbeq]
          by_cases hc : im1.toNat = 2 ^ 61
          · simp only [hc, decide_true, ite_true]
            have heq_im1 : im1 = 1#64 <<< 61 := BitVec.eq_of_toNat_eq (by rw [hc, h261_val])
            rw [heq_im1]
            exact (signed_mk_valid (mag := (1#64 <<< 61) >>> 1) (neg := (normalize60Exact x).1)
              (e := (normalize60Exact x).2.2 + 1)
              (by rw [hshr_val]; exact Nat.le_refl _)
              (by rw [hshr_val]; exact Nat.pow_le_pow_right (by decide) (by decide))
              (by rw [hshr_val])
              (by omega) (by omega) (by intro h; omega) (by intro h; omega)).1
          · simp only [hc, decide_false, Bool.false_eq_true, ite_false]
            exact (signed_mk_valid (mag := im1) (neg := (normalize60Exact x).1)
              (e := (normalize60Exact x).2.2)
              him1_props.1 him1_props.2.1 him1_props.2.2
              (by omega) (by omega) (by intro h; omega) (by intro h; omega)).1

theorem ufp64Trunc_valid {x : Ufp64} (hx : x.Valid) : (ufp64Trunc x).Valid :=
  ufp64RoundInt_valid .trunc hx
theorem ufp64Floor_valid {x : Ufp64} (hx : x.Valid) : (ufp64Floor x).Valid :=
  ufp64RoundInt_valid .floor hx
theorem ufp64Ceil_valid {x : Ufp64} (hx : x.Valid) : (ufp64Ceil x).Valid :=
  ufp64RoundInt_valid .ceil hx
theorem ufp64Round_valid {x : Ufp64} (hx : x.Valid) : (ufp64Round x).Valid :=
  ufp64RoundInt_valid .roundAway hx
theorem ufp64Rint_valid {x : Ufp64} (hx : x.Valid) : (ufp64Rint x).Valid :=
  ufp64RoundInt_valid .rintEven hx

private def dirToRM : RoundDir → RoundingMode
  | .trunc => .towardZero
  | .floor => .down
  | .ceil  => .up
  | .roundAway => .nearestAway
  | .rintEven  => .nearestEven

private theorem roundBits_exact_int_of_ufp64 {neg : Bool} {k : Nat} {e : Int} {mag : BitVec 64}
    (hk_pos : 0 < k) (hmag_lo : 2 ^ 60 ≤ mag.toNat) (hmag_hi : mag.toNat < 2 ^ 61)
    (he_lo : 0 ≤ e) (he_hi : e ≤ 52)
    (hmag_eq : (mag.toNat : Rat) * (2 : Rat) ^ (e - 60) = (k : Rat)) :
    ufp64ToDouble ⟨if neg then -mag else mag, .finite e⟩ =
      (IEEEFloat.roundBits Format.binary64 .nearestEven
        (if neg then -(k : Rat) else (k : Rat))).1 := by
  have hlow : mag.toNat % 256 = 0 := by
    have hfb_ge : 8 ≤ (60 - e).toNat := by omega
    have hpow : (2 : Rat) ^ (e - 60) = 1 / ((2 ^ (60 - e).toNat : Nat) : Rat) := by
      rw [show e - 60 = -((60 - e).toNat : Int) by omega, two_zpow_neg_nat]
    rw [hpow, Rat.div_def, Rat.one_mul, ← Rat.div_def] at hmag_eq
    have hd_pos := Nat.two_pow_pos (60 - e).toNat
    have hd_r : (0 : Rat) < ((2 ^ (60 - e).toNat : Nat) : Rat) := Rat.natCast_pos.mpr hd_pos
    have hmul : ((mag.toNat : Nat) : Rat) = ((k * 2 ^ (60 - e).toNat : Nat) : Rat) := by
      rw [Rat.natCast_mul]; exact (rat_div_eq_iff hd_r).mp hmag_eq
    have hnat : mag.toNat = k * 2 ^ (60 - e).toNat := Rat.natCast_inj.mp hmul
    rcases Nat.pow_dvd_pow 2 hfb_ge with ⟨c, hc⟩
    rw [show (2 ^ 8 : Nat) = 256 by decide] at hc
    rw [hnat, hc, show k * (256 * c) = 256 * (k * c) by
          rw [← Nat.mul_assoc, Nat.mul_comm k 256, Nat.mul_assoc], Nat.mul_mod_right]
  have hsm := signed_mk_valid (mag := mag) (neg := neg) (e := e)
    hmag_lo (Nat.le_of_lt hmag_hi) hlow (by omega) (by omega) (by intro h; omega) (by intro h; omega)
  have hdec := ufp64ToDouble_normal_lt61 hsm.1 rfl (by omega) (by rw [hsm.2.2]; exact hmag_hi)
  rw [hsm.2.1, hsm.2.2] at hdec
  have hfin : Bits.isFinite (f := Format.binary64)
      (ufp64ToDouble ⟨if neg then -mag else mag, .finite e⟩) = true := by
    simp [Bits.isFinite, hdec, Value.isFinite]
  have hS_lo : 2 ^ 52 ≤ mag.toNat / 256 := by
    have hdiv : 2 ^ 60 / 256 = 2 ^ 52 := by
      rw [show (256 : Nat) = 2 ^ 8 by decide, show (60 : Nat) = 52 + 8 by decide,
          Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)]
    rw [← hdiv]; exact Nat.div_le_div_right hmag_lo
  have hv_rat : (decode (f := Format.binary64)
      (ufp64ToDouble ⟨if neg then -mag else mag, .finite e⟩)).rat =
      if neg then -(k : Rat) else (k : Rat) := by
    have hbe_ne : (e + 1023).toNat ≠ 0 := by omega
    have hsig : (Value.finite neg (e + 1023).toNat (mag.toNat / 256 - 2 ^ 52) :
        Value Format.binary64).sig = mag.toNat / 256 := by
      simp only [Value.sig, hbe_ne, ite_false]
      change 2 ^ 52 + (mag.toNat / 256 - 2 ^ 52) = mag.toNat / 256; omega
    have hqexp : (Value.finite neg (e + 1023).toNat (mag.toNat / 256 - 2 ^ 52) :
        Value Format.binary64).qexp = e - 52 := by
      simp [Value.qexp, Format.binary64, Format.bias, Format.fracBits]; omega
    have hmul : mag.toNat = (mag.toNat / 256) * 256 :=
      (Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hlow)).symm
    have hprod : ((mag.toNat / 256 : Nat) : Rat) * (2 : Rat) ^ (e - 52) = (k : Rat) := by
      calc ((mag.toNat / 256 : Nat) : Rat) * (2 : Rat) ^ (e - 52)
          = ((mag.toNat / 256 : Nat) : Rat) * (2 : Rat) ^ (((8 : Nat) : Int) + (e - 60)) := by
              congr 2; omega
        _ = ((mag.toNat / 256 : Nat) : Rat) * ((2 : Rat) ^ ((8 : Nat) : Int) * (2 : Rat) ^ (e - 60)) := by
              rw [RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
        _ = (((mag.toNat / 256 : Nat) : Rat) * ((256 : Nat) : Rat)) * (2 : Rat) ^ (e - 60) := by
              rw [two_zpow_nat 8, show ((2 ^ 8 : Nat) : Rat) = ((256 : Nat) : Rat) by decide, ← Rat.mul_assoc]
        _ = (mag.toNat : Rat) * (2 : Rat) ^ (e - 60) := by
              rw [← Rat.natCast_mul, ← hmul]
        _ = (k : Rat) := hmag_eq
    rw [hdec]; dsimp only [Value.rat, Value.toRat?, Option.getD_some]; rw [hsig, hqexp]
    cases neg
    · simp only [Value.signRat, Bool.false_eq_true, ite_false, Rat.one_mul, hprod]
    · simp only [Value.signRat, ite_true, Rat.neg_mul, Rat.one_mul, hprod]
  have hnz : (decode (f := Format.binary64)
      (ufp64ToDouble ⟨if neg then -mag else mag, .finite e⟩)).rat ≠ 0 := by
    rw [hv_rat]
    have hk0 : (0 : Rat) < (k : Rat) := Rat.natCast_pos.mpr hk_pos
    cases neg
    · exact Rat.ne_of_gt hk0
    · exact Rat.ne_of_lt (rat_neg_lt_zero hk0)
  have := roundBits_exact_f64 hfin hnz
  rw [hv_rat] at this
  exact this.symm

theorem ufp64RoundInt_correct (dir : RoundDir) {x : Ufp64} (hx : x.Valid) :
    ufp64ToDouble (ufp64RoundInt dir x) =
    ieeeRoundIntBits (dirToRM dir) (ufp64ToDouble x) := by
  unfold ufp64RoundInt ieeeRoundIntBits
  by_cases hspec : (ufp64IsNaN x || ufp64IsInf x || ufp64IsZero x) = true
  · simp only [hspec, ↓reduceIte]
    cases he0 : x.exp with
    | nan =>
      rw [ufp64ToDouble_nan he0]
      cases hd : decode (f := Format.binary64) b64QNaN with
      | nan _ _ => rfl
      | inf _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
      | finite _ _ _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | posInf =>
      rw [ufp64ToDouble_posInf hx he0, decode_b64_inf]
    | negInf =>
      rw [ufp64ToDouble_negInf hx he0, decode_b64_zero]
      simp [Value.rat, Value.toRat?, Value.sig]
      rfl
    | finite _ =>
      simp [ufp64IsNaN, ufp64IsInf, ufp64IsZero, he0] at hspec
  · simp only [hspec, Bool.false_eq_true, ↓reduceIte]
    cases he0 : x.exp with
    | nan => simp [ufp64IsNaN, he0] at hspec
    | posInf => simp [ufp64IsInf, he0] at hspec
    | negInf => simp [ufp64IsZero, he0] at hspec
    | finite e0 =>
      have hn := normalize60Exact_spec hx he0
      dsimp only at hn
      rcases hn with ⟨hneg_eq, hmag_lo, hmag_hi, hlow_nat, he_lo, he_hi, _, hrat⟩
      have hmag_nz : ((normalize60Exact x).2.1 == 0#64) = false := by
        rw [Bool.eq_false_iff]; intro h
        have : (normalize60Exact x).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
        omega
      simp only [hmag_nz, Bool.false_eq_true, ↓reduceIte]
      have hfin := ufp64ToDouble_finite_isFinite hx he0
      cases hd : decode (f := Format.binary64) (ufp64ToDouble x) with
      | inf _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
      | nan _ _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
      | finite s be m =>
        rw [hd] at hrat
        have hs_eq : s = (normalize60Exact x).1 := by
          have := Ref.decode_sign (f := Format.binary64) (ufp64ToDouble x)
          rw [hd] at this; exact this.trans (hfin.2.2.trans hneg_eq.symm)
        subst hs_eq
        have hnz_v : (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat ≠ 0 := by
          rw [hrat]
          have h1 : (0 : Rat) < ((normalize60Exact x).2.1.toNat : Rat) := Rat.natCast_pos.mpr (by omega)
          have h2 := two_zpow_pos ((normalize60Exact x).2.2 - 60)
          cases (normalize60Exact x).1
          · simp only [Bool.false_eq_true, ite_false]; exact Rat.ne_of_gt (Rat.mul_pos h1 h2)
          · simp only [ite_true]; exact Rat.ne_of_lt (rat_mul_neg_of_neg_of_pos (by grind) h2)
        simp only [hnz_v]
        have hv_sign : (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).sign = (normalize60Exact x).1 := rfl
        have hv_abs : ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat =
            ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 - 60) := by
          rw [hrat]
          have hp := Rat.mul_pos (Rat.natCast_pos.mpr (by omega : 0 < (normalize60Exact x).2.1.toNat))
            (two_zpow_pos ((normalize60Exact x).2.2 - 60))
          cases (normalize60Exact x).1
          · simp only [Bool.false_eq_true, ite_false]; exact ratAbs_of_pos hp
          · simp only [ite_true, Rat.neg_mul]; unfold ratAbs; rw [ite_eq_left (rat_neg_lt_zero hp), Rat.neg_neg]
        by_cases hge52 : (normalize60Exact x).2.2 ≥ 52
        · simp only [hge52, ite_true]
          let k : Nat := ((normalize60Exact x).2.1.toNat / 256) * 2 ^ ((normalize60Exact x).2.2 - 52).toNat
          have hk_pos : 0 < k := by
            have h1 : 0 < (normalize60Exact x).2.1.toNat / 256 := by
              have : 256 ≤ (normalize60Exact x).2.1.toNat := Nat.le_trans (by decide) hmag_lo
              exact Nat.div_pos this (by decide)
            exact Nat.mul_pos h1 (Nat.two_pow_pos _)
          have hmag_eq_k : ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 - 60) = (k : Rat) := by
            have hmul : (normalize60Exact x).2.1.toNat = ((normalize60Exact x).2.1.toNat / 256) * 256 :=
              (Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hlow_nat)).symm
            rw [hmul, Rat.natCast_mul, show ((256 : Nat) : Rat) = ((2 ^ 8 : Nat) : Rat) by decide,
                ← two_zpow_nat 8, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                show ((8 : Nat) : Int) + ((normalize60Exact x).2.2 - 60) = (((normalize60Exact x).2.2 - 52).toNat : Int) by omega,
                two_zpow_nat, ← Rat.natCast_mul]
          have hr_int : Spec.roundInt Format.binary64 (dirToRM dir)
              (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) =
              if (normalize60Exact x).1 then -(k : Int) else (k : Int) := by
            have hfl_k : ((k : Rat)).floor = (k : Int) := by
              have h1 := rat_floor_div_nat (m := k) (d := 1) (by decide)
              have hinv1 : (1 : Rat)⁻¹ = 1 := by
                rw [← Rat.one_mul (1 : Rat)⁻¹, Rat.mul_inv_cancel _ (by decide : (1 : Rat) ≠ 0)]
              rw [show ((1 : Nat) : Rat) = 1 from rfl, Nat.div_one, Rat.div_def, hinv1, Rat.mul_one] at h1
              exact h1
            unfold Spec.roundInt Spec.truncate
            have hval_k : (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat =
                if (normalize60Exact x).1 then -(k : Rat) else (k : Rat) := by
              rw [hrat]
              cases (normalize60Exact x).1
              · simp only [Bool.false_eq_true, ite_false, hmag_eq_k]
              · simp only [ite_true, Rat.neg_mul, hmag_eq_k]
            have hsub_self : (k : Rat) - (k : Rat) = 0 := by
              rw [Rat.sub_eq_add_neg, Rat.add_neg_cancel]
            have h0_lt_half : (0 : Rat) < 1 / 2 := by grind
            cases hneg : (normalize60Exact x).1
            · rw [hneg] at hval_k hv_sign
              simp only [Bool.false_eq_true, ite_false] at hval_k ⊢
              cases dir <;>
                simp [dirToRM, roundToInt, hv_sign, hval_k, hfl_k, hsub_self, h0_lt_half]
            · rw [hneg] at hval_k hv_sign
              simp only [ite_true] at hval_k ⊢
              cases dir <;>
                simp [dirToRM, roundToInt, hv_sign, hval_k, hfl_k, hsub_self, h0_lt_half]
          rw [hr_int]
          have hr_ne0 : (if (normalize60Exact x).1 then -(k : Int) else (k : Int)) ≠ 0 := by
            cases (normalize60Exact x).1 <;> simp <;> omega
          simp only [hr_ne0, ite_false]
          have hcast_r : (((if (normalize60Exact x).1 then -(k : Int) else (k : Int)) : Int) : Rat) =
              (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat := by
            rw [hrat]
            cases (normalize60Exact x).1
            · simp only [Bool.false_eq_true, ite_false, Rat.intCast_natCast, hmag_eq_k]
            · rw [ite_eq_left rfl, ite_eq_left rfl, Rat.intCast_neg, Rat.intCast_natCast, ← hmag_eq_k, Rat.neg_mul]
          rw [hcast_r, ← hd]
          exact (roundBits_exact_f64 hfin.1 (by rwa [hd])).symm
        · simp only [hge52, ite_false]
          by_cases hlt0 : (normalize60Exact x).2.2 < 0
          · simp only [hlt0, ite_true]
            have hlt1 : ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat < 1 := by
              rw [hv_abs]
              have h1 : ((normalize60Exact x).2.1.toNat : Rat) < (2 : Rat) ^ ((61 : Nat) : Int) := by
                rw [two_zpow_nat]; exact_mod_cast hmag_hi
              have h2 := two_zpow_pos ((normalize60Exact x).2.2 - 60)
              have h3 := rat_mul_lt_mul_right h1 h2
              rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)] at h3
              have h4 : (2 : Rat) ^ (((61 : Nat) : Int) + ((normalize60Exact x).2.2 - 60)) ≤ (2 : Rat) ^ (0 : Int) :=
                RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
              simp only [Rat.zpow_zero] at h4; grind
            have habs_pos : 0 < ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat := by
              rw [hv_abs]; exact Rat.mul_pos (Rat.natCast_pos.mpr (by omega : 0 < (normalize60Exact x).2.1.toNat))
                (two_zpow_pos ((normalize60Exact x).2.2 - 60))
            have hfl0 : (ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat).floor = 0 := by
              have h1 := Rat.le_floor_iff.mpr (Rat.le_of_lt habs_pos)
              have h2 := Rat.floor_le (ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat)
              have h3 : ((ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat).floor : Rat) < (1 : Int) := by
                simp only [Rat.intCast_one]; grind
              have h4 : (ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat).floor < 1 := by
                exact_mod_cast h3
              omega
            have hzero_out : ∀ b : Bool,
                ufp64ToDouble ⟨if b then -kUfp64One else kUfp64One, .negInf⟩ = Spec.zero Format.binary64 b := fun b => by
              rw [ufp64ToDouble_negInf norm_exact_sign_zero.1 rfl, norm_exact_sign_zero.2]
            have hmag_r_pos : (0 : Rat) < ((normalize60Exact x).2.1.toNat : Rat) :=
              Rat.natCast_pos.mpr (by omega)
            have hz_zero : ((0 : Nat) : Rat) = 0 := rfl
            have hsub0_eq : ∀ q : Rat, q - 0 = q := fun q => by
              rw [Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
            cases dir
            · -- trunc: 0
              have hr0 : Spec.roundInt Format.binary64 .towardZero
                  (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) = 0 := by
                unfold Spec.roundInt Spec.truncate
                cases hneg : (normalize60Exact x).1
                · rw [hneg] at hrat hfl0 hv_sign
                  have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                    rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                    exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                  rw [ratAbs_of_pos hpos] at hfl0
                  simp only [hv_sign, Bool.false_eq_true, ite_false, hfl0]
                · rw [hneg] at hrat hfl0 hv_sign
                  have hneg_r : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                    rw [hrat]; simp only [ite_true]
                    exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                      (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                  rw [ratAbs_of_neg hneg_r] at hfl0
                  simp only [hv_sign, ite_true, hfl0, Int.neg_zero]
              simp only [dirToRM, hr0]
              change ufp64ToDouble ⟨if (normalize60Exact x).1 then -kUfp64One else kUfp64One, .negInf⟩ =
                Spec.zero Format.binary64 (normalize60Exact x).1
              rw [ufp64ToDouble_negInf norm_exact_sign_zero.1 rfl, norm_exact_sign_zero.2]
            · -- floor: -1 if neg, +0 if pos
              cases hneg : (normalize60Exact x).1
              · rw [hneg] at hrat hfl0 hv_sign
                have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                  rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                  exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                have hfl0' : (Value.finite false be m : Value Format.binary64).rat.floor = 0 := by
                  rwa [ratAbs_of_pos hpos] at hfl0
                have hne_z : (Value.finite false be m : Value Format.binary64).rat ≠ 0 := Rat.ne_of_gt hpos
                simp only [dirToRM, Spec.roundInt, roundToInt, hv_sign, Bool.false_eq_true, ite_false,
                           hfl0', Int.toNat_zero, hz_zero, hsub0_eq, decide_eq_false hne_z,
                           Bool.false_or]
                change ufp64ToDouble ⟨kUfp64One, .negInf⟩ = Spec.zero Format.binary64 false
                exact hzero_out false
              · rw [hneg] at hrat hfl0 hv_sign
                have hneg_r : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                  rw [hrat]; simp only [ite_true]
                  exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                    (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                have hfl0' : (-(Value.finite true be m : Value Format.binary64).rat).floor = 0 := by
                  rwa [ratAbs_of_neg hneg_r] at hfl0
                have hne_z : -(Value.finite true be m : Value Format.binary64).rat ≠ 0 :=
                  Rat.ne_of_gt (by
                    rw [hrat]; simp only [ite_true, Rat.neg_mul, Rat.neg_neg]
                    exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60)))
                have hr1 : Spec.roundInt Format.binary64 .down
                    (Value.finite true be m : Value Format.binary64) = -1 := by
                  unfold Spec.roundInt roundToInt
                  simp only [hv_sign, ite_true, hfl0', Int.toNat_zero, hz_zero, hsub0_eq,
                             decide_eq_false hne_z, Bool.not_true, Bool.or_false]
                  decide
                rw [show dirToRM .floor = .down from rfl, hr1]
                change ufp64ToDouble ⟨-kUfp64One, .finite 0⟩ =
                  (roundBits Format.binary64 .nearestEven (-1 : Rat)).1
                exact (norm_exact_sign_one (neg := true)).2.2
            · -- ceil: -0 if neg, +1 if pos
              cases hneg : (normalize60Exact x).1
              · rw [hneg] at hrat hfl0 hv_sign
                have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                  rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                  exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                have hfl0' : (Value.finite false be m : Value Format.binary64).rat.floor = 0 := by
                  rwa [ratAbs_of_pos hpos] at hfl0
                have hne_z : (Value.finite false be m : Value Format.binary64).rat ≠ 0 := Rat.ne_of_gt hpos
                have hr1 : Spec.roundInt Format.binary64 .up
                    (Value.finite false be m : Value Format.binary64) = 1 := by
                  unfold Spec.roundInt roundToInt
                  simp only [hv_sign, Bool.false_eq_true, ite_false, hfl0', Int.toNat_zero, hz_zero,
                             hsub0_eq, decide_eq_false hne_z, Bool.or_false]
                  decide
                rw [show dirToRM .ceil = .up from rfl, hr1]
                change ufp64ToDouble ⟨kUfp64One, .finite 0⟩ =
                  (roundBits Format.binary64 .nearestEven (1 : Rat)).1
                exact (norm_exact_sign_one (neg := false)).2.2
              · rw [hneg] at hrat hfl0 hv_sign
                have hneg_r : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                  rw [hrat]; simp only [ite_true]
                  exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                    (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                have hfl0' : (-(Value.finite true be m : Value Format.binary64).rat).floor = 0 := by
                  rwa [ratAbs_of_neg hneg_r] at hfl0
                have hr0 : Spec.roundInt Format.binary64 .up
                    (Value.finite true be m : Value Format.binary64) = 0 := by
                  unfold Spec.roundInt roundToInt
                  simp only [hv_sign, ite_true, hfl0', Int.toNat_zero, hz_zero, Bool.or_true, ite_true]
                  rfl
                rw [show dirToRM .ceil = .up from rfl, hr0]
                change ufp64ToDouble ⟨-kUfp64One, .negInf⟩ = Spec.zero Format.binary64 true
                exact hzero_out true
            · -- roundAway (`nearestAway`): ±1 if e == -1 (|x| >= 0.5), else ±0
              have h2m1 : (2 : Rat) ^ (-1 : Int) = 1 / 2 := by
                simpa using two_zpow_neg_nat 1
              have hhalf_iff : (1 / 2 : Rat) ≤ ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat ↔
                  (normalize60Exact x).2.2 = -1 := by
                rw [hv_abs]
                constructor
                · intro hge
                  by_cases he1 : (normalize60Exact x).2.2 = -1
                  · exact he1
                  · exfalso
                    have hlt2 : (normalize60Exact x).2.2 ≤ -2 := by omega
                    have h1 : ((normalize60Exact x).2.1.toNat : Rat) < (2 : Rat) ^ ((61 : Nat) : Int) := by
                      rw [two_zpow_nat]; exact_mod_cast hmag_hi
                    have h3 := rat_mul_lt_mul_right h1 (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)] at h3
                    have h4 : (2 : Rat) ^ (((61 : Nat) : Int) + ((normalize60Exact x).2.2 - 60)) ≤ (2 : Rat) ^ (-1 : Int) :=
                      RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
                    rw [h2m1] at h4; grind
                · intro he1
                  rw [he1]
                  have h1 : (2 : Rat) ^ ((60 : Nat) : Int) ≤ ((normalize60Exact x).2.1.toNat : Rat) := by
                    rw [two_zpow_nat]; exact_mod_cast hmag_lo
                  have h3 := rat_mul_le_mul_right h1 (Rat.le_of_lt (two_zpow_pos (-1 - 60)))
                  rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                      show ((60 : Nat) : Int) + (-1 - 60) = -1 by omega, h2m1] at h3
                  grind
              by_cases he1 : (normalize60Exact x).2.2 = -1
              · have hge : (1 / 2 : Rat) ≤ ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat :=
                  hhalf_iff.mpr he1
                have hnotlt : ¬(ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat < 1 / 2) :=
                  Rat.not_lt.mpr hge
                have hr1 : Spec.roundInt Format.binary64 .nearestAway
                    (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) =
                    if (normalize60Exact x).1 then -1 else 1 := by
                  unfold Spec.roundInt roundToInt
                  cases hneg : (normalize60Exact x).1
                  · rw [hneg] at hrat hfl0 hv_sign hnotlt
                    have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                      rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                      exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_pos hpos] at hfl0 hnotlt
                    simp [hv_sign, hfl0, show (Value.finite false be m : Value Format.binary64).rat - 0 = (Value.finite false be m : Value Format.binary64).rat by grind, hnotlt]
                  · rw [hneg] at hrat hfl0 hv_sign hnotlt
                    have hnr : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                      rw [hrat]; simp only [ite_true]
                      exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                        (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_neg hnr] at hfl0 hnotlt
                    simp [hv_sign, hfl0, show -(Value.finite true be m : Value Format.binary64).rat - 0 = -(Value.finite true be m : Value Format.binary64).rat by grind, hnotlt]
                simp only [dirToRM, he1, beq_self_eq_true, ite_true, hr1]
                cases hneg : (normalize60Exact x).1
                · simp only [Bool.false_eq_true, ite_false]
                  exact (norm_exact_sign_one (neg := false)).2.2
                · simp only [ite_true]
                  exact (norm_exact_sign_one (neg := true)).2.2
              · have hlt : ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat < 1 / 2 := by
                  by_cases h : (1 / 2 : Rat) ≤ ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat
                  · exact absurd (hhalf_iff.mp h) he1
                  · grind
                have hr0 : Spec.roundInt Format.binary64 .nearestAway
                    (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) = 0 := by
                  unfold Spec.roundInt roundToInt
                  cases hneg : (normalize60Exact x).1
                  · rw [hneg] at hrat hfl0 hv_sign hlt
                    have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                      rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                      exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_pos hpos] at hfl0 hlt
                    simp [hv_sign, hfl0, show (Value.finite false be m : Value Format.binary64).rat - 0 = (Value.finite false be m : Value Format.binary64).rat by grind, hlt]
                  · rw [hneg] at hrat hfl0 hv_sign hlt
                    have hnr : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                      rw [hrat]; simp only [ite_true]
                      exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                        (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_neg hnr] at hfl0 hlt
                    simp [hv_sign, hfl0, show -(Value.finite true be m : Value Format.binary64).rat - 0 = -(Value.finite true be m : Value Format.binary64).rat by grind, hlt]
                have hbeq_f : ((normalize60Exact x).2.2 == -1) = false := beq_false_of_ne he1
                simp only [dirToRM, hbeq_f, Bool.false_eq_true, ite_false, hr0]
                exact hzero_out (normalize60Exact x).1
            · -- rintEven (`nearestEven`): ±1 iff |x| > 0.5 (e == -1 && 2^60 < mag), else ±0
              have h2m1 : (2 : Rat) ^ (-1 : Int) = 1 / 2 := by
                simpa using two_zpow_neg_nat 1
              have hgt_iff : (1 / 2 : Rat) < ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat ↔
                  (normalize60Exact x).2.2 = -1 ∧ 2 ^ 60 < (normalize60Exact x).2.1.toNat := by
                rw [hv_abs]
                constructor
                · intro hgt
                  have he1 : (normalize60Exact x).2.2 = -1 := by
                    by_cases h : (normalize60Exact x).2.2 = -1
                    · exact h
                    · exfalso
                      have h1 : ((normalize60Exact x).2.1.toNat : Rat) < (2 : Rat) ^ ((61 : Nat) : Int) := by
                        rw [two_zpow_nat]; exact_mod_cast hmag_hi
                      have h3 := rat_mul_lt_mul_right h1 (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                      rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)] at h3
                      have h4 : (2 : Rat) ^ (((61 : Nat) : Int) + ((normalize60Exact x).2.2 - 60)) ≤ (2 : Rat) ^ (-1 : Int) :=
                        RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
                      rw [h2m1] at h4; grind
                  refine ⟨he1, ?_⟩
                  rw [he1] at hgt
                  by_cases hmgt : 2 ^ 60 < (normalize60Exact x).2.1.toNat
                  · exact hmgt
                  · exfalso
                    have hmeq : (normalize60Exact x).2.1.toNat = 2 ^ 60 := by omega
                    rw [hmeq, ← two_zpow_nat, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                        show ((60 : Nat) : Int) + (-1 - 60) = -1 by omega, h2m1] at hgt
                    grind
                · rintro ⟨he1, hmgt⟩
                  rw [he1]
                  have h1 : (2 : Rat) ^ ((60 : Nat) : Int) < ((normalize60Exact x).2.1.toNat : Rat) := by
                    rw [two_zpow_nat]; exact_mod_cast hmgt
                  have h3 := rat_mul_lt_mul_right h1 (two_zpow_pos (-1 - 60))
                  rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                      show ((60 : Nat) : Int) + (-1 - 60) = -1 by omega, h2m1] at h3
                  grind
              have hcond_iff : (((normalize60Exact x).2.2 == -1) && (1#64 <<< 60).ult (normalize60Exact x).2.1) = true ↔
                  (normalize60Exact x).2.2 = -1 ∧ 2 ^ 60 < (normalize60Exact x).2.1.toNat := by
                simp only [Bool.and_eq_true, beq_iff_eq, BitVec.ult, decide_eq_true_eq,
                           show (1#64 <<< 60).toNat = 2 ^ 60 by decide]
              by_cases hgt : (normalize60Exact x).2.2 = -1 ∧ 2 ^ 60 < (normalize60Exact x).2.1.toNat
              · have hgt_r : (1 / 2 : Rat) < ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat :=
                  hgt_iff.mpr hgt
                have hnotlt : ¬(ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat < 1 / 2) :=
                  Rat.not_lt.mpr (Rat.le_of_lt hgt_r)
                have hr1 : Spec.roundInt Format.binary64 .nearestEven
                    (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) =
                    if (normalize60Exact x).1 then -1 else 1 := by
                  unfold Spec.roundInt roundToInt
                  cases hneg : (normalize60Exact x).1
                  · rw [hneg] at hrat hfl0 hv_sign hgt_r hnotlt
                    have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                      rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                      exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_pos hpos] at hfl0 hgt_r hnotlt
                    simp [hv_sign, hfl0, show (Value.finite false be m : Value Format.binary64).rat - 0 = (Value.finite false be m : Value Format.binary64).rat by grind, hgt_r, hnotlt]
                  · rw [hneg] at hrat hfl0 hv_sign hgt_r hnotlt
                    have hnr : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                      rw [hrat]; simp only [ite_true]
                      exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                        (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_neg hnr] at hfl0 hgt_r hnotlt
                    simp [hv_sign, hfl0, show -(Value.finite true be m : Value Format.binary64).rat - 0 = -(Value.finite true be m : Value Format.binary64).rat by grind, hgt_r, hnotlt]
                have hct : (((normalize60Exact x).2.2 == -1) && (1#64 <<< 60).ult (normalize60Exact x).2.1) = true :=
                  hcond_iff.mpr hgt
                simp only [dirToRM, hct, ite_true, hr1]
                cases hneg : (normalize60Exact x).1
                · simp only [Bool.false_eq_true, ite_false]
                  exact (norm_exact_sign_one (neg := false)).2.2
                · simp only [ite_true]
                  exact (norm_exact_sign_one (neg := true)).2.2
              · have hle_r : ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat ≤ 1 / 2 := by
                  by_cases h : (1 / 2 : Rat) < ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat
                  · exact absurd (hgt_iff.mp h) hgt
                  · grind
                have hnotgt : ¬(1 / 2 < ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat) :=
                  Rat.not_lt.mpr hle_r
                have hr0 : Spec.roundInt Format.binary64 .nearestEven
                    (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) = 0 := by
                  unfold Spec.roundInt roundToInt
                  cases hneg : (normalize60Exact x).1
                  · rw [hneg] at hrat hfl0 hv_sign hnotgt
                    have hpos : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                      rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                      exact Rat.mul_pos hmag_r_pos (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_pos hpos] at hfl0 hnotgt
                    simp [hv_sign, hfl0, show (Value.finite false be m : Value Format.binary64).rat - 0 = (Value.finite false be m : Value Format.binary64).rat by grind, hnotgt]
                  · rw [hneg] at hrat hfl0 hv_sign hnotgt
                    have hnr : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                      rw [hrat]; simp only [ite_true]
                      exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hmag_r_pos)
                        (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                    rw [ratAbs_of_neg hnr] at hfl0 hnotgt
                    simp [hv_sign, hfl0, show -(Value.finite true be m : Value Format.binary64).rat - 0 = -(Value.finite true be m : Value Format.binary64).rat by grind, hnotgt]
                have hcf : (((normalize60Exact x).2.2 == -1) && (1#64 <<< 60).ult (normalize60Exact x).2.1) = false :=
                  Bool.eq_false_iff.mpr (fun h => hgt (hcond_iff.mp h))
                simp only [dirToRM, hcf, Bool.false_eq_true, ite_false, hr0]
                exact hzero_out (normalize60Exact x).1
          · -- 0 ≤ e < 52
            simp only [hlt0, ite_false]
            let fb := (60 - (normalize60Exact x).2.2).toNat
            let q := (normalize60Exact x).2.1.toNat / 2 ^ fb
            let r := (normalize60Exact x).2.1.toNat % 2 ^ fb
            have hd := round_int_bv_decomp hmag_lo hmag_hi (fb := fb) (by omega) (by omega)
            dsimp only at hd
            rcases hd with ⟨hunit_nat, hfrac_nat, him0_nat, hfrac_ne, hadd_nat, hq_ge, hq_le, hq1_le, _, _⟩
            have hhalf_val : ((1#64 <<< fb) >>> 1).toNat = 2 ^ (fb - 1) := by
              rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, hunit_nat]
              have h1 : 2 ^ fb = 2 ^ (fb - 1) * 2 := by rw [← Nat.pow_succ]; congr 1; dsimp [fb]; omega
              rw [h1, Nat.pow_one, Nat.mul_div_cancel _ (by decide : 0 < 2)]
            have hodd_iff : (((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) &&& (1#64 <<< fb) != 0#64) =
                decide (q % 2 = 1) := by
              have hbit : (((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) &&& (1#64 <<< fb)).toNat =
                  (q % 2) * 2 ^ fb := by
                rw [BitVec.toNat_and, him0_nat, hunit_nat]
                apply Nat.eq_of_testBit_eq; intro i
                rw [Nat.testBit_and, Nat.testBit_two_pow]
                by_cases hi : fb = i
                · subst hi
                  simp only [decide_true, Bool.and_true, Nat.testBit_mul_two_pow,
                             Nat.le_refl, Nat.sub_self, Bool.true_and]
                  rw [Nat.testBit_zero, Nat.testBit_zero, Nat.mod_mod]
                · simp only [decide_eq_false hi, Bool.and_false]
                  by_cases hle : fb ≤ i
                  · rw [Nat.testBit_mul_two_pow]
                    have hpos : 0 < i - fb := by omega
                    have hlt2 : q % 2 < 2 := Nat.mod_lt q (by decide)
                    have hdiv0 : (q % 2) / 2 ^ (i - fb) = 0 := Nat.div_eq_of_lt (by
                      have : 2 ≤ 2 ^ (i - fb) := by
                        have := Nat.pow_le_pow_right (by decide : 0 < 2) hpos
                        simpa using this
                      omega)
                    simp [hle, Nat.testBit, Nat.shiftRight_eq_div_pow, hdiv0]
                  · rw [Nat.testBit_mul_two_pow]; simp [hle]
              apply Bool.eq_iff_iff.mpr
              simp only [bne_iff_ne, decide_eq_true_eq]
              constructor
              · intro hne
                have hnz : (q % 2) * 2 ^ fb ≠ 0 := by
                  rw [← hbit]; intro hz; apply hne; apply BitVec.eq_of_toNat_eq; exact hz
                have : q % 2 ≠ 0 := fun h => hnz (by rw [h, Nat.zero_mul])
                omega
              · intro hq1 h0
                have hz := congrArg BitVec.toNat h0
                rw [hbit, hq1, Nat.one_mul] at hz
                have hpos := Nat.two_pow_pos fb
                have : (0#64).toNat = 0 := rfl
                omega
            have hq_pos : 0 < q := by
              by_cases h : q = 0
              · exfalso; dsimp only [q] at h; rw [h, Nat.zero_mul] at hq_ge
                exact Nat.not_lt.mpr hq_ge (Nat.two_pow_pos 60)
              · exact Nat.pos_of_ne_zero h
            have habs_div : ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat =
                ((normalize60Exact x).2.1.toNat : Rat) / ((2 ^ fb : Nat) : Rat) := by
              rw [hv_abs, show (normalize60Exact x).2.2 - 60 = -(fb : Int) by omega,
                  two_zpow_neg_nat, Rat.div_def, Rat.one_mul, ← Rat.div_def]
            have hrem_div : ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat - (q : Rat) =
                (r : Rat) / ((2 ^ fb : Nat) : Rat) := by
              rw [habs_div]
              have hd_r : (0 : Rat) < ((2 ^ fb : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos fb)
              have hdm : ((normalize60Exact x).2.1.toNat : Rat) = (q : Rat) * ((2 ^ fb : Nat) : Rat) + (r : Rat) := by
                have hnat : (normalize60Exact x).2.1.toNat = q * 2 ^ fb + r := by
                  have := Nat.div_add_mod (normalize60Exact x).2.1.toNat (2 ^ fb)
                  rw [Nat.mul_comm] at this; exact this.symm
                calc ((normalize60Exact x).2.1.toNat : Rat)
                    = ((q * 2 ^ fb + r : Nat) : Rat) := congrArg (fun k : Nat => (k : Rat)) hnat
                  _ = (q : Rat) * ((2 ^ fb : Nat) : Rat) + (r : Rat) := by rw [Rat.natCast_add, Rat.natCast_mul]
              rw [hdm, rat_add_div, rat_mul_div_cancel_pos hd_r]
              grind
            have hhalf_rat : (1 / 2 : Rat) = ((2 ^ (fb - 1) : Nat) : Rat) / ((2 ^ fb : Nat) : Rat) := by
              have h2fb : 2 ^ fb = 2 * 2 ^ (fb - 1) := by
                rw [Nat.mul_comm, ← Nat.pow_succ]; congr 1; dsimp [fb]; omega
              have hd_pos : (0 : Rat) < ((2 ^ fb : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos fb)
              have h2_ne : (2 : Rat) ≠ 0 := by decide
              rw [Rat.div_def, Rat.div_def, Rat.one_mul]
              have hmul : (2 : Rat)⁻¹ * ((2 ^ fb : Nat) : Rat) = ((2 ^ (fb - 1) : Nat) : Rat) := by
                rw [h2fb, Rat.natCast_mul, show ((2 : Nat) : Rat) = 2 from rfl,
                    ← Rat.mul_assoc, Rat.inv_mul_cancel _ h2_ne, Rat.one_mul]
              rw [← hmul, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hd_pos), Rat.mul_one]
            have hrem_lt_half :
                ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat - (q : Rat) < 1 / 2 ↔
                r < 2 ^ (fb - 1) := by
              rw [hrem_div, hhalf_rat]
              have hd_pos : (0 : Rat) < ((2 ^ fb : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos fb)
              constructor
              · intro h
                have hm := rat_mul_lt_mul_right h hd_pos
                rw [rat_div_mul_cancel_pos hd_pos, rat_div_mul_cancel_pos hd_pos] at hm
                exact_mod_cast hm
              · intro h; exact rat_div_lt_div_right (by exact_mod_cast h) hd_pos
            have hhalf_lt_rem :
                1 / 2 < ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat - (q : Rat) ↔
                2 ^ (fb - 1) < r := by
              rw [hrem_div, hhalf_rat]
              have hd_pos : (0 : Rat) < ((2 ^ fb : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos fb)
              constructor
              · intro h
                have hm := rat_mul_lt_mul_right h hd_pos
                rw [rat_div_mul_cancel_pos hd_pos, rat_div_mul_cancel_pos hd_pos] at hm
                exact_mod_cast hm
              · intro h; exact rat_div_lt_div_right (by exact_mod_cast h) hd_pos
            have hfl_q : (ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat).floor = (q : Int) := by
              rw [habs_div]; exact rat_floor_div_nat (Nat.two_pow_pos fb)
            have hrem_zero_iff :
                ratAbs (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat - (q : Rat) = 0 ↔ r = 0 := by
              rw [habs_div]
              have hd_r : (0 : Rat) < ((2 ^ fb : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos fb)
              have hdm : ((normalize60Exact x).2.1.toNat : Rat) = (q : Rat) * ((2 ^ fb : Nat) : Rat) + (r : Rat) := by
                have hnat : (normalize60Exact x).2.1.toNat = q * 2 ^ fb + r := by
                  have := Nat.div_add_mod (normalize60Exact x).2.1.toNat (2 ^ fb)
                  rw [Nat.mul_comm] at this; exact this.symm
                calc ((normalize60Exact x).2.1.toNat : Rat)
                    = ((q * 2 ^ fb + r : Nat) : Rat) := congrArg (fun k : Nat => (k : Rat)) hnat
                  _ = (q : Rat) * ((2 ^ fb : Nat) : Rat) + (r : Rat) := by rw [Rat.natCast_add, Rat.natCast_mul]
              rw [hdm, rat_add_div, rat_mul_div_cancel_pos hd_r,
                  show (q : Rat) + (r : Rat) / ((2 ^ fb : Nat) : Rat) - (q : Rat) =
                       (r : Rat) / ((2 ^ fb : Nat) : Rat) by grind]
              constructor
              · intro h
                have : (r : Rat) = 0 := by
                  have := congrArg (· * ((2 ^ fb : Nat) : Rat)) h
                  rwa [rat_div_mul_cancel_pos hd_r, Rat.zero_mul] at this
                exact Rat.natCast_inj.mp (by simpa using this)
              · intro h; simp [h, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul]
            let addOne : Bool :=
              match dir with
              | .trunc => false
              | .floor => (normalize60Exact x).1 && decide (r ≠ 0)
              | .ceil  => !(normalize60Exact x).1 && decide (r ≠ 0)
              | .roundAway => decide (2 ^ (fb - 1) ≤ r)
              | .rintEven  => decide (2 ^ (fb - 1) < r) || (decide (r = 2 ^ (fb - 1)) && decide (q % 2 = 1))
            let k : Nat := if addOne then q + 1 else q
            have hk_pos : 0 < k := by dsimp [k]; split <;> omega
            have hr_spec : Spec.roundInt Format.binary64 (dirToRM dir)
                (Value.finite (normalize60Exact x).1 be m : Value Format.binary64) =
                if (normalize60Exact x).1 then -(k : Int) else (k : Int) := by
              unfold Spec.roundInt Spec.truncate
              cases hneg : (normalize60Exact x).1
              · simp only [hneg] at hrat hfl_q hrem_zero_iff hrem_lt_half hhalf_lt_rem hv_sign ⊢
                have hp : 0 < (Value.finite false be m : Value Format.binary64).rat := by
                  rw [hrat]; simp only [Bool.false_eq_true, ite_false]
                  exact Rat.mul_pos (Rat.natCast_pos.mpr (by omega : 0 < (normalize60Exact x).2.1.toNat))
                    (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                rw [ratAbs_of_pos hp] at hfl_q hrem_zero_iff hrem_lt_half hhalf_lt_rem
                cases dir
                · simp [dirToRM, k, addOne, hv_sign, hfl_q]
                · simp [dirToRM, k, addOne, hneg, roundToInt, hv_sign, hfl_q]
                · dsimp only [dirToRM, k, addOne]
                  simp only [hneg, Bool.not_false, Bool.true_and]
                  by_cases hr0 : r = 0
                  · simp [roundToInt, hv_sign, hfl_q, hrem_zero_iff.mpr hr0, hr0]
                  · have hnz : (Value.finite false be m : Value Format.binary64).rat - (q : Rat) ≠ 0 :=
                      fun h => hr0 (hrem_zero_iff.mp h)
                    simp [roundToInt, hv_sign, hfl_q, hnz, hr0]
                · dsimp only [dirToRM, k, addOne]
                  by_cases hlt : r < 2 ^ (fb - 1)
                  · have hge_f : ¬(2 ^ (fb - 1) ≤ r) := Nat.not_le.mpr hlt
                    simp [roundToInt, hv_sign, hfl_q, hrem_lt_half.mpr hlt, hge_f]
                  · have hge : 2 ^ (fb - 1) ≤ r := Nat.le_of_not_lt hlt
                    have hlt_f : ¬((Value.finite false be m : Value Format.binary64).rat - (q : Rat) < 1 / 2) :=
                      fun h => hlt (hrem_lt_half.mp h)
                    simp [roundToInt, hv_sign, hfl_q, hlt_f, hge]
                · dsimp only [dirToRM, k, addOne]
                  by_cases hlt : r < 2 ^ (fb - 1)
                  · have hgt_f : ¬(2 ^ (fb - 1) < r) := by omega
                    have heq_f : r ≠ 2 ^ (fb - 1) := by omega
                    simp [roundToInt, hv_sign, hfl_q, hrem_lt_half.mpr hlt, hgt_f, heq_f]
                  · by_cases hgt : 2 ^ (fb - 1) < r
                    · have hlt_f : ¬((Value.finite false be m : Value Format.binary64).rat - (q : Rat) < 1 / 2) :=
                        fun h => hlt (hrem_lt_half.mp h)
                      simp [roundToInt, hv_sign, hfl_q, hlt_f, hhalf_lt_rem.mpr hgt, hgt]
                    · have heq : r = 2 ^ (fb - 1) := by omega
                      have hlt_f : ¬((Value.finite false be m : Value Format.binary64).rat - (q : Rat) < 1 / 2) :=
                        fun h => hlt (hrem_lt_half.mp h)
                      have hgt_f : ¬(1 / 2 < (Value.finite false be m : Value Format.binary64).rat - (q : Rat)) :=
                        fun h => hgt (hhalf_lt_rem.mp h)
                      by_cases hev : q % 2 = 0
                      · simp [roundToInt, hv_sign, hfl_q, hlt_f, hgt_f, hev, heq]
                      · have hodd : q % 2 = 1 := by omega
                        simp [roundToInt, hv_sign, hfl_q, hlt_f, hgt_f, hodd, heq]
              · simp only [hneg] at hrat hfl_q hrem_zero_iff hrem_lt_half hhalf_lt_rem hv_sign ⊢
                have hnr : (Value.finite true be m : Value Format.binary64).rat < 0 := by
                  rw [hrat]; simp only [ite_true]
                  exact rat_mul_neg_of_neg_of_pos
                    (rat_neg_lt_zero (Rat.natCast_pos.mpr (by omega)))
                    (two_zpow_pos ((normalize60Exact x).2.2 - 60))
                rw [ratAbs_of_neg hnr] at hfl_q hrem_zero_iff hrem_lt_half hhalf_lt_rem
                cases dir
                · simp [dirToRM, k, addOne, hv_sign, hfl_q]
                · dsimp only [dirToRM, k, addOne]
                  simp only [hneg, Bool.true_and]
                  by_cases hr0 : r = 0
                  · simp [roundToInt, hv_sign, hfl_q, hrem_zero_iff.mpr hr0, hr0]
                  · have hnz : -(Value.finite true be m : Value Format.binary64).rat - (q : Rat) ≠ 0 :=
                      fun h => hr0 (hrem_zero_iff.mp h)
                    simp [roundToInt, hv_sign, hfl_q, hnz, hr0]
                · simp [dirToRM, k, addOne, hneg, roundToInt, hv_sign, hfl_q]
                · dsimp only [dirToRM, k, addOne]
                  by_cases hlt : r < 2 ^ (fb - 1)
                  · have hge_f : ¬(2 ^ (fb - 1) ≤ r) := Nat.not_le.mpr hlt
                    simp [roundToInt, hv_sign, hfl_q, hrem_lt_half.mpr hlt, hge_f]
                  · have hge : 2 ^ (fb - 1) ≤ r := Nat.le_of_not_lt hlt
                    have hlt_f : ¬(-(Value.finite true be m : Value Format.binary64).rat - (q : Rat) < 1 / 2) :=
                      fun h => hlt (hrem_lt_half.mp h)
                    simp [roundToInt, hv_sign, hfl_q, hlt_f, hge]
                · dsimp only [dirToRM, k, addOne]
                  by_cases hlt : r < 2 ^ (fb - 1)
                  · have hgt_f : ¬(2 ^ (fb - 1) < r) := by omega
                    have heq_f : r ≠ 2 ^ (fb - 1) := by omega
                    simp [roundToInt, hv_sign, hfl_q, hrem_lt_half.mpr hlt, hgt_f, heq_f]
                  · by_cases hgt : 2 ^ (fb - 1) < r
                    · have hlt_f : ¬(-(Value.finite true be m : Value Format.binary64).rat - (q : Rat) < 1 / 2) :=
                        fun h => hlt (hrem_lt_half.mp h)
                      simp [roundToInt, hv_sign, hfl_q, hlt_f, hhalf_lt_rem.mpr hgt, hgt]
                    · have heq : r = 2 ^ (fb - 1) := by omega
                      have hlt_f : ¬(-(Value.finite true be m : Value Format.binary64).rat - (q : Rat) < 1 / 2) :=
                        fun h => hlt (hrem_lt_half.mp h)
                      have hgt_f : ¬(1 / 2 < -(Value.finite true be m : Value Format.binary64).rat - (q : Rat)) :=
                        fun h => hgt (hhalf_lt_rem.mp h)
                      by_cases hev : q % 2 = 0
                      · simp [roundToInt, hv_sign, hfl_q, hlt_f, hgt_f, hev, heq]
                      · have hodd : q % 2 = 1 := by omega
                        simp [roundToInt, hv_sign, hfl_q, hlt_f, hgt_f, hodd, heq]
            rw [hr_spec]
            have hr_ne0 : (if (normalize60Exact x).1 then -(k : Int) else (k : Int)) ≠ 0 := by
              cases (normalize60Exact x).1 <;> simp <;> omega
            simp only [hr_ne0]
            have hcast_k : (((if (normalize60Exact x).1 then -(k : Int) else (k : Int)) : Int) : Rat) =
                if (normalize60Exact x).1 then -(k : Rat) else (k : Rat) := by
              cases (normalize60Exact x).1
              · simp only [Bool.false_eq_true, ite_false, Rat.intCast_natCast]
              · simp only [ite_true, Rat.intCast_neg, Rat.intCast_natCast]
            rw [hcast_k]
            let im1 :=
              match dir with
              | .trunc => (normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)
              | .floor => if (normalize60Exact x).1 &&
                    ((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) != 0#64
                  then ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) + (1#64 <<< fb)
                  else ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64))
              | .ceil => if !(normalize60Exact x).1 &&
                    ((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) != 0#64
                  then ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) + (1#64 <<< fb)
                  else ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64))
              | .roundAway => if !(((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)).ult ((1#64 <<< fb) >>> 1))
                  then ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) + (1#64 <<< fb)
                  else ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64))
              | .rintEven => if ((1#64 <<< fb) >>> 1).ult ((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) ||
                    (((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) == ((1#64 <<< fb) >>> 1) &&
                     (((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) &&& (1#64 <<< fb)) != 0#64)
                  then ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) + (1#64 <<< fb)
                  else ((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64))
            have him1_nat : im1.toNat = k * 2 ^ fb := by
              cases dir
              · dsimp [im1, k, addOne]; exact him0_nat
              · dsimp [im1, k, addOne]; rw [hfrac_ne]
                change BitVec.toNat (if ((normalize60Exact x).1 && decide (r ≠ 0)) = true then _ else _) = _
                by_cases hb : (normalize60Exact x).1 = true <;> by_cases hr0 : r = 0 <;> simp [hb, hr0, him0_nat, hadd_nat, q]
              · dsimp [im1, k, addOne]; rw [hfrac_ne]
                change BitVec.toNat (if (!(normalize60Exact x).1 && decide (r ≠ 0)) = true then _ else _) = _
                by_cases hb : (normalize60Exact x).1 = true <;> by_cases hr0 : r = 0 <;> simp [hb, hr0, him0_nat, hadd_nat, q]
              · dsimp [im1, k, addOne]
                have hcond_eq : (!(((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)).ult ((1#64 <<< fb) >>> 1))) =
                    decide (2 ^ (fb - 1) ≤ r) := by
                  simp only [BitVec.ult, hfrac_nat, hhalf_val]
                  apply Bool.eq_iff_iff.mpr; simp only [Bool.not_eq_true', decide_eq_false_iff_not,
                    decide_eq_true_eq, Nat.not_lt]; rfl
                rw [hcond_eq]
                by_cases hge : 2 ^ (fb - 1) ≤ r <;> simp [hge, him0_nat, hadd_nat, q]
              · dsimp [im1, k, addOne]
                have hcond_eq : (((1#64 <<< fb) >>> 1).ult ((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) ||
                    (((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) == ((1#64 <<< fb) >>> 1) &&
                     (((normalize60Exact x).2.1 &&& ~~~((1#64 <<< fb) - 1#64)) &&& (1#64 <<< fb)) != 0#64)) =
                    (decide (2 ^ (fb - 1) < r) || (decide (r = 2 ^ (fb - 1)) && decide (q % 2 = 1))) := by
                  rw [hodd_iff]
                  have heq_b : (((normalize60Exact x).2.1 &&& ((1#64 <<< fb) - 1#64)) == ((1#64 <<< fb) >>> 1)) =
                      decide (r = 2 ^ (fb - 1)) := by
                    apply Bool.eq_iff_iff.mpr
                    simp only [beq_iff_eq, decide_eq_true_eq]
                    constructor
                    · intro h; have := congrArg BitVec.toNat h; rw [hfrac_nat, hhalf_val] at this; exact this
                    · intro h; apply BitVec.eq_of_toNat_eq; rw [hfrac_nat, hhalf_val]; exact h
                  simp only [BitVec.ult, hfrac_nat, hhalf_val, heq_b]; rfl
                rw [hcond_eq]
                by_cases hc : (decide (2 ^ (fb - 1) < r) || (decide (r = 2 ^ (fb - 1)) && decide (q % 2 = 1))) = true <;>
                  simp [hc, him0_nat, hadd_nat, q]
            have him1_lo : 2 ^ 60 ≤ im1.toNat := by
              rw [him1_nat]; dsimp only [k]; split
              · rw [Nat.add_mul, Nat.one_mul]; dsimp only [q] at *; omega
              · exact hq_ge
            have him1_hi : im1.toNat ≤ 2 ^ 61 := by
              rw [him1_nat]; dsimp only [k]; split
              · rename_i hao
                have hrne : r ≠ 0 := by
                  have hpos : 0 < 2 ^ (fb - 1) := Nat.two_pow_pos _
                  cases dir <;> cases hneg : (normalize60Exact x).1 <;> simp [addOne, hneg] at hao <;> omega
                exact hq1_le hrne
              · exact Nat.le_trans hq_le (Nat.le_of_lt hmag_hi)
            have hpow_k : (im1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 - 60) = (k : Rat) := by
              rw [him1_nat, Rat.natCast_mul, show (normalize60Exact x).2.2 - 60 = -(fb : Int) by omega,
                  two_zpow_neg_nat, Rat.div_def, Rat.one_mul, Rat.mul_assoc,
                  Rat.mul_inv_cancel _ (Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos fb))), Rat.mul_one]
            have h261_val : (1#64 <<< 61).toNat = 2 ^ 61 := by decide
            have hshr_val : ((1#64 <<< 61) >>> 1).toNat = 2 ^ 60 := by decide
            have hbeq : (im1 == (1#64 <<< 61)) = decide (im1.toNat = 2 ^ 61) := by
              apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
            change ufp64ToDouble
              (let (intMag, eOut) :=
                if im1 == (1#64 <<< 61) then (im1 >>> 1, (normalize60Exact x).2.2 + 1)
                else (im1, (normalize60Exact x).2.2)
               ⟨if (normalize60Exact x).1 then -intMag else intMag, .finite eOut⟩) = _
            rw [hbeq]
            by_cases hc : im1.toNat = 2 ^ 61
            · simp only [hc, decide_true, ite_true]
              have heq_im1 : im1 = 1#64 <<< 61 := BitVec.eq_of_toNat_eq (by rw [hc, h261_val])
              rw [heq_im1]
              exact roundBits_exact_int_of_ufp64 hk_pos (by rw [hshr_val]; exact Nat.le_refl _)
                (by rw [hshr_val]; exact Nat.pow_lt_pow_right (by decide) (by decide))
                (by omega) (by omega)
                (by
                  rw [hshr_val, ← hpow_k, hc]
                  have h261_r : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) * (2 : Rat) ^ (1 : Int) := by
                    rw [show (2 : Rat) ^ (1 : Int) = ((2 : Nat) : Rat) by simp, ← Rat.natCast_mul, ← Nat.pow_succ]
                  rw [h261_r, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
                  congr 2; omega)
            · simp only [hc, decide_false, Bool.false_eq_true, ite_false]
              exact roundBits_exact_int_of_ufp64 hk_pos him1_lo (by omega)
                (by omega) (by omega) hpow_k

theorem ufp64Trunc_correct {x : Ufp64} (hx : x.Valid) :
    ufp64ToDouble (ufp64Trunc x) = ieeeRoundIntBits .towardZero (ufp64ToDouble x) :=
  ufp64RoundInt_correct .trunc hx

theorem ufp64Floor_correct {x : Ufp64} (hx : x.Valid) :
    ufp64ToDouble (ufp64Floor x) = ieeeRoundIntBits .down (ufp64ToDouble x) :=
  ufp64RoundInt_correct .floor hx

theorem ufp64Ceil_correct {x : Ufp64} (hx : x.Valid) :
    ufp64ToDouble (ufp64Ceil x) = ieeeRoundIntBits .up (ufp64ToDouble x) :=
  ufp64RoundInt_correct .ceil hx

theorem ufp64Round_correct {x : Ufp64} (hx : x.Valid) :
    ufp64ToDouble (ufp64Round x) = ieeeRoundIntBits .nearestAway (ufp64ToDouble x) :=
  ufp64RoundInt_correct .roundAway hx

theorem ufp64Rint_correct {x : Ufp64} (hx : x.Valid) :
    ufp64ToDouble (ufp64Rint x) = ieeeRoundIntBits .nearestEven (ufp64ToDouble x) :=
  ufp64RoundInt_correct .rintEven hx

/-! ## `ldexp` validity and correctness -/

private theorem ldexp_sub_decomp {mag : BitVec 64} {drop : Nat}
    (_hlo : 2 ^ 60 ≤ mag.toNat) (hhi : mag.toNat < 2 ^ 61)
    (hdrop_lo : 9 ≤ drop) (hdrop_hi : drop ≤ 61) :
    let half := 1#64 <<< (drop - 1)
    let mask := (1#64 <<< drop) - 1#64
    let rem := mag &&& mask
    let hi0 := mag >>> drop
    let hi := if half.ult rem || (rem == half && (hi0 &&& 1#64) != 0#64) then hi0 + 1#64 else hi0
    half.toNat = 2 ^ (drop - 1) ∧
    rem.toNat = mag.toNat % 2 ^ drop ∧
    hi0.toNat = mag.toNat / 2 ^ drop ∧
    hi.toNat = (if (mag.toNat % 2 ^ drop > 2 ^ (drop - 1)) ∨
                   (mag.toNat % 2 ^ drop = 2 ^ (drop - 1) ∧ (mag.toNat / 2 ^ drop) % 2 = 1)
                then mag.toNat / 2 ^ drop + 1 else mag.toNat / 2 ^ drop) ∧
    hi.toNat * 2 ^ drop ≤ 2 ^ 61 ∧
    (hi.toNat * 2 ^ drop) % 256 = 0 := by
  have h2d_lt : 2 ^ drop < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by omega)
  have h2d1_lt : 2 ^ (drop - 1) < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by omega)
  have hhalf_nat : (1#64 <<< (drop - 1)).toNat = 2 ^ (drop - 1) := by
    rw [BitVec.toNat_shiftLeft, show (1#64).toNat = 1 by decide, Nat.shiftLeft_eq, Nat.one_mul]
    exact Nat.mod_eq_of_lt h2d1_lt
  have hunit_nat : (1#64 <<< drop).toNat = 2 ^ drop := by
    rw [BitVec.toNat_shiftLeft, show (1#64).toNat = 1 by decide, Nat.shiftLeft_eq, Nat.one_mul]
    exact Nat.mod_eq_of_lt h2d_lt
  have hmask_nat : ((1#64 <<< drop) - 1#64).toNat = 2 ^ drop - 1 := by
    rw [BitVec.toNat_sub, hunit_nat]; have := Nat.two_pow_pos drop; simp only [BitVec.toNat_ofNat]; omega
  have hrem_nat : (mag &&& ((1#64 <<< drop) - 1#64)).toNat = mag.toNat % 2 ^ drop := by
    rw [BitVec.toNat_and, hmask_nat, Nat.and_two_pow_sub_one_eq_mod]
  have hhi0_nat : (mag >>> drop).toNat = mag.toNat / 2 ^ drop := by
    rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
  have hodd_iff : (((mag >>> drop) &&& 1#64) != 0#64) = decide (mag.toNat / 2 ^ drop % 2 = 1) := by
    apply Bool.eq_iff_iff.mpr
    have hand1 : ((mag >>> drop) &&& 1#64).toNat = mag.toNat / 2 ^ drop % 2 := by
      rw [BitVec.toNat_and, hhi0_nat, show (1#64).toNat = 1 by decide,
          show (1 : Nat) = 2 ^ 1 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
    simp [BitVec.toNat_eq, hand1]
  have hru_iff : ((1#64 <<< (drop - 1)).ult (mag &&& ((1#64 <<< drop) - 1#64)) ||
      ((mag &&& ((1#64 <<< drop) - 1#64)) == (1#64 <<< (drop - 1)) &&
       ((mag >>> drop) &&& 1#64) != 0#64)) =
      decide (mag.toNat % 2 ^ drop > 2 ^ (drop - 1) ∨
        (mag.toNat % 2 ^ drop = 2 ^ (drop - 1) ∧ mag.toNat / 2 ^ drop % 2 = 1)) := by
    apply Bool.eq_iff_iff.mpr
    rw [hodd_iff]
    simp [BitVec.ult, BitVec.toNat_eq, hrem_nat, hhalf_nat]
  have hhi0_lt : mag.toNat / 2 ^ drop < 2 ^ (61 - drop) := by
    have hpow : 2 ^ 61 = 2 ^ (61 - drop) * 2 ^ drop := by
      rw [← Nat.pow_add, show (61 - drop) + drop = 61 by omega]
    rw [hpow] at hhi
    exact (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos drop)).mpr hhi
  have hadd_nat : ((mag >>> drop) + 1#64).toNat = mag.toNat / 2 ^ drop + 1 := by
    rw [BitVec.toNat_add, hhi0_nat, show (1#64).toNat = 1 by decide]
    have : 2 ^ (61 - drop) < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by omega)
    exact Nat.mod_eq_of_lt (by omega)
  have hhi_nat : (if (1#64 <<< (drop - 1)).ult (mag &&& ((1#64 <<< drop) - 1#64)) ||
      ((mag &&& ((1#64 <<< drop) - 1#64)) == (1#64 <<< (drop - 1)) &&
       ((mag >>> drop) &&& 1#64) != 0#64)
      then (mag >>> drop) + 1#64 else mag >>> drop).toNat =
      if (mag.toNat % 2 ^ drop > 2 ^ (drop - 1)) ∨
         (mag.toNat % 2 ^ drop = 2 ^ (drop - 1) ∧ mag.toNat / 2 ^ drop % 2 = 1)
      then mag.toNat / 2 ^ drop + 1 else mag.toNat / 2 ^ drop := by
    rw [hru_iff]
    by_cases h : mag.toNat % 2 ^ drop > 2 ^ (drop - 1) ∨
        (mag.toNat % 2 ^ drop = 2 ^ (drop - 1) ∧ mag.toNat / 2 ^ drop % 2 = 1)
    · simp [h, hadd_nat]
    · simp [h, hhi0_nat]
  have hhi_le : (if (mag.toNat % 2 ^ drop > 2 ^ (drop - 1)) ∨
      (mag.toNat % 2 ^ drop = 2 ^ (drop - 1) ∧ mag.toNat / 2 ^ drop % 2 = 1)
      then mag.toNat / 2 ^ drop + 1 else mag.toNat / 2 ^ drop) * 2 ^ drop ≤ 2 ^ 61 := by
    have hpow : 2 ^ 61 = 2 ^ (61 - drop) * 2 ^ drop := by
      rw [← Nat.pow_add, show (61 - drop) + drop = 61 by omega]
    rw [hpow]
    split
    · exact Nat.mul_le_mul_right _ hhi0_lt
    · exact Nat.mul_le_mul_right _ (Nat.le_of_lt hhi0_lt)
  have hmod256 : ∀ k : Nat, (k * 2 ^ drop) % 256 = 0 := fun k => by
    rcases Nat.pow_dvd_pow 2 (by omega : 8 ≤ drop) with ⟨c, hc⟩
    rw [show (2 ^ 8 : Nat) = 256 by decide] at hc
    rw [hc, ← Nat.mul_assoc, Nat.mul_comm k 256, Nat.mul_assoc, Nat.mul_mod_right]
  refine ⟨hhalf_nat, hrem_nat, hhi0_nat, hhi_nat, ?_, ?_⟩
  · rw [hhi_nat]; exact hhi_le
  · rw [hhi_nat]; exact hmod256 _

private theorem ldexp_near_even_of_roundUp {m d : Nat} (hd : 1 ≤ d) (hd_le : d ≤ 61) :
    let q := m / 2 ^ d
    let r := m % 2 ^ d
    let ru := r > 2 ^ (d - 1) ∨ (r = 2 ^ (d - 1) ∧ q % 2 = 1)
    let hi := if ru then q + 1 else q
    RoundInterval.NearEven ((m : Rat) / ((2 ^ d : Nat) : Rat)) hi := by
  have hd_pos := Nat.two_pow_pos d
  have hd_r : (0 : Rat) < ((2 ^ d : Nat) : Rat) := Rat.natCast_pos.mpr hd_pos
  have hhalf_eq : ((2 ^ d : Nat) : Rat) = 2 * ((2 ^ (d - 1) : Nat) : Rat) := by
    have hp : 2 ^ d = 2 * 2 ^ (d - 1) := by
      calc 2 ^ d = 2 ^ ((d - 1) + 1) := congrArg (2 ^ ·) (by omega)
        _ = 2 ^ (d - 1) * 2 := Nat.pow_succ _ _
        _ = 2 * 2 ^ (d - 1) := Nat.mul_comm _ _
    rw [hp, Rat.natCast_mul]
    rfl
  have hdm : (m : Rat) = (m / 2 ^ d : Nat) * ((2 ^ d : Nat) : Rat) + (m % 2 ^ d : Nat) := by
    have hnat : m = m / 2 ^ d * 2 ^ d + m % 2 ^ d := by
      have := Nat.div_add_mod m (2 ^ d); rw [Nat.mul_comm] at this; exact this.symm
    calc (m : Rat) = ((m / 2 ^ d * 2 ^ d + m % 2 ^ d : Nat) : Rat) := congrArg (fun k : Nat => (k : Rat)) hnat
      _ = (m / 2 ^ d : Nat) * ((2 ^ d : Nat) : Rat) + (m % 2 ^ d : Nat) := by rw [Rat.natCast_add, Rat.natCast_mul]
  have hx_eq : (m : Rat) / ((2 ^ d : Nat) : Rat) =
      (m / 2 ^ d : Nat) + (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) := by
    rw [hdm, rat_add_div, rat_mul_div_cancel_pos hd_r]
  have hr_lt : m % 2 ^ d < 2 ^ d := Nat.mod_lt m hd_pos
  have hdiv_lt1 : (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) < 1 :=
    (rat_div_lt_iff hd_r).mpr (by rw [Rat.one_mul]; exact_mod_cast hr_lt)
  have hdiv_nn : (0 : Rat) ≤ (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) := by
    rw [Rat.div_def]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (Rat.inv_pos.mpr hd_r))
  have hhalf_div : ((2 ^ (d - 1) : Nat) : Rat) / ((2 ^ d : Nat) : Rat) = 1 / 2 := by
    rw [hhalf_eq]
    have hp1 : ((2 ^ (d - 1) : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos _))
    exact (rat_div_eq_iff (Rat.mul_pos (by decide : (0 : Rat) < 2) (Rat.natCast_pos.mpr (Nat.two_pow_pos _)))).mpr
      (by rw [← Rat.mul_assoc, show (1 / 2 : Rat) * 2 = 1 by
            rw [Rat.div_def, Rat.one_mul, Rat.inv_mul_cancel _ (by decide : (2 : Rat) ≠ 0)], Rat.one_mul])
  unfold RoundInterval.NearEven
  dsimp only
  rw [hx_eq]
  by_cases hgt : m % 2 ^ d > 2 ^ (d - 1)
  · simp only [hgt, true_or, ite_true, Rat.natCast_add, Rat.natCast_ofNat]
    have hf_gt : (1 / 2 : Rat) < (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) := by
      rw [← hhalf_div]; exact rat_div_lt_div_right (by exact_mod_cast hgt) hd_r
    left; constructor <;> grind
  · by_cases heq : m % 2 ^ d = 2 ^ (d - 1)
    · have hf_eq : (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) = 1 / 2 := by rw [heq, hhalf_div]
      by_cases hodd : m / 2 ^ d % 2 = 1
      · simp only [heq, hodd, and_self, or_true, ite_true, Rat.natCast_add, Rat.natCast_ofNat]
        rw [hhalf_div]; right; exact ⟨Or.inl (by grind), by omega⟩
      · simp only [heq, hodd, and_false, Nat.lt_irrefl, or_self, ite_false]
        rw [hhalf_div]; right
        have hlt2 : m / 2 ^ d % 2 = 0 := by
          rcases Nat.mod_two_eq_zero_or_one (m / 2 ^ d) with h0 | h1
          · exact h0
          · exact absurd h1 hodd
        exact ⟨Or.inr (by grind), hlt2⟩
    · simp only [hgt, heq, false_and, or_self, ite_false]
      have hlt : m % 2 ^ d < 2 ^ (d - 1) := by omega
      have hf_lt : (m % 2 ^ d : Nat) / ((2 ^ d : Nat) : Rat) < 1 / 2 := by
        rw [← hhalf_div]; exact rat_div_lt_div_right (by exact_mod_cast hlt) hd_r
      left; constructor <;> grind

theorem ufp64Ldexp_valid {x : Ufp64} (hx : x.Valid) (n : BitVec 32) :
    (ufp64Ldexp x n).Valid := by
  unfold ufp64Ldexp
  by_cases hskip : (decide (n.toInt = 0) || ufp64IsNaN x || ufp64IsZero x || ufp64IsInf x) = true
  · simp [hskip]; exact hx
  · simp only [hskip, Bool.false_eq_true, ↓reduceIte]
    cases he0 : x.exp with
    | nan => simp [ufp64IsNaN, he0] at hskip
    | posInf => simp [ufp64IsInf, he0] at hskip
    | negInf => simp [ufp64IsZero, he0] at hskip
    | finite e0 =>
      let nc : Int := if n.toInt > 4096 then 4096 else if n.toInt < -4096 then -4096 else n.toInt
      by_cases hfast : -1022 < e0 + nc ∧ e0 + nc < 1022
      · change (if -1022 < e0 + nc ∧ e0 + nc < 1022 then (⟨x.m, .finite (e0 + nc)⟩ : Ufp64) else _).Valid
        rw [ite_eq_left hfast]
        unfold Ufp64.Valid at hx ⊢; rw [he0] at hx
        exact ⟨hx.1, hx.2.1, hx.2.2.1, by omega, by omega, by intro h; omega, by intro h; omega⟩
      · have hn := normalize60Exact_spec hx he0
        dsimp only at hn
        rcases hn with ⟨_, hmag_lo, hmag_hi, hlow_nat, _, _, _, _⟩
        have hmag_nz : ((normalize60Exact x).2.1 == 0#64) = false := by
          rw [Bool.eq_false_iff]; intro h
          have : (normalize60Exact x).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
          omega
        change Ufp64.Valid (if -1022 < e0 + nc ∧ e0 + nc < 1022 then _
                            else if (normalize60Exact x).2.1 == 0#64 then _
                            else _)
        rw [ite_eq_right hfast, hmag_nz]
        let newE := (normalize60Exact x).2.2 + nc
        by_cases hhi_e : newE > 1023
        · rw [ite_eq_left hhi_e]; exact norm_exact_sign_inf.1
        · rw [ite_eq_right hhi_e]
          by_cases hlo_e : newE < -1075
          · rw [ite_eq_left hlo_e]; exact norm_exact_sign_zero.1
          · rw [ite_eq_right hlo_e]
            by_cases hnorm : newE ≥ -1022
            · rw [ite_eq_left hnorm]
              exact (signed_mk_valid (mag := (normalize60Exact x).2.1) (neg := (normalize60Exact x).1)
                (e := newE) hmag_lo (Nat.le_of_lt hmag_hi) hlow_nat
                (by omega) (by omega) (by intro _; exact hmag_hi) (by intro h; omega)).1
            · rw [ite_eq_right hnorm]
              let drop := (-1014 - newE).toNat
              have hd := ldexp_sub_decomp hmag_lo hmag_hi (drop := drop) (by omega) (by omega)
              dsimp only at hd
              rcases hd with ⟨_, _, _, hhi_nat, hprod_le, hprod_mod⟩
              let hi :=
                if (1#64 <<< (drop - 1)).ult ((normalize60Exact x).2.1 &&& ((1#64 <<< drop) - 1#64)) ||
                   (((normalize60Exact x).2.1 &&& ((1#64 <<< drop) - 1#64)) == (1#64 <<< (drop - 1)) &&
                    (((normalize60Exact x).2.1 >>> drop) &&& 1#64) != 0#64)
                then ((normalize60Exact x).2.1 >>> drop) + 1#64
                else (normalize60Exact x).2.1 >>> drop
              by_cases hhi0 : (hi == 0#64) = true
              · change Ufp64.Valid (if (hi == 0#64) = true then _ else _)
                rw [ite_eq_left hhi0]; exact norm_exact_sign_zero.1
              · change Ufp64.Valid (if (hi == 0#64) = true then _ else _)
                rw [ite_eq_right hhi0]
                have hhi_pos : 0 < hi.toNat := by
                  by_cases hz : hi.toNat = 0
                  · exfalso; apply hhi0; simp [BitVec.toNat_eq, hz]
                  · omega
                have hhi_le61 : hi.toNat * 2 ^ drop ≤ 2 ^ 61 := hprod_le
                have hhi_lt_prod : hi.toNat * 2 ^ drop < 2 ^ 64 := by
                  have : 2 ^ 61 < 2 ^ 64 := Nat.pow_lt_pow_right (by decide) (by decide)
                  exact Nat.lt_of_le_of_lt hhi_le61 this
                have hshl_nat : (hi <<< drop).toNat = hi.toNat * 2 ^ drop := by
                  rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
                  exact Nat.mod_eq_of_lt hhi_lt_prod
                have hshl_lo : 2 ^ 60 ≤ (hi <<< drop).toNat := by
                  rw [hshl_nat]
                  by_cases hd61 : drop = 61
                  · rw [hd61]
                    calc 2 ^ 60 ≤ 2 ^ 61 := Nat.pow_le_pow_right (by decide) (by decide)
                      _ = 1 * 2 ^ 61 := by simp
                      _ ≤ hi.toNat * 2 ^ 61 := Nat.mul_le_mul_right _ hhi_pos
                  · have hpow : 2 ^ 60 = 2 ^ (60 - drop) * 2 ^ drop := by
                      rw [← Nat.pow_add, show (60 - drop) + drop = 60 by omega]
                    have hdiv_ge : 2 ^ (60 - drop) ≤ (normalize60Exact x).2.1.toNat / 2 ^ drop :=
                      (Nat.le_div_iff_mul_le (Nat.two_pow_pos drop)).mpr (hpow ▸ hmag_lo)
                    have hhi_ge : 2 ^ (60 - drop) ≤ hi.toNat := by
                      have hhi_nat' : hi.toNat =
                        if (normalize60Exact x).2.1.toNat % 2 ^ drop > 2 ^ (drop - 1) ∨
                           (normalize60Exact x).2.1.toNat % 2 ^ drop = 2 ^ (drop - 1) ∧
                           (normalize60Exact x).2.1.toNat / 2 ^ drop % 2 = 1
                        then (normalize60Exact x).2.1.toNat / 2 ^ drop + 1
                        else (normalize60Exact x).2.1.toNat / 2 ^ drop := hhi_nat
                      rw [hhi_nat']; split <;> omega
                    calc 2 ^ 60 = 2 ^ (60 - drop) * 2 ^ drop := hpow
                      _ ≤ hi.toNat * 2 ^ drop := Nat.mul_le_mul_right _ hhi_ge
                have h261_val : (1#64 <<< 61).toNat = 2 ^ 61 := by decide
                have hshr_val : ((1#64 <<< 61) >>> 1).toNat = 2 ^ 60 := by decide
                have hbeq : ((hi <<< drop) == (1#64 <<< 61)) = decide ((hi <<< drop).toNat = 2 ^ 61) := by
                  apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
                change Ufp64.Valid
                  ⟨if (normalize60Exact x).1 then
                     -(if (hi <<< drop) == (1#64 <<< 61) then (hi <<< drop) >>> 1 else hi <<< drop)
                   else
                     (if (hi <<< drop) == (1#64 <<< 61) then (hi <<< drop) >>> 1 else hi <<< drop),
                   .finite (if (hi <<< drop) == (1#64 <<< 61) then newE + 1 else newE)⟩
                rw [hbeq]
                by_cases hc : (hi <<< drop).toNat = 2 ^ 61
                · simp only [hc, decide_true, ite_true]
                  have heq_r : hi <<< drop = 1#64 <<< 61 := BitVec.eq_of_toNat_eq (by rw [hc, h261_val])
                  rw [heq_r]
                  exact (signed_mk_valid (mag := (1#64 <<< 61) >>> 1) (neg := (normalize60Exact x).1)
                    (e := newE + 1)
                    (by rw [hshr_val]; exact Nat.le_refl _)
                    (by rw [hshr_val]; exact Nat.pow_le_pow_right (by decide) (by decide))
                    (by rw [hshr_val])
                    (by omega) (by omega) (by intro h; omega)
                    (by intro hsub
                        rw [hshr_val]
                        exact Nat.pow_dvd_pow 2 (by omega))).1
                · simp only [hc, decide_false, Bool.false_eq_true, ite_false]
                  have hdvd_drop : 2 ^ drop ∣ (hi <<< drop).toNat := by
                    rw [hshl_nat]; exact ⟨hi.toNat, Nat.mul_comm _ _⟩
                  exact (signed_mk_valid (mag := hi <<< drop) (neg := (normalize60Exact x).1)
                    (e := newE) hshl_lo (by rw [hshl_nat]; exact hprod_le) (by rw [hshl_nat]; exact hprod_mod)
                    (by omega) (by omega) (by intro h; omega) (fun _ => hdvd_drop)).1

private theorem ufp64ToDouble_finite_rat_ne_zero {u : Ufp64} {e : Int}
    (hu : u.Valid) (he : u.exp = .finite e) :
    (decode (f := Format.binary64) (ufp64ToDouble u)).rat ≠ 0 := by
  rw [ufp64ToDouble_rat hu he]
  have hm_nz : u.m.toInt ≠ 0 := by
    unfold Ufp64.Valid at hu; rw [he] at hu
    have hlo : 2 ^ 60 ≤ u.m.toInt.natAbs := hu.1
    omega
  have hq_nz : (u.m.toInt : Rat) ≠ 0 := by
    intro h0; exact hm_nz (by exact_mod_cast h0)
  intro h0
  have := congrArg (· * (2 : Rat) ^ (-(e - 60))) h0
  rw [Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
      Int.add_right_neg, Rat.zpow_zero, Rat.mul_one, Rat.zero_mul] at this
  exact hq_nz this

theorem ufp64Ldexp_correct {P : Policy} (hP : StdPolicy P) {x : Ufp64} (hx : x.Valid) (n : BitVec 32) :
    bitsEq (ufp64ToDouble (ufp64Ldexp x n))
      (ieeeScaleB (P := P) (ufp64ToDouble x) n.toInt) := by
  unfold ufp64Ldexp ieeeScaleB
  by_cases hskip : (decide (n.toInt = 0) || ufp64IsNaN x || ufp64IsZero x || ufp64IsInf x) = true
  · simp only [hskip, ↓reduceIte]
    cases he0 : x.exp with
    | nan =>
      rw [ufp64ToDouble_nan he0]
      cases hd : decode (f := Format.binary64) b64QNaN with
      | nan _ _ => exact bitsEq_refl _
      | inf _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
      | finite _ _ _ => exfalso; have := decode_b64QNaN_isNaN; simp [hd, Value.isNaN] at this
    | posInf => rw [ufp64ToDouble_posInf hx he0, decode_b64_inf]; exact bitsEq_refl _
    | negInf =>
      rw [ufp64ToDouble_negInf hx he0, decode_b64_zero]
      simp [Value.rat, Value.toRat?, Value.sig]
      exact bitsEq_refl _
    | finite e0 =>
      have hn0 : n.toInt = 0 := by simp [ufp64IsNaN, ufp64IsInf, ufp64IsZero, he0] at hskip; exact hskip
      have hfin := ufp64ToDouble_finite_isFinite hx he0
      cases hd : decode (f := Format.binary64) (ufp64ToDouble x) with
      | inf _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
      | nan _ _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
      | finite s be m =>
        have hnz : (Value.finite s be m : Value Format.binary64).rat ≠ 0 := by
          have := ufp64ToDouble_finite_rat_ne_zero hx he0; rwa [hd] at this
        simp only [hn0, Rat.zpow_zero, Rat.mul_one, hnz]
        rw [stdPolicy_finite_fst hP _ s, ite_eq_right hnz]
        have := roundBits_exact_f64 hfin.1 (by rwa [hd])
        rw [hd] at this
        exact Or.inr this.symm
  · simp only [hskip, Bool.false_eq_true, ↓reduceIte]
    cases he0 : x.exp with
    | nan => simp [ufp64IsNaN, he0] at hskip
    | posInf => simp [ufp64IsInf, he0] at hskip
    | negInf => simp [ufp64IsZero, he0] at hskip
    | finite e0 =>
      let nc : Int := if n.toInt > 4096 then 4096 else if n.toInt < -4096 then -4096 else n.toInt
      have hfin := ufp64ToDouble_finite_isFinite hx he0
      have hn := normalize60Exact_spec hx he0
      dsimp only at hn
      rcases hn with ⟨hneg_eq, hmag_lo, hmag_hi, hlow_nat, hne_lo, hne_hi, _, hrat⟩
      cases hd : decode (f := Format.binary64) (ufp64ToDouble x) with
      | inf _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
      | nan _ _ => simp [Bits.isFinite, hd, Value.isFinite] at hfin
      | finite s be m =>
        rw [hd] at hrat
        have hs_eq : s = (normalize60Exact x).1 := by
          have := Ref.decode_sign (f := Format.binary64) (ufp64ToDouble x)
          rw [hd] at this; exact this.trans (hfin.2.2.trans hneg_eq.symm)
        subst hs_eq
        let qTarget : Rat := (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat * (2 : Rat) ^ n.toInt
        have hnz_v : (Value.finite (normalize60Exact x).1 be m : Value Format.binary64).rat ≠ 0 := by
          have := ufp64ToDouble_finite_rat_ne_zero hx he0; rwa [hd] at this
        have hqt_ne0 : qTarget ≠ 0 := by
          dsimp [qTarget]; intro h0
          have := congrArg (· * (2 : Rat) ^ (-n.toInt)) h0
          rw [Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
              Int.add_right_neg, Rat.zpow_zero, Rat.mul_one, Rat.zero_mul] at this
          exact hnz_v this
        have hqt_sign : decide (qTarget < 0) = (normalize60Exact x).1 := by
          apply Bool.eq_iff_iff.mpr
          rw [decide_eq_true_eq]
          have hp := Rat.mul_pos (Rat.natCast_pos.mpr (by omega : 0 < (normalize60Exact x).2.1.toNat))
            (two_zpow_pos ((normalize60Exact x).2.2 - 60))
          have hpn := two_zpow_pos n.toInt
          have hqt_val : qTarget =
              (if (normalize60Exact x).1 then
                -((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 - 60)
               else ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 - 60)) *
              (2 : Rat) ^ n.toInt := by
            dsimp only [qTarget]; rw [hrat]
            cases (normalize60Exact x).1 <;> simp [Rat.neg_mul]
          rw [hqt_val]
          cases hneg : (normalize60Exact x).1
          · simp only [Bool.false_eq_true, ite_false, iff_false]
            exact Rat.not_lt.mpr (Rat.le_of_lt (Rat.mul_pos hp hpn))
          · simp only [ite_true, iff_true]
            rw [Rat.neg_mul]
            exact rat_mul_neg_of_neg_of_pos (rat_neg_lt_zero hp) hpn
        have hqt_abs : ratAbs qTarget =
            ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ (((normalize60Exact x).2.2 + n.toInt) - 60) := by
          dsimp [qTarget]; rw [hrat]
          have hp := Rat.mul_pos (Rat.natCast_pos.mpr (by omega : 0 < (normalize60Exact x).2.1.toNat))
            (two_zpow_pos ((normalize60Exact x).2.2 - 60))
          have hpn := two_zpow_pos n.toInt
          have hexp : (2 : Rat) ^ ((normalize60Exact x).2.2 - 60) * (2 : Rat) ^ n.toInt =
              (2 : Rat) ^ (((normalize60Exact x).2.2 + n.toInt) - 60) := by
            rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]; congr 1; omega
          cases (normalize60Exact x).1
          · simp only [Bool.false_eq_true, ite_false]
            rw [Rat.mul_assoc, hexp]
            exact ratAbs_of_pos (Rat.mul_pos (Rat.natCast_pos.mpr (by omega)) (two_zpow_pos _))
          · simp only [ite_true]
            rw [Rat.neg_mul, Rat.neg_mul, Rat.mul_assoc, hexp]
            have hp2 := Rat.mul_pos (Rat.natCast_pos.mpr (by omega : 0 < (normalize60Exact x).2.1.toNat)) (two_zpow_pos ((normalize60Exact x).2.2 + n.toInt - 60))
            unfold ratAbs; rw [ite_eq_left (rat_neg_lt_zero hp2), Rat.neg_neg]
        simp only [hnz_v]
        rw [stdPolicy_finite_fst hP qTarget (normalize60Exact x).1, ite_eq_right hqt_ne0]
        apply Or.inr
        have hclamped_ov : n.toInt > 4096 → (normalize60Exact x).2.2 + nc > 1023 := fun h => by
          dsimp [nc]; simp [h]; omega
        have hclamped_un : n.toInt < -4096 → (normalize60Exact x).2.2 + nc < -1075 := fun h => by
          dsimp [nc]; simp [show ¬ n.toInt > 4096 by omega, h]; omega
        have hnormal_out : ∀ (newE : Int), -1022 ≤ newE → newE ≤ 1023 →
            (n.toInt = nc) → newE = (normalize60Exact x).2.2 + nc →
            ufp64ToDouble ⟨if (normalize60Exact x).1 then -(normalize60Exact x).2.1 else (normalize60Exact x).2.1, .finite newE⟩ =
              (IEEEFloat.roundBits Format.binary64 .nearestEven qTarget).1 := by
          intro newE hnl hnh hnc_eq hne_eq
          have hsm := signed_mk_valid (mag := (normalize60Exact x).2.1) (neg := (normalize60Exact x).1)
            (e := newE) hmag_lo (Nat.le_of_lt hmag_hi) hlow_nat (by omega) hnh
            (fun _ => hmag_hi) (by intro h; omega)
          have hqt_eq : qTarget =
              (decode (f := Format.binary64)
                (ufp64ToDouble ⟨if (normalize60Exact x).1 then -(normalize60Exact x).2.1 else (normalize60Exact x).2.1, .finite newE⟩)).rat := by
            rw [ufp64ToDouble_rat hsm.1 rfl]
            have hm_cast : ((if (normalize60Exact x).1 then -(normalize60Exact x).2.1 else (normalize60Exact x).2.1).toInt : Rat) =
                if (normalize60Exact x).1 then -((normalize60Exact x).2.1.toNat : Rat) else ((normalize60Exact x).2.1.toNat : Rat) := by
              have hlo_m : 0 < (normalize60Exact x).2.1.toNat := by omega
              cases hneg : (normalize60Exact x).1
              · simp only [Bool.false_eq_true, ite_false]
                have hb := bv64_pos_toInt_natAbs (m := (normalize60Exact x).2.1) (Nat.le_of_lt hmag_hi)
                rw [hb.1, Rat.intCast_natCast]
              · simp only [ite_true]
                have hb := bv64_neg_toInt_natAbs (m := (normalize60Exact x).2.1) hlo_m (Nat.le_of_lt hmag_hi)
                rw [hb.1, Rat.intCast_neg, Rat.intCast_natCast]
            dsimp only [qTarget]; rw [hrat, hm_cast, hnc_eq]
            have hexp : (2 : Rat) ^ ((normalize60Exact x).2.2 - 60) * (2 : Rat) ^ nc = (2 : Rat) ^ (newE - 60) := by
              rw [← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
              congr 1; omega
            cases (normalize60Exact x).1
            · simp only [Bool.false_eq_true, ite_false, Rat.mul_assoc, hexp]
            · simp only [ite_true, Rat.neg_mul, Rat.mul_assoc, hexp]
          rw [hqt_eq]
          exact (roundBits_exact_f64 (ufp64ToDouble_finite_isFinite hsm.1 rfl).1 (by rwa [← hqt_eq])).symm
        by_cases hfast : -1022 < e0 + nc ∧ e0 + nc < 1022
        · change ufp64ToDouble (if -1022 < e0 + nc ∧ e0 + nc < 1022 then (⟨x.m, .finite (e0 + nc)⟩ : Ufp64) else _) = _
          rw [ite_eq_left hfast]
          have hnc_eq : n.toInt = nc := by
            have hx_b : -1075 ≤ e0 ∧ e0 ≤ 1023 := by
              unfold Ufp64.Valid at hx; rw [he0] at hx; exact ⟨hx.2.2.2.1, hx.2.2.2.2.1⟩
            dsimp [nc] at hfast ⊢
            by_cases h1 : n.toInt > 4096
            · simp [h1] at hfast; omega
            · by_cases h2 : n.toInt < -4096
              · simp [h1, h2] at hfast; omega
              · simp [h1, h2]
          have hv_out : (⟨x.m, .finite (e0 + nc)⟩ : Ufp64).Valid := by
            unfold Ufp64.Valid at hx ⊢; rw [he0] at hx
            exact ⟨hx.1, hx.2.1, hx.2.2.1, by omega, by omega, by intro h; omega, by intro h; omega⟩
          have hrat_out := ufp64ToDouble_rat hv_out rfl
          have hqt_eq : qTarget = (decode (f := Format.binary64) (ufp64ToDouble ⟨x.m, .finite (e0 + nc)⟩)).rat := by
            dsimp [qTarget]; rw [hrat_out, ← hd, ufp64ToDouble_rat hx he0, hnc_eq, Rat.mul_assoc,
                                ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
            congr 2; omega
          rw [hqt_eq]
          exact (roundBits_exact_f64 (ufp64ToDouble_finite_isFinite hv_out rfl).1 (by rwa [← hqt_eq])).symm
        · have hmag_nz : ((normalize60Exact x).2.1 == 0#64) = false := by
            rw [Bool.eq_false_iff]; intro h
            have : (normalize60Exact x).2.1.toNat = 0 := by simpa [BitVec.toNat_eq] using h
            omega
          change ufp64ToDouble (if -1022 < e0 + nc ∧ e0 + nc < 1022 then _
                                else if (normalize60Exact x).2.1 == 0#64 then _
                                else _) = _
          rw [ite_eq_right hfast, hmag_nz]
          change ufp64ToDouble (if (normalize60Exact x).2.2 + nc > 1023 then _
                                else if (normalize60Exact x).2.2 + nc < -1075 then _
                                else _) = _
          let newE := (normalize60Exact x).2.2 + nc
          by_cases hhi_e : newE > 1023
          · rw [ite_eq_left hhi_e]
            rw [ufp64ToDouble_posInf norm_exact_sign_inf.1 rfl, norm_exact_sign_inf.2]
            have hbig_e : (normalize60Exact x).2.2 + n.toInt ≥ 1024 := by
              dsimp [newE, nc] at hhi_e
              by_cases h1 : n.toInt > 4096
              · omega
              · by_cases h2 : n.toInt < -4096
                · simp [h1, h2] at hhi_e; omega
                · simp [h1, h2] at hhi_e; omega
            have hrb := roundBits_ne_overflow Format.binary64_wf (q := qTarget) (by
              have hmq : Format.binary64.maxQuantumExp = 971 := by decide
              rw [hmq]
              have h1 : ((2 ^ 60 : Nat) : Rat) ≤ ((normalize60Exact x).2.1.toNat : Rat) := by exact_mod_cast hmag_lo
              have h2 : (2 : Rat) ^ ((normalize60Exact x).2.2 + n.toInt - 60) ≥ (2 : Rat) ^ (964 : Int) :=
                RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
              have h3 : ((2 ^ 60 : Nat) : Rat) * (2 : Rat) ^ (964 : Int) ≤ ratAbs qTarget := by
                rw [hqt_abs]
                have ha := rat_mul_le_mul_right h1 (Rat.le_of_lt (two_zpow_pos (964 : Int)))
                have hnn : (0 : Rat) ≤ ((normalize60Exact x).2.1.toNat : Rat) := Rat.natCast_nonneg
                have hb : ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ (964 : Int) ≤
                    ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 + n.toInt - 60) :=
                  Rat.mul_le_mul_of_nonneg_left h2 hnn
                exact Rat.le_trans ha hb
              have h4 : ((2 ^ Format.binary64.p : Nat) : Rat) * (2 : Rat) ^ (971 : Int) =
                  ((2 ^ 60 : Nat) : Rat) * (2 : Rat) ^ (964 : Int) := by
                rw [← two_zpow_nat Format.binary64.p, ← two_zpow_nat 60,
                    ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                    ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
                congr 1
              have hle : ((2 ^ Format.binary64.p : Nat) : Rat) ≤ ratAbs qTarget / (2 : Rat) ^ (971 : Int) := by
                rw [rat_le_div_iff (two_zpow_pos 971), h4]; exact h3
              have hhalf : ((2 ^ Format.binary64.p : Nat) : Rat) - 1 / 2 < ((2 ^ Format.binary64.p : Nat) : Rat) := by grind
              grind)
            rw [hqt_sign] at hrb; exact hrb.symm
          · rw [ite_eq_right hhi_e]
            by_cases hlo_e : newE < -1075
            · rw [ite_eq_left hlo_e]
              rw [ufp64ToDouble_negInf norm_exact_sign_zero.1 rfl, norm_exact_sign_zero.2]
              have hsmall_e : (normalize60Exact x).2.2 + n.toInt ≤ -1076 := by
                dsimp [newE, nc] at hlo_e
                by_cases h1 : n.toInt > 4096
                · simp [h1] at hlo_e; omega
                · by_cases h2 : n.toInt < -4096
                  · omega
                  · simp [h1, h2] at hlo_e; omega
              have hrb := roundBits_ne_underflow Format.binary64_wf (q := qTarget)
                (by rw [hqt_abs]; exact Rat.mul_pos (Rat.natCast_pos.mpr (by omega)) (two_zpow_pos _))
                (by
                  rw [hqt_abs, show Format.binary64.emin - Format.binary64.fracBits = -1074 by decide]
                  have h1 : ((normalize60Exact x).2.1.toNat : Rat) ≤ ((2 ^ 61 : Nat) : Rat) := by
                    exact_mod_cast (Nat.le_of_lt hmag_hi)
                  have h2 : (2 : Rat) ^ ((normalize60Exact x).2.2 + n.toInt - 60) ≤ (2 : Rat) ^ (-1136 : Int) :=
                    RoundInterval.zpow_le_zpow (by decide : (1 : Rat) ≤ 2) (by omega)
                  have ha := rat_mul_le_mul_right h1 (Rat.le_of_lt (two_zpow_pos (-1136 : Int)))
                  have hnn : (0 : Rat) ≤ ((normalize60Exact x).2.1.toNat : Rat) := Rat.natCast_nonneg
                  have hb : ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ ((normalize60Exact x).2.2 + n.toInt - 60) ≤
                      ((normalize60Exact x).2.1.toNat : Rat) * (2 : Rat) ^ (-1136 : Int) :=
                    Rat.mul_le_mul_of_nonneg_left h2 hnn
                  have h4 : ((2 ^ 61 : Nat) : Rat) * (2 : Rat) ^ (-1136 : Int) =
                      (1 / 2 : Rat) * (2 : Rat) ^ (-1074 : Int) := by
                    rw [← two_zpow_nat 61, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                        show (1 / 2 : Rat) = (2 : Rat) ^ (-1 : Int) by rw [Rat.zpow_neg, Rat.zpow_one, Rat.div_def, Rat.one_mul],
                        ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2)]
                    congr 1
                  exact Rat.le_trans hb (h4 ▸ ha))
              rw [hqt_sign] at hrb; exact hrb.symm
            · rw [ite_eq_right hlo_e]
              have hnc_eq : n.toInt = nc := by
                dsimp [newE, nc] at hhi_e hlo_e ⊢
                by_cases h1 : n.toInt > 4096
                · exfalso; omega
                · by_cases h2 : n.toInt < -4096
                  · exfalso; omega
                  · simp [h1, h2]
              by_cases hnorm : newE ≥ -1022
              · rw [ite_eq_left hnorm]
                exact hnormal_out newE hnorm (by omega) hnc_eq rfl
              · rw [ite_eq_right hnorm]
                let drop := (-1014 - newE).toNat
                have hd := ldexp_sub_decomp hmag_lo hmag_hi (drop := drop) (by omega) (by omega)
                dsimp only at hd
                rcases hd with ⟨_, _, _, hhi_nat, hprod_le, hprod_mod⟩
                let hi :=
                  if (1#64 <<< (drop - 1)).ult ((normalize60Exact x).2.1 &&& ((1#64 <<< drop) - 1#64)) ||
                     (((normalize60Exact x).2.1 &&& ((1#64 <<< drop) - 1#64)) == (1#64 <<< (drop - 1)) &&
                      (((normalize60Exact x).2.1 >>> drop) &&& 1#64) != 0#64)
                  then ((normalize60Exact x).2.1 >>> drop) + 1#64
                  else (normalize60Exact x).2.1 >>> drop
                have hscaled : ratAbs qTarget / (2 : Rat) ^ (Format.binary64.emin - Format.binary64.fracBits) =
                    ((normalize60Exact x).2.1.toNat : Rat) / ((2 ^ drop : Nat) : Rat) := by
                  rw [hqt_abs, hnc_eq,
                      show Format.binary64.emin - Format.binary64.fracBits = -1074 by decide,
                      rat_div_pow2_eq, Rat.mul_assoc, ← RoundInterval.zpow_add' (by decide : (0 : Rat) < 2),
                      show (normalize60Exact x).2.2 + nc - 60 + -(-1074 : Int) = -(drop : Int) by omega,
                      two_zpow_neg_nat, Rat.div_def, Rat.one_mul, ← Rat.div_def]
                have hne_hi : RoundInterval.NearEven
                    (ratAbs qTarget / (2 : Rat) ^ (Format.binary64.emin - Format.binary64.fracBits)) hi.toNat := by
                  rw [hscaled, hhi_nat]
                  exact ldexp_near_even_of_roundUp (m := (normalize60Exact x).2.1.toNat) (d := drop)
                    (by omega) (by omega)
                by_cases hhi0 : (hi == 0#64) = true
                · change ufp64ToDouble (if (hi == 0#64) = true then _ else _) = _
                  rw [ite_eq_left hhi0]
                  rw [ufp64ToDouble_negInf norm_exact_sign_zero.1 rfl, norm_exact_sign_zero.2]
                  have hz_hi : hi.toNat = 0 := by simpa [BitVec.toNat_eq] using hhi0
                  rw [hz_hi] at hne_hi
                  have hle : ratAbs qTarget ≤ (1 / 2 : Rat) * (2 : Rat) ^ (Format.binary64.emin - Format.binary64.fracBits) := by
                    rw [← rat_div_le_iff (two_zpow_pos _)]
                    unfold RoundInterval.NearEven at hne_hi
                    simp at hne_hi; rcases hne_hi with ⟨_, h2⟩ | h2 <;> grind
                  have hrb := roundBits_ne_underflow Format.binary64_wf (q := qTarget)
                    (by rw [hqt_abs]; exact Rat.mul_pos (Rat.natCast_pos.mpr (by omega)) (two_zpow_pos _)) hle
                  rw [hqt_sign] at hrb; exact hrb.symm
                · change ufp64ToDouble (if (hi == 0#64) = true then _ else _) = _
                  rw [ite_eq_right hhi0]
                  have hhi_pos : 0 < hi.toNat := by
                    by_cases hz : hi.toNat = 0
                    · exfalso; apply hhi0; simp [BitVec.toNat_eq, hz]
                    · omega
                  have hhi_le61 : hi.toNat * 2 ^ drop ≤ 2 ^ 61 := hprod_le
                  have hshl_nat : (hi <<< drop).toNat = hi.toNat * 2 ^ drop := by
                    rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
                    exact Nat.mod_eq_of_lt (Nat.lt_of_le_of_lt hhi_le61
                      (Nat.pow_lt_pow_right (by decide) (by decide)))
                  have hshl_lo : 2 ^ 60 ≤ (hi <<< drop).toNat := by
                    rw [hshl_nat]
                    by_cases hd61 : drop = 61
                    · rw [hd61]
                      calc 2 ^ 60 ≤ 2 ^ 61 := Nat.pow_le_pow_right (by decide) (by decide)
                        _ = 1 * 2 ^ 61 := by simp
                        _ ≤ hi.toNat * 2 ^ 61 := Nat.mul_le_mul_right _ hhi_pos
                    · have hpow : 2 ^ 60 = 2 ^ (60 - drop) * 2 ^ drop := by
                        rw [← Nat.pow_add, show (60 - drop) + drop = 60 by omega]
                      have hdiv_ge : 2 ^ (60 - drop) ≤ (normalize60Exact x).2.1.toNat / 2 ^ drop :=
                        (Nat.le_div_iff_mul_le (Nat.two_pow_pos drop)).mpr (hpow ▸ hmag_lo)
                      have hhi_ge : 2 ^ (60 - drop) ≤ hi.toNat := by
                        have hhi_nat' : hi.toNat = _ := hhi_nat
                        rw [hhi_nat']; split <;> omega
                      calc 2 ^ 60 = 2 ^ (60 - drop) * 2 ^ drop := hpow
                        _ ≤ hi.toNat * 2 ^ drop := Nat.mul_le_mul_right _ hhi_ge
                  have h261_val : (1#64 <<< 61).toNat = 2 ^ 61 := by decide
                  have hshr_val : ((1#64 <<< 61) >>> 1).toNat = 2 ^ 60 := by decide
                  have hbeq : ((hi <<< drop) == (1#64 <<< 61)) = decide ((hi <<< drop).toNat = 2 ^ 61) := by
                    apply Bool.eq_iff_iff.mpr; simp [BitVec.toNat_eq]
                  change ufp64ToDouble
                    ⟨if (normalize60Exact x).1 then
                       -(if (hi <<< drop) == (1#64 <<< 61) then (hi <<< drop) >>> 1 else hi <<< drop)
                     else
                       (if (hi <<< drop) == (1#64 <<< 61) then (hi <<< drop) >>> 1 else hi <<< drop),
                     .finite (if (hi <<< drop) == (1#64 <<< 61) then newE + 1 else newE)⟩ = _
                  rw [hbeq]
                  by_cases hc : (hi <<< drop).toNat = 2 ^ 61
                  · simp only [hc, decide_true, ite_true]
                    have heq_r : hi <<< drop = 1#64 <<< 61 := BitVec.eq_of_toNat_eq (by rw [hc, h261_val])
                    rw [heq_r]
                    have hsm := signed_mk_valid (mag := (1#64 <<< 61) >>> 1) (neg := (normalize60Exact x).1)
                      (e := newE + 1) (by rw [hshr_val]; exact Nat.le_refl _)
                      (by rw [hshr_val]; exact Nat.pow_le_pow_right (by decide) (by decide))
                      (by rw [hshr_val])
                      (by omega) (by omega) (by intro h; omega)
                      (fun _ => by rw [hshr_val]; exact Nat.pow_dvd_pow 2 (by omega))
                    have hhi_eq_pow : hi.toNat = 2 ^ (61 - drop) := by
                      rw [hshl_nat] at hc
                      have hpow : 2 ^ 61 = 2 ^ (61 - drop) * 2 ^ drop := by
                        rw [← Nat.pow_add, show (61 - drop) + drop = 61 by omega]
                      exact Nat.eq_of_mul_eq_mul_right (Nat.two_pow_pos drop) (hc.trans hpow)
                    by_cases h1023 : newE = -1023
                    · -- Carry from e = -1023, |m| = 2^61 into min normal 2^-1022!
                      have hdec := ufp64ToDouble_normal_lt61 hsm.1 rfl (by omega)
                        (by rw [hsm.2.2, hshr_val]; exact Nat.pow_lt_pow_right (by decide) (by decide))
                      have hdiv : (2 ^ 60) / 256 = 2 ^ 52 := by
                        rw [show (256 : Nat) = 2 ^ 8 by decide, show (60 : Nat) = 52 + 8 by decide,
                            Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos 8)]
                      rw [hsm.2.1, hsm.2.2, hshr_val, hdiv, Nat.sub_self] at hdec
                      have hd9 : drop = 9 := by dsimp [drop]; omega
                      have hhi52 : hi.toNat = 2 ^ 52 := by rw [hhi_eq_pow, hd9]
                      rw [hhi52] at hne_hi
                      have hrb := roundBits_ne_normal Format.binary64_wf (q := qTarget)
                        (be := 1) (m := 0) (by decide) (by decide) (by decide)
                        (by
                          rw [show ((1 : Nat) : Int) - Format.binary64.bias - Format.binary64.fracBits =
                                Format.binary64.emin - Format.binary64.fracBits by decide, Nat.add_zero]
                          exact hne_hi)
                        (by intro _ h2; omega)
                      rw [hqt_sign] at hrb; rw [hrb]
                      apply decode_injective (f := Format.binary64)
                      rw [show (newE + 1 + 1023).toNat = 1 by omega] at hdec
                      have hv_out : (Value.finite (normalize60Exact x).1 1 0 : Value Format.binary64).Valid :=
                        ⟨by decide, by decide⟩
                      exact hdec.trans (decode_encode hv_out).symm
                    · -- Subnormal carry with newE ≤ -1024 -> exact subnormal hi < 2^52!
                      have hhi_lt52 : hi.toNat < 2 ^ 52 := by
                        rw [hhi_eq_pow]; exact Nat.pow_lt_pow_right (by decide) (by omega)
                      have hdec := ufp64ToDouble_subnormal_lt hsm.1 rfl (by omega) (by rw [hsm.2.2, hshr_val]; intro h; omega)
                      have hdiv_eq : ((1#64 <<< 61) >>> 1).toNat / 2 ^ (-1014 - (newE + 1)).toNat = hi.toNat := by
                        rw [hshr_val, hhi_eq_pow,
                            show (-1014 - (newE + 1)).toNat = drop - 1 by omega,
                            show (60 : Nat) = (61 - drop) + (drop - 1) by omega,
                            Nat.pow_add, Nat.mul_div_cancel _ (Nat.two_pow_pos _)]
                      rw [hsm.2.1, hsm.2.2, hdiv_eq] at hdec
                      have hrb := roundBits_ne_subnormal Format.binary64_wf hhi_pos hhi_lt52 hne_hi
                      rw [hqt_sign] at hrb; rw [hrb]
                      apply decode_injective (f := Format.binary64)
                      have hv_out : (Value.finite (normalize60Exact x).1 0 hi.toNat : Value Format.binary64).Valid :=
                        ⟨by decide, hhi_lt52⟩
                      exact hdec.trans (decode_encode hv_out).symm
                  · simp only [hc, decide_false, Bool.false_eq_true, ite_false]
                    have hdvd_drop : 2 ^ drop ∣ (hi <<< drop).toNat := by
                      rw [hshl_nat]; exact ⟨hi.toNat, Nat.mul_comm _ _⟩
                    have hsm := signed_mk_valid (mag := hi <<< drop) (neg := (normalize60Exact x).1)
                      (e := newE) hshl_lo (by rw [hshl_nat]; exact hprod_le) (by rw [hshl_nat]; exact hprod_mod)
                      (by omega) (by omega) (by intro h; omega) (fun _ => hdvd_drop)
                    have hhi_lt52 : hi.toNat < 2 ^ 52 := by
                      have hlt61 : hi.toNat * 2 ^ drop < 2 ^ 61 := by
                        rw [← hshl_nat]; rw [hshl_nat] at hc; omega
                      have hpow : 2 ^ 61 = 2 ^ (61 - drop) * 2 ^ drop := by
                        rw [← Nat.pow_add, show (61 - drop) + drop = 61 by omega]
                      rw [hpow] at hlt61
                      have hlt_d := (Nat.mul_lt_mul_right (Nat.two_pow_pos drop)).mp hlt61
                      have hle_d : 2 ^ (61 - drop) ≤ 2 ^ 52 := Nat.pow_le_pow_right (by decide) (by omega)
                      omega
                    have hdec := ufp64ToDouble_subnormal_lt hsm.1 rfl (by omega) (by rw [hsm.2.2]; intro h; omega)
                    have hdiv_eq : (hi <<< drop).toNat / 2 ^ (-1014 - newE).toNat = hi.toNat := by
                      rw [hshl_nat, Nat.mul_div_cancel _ (Nat.two_pow_pos drop)]
                    rw [hsm.2.1, hsm.2.2, hdiv_eq] at hdec
                    have hrb := roundBits_ne_subnormal Format.binary64_wf hhi_pos hhi_lt52 hne_hi
                    rw [hqt_sign] at hrb; rw [hrb]
                    apply decode_injective (f := Format.binary64)
                    have hv_out : (Value.finite (normalize60Exact x).1 0 hi.toNat : Value Format.binary64).Valid :=
                      ⟨by decide, hhi_lt52⟩
                    exact hdec.trans (decode_encode hv_out).symm

end Ufp64Proofs.Round
