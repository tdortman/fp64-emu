import Std.Tactic.BVDecide

/-!
# PTX and bitwise primitive semantics for `ufp64.cuh`

Models the exact clamping shifts, funnel shifts, `bfind.shiftamt.s32`, `__clzll`,
and FP32 exponent bit-tricks used by `include/fp64_emu/ufp64.cuh`, and proves
their integer specifications without `sorry` or custom axioms.
-/

namespace Ufp64Proofs.Ptx

/-! ## Word packing / unpacking -/

def makeI64 (lo hi : BitVec 32) : BitVec 64 := hi ++ lo
def hi32 (m : BitVec 64) : BitVec 32 := m.extractLsb' 32 32
def lo32 (m : BitVec 64) : BitVec 32 := m.extractLsb' 0 32

@[simp] theorem makeI64_lo32 (lo hi : BitVec 32) : lo32 (makeI64 lo hi) = lo := by
  unfold lo32 makeI64; bv_decide
@[simp] theorem makeI64_hi32 (lo hi : BitVec 32) : hi32 (makeI64 lo hi) = hi := by
  unfold hi32 makeI64; bv_decide
@[simp] theorem makeI64_split (m : BitVec 64) : makeI64 (lo32 m) (hi32 m) = m := by
  unfold makeI64 lo32 hi32; bv_decide

theorem append32_eq_add (lo hi : BitVec 32) :
    (hi ++ lo) = (hi.setWidth 64 <<< 32) + lo.setWidth 64 := by
  bv_decide

theorem makeI64_toNat (lo hi : BitVec 32) :
    (makeI64 lo hi).toNat = hi.toNat * 2 ^ 32 + lo.toNat := by
  unfold makeI64
  rw [append32_eq_add]
  simp only [BitVec.toNat_add, BitVec.toNat_shiftLeft, BitVec.toNat_setWidth, Nat.shiftLeft_eq]
  have hhi := hi.isLt
  have hlo := lo.isLt
  omega

theorem makeI64_toInt (lo hi : BitVec 32) :
    (makeI64 lo hi).toInt = hi.toInt * 2 ^ 32 + lo.toNat := by
  simp only [BitVec.toInt_eq_toNat_cond, makeI64_toNat]
  have hlo : lo.toNat < 2 ^ 32 := lo.isLt
  have hhi : hi.toNat < 2 ^ 32 := hi.isLt
  split <;> split <;> omega

theorem hi32_toInt (m : BitVec 64) :
    (hi32 m).toInt = m.toInt / 2 ^ 32 := by
  have hm := makeI64_toInt (lo32 m) (hi32 m)
  rw [makeI64_split] at hm
  have hlo : (lo32 m).toNat < 2 ^ 32 := (lo32 m).isLt
  omega

theorem lo32_toNat (m : BitVec 64) :
    (lo32 m).toNat = (m.toInt % 2 ^ 32).toNat := by
  have hm := makeI64_toInt (lo32 m) (hi32 m)
  rw [makeI64_split] at hm
  have hlo : (lo32 m).toNat < 2 ^ 32 := (lo32 m).isLt
  omega

theorem hi32_toNat (m : BitVec 64) :
    (hi32 m).toNat = m.toNat / 2 ^ 32 := by
  have hm := makeI64_toNat (lo32 m) (hi32 m)
  rw [makeI64_split] at hm
  have hlo : (lo32 m).toNat < 2 ^ 32 := (lo32 m).isLt
  omega

theorem lo32_toNat_mod (m : BitVec 64) :
    (lo32 m).toNat = m.toNat % 2 ^ 32 := by
  have hm := makeI64_toNat (lo32 m) (hi32 m)
  rw [makeI64_split] at hm
  have hlo : (lo32 m).toNat < 2 ^ 32 := (lo32 m).isLt
  omega

theorem bv64_toInt_bounds (m : BitVec 64) :
    -(2 ^ 63 : Int) ≤ m.toInt ∧ m.toInt < (2 ^ 63 : Int) := by
  have := m.isLt
  simp [BitVec.toInt_eq_toNat_cond]
  split <;> omega

theorem bv32_toInt_bounds (m : BitVec 32) :
    -(2 ^ 31 : Int) ≤ m.toInt ∧ m.toInt < (2 ^ 31 : Int) := by
  have := m.isLt
  simp [BitVec.toInt_eq_toNat_cond]
  split <;> omega

private theorem int_ediv_eq_of_bounds {a b q : Int} (hb : 0 < b)
    (hlo : b * q ≤ a) (hhi : a < b * (q + 1)) : a / b = q := by
  have h1 := Int.mul_ediv_add_emod a b
  have h2 := Int.emod_nonneg a (Int.ne_of_gt hb)
  have h3 := Int.emod_lt_of_pos a hb
  have hlt1 : b * (a / b) < b * (q + 1) := by omega
  have hlt2 : b * q < b * (a / b + 1) := by
    have : b * (a / b + 1) = b * (a / b) + b := by rw [Int.mul_add, Int.mul_one]
    omega
  have hle1 : a / b < q + 1 := Int.lt_of_mul_lt_mul_left hlt1 (Int.le_of_lt hb)
  have hle2 : q < a / b + 1 := Int.lt_of_mul_lt_mul_left hlt2 (Int.le_of_lt hb)
  omega

/-! ## PTX clamping shifts -/

