import Ufp64Proofs.Ptx
import Ufp64Proofs.Spec
import Ufp64Proofs.Mul

/-! # Formal correctness proofs for `ufp64_rcp`, `ufp64_div`, `ufp64_sqrt`, and `ufp64_rsqrt`

Models `smul61_top64`, `smul62_by_q30`, `ufp64_rcp_q60`, `ufp64_round_quotient`,
`ufp64_rcp`, `ufp64_div`, `ufp64_sqrt_estimate`, `ufp64_sqrt`, `ufp64_rsqrt_estimate`,
and `ufp64_rsqrt` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 16–209,
plus `ptx::smul61_top64` in `include/fp64_emu/detail/ptx.cuh` line 220).

Hardware FP32 MUFU seed accuracy (`rcp.approx.ftz.f32`, `rsqrt.approx.ftz.f32`) and
FP32 second-order correction rounding are stated as explicit, clean hypotheses
(`RcpSeedValid`, `SqrtSeedValid`, `RsqrtSeedValid`) that hold with ≥ 2x–4x safety
margin over the exhaustive `sm_120` (RTX 5070 Ti) sweep in `tests/verify_mufu_seeds.cu`
(`rcp` max rel err `9.83e-8 < 2^-23`, `rsqrt` max rel err `1.25e-7 < 2^-22`).

Main theorems:
- `ufp64Rcp_valid`, `ufp64Rcp_correct`: bit-exact against `IEEEFloat.Spec.div` (`1.0 / b`).
- `ufp64Div_valid`, `ufp64Div_correct`: bit-exact against `IEEEFloat.Spec.div` (`a / b`).
- `ufp64Sqrt_valid`, `ufp64Sqrt_correct`: bit-exact against `IEEEFloat.Spec.sqrt` (`√a`).
- `ufp64Rsqrt_valid`, `ufp64Rsqrt_1ulp`, `ufp64Rsqrt_specials`: `Valid`, `< 1 ULP` for
  positive finite inputs, and exact IEEE specials (`±0 → ±∞`, `+∞ → +0`, `< 0 / NaN → NaN`).
-/

namespace Ufp64Proofs.DivSqrt

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul

/-! ## PTX wide/hi multiply primitives and exact models -/

/-- PTX `mul.wide.s32`: exact signed 32×32 → 64 product. -/
def mulWideS32 (a b : BitVec 32) : BitVec 64 := BitVec.ofInt 64 (a.toInt * b.toInt)

/-- PTX `mul.wide.u32`: exact unsigned 32×32 → 64 product. -/
def mulWideU32 (a b : BitVec 32) : BitVec 64 := BitVec.ofNat 64 (a.toNat * b.toNat)

/-- CUDA `__mulhi(int32_t, int32_t)`: high 32 bits of signed 32×32 product. -/
def mulHiS32 (a b : BitVec 32) : BitVec 32 := hi32 (mulWideS32 a b)

/-- CUDA `__umulhi(uint32_t, uint32_t)`: high 32 bits of unsigned 32×32 product. -/
def mulHiU32 (a b : BitVec 32) : BitVec 32 := hi32 (mulWideU32 a b)

/-- Exact model of `ptx::smul61_top64` (`include/fp64_emu/detail/ptx.cuh` line 220). -/
def smul61Top64 (a b : BitVec 64) : BitVec 64 :=
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  let b0 := lo32 b
  let b1 := hi32 (b + 0x80000000#64)
  let mid := mulWideS32 a1 b0 + mulWideS32 a0 b1
  (hi32 mid).signExtend 64 + mulWideS32 a1 b1

/-- Exact model of `smul62_by_q30` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 16–24). -/
def smul62ByQ30 (a : BitVec 64) (r_q30 : BitVec 32) : BitVec 64 :=
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  let mid := mulWideS32 a0 r_q30
  let prod_hi := mulWideS32 a1 r_q30
  (prod_hi <<< 2) + (mid.sshiftRight 30)