def ptxShrS64 (m : BitVec 64) (n : Nat) : BitVec 64 := m.sshiftRight (min n 63)
def ptxShrS32 (m : BitVec 32) (n : Nat) : BitVec 32 := m.sshiftRight (min n 31)
def ptxShrU32 (m : BitVec 32) (n : Nat) : BitVec 32 := if n ≥ 32 then 0#32 else m >>> n
def ptxShlB64 (m : BitVec 64) (n : Nat) : BitVec 64 := if n ≥ 64 then 0#64 else m <<< n

def ptxFunnelShl (lo hi : BitVec 32) (n : Nat) : BitVec 32 :=
  ((hi ++ lo) <<< (min n 32)).extractLsb' 32 32

def ptxFunnelShr (lo hi : BitVec 32) (n : Nat) : BitVec 32 :=
  ((hi ++ lo) >>> (min n 32)).extractLsb' 0 32

theorem ptxShrS64_toInt_lt (m : BitVec 64) {n : Nat} (hn : n < 64) :
    (ptxShrS64 m n).toInt = m.toInt / (2 ^ n : Int) := by
  unfold ptxShrS64
  rw [Nat.min_eq_left (by omega), BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow]
  rw [Int.natCast_pow]; rfl

theorem ptxShrS64_ge (m : BitVec 64) {n : Nat} (hn : n ≥ 64) :
    ptxShrS64 m n = if m.toInt < 0 then -1#64 else 0#64 := by
  unfold ptxShrS64
  rw [Nat.min_eq_right (by omega)]
  have h1 : (m.sshiftRight 63).toInt = m.toInt / (2 ^ 63 : Int) := by
    rw [BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow, Int.natCast_pow]; rfl
  have ⟨hm_lo, hm_hi⟩ := bv64_toInt_bounds m
  by_cases hneg : m.toInt < 0
  · simp only [hneg, ↓reduceIte]
    apply BitVec.eq_of_toInt_eq
    rw [h1]
    change m.toInt / (2 ^ 63 : Int) = -1
    omega
  · simp only [hneg, ↓reduceIte]
    apply BitVec.eq_of_toInt_eq
    rw [h1]
    change m.toInt / (2 ^ 63 : Int) = 0
    omega

theorem ptxShrS64_toInt (m : BitVec 64) (n : Nat) :
    (ptxShrS64 m n).toInt = m.toInt / (2 ^ n : Int) := by
  by_cases hn : n < 64
  · exact ptxShrS64_toInt_lt m hn
  · rw [ptxShrS64_ge m (by omega)]
    have ⟨hm_lo, hm_hi⟩ := bv64_toInt_bounds m
    have hpow : (2 ^ 64 : Int) ≤ (2 ^ n : Int) := by
      have h := Nat.pow_le_pow_right (by decide : 0 < 2) (show 64 ≤ n by omega)
      have h' := Int.ofNat_le.mpr h
      simpa [Int.natCast_pow] using h'
    by_cases hneg : m.toInt < 0
    · simp only [hneg, ↓reduceIte]
      have hm1 : (-1#64).toInt = -1 := by decide
      rw [hm1]
      exact (int_ediv_eq_of_bounds (q := -1) (by omega) (by grind) (by grind)).symm
    · simp only [hneg, ↓reduceIte]
      have h0 : (0#64).toInt = 0 := by decide
      rw [h0]
      exact (int_ediv_eq_of_bounds (q := 0) (by omega) (by grind) (by grind)).symm

theorem ptxShrS64_rem_bounds (m : BitVec 64) (n : Nat) :
    0 ≤ m.toInt - (ptxShrS64 m n).toInt * (2 ^ n : Int) ∧
    m.toInt - (ptxShrS64 m n).toInt * (2 ^ n : Int) < (2 ^ n : Int) := by
  rw [ptxShrS64_toInt]
  have hpos : (0 : Int) < 2 ^ n := by
    have := Int.ofNat_lt.mpr (Nat.two_pow_pos n)
    simpa [Int.natCast_pow] using this
  have h1 := Int.mul_ediv_add_emod m.toInt (2 ^ n)
  have h2 := Int.emod_nonneg m.toInt (Int.ne_of_gt hpos)
  have h3 := Int.emod_lt_of_pos m.toInt hpos
  have hcomm : m.toInt / (2 ^ n : Int) * (2 ^ n : Int) = (2 ^ n : Int) * (m.toInt / (2 ^ n : Int)) :=
    Int.mul_comm _ _
  omega

theorem ptxShrS32_toInt (m : BitVec 32) (n : Nat) :
    (ptxShrS32 m n).toInt = m.toInt / (2 ^ n : Int) := by
  by_cases hn : n < 32
  · unfold ptxShrS32
    rw [Nat.min_eq_left (by omega), BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow, Int.natCast_pow]
    rfl
  · unfold ptxShrS32
    rw [Nat.min_eq_right (by omega), BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow]
    have ⟨hm_lo, hm_hi⟩ := bv32_toInt_bounds m
    have hpow : (2 ^ 32 : Int) ≤ (2 ^ n : Int) := by
      have h := Nat.pow_le_pow_right (by decide : 0 < 2) (show 32 ≤ n by omega)
      have h' := Int.ofNat_le.mpr h
      simpa [Int.natCast_pow] using h'
    change m.toInt / ((2 ^ 31 : Nat) : Int) = m.toInt / (2 ^ n : Int)
    have hcast : ((2 ^ 31 : Nat) : Int) = (2 ^ 31 : Int) := by decide
    rw [hcast]
    by_cases hneg : m.toInt < 0
    · rw [int_ediv_eq_of_bounds (q := -1) (by omega) (by grind) (by grind),
          int_ediv_eq_of_bounds (q := -1) (by omega) (by grind) (by grind)]
    · rw [int_ediv_eq_of_bounds (q := 0) (by omega) (by grind) (by grind),
          int_ediv_eq_of_bounds (q := 0) (by omega) (by grind) (by grind)]

theorem ptxShrU32_toNat (m : BitVec 32) (n : Nat) :
    (ptxShrU32 m n).toNat = m.toNat / 2 ^ n := by
  unfold ptxShrU32
  split
  · rename_i hge
    have hm : m.toNat < 2 ^ 32 := m.isLt
    have hpow : 2 ^ 32 ≤ 2 ^ n := Nat.pow_le_pow_right (by omega) hge
    have : m.toNat / 2 ^ n = 0 := Nat.div_eq_of_lt (by omega)
    simpa using this.symm
  · simp [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]

theorem ptxShlB64_toNat (m : BitVec 64) (n : Nat) :
    (ptxShlB64 m n).toNat = (m.toNat * 2 ^ n) % 2 ^ 64 := by
  unfold ptxShlB64
  split
  · rename_i hge
    rcases Nat.pow_dvd_pow 2 hge with ⟨k, hk⟩
    have hmod : (m.toNat * 2 ^ n) % 2 ^ 64 = 0 := by
      rw [hk, show m.toNat * (2 ^ 64 * k) = 2 ^ 64 * (m.toNat * k) by rw [Nat.mul_left_comm]]
      simp
    simpa using hmod.symm
  · simp [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]

theorem ptxShlB64_toInt_of_range (m : BitVec 64) (n : Nat)
    (hlo : -(2 ^ 63 : Int) ≤ m.toInt * (2 ^ n : Int))
    (hhi : m.toInt * (2 ^ n : Int) < (2 ^ 63 : Int)) :
    (ptxShlB64 m n).toInt = m.toInt * (2 ^ n : Int) := by
  have hsh := ptxShlB64_toNat m n
  have hmb := BitVec.toInt_eq_toNat_cond m
  have hrb := BitVec.toInt_eq_toNat_cond (ptxShlB64 m n)
  have hm_lt := m.isLt
  let p : Nat := 2 ^ n
  have hp_cast : (p : Int) = (2 ^ n : Int) := by simp [p, Int.natCast_pow]
  have hp_pos : 0 < p := Nat.two_pow_pos n
  rw [← hp_cast] at hlo hhi ⊢
  by_cases hneg : 2 * m.toNat < 2 ^ 64
  · have hm_i : m.toInt = m.toNat := by split at hmb <;> omega
    have hmul_lt : m.toNat * p < 2 ^ 63 := by
      have : ((m.toNat * p : Nat) : Int) < ((2 ^ 63 : Nat) : Int) := by
        rw [Int.natCast_mul]; simpa [hm_i] using hhi
      exact Int.ofNat_lt.mp this
    have hmod : (m.toNat * p) % 2 ^ 64 = m.toNat * p := Nat.mod_eq_of_lt (by omega)
    have hres_nat : (ptxShlB64 m n).toNat = m.toNat * p := by simpa [p, hmod] using hsh
    have hres_i : (ptxShlB64 m n).toInt = (m.toNat * p : Nat) := by
      rw [hres_nat] at hrb; split at hrb <;> omega
    rw [hres_i, hm_i, Int.natCast_mul]
  · have hm_i : m.toInt = (m.toNat : Int) - 2 ^ 64 := by split at hmb <;> omega
    have hprod_i : m.toInt * (p : Int) = (m.toNat * p : Nat) - (2 ^ 64 : Int) * (p : Int) := by
      rw [hm_i, Int.sub_mul, Int.natCast_mul]
    have hlt_neg : m.toInt * (p : Int) < 0 :=
      Int.mul_neg_of_neg_of_pos (by omega) (Int.ofNat_lt.mpr hp_pos)
    have h1 : ((m.toNat * p : Nat) : Int) =
        (m.toInt * (p : Int) + 2 ^ 64) + (2 ^ 64 : Int) * ((p : Int) - 1) := by
      rw [hprod_i, Int.mul_sub, Int.mul_one]; omega
    have hnn : 0 ≤ m.toInt * (p : Int) + 2 ^ 64 := by omega
    have hlt : m.toInt * (p : Int) + 2 ^ 64 < 2 ^ 64 := by omega
    have hmod_i : ((m.toNat * p : Nat) : Int) % (2 ^ 64 : Int) = m.toInt * (p : Int) + 2 ^ 64 := by
      rw [h1, Int.add_mul_emod_self_left]
      exact Int.emod_eq_of_lt hnn hlt
    have hres_nat : ((ptxShlB64 m n).toNat : Int) = m.toInt * (p : Int) + 2 ^ 64 := by
      have : ((ptxShlB64 m n).toNat : Int) = ((m.toNat * p : Nat) : Int) % (2 ^ 64 : Int) := by
        rw [hsh]; simp [p]
      rw [this, hmod_i]
    split at hrb <;> omega

theorem ptxFunnelShl_toNat (lo hi : BitVec 32) (n : Nat) (hn : n ≤ 32) :
    (ptxFunnelShl lo hi n).toNat = ((hi.toNat * 2 ^ 32 + lo.toNat) * 2 ^ n / 2 ^ 32) % 2 ^ 32 := by
  unfold ptxFunnelShl
  rw [Nat.min_eq_left hn]
  have happ : (hi ++ lo).toNat = hi.toNat * 2 ^ 32 + lo.toNat := makeI64_toNat lo hi
  simp only [BitVec.extractLsb'_toNat, BitVec.toNat_shiftLeft, Nat.shiftRight_eq_div_pow,
             Nat.shiftLeft_eq, happ]
  omega

theorem ptxFunnelShr_toNat (lo hi : BitVec 32) (n : Nat) (hn : n ≤ 32) :
    (ptxFunnelShr lo hi n).toNat = ((hi.toNat * 2 ^ 32 + lo.toNat) / 2 ^ n) % 2 ^ 32 := by
  unfold ptxFunnelShr
  rw [Nat.min_eq_left hn]
  have happ : (hi ++ lo).toNat = hi.toNat * 2 ^ 32 + lo.toNat := makeI64_toNat lo hi
  simp only [BitVec.extractLsb'_toNat, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow,
             Nat.pow_zero, Nat.div_one, happ]

/-- Signed 96-bit left shift extracted via two `shf.l.clamp.b32` calls. -/
theorem funnelShl_pair_toNat (frac lo hi : BitVec 32) (s : Nat) (hs : s ≤ 32) :
    (makeI64 (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s)).toNat =
    (((hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat) * 2 ^ s) / 2 ^ 32) % 2 ^ 64 := by
  rw [makeI64_toNat, ptxFunnelShl_toNat frac lo s hs, ptxFunnelShl_toNat lo hi s hs]
  let p := 2 ^ s
  have hp_pos : 0 < p := Nat.two_pow_pos s
  change ((hi.toNat * 2 ^ 32 + lo.toNat) * p / 2 ^ 32) % 2 ^ 32 * 2 ^ 32 +
      ((lo.toNat * 2 ^ 32 + frac.toNat) * p / 2 ^ 32) % 2 ^ 32 =
    ((hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat) * p / 2 ^ 32) % 2 ^ 64
  have h1 : (hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat) * p / 2 ^ 32 =
      (hi.toNat * p) * 2 ^ 32 + lo.toNat * p + (frac.toNat * p) / 2 ^ 32 := by
    have hmul : (hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat) * p =
        2 ^ 32 * ((hi.toNat * p) * 2 ^ 32 + lo.toNat * p) + frac.toNat * p := by grind
    rw [hmul, Nat.mul_add_div (Nat.two_pow_pos 32)]
  have h2 : (lo.toNat * 2 ^ 32 + frac.toNat) * p / 2 ^ 32 =
      lo.toNat * p + (frac.toNat * p) / 2 ^ 32 := by
    have hmul : (lo.toNat * 2 ^ 32 + frac.toNat) * p =
        2 ^ 32 * (lo.toNat * p) + frac.toNat * p := by grind
    rw [hmul, Nat.mul_add_div (Nat.two_pow_pos 32)]
  have h3 : (hi.toNat * 2 ^ 32 + lo.toNat) * p / 2 ^ 32 =
      hi.toNat * p + (lo.toNat * p) / 2 ^ 32 := by
    have hmul : (hi.toNat * 2 ^ 32 + lo.toNat) * p =
        2 ^ 32 * (hi.toNat * p) + lo.toNat * p := by grind
    rw [hmul, Nat.mul_add_div (Nat.two_pow_pos 32)]
  rw [h1, h2, h3]
  have hfrac_div : (frac.toNat * p) / 2 ^ 32 < p :=
    Nat.div_lt_of_lt_mul (by
      have : frac.toNat * p < 2 ^ 32 * p := Nat.mul_lt_mul_of_pos_right frac.isLt hp_pos
      grind)
  have hlo_mod : (lo.toNat * p) % 2 ^ 32 + (frac.toNat * p) / 2 ^ 32 < 2 ^ 32 := by
    have hmul_lt : (lo.toNat * p) % 2 ^ 32 + p ≤ 2 ^ 32 := by
      have hdvd : p ∣ (lo.toNat * p) % 2 ^ 32 := by
        have hp1 : p ∣ 2 ^ 32 := Nat.pow_dvd_pow 2 hs
        have hp2 : p ∣ lo.toNat * p := Nat.dvd_mul_left p lo.toNat
        have hp3 := Nat.dvd_sub hp2 (Nat.dvd_trans hp1 (Nat.dvd_mul_right _ ((lo.toNat * p) / 2 ^ 32)))
        have hdm := Nat.div_add_mod (lo.toNat * p) (2 ^ 32)
        have hp4 : lo.toNat * p - 2 ^ 32 * (lo.toNat * p / 2 ^ 32) = (lo.toNat * p) % 2 ^ 32 := by
          omega
        rwa [hp4] at hp3
      rcases hdvd with ⟨k, hk⟩
      rcases Nat.pow_dvd_pow 2 hs with ⟨m, hm⟩
      have hrm : (lo.toNat * p) % 2 ^ 32 < 2 ^ 32 := Nat.mod_lt _ (Nat.two_pow_pos 32)
      rw [hk, hm] at hrm ⊢
      have hkm : k < m := Nat.lt_of_mul_lt_mul_left (show p * k < p * m by grind)
      calc p * k + p = p * (k + 1) := by grind
        _ ≤ p * m := Nat.mul_le_mul_left p (by omega)
    omega
  let A := hi.toNat * p
  let B := lo.toNat * p
  let C := (frac.toNat * p) / 2 ^ 32
  have hB := Nat.div_add_mod B (2 ^ 32)
  have h_lo_side : (B + C) % 2 ^ 32 = B % 2 ^ 32 + C := by
    have : B + C = 2 ^ 32 * (B / 2 ^ 32) + (B % 2 ^ 32 + C) := by omega
    rw [this, Nat.mul_add_mod, Nat.mod_eq_of_lt hlo_mod]
  change (A + B / 2 ^ 32) % 2 ^ 32 * 2 ^ 32 + (B + C) % 2 ^ 32 =
    (A * 2 ^ 32 + B + C) % 2 ^ 64
  rw [h_lo_side]
  have h_tot : A * 2 ^ 32 + B + C = 2 ^ 32 * (A + B / 2 ^ 32) + (B % 2 ^ 32 + C) := by grind
  rw [h_tot]
  let X := A + B / 2 ^ 32
  let Y := B % 2 ^ 32 + C
  have hY_lt : Y < 2 ^ 32 := hlo_mod
  have hX := Nat.div_add_mod X (2 ^ 32)
  have hX_lt : X % 2 ^ 32 < 2 ^ 32 := Nat.mod_lt _ (Nat.two_pow_pos 32)
  have hXY_lt : (X % 2 ^ 32) * 2 ^ 32 + Y < 2 ^ 64 := by
    have : (X % 2 ^ 32) * 2 ^ 32 + Y ≤ (2 ^ 32 - 1) * 2 ^ 32 + (2 ^ 32 - 1) := by lia
    lia
  have hrew : 2 ^ 32 * X + Y = 2 ^ 64 * (X / 2 ^ 32) + ((X % 2 ^ 32) * 2 ^ 32 + Y) := by
    have : 2 ^ 64 = 2 ^ 32 * 2 ^ 32 := by decide
    grind
  change (X % 2 ^ 32) * 2 ^ 32 + Y = (2 ^ 32 * X + Y) % 2 ^ 64
  rw [hrew, Nat.mul_add_mod, Nat.mod_eq_of_lt hXY_lt]

private theorem bv64_toInt_eq_of_toNat_emod (x : BitVec 64) (q : Int)
    (hlo : -(2 ^ 63 : Int) ≤ q) (hhi : q < (2 ^ 63 : Int))
    (hnat : x.toNat = (q % 2 ^ 64).toNat) : x.toInt = q := by
  have hrb := BitVec.toInt_eq_toNat_cond x
  have hrl := x.isLt
  split at hrb <;> omega

/-- Signed version of `funnelShl_pair_toNat`. -/
theorem funnelShl_pair_toInt (frac lo hi : BitVec 32) (s : Nat) (hs : s ≤ 32)
    (hlo : -(2 ^ 95 : Int) ≤ ((makeI64 lo hi).toInt * 2 ^ 32 + frac.toNat) * 2 ^ s)
    (hhi : ((makeI64 lo hi).toInt * 2 ^ 32 + frac.toNat) * 2 ^ s < (2 ^ 95 : Int)) :
    (makeI64 (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s)).toInt =
    (((makeI64 lo hi).toInt * 2 ^ 32 + frac.toNat) * 2 ^ s) / 2 ^ 32 := by
  have hnat := funnelShl_pair_toNat frac lo hi s hs
  let p : Nat := 2 ^ s
  have hp_cast : (p : Int) = (2 ^ s : Int) := by simp [p, Int.natCast_pow]
  rw [← hp_cast] at hlo hhi ⊢
  let num : Int := ((makeI64 lo hi).toInt * 2 ^ 32 + frac.toNat) * (p : Int)
  let q : Int := num / 2 ^ 32
  have hq_lo : -(2 ^ 63 : Int) ≤ q := by
    dsimp [q]
    have hdiv := Int.mul_ediv_add_emod num (2 ^ 32)
    have hmod := Int.emod_lt_of_pos num (by decide : (0 : Int) < 2 ^ 32)
    have hlo' : -(2 ^ 95 : Int) ≤ num := hlo
    lia
  have hq_hi : q < (2 ^ 63 : Int) := by
    dsimp [q]
    have hdiv := Int.mul_ediv_add_emod num (2 ^ 32)
    have hmod := Int.emod_nonneg num (by decide : (2 ^ 32 : Int) ≠ 0)
    have hhi' : num < (2 ^ 95 : Int) := hhi
    lia
  have hm_int := makeI64_toInt lo hi
  have hhi_i := BitVec.toInt_eq_toNat_cond hi
  let N : Nat := (hi.toNat * 2 ^ 64 + lo.toNat * 2 ^ 32 + frac.toNat) * p
  have hq_nat : (makeI64 (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s)).toNat =
      (q % 2 ^ 64).toNat := by
    have hnat' : (makeI64 (ptxFunnelShl frac lo s) (ptxFunnelShl lo hi s)).toNat =
        (N / 2 ^ 32) % 2 ^ 64 := hnat
    rw [hnat']
    by_cases hneg : 2 * hi.toNat < 2 ^ 32
    · have hhi_nn : hi.toInt = hi.toNat := by split at hhi_i <;> omega
      have hx : num = (N : Int) := by
        dsimp [num, N]; rw [hm_int, hhi_nn]
        exact congrArg (· * (p : Int)) (by lia)
      have hq_eq : q = ((N / 2 ^ 32 : Nat) : Int) := by
        dsimp [q]; rw [hx]
      rw [hq_eq]
      have hc : (2 ^ 64 : Int) = ((2 ^ 64 : Nat) : Int) := by decide
      rw [hc, ← Int.natCast_emod, Int.toNat_natCast]
    · have hhi_n : hi.toInt = (hi.toNat : Int) - 2 ^ 32 := by split at hhi_i <;> omega
      have hx : num = (N : Int) - (2 ^ 96 : Int) * (p : Int) := by
        dsimp [num, N]; rw [hm_int, hhi_n]
        rw [← Int.sub_mul]
        congr 1; lia
      have hdiv_eq : q = ((N / 2 ^ 32 : Nat) : Int) - (2 ^ 64 : Int) * (p : Int) := by
        dsimp [q]; rw [hx]
        have hrew : (N : Int) - (2 ^ 96 : Int) * (p : Int) =
            (N : Int) + (2 ^ 32 : Int) * (-((2 ^ 64 : Int) * (p : Int))) := by
          have : (2 ^ 96 : Int) = (2 ^ 32 : Int) * (2 ^ 64 : Int) := by decide
          rw [this, Int.mul_assoc, Int.mul_neg, ← Int.sub_eq_add_neg]
        have hc32 : (2 ^ 32 : Int) = ((2 ^ 32 : Nat) : Int) := by decide
        have hdiv := Int.add_mul_ediv_left (N : Int) (b := (2 ^ 32 : Int))
          (-((2 ^ 64 : Int) * (p : Int))) (by decide)
        calc ((N : Int) - (2 ^ 96 : Int) * (p : Int)) / (2 ^ 32 : Int)
            = ((N : Int) + (2 ^ 32 : Int) * (-((2 ^ 64 : Int) * (p : Int)))) / (2 ^ 32 : Int) := by
              rw [hrew]
          _ = (N : Int) / (2 ^ 32 : Int) + -((2 ^ 64 : Int) * (p : Int)) := hdiv
          _ = ((N / 2 ^ 32 : Nat) : Int) - (2 ^ 64 : Int) * (p : Int) := by
              rw [hc32, ← Int.natCast_ediv, ← Int.sub_eq_add_neg]
      rw [hdiv_eq]
      let n := N / 2 ^ 32
      have hmul_sub : (n : Int) - (2 ^ 64 : Int) * (p : Int) =
          (n : Int) + (2 ^ 64 : Int) * (-(p : Int)) := by
        rw [Int.mul_neg, ← Int.sub_eq_add_neg]
      have heq_mod : ((n : Int) - (2 ^ 64 : Int) * (p : Int)) % (2 ^ 64 : Int) =
          ((n % 2 ^ 64 : Nat) : Int) := by
        rw [hmul_sub, Int.add_mul_emod_self_left]
        have hc : (2 ^ 64 : Int) = ((2 ^ 64 : Nat) : Int) := by decide
        rw [hc, ← Int.natCast_emod]
      change (n % 2 ^ 64) = (((n : Int) - (2 ^ 64 : Int) * (p : Int)) % (2 ^ 64 : Int)).toNat
      rw [heq_mod, Int.toNat_natCast]
  exact bv64_toInt_eq_of_toNat_emod _ q hq_lo hq_hi hq_nat

/-! ## `bfind.shiftamt.s32` and `__clzll` -/

/-- Exact model of PTX `bfind.shiftamt.s32`:
returns `0xFFFFFFFF` if `x = 0` or `x = -1`, otherwise the count `k ∈ [1, 31]`
of leading copies of bit 31 in `x`. -/
def ptxBfindShiftAmtS32 (x : BitVec 32) : BitVec 32 :=
  if x == 0#32 || x == -1#32 then 0xFFFFFFFF#32
  else BitVec.ofNat 32 (31 - Nat.log2 (if x.msb then ~~~x else x).toNat)

/-- Exact model of `__clzll` on a 64-bit unsigned integer. -/
def clz64 (x : BitVec 64) : Nat :=
  if x = 0#64 then 64 else 63 - Nat.log2 x.toNat

theorem ptxBfindShiftAmtS32_spec (x : BitVec 32) (h0 : x ≠ 0#32) (hm1 : x ≠ -1#32) :
    let k := (ptxBfindShiftAmtS32 x).toNat
    1 ≤ k ∧ k ≤ 31 ∧
    (x.toInt > 0 → (2 ^ (31 - k) : Int) ≤ x.toInt ∧ x.toInt < (2 ^ (32 - k) : Int)) ∧
    (x.toInt < 0 → -((2 ^ (32 - k) : Int)) ≤ x.toInt ∧ x.toInt < -((2 ^ (31 - k) : Int))) := by
  have hb : (x == 0#32 || x == -1#32) = false := by
    cases h1 : (x == 0#32) <;> cases h2 : (x == -1#32) <;> simp_all
  intro k
  let y : BitVec 32 := if x.msb then ~~~x else x
  have hk_def : k = 31 - Nat.log2 y.toNat := by
    simp only [k, ptxBfindShiftAmtS32, hb, Bool.false_eq_true, ↓reduceIte, y, BitVec.toNat_ofNat]
    omega
  rw [hk_def]
  have hxb := BitVec.toInt_eq_toNat_cond x
  have hxl := x.isLt
  have hmsb_i := BitVec.msb_eq_toInt (x := x)
  by_cases hneg : x.toInt < 0
  · have hmt : x.msb = true := by simp [hmsb_i, hneg]
    have hyx : y = ~~~x := by simp [y, hmt]
    have hnot : (~~~x).toNat = 2 ^ 32 - 1 - x.toNat := BitVec.toNat_not
    have hynz : y.toNat ≠ 0 := by
      rw [hyx, hnot]; intro h
      apply hm1; apply BitVec.eq_of_toNat_eq
      change x.toNat = (-1#32).toNat
      have hm1_nat : (-1#32).toNat = 2 ^ 32 - 1 := by decide
      omega
    have hy_lt : y.toNat < 2 ^ 31 := by rw [hyx, hnot]; split at hxb <;> omega
    have hlog_lt : Nat.log2 y.toNat < 31 := (Nat.log2_lt hynz).mpr hy_lt
    have hlo_n : 2 ^ Nat.log2 y.toNat ≤ y.toNat := Nat.log2_self_le hynz
    have hhi_n : y.toNat < 2 ^ (Nat.log2 y.toNat + 1) :=
      (Nat.log2_lt hynz).mp (Nat.lt_succ_self _)
    refine ⟨by omega, by omega, fun h => by omega, fun _ => ?_⟩
    have h1 : 31 - (31 - Nat.log2 y.toNat) = Nat.log2 y.toNat := by omega
    have h2 : 32 - (31 - Nat.log2 y.toNat) = Nat.log2 y.toNat + 1 := by omega
    rw [h1, h2]
    have hlo_i : (2 ^ Nat.log2 y.toNat : Int) ≤ (y.toNat : Int) := by
      simpa [Int.natCast_pow] using Int.ofNat_le.mpr hlo_n
    have hhi_i : (y.toNat : Int) < (2 ^ (Nat.log2 y.toNat + 1) : Int) := by
      simpa [Int.natCast_pow] using Int.ofNat_lt.mpr hhi_n
    have hy_eq : (y.toNat : Int) = 2 ^ 32 - 1 - (x.toNat : Int) := by
      rw [hyx, hnot]; omega
    split at hxb <;> omega
  · have hmf : x.msb = false := by simp [hmsb_i, hneg]
    have hyx : y = x := by simp [y, hmf]
    have hynz : y.toNat ≠ 0 := by
      rw [hyx]; intro h; apply h0; exact BitVec.eq_of_toNat_eq (by simpa using h)
    have hy_lt : y.toNat < 2 ^ 31 := by rw [hyx]; split at hxb <;> omega
    have hlog_lt : Nat.log2 y.toNat < 31 := (Nat.log2_lt hynz).mpr hy_lt
    have hlo_n : 2 ^ Nat.log2 y.toNat ≤ y.toNat := Nat.log2_self_le hynz
    have hhi_n : y.toNat < 2 ^ (Nat.log2 y.toNat + 1) :=
      (Nat.log2_lt hynz).mp (Nat.lt_succ_self _)
    refine ⟨by omega, by omega, fun _ => ?_, fun h => by omega⟩
    have h1 : 31 - (31 - Nat.log2 y.toNat) = Nat.log2 y.toNat := by omega
    have h2 : 32 - (31 - Nat.log2 y.toNat) = Nat.log2 y.toNat + 1 := by omega
    rw [h1, h2]
    have hlo_i : (2 ^ Nat.log2 y.toNat : Int) ≤ (y.toNat : Int) := by
      simpa [Int.natCast_pow] using Int.ofNat_le.mpr hlo_n
    have hhi_i : (y.toNat : Int) < (2 ^ (Nat.log2 y.toNat + 1) : Int) := by
      simpa [Int.natCast_pow] using Int.ofNat_lt.mpr hhi_n
    have hy_eq : y.toNat = x.toNat := by rw [hyx]
    split at hxb <;> omega

theorem clz64_spec (f : BitVec 64) (hf_ne : f ≠ 0#64) (hf_lt : f.toNat < 2 ^ 52) :
    12 ≤ clz64 f ∧ clz64 f ≤ 63 ∧
    2 ^ (63 - clz64 f) ≤ f.toNat ∧ f.toNat < 2 ^ (64 - clz64 f) := by
  simp only [clz64, hf_ne, ↓reduceIte]
  have hf_pos : f.toNat ≠ 0 := fun h => hf_ne (BitVec.eq_of_toNat_eq (by simpa using h))
  have hlog_lt : Nat.log2 f.toNat < 52 := (Nat.log2_lt hf_pos).mpr hf_lt
  have hlo : 2 ^ Nat.log2 f.toNat ≤ f.toNat := Nat.log2_self_le hf_pos
  have hhi : f.toNat < 2 ^ (Nat.log2 f.toNat + 1) := (Nat.log2_lt hf_pos).mp (Nat.lt_succ_self _)
  refine ⟨by omega, by omega, ?_, ?_⟩
  · rwa [show 63 - (63 - Nat.log2 f.toNat) = Nat.log2 f.toNat by omega]
  · rwa [show 64 - (63 - Nat.log2 f.toNat) = Nat.log2 f.toNat + 1 by omega]

/-! ## FP32 exponent encoding bit-tricks -/

def fp32ExpField (b : BitVec 32) : Nat := (b.extractLsb' 23 8).toNat
def fp32FracField (b : BitVec 32) : Nat := (b.extractLsb' 0 23).toNat
def fp32Sign (b : BitVec 32) : Bool := b.msb

/-- `ufp64_small_to_float`: for `k` with `-2^22 < k < 2^22`,
`k + 0x4B400000` is the exact FP32 encoding of `12582912 + k`. -/
theorem fp32_small_to_float_bits (k : BitVec 32)
    (hlo : -(2 ^ 22 : Int) < k.toInt) (hhi : k.toInt < (2 ^ 22 : Int)) :
    let b := k + 0x4B400000#32
    fp32Sign b = false ∧
    fp32ExpField b = 150 ∧
    (2 ^ 23 + fp32FracField b : Int) = 12582912 + k.toInt := by
  intro b
  have hk_bound : k.toInt = k.toNat ∨ k.toInt = (k.toNat : Int) - 2 ^ 32 := by
    have := BitVec.toInt_eq_toNat_cond k; split at this <;> omega
  have hb_nat : b.toNat = (0x4B400000 + k.toInt).toNat := by
    change (k + 0x4B400000#32).toNat = _
    rw [BitVec.toNat_add]; simp only [BitVec.toNat_ofNat]; omega
  refine ⟨?_, ?_, ?_⟩
  · unfold fp32Sign
    rw [BitVec.msb_eq_toInt]
    have hbi := BitVec.toInt_eq_toNat_cond b
    simp only [decide_eq_false_iff_not]
    split at hbi <;> omega
  · unfold fp32ExpField
    rw [BitVec.extractLsb'_toNat, Nat.shiftRight_eq_div_pow, hb_nat]
    omega
  · unfold fp32FracField
    rw [BitVec.extractLsb'_toNat, Nat.shiftRight_eq_div_pow, Nat.pow_zero, Nat.div_one, hb_nat]
    omega

/-- `ufp64_from_double` exponent trick: for `rawExp ∈ [1, 2046]`,
`rawExp + 0x4B000000` is the exact FP32 encoding of `2^23 + rawExp`. -/
theorem fp32_from_double_exp_bits (rawExp : BitVec 32)
    (hlo : 1 ≤ rawExp.toNat) (hhi : rawExp.toNat ≤ 2046) :
    let b := rawExp + 0x4B000000#32
    fp32Sign b = false ∧
    fp32ExpField b = 150 ∧
    (2 ^ 23 + fp32FracField b : Int) - (8388608 + 1023) = (rawExp.toNat : Int) - 1023 := by
  intro b
  have hb_nat : b.toNat = 0x4B000000 + rawExp.toNat := by
    change (rawExp + 0x4B000000#32).toNat = _
    rw [BitVec.toNat_add]; simp only [BitVec.toNat_ofNat]; omega
  refine ⟨?_, ?_, ?_⟩
  · unfold fp32Sign
    rw [BitVec.msb_eq_toInt]
    have hbi := BitVec.toInt_eq_toNat_cond b
    simp only [decide_eq_false_iff_not]
    split at hbi <;> omega
  · unfold fp32ExpField
    rw [BitVec.extractLsb'_toNat, Nat.shiftRight_eq_div_pow, hb_nat]
    omega
  · unfold fp32FracField
    rw [BitVec.extractLsb'_toNat, Nat.shiftRight_eq_div_pow, Nat.pow_zero, Nat.div_one, hb_nat]
    omega

/-- `ufp64_to_double` exponent trick: for `e ∈ [-1075, 1023]`,
`(biased - 1).toNat < 2046` holds iff `e ∈ [-1022, 1023]`. -/
theorem fp32_to_double_exp_range (e : Int) (hlo : -1075 ≤ e) (hhi : e ≤ 1023) :
    let biased : BitVec 32 := BitVec.ofInt 32 (e + 1023)
    ((biased - 1#32).toNat < 2046 ↔ -1022 ≤ e) := by
  intro biased
  have hbi : biased.toNat =
      if e ≥ -1023 then (e + 1023).toNat else (2 ^ 32 + e + 1023).toNat := by
    simp only [biased, BitVec.toNat_ofInt]
    split <;> omega
  have hsub : (biased - 1#32).toNat =
      if e ≥ -1022 then (e + 1022).toNat else (2 ^ 32 + e + 1022).toNat := by
    rw [BitVec.toNat_sub, hbi]; simp only [BitVec.toNat_ofNat]
    split <;> split <;> omega
  rw [hsub]
  split <;> omega

theorem fp32_shift_count_finite (d : Nat) (hd : d ≤ 4096) : d < 2 ^ 23 := by omega
theorem fp32_shift_count_special : (0x7F800000 : Nat) ≥ 64 := by omega

end Ufp64Proofs.Ptx