/-- Exact model of `rcp_q60` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 58–71), parameterized by the
Q2.30 seed `r0_q30` from `ufp64_rcp_seed_q30`. -/
def ufp64RcpQ60 (b : BitVec 64) (r0_q30 : BitVec 32) : BitVec 64 :=
  let e_q60 := (1#64 <<< 60) - smul62ByQ30 b r0_q30
  let e_top := lo32 (e_q60.sshiftRight 14)
  let d_q60 := e_q60 + (mulHiS32 e_top e_top).signExtend 64
  let d0 := lo32 d_q60
  let d1 := hi32 (d_q60 + 0x80000000#64)
  let lo := mulWideS32 r0_q30 d0
  let y := lo.sshiftRight 30
  y + mulWideS32 r0_q30 ((1#32 <<< 30) + (d1 <<< 2))

/-- Exact model of `round_quotient` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 44–54). -/
def ufp64RoundQuotient (P : Policy) (m : BitVec 64) (k : Nat) (e : Exp)
    (a b : Ufp64) (warpCold : Bool) : Ufp64 :=
  let mid := (m &&& ~~~0xFF#64) ||| 0x80#64
  let num : BitVec 64 := (((lo32 a.m) <<< (13 + k)).zeroExtend 64) <<< 32
  let rem := num - (mid.sshiftRight 7) * (b.m.sshiftRight 8)
  let above := !((rem ^^^ b.m).msb)
  let r0 : Ufp64 := ⟨(if above then mid + 0x80#64 else mid) &&& ~~~0xFF#64, e⟩
  if warpCold then
    ufp64FromDouble ((Spec.div P Format.binary64 .nearestEven
      (ufp64ToDouble a) (ufp64ToDouble b)).1)
  else r0

/-- Exact warp-uniform cold predicate for `ufp64_rcp`. -/
def ufp64RcpCold (b : Ufp64) (r0_q30 : BitVec 32) : Bool :=
  let y := ufp64RcpQ60 b.m r0_q30
  let k : Nat := if (hi32 y + 0x10000000#32).toNat < 0x20000000 then 1 else 0
  let e := (if k ≠ 0 then Exp.finite (-1) else Exp.finite 0).sub b.exp
  !(e.absLt 1022)

/-- Exact model of `rcp` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 73–79). -/
def ufp64Rcp (P : Policy) (b : Ufp64) (r0_q30 : BitVec 32) (warpCold : Bool) : Ufp64 :=
  let y := ufp64RcpQ60 b.m r0_q30
  let k : Nat := if (hi32 y + 0x10000000#32).toNat < 0x20000000 then 1 else 0
  let e := (if k ≠ 0 then Exp.finite (-1) else Exp.finite 0).sub b.exp
  ufp64RoundQuotient P (y <<< k) k e ⟨kUfp64One, .finite 0⟩ b warpCold

/-- Exact warp-uniform cold predicate for `ufp64_div`. -/
def ufp64DivCold (a b : Ufp64) (r0_q30 : BitVec 32) : Bool :=
  let top := smul61Top64 a.m (ufp64RcpQ60 b.m r0_q30)
  let k : Nat := if (hi32 top + 0x01000000#32).toNat < 0x02000000 then 1 else 0
  let e0 := a.exp.sub b.exp
  let e := if k ≠ 0 then e0.add (.finite (-1)) else e0
  !(e.absLt 1022)

/-- Exact model of `div` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 81–88). -/
def ufp64Div (P : Policy) (a b : Ufp64) (r0_q30 : BitVec 32) (warpCold : Bool) : Ufp64 :=
  let top := smul61Top64 a.m (ufp64RcpQ60 b.m r0_q30)
  let k : Nat := if (hi32 top + 0x01000000#32).toNat < 0x02000000 then 1 else 0
  let e0 := a.exp.sub b.exp
  let e := if k ≠ 0 then e0.add (.finite (-1)) else e0
  ufp64RoundQuotient P (top <<< (4 + k)) k e a b warpCold

/-- Half-exponent `⌊e / 2⌋` computed by `ufp64_sqrt_split`. -/
def expHalf : Exp → Exp
  | .finite e => .finite (e / 2)
  | .negInf => .negInf
  | .posInf => .posInf
  | .nan => .nan

/-- Odd-exponent parity bit `e mod 2` computed by `ufp64_sqrt_split` (0 for specials). -/
def expOdd : Exp → Nat
  | .finite e => (e % 2).toNat
  | _ => 0

/-- Exact integer model of `sqrt_estimate` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 160–192), parameterized
by the Q23 MUFU seed `y0_q23`, Q23 initial root `s0_q23`, and FP32 second-order term `second`. -/
def ufp64SqrtEstimate (a : Ufp64) (y0_q23 s0_q23 : Nat) (second : Int) : Ufp64 :=
  let odd := expOdd a.exp
  let half := expHalf a.exp
  let y0_q30 : BitVec 32 := BitVec.ofNat 32 (y0_q23 * 128)
  let s0_q30 : BitVec 32 := BitVec.ofNat 32 (s0_q23 * 128)
  let s2_q60 : BitVec 64 := mulWideU32 s0_q30 s0_q30
  let r_q60 : BitVec 64 := (a.m <<< odd) - s2_q60
  let lo : BitVec 32 := mulHiU32 (lo32 r_q60) (y0_q30 + y0_q30)
  let p0 : BitVec 64 := lo.zeroExtend 64 + BitVec.ofInt 64 second
  let p1 : BitVec 64 := p0 + mulWideU32 s0_q30 (1#32 <<< 30)
  let p : BitVec 64 := p1 + mulWideS32 ((hi32 r_q60) <<< 1) y0_q30
  let invalid : Bool := a.m.msb && a.exp.gtNegInf
  ⟨p, if invalid then .nan else half⟩

/-- Exact model of `sqrt` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 196–209). -/
def ufp64Sqrt (a : Ufp64) (y0_q23 s0_q23 : Nat) (second : Int) : Ufp64 :=
  let odd := expOdd a.exp
  let r := ufp64SqrtEstimate a y0_q23 s0_q23 second
  let mid := (r.m &&& ~~~0xFF#64) ||| 0x80#64
  let root := mid >>> 7
  let num : BitVec 64 := (((lo32 a.m) <<< (14 + odd)).zeroExtend 64) <<< 32
  let rem := num - root * root
  let rm := (if !(rem.msb) then mid + 0x80#64 else mid) &&& ~~~0xFF#64
  let keep := a.m.msb || !(a.exp.absLtInf)
  ⟨if keep then a.m else rm, r.exp⟩

/-- Exact model of `rsqrt_estimate` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 103–147), parameterized
by the Q23 MUFU seed `y0_q23` and FP32 second-order term `d2`. -/
def ufp64RsqrtEstimate (a : Ufp64) (y0_q23 : Nat) (d2 : Int) : Ufp64 :=
  let odd := expOdd a.exp
  let half := expHalf a.exp
  let y0_b : BitVec 32 := BitVec.ofNat 32 y0_q23
  let y2_q46 : BitVec 64 := mulWideU32 y0_b y0_b
  let y2_q63 : BitVec 64 := y2_q46 <<< (17 + odd)
  let mag_hi : BitVec 32 := hi32 a.m
  let a0 : BitVec 32 := lo32 a.m
  let y2_lo : BitVec 32 := lo32 y2_q63
  let y2_hi : BitVec 32 := hi32 y2_q63
  let mid : BitVec 64 := mulWideU32 mag_hi y2_lo + mulWideU32 a0 y2_hi
  let xy2_q59 : BitVec 64 := (mid >>> 32) + mulWideU32 mag_hi y2_hi
  let e_q59 : BitVec 64 := (1#64 <<< 59) - xy2_q59
  let d_q61 : BitVec 64 := e_q59 + e_q59 + BitVec.ofInt 64 d2
  let y0_q31 : BitVec 32 := BitVec.ofNat 32 (y0_q23 * 256)
  let lo : BitVec 32 := mulHiU32 y0_q31 (lo32 d_q61)
  let p0 : BitVec 64 := (lo + lo).zeroExtend 64
  let p : BitVec 64 := p0 + mulWideU32 y0_q31 ((1#32 <<< 30) + ((hi32 d_q61) <<< 1))
  let e_fin := (Exp.finite (-1)).sub half
  if mag_hi.msb then
    ⟨a.m, if a.exp.gtNegInf then .nan else e_fin⟩
  else
    ⟨p, e_fin⟩

/-- Exact model of `rsqrt` (`include/fp64_emu/detail/ufp64/divsqrt.cuh` lines 150–154). -/
def ufp64Rsqrt (a : Ufp64) (y0_q23 : Nat) (d2 : Int) : Ufp64 :=
  let r := ufp64RsqrtEstimate a y0_q23 d2
  ⟨(r.m + 0x80#64) &&& ~~~0xFF#64, r.exp⟩

/-! ## Basic PTX and balanced-split lemmas -/

theorem mulWideS32_toInt (a b : BitVec 32) :
    (mulWideS32 a b).toInt = a.toInt * b.toInt := by
  have ⟨ha0, ha1⟩ := bv32_toInt_bounds a
  have ⟨hb0, hb1⟩ := bv32_toInt_bounds b
  have hab : (a.toInt * b.toInt).natAbs ≤ 2 ^ 62 := by
    rw [Int.natAbs_mul]
    have ha : a.toInt.natAbs ≤ 2 ^ 31 := by omega
    have hb : b.toInt.natAbs ≤ 2 ^ 31 := by omega
    calc a.toInt.natAbs * b.toInt.natAbs ≤ 2 ^ 31 * 2 ^ 31 := Nat.mul_le_mul ha hb
      _ = 2 ^ 62 := by rw [← Nat.pow_add]
  unfold mulWideS32
  rw [BitVec.toInt_ofInt]
  exact Int.bmod_eq_of_le (by omega) (by omega)

theorem mulWideU32_toNat (a b : BitVec 32) :
    (mulWideU32 a b).toNat = a.toNat * b.toNat := by
  have ha := a.isLt; have hb := b.isLt
  have hlt : a.toNat * b.toNat < 2 ^ 64 := by
    have h1 : a.toNat * b.toNat < 2 ^ 32 * 2 ^ 32 := Nat.mul_lt_mul_of_lt_of_lt ha hb
    simpa using h1
  unfold mulWideU32
  rw [BitVec.toNat_ofNat]
  exact Nat.mod_eq_of_lt hlt

private theorem mulHiS32_toInt (a b : BitVec 32) :
    (mulHiS32 a b).toInt = (a.toInt * b.toInt) / 2 ^ 32 := by
  unfold mulHiS32
  rw [hi32_toInt, mulWideS32_toInt]

theorem mulHiU32_toNat (a b : BitVec 32) :
    (mulHiU32 a b).toNat = (a.toNat * b.toNat) / 2 ^ 32 := by
  unfold mulHiU32
  rw [hi32_toNat, mulWideU32_toNat]

theorem sext32to64_toInt (a : BitVec 32) :
    (a.signExtend 64).toInt = a.toInt := by
  rw [BitVec.toInt_signExtend, show min 64 32 = 32 from rfl]
  have ⟨h0, h1⟩ := bv32_toInt_bounds a
  exact Int.bmod_eq_of_le (by omega) (by omega)

theorem zext32to64_toNat (a : BitVec 32) :
    (a.zeroExtend 64).toNat = a.toNat := by
  change (a.setWidth 64).toNat = a.toNat
  rw [BitVec.toNat_setWidth]; exact Nat.mod_eq_of_lt (Nat.lt_trans a.isLt (by decide))

theorem bv64_sub_toInt {x y : BitVec 64}
    (hlo : -(2 ^ 63 : Int) ≤ x.toInt - y.toInt) (hhi : x.toInt - y.toInt < (2 ^ 63 : Int)) :
    (x - y).toInt = x.toInt - y.toInt := by
  rw [BitVec.toInt_sub]
  exact Int.bmod_eq_of_le (by omega) (by omega)

theorem bv32_add_toInt {x y : BitVec 32}
    (hlo : -(2 ^ 31 : Int) ≤ x.toInt + y.toInt) (hhi : x.toInt + y.toInt < (2 ^ 31 : Int)) :
    (x + y).toInt = x.toInt + y.toInt := by
  rw [BitVec.toInt_add]
  exact Int.bmod_eq_of_le (by omega) (by omega)

theorem bv64_sshiftRight_toInt (x : BitVec 64) (n : Nat) :
    (x.sshiftRight n).toInt = x.toInt / (2 ^ n : Int) := by
  rw [BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow, Int.natCast_pow]; rfl

theorem bv64_shl_toInt {x : BitVec 64} {n : Nat}
    (hlo : -(2 ^ 63 : Int) ≤ x.toInt * (2 ^ n : Int))
    (hhi : x.toInt * (2 ^ n : Int) < (2 ^ 63 : Int)) :
    (x <<< n).toInt = x.toInt * (2 ^ n : Int) := by
  by_cases hlt : n < 64
  · have h := ptxShlB64_toInt_of_range x n hlo hhi
    unfold ptxShlB64 at h
    simp only [show ¬(n ≥ 64) by omega, ↓reduceIte] at h
    exact h
  · have hpow : (2 ^ 64 : Int) ≤ (2 ^ n : Int) := by
      have := Nat.pow_le_pow_right (by decide : 0 < 2) (show 64 ≤ n by omega)
      have := Int.ofNat_le.mpr this; simpa [Int.natCast_pow] using this
    by_cases hx : x.toInt = 0
    · have hx0 : x = 0#64 := BitVec.eq_of_toInt_eq hx
      rw [hx0, show (0#64).toInt = 0 by decide, Int.zero_mul]
      exact (BitVec.toInt_eq_toNat_cond (0#64 <<< n)).trans (by rw [BitVec.toNat_shiftLeft]; simp)
    · exfalso
      by_cases hp : 0 < x.toInt
      · have := Int.mul_le_mul_of_nonneg_left hpow (by omega : 0 ≤ x.toInt)
        have := Int.mul_le_mul_of_nonneg_right (by omega : (1 : Int) ≤ x.toInt) (by decide : (0 : Int) ≤ 2 ^ 64)
        omega
      · have := Int.mul_le_mul_of_nonpos_left (by omega : x.toInt ≤ 0) hpow
        have := Int.mul_le_mul_of_nonneg_right (by omega : x.toInt ≤ -1) (by decide : (0 : Int) ≤ 2 ^ 64)
        omega

theorem bv32_shl_toInt {x : BitVec 32} {n : Nat}
    (hlo : -(2 ^ 31 : Int) ≤ x.toInt * (2 ^ n : Int))
    (hhi : x.toInt * (2 ^ n : Int) < (2 ^ 31 : Int)) :
    (x <<< n).toInt = x.toInt * (2 ^ n : Int) := by
  have hx_c := BitVec.toInt_eq_toNat_cond x
  have hsh_c := BitVec.toInt_eq_toNat_cond (x <<< n)
  rw [BitVec.toNat_shiftLeft, Nat.shiftLeft_eq] at hsh_c
  have hmod : (((x.toNat * 2 ^ n) % 2 ^ 32 : Nat) : Int) = (x.toInt * (2 ^ n : Int)) % 2 ^ 32 := by
    rw [Int.natCast_emod, Int.natCast_mul, Int.natCast_pow, Int.natCast_pow]
    have h2c : ((2 : Nat) : Int) = 2 := rfl
    rw [h2c]
    split at hx_c
    · rw [hx_c]
    · have h1 : (x.toNat : Int) = x.toInt + 2 ^ 32 := by omega
      rw [h1, Int.add_mul, Int.add_mul_emod_self_left]
  split at hsh_c <;> omega

/-- Exact balanced signed radix-`2^32` decomposition:
`a = a1 * 2^32 + a0` with `a0 ∈ [-2^31, 2^31)` and `|a1| ≤ (|a| + 2^31) / 2^32`. -/
private theorem balancedSplit_spec (a : BitVec 64)
    (hlo : -(2 ^ 62 : Int) ≤ a.toInt) (hhi : a.toInt < (2 ^ 62 : Int)) :
    let a0 := lo32 a
    let a1 := hi32 (a + 0x80000000#64)
    a.toInt = a1.toInt * 2 ^ 32 + a0.toInt ∧
    -(2 ^ 31 : Int) ≤ a0.toInt ∧ a0.toInt < 2 ^ 31 ∧
    -(2 ^ 30 : Int) ≤ a1.toInt ∧ a1.toInt ≤ 2 ^ 30 := by
  intro a0 a1
  have hhalf : (0x80000000#64).toInt = 2 ^ 31 := by decide
  have hadd : (a + 0x80000000#64).toInt = a.toInt + 2 ^ 31 := by
    exact (bv64_add_toInt (by omega) (by rw [hhalf]; omega)).trans (by rw [hhalf])
  have ha1_eq : a1.toInt = (a.toInt + 2 ^ 31) / 2 ^ 32 := by
    dsimp only [a1]; rw [hi32_toInt, hadd]
  have ha0_nat : (a0.toNat : Int) = a.toInt % 2 ^ 32 := by
    dsimp only [a0]; rw [lo32_toNat]
    have hm := Int.emod_nonneg a.toInt (by decide : (2 ^ 32 : Int) ≠ 0)
    exact Int.toNat_of_nonneg hm
  have ha0_c := BitVec.toInt_eq_toNat_cond a0
  have ha0_lt := a0.isLt
  have ha0_b := bv32_toInt_bounds a0
  have hdm := Int.mul_ediv_add_emod a.toInt (2 ^ 32 : Int)
  have hmod0 := Int.emod_nonneg a.toInt (by decide : (2 ^ 32 : Int) ≠ 0)
  have hmod1 := Int.emod_lt_of_pos a.toInt (by decide : (0 : Int) < 2 ^ 32)
  have hsplit : a.toInt = a1.toInt * 2 ^ 32 + a0.toInt := by
    rw [ha1_eq]; split at ha0_c <;> omega
  exact ⟨hsplit, ha0_b.1, ha0_b.2, by omega, by omega⟩

theorem int_bounds_of_natAbs_mul {x y : Int} {bx by_ b : Nat}
    (hx : x.natAbs ≤ bx) (hy : y.natAbs ≤ by_) (hprod : bx * by_ ≤ b) :
    -(b : Int) ≤ x * y ∧ x * y ≤ (b : Int) := by
  have h1 : (x * y).natAbs ≤ b := by
    rw [Int.natAbs_mul]; exact Nat.le_trans (Nat.mul_le_mul hx hy) hprod
  omega

/-- Exact specification of `smul62ByQ30`: `(a * r_q30) / 2^30`. -/
private theorem smul62ByQ30_exact (a : BitVec 64) (r : BitVec 32)
    (ha : a.toInt.natAbs ≤ 2 ^ 61) (hr : r.toInt.natAbs ≤ 2 ^ 30) :
    (smul62ByQ30 a r).toInt = (a.toInt * r.toInt) / 2 ^ 30 := by
  have hsp := balancedSplit_spec a (by omega) (by omega)
  dsimp only at hsp
  rcases hsp with ⟨hsplit, ha0_lo, ha0_hi, _, _⟩
  have ha1_b : -(2 ^ 29 : Int) ≤ (hi32 (a + 0x80000000#64)).toInt ∧
      (hi32 (a + 0x80000000#64)).toInt ≤ 2 ^ 29 := by omega
  let a0 := lo32 a
  let a1 := hi32 (a + 0x80000000#64)
  have hmid : (mulWideS32 a0 r).toInt = a0.toInt * r.toInt := mulWideS32_toInt a0 r
  have hhi : (mulWideS32 a1 r).toInt = a1.toInt * r.toInt := mulWideS32_toInt a1 r
  have ha1_na : a1.toInt.natAbs ≤ 2 ^ 29 := by dsimp only [a1]; omega
  have ha0_na : a0.toInt.natAbs ≤ 2 ^ 31 := by dsimp only [a0]; omega
  have hprod_b : -(2 ^ 59 : Int) ≤ a1.toInt * r.toInt ∧ a1.toInt * r.toInt ≤ 2 ^ 59 := by
    have := int_bounds_of_natAbs_mul ha1_na hr (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 29 * 2 ^ 30 ≤ 2 ^ 59)
    simpa [Int.natCast_pow] using this
  have hmid_b : -(2 ^ 61 : Int) ≤ a0.toInt * r.toInt ∧ a0.toInt * r.toInt ≤ 2 ^ 61 := by
    have := int_bounds_of_natAbs_mul ha0_na hr (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 31 * 2 ^ 30 ≤ 2 ^ 61)
    simpa [Int.natCast_pow] using this
  unfold smul62ByQ30
  have hshl : ((mulWideS32 a1 r) <<< 2).toInt = (a1.toInt * r.toInt) * 4 := by
    have := bv64_shl_toInt (x := mulWideS32 a1 r) (n := 2) (by rw [hhi]; omega) (by rw [hhi]; omega)
    rw [hhi] at this; exact this
  have hshr : ((mulWideS32 a0 r).sshiftRight 30).toInt = (a0.toInt * r.toInt) / 2 ^ 30 := by
    rw [bv64_sshiftRight_toInt, hmid]
  have hadd : ((mulWideS32 a1 r <<< 2) + ((mulWideS32 a0 r).sshiftRight 30)).toInt =
      (a1.toInt * r.toInt) * 4 + (a0.toInt * r.toInt) / 2 ^ 30 := by
    have := bv64_add_toInt (x := mulWideS32 a1 r <<< 2) (y := (mulWideS32 a0 r).sshiftRight 30)
      (by rw [hshl, hshr]; omega) (by rw [hshl, hshr]; omega)
    rw [hshl, hshr] at this; exact this
  change ((mulWideS32 a1 r <<< 2) + ((mulWideS32 a0 r).sshiftRight 30)).toInt = _
  rw [hadd, hsplit, Int.add_mul]
  have hrew : a1.toInt * 2 ^ 32 * r.toInt + a0.toInt * r.toInt =
      (2 ^ 30 : Int) * (a1.toInt * r.toInt * 4) + a0.toInt * r.toInt := by
    have h1 : ∀ u v w : Int, u * 2 ^ 32 * v + w = (2 ^ 30 : Int) * (u * v * 4) + w := by intro u v w; grind
    exact h1 _ _ _
  rw [hrew, Int.mul_add_ediv_left _ _ (by decide : (2 ^ 30 : Int) ≠ 0)]

/-- Exact residual bound for `smul61Top64`:
`-2^62 ≤ a * b - top * 2^64 < 2^64 + 2^62` (i.e., `|top - (a*b)/2^64| ≤ 5/4`). -/
private theorem smul61Top64_spec (a b : BitVec 64)
    (ha : a.toInt.natAbs ≤ 2 ^ 61) (hb : b.toInt.natAbs ≤ 2 ^ 61) :
    -(2 ^ 62 : Int) ≤ a.toInt * b.toInt - (smul61Top64 a b).toInt * 2 ^ 64 ∧
    a.toInt * b.toInt - (smul61Top64 a b).toInt * 2 ^ 64 < (2 ^ 64 + 2 ^ 62 : Int) := by
  have hspa := balancedSplit_spec a (by omega) (by omega)
  have hspb := balancedSplit_spec b (by omega) (by omega)
  rcases hspa with ⟨ha_sp, ha0_lo, ha0_hi, _, _⟩
  rcases hspb with ⟨hb_sp, hb0_lo, hb0_hi, _, _⟩
  let a0 := lo32 a; let a1 := hi32 (a + 0x80000000#64)
  let b0 := lo32 b; let b1 := hi32 (b + 0x80000000#64)
  have ha1_b : a1.toInt.natAbs ≤ 2 ^ 29 := by
    have : ∀ x y z : Int, x.natAbs ≤ 2 ^ 61 → x = y * 2 ^ 32 + z → -(2 ^ 31 : Int) ≤ z → z < 2 ^ 31 → y.natAbs ≤ 2 ^ 29 := by
      intro x y z _ _ _ _; omega
    exact this _ _ _ ha ha_sp ha0_lo ha0_hi
  have hb1_b : b1.toInt.natAbs ≤ 2 ^ 29 := by
    have : ∀ x y z : Int, x.natAbs ≤ 2 ^ 61 → x = y * 2 ^ 32 + z → -(2 ^ 31 : Int) ≤ z → z < 2 ^ 31 → y.natAbs ≤ 2 ^ 29 := by
      intro x y z _ _ _ _; omega
    exact this _ _ _ hb hb_sp hb0_lo hb0_hi
  have ha0_b : a0.toInt.natAbs ≤ 2 ^ 31 := by dsimp only [a0]; omega
  have hb0_b : b0.toInt.natAbs ≤ 2 ^ 31 := by dsimp only [b0]; omega
  have hab10 := int_bounds_of_natAbs_mul ha1_b hb0_b (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 29 * 2 ^ 31 ≤ 2 ^ 60)
  have hab01 := int_bounds_of_natAbs_mul ha0_b hb1_b (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 31 * 2 ^ 29 ≤ 2 ^ 60)
  have hab11 := int_bounds_of_natAbs_mul ha1_b hb1_b (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 29 * 2 ^ 29 ≤ 2 ^ 58)
  have hab00 := int_bounds_of_natAbs_mul ha0_b hb0_b (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 31 * 2 ^ 31 ≤ 2 ^ 62)
  simp only [Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl] at hab10 hab01 hab11 hab00
  let mid := mulWideS32 a1 b0 + mulWideS32 a0 b1
  have hmid_eq : mid.toInt = a1.toInt * b0.toInt + a0.toInt * b1.toInt := by
    dsimp only [mid]
    have h1 := mulWideS32_toInt a1 b0
    have h2 := mulWideS32_toInt a0 b1
    have hlo : -(2 ^ 63 : Int) ≤ (mulWideS32 a1 b0).toInt + (mulWideS32 a0 b1).toInt := by
      rw [h1, h2]; exact Int.le_trans (by omega) (Int.add_le_add hab10.1 hab01.1)
    have hhi : (mulWideS32 a1 b0).toInt + (mulWideS32 a0 b1).toInt < (2 ^ 63 : Int) := by
      rw [h1, h2]; exact Int.lt_of_le_of_lt (Int.add_le_add hab10.2 hab01.2) (by omega)
    exact (bv64_add_toInt hlo hhi).trans (by rw [h1, h2])
  have hmid_b : -(2 ^ 61 : Int) ≤ mid.toInt ∧ mid.toInt ≤ (2 ^ 61 : Int) := by
    rw [hmid_eq]
    exact ⟨Int.le_trans (by omega) (Int.add_le_add hab10.1 hab01.1),
           Int.le_trans (Int.add_le_add hab10.2 hab01.2) (by omega)⟩
  have htop_eq : (smul61Top64 a b).toInt = mid.toInt / 2 ^ 32 + a1.toInt * b1.toInt := by
    change ((hi32 mid).signExtend 64 + mulWideS32 a1 b1).toInt = _
    have h1 : ((hi32 mid).signExtend 64).toInt = mid.toInt / 2 ^ 32 := by
      rw [sext32to64_toInt, hi32_toInt]
    have h2 := mulWideS32_toInt a1 b1
    have hdiv_b : -(2 ^ 29 : Int) ≤ mid.toInt / 2 ^ 32 ∧ mid.toInt / 2 ^ 32 ≤ (2 ^ 29 : Int) := by
      have : ∀ m : Int, -(2 ^ 61 : Int) ≤ m → m ≤ 2 ^ 61 → -(2 ^ 29 : Int) ≤ m / 2 ^ 32 ∧ m / 2 ^ 32 ≤ 2 ^ 29 := by
        intro m _ _; omega
      exact this _ hmid_b.1 hmid_b.2
    have hlo : -(2 ^ 63 : Int) ≤ ((hi32 mid).signExtend 64).toInt + (mulWideS32 a1 b1).toInt := by
      rw [h1, h2]; exact Int.le_trans (by omega) (Int.add_le_add hdiv_b.1 hab11.1)
    have hhi : ((hi32 mid).signExtend 64).toInt + (mulWideS32 a1 b1).toInt < (2 ^ 63 : Int) := by
      rw [h1, h2]; exact Int.lt_of_le_of_lt (Int.add_le_add hdiv_b.2 hab11.2) (by omega)
    exact (bv64_add_toInt hlo hhi).trans (by rw [h1, h2])
  have hprod : a.toInt * b.toInt =
      a1.toInt * b1.toInt * 2 ^ 64 + mid.toInt * 2 ^ 32 + a0.toInt * b0.toInt := by
    rw [ha_sp, hb_sp, hmid_eq]
    have haux : ∀ x1 x0 y1 y0 : Int,
        (x1 * 2 ^ 32 + x0) * (y1 * 2 ^ 32 + y0) =
        x1 * y1 * 2 ^ 64 + (x1 * y0 + x0 * y1) * 2 ^ 32 + x0 * y0 := by intro x1 x0 y1 y0; grind
    exact haux _ _ _ _
  have hdm := Int.mul_ediv_add_emod mid.toInt (2 ^ 32 : Int)
  have hmod0 := Int.emod_nonneg mid.toInt (by decide : (2 ^ 32 : Int) ≠ 0)
  have hmod1 := Int.emod_lt_of_pos mid.toInt (by decide : (0 : Int) < 2 ^ 32)
  have hdiff : a.toInt * b.toInt - (smul61Top64 a b).toInt * 2 ^ 64 =
      (mid.toInt % 2 ^ 32) * 2 ^ 32 + a0.toInt * b0.toInt := by
    rw [hprod, htop_eq]
    have haux : ∀ p11 m qm rm p00 : Int, 2 ^ 32 * qm + rm = m →
        p11 * 2 ^ 64 + m * 2 ^ 32 + p00 - (qm + p11) * 2 ^ 64 = rm * 2 ^ 32 + p00 := by
      intro p11 m qm rm p00 h; grind
    exact haux _ _ _ _ _ hdm
  rw [hdiff]
  have hfin : ∀ rm p00 : Int, 0 ≤ rm → rm < 2 ^ 32 → -(2 ^ 62 : Int) ≤ p00 → p00 ≤ 2 ^ 62 →
      -(2 ^ 62 : Int) ≤ rm * 2 ^ 32 + p00 ∧ rm * 2 ^ 32 + p00 < 2 ^ 64 + 2 ^ 62 := by
    intro rm p00 _ _ _ _; omega
  exact hfin _ _ hmod0 hmod1 hab00.1 hab00.2

/-! ## Cubic reciprocal `ufp64RcpQ60` accuracy proof -/

/-- Hardware `rcp.approx.ftz.f32` Q2.30 seed validity hypothesis.
Holds with 4x safety margin over `sm_120` measured max relative error `9.83e-8 < 2^-23`. -/
def RcpSeedValid (b : BitVec 64) (r0_q30 : BitVec 32) : Prop :=
  2 ^ 29 ≤ r0_q30.toInt.natAbs ∧ r0_q30.toInt.natAbs ≤ 2 ^ 30 ∧
  0 < b.toInt * r0_q30.toInt ∧
  (2 ^ 90 - b.toInt * r0_q30.toInt).natAbs ≤ 2 ^ 69

/-- Pure-integer cubic reciprocal error bound: `|b * y - 2^120| ≤ 6 * |b|`
(so `|y - 2^120 / b| ≤ 6` units of Q60, 21x tighter than 1/2 ULP = 128). -/
private theorem rcp_cubic_int_bound (B R0 E_ex D_err Y_err : Int)
    (hB : 2 ^ 60 ≤ B.natAbs ∧ B.natAbs ≤ 2 ^ 61)
    (hR0 : R0.natAbs ≤ 2 ^ 30)
    (hE_eq : E_ex = 2 ^ 90 - B * R0) (hE_b : E_ex.natAbs ≤ 2 ^ 69)
    (hD_err : D_err.natAbs ≤ 3 * 2 ^ 120)
    (hY_err : Y_err.natAbs ≤ 2 ^ 30) :
    let Y_num : Int := R0 * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex + D_err) + Y_err * 2 ^ 120
    (B * Y_num - 2 ^ 270).natAbs ≤ 5 * B.natAbs * 2 ^ 150 := by
  intro Y_num
  have hcubic : B * (R0 * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex)) = 2 ^ 270 - E_ex * E_ex * E_ex := by
    have hBR : B * R0 = 2 ^ 90 - E_ex := by omega
    have h1 : B * (R0 * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex)) =
        (B * R0) * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex) := by grind
    rw [h1, hBR]; grind
  have hdiff : B * Y_num - 2 ^ 270 =
      -(E_ex * E_ex * E_ex) + B * R0 * D_err + B * Y_err * 2 ^ 120 := by
    dsimp only [Y_num]
    have h1 : B * (R0 * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex + D_err) + Y_err * 2 ^ 120) =
        B * (R0 * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex)) + B * R0 * D_err + B * Y_err * 2 ^ 120 := by grind
    rw [h1, hcubic]; grind
  have hE3 : (E_ex * E_ex * E_ex).natAbs ≤ 2 ^ 207 := by
    rw [Int.natAbs_mul, Int.natAbs_mul]
    have h1 := Nat.mul_le_mul (Nat.mul_le_mul hE_b hE_b) hE_b
    simpa using h1
  have hBR_b : (B * R0).natAbs ≤ B.natAbs * 2 ^ 30 := by
    rw [Int.natAbs_mul]; exact Nat.mul_le_mul_left _ hR0
  have hterm2 : (B * R0 * D_err).natAbs ≤ 3 * B.natAbs * 2 ^ 150 := by
    rw [Int.natAbs_mul]
    have := Nat.mul_le_mul hBR_b hD_err
    calc (B * R0).natAbs * D_err.natAbs ≤ (B.natAbs * 2 ^ 30) * (3 * 2 ^ 120) := this
      _ = 3 * B.natAbs * 2 ^ 150 := by omega
  have hterm3 : (B * Y_err * 2 ^ 120).natAbs ≤ B.natAbs * 2 ^ 150 := by
    rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow]
    have h2 : (2 : Int).natAbs = 2 := rfl
    rw [h2]
    have := Nat.mul_le_mul_left B.natAbs hY_err
    have := Nat.mul_le_mul_right (2 ^ 120) this
    calc B.natAbs * Y_err.natAbs * 2 ^ 120 ≤ B.natAbs * 2 ^ 30 * 2 ^ 120 := this
      _ = B.natAbs * (2 ^ 30 * 2 ^ 120) := Nat.mul_assoc _ _ _
      _ = B.natAbs * 2 ^ 150 := by rw [← Nat.pow_add]
  have hE3_B : (E_ex * E_ex * E_ex).natAbs ≤ B.natAbs * 2 ^ 147 := by
    have h1 : 2 ^ 207 = 2 ^ 60 * 2 ^ 147 := (Nat.pow_add 2 60 147).symm
    have h2 := Nat.mul_le_mul_right (2 ^ 147) hB.1
    omega
  rw [hdiff]
  have htri : ∀ x y z : Int, (x + y + z).natAbs ≤ x.natAbs + y.natAbs + z.natAbs := by
    intro x y z; omega
  have h1 := htri (-(E_ex * E_ex * E_ex)) (B * R0 * D_err) (B * Y_err * 2 ^ 120)
  rw [Int.natAbs_neg] at h1
  have h147 : B.natAbs * 2 ^ 147 ≤ B.natAbs * 2 ^ 150 :=
    Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide : 0 < 2) (by decide : 147 ≤ 150))
  omega

/-- Pure-integer accuracy proof for `ufp64RcpQ60` (no `BitVec` terms in scope). -/
private theorem rcp_q60_arith (B R0 eq60 etop sq dq60 Y : Int)
    (hb : 2 ^ 60 ≤ B.natAbs ∧ B.natAbs ≤ 2 ^ 61)
    (hr0_hi : R0.natAbs ≤ 2 ^ 30)
    (hE_b : (2 ^ 90 - B * R0).natAbs ≤ 2 ^ 69)
    (heq60 : eq60 = 2 ^ 60 - (B * R0) / 2 ^ 30)
    (hetop : etop = eq60 / 2 ^ 14)
    (hsq : sq = (etop * etop) / 2 ^ 32)
    (hdq60 : dq60 = eq60 + sq)
    (hY : Y = R0 * 2 ^ 30 + (R0 * dq60) / 2 ^ 30) :
    (B * Y - 2 ^ 120).natAbs ≤ 5 * B.natAbs ∧
    0 < B * Y ∧
    2 ^ 59 - 5 ≤ Y.natAbs ∧ Y.natAbs ≤ 2 ^ 60 + 5 := by
  let E_ex : Int := 2 ^ 90 - B * R0
  have heq60_E : (eq60 * 2 ^ 30 - E_ex).natAbs ≤ 2 ^ 30 := by dsimp only [E_ex]; rw [heq60]; omega
  have heq60_b : eq60.natAbs ≤ 2 ^ 39 + 1 := by omega
  have hetop_b : etop.natAbs ≤ 2 ^ 25 + 1 := by rw [hetop]; omega
  have hsq_err : (sq * 2 ^ 120 - E_ex * E_ex).natAbs ≤ 2 * 2 ^ 120 := by
    have hgap : (etop * 2 ^ 44 - E_ex).natAbs ≤ 2 ^ 44 + 2 ^ 30 := by rw [hetop]; omega
    have hsum : (etop * 2 ^ 44 + E_ex).natAbs ≤ 2 ^ 70 + 2 ^ 45 := by omega
    have hdiff_sq : (etop * etop * 2 ^ 88 - E_ex * E_ex).natAbs ≤
        (2 ^ 70 + 2 ^ 45) * (2 ^ 44 + 2 ^ 30) := by
      have hfac : etop * etop * 2 ^ 88 - E_ex * E_ex =
          (etop * 2 ^ 44 + E_ex) * (etop * 2 ^ 44 - E_ex) := by grind
      rw [hfac, Int.natAbs_mul]; exact Nat.mul_le_mul hsum hgap
    have hdiv_sq : (sq * 2 ^ 120 - etop * etop * 2 ^ 88).natAbs ≤ 2 ^ 120 := by
      rw [hsq]
      have hdm := Int.mul_ediv_add_emod (etop * etop) (2 ^ 32 : Int)
      have h1 : ((etop * etop) / 2 ^ 32) * 2 ^ 120 - etop * etop * 2 ^ 88 =
          -((etop * etop) % 2 ^ 32) * 2 ^ 88 := by grind
      have hm0 := Int.emod_nonneg (etop * etop) (by decide : (2 ^ 32 : Int) ≠ 0)
      have hm1 := Int.emod_lt_of_pos (etop * etop) (by decide : (0 : Int) < 2 ^ 32)
      rw [h1]; omega
    omega
  let D_err : Int := dq60 * 2 ^ 120 - (E_ex * 2 ^ 90 + E_ex * E_ex)
  let Y_err : Int := -((R0 * dq60) % 2 ^ 30)
  have hD_err_b : D_err.natAbs ≤ 3 * 2 ^ 120 := by
    have h1 : D_err = (eq60 * 2 ^ 30 - E_ex) * 2 ^ 90 + (sq * 2 ^ 120 - E_ex * E_ex) := by
      dsimp only [D_err]; rw [hdq60]; grind
    have h2 : ((eq60 * 2 ^ 30 - E_ex) * 2 ^ 90).natAbs ≤ 2 ^ 120 := by
      rw [Int.natAbs_mul, Int.natAbs_pow, show (2 : Int).natAbs = 2 from rfl]
      exact Nat.le_trans (Nat.mul_le_mul_right (2 ^ 90) heq60_E) (by rw [← Nat.pow_add]; exact Nat.le_refl _)
    rw [h1]; omega
  have hY_err_b : Y_err.natAbs ≤ 2 ^ 30 := by
    dsimp only [Y_err]
    have hm0 := Int.emod_nonneg (R0 * dq60) (by decide : (2 ^ 30 : Int) ≠ 0)
    have hm1 := Int.emod_lt_of_pos (R0 * dq60) (by decide : (0 : Int) < 2 ^ 30)
    omega
  have hY_num_eq : Y * 2 ^ 150 =
      R0 * (2 ^ 180 + E_ex * 2 ^ 90 + E_ex * E_ex + D_err) + Y_err * 2 ^ 120 := by
    have hdm := Int.mul_ediv_add_emod (R0 * dq60) (2 ^ 30 : Int)
    have h1 : ((R0 * dq60) / 2 ^ 30) * 2 ^ 150 = R0 * dq60 * 2 ^ 120 + Y_err * 2 ^ 120 := by
      dsimp only [Y_err]; grind
    rw [hY, Int.add_mul, h1]; dsimp only [D_err]; grind
  have hcb := rcp_cubic_int_bound B R0 E_ex D_err Y_err hb hr0_hi rfl hE_b hD_err_b hY_err_b
  dsimp only at hcb
  rw [← hY_num_eq] at hcb
  have hby_bound : (B * Y - 2 ^ 120).natAbs ≤ 5 * B.natAbs := by
    have hfac : B * (Y * 2 ^ 150) - 2 ^ 270 = (B * Y - 2 ^ 120) * 2 ^ 150 := by grind
    rw [hfac, Int.natAbs_mul, Int.natAbs_pow, show (2 : Int).natAbs = 2 from rfl] at hcb
    exact Nat.le_of_mul_le_mul_right hcb (Nat.two_pow_pos 150)
  have hby_pos : 0 < B * Y := by omega
  have hy_abs : 2 ^ 59 - 5 ≤ Y.natAbs ∧ Y.natAbs ≤ 2 ^ 60 + 5 := by
    have hprod_abs : (B * Y).natAbs = B.natAbs * Y.natAbs := Int.natAbs_mul _ _
    have hlo1 : 2 ^ 120 - 5 * B.natAbs ≤ B.natAbs * Y.natAbs := by omega
    have hhi1 : B.natAbs * Y.natAbs ≤ 2 ^ 120 + 5 * B.natAbs := by omega
    constructor
    · by_cases h : Y.natAbs < 2 ^ 59 - 5
      · exfalso
        have h1 : B.natAbs * Y.natAbs + 5 * B.natAbs = B.natAbs * (Y.natAbs + 5) := by grind
        have h2 : B.natAbs * (Y.natAbs + 5) < 2 ^ 61 * 2 ^ 59 := by
          have := Nat.mul_le_mul_right (Y.natAbs + 5) hb.2
          have := Nat.mul_lt_mul_of_pos_left (show Y.natAbs + 5 < 2 ^ 59 by omega) (Nat.two_pow_pos 61)
          omega
        omega
      · omega
    · by_cases h : 2 ^ 60 + 5 < Y.natAbs
      · exfalso
        have h1 : B.natAbs * (Y.natAbs - 5) ≥ 2 ^ 60 * (2 ^ 60 + 1) :=
          Nat.mul_le_mul hb.1 (by omega)
        have h2 : B.natAbs * (Y.natAbs - 5) + 5 * B.natAbs = B.natAbs * Y.natAbs := by
          rw [Nat.mul_comm 5 B.natAbs, ← Nat.mul_add]; congr 1; omega
        omega
      · omega
  exact ⟨hby_bound, hby_pos, hy_abs.1, hy_abs.2⟩

/-- Exact accuracy specification of `ufp64RcpQ60`: `|b * y - 2^120| ≤ 5 * |b|`
(so `|y - 2^120 / b| ≤ 5` units of Q60). -/
theorem ufp64RcpQ60_spec (b : BitVec 64) (r0 : BitVec 32)
    (hb : 2 ^ 60 ≤ b.toInt.natAbs ∧ b.toInt.natAbs ≤ 2 ^ 61)
    (hseed : RcpSeedValid b r0) :
    let y := ufp64RcpQ60 b r0
    (b.toInt * y.toInt - 2 ^ 120).natAbs ≤ 5 * b.toInt.natAbs ∧
    0 < b.toInt * y.toInt ∧
    2 ^ 59 - 5 ≤ y.toInt.natAbs ∧ y.toInt.natAbs ≤ 2 ^ 60 + 5 := by
  intro y
  rcases hseed with ⟨_, hr0_hi, _, hE_b⟩
  have hsmul : (smul62ByQ30 b r0).toInt = (b.toInt * r0.toInt) / 2 ^ 30 :=
    smul62ByQ30_exact b r0 hb.2 hr0_hi
  have h1_60 : (1#64 <<< 60).toInt = 2 ^ 60 := by decide
  have heq60_aux : ∀ p : Int, (2 ^ 90 - p).natAbs ≤ 2 ^ 69 →
      -(2 ^ 63 : Int) ≤ (2 ^ 60 : Int) - p / 2 ^ 30 ∧
      (2 ^ 60 : Int) - p / 2 ^ 30 < (2 ^ 63 : Int) ∧
      ((2 ^ 60 : Int) - p / 2 ^ 30).natAbs ≤ 2 ^ 39 + 1 ∧
      (((2 ^ 60 : Int) - p / 2 ^ 30) / 2 ^ 14).natAbs ≤ 2 ^ 25 + 1 := by
    intro p _; omega
  have haux1 := heq60_aux (b.toInt * r0.toInt) hE_b
  let e_q60 : BitVec 64 := (1#64 <<< 60) - smul62ByQ30 b r0
  have heq60_i : e_q60.toInt = 2 ^ 60 - (b.toInt * r0.toInt) / 2 ^ 30 := by
    dsimp only [e_q60]
    exact (bv64_sub_toInt (by rw [h1_60, hsmul]; exact haux1.1)
      (by rw [h1_60, hsmul]; exact haux1.2.1)).trans (by rw [h1_60, hsmul])
  have heq60_b : e_q60.toInt.natAbs ≤ 2 ^ 39 + 1 := by rw [heq60_i]; exact haux1.2.2.1
  let e_top : BitVec 32 := lo32 (e_q60.sshiftRight 14)
  have hetop_i : e_top.toInt = e_q60.toInt / 2 ^ 14 := by
    dsimp only [e_top]
    have hs : (e_q60.sshiftRight 14).toInt = e_q60.toInt / 2 ^ 14 := bv64_sshiftRight_toInt e_q60 14
    have hnat : ((lo32 (e_q60.sshiftRight 14)).toNat : Int) = (e_q60.sshiftRight 14).toInt % 2 ^ 32 := by
      rw [lo32_toNat]
      exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide : (2 ^ 32 : Int) ≠ 0))
    have hc := BitVec.toInt_eq_toNat_cond (lo32 (e_q60.sshiftRight 14))
    have hl := (lo32 (e_q60.sshiftRight 14)).isLt
    rw [hs] at hnat
    have haux : ∀ q : Int, ∀ x : Nat, q.natAbs ≤ 2 ^ 25 + 1 → x < 2 ^ 32 → (x : Int) = q % 2 ^ 32 →
        (if 2 * x < 2 ^ 32 then (x : Int) else (x : Int) - 2 ^ 32) = q := by
      intro q x _ _ _; split <;> omega
    have hq_b : (e_q60.toInt / 2 ^ 14).natAbs ≤ 2 ^ 25 + 1 := by rw [heq60_i]; exact haux1.2.2.2
    rw [hc]; exact haux _ _ hq_b hl hnat
  have hetop_b : e_top.toInt.natAbs ≤ 2 ^ 25 + 1 := by rw [hetop_i, heq60_i]; exact haux1.2.2.2
  let sq : BitVec 32 := mulHiS32 e_top e_top
  have hsq_i : sq.toInt = (e_top.toInt * e_top.toInt) / 2 ^ 32 := mulHiS32_toInt e_top e_top
  have hsq_b : 0 ≤ sq.toInt ∧ sq.toInt ≤ 2 ^ 19 := by
    have hsq_mul := int_bounds_of_natAbs_mul hetop_b hetop_b (by omega : (2 ^ 25 + 1) * (2 ^ 25 + 1) ≤ 2 ^ 51)
    have hnn : 0 ≤ e_top.toInt * e_top.toInt := by
      have : ∀ x : Int, 0 ≤ x * x := fun x => by
        by_cases h : 0 ≤ x
        · exact Int.mul_nonneg h h
        · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
      exact this _
    have haux : ∀ p : Int, 0 ≤ p → p ≤ (2 ^ 51 : Int) → 0 ≤ p / 2 ^ 32 ∧ p / 2 ^ 32 ≤ 2 ^ 19 := by
      intro p _ _; omega
    rw [hsq_i]
    exact haux _ hnn (by simpa [Int.natCast_pow] using hsq_mul.2)
  let d_q60 : BitVec 64 := e_q60 + sq.signExtend 64
  have hd_aux : ∀ e s : Int, e.natAbs ≤ 2 ^ 39 + 1 → 0 ≤ s → s ≤ 2 ^ 19 →
      -(2 ^ 63 : Int) ≤ e + s ∧ e + s < (2 ^ 63 : Int) ∧ (e + s).natAbs ≤ 2 ^ 40 ∧
      -(2 ^ 62 : Int) ≤ e + s ∧ e + s < (2 ^ 62 : Int) := by
    intro e s _ _ _; omega
  have hda := hd_aux e_q60.toInt sq.toInt heq60_b hsq_b.1 hsq_b.2
  have hd_i : d_q60.toInt = e_q60.toInt + sq.toInt := by
    dsimp only [d_q60]
    have hse := sext32to64_toInt sq
    exact (bv64_add_toInt (by rw [hse]; exact hda.1) (by rw [hse]; exact hda.2.1)).trans (by rw [hse])
  have hd_b : d_q60.toInt.natAbs ≤ 2 ^ 40 := by rw [hd_i]; exact hda.2.2.1
  have hsp := balancedSplit_spec d_q60 (by rw [hd_i]; exact hda.2.2.2.1) (by rw [hd_i]; exact hda.2.2.2.2)
  rcases hsp with ⟨hd_sp, hd0_lo, hd0_hi, _, _⟩
  let d0 := lo32 d_q60; let d1 := hi32 (d_q60 + 0x80000000#64)
  have hd1_b : d1.toInt.natAbs ≤ 2 ^ 9 := by
    have : ∀ x y z : Int, x.natAbs ≤ 2 ^ 40 → x = y * 2 ^ 32 + z → -(2 ^ 31 : Int) ≤ z → z < 2 ^ 31 → y.natAbs ≤ 2 ^ 9 := by
      intro x y z _ _ _ _; omega
    exact this _ _ _ hd_b hd_sp hd0_lo hd0_hi
  have hd0_b : d0.toInt.natAbs ≤ 2 ^ 31 := by
    have : ∀ z : Int, -(2 ^ 31 : Int) ≤ z → z < 2 ^ 31 → z.natAbs ≤ 2 ^ 31 := fun z _ _ => by omega
    exact this _ hd0_lo hd0_hi
  have hd1_aux : ∀ v : Int, v.natAbs ≤ 2 ^ 9 →
      -(2 ^ 31 : Int) ≤ v * 4 ∧ v * 4 < (2 ^ 31 : Int) ∧
      -(2 ^ 31 : Int) ≤ (2 ^ 30 : Int) + v * 4 ∧ (2 ^ 30 : Int) + v * 4 < (2 ^ 31 : Int) ∧
      ((2 ^ 30 : Int) + v * 4).natAbs ≤ 2 ^ 30 + 2 ^ 12 := by
    intro v _; omega
  have hd1a := hd1_aux d1.toInt hd1_b
  have hshl2 : (d1 <<< 2).toInt = d1.toInt * 4 :=
    bv32_shl_toInt (x := d1) (n := 2) hd1a.1 hd1a.2.1
  have h1_30 : (1#32 <<< 30).toInt = 2 ^ 30 := by decide
  have hfactor : ((1#32 <<< 30) + (d1 <<< 2)).toInt = 2 ^ 30 + d1.toInt * 4 := by
    exact (bv32_add_toInt (by rw [h1_30, hshl2]; exact hd1a.2.2.1)
      (by rw [h1_30, hshl2]; exact hd1a.2.2.2.1)).trans (by rw [h1_30, hshl2])
  have hy_exact : y.toInt = r0.toInt * 2 ^ 30 + (r0.toInt * d_q60.toInt) / 2 ^ 30 := by
    have hlo : (mulWideS32 r0 d0).toInt = r0.toInt * d0.toInt := mulWideS32_toInt r0 d0
    have hhi : (mulWideS32 r0 ((1#32 <<< 30) + (d1 <<< 2))).toInt =
        r0.toInt * (2 ^ 30 + d1.toInt * 4) := by
      rw [mulWideS32_toInt, hfactor]
    have hlo_b := int_bounds_of_natAbs_mul hr0_hi hd0_b (by rw [← Nat.pow_add]; exact Nat.le_refl _ : 2 ^ 30 * 2 ^ 31 ≤ 2 ^ 61)
    have hhi_b := int_bounds_of_natAbs_mul hr0_hi hd1a.2.2.2.2 (by omega : 2 ^ 30 * (2 ^ 30 + 2 ^ 12) ≤ 2 ^ 61)
    simp only [Int.natCast_pow, show ((2 : Nat) : Int) = 2 from rfl] at hlo_b hhi_b
    have hshr : ((mulWideS32 r0 d0).sshiftRight 30).toInt = (r0.toInt * d0.toInt) / 2 ^ 30 := by
      rw [bv64_sshiftRight_toInt, hlo]
    have hshr_b : -(2 ^ 31 : Int) ≤ (r0.toInt * d0.toInt) / 2 ^ 30 ∧ (r0.toInt * d0.toInt) / 2 ^ 30 ≤ 2 ^ 31 := by
      have : ∀ z : Int, -(2 ^ 61 : Int) ≤ z → z ≤ 2 ^ 61 → -(2 ^ 31 : Int) ≤ z / 2 ^ 30 ∧ z / 2 ^ 30 ≤ 2 ^ 31 := by
        intro z _ _; omega
      exact this _ hlo_b.1 hlo_b.2
    have hadd_aux : ∀ a b : Int, -(2 ^ 31 : Int) ≤ a → a ≤ 2 ^ 31 → -(2 ^ 61 : Int) ≤ b → b ≤ 2 ^ 61 →
        -(2 ^ 63 : Int) ≤ a + b ∧ a + b < 2 ^ 63 := by intro a b _ _ _ _; omega
    have hadd_b := hadd_aux _ _ hshr_b.1 hshr_b.2 hhi_b.1 hhi_b.2
    have hy_add : y.toInt = (r0.toInt * d0.toInt) / 2 ^ 30 + r0.toInt * (2 ^ 30 + d1.toInt * 4) := by
      have hy_def : y = (mulWideS32 r0 d0).sshiftRight 30 + mulWideS32 r0 ((1#32 <<< 30) + (d1 <<< 2)) := rfl
      rw [hy_def]
      exact (bv64_add_toInt (by rw [hshr, hhi]; exact hadd_b.1)
        (by rw [hshr, hhi]; exact hadd_b.2)).trans (by rw [hshr, hhi])
    rw [hy_add, hd_sp]
    have hrew : ∀ u v w : Int, u * (v * 2 ^ 32 + w) = (2 ^ 30 : Int) * (u * (v * 4)) + u * w := by
      intro u v w; grind
    rw [hrew, Int.mul_add_ediv_left _ _ (by decide : (2 ^ 30 : Int) ≠ 0)]
    have hfin : ∀ u v q : Int, q + u * (2 ^ 30 + v * 4) = u * 2 ^ 30 + (u * (v * 4) + q) := by
      intro u v q; grind
    exact hfin _ _ _
  exact rcp_q60_arith b.toInt r0.toInt e_q60.toInt e_top.toInt sq.toInt d_q60.toInt y.toInt
    hb hr0_hi hE_b heq60_i hetop_i hsq_i hd_i hy_exact

/-! ## Quotient no-tie lemma and `ufp64RoundQuotient` exactness -/

/-- A binary64 quotient `A / B` in `[1, 2]` never equals an exact half-ULP midpoint `(2Q + 1) / 2^53`:
`A * 2^(53 + k) = M_odd * B` with `M_odd` odd and `|M_odd| > 2^53` is impossible because
`gcd(|M_odd|, 2^(53 + k)) = 1` forces `|M_odd| ∣ |A|`, contradicting `0 < |A| ≤ 2^53 < |M_odd|`. -/
private theorem quotient_no_tie (A B M_odd : Int) (k : Nat)
    (hA : 0 < A.natAbs ∧ A.natAbs ≤ 2 ^ 53)
    (hodd : M_odd.natAbs % 2 = 1) (hM : 2 ^ 53 < M_odd.natAbs) :
    A * (2 ^ (53 + k) : Int) ≠ M_odd * B := by
  intro heq
  have habs := congrArg Int.natAbs heq
  rw [Int.natAbs_mul, Int.natAbs_mul] at habs
  have h2pow : (2 ^ (53 + k) : Int).natAbs = 2 ^ (53 + k) := by
    rw [Int.natAbs_pow]; rfl
  rw [h2pow] at habs
  have hcop : Nat.Coprime M_odd.natAbs (2 ^ (53 + k)) := by
    apply Nat.Coprime.pow_right
    have h2 : Nat.Coprime M_odd.natAbs 2 := by
      unfold Nat.Coprime
      have hg := Nat.gcd_dvd_right M_odd.natAbs 2
      have hgl := Nat.gcd_dvd_left M_odd.natAbs 2
      have hle : Nat.gcd M_odd.natAbs 2 ≤ 2 := Nat.le_of_dvd (by decide) hg
      have hne0 : Nat.gcd M_odd.natAbs 2 ≠ 0 := Nat.ne_of_gt (Nat.gcd_pos_of_pos_right _ (by decide))
      by_cases h2e : Nat.gcd M_odd.natAbs 2 = 2
      · rw [h2e] at hgl; omega
      · omega
    exact h2
  have hdvd_prod : M_odd.natAbs ∣ A.natAbs * 2 ^ (53 + k) := ⟨B.natAbs, habs⟩
  have hdvd_A : M_odd.natAbs ∣ A.natAbs := hcop.dvd_of_dvd_mul_right hdvd_prod
  have hle : M_odd.natAbs ≤ A.natAbs := Nat.le_of_dvd hA.1 hdvd_A
  omega

/-- Bit-level identities for `mid = (m &&& ~~~0xFF) ||| 0x80` and `r_m = (if above then mid + 128 else mid) &&& ~~~0xFF`. -/
theorem mid_bitvec_spec (m : BitVec 64)
    (hlo : -(2 ^ 62 : Int) ≤ m.toInt) (hhi : m.toInt < (2 ^ 62 : Int)) :
    let mid := (m &&& ~~~0xFF#64) ||| 0x80#64
    let lo_end := mid &&& ~~~0xFF#64
    let hi_end := (mid + 0x80#64) &&& ~~~0xFF#64
    mid.toInt = (m.toInt / 256) * 256 + 128 ∧
    (mid.sshiftRight 7).toInt = 2 * (m.toInt / 256) + 1 ∧
    lo_end.toInt = mid.toInt - 128 ∧ (lo_end &&& 0xFF#64) = 0#64 ∧
    hi_end.toInt = mid.toInt + 128 ∧ (hi_end &&& 0xFF#64) = 0#64 := by
  intro mid lo_end hi_end
  have hmask_nat : ∀ v : BitVec 64, (v &&& ~~~0xFF#64).toNat = (v.toNat / 256) * 256 := by
    intro v
    have hshift : (v &&& ~~~0xFF#64) = (v >>> 8) <<< 8 := by bv_decide
    rw [hshift, BitVec.toNat_shiftLeft, BitVec.toNat_ushiftRight,
        Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow]
    have hlt := v.isLt
    exact Nat.mod_eq_of_lt (by omega)
  have hmid_add : mid = (m &&& ~~~0xFF#64) + 0x80#64 := by
    dsimp only [mid]; bv_decide
  have hm_c := BitVec.toInt_eq_toNat_cond m; have hm_l := m.isLt
  have hbase_i : (m &&& ~~~0xFF#64).toInt = (m.toInt / 256) * 256 := by
    have hc := BitVec.toInt_eq_toNat_cond (m &&& ~~~0xFF#64)
    have hnat := hmask_nat m
    split at hm_c <;> split at hc <;> omega
  have h128 : (0x80#64).toInt = 128 := by decide
  have hmid_i : mid.toInt = (m.toInt / 256) * 256 + 128 := by
    rw [hmid_add]
    exact (bv64_add_toInt (by rw [hbase_i, h128]; omega) (by rw [hbase_i, h128]; omega)).trans
      (by rw [hbase_i, h128])
  have hmid_shr : (mid.sshiftRight 7).toInt = 2 * (m.toInt / 256) + 1 := by
    rw [bv64_sshiftRight_toInt, hmid_i]; omega
  have hlo_eq : lo_end = (m &&& ~~~0xFF#64) := by dsimp only [lo_end, mid]; bv_decide
  have hhi_eq : hi_end = (m &&& ~~~0xFF#64) + 0x100#64 := by dsimp only [hi_end, mid]; bv_decide
  have h256 : (0x100#64).toInt = 256 := by decide
  have hlo_i : lo_end.toInt = mid.toInt - 128 := by rw [hlo_eq, hbase_i, hmid_i]; omega
  have hhi_i : hi_end.toInt = mid.toInt + 128 := by
    rw [hhi_eq]
    have hsum : ((m &&& ~~~0xFF#64) + 0x100#64).toInt = (m &&& ~~~0xFF#64).toInt + (0x100#64).toInt :=
      bv64_add_toInt (by rw [hbase_i, h256]; omega) (by rw [hbase_i, h256]; omega)
    rw [hsum, hbase_i, h256, hmid_i]; omega
  have hlo_low : (lo_end &&& 0xFF#64) = 0#64 := by dsimp only [lo_end]; bv_decide
  have hhi_low : (hi_end &&& 0xFF#64) = 0#64 := by dsimp only [hi_end]; bv_decide
  exact ⟨hmid_i, hmid_shr, hlo_i, hlo_low, hhi_i, hhi_low⟩

/-- Exact mod-`2^64` remainder identity for `ufp64RoundQuotient`:
when `|a.m * 2^(45 + k) - (mid >> 7) * (b.m >> 8)| < 2^63`, the 64-bit subtraction
`num - (mid >> 7) * (b.m >> 8)` computes the EXACT signed remainder without wrapping. -/
private theorem roundQuotient_rem_exact (am bm mid : BitVec 64) (k : Nat) (hk : k ≤ 1)
    (hlo : -(2 ^ 63 : Int) ≤ am.toInt * (2 ^ (45 + k) : Int) - (mid.sshiftRight 7).toInt * (bm.sshiftRight 8).toInt)
    (hhi : am.toInt * (2 ^ (45 + k) : Int) - (mid.sshiftRight 7).toInt * (bm.sshiftRight 8).toInt < (2 ^ 63 : Int)) :
    let num : BitVec 64 := (((lo32 am) <<< (13 + k)).zeroExtend 64) <<< 32
    let rem : BitVec 64 := num - (mid.sshiftRight 7) * (bm.sshiftRight 8)
    rem.toInt = am.toInt * (2 ^ (45 + k) : Int) - (mid.sshiftRight 7).toInt * (bm.sshiftRight 8).toInt := by
  intro num rem
  have hnum_eq : num = am <<< (45 + k) := by
    dsimp only [num, lo32]
    rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl <;> bv_decide
  have hnum_mod : (num.toNat : Int) % 2 ^ 64 = (am.toInt * (2 ^ (45 + k) : Int)) % 2 ^ 64 := by
    rw [hnum_eq, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq, Int.natCast_emod,
        Int.natCast_mul, Int.natCast_pow, Int.natCast_pow]
    have h2c : ((2 : Nat) : Int) = 2 := rfl
    rw [h2c, Int.emod_emod]
    have ham_c := BitVec.toInt_eq_toNat_cond am
    split at ham_c
    · rw [ham_c]
    · have h1 : (am.toNat : Int) = am.toInt + 2 ^ 64 := by omega
      rw [h1, Int.add_mul, Int.add_mul_emod_self_left]
  let P : BitVec 64 := (mid.sshiftRight 7) * (bm.sshiftRight 8)
  have hP_mod : (P.toNat : Int) % 2 ^ 64 =
      ((mid.sshiftRight 7).toInt * (bm.sshiftRight 8).toInt) % 2 ^ 64 := by
    dsimp only [P]
    rw [BitVec.toNat_mul, Int.natCast_emod, Int.natCast_mul, Int.natCast_pow]
    have h2c : ((2 : Nat) : Int) = 2 := rfl
    rw [h2c, Int.emod_emod]
    have hc1 := BitVec.toInt_eq_toNat_cond (mid.sshiftRight 7)
    have hc2 := BitVec.toInt_eq_toNat_cond (bm.sshiftRight 8)
    have hm1 : ((mid.sshiftRight 7).toNat : Int) % 2 ^ 64 = (mid.sshiftRight 7).toInt % 2 ^ 64 := by
      split at hc1 <;> omega
    have hm2 : ((bm.sshiftRight 8).toNat : Int) % 2 ^ 64 = (bm.sshiftRight 8).toInt % 2 ^ 64 := by
      split at hc2 <;> omega
    rw [Int.mul_emod, hm1, hm2, ← Int.mul_emod]
  have hrem_mod : rem.toInt % 2 ^ 64 =
      (am.toInt * (2 ^ (45 + k) : Int) - (mid.sshiftRight 7).toInt * (bm.sshiftRight 8).toInt) % 2 ^ 64 := by
    have hrc := BitVec.toInt_eq_toNat_cond rem
    have hrl := rem.isLt
    have hrm : rem.toInt % 2 ^ 64 = (rem.toNat : Int) % 2 ^ 64 := by split at hrc <;> omega
    rw [hrm]
    have hsub_nat : (rem.toNat : Int) % 2 ^ 64 = ((num.toNat : Int) - (P.toNat : Int)) % 2 ^ 64 := by
      dsimp only [rem, P]
      rw [BitVec.toNat_sub]
      have hnl := num.isLt; have hpl := P.isLt
      omega
    rw [hsub_nat, Int.sub_emod, hnum_mod, hP_mod, ← Int.sub_emod]
  have ⟨hr0, hr1⟩ := bv64_toInt_bounds rem
  omega

private theorem r_ex_bounds (R_ex mid_i bm_i : Int) (q60 : Rat)
    (hbm : bm_i.natAbs ≤ 2 ^ 61)
    (hdist : (mid_i : Rat) - 256 < q60 ∧ q60 < (mid_i : Rat) + 256)
    (hR : (R_ex : Rat) = (q60 - (mid_i : Rat)) * ((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat))) :
    -(2 ^ 63 : Int) ≤ R_ex ∧ R_ex < (2 ^ 63 : Int) := by
  have hb_r : -((2 ^ 61 : Nat) : Rat) ≤ (bm_i : Rat) ∧ (bm_i : Rat) ≤ ((2 ^ 61 : Nat) : Rat) := by
    constructor
    · have := Rat.intCast_le_intCast.mpr (show -(2 ^ 61 : Int) ≤ bm_i by omega); simpa using this
    · have := Rat.intCast_le_intCast.mpr (show bm_i ≤ (2 ^ 61 : Int) by omega); simpa using this
  have h2 : -((2 ^ 46 : Nat) : Rat) ≤ (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat) ∧
      (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat) ≤ ((2 ^ 46 : Nat) : Rat) := by
    have hp : (0 : Rat) < ((2 ^ 15 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 15)
    have h15 : ((2 ^ 46 : Nat) : Rat) * ((2 ^ 15 : Nat) : Rat) = ((2 ^ 61 : Nat) : Rat) := by
      rw [← Rat.natCast_mul, ← Nat.pow_add]
    have hinv_pos : (0 : Rat) < (((2 ^ 15 : Nat) : Rat))⁻¹ := Rat.inv_pos.mpr hp
    have hne := Rat.ne_of_gt hp
    rw [Rat.div_def]
    constructor
    · have h1 := Rat.mul_le_mul_of_nonneg_right hb_r.1 (Rat.le_of_lt hinv_pos)
      rw [← h15] at h1
      have h2 : -(((2 ^ 46 : Nat) : Rat) * ((2 ^ 15 : Nat) : Rat)) * (((2 ^ 15 : Nat) : Rat))⁻¹ =
          -((2 ^ 46 : Nat) : Rat) := by
        rw [Rat.neg_mul, Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one]
      rwa [h2] at h1
    · have h1 := Rat.mul_le_mul_of_nonneg_right hb_r.2 (Rat.le_of_lt hinv_pos)
      rw [← h15, Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one] at h1
      exact h1
  have h1 : -256 < q60 - (mid_i : Rat) ∧ q60 - (mid_i : Rat) < 256 := by grind
  have h3lo : (-(2 ^ 63 : Int) : Rat) < -256 * ((2 ^ 46 : Nat) : Rat) := by
    rw [show ((2 ^ 46 : Nat) : Rat) = ((2 ^ 46 : Int) : Rat) from rfl,
        show (-256 : Rat) = ((-256 : Int) : Rat) from rfl, ← Rat.intCast_mul]
    exact Rat.intCast_lt_intCast.mpr (by decide)
  have h3hi : 256 * ((2 ^ 46 : Nat) : Rat) < ((2 ^ 63 : Int) : Rat) := by
    rw [show ((2 ^ 46 : Nat) : Rat) = ((2 ^ 46 : Int) : Rat) from rfl,
        show (256 : Rat) = ((256 : Int) : Rat) from rfl, ← Rat.intCast_mul]
    exact Rat.intCast_lt_intCast.mpr (by decide)
  have hR_lo : (-(2 ^ 63 : Int) : Rat) < (R_ex : Rat) := by
    rw [hR]
    by_cases hpos : 0 ≤ (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)
    · have ha := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt h1.1) hpos
      have hb := Rat.mul_le_mul_of_nonneg_left h2.2 (by decide : (0 : Rat) ≤ 256)
      grind
    · have hneg : 0 ≤ -((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)) := by grind
      have ha := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt h1.2) hneg
      have hb := Rat.mul_le_mul_of_nonneg_left (by grind : -((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)) ≤ ((2 ^ 46 : Nat) : Rat))
        (by decide : (0 : Rat) ≤ 256)
      grind
  have hR_hi : (R_ex : Rat) < ((2 ^ 63 : Int) : Rat) := by
    rw [hR]
    by_cases hpos : 0 ≤ (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)
    · have ha := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt h1.2) hpos
      have hb := Rat.mul_le_mul_of_nonneg_left h2.2 (by decide : (0 : Rat) ≤ 256)
      grind
    · have hneg : 0 ≤ -((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)) := by grind
      have ha := Rat.mul_le_mul_of_nonneg_right (by grind : -(q60 - (mid_i : Rat)) ≤ 256) hneg
      have hb := Rat.mul_le_mul_of_nonneg_left (by grind : -((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)) ≤ ((2 ^ 46 : Nat) : Rat))
        (by decide : (0 : Rat) ≤ 256)
      grind
  exact ⟨Int.le_of_lt (Rat.intCast_lt_intCast.mp hR_lo), Rat.intCast_lt_intCast.mp hR_hi⟩

private theorem above_iff_gt (R_ex mid_i bm_i : Int) (q60 : Rat)
    (hbm_ne : bm_i ≠ 0) (hR_ne : R_ex ≠ 0)
    (hR : (R_ex : Rat) = (q60 - (mid_i : Rat)) * ((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat))) :
    (!(decide (R_ex < 0) != decide (bm_i < 0))) = true ↔ (mid_i : Rat) < q60 := by
  have h215_pos : (0 : Rat) < ((2 ^ 15 : Nat) : Rat) := by decide
  by_cases hb_neg : bm_i < 0
  · have hb_rneg : (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat) < 0 := by
      have : (bm_i : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr hb_neg; simpa using this
      rw [Rat.div_def]
      have h1 := Rat.mul_pos (by grind : 0 < -(bm_i : Rat)) (Rat.inv_pos.mpr h215_pos)
      grind
    by_cases hR_neg : R_ex < 0
    · have hR_rneg : (R_ex : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr hR_neg; simpa using this
      rw [hR] at hR_rneg
      simp only [hb_neg, hR_neg, decide_true, bne_self_eq_false, Bool.not_false, true_iff]
      by_cases hgt : (mid_i : Rat) < q60
      · exact hgt
      · exfalso
        have := Rat.mul_nonneg (by grind : 0 ≤ -(q60 - (mid_i : Rat))) (by grind : 0 ≤ -((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)))
        grind
    · have hR_pos : 0 < R_ex := by omega
      have hR_rpos : 0 < (R_ex : Rat) := by have := Rat.intCast_lt_intCast.mpr hR_pos; simpa using this
      rw [hR] at hR_rpos
      simp only [hb_neg, hR_neg, decide_true, decide_false, Bool.false_bne, Bool.not_true,
        Bool.false_eq_true, false_iff]
      intro hgt
      have := Rat.mul_pos (by grind : 0 < q60 - (mid_i : Rat)) (by grind : 0 < -((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)))
      grind
  · have hb_pos : 0 < bm_i := by omega
    have hb_rpos : 0 < (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat) := by
      have : (0 : Rat) < (bm_i : Rat) := by have := Rat.intCast_lt_intCast.mpr hb_pos; simpa using this
      rw [Rat.div_def]; exact Rat.mul_pos this (Rat.inv_pos.mpr h215_pos)
    by_cases hR_neg : R_ex < 0
    · have hR_rneg : (R_ex : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr hR_neg; simpa using this
      rw [hR] at hR_rneg
      simp only [hb_neg, hR_neg, decide_false, decide_true, Bool.bne_false, Bool.not_true,
        Bool.false_eq_true, false_iff]
      intro hgt
      have := Rat.mul_pos (by grind : 0 < q60 - (mid_i : Rat)) hb_rpos
      grind
    · have hR_pos : 0 < R_ex := by omega
      have hR_rpos : 0 < (R_ex : Rat) := by have := Rat.intCast_lt_intCast.mpr hR_pos; simpa using this
      rw [hR] at hR_rpos
      simp only [hb_neg, hR_neg, decide_false, bne_self_eq_false, Bool.not_false, true_iff]
      by_cases hgt : (mid_i : Rat) < q60
      · exact hgt
      · exfalso
        have := Rat.mul_nonneg (by grind : 0 ≤ -(q60 - (mid_i : Rat))) (Rat.le_of_lt hb_rpos)
        grind

private theorem m_bounds_of_q60 (mi : Int) (q60 : Rat)
    (hq_range : ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
                (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat))
    (hm_err : (mi : Rat) - 128 < q60 ∧ q60 < (mi : Rat) + 128) :
    -(2 ^ 62 : Int) ≤ mi ∧ mi < (2 ^ 62 : Int) := by
  have hlo_r : (-((2 ^ 61 : Nat) : Rat) - 128) < (mi : Rat) := by grind
  have hhi_r : (mi : Rat) < ((2 ^ 61 : Nat) : Rat) + 128 := by grind
  have h61c : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 61 : Int) : Rat) := by
    rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 61
  have h1 : (-(2 ^ 62 : Int) : Rat) < (mi : Rat) := by
    have hle := Rat.intCast_le_intCast.mpr (by decide : -(2 ^ 62 : Int) ≤ -(2 ^ 61 : Int) - 128)
    rw [Rat.intCast_sub, Rat.intCast_neg (2 ^ 61 : Int), ← h61c] at hle
    grind
  have h2 : (mi : Rat) < ((2 ^ 62 : Int) : Rat) := by
    have hle := Rat.intCast_le_intCast.mpr (by decide : (2 ^ 61 : Int) + 128 ≤ (2 ^ 62 : Int))
    rw [Rat.intCast_add, ← h61c] at hle
    grind
  exact ⟨Int.le_of_lt (Rat.intCast_lt_intCast.mp h1), Rat.intCast_lt_intCast.mp h2⟩

private theorem mid_dist_of_m (mi mid_i : Int) (q60 : Rat)
    (hm_err : (mi : Rat) - 128 < q60 ∧ q60 < (mi : Rat) + 128)
    (hmid : mi - 128 ≤ mid_i ∧ mid_i ≤ mi + 128) :
    (mid_i : Rat) - 256 < q60 ∧ q60 < (mid_i : Rat) + 256 := by
  have h1r := Rat.intCast_le_intCast.mpr hmid.1
  have h2r := Rat.intCast_le_intCast.mpr hmid.2
  rw [Rat.intCast_sub] at h1r; rw [Rat.intCast_add] at h2r
  grind

private theorem r_ex_rat_identity (am bm mid_i mid7 bm8 : Int) (k : Nat)
    (hbm_ne : bm ≠ 0) (hmid7 : mid7 * 128 = mid_i) (hbm8 : bm8 * 256 = bm) :
    ((am * (2 ^ (45 + k) : Int) - mid7 * bm8 : Int) : Rat) =
    ((am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) - (mid_i : Rat)) *
    ((bm : Rat) / ((2 ^ 15 : Nat) : Rat)) := by
  have hb_ne : (bm : Rat) ≠ 0 := by intro h; exact hbm_ne (by exact_mod_cast h)
  have h215 : ((2 ^ 15 : Nat) : Rat) ≠ 0 := by decide
  have hpow : ((2 ^ (60 + k) : Nat) : Rat) = ((2 ^ (45 + k) : Nat) : Rat) * ((2 ^ 15 : Nat) : Rat) := by
    rw [← Rat.natCast_mul, ← Nat.pow_add]; congr 2; omega
  have hmid7r : (mid7 : Rat) * 128 = (mid_i : Rat) := by
    have := congrArg (fun z : Int => (z : Rat)) hmid7; simpa [Rat.intCast_mul] using this
  have hbm8r : (bm8 : Rat) * 256 = (bm : Rat) := by
    have := congrArg (fun z : Int => (z : Rat)) hbm8; simpa [Rat.intCast_mul] using this
  have h45c : ((2 ^ (45 + k) : Int) : Rat) = ((2 ^ (45 + k) : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  rw [Rat.intCast_sub, Rat.intCast_mul, Rat.intCast_mul, h45c, hpow]
  have h1 : (am : Rat) / (bm : Rat) *
      (((2 ^ (45 + k) : Nat) : Rat) * ((2 ^ 15 : Nat) : Rat)) * ((bm : Rat) / ((2 ^ 15 : Nat) : Rat)) =
      (am : Rat) * ((2 ^ (45 + k) : Nat) : Rat) := by
    have hrearr : (am : Rat) / (bm : Rat) *
        (((2 ^ (45 + k) : Nat) : Rat) * ((2 ^ 15 : Nat) : Rat)) * ((bm : Rat) / ((2 ^ 15 : Nat) : Rat)) =
        ((am : Rat) / (bm : Rat) * (bm : Rat)) *
        ((2 ^ (45 + k) : Nat) : Rat) * (((2 ^ 15 : Nat) : Rat) * (((2 ^ 15 : Nat) : Rat))⁻¹) := by
      rw [Rat.div_def (bm : Rat)]; grind
    rw [hrearr, Rat.div_mul_cancel hb_ne, Rat.mul_inv_cancel _ h215, Rat.mul_one]
  have h2 : (mid_i : Rat) * ((bm : Rat) / ((2 ^ 15 : Nat) : Rat)) = (mid7 : Rat) * (bm8 : Rat) := by
    rw [← hmid7r, ← hbm8r]
    have h128 : (128 : Rat) * 256 = ((2 ^ 15 : Nat) : Rat) := by
      show ((128 : Nat) : Rat) * ((256 : Nat) : Rat) = ((2 ^ 15 : Nat) : Rat)
      rw [← Rat.natCast_mul]
    have hrearr : (mid7 : Rat) * 128 * ((bm8 : Rat) * 256 / ((2 ^ 15 : Nat) : Rat)) =
        (mid7 : Rat) * (bm8 : Rat) * ((128 * 256) * (((2 ^ 15 : Nat) : Rat))⁻¹) := by
      rw [Rat.div_def]; grind
    rw [hrearr, h128, Rat.mul_inv_cancel _ h215, Rat.mul_one]
  grind

private theorem rm_bounds_of_q60 (rm_i : Int) (q60 : Rat)
    (h256 : 256 ∣ rm_i.natAbs)
    (hq_range : ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
                (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat))
    (hnear : (rm_i : Rat) - 128 < q60 ∧ q60 < (rm_i : Rat) + 128) :
    2 ^ 60 ≤ rm_i.natAbs ∧ rm_i.natAbs ≤ 2 ^ 61 ∧
    ((rm_i > 0 ∧ 0 < q60) ∨ (rm_i < 0 ∧ q60 < 0)) := by
  have h60c : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 60 : Int) : Rat) := by
    rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 60
  have h61c : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 61 : Int) : Rat) := by
    rw [Rat.intCast_pow]; exact Rat.natCast_pow 2 61
  by_cases hqn : q60 < 0
  · simp only [hqn, ↓reduceIte] at hq_range
    have h1 : (rm_i : Rat) < ((-(2 ^ 60 : Int) + 128 : Int) : Rat) := by
      rw [Rat.intCast_add, Rat.intCast_neg, ← h60c]; grind
    have h2 : ((-(2 ^ 61 : Int) - 128 : Int) : Rat) < (rm_i : Rat) := by
      rw [Rat.intCast_sub, Rat.intCast_neg, ← h61c]; grind
    have hi1 : rm_i < -(2 ^ 60 : Int) + 128 := Rat.intCast_lt_intCast.mp h1
    have hi2 : -(2 ^ 61 : Int) - 128 < rm_i := Rat.intCast_lt_intCast.mp h2
    exact ⟨by omega, by omega, Or.inr ⟨by omega, hqn⟩⟩
  · simp only [hqn, ↓reduceIte] at hq_range
    have hqp : 0 < q60 := by
      have : (0 : Rat) < ((2 ^ 60 : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos 60)
      grind
    have h1 : (((2 ^ 60 : Int) - 128 : Int) : Rat) < (rm_i : Rat) := by
      rw [Rat.intCast_sub, ← h60c]; grind
    have h2 : (rm_i : Rat) < (((2 ^ 61 : Int) + 128 : Int) : Rat) := by
      rw [Rat.intCast_add, ← h61c]; grind
    have hi1 : (2 ^ 60 : Int) - 128 < rm_i := Rat.intCast_lt_intCast.mp h1
    have hi2 : rm_i < (2 ^ 61 : Int) + 128 := Rat.intCast_lt_intCast.mp h2
    exact ⟨by omega, by omega, Or.inl ⟨by omega, hqp⟩⟩

private theorem roundBits_quotient_cond (rm_i : Int) (q60 : Rat) (e_r : Int)
    (hlo : 2 ^ 60 ≤ rm_i.natAbs) (hhi : rm_i.natAbs ≤ 2 ^ 61) (h256 : 256 ∣ rm_i.natAbs)
    (hq_range : ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
                (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat))
    (hnear : (rm_i : Rat) - 128 < q60 ∧ q60 < (rm_i : Rat) + 128)
    (hsign_q : (rm_i > 0 ∧ 0 < q60) ∨ (rm_i < 0 ∧ q60 < 0)) :
    ((rm_i > 0 ∧ 0 < (q60 / 256) * (2 : Rat) ^ (e_r - 52)) ∨
     (rm_i < 0 ∧ (q60 / 256) * (2 : Rat) ^ (e_r - 52) < 0)) ∧
    let S := rm_i.natAbs / 256
    let x := (if (q60 / 256) * (2 : Rat) ^ (e_r - 52) < 0
              then -((q60 / 256) * (2 : Rat) ^ (e_r - 52))
              else (q60 / 256) * (2 : Rat) ^ (e_r - 52)) / (2 : Rat) ^ (e_r - 52)
    if S < 2 ^ 53 then
      RoundInterval.NearEven x S ∧ (S = 2 ^ 52 → ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ x)
    else
      ((2 ^ 53 : Nat) : Rat) - 1 / 2 ≤ x ∧ x ≤ ((2 ^ 53 : Nat) : Rat) + 1 := by
  have hpow_pos : (0 : Rat) < (2 : Rat) ^ (e_r - 52) := RoundInterval.zpow_pos' (by decide) _
  have hpow_ne := Rat.ne_of_gt hpow_pos
  have hsign : (rm_i > 0 ∧ 0 < (q60 / 256) * (2 : Rat) ^ (e_r - 52)) ∨
      (rm_i < 0 ∧ (q60 / 256) * (2 : Rat) ^ (e_r - 52) < 0) := by
    rcases hsign_q with ⟨hp, hqp⟩ | ⟨hn, hqn⟩
    · exact Or.inl ⟨hp, Rat.mul_pos (by grind) hpow_pos⟩
    · exact Or.inr ⟨hn, by have := Rat.mul_pos (by grind : 0 < -(q60 / 256)) hpow_pos; grind⟩
  refine ⟨hsign, ?_⟩
  intro S x
  have hx_eq : x = (if q60 < 0 then -q60 else q60) / 256 := by
    dsimp only [x]
    rcases hsign_q with ⟨_, hqp⟩ | ⟨_, hqn⟩
    · have h1 : ¬((q60 / 256) * (2 : Rat) ^ (e_r - 52) < 0) := by
        have := Rat.mul_pos (by grind : 0 < q60 / 256) hpow_pos; grind
      have h2 : ¬(q60 < 0) := by grind
      rw [ite_eq_right h1, ite_eq_right h2, Rat.mul_div_cancel hpow_ne]
    · have h1 : (q60 / 256) * (2 : Rat) ^ (e_r - 52) < 0 := by
        have := Rat.mul_pos (by grind : 0 < -(q60 / 256)) hpow_pos; grind
      rw [ite_eq_left h1, ite_eq_left hqn]
      have hneg : -((q60 / 256) * (2 : Rat) ^ (e_r - 52)) = ((-q60) / 256) * (2 : Rat) ^ (e_r - 52) := by grind
      rw [hneg, Rat.mul_div_cancel hpow_ne]
  rw [hx_eq]
  have hS_rat : (S : Rat) = (if rm_i < 0 then -(rm_i : Rat) else (rm_i : Rat)) / 256 := by
    have hmul : (S : Int) * 256 = (rm_i.natAbs : Int) := by dsimp only [S]; omega
    have h1 : (S : Rat) * 256 = (rm_i.natAbs : Rat) := by
      have := congrArg (fun z : Int => (z : Rat)) hmul
      simpa [Rat.intCast_mul, Rat.intCast_natCast] using this
    have h2 : (rm_i.natAbs : Rat) = if rm_i < 0 then -(rm_i : Rat) else (rm_i : Rat) := by
      by_cases hn : rm_i < 0
      · simp only [hn, ↓reduceIte]
        have : (rm_i.natAbs : Int) = -rm_i := by omega
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      · simp only [hn, ↓reduceIte]
        have : (rm_i.natAbs : Int) = rm_i := by omega
        rw [← Rat.intCast_natCast, this]
    rw [h2] at h1; grind
  have hx_near : (S : Rat) - 1 / 2 < (if q60 < 0 then -q60 else q60) / 256 ∧
      (if q60 < 0 then -q60 else q60) / 256 < (S : Rat) + 1 / 2 := by
    rw [hS_rat]
    rcases hsign_q with ⟨hp, hqp⟩ | ⟨hn, hqn⟩
    · simp only [show ¬(rm_i < 0) by omega, show ¬(q60 < 0) by grind, ↓reduceIte]; grind
    · simp only [hn, hqn, ↓reduceIte]; grind
  have hx_ge52 : ((2 ^ 52 : Nat) : Rat) - 1 / 4 ≤ (if q60 < 0 then -q60 else q60) / 256 := by
    have h1 : ((2 ^ 60 : Nat) : Rat) = ((2 ^ 52 : Nat) : Rat) * 256 := by
      rw [show (60 : Nat) = 52 + 8 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl
    grind
  by_cases hSlt : S < 2 ^ 53
  · rw [ite_eq_left hSlt]
    exact ⟨Or.inl hx_near, fun _ => hx_ge52⟩
  · rw [ite_eq_right hSlt]
    have hSeq : S = 2 ^ 53 := by dsimp only [S]; omega
    have h61 : ((2 ^ 61 : Nat) : Rat) = ((2 ^ 53 : Nat) : Rat) * 256 := by
      rw [show (61 : Nat) = 53 + 8 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl
    refine ⟨?_, ?_⟩
    · rw [← hSeq]; exact Rat.le_of_lt hx_near.1
    · have hle := hq_range.2
      rw [h61] at hle
      have hpos : (0 : Rat) < 256 := by decide
      have hinv := Rat.inv_pos.mpr hpos
      have h1 := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt hinv)
      rw [Rat.div_def]
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by decide : (256 : Rat) ≠ 0), Rat.mul_one] at h1
      grind

private theorem q_div_eq_q60 (am bm ea eb : Int) (k : Nat) (hbm_ne : bm ≠ 0) :
    ((am : Rat) * (2 : Rat) ^ (ea - 60)) / ((bm : Rat) * (2 : Rat) ^ (eb - 60)) =
    (((am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)) / 256) *
    (2 : Rat) ^ (ea - eb - (k : Int) - 52) := by
  have hpow_div : (2 : Rat) ^ (ea - 60) / (2 : Rat) ^ (eb - 60) =
      ((2 ^ (60 + k) : Nat) : Rat) / 256 * (2 : Rat) ^ (ea - eb - (k : Int) - 52) := by
    have hexp : (ea - 60) - (eb - 60) = ((52 + k : Nat) : Int) + (ea - eb - (k : Int) - 52) := by omega
    rw [← RoundInterval.zpow_sub' (by decide), hexp, RoundInterval.zpow_add' (by decide),
        show (2 : Rat) = ((2 : Nat) : Rat) from rfl, RoundInterval.zpow_natCast']
    have h8 : ((2 ^ (60 + k) : Nat) : Rat) = ((2 ^ (52 + k) : Nat) : Rat) * 256 := by
      have h1 : 60 + k = (52 + k) + 8 := by omega
      rw [h1, Nat.pow_add, Rat.natCast_mul]; rfl
    rw [h8, Rat.mul_div_cancel (by decide : (256 : Rat) ≠ 0)]
  have hrearr : ((am : Rat) * (2 : Rat) ^ (ea - 60)) / ((bm : Rat) * (2 : Rat) ^ (eb - 60)) =
      ((am : Rat) / (bm : Rat)) * ((2 : Rat) ^ (ea - 60) / (2 : Rat) ^ (eb - 60)) := by
    simp only [Rat.div_def]
    have h2ne : (2 : Rat) ^ (eb - 60) ≠ 0 := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide) _)
    have hbne : (bm : Rat) ≠ 0 := by intro h; exact hbm_ne (by exact_mod_cast h)
    have hinv : ((bm : Rat) * (2 : Rat) ^ (eb - 60))⁻¹ =
        (bm : Rat)⁻¹ * ((2 : Rat) ^ (eb - 60))⁻¹ := by
      have hprod : ((bm : Rat) * (2 : Rat) ^ (eb - 60)) *
          ((bm : Rat)⁻¹ * ((2 : Rat) ^ (eb - 60))⁻¹) = 1 := by
        have h1 : ((bm : Rat) * (2 : Rat) ^ (eb - 60)) *
            ((bm : Rat)⁻¹ * ((2 : Rat) ^ (eb - 60))⁻¹) =
            ((bm : Rat) * (bm : Rat)⁻¹) *
            ((2 : Rat) ^ (eb - 60) * ((2 : Rat) ^ (eb - 60))⁻¹) := by grind
        rw [h1, Rat.mul_inv_cancel _ hbne, Rat.mul_inv_cancel _ h2ne]; exact Rat.mul_one 1
      have hmul_ne : (bm : Rat) * (2 : Rat) ^ (eb - 60) ≠ 0 := by grind
      have h := congrArg (((bm : Rat) * (2 : Rat) ^ (eb - 60))⁻¹ * ·) hprod
      simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ hmul_ne, Rat.one_mul, Rat.mul_one] using h.symm
    rw [hinv]; grind
  rw [hrearr, hpow_div]; grind

private theorem mid_abs_of_R0 (mid_i bm_i R_ex : Int) (q60 : Rat)
    (hbm_ne : bm_i ≠ 0) (h0 : R_ex = 0)
    (hR : (R_ex : Rat) = (q60 - (mid_i : Rat)) * ((bm_i : Rat) / ((2 ^ 15 : Nat) : Rat)))
    (hq_range : ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
                (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat)) :
    2 ^ 60 ≤ mid_i.natAbs ∧ mid_i.natAbs ≤ 2 ^ 61 := by
  have hq_eq_mid : q60 = (mid_i : Rat) := by
    have h0r : (R_ex : Rat) = 0 := by rw [h0]; rfl
    rw [hR] at h0r
    have hb_ne : (bm_i : Rat) / ((2 ^ 15 : Nat) : Rat) ≠ 0 := by
      have h1 : (bm_i : Rat) ≠ 0 := by intro h; exact hbm_ne (by exact_mod_cast h)
      have h2 : ((2 ^ 15 : Nat) : Rat) ≠ 0 := by decide
      grind
    grind
  rw [hq_eq_mid] at hq_range
  have h1 : (2 ^ 60 : Int) ≤ (mid_i.natAbs : Int) := by
    by_cases hn : mid_i < 0
    · have hneg : (mid_i : Rat) < 0 := by
        have := Rat.intCast_lt_intCast.mpr hn; simpa using this
      simp only [hneg, ↓reduceIte] at hq_range
      have := Rat.intCast_le_intCast.mp (show ((2 ^ 60 : Int) : Rat) ≤ ((-mid_i : Int) : Rat) by
        rw [Rat.intCast_neg]; exact hq_range.1)
      omega
    · have hnn : ¬((mid_i : Rat) < 0) := by
        have := Rat.intCast_le_intCast.mpr (show (0 : Int) ≤ mid_i by omega); grind
      simp only [hnn, ↓reduceIte] at hq_range
      have := Rat.intCast_le_intCast.mp (show ((2 ^ 60 : Int) : Rat) ≤ (mid_i : Rat) from hq_range.1)
      omega
  have h2 : (mid_i.natAbs : Int) ≤ (2 ^ 61 : Int) := by
    by_cases hn : mid_i < 0
    · have hneg : (mid_i : Rat) < 0 := by
        have := Rat.intCast_lt_intCast.mpr hn; simpa using this
      simp only [hneg, ↓reduceIte] at hq_range
      have := Rat.intCast_le_intCast.mp (show ((-mid_i : Int) : Rat) ≤ ((2 ^ 61 : Int) : Rat) by
        rw [Rat.intCast_neg]; exact hq_range.2)
      omega
    · have hnn : ¬((mid_i : Rat) < 0) := by
        have := Rat.intCast_le_intCast.mpr (show (0 : Int) ≤ mid_i by omega); grind
      simp only [hnn, ↓reduceIte] at hq_range
      have := Rat.intCast_le_intCast.mp (show (mid_i : Rat) ≤ ((2 ^ 61 : Int) : Rat) from hq_range.2)
      omega
  omega

/-- Pure-rational core of `ufp64RoundQuotient`: given a quotient estimate `m` within `< 1/2 ULP`
(`128` units) of `q_60 = (a.m / b.m) * 2^(60 + k)` with `2^60 ≤ |q_60| ≤ 2^61` and `-1022 < e < 1022`,
`ufp64RoundQuotient` (fast path) produces a `Valid` `Ufp64` bit-exact against `roundBits`. -/
private theorem roundQuotient_fast_core (m : BitVec 64) (k : Nat) (ea eb : Int) (a b : Ufp64)
    (ha : a.Valid) (hb : b.Valid) (hae : a.exp = .finite ea) (hbe : b.exp = .finite eb)
    (hk : k ≤ 1) (he_lo : -1022 < ea - eb - (k : Int)) (he_hi : ea - eb - (k : Int) < 1022)
    (hq_range : let q60 : Rat := (a.m.toInt : Rat) / (b.m.toInt : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
                ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
                (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat))
    (hm_err : let q60 : Rat := (a.m.toInt : Rat) / (b.m.toInt : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
              (m.toInt : Rat) - 128 < q60 ∧ q60 < (m.toInt : Rat) + 128) :
    let mid := (m &&& ~~~0xFF#64) ||| 0x80#64
    let num : BitVec 64 := (((lo32 a.m) <<< (13 + k)).zeroExtend 64) <<< 32
    let rem := num - (mid.sshiftRight 7) * (b.m.sshiftRight 8)
    let above := !((rem ^^^ b.m).msb)
    let r : Ufp64 := ⟨(if above then mid + 0x80#64 else mid) &&& ~~~0xFF#64, .finite (ea - eb - (k : Int))⟩
    r.Valid ∧
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      ((decode (f := Format.binary64) (ufp64ToDouble a)).rat /
       (decode (f := Format.binary64) (ufp64ToDouble b)).rat)).1 = ufp64ToDouble r := by
  intro mid num rem above r
  have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v
  have hb_v := hb; unfold Ufp64.Valid at hb_v; rw [hbe] at hb_v
  rcases ha_v with ⟨ha_lo, ha_hi, ha_low, _, _, _, _⟩
  rcases hb_v with ⟨hb_lo, hb_hi, hb_low, _, _, _, _⟩
  have ha_256 : 256 ∣ a.m.toInt.natAbs := (ufp64_low8_zero_iff a.m).mp ha_low
  have hb_256 : 256 ∣ b.m.toInt.natAbs := (ufp64_low8_zero_iff b.m).mp hb_low
  let q60 : Rat := (a.m.toInt : Rat) / (b.m.toInt : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
  have hm_b : -(2 ^ 62 : Int) ≤ m.toInt ∧ m.toInt < (2 ^ 62 : Int) :=
    m_bounds_of_q60 m.toInt q60 hq_range hm_err
  have hmid := mid_bitvec_spec m hm_b.1 hm_b.2
  rcases hmid with ⟨hmid_i, hmid_shr, hlo_i, hlo_low, hhi_i, hhi_low⟩
  have hmid_dist : (mid.toInt : Rat) - 256 < q60 ∧ q60 < (mid.toInt : Rat) + 256 :=
    mid_dist_of_m m.toInt mid.toInt q60 hm_err (by rw [hmid_i]; omega)
  have hb_shr8 : (b.m.sshiftRight 8).toInt = b.m.toInt / 256 := bv64_sshiftRight_toInt b.m 8
  have hb_mul256 : (b.m.sshiftRight 8).toInt * 256 = b.m.toInt := by rw [hb_shr8]; omega
  have ha_mul256 : (a.m.toInt / 256) * 256 = a.m.toInt := by omega
  have hmid7_eq : (mid.sshiftRight 7).toInt * 128 = mid.toInt := by rw [hmid_shr, hmid_i]; omega
  let R_ex : Int := a.m.toInt * (2 ^ (45 + k) : Int) - (mid.sshiftRight 7).toInt * (b.m.sshiftRight 8).toInt
  have hR_rat : (R_ex : Rat) = (q60 - (mid.toInt : Rat)) * ((b.m.toInt : Rat) / ((2 ^ 15 : Nat) : Rat)) :=
    r_ex_rat_identity a.m.toInt b.m.toInt mid.toInt (mid.sshiftRight 7).toInt (b.m.sshiftRight 8).toInt k
      (by omega) hmid7_eq hb_mul256
  have hR_b : -(2 ^ 63 : Int) ≤ R_ex ∧ R_ex < (2 ^ 63 : Int) :=
    r_ex_bounds R_ex mid.toInt b.m.toInt q60 hb_hi hmid_dist hR_rat
  have hrem_eq : rem.toInt = R_ex := roundQuotient_rem_exact a.m b.m mid k hk hR_b.1 hR_b.2
  have hR_ne0 : R_ex ≠ 0 := by
    intro h0
    have hmid_abs := mid_abs_of_R0 mid.toInt b.m.toInt R_ex q60 (by omega) h0 hR_rat hq_range
    have hM_gt : 2 ^ 53 < (mid.sshiftRight 7).toInt.natAbs := by
      rw [hmid_shr]; rw [hmid_i] at hmid_abs; omega
    have hM_odd : (mid.sshiftRight 7).toInt.natAbs % 2 = 1 := by rw [hmid_shr]; omega
    have hA_b : 0 < (a.m.toInt / 256).natAbs ∧ (a.m.toInt / 256).natAbs ≤ 2 ^ 53 := by omega
    have hdiv_eq : (a.m.toInt / 256) * (2 ^ (53 + k) : Int) = (mid.sshiftRight 7).toInt * (b.m.sshiftRight 8).toInt := by
      have hpow : (2 ^ (53 + k) : Int) = 256 * (2 ^ (45 + k) : Int) := by
        have h1 : 53 + k = 8 + (45 + k) := by omega
        rw [h1, Int.pow_add]; rfl
      rw [hpow, ← Int.mul_assoc, ha_mul256]
      dsimp only [R_ex] at h0; omega
    exact quotient_no_tie (a.m.toInt / 256) (b.m.sshiftRight 8).toInt (mid.sshiftRight 7).toInt k
      hA_b hM_odd hM_gt hdiv_eq
  have habove_iff : above = true ↔ (mid.toInt : Rat) < q60 := by
    have hmsb_xor : (rem ^^^ b.m).msb = (rem.msb != b.m.msb) := BitVec.msb_xor
    have hrem_msb : rem.msb = decide (R_ex < 0) := by rw [BitVec.msb_eq_toInt, hrem_eq]
    have hb_msb : b.m.msb = decide (b.m.toInt < 0) := BitVec.msb_eq_toInt
    dsimp only [above]
    rw [hmsb_xor, hrem_msb, hb_msb]
    exact above_iff_gt R_ex mid.toInt b.m.toInt q60 (by omega) hR_ne0 hR_rat
  have hrm_prop : (r.m.toInt : Rat) - 128 < q60 ∧ q60 < (r.m.toInt : Rat) + 128 ∧
      (r.m &&& 0xFF#64) = 0#64 := by
    dsimp only [r]
    by_cases hab : above = true
    · simp only [hab, ↓reduceIte]
      have hgt : (mid.toInt : Rat) < q60 := habove_iff.mp hab
      have h1 : (((mid + 0x80#64) &&& ~~~0xFF#64).toInt : Rat) = (mid.toInt : Rat) + 128 := by
        rw [hhi_i, Rat.intCast_add]; rfl
      rw [h1]
      have haux : ∀ a b : Rat, a < b → b < a + 256 → (a + 128) - 128 < b ∧ b < (a + 128) + 128 := by
        intro a b _ _; grind
      have := haux (mid.toInt : Rat) q60 hgt hmid_dist.2
      exact ⟨this.1, this.2, hhi_low⟩
    · have hab_f : above = false := Bool.eq_false_iff.mpr hab
      simp only [hab_f, Bool.false_eq_true, ↓reduceIte]
      have hlt : q60 < (mid.toInt : Rat) := by
        have hle : ¬((mid.toInt : Rat) < q60) := fun h => hab (habove_iff.mpr h)
        have hne : q60 ≠ (mid.toInt : Rat) := by
          intro h; apply hR_ne0
          have h0r : (R_ex : Rat) = 0 := by
            rw [hR_rat, h]
            have : ∀ a b : Rat, (a - a) * b = 0 := by intro a b; grind
            exact this _ _
          exact_mod_cast h0r
        have : ∀ a b : Rat, ¬(a < b) → b ≠ a → b < a := by intro a b _ _; grind
        exact this _ _ hle hne
      have h1 : ((mid &&& ~~~0xFF#64).toInt : Rat) = (mid.toInt : Rat) - 128 := by
        rw [hlo_i, Rat.intCast_sub]; rfl
      rw [h1]
      have haux : ∀ a b : Rat, a - 256 < b → b < a → (a - 128) - 128 < b ∧ b < (a - 128) + 128 := by
        intro a b _ _; grind
      have := haux (mid.toInt : Rat) q60 hmid_dist.1 hlt
      exact ⟨this.1, this.2, hlo_low⟩
  have hrm_256 : 256 ∣ r.m.toInt.natAbs := (ufp64_low8_zero_iff r.m).mp hrm_prop.2.2
  have hrm_bounds := rm_bounds_of_q60 r.m.toInt q60 hrm_256 hq_range ⟨hrm_prop.1, hrm_prop.2.1⟩
  have hr_valid : r.Valid := by
    unfold Ufp64.Valid; dsimp only [r]
    exact ⟨hrm_bounds.1, hrm_bounds.2.1, hrm_prop.2.2, by omega, by omega, fun h => by omega, fun h => by omega⟩
  refine ⟨hr_valid, ?_⟩
  let e_r : Int := ea - eb - (k : Int)
  have hq_div_eq : (decode (f := Format.binary64) (ufp64ToDouble a)).rat /
      (decode (f := Format.binary64) (ufp64ToDouble b)).rat =
      (q60 / 256) * (2 : Rat) ^ (e_r - 52) := by
    rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe]
    exact q_div_eq_q60 a.m.toInt b.m.toInt ea eb k (by omega)
  rw [hq_div_eq]
  have hcond := roundBits_quotient_cond r.m.toInt q60 (ea - eb - (k : Int)) hrm_bounds.1 hrm_bounds.2.1 hrm_256
    hq_range ⟨hrm_prop.1, hrm_prop.2.1⟩ hrm_bounds.2.2
  exact roundBits_ufp64 (m := r.m) (e := ea - eb - (k : Int))
    (q := (q60 / 256) * (2 : Rat) ^ (ea - eb - (k : Int) - 52))
    hrm_bounds.1 hrm_bounds.2.1 hrm_prop.2.2 (by omega) (by omega) hcond.1 hcond.2

/-! ## IEEEFloat `Spec.div` finite reduction helper -/

private theorem spec_div_finite {P : Policy} (hP : StdPolicy P)
    {a b : Ufp64} {ea eb : Int} (ha : a.Valid) (hb : b.Valid)
    (hae : a.exp = .finite ea) (hbe : b.exp = .finite eb) :
    (Spec.div P Format.binary64 .nearestEven (ufp64ToDouble a) (ufp64ToDouble b)).1 =
    (IEEEFloat.roundBits Format.binary64 .nearestEven
      ((decode (f := Format.binary64) (ufp64ToDouble a)).rat /
       (decode (f := Format.binary64) (ufp64ToDouble b)).rat)).1 := by
  have ha_f := ufp64ToDouble_finite_isFinite ha hae
  have hb_f := ufp64ToDouble_finite_isFinite hb hbe
  have ha_nn := Spec.isNaN_of_isFinite ha_f.1
  have hb_nn := Spec.isNaN_of_isFinite hb_f.1
  have hdec_a : ∃ sa bea ma, decode (f := Format.binary64) (ufp64ToDouble a) = .finite sa bea ma := by
    unfold Bits.isFinite Value.isFinite at ha_f
    cases hd : decode (f := Format.binary64) (ufp64ToDouble a) with
    | finite s be m => exact ⟨s, be, m, rfl⟩
    | inf _ => rw [hd] at ha_f; cases ha_f.1
    | nan _ _ => rw [hd] at ha_f; cases ha_f.1
  have hdec_b : ∃ sb beb mb, decode (f := Format.binary64) (ufp64ToDouble b) = .finite sb beb mb := by
    unfold Bits.isFinite Value.isFinite at hb_f
    cases hd : decode (f := Format.binary64) (ufp64ToDouble b) with
    | finite s be m => exact ⟨s, be, m, rfl⟩
    | inf _ => rw [hd] at hb_f; cases hb_f.1
    | nan _ _ => rw [hd] at hb_f; cases hb_f.1
  have hq_nz : (decode (f := Format.binary64) (ufp64ToDouble a)).rat /
      (decode (f := Format.binary64) (ufp64ToDouble b)).rat ≠ 0 := by
    rw [ufp64ToDouble_rat ha hae, ufp64ToDouble_rat hb hbe]
    have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
    have hb_v := hb; unfold Ufp64.Valid at hb_v; rw [hbe] at hb_v; dsimp only at hb_v
    have ham_ne : (a.m.toInt : Rat) ≠ 0 := by
      intro h; exact (by omega : a.m.toInt ≠ 0) (by exact_mod_cast h)
    have hbm_ne : (b.m.toInt : Rat) ≠ 0 := by
      intro h; exact (by omega : b.m.toInt ≠ 0) (by exact_mod_cast h)
    have hpa := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (ea - 60))
    have hpb := Rat.ne_of_gt (RoundInterval.zpow_pos' (by decide : (0 : Rat) < 2) (eb - 60))
    grind
  rcases hdec_a with ⟨sa, bea, ma, hda⟩
  rcases hdec_b with ⟨sb, beb, mb, hdb⟩
  unfold Spec.div Policy.unpack2
  rw [hP.no_flush_in]
  dsimp only
  rw [hP.nan_lawful.nan2_none _ _ ha_nn hb_nn]
  dsimp only
  simp only [hda, hdb]
  have hbz : (Value.finite sb beb mb : Value Format.binary64).isZero = false := by
    have := hb_f.2.1; unfold Bits.isZero at this; rwa [hdb] at this
  simp only [hbz, Bool.false_eq_true, ↓reduceIte]
  rw [stdPolicy_finite_fst hP _ _, ← hda, ← hdb, ite_eq_right hq_nz]

/-! ## Pure arithmetic helpers for `ufp64Rcp_spec` and `ufp64Div_spec` -/

private theorem rcp_q60_range_arith (bm y_i : Int) (k : Nat)
    (hb_lo : 2 ^ 60 ≤ bm.natAbs) (hb_hi : bm.natAbs ≤ 2 ^ 61) (hb_256 : 256 ∣ bm.natAbs)
    (hy_err : (bm * y_i - 2 ^ 120).natAbs ≤ 5 * bm.natAbs)
    (hk_le : k ≤ 1) (hk_iff : k = 1 ↔ (-(2 ^ 60 : Int) ≤ y_i ∧ y_i < (2 ^ 60 : Int))) :
    let q60 : Rat := ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
    ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
    (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat) := by
  intro q60
  have hb_ne : (bm : Rat) ≠ 0 := by
    intro h; exact (by omega : bm ≠ 0) (by exact_mod_cast h)
  have h120 : ((2 ^ 60 : Int) : Rat) * ((2 ^ (60 + k) : Nat) : Rat) = ((2 ^ (120 + k) : Nat) : Rat) := by
    have h60c : ((2 ^ 60 : Int) : Rat) = ((2 ^ 60 : Nat) : Rat) := by rw [Rat.intCast_pow]; exact (Rat.natCast_pow 2 60).symm
    rw [h60c, ← Rat.natCast_mul, ← Nat.pow_add]; congr 2; omega
  have hq_abs : (if q60 < 0 then -q60 else q60) =
      ((2 ^ (120 + k) : Nat) : Rat) / (bm.natAbs : Rat) := by
    by_cases hbn : bm < 0
    · have h1 : (bm : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr hbn; simpa using this
      have hpos120 : (0 : Rat) < ((2 ^ (120 + k) : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos _)
      have hqn : q60 < 0 := by
        dsimp only [q60]
        have hre : ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) =
            ((2 ^ (120 + k) : Nat) : Rat) * (bm : Rat)⁻¹ := by rw [Rat.div_def, ← h120]; grind
        rw [hre]
        have hinv_neg : (bm : Rat)⁻¹ < 0 := by
          have := Rat.inv_pos.mpr (by grind : 0 < -(bm : Rat))
          have hne_inv : (-(bm : Rat))⁻¹ = -((bm : Rat)⁻¹) := by
            have hprod : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = 1 := by
              have : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = (bm : Rat) * (bm : Rat)⁻¹ := by grind
              rw [this, Rat.mul_inv_cancel _ hb_ne]
            have h := congrArg ((-(bm : Rat))⁻¹ * ·) hprod
            have hne2 : -(bm : Rat) ≠ 0 := by grind
            simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ hne2, Rat.one_mul, Rat.mul_one] using h.symm
          grind
        have := Rat.mul_pos hpos120 (by grind : 0 < -((bm : Rat)⁻¹))
        grind
      rw [ite_eq_left hqn]
      have hba : (bm.natAbs : Rat) = -(bm : Rat) := by
        have : (bm.natAbs : Int) = -bm := by omega
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      dsimp only [q60]; rw [hba, Rat.div_def, Rat.div_def]
      have hne_inv : (-(bm : Rat))⁻¹ = -((bm : Rat)⁻¹) := by
        have hprod : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = 1 := by
          have : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = (bm : Rat) * (bm : Rat)⁻¹ := by grind
          rw [this, Rat.mul_inv_cancel _ hb_ne]
        have h := congrArg ((-(bm : Rat))⁻¹ * ·) hprod
        have hne2 : -(bm : Rat) ≠ 0 := by grind
        simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ hne2, Rat.one_mul, Rat.mul_one] using h.symm
      rw [hne_inv, ← h120]; grind
    · have h1 : (0 : Rat) < (bm : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < bm); simpa using this
      have hpos120 : (0 : Rat) < ((2 ^ (120 + k) : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos _)
      have hqp : 0 < q60 := by
        dsimp only [q60]
        have hre : ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) =
            ((2 ^ (120 + k) : Nat) : Rat) * (bm : Rat)⁻¹ := by rw [Rat.div_def, ← h120]; grind
        rw [hre]; exact Rat.mul_pos hpos120 (Rat.inv_pos.mpr h1)
      rw [ite_eq_right (Rat.not_lt.mpr (Rat.le_of_lt hqp))]
      have hba : (bm.natAbs : Rat) = (bm : Rat) := by
        have : (bm.natAbs : Int) = bm := by omega
        rw [← Rat.intCast_natCast, this]
      dsimp only [q60]; rw [hba, Rat.div_def, Rat.div_def, ← h120]; grind
  rw [hq_abs]
  have hba_pos : (0 : Rat) < (bm.natAbs : Rat) := Rat.natCast_pos.mpr (by omega)
  have hba_ne := Rat.ne_of_gt hba_pos
  rcases (show k = 0 ∨ k = 1 by omega) with hk0 | hk1
  · have hb_eq60 : bm.natAbs = 2 ^ 60 := by
      have hnk1 : ¬(k = 1) := by omega
      have hy_ge : 2 ^ 60 ≤ y_i.natAbs := by
        have := mt hk_iff.mpr hnk1; omega
      by_cases hgt : 2 ^ 60 < bm.natAbs
      · exfalso
        have hge : 2 ^ 60 + 256 ≤ bm.natAbs := by omega
        have hprod_abs : (bm * y_i).natAbs = bm.natAbs * y_i.natAbs := Int.natAbs_mul _ _
        have hmul1 : (2 ^ 60 + 256) * 2 ^ 60 ≤ bm.natAbs * y_i.natAbs :=
          Nat.mul_le_mul hge hy_ge
        omega
      · omega
    rw [hk0, hb_eq60]
    have h1 : ((2 ^ (120 + 0) : Nat) : Rat) / ((2 ^ 60 : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) := by
      rw [show 120 + 0 = 60 + 60 from rfl, Nat.pow_add, Rat.natCast_mul,
          Rat.mul_div_cancel (Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos 60)))]
    have h60le61 : ((2 ^ 60 : Nat) : Rat) ≤ ((2 ^ 61 : Nat) : Rat) :=
      Rat.natCast_le_natCast.mpr (Nat.pow_le_pow_right (by decide : 0 < 2) (by decide : 60 ≤ 61))
    rw [h1]; exact ⟨Rat.le_refl, h60le61⟩
  · rw [hk1]
    have hlo_b : ((2 ^ 60 : Nat) : Rat) ≤ (bm.natAbs : Rat) := by exact_mod_cast hb_lo
    have hhi_b : (bm.natAbs : Rat) ≤ ((2 ^ 61 : Nat) : Rat) := by exact_mod_cast hb_hi
    have h121 : ((2 ^ (120 + 1) : Nat) : Rat) = ((2 ^ 60 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat) := by
      rw [← Rat.natCast_mul, ← Nat.pow_add]
    rw [h121, Rat.div_def]
    have hinv_nn := Rat.le_of_lt (Rat.inv_pos.mpr hba_pos)
    constructor
    · have h1 := Rat.mul_le_mul_of_nonneg_left hhi_b (Rat.le_of_lt (Rat.natCast_pos.mpr (Nat.two_pow_pos 60)))
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 hinv_nn
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hba_ne, Rat.mul_one] at h2
      exact h2
    · have h1 := Rat.mul_le_mul_of_nonneg_left hlo_b (Rat.le_of_lt (Rat.natCast_pos.mpr (Nat.two_pow_pos 61)))
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 hinv_nn
      rw [Rat.mul_assoc ((2 ^ 61 : Nat) : Rat) (bm.natAbs : Rat), Rat.mul_inv_cancel _ hba_ne, Rat.mul_one] at h2
      have hcomm : ((2 ^ 60 : Nat) : Rat) * ((2 ^ 61 : Nat) : Rat) = ((2 ^ 61 : Nat) : Rat) * ((2 ^ 60 : Nat) : Rat) :=
        Rat.mul_comm _ _
      rwa [hcomm]

private theorem rcp_m_err_arith (bm y_i : Int) (k : Nat)
    (hb_lo : 2 ^ 60 ≤ bm.natAbs)
    (hy_err : (bm * y_i - 2 ^ 120).natAbs ≤ 5 * bm.natAbs) (hk_le : k ≤ 1) :
    let q60 : Rat := ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
    ((y_i * (2 ^ k : Int) : Int) : Rat) - 128 < q60 ∧
    q60 < ((y_i * (2 ^ k : Int) : Int) : Rat) + 128 := by
  intro q60
  have hb_ne : (bm : Rat) ≠ 0 := by
    intro h; exact (by omega : bm ≠ 0) (by exact_mod_cast h)
  have h2kc : ((2 ^ k : Int) : Rat) = ((2 ^ k : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  have hdiff_eq : ((y_i * (2 ^ k : Int) : Int) : Rat) - q60 =
      (((bm * y_i - 2 ^ 120 : Int) : Rat) * ((2 ^ k : Nat) : Rat)) / (bm : Rat) := by
    dsimp only [q60]; rw [Rat.intCast_mul, h2kc, Rat.intCast_sub, Rat.intCast_mul]
    have h120 : ((2 ^ 60 : Int) : Rat) * ((2 ^ (60 + k) : Nat) : Rat) =
        ((2 ^ 120 : Int) : Rat) * ((2 ^ k : Nat) : Rat) := by
      have h60c : ((2 ^ 60 : Int) : Rat) = ((2 ^ 60 : Nat) : Rat) := by rw [Rat.intCast_pow]; exact (Rat.natCast_pow 2 60).symm
      have h120c : ((2 ^ 120 : Int) : Rat) = ((2 ^ 120 : Nat) : Rat) := by rw [Rat.intCast_pow]; exact (Rat.natCast_pow 2 120).symm
      rw [h60c, h120c, ← Rat.natCast_mul, ← Rat.natCast_mul, ← Nat.pow_add, ← Nat.pow_add]
      congr 2; omega
    have hcancel : ((y_i : Rat) * ((2 ^ k : Nat) : Rat) -
        ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)) * (bm : Rat) =
        (((bm : Rat) * (y_i : Rat) - ((2 ^ 120 : Int) : Rat)) * ((2 ^ k : Nat) : Rat) / (bm : Rat)) * (bm : Rat) := by
      rw [Rat.div_mul_cancel hb_ne]
      have hsub : ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) * (bm : Rat) =
          ((2 ^ 60 : Int) : Rat) * ((2 ^ (60 + k) : Nat) : Rat) := by
        have hrearr : ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) * (bm : Rat) =
            (((2 ^ 60 : Int) : Rat) / (bm : Rat) * (bm : Rat)) * ((2 ^ (60 + k) : Nat) : Rat) := by grind
        rw [hrearr, Rat.div_mul_cancel hb_ne]
      have hdist : ((y_i : Rat) * ((2 ^ k : Nat) : Rat) -
          ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)) * (bm : Rat) =
          (y_i : Rat) * ((2 ^ k : Nat) : Rat) * (bm : Rat) -
          ((2 ^ 60 : Int) : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) * (bm : Rat) := by grind
      rw [hdist, hsub, h120]; grind
    have h := congrArg (· * (bm : Rat)⁻¹) hcancel
    simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hb_ne, Rat.mul_one] using h
  have hnum_b : -10 * (bm.natAbs : Int) ≤ (bm * y_i - 2 ^ 120) * (2 ^ k : Int) ∧
      (bm * y_i - 2 ^ 120) * (2 ^ k : Int) ≤ 10 * (bm.natAbs : Int) := by
    rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl <;> omega
  have hlo_r : (-10 : Rat) * (bm.natAbs : Rat) ≤
      ((bm * y_i - 2 ^ 120 : Int) : Rat) * ((2 ^ k : Nat) : Rat) := by
    have := Rat.intCast_le_intCast.mpr hnum_b.1
    simpa [Rat.intCast_mul, Rat.intCast_natCast, h2kc] using this
  have hhi_r : ((bm * y_i - 2 ^ 120 : Int) : Rat) * ((2 ^ k : Nat) : Rat) ≤
      (10 : Rat) * (bm.natAbs : Rat) := by
    have := Rat.intCast_le_intCast.mpr hnum_b.2
    simpa [Rat.intCast_mul, Rat.intCast_natCast, h2kc] using this
  have h10 : -10 ≤ ((y_i * (2 ^ k : Int) : Int) : Rat) - q60 ∧
      ((y_i * (2 ^ k : Int) : Int) : Rat) - q60 ≤ 10 := by
    rw [hdiff_eq, Rat.div_def]
    by_cases hbn : bm < 0
    · have hba : (bm.natAbs : Rat) = -(bm : Rat) := by
        have : (bm.natAbs : Int) = -bm := by omega
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      have hpos : (0 : Rat) < -(bm : Rat) := by have := Rat.intCast_lt_intCast.mpr hbn; grind
      have hinv_nn := Rat.le_of_lt (Rat.inv_pos.mpr hpos)
      have hneg_inv : (-(bm : Rat))⁻¹ = -((bm : Rat)⁻¹) := by
        have hprod : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = 1 := by
          have : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = (bm : Rat) * (bm : Rat)⁻¹ := by grind
          rw [this, Rat.mul_inv_cancel _ hb_ne]
        have h := congrArg ((-(bm : Rat))⁻¹ * ·) hprod
        have hne2 : -(bm : Rat) ≠ 0 := by grind
        simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ hne2, Rat.one_mul, Rat.mul_one] using h.symm
      rw [hba] at hlo_r hhi_r
      have h1 := Rat.mul_le_mul_of_nonneg_right hlo_r hinv_nn
      have h2 := Rat.mul_le_mul_of_nonneg_right hhi_r hinv_nn
      rw [Rat.mul_assoc (-10 : Rat), Rat.mul_inv_cancel _ (Rat.ne_of_gt hpos), Rat.mul_one, hneg_inv] at h1
      rw [Rat.mul_assoc (10 : Rat), Rat.mul_inv_cancel _ (Rat.ne_of_gt hpos), Rat.mul_one, hneg_inv] at h2
      grind
    · have hba : (bm.natAbs : Rat) = (bm : Rat) := by
        have : (bm.natAbs : Int) = bm := by omega
        rw [← Rat.intCast_natCast, this]
      have hpos : (0 : Rat) < (bm : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < bm); simpa using this
      have hinv_nn := Rat.le_of_lt (Rat.inv_pos.mpr hpos)
      rw [hba] at hlo_r hhi_r
      have h1 := Rat.mul_le_mul_of_nonneg_right hlo_r hinv_nn
      have h2 := Rat.mul_le_mul_of_nonneg_right hhi_r hinv_nn
      rw [Rat.mul_assoc (-10 : Rat), Rat.mul_inv_cancel _ hb_ne, Rat.mul_one] at h1
      rw [Rat.mul_assoc (10 : Rat), Rat.mul_inv_cancel _ hb_ne, Rat.mul_one] at h2
      exact ⟨h1, h2⟩
  grind

private theorem div_top_err_arith (am bm y_i top_i : Int)
    (ha_hi : am.natAbs ≤ 2 ^ 61) (hb_lo : 2 ^ 60 ≤ bm.natAbs)
    (hy_err : (bm * y_i - 2 ^ 120).natAbs ≤ 5 * bm.natAbs)
    (hsm_lo : -(2 ^ 62 : Int) ≤ am * y_i - top_i * 2 ^ 64)
    (hsm_hi : am * y_i - top_i * 2 ^ 64 < (2 ^ 64 + 2 ^ 62 : Int)) :
    (bm * top_i - am * 2 ^ 56).natAbs < 2 * bm.natAbs ∧ top_i.natAbs ≤ 2 ^ 57 + 2 := by
  have htop_err : (bm * top_i - am * 2 ^ 56).natAbs < 2 * bm.natAbs := by
    have hid : (bm * top_i - am * 2 ^ 56) * 2 ^ 64 =
        -(bm * (am * y_i - top_i * 2 ^ 64)) + am * (bm * y_i - 2 ^ 120) := by grind
    have ht1 : (bm * (am * y_i - top_i * 2 ^ 64)).natAbs < bm.natAbs * (2 ^ 64 + 2 ^ 62) := by
      rw [Int.natAbs_mul]
      exact Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
    have ht2 : (am * (bm * y_i - 2 ^ 120)).natAbs ≤ 5 * 2 ^ 61 * bm.natAbs := by
      rw [Int.natAbs_mul]
      have := Nat.mul_le_mul ha_hi hy_err
      calc am.natAbs * (bm * y_i - 2 ^ 120).natAbs
          ≤ 2 ^ 61 * (5 * bm.natAbs) := this
        _ = 5 * 2 ^ 61 * bm.natAbs := by omega
    have hsum : ((bm * top_i - am * 2 ^ 56) * 2 ^ 64).natAbs < 2 * bm.natAbs * 2 ^ 64 := by
      rw [hid]
      have htri : ∀ u v : Int, (-u + v).natAbs ≤ u.natAbs + v.natAbs := by intro u v; omega
      have h1 := htri (bm * (am * y_i - top_i * 2 ^ 64)) (am * (bm * y_i - 2 ^ 120))
      have hcoef : (2 ^ 64 + 2 ^ 62) + 5 * 2 ^ 61 ≤ 2 * 2 ^ 64 := by omega
      have h2 : bm.natAbs * (2 ^ 64 + 2 ^ 62) + 5 * 2 ^ 61 * bm.natAbs ≤ 2 * bm.natAbs * 2 ^ 64 := by
        have hrew : bm.natAbs * (2 ^ 64 + 2 ^ 62) + 5 * 2 ^ 61 * bm.natAbs =
            bm.natAbs * ((2 ^ 64 + 2 ^ 62) + 5 * 2 ^ 61) := by grind
        rw [hrew]
        calc bm.natAbs * ((2 ^ 64 + 2 ^ 62) + 5 * 2 ^ 61)
            ≤ bm.natAbs * (2 * 2 ^ 64) := Nat.mul_le_mul_left _ hcoef
          _ = 2 * bm.natAbs * 2 ^ 64 := by grind
      omega
    rw [Int.natAbs_mul, Int.natAbs_pow, show (2 : Int).natAbs = 2 from rfl] at hsum
    exact Nat.lt_of_mul_lt_mul_right hsum
  have htop_abs : top_i.natAbs ≤ 2 ^ 57 + 2 := by
    by_cases hgt : 2 ^ 57 + 2 < top_i.natAbs
    · exfalso
      have hpa : (bm * top_i).natAbs = bm.natAbs * top_i.natAbs := Int.natAbs_mul _ _
      have haa : (am * 2 ^ 56).natAbs = am.natAbs * 2 ^ 56 := by rw [Int.natAbs_mul]; rfl
      have h1 : bm.natAbs * top_i.natAbs ≤ am.natAbs * 2 ^ 56 + 2 * bm.natAbs := by omega
      have h2 : (2 ^ 57 + 3) * bm.natAbs ≤ bm.natAbs * top_i.natAbs := by
        rw [Nat.mul_comm]; exact Nat.mul_le_mul_left _ (by omega)
      have h3 : am.natAbs * 2 ^ 56 ≤ 2 ^ 57 * bm.natAbs := by
        calc am.natAbs * 2 ^ 56 ≤ 2 ^ 61 * 2 ^ 56 := Nat.mul_le_mul_right _ ha_hi
          _ = 2 ^ (61 + 56) := (Nat.pow_add 2 61 56).symm
          _ = 2 ^ (57 + 60) := rfl
          _ = 2 ^ 57 * 2 ^ 60 := Nat.pow_add 2 57 60
          _ ≤ 2 ^ 57 * bm.natAbs := Nat.mul_le_mul_left _ hb_lo
      omega
    · omega
  exact ⟨htop_err, htop_abs⟩

private theorem div_q60_range_arith (am bm top_i : Int) (k : Nat)
    (ha_lo : 2 ^ 60 ≤ am.natAbs) (ha_hi : am.natAbs ≤ 2 ^ 61) (ha_256 : 256 ∣ am.natAbs)
    (hb_lo : 2 ^ 60 ≤ bm.natAbs) (hb_hi : bm.natAbs ≤ 2 ^ 61) (hb_256 : 256 ∣ bm.natAbs)
    (htop_err : (bm * top_i - am * 2 ^ 56).natAbs < 2 * bm.natAbs)
    (hk_le : k ≤ 1) (hk_iff : k = 1 ↔ (-(2 ^ 56 : Int) ≤ top_i ∧ top_i < (2 ^ 56 : Int))) :
    let q60 : Rat := (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
    ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
    (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat) := by
  intro q60
  have hb_ne : (bm : Rat) ≠ 0 := by
    intro h; exact (by omega : bm ≠ 0) (by exact_mod_cast h)
  have hneg_inv : (-(bm : Rat))⁻¹ = -((bm : Rat)⁻¹) := by
    have hprod : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = 1 := by
      have : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = (bm : Rat) * (bm : Rat)⁻¹ := by grind
      rw [this, Rat.mul_inv_cancel _ hb_ne]
    have h := congrArg ((-(bm : Rat))⁻¹ * ·) hprod
    have hne2 : -(bm : Rat) ≠ 0 := by grind
    simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ hne2, Rat.one_mul, Rat.mul_one] using h.symm
  have hq_abs : (if q60 < 0 then -q60 else q60) =
      (am.natAbs : Rat) * ((2 ^ (60 + k) : Nat) : Rat) / (bm.natAbs : Rat) := by
    have hba_eq : (bm.natAbs : Rat) = if bm < 0 then -(bm : Rat) else (bm : Rat) := by
      by_cases h : bm < 0
      · simp only [h, ↓reduceIte]; have : (bm.natAbs : Int) = -bm := by omega
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      · simp only [h, ↓reduceIte]; have : (bm.natAbs : Int) = bm := by omega
        rw [← Rat.intCast_natCast, this]
    have haa_eq : (am.natAbs : Rat) = if am < 0 then -(am : Rat) else (am : Rat) := by
      by_cases h : am < 0
      · simp only [h, ↓reduceIte]; have : (am.natAbs : Int) = -am := by omega
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      · simp only [h, ↓reduceIte]; have : (am.natAbs : Int) = am := by omega
        rw [← Rat.intCast_natCast, this]
    have h2pos : (0 : Rat) < ((2 ^ (60 + k) : Nat) : Rat) := Rat.natCast_pos.mpr (Nat.two_pow_pos _)
    dsimp only [q60]; rw [haa_eq, hba_eq]
    by_cases han : am < 0 <;> by_cases hbn : bm < 0
    · have har : (am : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr han; simpa using this
      have hbr : (bm : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr hbn; simpa using this
      have hqp : 0 < (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) := by
        rw [Rat.div_def]
        have h1 := Rat.mul_pos (by grind : 0 < -(am : Rat)) (Rat.inv_pos.mpr (by grind : 0 < -(bm : Rat)))
        have h2 := Rat.mul_pos h1 h2pos
        rw [hneg_inv] at h2; grind
      simp only [han, hbn, Rat.not_lt.mpr (Rat.le_of_lt hqp), ↓reduceIte]
      rw [Rat.div_def, Rat.div_def, hneg_inv]; grind
    · have har : (am : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr han; simpa using this
      have hbr : (0 : Rat) < (bm : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < bm); simpa using this
      have hqn : (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) < 0 := by
        rw [Rat.div_def]
        have h1 := Rat.mul_pos (by grind : 0 < -(am : Rat)) (Rat.inv_pos.mpr hbr)
        have h2 := Rat.mul_pos h1 h2pos; grind
      simp only [han, hbn, hqn, ↓reduceIte]
      rw [Rat.div_def, Rat.div_def]; grind
    · have har : (0 : Rat) < (am : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < am); simpa using this
      have hbr : (bm : Rat) < 0 := by have := Rat.intCast_lt_intCast.mpr hbn; simpa using this
      have hqn : (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) < 0 := by
        rw [Rat.div_def]
        have h1 := Rat.mul_pos har (Rat.inv_pos.mpr (by grind : 0 < -(bm : Rat)))
        have h2 := Rat.mul_pos h1 h2pos
        rw [hneg_inv] at h2; grind
      simp only [han, hbn, hqn, ↓reduceIte]
      rw [Rat.div_def, Rat.div_def, hneg_inv]; grind
    · have har : (0 : Rat) < (am : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < am); simpa using this
      have hbr : (0 : Rat) < (bm : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < bm); simpa using this
      have hqp : 0 < (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) := by
        rw [Rat.div_def]; exact Rat.mul_pos (Rat.mul_pos har (Rat.inv_pos.mpr hbr)) h2pos
      simp only [han, hbn, Rat.not_lt.mpr (Rat.le_of_lt hqp), ↓reduceIte]
      rw [Rat.div_def, Rat.div_def]; grind
  rw [hq_abs, Rat.div_def]
  have hba_pos : (0 : Rat) < (bm.natAbs : Rat) := Rat.natCast_pos.mpr (by omega)
  have hba_ne := Rat.ne_of_gt hba_pos
  have hinv_nn := Rat.le_of_lt (Rat.inv_pos.mpr hba_pos)
  rcases (show k = 0 ∨ k = 1 by omega) with hk0 | hk1
  · have hge : bm.natAbs ≤ am.natAbs := by
      have hnk1 : ¬(k = 1) := by omega
      have htop_ge : 2 ^ 56 ≤ top_i.natAbs := by have := mt hk_iff.mpr hnk1; omega
      by_cases hlt : am.natAbs < bm.natAbs
      · exfalso
        have hgap : am.natAbs + 256 ≤ bm.natAbs := by omega
        have hpa : (bm * top_i).natAbs = bm.natAbs * top_i.natAbs := Int.natAbs_mul _ _
        have haa : (am * 2 ^ 56).natAbs = am.natAbs * 2 ^ 56 := by rw [Int.natAbs_mul]; rfl
        have h1 : bm.natAbs * 2 ^ 56 ≤ bm.natAbs * top_i.natAbs := Nat.mul_le_mul_left _ htop_ge
        have h2 : am.natAbs * 2 ^ 56 + 256 * 2 ^ 56 ≤ bm.natAbs * 2 ^ 56 := by
          rw [← Nat.add_mul]; exact Nat.mul_le_mul_right _ hgap
        have h3 : 2 * bm.natAbs < 256 * 2 ^ 56 := by omega
        omega
      · omega
    have hle2 : am.natAbs ≤ 2 * bm.natAbs := by omega
    rw [hk0]
    have hge_r : (bm.natAbs : Rat) ≤ (am.natAbs : Rat) := by exact_mod_cast hge
    have hle_r : (am.natAbs : Rat) ≤ 2 * (bm.natAbs : Rat) := by exact_mod_cast hle2
    have h61 : ((2 ^ 61 : Nat) : Rat) = 2 * ((2 ^ 60 : Nat) : Rat) := by
      rw [show (61 : Nat) = 1 + 60 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl
    have h60_nn := Rat.le_of_lt (Rat.natCast_pos.mpr (Nat.two_pow_pos 60))
    constructor
    · have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_right hge_r h60_nn) hinv_nn
      have hre : (bm.natAbs : Rat) * ((2 ^ 60 : Nat) : Rat) * (bm.natAbs : Rat)⁻¹ =
          ((2 ^ 60 : Nat) : Rat) * ((bm.natAbs : Rat) * (bm.natAbs : Rat)⁻¹) := by grind
      rw [hre, Rat.mul_inv_cancel _ hba_ne, Rat.mul_one] at h1; exact h1
    · have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_right hle_r h60_nn) hinv_nn
      have hre : 2 * (bm.natAbs : Rat) * ((2 ^ 60 : Nat) : Rat) * (bm.natAbs : Rat)⁻¹ =
          (2 * ((2 ^ 60 : Nat) : Rat)) * ((bm.natAbs : Rat) * (bm.natAbs : Rat)⁻¹) := by grind
      rw [hre, Rat.mul_inv_cancel _ hba_ne, Rat.mul_one, ← h61] at h1; exact h1
  · have hle : am.natAbs ≤ bm.natAbs := by
      have htop_le : top_i.natAbs ≤ 2 ^ 56 := by have := hk_iff.mp hk1; omega
      by_cases hgt : bm.natAbs < am.natAbs
      · exfalso
        have hgap : bm.natAbs + 256 ≤ am.natAbs := by omega
        have hpa : (bm * top_i).natAbs = bm.natAbs * top_i.natAbs := Int.natAbs_mul _ _
        have haa : (am * 2 ^ 56).natAbs = am.natAbs * 2 ^ 56 := by rw [Int.natAbs_mul]; rfl
        have h1 : bm.natAbs * top_i.natAbs ≤ bm.natAbs * 2 ^ 56 := Nat.mul_le_mul_left _ htop_le
        have h2 : bm.natAbs * 2 ^ 56 + 256 * 2 ^ 56 ≤ am.natAbs * 2 ^ 56 := by
          rw [← Nat.add_mul]; exact Nat.mul_le_mul_right _ hgap
        have h3 : 2 * bm.natAbs < 256 * 2 ^ 56 := by omega
        omega
      · omega
    have hge_half : bm.natAbs ≤ 2 * am.natAbs := by omega
    rw [hk1]
    have hle_r : (am.natAbs : Rat) ≤ (bm.natAbs : Rat) := by exact_mod_cast hle
    have hge_r : (bm.natAbs : Rat) ≤ 2 * (am.natAbs : Rat) := by exact_mod_cast hge_half
    have h61 : ((2 ^ (60 + 1) : Nat) : Rat) = 2 * ((2 ^ 60 : Nat) : Rat) := by
      rw [show 60 + 1 = 1 + 60 from rfl, Nat.pow_add, Rat.natCast_mul]; rfl
    have h60_nn := Rat.le_of_lt (Rat.natCast_pos.mpr (Nat.two_pow_pos 60))
    have h61_nn := Rat.le_of_lt (Rat.natCast_pos.mpr (Nat.two_pow_pos 61))
    constructor
    · have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_right hge_r h60_nn) hinv_nn
      have hre1 : (bm.natAbs : Rat) * ((2 ^ 60 : Nat) : Rat) * (bm.natAbs : Rat)⁻¹ =
          ((2 ^ 60 : Nat) : Rat) * ((bm.natAbs : Rat) * (bm.natAbs : Rat)⁻¹) := by grind
      have hre2 : 2 * (am.natAbs : Rat) * ((2 ^ 60 : Nat) : Rat) * (bm.natAbs : Rat)⁻¹ =
          (am.natAbs : Rat) * ((2 ^ (60 + 1) : Nat) : Rat) * (bm.natAbs : Rat)⁻¹ := by rw [h61]; grind
      rw [hre1, Rat.mul_inv_cancel _ hba_ne, Rat.mul_one, hre2] at h1; exact h1
    · have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_right hle_r h61_nn) hinv_nn
      have hre : (bm.natAbs : Rat) * ((2 ^ 61 : Nat) : Rat) * (bm.natAbs : Rat)⁻¹ =
          ((2 ^ 61 : Nat) : Rat) * ((bm.natAbs : Rat) * (bm.natAbs : Rat)⁻¹) := by grind
      rw [hre, Rat.mul_inv_cancel _ hba_ne, Rat.mul_one] at h1; exact h1

private theorem div_m_err_arith (am bm top_i : Int) (k : Nat)
    (hb_lo : 2 ^ 60 ≤ bm.natAbs)
    (htop_err : (bm * top_i - am * 2 ^ 56).natAbs < 2 * bm.natAbs) (hk_le : k ≤ 1) :
    let q60 : Rat := (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
    ((top_i * (2 ^ (4 + k) : Int) : Int) : Rat) - 128 < q60 ∧
    q60 < ((top_i * (2 ^ (4 + k) : Int) : Int) : Rat) + 128 := by
  intro q60
  have hb_ne : (bm : Rat) ≠ 0 := by
    intro h; exact (by omega : bm ≠ 0) (by exact_mod_cast h)
  have h2kc : ((2 ^ (4 + k) : Int) : Rat) = ((2 ^ (4 + k) : Nat) : Rat) := by
    rw [Rat.intCast_pow, show ((2 : Int) : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_pow]
  have hdiff_eq : ((top_i * (2 ^ (4 + k) : Int) : Int) : Rat) - q60 =
      (((bm * top_i - am * 2 ^ 56 : Int) : Rat) * ((2 ^ (4 + k) : Nat) : Rat)) / (bm : Rat) := by
    dsimp only [q60]; rw [Rat.intCast_mul, h2kc, Rat.intCast_sub, Rat.intCast_mul, Rat.intCast_mul]
    have h56 : ((2 ^ 56 : Int) : Rat) * ((2 ^ (4 + k) : Nat) : Rat) = ((2 ^ (60 + k) : Nat) : Rat) := by
      have h56c : ((2 ^ 56 : Int) : Rat) = ((2 ^ 56 : Nat) : Rat) := by rw [Rat.intCast_pow]; exact (Rat.natCast_pow 2 56).symm
      rw [h56c, ← Rat.natCast_mul, ← Nat.pow_add]; congr 2; omega
    have hcancel : ((top_i : Rat) * ((2 ^ (4 + k) : Nat) : Rat) -
        (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)) * (bm : Rat) =
        (((bm : Rat) * (top_i : Rat) - (am : Rat) * ((2 ^ 56 : Int) : Rat)) *
          ((2 ^ (4 + k) : Nat) : Rat) / (bm : Rat)) * (bm : Rat) := by
      rw [Rat.div_mul_cancel hb_ne]
      have hsub : (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) * (bm : Rat) =
          (am : Rat) * ((2 ^ (60 + k) : Nat) : Rat) := by
        have hrearr : (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) * (bm : Rat) =
            ((am : Rat) / (bm : Rat) * (bm : Rat)) * ((2 ^ (60 + k) : Nat) : Rat) := by grind
        rw [hrearr, Rat.div_mul_cancel hb_ne]
      have hdist : ((top_i : Rat) * ((2 ^ (4 + k) : Nat) : Rat) -
          (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat)) * (bm : Rat) =
          (top_i : Rat) * ((2 ^ (4 + k) : Nat) : Rat) * (bm : Rat) -
          (am : Rat) / (bm : Rat) * ((2 ^ (60 + k) : Nat) : Rat) * (bm : Rat) := by grind
      rw [hdist, hsub, ← h56]; grind
    have h := congrArg (· * (bm : Rat)⁻¹) hcancel
    simpa only [Rat.mul_assoc, Rat.mul_inv_cancel _ hb_ne, Rat.mul_one] using h
  have hnum_b : -64 * (bm.natAbs : Int) < (bm * top_i - am * 2 ^ 56) * (2 ^ (4 + k) : Int) ∧
      (bm * top_i - am * 2 ^ 56) * (2 ^ (4 + k) : Int) < 64 * (bm.natAbs : Int) := by
    rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl <;> omega
  have hlo_r : (-64 : Rat) * (bm.natAbs : Rat) <
      ((bm * top_i - am * 2 ^ 56 : Int) : Rat) * ((2 ^ (4 + k) : Nat) : Rat) := by
    have := Rat.intCast_lt_intCast.mpr hnum_b.1
    simpa [Rat.intCast_mul, Rat.intCast_natCast, h2kc] using this
  have hhi_r : ((bm * top_i - am * 2 ^ 56 : Int) : Rat) * ((2 ^ (4 + k) : Nat) : Rat) <
      (64 : Rat) * (bm.natAbs : Rat) := by
    have := Rat.intCast_lt_intCast.mpr hnum_b.2
    simpa [Rat.intCast_mul, Rat.intCast_natCast, h2kc] using this
  have h64 : -64 ≤ ((top_i * (2 ^ (4 + k) : Int) : Int) : Rat) - q60 ∧
      ((top_i * (2 ^ (4 + k) : Int) : Int) : Rat) - q60 ≤ 64 := by
    rw [hdiff_eq, Rat.div_def]
    by_cases hbn : bm < 0
    · have hba : (bm.natAbs : Rat) = -(bm : Rat) := by
        have : (bm.natAbs : Int) = -bm := by omega
        rw [← Rat.intCast_natCast, this, Rat.intCast_neg]
      have hpos : (0 : Rat) < -(bm : Rat) := by have := Rat.intCast_lt_intCast.mpr hbn; grind
      have hinv_nn := Rat.le_of_lt (Rat.inv_pos.mpr hpos)
      have hneg_inv : (-(bm : Rat))⁻¹ = -((bm : Rat)⁻¹) := by
        have hprod : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = 1 := by
          have : (-(bm : Rat)) * (-((bm : Rat)⁻¹)) = (bm : Rat) * (bm : Rat)⁻¹ := by grind
          rw [this, Rat.mul_inv_cancel _ hb_ne]
        have h := congrArg ((-(bm : Rat))⁻¹ * ·) hprod
        have hne2 : -(bm : Rat) ≠ 0 := by grind
        simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ hne2, Rat.one_mul, Rat.mul_one] using h.symm
      rw [hba] at hlo_r hhi_r
      have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hlo_r) hinv_nn
      have h2 := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hhi_r) hinv_nn
      rw [Rat.mul_assoc (-64 : Rat), Rat.mul_inv_cancel _ (Rat.ne_of_gt hpos), Rat.mul_one, hneg_inv] at h1
      rw [Rat.mul_assoc (64 : Rat), Rat.mul_inv_cancel _ (Rat.ne_of_gt hpos), Rat.mul_one, hneg_inv] at h2
      grind
    · have hba : (bm.natAbs : Rat) = (bm : Rat) := by
        have : (bm.natAbs : Int) = bm := by omega
        rw [← Rat.intCast_natCast, this]
      have hpos : (0 : Rat) < (bm : Rat) := by have := Rat.intCast_lt_intCast.mpr (by omega : 0 < bm); simpa using this
      have hinv_nn := Rat.le_of_lt (Rat.inv_pos.mpr hpos)
      rw [hba] at hlo_r hhi_r
      have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hlo_r) hinv_nn
      have h2 := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hhi_r) hinv_nn
      rw [Rat.mul_assoc (-64 : Rat), Rat.mul_inv_cancel _ hb_ne, Rat.mul_one] at h1
      rw [Rat.mul_assoc (64 : Rat), Rat.mul_inv_cancel _ hb_ne, Rat.mul_one] at h2
      exact ⟨h1, h2⟩
  grind

/-! ## Top-level bit-exactness theorems for `ufp64Rcp` and `ufp64Div` -/

/-- **`ufp64_rcp` preserves `Valid` AND is bit-exact against `1.0 / b` (`IEEEFloat.Spec.div`).** -/
theorem ufp64Rcp_spec (P : Policy) (hP : StdPolicy P) (b : Ufp64) (r0 : BitVec 32)
    (hb : b.Valid) (hseed : ∀ eb, b.exp = .finite eb → RcpSeedValid b.m r0)
    (warpCold : Bool) (hw : ufp64RcpCold b r0 = true → warpCold = true) :
    (ufp64Rcp P b r0 warpCold).Valid ∧
    bitsEq (ufp64ToDouble (ufp64Rcp P b r0 warpCold))
           ((Spec.div P Format.binary64 .nearestEven
             (ufp64ToDouble ⟨kUfp64One, .finite 0⟩) (ufp64ToDouble b)).1) := by
  by_cases hwc : warpCold = true
  · unfold ufp64Rcp ufp64RoundQuotient
    simp only [hwc, ↓reduceIte]
    exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  have hwc_f : warpCold = false := Bool.eq_false_iff.mpr hwc
  have hcold_f : ufp64RcpCold b r0 = false := by
    cases h : ufp64RcpCold b r0; rfl; exact absurd (hw h) hwc
  cases hbe : b.exp with
  | negInf =>
    exfalso; unfold ufp64RcpCold at hcold_f; simp only [hbe] at hcold_f
    split at hcold_f <;> simp [Exp.sub, Exp.absLt] at hcold_f
  | posInf =>
    exfalso; unfold ufp64RcpCold at hcold_f; simp only [hbe] at hcold_f
    split at hcold_f <;> simp [Exp.sub, Exp.absLt] at hcold_f
  | nan =>
    exfalso; unfold ufp64RcpCold at hcold_f; simp only [hbe] at hcold_f
    split at hcold_f <;> simp [Exp.sub, Exp.absLt] at hcold_f
  | finite eb =>
    have hb_v := hb; unfold Ufp64.Valid at hb_v; rw [hbe] at hb_v; dsimp only at hb_v
    have hy := ufp64RcpQ60_spec b.m r0 ⟨hb_v.1, hb_v.2.1⟩ (hseed eb hbe)
    dsimp only at hy
    let y := ufp64RcpQ60 b.m r0
    let k : Nat := if (hi32 y + 0x10000000#32).toNat < 0x20000000 then 1 else 0
    have hk_le : k ≤ 1 := by dsimp only [k]; split <;> omega
    have hk_iff : k = 1 ↔ (-(2 ^ 60 : Int) ≤ y.toInt ∧ y.toInt < (2 ^ 60 : Int)) := by
      have hhi := hi32_toInt y
      have hhc := BitVec.toInt_eq_toNat_cond (hi32 y)
      have hhl := (hi32 y).isLt
      have hadd_nat : (hi32 y + 0x10000000#32).toNat = ((hi32 y).toNat + 0x10000000) % 2 ^ 32 := by
        rw [BitVec.toNat_add]; rfl
      have haux : ∀ (yi : Int) (hn : Nat), hn < 2 ^ 32 →
          (if 2 * hn < 2 ^ 32 then (hn : Int) else (hn : Int) - ((2 ^ 32 : Nat) : Int)) = yi / 2 ^ 32 →
          ((hn + 0x10000000) % 2 ^ 32 < 0x20000000 ↔ (-(2 ^ 60 : Int) ≤ yi ∧ yi < (2 ^ 60 : Int))) := by
        intro yi hn _ h; by_cases h2 : 2 * hn < 2 ^ 32 <;> simp only [h2, ↓reduceIte] at h <;> omega
      have hbi := haux y.toInt (hi32 y).toNat hhl (hhc.symm.trans hhi)
      dsimp only [k]
      rw [hadd_nat]; split <;> simp_all
    have he_eq : (if k ≠ 0 then Exp.finite (-1) else Exp.finite 0).sub (.finite eb) =
        .finite (0 - eb - (k : Int)) := by
      dsimp only [k]; split <;> simp [Exp.sub] <;> omega
    have her : -1022 < 0 - eb - (k : Int) ∧ 0 - eb - (k : Int) < 1022 := by
      have hcold_eq : ufp64RcpCold b r0 = !(((if k ≠ 0 then Exp.finite (-1) else Exp.finite 0).sub b.exp).absLt 1022) := rfl
      rw [hcold_eq, hbe, he_eq, Bool.not_eq_false'] at hcold_f
      simpa [Exp.absLt, decide_eq_true_eq] using hcold_f
    have hone_v : (⟨kUfp64One, .finite 0⟩ : Ufp64).Valid := by
      unfold Ufp64.Valid kUfp64One
      exact ⟨by decide, by decide, by decide, by decide, by decide, fun _ => by decide, fun h => by omega⟩
    have hone_i : kUfp64One.toInt = 2 ^ 60 := by decide
    have hyk_toInt : (y <<< k).toInt = y.toInt * (2 ^ k : Int) := by
      have haux : ∀ (yi : Int) (kn : Nat), yi.natAbs ≤ 2 ^ 60 + 5 → kn ≤ 1 →
          -(2 ^ 63 : Int) ≤ yi * (2 ^ kn : Int) ∧ yi * (2 ^ kn : Int) < (2 ^ 63 : Int) := by
        intro yi kn _ hk; rcases (show kn = 0 ∨ kn = 1 by omega) with rfl | rfl <;> omega
      have hbnd := haux y.toInt k hy.2.2.2 hk_le
      exact bv64_shl_toInt hbnd.1 hbnd.2
    have hb_256 : 256 ∣ b.m.toInt.natAbs := (ufp64_low8_zero_iff b.m).mp hb_v.2.2.1
    have hq_range : let q60 : Rat := (kUfp64One.toInt : Rat) / (b.m.toInt : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
        ((2 ^ 60 : Nat) : Rat) ≤ (if q60 < 0 then -q60 else q60) ∧
        (if q60 < 0 then -q60 else q60) ≤ ((2 ^ 61 : Nat) : Rat) := by
      rw [hone_i]; exact rcp_q60_range_arith b.m.toInt y.toInt k hb_v.1 hb_v.2.1 hb_256 hy.1 hk_le hk_iff
    have hm_err : let q60 : Rat := (kUfp64One.toInt : Rat) / (b.m.toInt : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
        ((y <<< k).toInt : Rat) - 128 < q60 ∧ q60 < ((y <<< k).toInt : Rat) + 128 := by
      rw [hone_i, hyk_toInt]; exact rcp_m_err_arith b.m.toInt y.toInt k hb_v.1 hy.1 hk_le
    unfold ufp64Rcp ufp64RoundQuotient
    simp only [hwc_f, Bool.false_eq_true, ↓reduceIte]
    change (⟨_, (if k ≠ 0 then Exp.finite (-1) else Exp.finite 0).sub b.exp⟩ : Ufp64).Valid ∧ _
    rw [hbe, he_eq]
    have hcore := roundQuotient_fast_core (y <<< k) k 0 eb ⟨kUfp64One, .finite 0⟩ b
      hone_v hb rfl hbe hk_le her.1 her.2 hq_range hm_err
    refine ⟨hcore.1, Or.inr ?_⟩
    rw [spec_div_finite hP hone_v hb rfl hbe]
    exact hcore.2.symm

/-- **`ufp64_div` preserves `Valid` AND is bit-exact against `IEEEFloat.Spec.div`.** -/
theorem ufp64Div_spec (P : Policy) (hP : StdPolicy P) (a b : Ufp64) (r0 : BitVec 32)
    (ha : a.Valid) (hb : b.Valid) (hseed : ∀ eb, b.exp = .finite eb → RcpSeedValid b.m r0)
    (warpCold : Bool) (hw : ufp64DivCold a b r0 = true → warpCold = true) :
    (ufp64Div P a b r0 warpCold).Valid ∧
    bitsEq (ufp64ToDouble (ufp64Div P a b r0 warpCold))
           ((Spec.div P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b)).1) := by
  by_cases hwc : warpCold = true
  · unfold ufp64Div ufp64RoundQuotient
    simp only [hwc, ↓reduceIte]
    exact ⟨ufp64FromDouble_valid _, ufp64ToDouble_fromDouble _⟩
  have hwc_f : warpCold = false := Bool.eq_false_iff.mpr hwc
  have hcold_f : ufp64DivCold a b r0 = false := by
    cases h : ufp64DivCold a b r0; rfl; exact absurd (hw h) hwc
  cases hae : a.exp <;> cases hbe : b.exp
  any_goals (
    exfalso; unfold ufp64DivCold at hcold_f; simp only [hae, hbe] at hcold_f
    split at hcold_f <;> simp [Exp.sub, Exp.add, Exp.absLt] at hcold_f; done)
  rename_i ea eb
  have ha_v := ha; unfold Ufp64.Valid at ha_v; rw [hae] at ha_v; dsimp only at ha_v
  have hb_v := hb; unfold Ufp64.Valid at hb_v; rw [hbe] at hb_v; dsimp only at hb_v
  have hy := ufp64RcpQ60_spec b.m r0 ⟨hb_v.1, hb_v.2.1⟩ (hseed eb hbe)
  dsimp only at hy
  let y := ufp64RcpQ60 b.m r0
  let top := smul61Top64 a.m y
  have hy_le61 : y.toInt.natAbs ≤ 2 ^ 61 := by
    have : ∀ n : Nat, n ≤ 2 ^ 60 + 5 → n ≤ 2 ^ 61 := fun n _ => by omega
    exact this _ hy.2.2.2
  have hsm := smul61Top64_spec a.m y ha_v.2.1 hy_le61
  let k : Nat := if (hi32 top + 0x01000000#32).toNat < 0x02000000 then 1 else 0
  have hk_le : k ≤ 1 := by dsimp only [k]; split <;> omega
  have htop_b := div_top_err_arith a.m.toInt b.m.toInt y.toInt top.toInt
    ha_v.2.1 hb_v.1 hy.1 hsm.1 hsm.2
  have hk_iff : k = 1 ↔ (-(2 ^ 56 : Int) ≤ top.toInt ∧ top.toInt < (2 ^ 56 : Int)) := by
    have hhi := hi32_toInt top
    have hhc := BitVec.toInt_eq_toNat_cond (hi32 top)
    have hhl := (hi32 top).isLt
    have hadd_nat : (hi32 top + 0x01000000#32).toNat = ((hi32 top).toNat + 0x01000000) % 2 ^ 32 := by
      rw [BitVec.toNat_add]; rfl
    have haux : ∀ (ti : Int) (hn : Nat), hn < 2 ^ 32 →
        (if 2 * hn < 2 ^ 32 then (hn : Int) else (hn : Int) - ((2 ^ 32 : Nat) : Int)) = ti / 2 ^ 32 →
        ((hn + 0x01000000) % 2 ^ 32 < 0x02000000 ↔ (-(2 ^ 56 : Int) ≤ ti ∧ ti < (2 ^ 56 : Int))) := by
      intro ti hn _ h; by_cases h2 : 2 * hn < 2 ^ 32 <;> simp only [h2, ↓reduceIte] at h <;> omega
    have hbi := haux top.toInt (hi32 top).toNat hhl (hhc.symm.trans hhi)
    dsimp only [k]
    rw [hadd_nat]; split <;> simp_all
  have he_eq : (if k ≠ 0 then ((Exp.finite ea).sub (.finite eb)).add (.finite (-1))
      else (Exp.finite ea).sub (.finite eb)) = .finite (ea - eb - (k : Int)) := by
    dsimp only [k]; split <;> simp [Exp.sub, Exp.add] <;> omega
  have her : -1022 < ea - eb - (k : Int) ∧ ea - eb - (k : Int) < 1022 := by
    have hcold_eq : ufp64DivCold a b r0 = !((if k ≠ 0 then (a.exp.sub b.exp).add (.finite (-1)) else a.exp.sub b.exp).absLt 1022) := rfl
    rw [hcold_eq, hae, hbe, he_eq, Bool.not_eq_false'] at hcold_f
    simpa [Exp.absLt, decide_eq_true_eq] using hcold_f
  have htopk_toInt : (top <<< (4 + k)).toInt = top.toInt * (2 ^ (4 + k) : Int) := by
    have haux : ∀ (ti : Int) (kn : Nat), ti.natAbs ≤ 2 ^ 57 + 2 → kn ≤ 1 →
        -(2 ^ 63 : Int) ≤ ti * (2 ^ (4 + kn) : Int) ∧ ti * (2 ^ (4 + kn) : Int) < (2 ^ 63 : Int) := by
      intro ti kn _ hk; rcases (show kn = 0 ∨ kn = 1 by omega) with rfl | rfl <;> omega
    have hbnd := haux top.toInt k htop_b.2 hk_le
    exact bv64_shl_toInt hbnd.1 hbnd.2
  have ha_256 : 256 ∣ a.m.toInt.natAbs := (ufp64_low8_zero_iff a.m).mp ha_v.2.2.1
  have hb_256 : 256 ∣ b.m.toInt.natAbs := (ufp64_low8_zero_iff b.m).mp hb_v.2.2.1
  have hq_range := div_q60_range_arith a.m.toInt b.m.toInt top.toInt k
    ha_v.1 ha_v.2.1 ha_256 hb_v.1 hb_v.2.1 hb_256 htop_b.1 hk_le hk_iff
  have hm_err : let q60 : Rat := (a.m.toInt : Rat) / (b.m.toInt : Rat) * ((2 ^ (60 + k) : Nat) : Rat)
      ((top <<< (4 + k)).toInt : Rat) - 128 < q60 ∧ q60 < ((top <<< (4 + k)).toInt : Rat) + 128 := by
    rw [htopk_toInt]; exact div_m_err_arith a.m.toInt b.m.toInt top.toInt k hb_v.1 htop_b.1 hk_le
  unfold ufp64Div ufp64RoundQuotient
  simp only [hwc_f, Bool.false_eq_true, ↓reduceIte]
  change (⟨_, if k ≠ 0 then (a.exp.sub b.exp).add (.finite (-1)) else a.exp.sub b.exp⟩ : Ufp64).Valid ∧ _
  rw [hae, hbe, he_eq]
  have hcore := roundQuotient_fast_core (top <<< (4 + k)) k ea eb a b
    ha hb hae hbe hk_le her.1 her.2 hq_range hm_err
  refine ⟨hcore.1, Or.inr ?_⟩
  rw [spec_div_finite hP ha hb hae hbe]
  exact hcore.2.symm

/-- **`ufp64_rcp` preserves `Valid`.** -/
theorem ufp64Rcp_valid (P : Policy) (hP : StdPolicy P) (b : Ufp64) (r0 : BitVec 32)
    (hb : b.Valid) (hseed : ∀ eb, b.exp = .finite eb → RcpSeedValid b.m r0)
    (warpCold : Bool) (hw : ufp64RcpCold b r0 = true → warpCold = true) :
    (ufp64Rcp P b r0 warpCold).Valid :=
  (ufp64Rcp_spec P hP b r0 hb hseed warpCold hw).1

/-- **`ufp64_rcp` is bit-exact against `IEEEFloat.Spec.div` (`1.0 / b`).** -/
theorem ufp64Rcp_correct (P : Policy) (hP : StdPolicy P) (b : Ufp64) (r0 : BitVec 32)
    (hb : b.Valid) (hseed : ∀ eb, b.exp = .finite eb → RcpSeedValid b.m r0)
    (warpCold : Bool) (hw : ufp64RcpCold b r0 = true → warpCold = true) :
    bitsEq (ufp64ToDouble (ufp64Rcp P b r0 warpCold))
           ((Spec.div P Format.binary64 .nearestEven
             (ufp64ToDouble ⟨kUfp64One, .finite 0⟩) (ufp64ToDouble b)).1) :=
  (ufp64Rcp_spec P hP b r0 hb hseed warpCold hw).2

/-- **`ufp64_div` preserves `Valid`.** -/
theorem ufp64Div_valid (P : Policy) (hP : StdPolicy P) (a b : Ufp64) (r0 : BitVec 32)
    (ha : a.Valid) (hb : b.Valid) (hseed : ∀ eb, b.exp = .finite eb → RcpSeedValid b.m r0)
    (warpCold : Bool) (hw : ufp64DivCold a b r0 = true → warpCold = true) :
    (ufp64Div P a b r0 warpCold).Valid :=
  (ufp64Div_spec P hP a b r0 ha hb hseed warpCold hw).1

/-- **`ufp64_div` is bit-exact against `IEEEFloat.Spec.div`.** -/
theorem ufp64Div_correct (P : Policy) (hP : StdPolicy P) (a b : Ufp64) (r0 : BitVec 32)
    (ha : a.Valid) (hb : b.Valid) (hseed : ∀ eb, b.exp = .finite eb → RcpSeedValid b.m r0)
    (warpCold : Bool) (hw : ufp64DivCold a b r0 = true → warpCold = true) :
    bitsEq (ufp64ToDouble (ufp64Div P a b r0 warpCold))
           ((Spec.div P Format.binary64 .nearestEven
             (ufp64ToDouble a) (ufp64ToDouble b)).1) :=
  (ufp64Div_spec P hP a b r0 ha hb hseed warpCold hw).2

end Ufp64Proofs.DivSqrt
