import Ufp64Proofs.Mul
import Ufp64Proofs.Add
import Ufp64Proofs.Fma
import Ufp64Proofs.DivSqrt
import Ufp64Proofs.Sqrt

/-!
# End-to-end chain bit-exactness theorem for `ufp64`

Proves by structural induction over arbitrary expression DAGs/trees `Ufp64Expr`
that unpacking IEEE-754 binary64 inputs once at the leaves, evaluating an
arbitrary chain of `ufp64` operations (`add`, `sub`, `add_cancelling`, `mul`,
`sqr`, `fma`, `rcp`, `div`, `sqrt`) while staying unpacked throughout, and
packing back to binary64 once at the root produces the exact same bits (up to
NaN payload) as evaluating the same expression directly in IEEE-754 binary64
under any standard non-flushing IEEE-754 policy `StdPolicy P`.
-/

namespace Ufp64Proofs.Chain

open IEEEFloat
open Ufp64Proofs.Ptx
open Ufp64Proofs.Spec
open Ufp64Proofs.Mul
open Ufp64Proofs.Add
open Ufp64Proofs.Fma
open Ufp64Proofs.DivSqrt
open Ufp64Proofs.Sqrt

/-! ## `bitsEq` congruence lemmas for `IEEEFloat.Spec` operations -/

private theorem spec_sqrt_bitsEq_congr {P : Policy} (hP : StdPolicy P)
    {a a' : F64Bits} (ha : bitsEq a a') :
    bitsEq ((Spec.sqrt P Format.binary64 .nearestEven a).1)
           ((Spec.sqrt P Format.binary64 .nearestEven a').1) := by
  rcases ha with ⟨hna, hna'⟩ | rfl
  · obtain ⟨r, hr, hrn⟩ := hP.nan1_some a hna
    obtain ⟨r', hr', hrn'⟩ := hP.nan1_some a' hna'
    have h1 : (Spec.sqrt P Format.binary64 .nearestEven a).1 = r.1 := by
      unfold Spec.sqrt Policy.unpack1; rw [hP.no_flush_in]; dsimp only; rw [hr]
    have h2 : (Spec.sqrt P Format.binary64 .nearestEven a').1 = r'.1 := by
      unfold Spec.sqrt Policy.unpack1; rw [hP.no_flush_in]; dsimp only; rw [hr']
    rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
  · exact bitsEq_refl _

private theorem spec_add_bitsEq_congr {P : Policy} (hP : StdPolicy P)
    {a a' b b' : F64Bits} (ha : bitsEq a a') (hb : bitsEq b b') :
    bitsEq ((Spec.add P Format.binary64 .nearestEven a b).1)
           ((Spec.add P Format.binary64 .nearestEven a' b').1) := by
  rcases ha with ⟨hna, hna'⟩ | rfl
  · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inl hna)
    obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a' b' (Or.inl hna')
    have h1 : (Spec.add P Format.binary64 .nearestEven a b).1 = r.1 := by
      unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
    have h2 : (Spec.add P Format.binary64 .nearestEven a' b').1 = r'.1 := by
      unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
    rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
  · rcases hb with ⟨hnb, hnb'⟩ | rfl
    · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inr hnb)
      obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a b' (Or.inr hnb')
      have h1 : (Spec.add P Format.binary64 .nearestEven a b).1 = r.1 := by
        unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
      have h2 : (Spec.add P Format.binary64 .nearestEven a b').1 = r'.1 := by
        unfold Spec.add Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
      rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
    · exact bitsEq_refl _

private theorem spec_sub_bitsEq_congr {P : Policy} (hP : StdPolicy P)
    {a a' b b' : F64Bits} (ha : bitsEq a a') (hb : bitsEq b b') :
    bitsEq ((Spec.sub P Format.binary64 .nearestEven a b).1)
           ((Spec.sub P Format.binary64 .nearestEven a' b').1) := by
  rcases ha with ⟨hna, hna'⟩ | rfl
  · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inl hna)
    obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a' b' (Or.inl hna')
    have h1 : (Spec.sub P Format.binary64 .nearestEven a b).1 = r.1 := by
      unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
    have h2 : (Spec.sub P Format.binary64 .nearestEven a' b').1 = r'.1 := by
      unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
    rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
  · rcases hb with ⟨hnb, hnb'⟩ | rfl
    · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inr hnb)
      obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a b' (Or.inr hnb')
      have h1 : (Spec.sub P Format.binary64 .nearestEven a b).1 = r.1 := by
        unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
      have h2 : (Spec.sub P Format.binary64 .nearestEven a b').1 = r'.1 := by
        unfold Spec.sub Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
      rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
    · exact bitsEq_refl _

private theorem spec_mul_bitsEq_congr {P : Policy} (hP : StdPolicy P)
    {a a' b b' : F64Bits} (ha : bitsEq a a') (hb : bitsEq b b') :
    bitsEq ((Spec.mul P Format.binary64 .nearestEven a b).1)
           ((Spec.mul P Format.binary64 .nearestEven a' b').1) := by
  rcases ha with ⟨hna, hna'⟩ | rfl
  · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inl hna)
    obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a' b' (Or.inl hna')
    have h1 : (Spec.mul P Format.binary64 .nearestEven a b).1 = r.1 := by
      unfold Spec.mul Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
    have h2 : (Spec.mul P Format.binary64 .nearestEven a' b').1 = r'.1 := by
      unfold Spec.mul Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
    rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
  · rcases hb with ⟨hnb, hnb'⟩ | rfl
    · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inr hnb)
      obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a b' (Or.inr hnb')
      have h1 : (Spec.mul P Format.binary64 .nearestEven a b).1 = r.1 := by
        unfold Spec.mul Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
      have h2 : (Spec.mul P Format.binary64 .nearestEven a b').1 = r'.1 := by
        unfold Spec.mul Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
      rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
    · exact bitsEq_refl _

private theorem spec_div_bitsEq_congr {P : Policy} (hP : StdPolicy P)
    {a a' b b' : F64Bits} (ha : bitsEq a a') (hb : bitsEq b b') :
    bitsEq ((Spec.div P Format.binary64 .nearestEven a b).1)
           ((Spec.div P Format.binary64 .nearestEven a' b').1) := by
  rcases ha with ⟨hna, hna'⟩ | rfl
  · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inl hna)
    obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a' b' (Or.inl hna')
    have h1 : (Spec.div P Format.binary64 .nearestEven a b).1 = r.1 := by
      unfold Spec.div Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
    have h2 : (Spec.div P Format.binary64 .nearestEven a' b').1 = r'.1 := by
      unfold Spec.div Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
    rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
  · rcases hb with ⟨hnb, hnb'⟩ | rfl
    · obtain ⟨r, hr, hrn⟩ := hP.nan2_some a b (Or.inr hnb)
      obtain ⟨r', hr', hrn'⟩ := hP.nan2_some a b' (Or.inr hnb')
      have h1 : (Spec.div P Format.binary64 .nearestEven a b).1 = r.1 := by
        unfold Spec.div Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr]
      have h2 : (Spec.div P Format.binary64 .nearestEven a b').1 = r'.1 := by
        unfold Spec.div Policy.unpack2; rw [hP.no_flush_in]; dsimp only; rw [hr']
      rw [h1, h2]; exact bitsEq_of_isNaN hrn hrn'
    · exact bitsEq_refl _

private theorem spec_fma_isNaN_of_nan3 {P : Policy} (hP : StdPolicy P)
    {a b c : F64Bits}
    (h : Bits.isNaN (f := Format.binary64) a = true ∨
         Bits.isNaN (f := Format.binary64) b = true ∨
         Bits.isNaN (f := Format.binary64) c = true) :
    Bits.isNaN (f := Format.binary64)
      (Spec.fma P Format.binary64 .nearestEven a b c).1 = true := by
  obtain ⟨r, hr, hrn⟩ := hP.nan3_some a b c h
  unfold Spec.fma Policy.unpack3
  rw [hP.no_flush_in]; dsimp only; rw [hr]; dsimp only
  generalize (P.fmaZeroInfQNaN &&
      ((decode (f := Format.binary64) a).isZero && (decode (f := Format.binary64) b).isInf ||
       (decode (f := Format.binary64) a).isInf && (decode (f := Format.binary64) b).isZero) &&
      Bits.isQNaN (f := Format.binary64) c &&
      !Bits.isNaN (f := Format.binary64) a &&
      !Bits.isNaN (f := Format.binary64) b) = flag
  cases flag
  · exact hrn
  · exact hP.nan_lawful.defaultNaN_isNaN Format.binary64 Format.binary64_wf

private theorem spec_fma_bitsEq_congr {P : Policy} (hP : StdPolicy P)
    {a a' b b' c c' : F64Bits} (ha : bitsEq a a') (hb : bitsEq b b') (hc : bitsEq c c') :
    bitsEq ((Spec.fma P Format.binary64 .nearestEven a b c).1)
           ((Spec.fma P Format.binary64 .nearestEven a' b' c').1) := by
  rcases ha with ⟨hna, hna'⟩ | rfl
  · exact bitsEq_of_isNaN
      (spec_fma_isNaN_of_nan3 hP (Or.inl hna))
      (spec_fma_isNaN_of_nan3 hP (Or.inl hna'))
  · rcases hb with ⟨hnb, hnb'⟩ | rfl
    · exact bitsEq_of_isNaN
        (spec_fma_isNaN_of_nan3 hP (Or.inr (Or.inl hnb)))
        (spec_fma_isNaN_of_nan3 hP (Or.inr (Or.inl hnb')))
    · rcases hc with ⟨hnc, hnc'⟩ | rfl
      · exact bitsEq_of_isNaN
          (spec_fma_isNaN_of_nan3 hP (Or.inr (Or.inr hnc)))
          (spec_fma_isNaN_of_nan3 hP (Or.inr (Or.inr hnc')))
      · exact bitsEq_refl _

theorem ufp64ToDouble_one :
    ufp64ToDouble ⟨kUfp64One, .finite 0⟩ = 0x3FF0000000000000#64 := by
  decide

/-! ## Expression language for unpacked `ufp64` chains -/

/-- An arbitrary expression tree of bit-exact `ufp64` operations, carrying each
operation's warp-uniform cold flag(s) and hardware MUFU seed(s). -/
inductive Ufp64Expr where
  | val (x : F64Bits)
  | add (a b : Ufp64Expr) (warpCold1 warpCold2 : Bool)
  | sub (a b : Ufp64Expr) (warpCold1 warpCold2 : Bool)
  | addCancelling (a b : Ufp64Expr) (warpCold1 warpCold2 : Bool)
  | mul (a b : Ufp64Expr) (warpCold1 warpCold2 : Bool)
  | sqr (a : Ufp64Expr) (warpCold1 warpCold2 : Bool)
  | fma (a b c : Ufp64Expr) (warpCold1 warpCold2 : Bool)
  | rcp (b : Ufp64Expr) (r0_q30 : BitVec 32) (warpCold : Bool)
  | div (a b : Ufp64Expr) (r0_q30 : BitVec 32) (warpCold : Bool)
  | sqrt (a : Ufp64Expr) (y0_q23 s0_q23 : Nat) (second : Int)

/-- Unpacked evaluation: converts `double → ufp64` only at the leaves and keeps
every intermediate value unpacked. -/
def evalUfp64 (P : Policy) : Ufp64Expr → Ufp64
  | .val x => ufp64FromDouble x
  | .add a b wc1 wc2 => ufp64Add P (evalUfp64 P a) (evalUfp64 P b) wc1 wc2
  | .sub a b wc1 wc2 => ufp64Sub P (evalUfp64 P a) (evalUfp64 P b) wc1 wc2
  | .addCancelling a b wc1 wc2 => ufp64AddCancelling P (evalUfp64 P a) (evalUfp64 P b) wc1 wc2
  | .mul a b wc1 wc2 => ufp64Mul P (evalUfp64 P a) (evalUfp64 P b) wc1 wc2
  | .sqr a wc1 wc2 => ufp64Sqr P (evalUfp64 P a) wc1 wc2
  | .fma a b c wc1 wc2 => ufp64Fma P (evalUfp64 P a) (evalUfp64 P b) (evalUfp64 P c) wc1 wc2
  | .rcp b r0 wc => ufp64Rcp P (evalUfp64 P b) r0 wc
  | .div a b r0 wc => ufp64Div P (evalUfp64 P a) (evalUfp64 P b) r0 wc
  | .sqrt a y0 s0 sec => ufp64Sqrt (evalUfp64 P a) y0 s0 sec

/-- Reference IEEE-754 binary64 evaluation directly via `IEEEFloat.Spec`. -/
def evalIEEE (P : Policy) : Ufp64Expr → F64Bits
  | .val x => x
  | .add a b _ _ => (Spec.add P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P b)).1
  | .sub a b _ _ => (Spec.sub P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P b)).1
  | .addCancelling a b _ _ => (Spec.add P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P b)).1
  | .mul a b _ _ => (Spec.mul P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P b)).1
  | .sqr a _ _ => (Spec.mul P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P a)).1
  | .fma a b c _ _ => (Spec.fma P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P b) (evalIEEE P c)).1
  | .rcp b _ _ => (Spec.div P Format.binary64 .nearestEven 0x3FF0000000000000#64 (evalIEEE P b)).1
  | .div a b _ _ => (Spec.div P Format.binary64 .nearestEven (evalIEEE P a) (evalIEEE P b)).1
  | .sqrt a _ _ _ => (Spec.sqrt P Format.binary64 .nearestEven (evalIEEE P a)).1

/-- Warp-ballot and hardware MUFU seed preconditions for every node in an expression tree. -/
def Ufp64Expr.WellFormed (P : Policy) : Ufp64Expr → Prop
  | .val _ => True
  | .add a b wc1 wc2 =>
    let ua := evalUfp64 P a; let ub := evalUfp64 P b
    a.WellFormed P ∧ b.WellFormed P ∧
    (ufp64AddCold1 ua ub = true → wc1 = true) ∧
    (ufp64AddCold2 ua ub = true → wc2 = true)
  | .sub a b wc1 wc2 =>
    let ua := evalUfp64 P a; let ub := evalUfp64 P b
    a.WellFormed P ∧ b.WellFormed P ∧
    (ufp64AddCold1 ua ⟨-ub.m, ub.exp⟩ = true → wc1 = true) ∧
    (ufp64AddCold2 ua ⟨-ub.m, ub.exp⟩ = true → wc2 = true)
  | .addCancelling a b wc1 wc2 =>
    let ua := evalUfp64 P a; let ub := evalUfp64 P b
    a.WellFormed P ∧ b.WellFormed P ∧
    (ufp64AddCancellingCold1 ua ub = true → wc1 = true) ∧
    (ufp64AddCancellingCold2 ua ub = true → wc2 = true)
  | .mul a b wc1 wc2 =>
    let ua := evalUfp64 P a; let ub := evalUfp64 P b
    let p := ufp64MulExact ua.m ub.m
    let topHi := hi32 p.top; let topLo := lo32 p.top
    let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
    let sh : Nat := if big then 3 else 4
    let lo := ptxFunnelShl p.mid topLo sh
    let e0 := ua.exp.add ub.exp
    let e := if big then e0.add (.finite 1) else e0
    a.WellFormed P ∧ b.WellFormed P ∧
    (((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → wc1 = true) ∧
    ((!(e.absLt 1022) && (e != .negInf)) = true → wc2 = true)
  | .sqr a wc1 wc2 =>
    let ua := evalUfp64 P a
    let p := ufp64SqrProduct ua.m
    let topHi := hi32 p.top; let topLo := lo32 p.top
    let big := (topHi + 0x02000000#32).toNat ≥ 0x04000000
    let sh : Nat := if big then 3 else 4
    let lo := ptxFunnelShl p.mid topLo sh
    let e0 := ua.exp.add ua.exp
    let e := if big then e0.add (.finite 1) else e0
    a.WellFormed P ∧
    (((((lo ^^^ 0x80#32) &&& 0xFF#32) == 0#32) || !(e.absLt 1022)) = true → wc1 = true) ∧
    ((!(e.absLt 1022) && (e != .negInf)) = true → wc2 = true)
  | .fma a b c wc1 wc2 =>
    let ua := evalUfp64 P a; let ub := evalUfp64 P b; let uc := evalUfp64 P c
    a.WellFormed P ∧ b.WellFormed P ∧ c.WellFormed P ∧
    (ufp64FmaCold1 ua ub uc = true → wc1 = true) ∧
    (ufp64FmaCold2 ua ub uc = true → wc2 = true)
  | .rcp b r0 wc =>
    let ub := evalUfp64 P b
    b.WellFormed P ∧
    (∀ eb, ub.exp = .finite eb → RcpSeedValid ub.m r0) ∧
    (ufp64RcpCold ub r0 = true → wc = true)
  | .div a b r0 wc =>
    let ua := evalUfp64 P a; let ub := evalUfp64 P b
    a.WellFormed P ∧ b.WellFormed P ∧
    (∀ eb, ub.exp = .finite eb → RcpSeedValid ub.m r0) ∧
    (ufp64DivCold ua ub r0 = true → wc = true)
  | .sqrt a y0 s0 sec =>
    let ua := evalUfp64 P a
    a.WellFormed P ∧
    (∀ ea, ua.exp = .finite ea → 0 < ua.m.toInt →
      SqrtSeedValid ua.m (expOdd ua.exp) y0 s0 sec)

/-! ## Chain preservation and bit-exactness theorem -/

theorem evalUfp64_spec (P : Policy) (hP : StdPolicy P) (e : Ufp64Expr)
    (hwf : e.WellFormed P) :
    (evalUfp64 P e).Valid ∧
    bitsEq (ufp64ToDouble (evalUfp64 P e)) (evalIEEE P e) := by
  induction e with
  | val x =>
    exact ⟨ufp64FromDouble_valid x, ufp64ToDouble_fromDouble x⟩
  | add a b wc1 wc2 iha ihb =>
    rcases hwf with ⟨hwa, hwb, hw1, hw2⟩
    obtain ⟨hva, hea⟩ := iha hwa
    obtain ⟨hvb, heb⟩ := ihb hwb
    refine ⟨ufp64Add_valid P hP _ _ hva hvb wc1 wc2 hw1 hw2, ?_⟩
    exact bitsEq_trans (ufp64Add_correct P hP _ _ hva hvb wc1 wc2 hw1 hw2)
      (spec_add_bitsEq_congr hP hea heb)
  | sub a b wc1 wc2 iha ihb =>
    rcases hwf with ⟨hwa, hwb, hw1, hw2⟩
    obtain ⟨hva, hea⟩ := iha hwa
    obtain ⟨hvb, heb⟩ := ihb hwb
    refine ⟨ufp64Sub_valid P hP _ _ hva hvb wc1 wc2 hw1 hw2, ?_⟩
    exact bitsEq_trans (ufp64Sub_correct P hP _ _ hva hvb wc1 wc2 hw1 hw2)
      (spec_sub_bitsEq_congr hP hea heb)
  | addCancelling a b wc1 wc2 iha ihb =>
    rcases hwf with ⟨hwa, hwb, hw1, hw2⟩
    obtain ⟨hva, hea⟩ := iha hwa
    obtain ⟨hvb, heb⟩ := ihb hwb
    refine ⟨ufp64AddCancelling_valid P hP _ _ hva hvb wc1 wc2 hw1 hw2, ?_⟩
    exact bitsEq_trans (ufp64AddCancelling_correct P hP _ _ hva hvb wc1 wc2 hw1 hw2)
      (spec_add_bitsEq_congr hP hea heb)
  | mul a b wc1 wc2 iha ihb =>
    rcases hwf with ⟨hwa, hwb, hw1, hw2⟩
    obtain ⟨hva, hea⟩ := iha hwa
    obtain ⟨hvb, heb⟩ := ihb hwb
    refine ⟨ufp64Mul_valid P _ _ hva hvb wc1 wc2 hw1 hw2, ?_⟩
    exact bitsEq_trans (ufp64Mul_correct P hP _ _ hva hvb wc1 wc2 hw1 hw2)
      (spec_mul_bitsEq_congr hP hea heb)
  | sqr a wc1 wc2 iha =>
    rcases hwf with ⟨hwa, hw1, hw2⟩
    obtain ⟨hva, hea⟩ := iha hwa
    refine ⟨ufp64Sqr_valid P _ hva wc1 wc2 hw1 hw2, ?_⟩
    exact bitsEq_trans (ufp64Sqr_correct P hP _ hva wc1 wc2 hw1 hw2)
      (spec_mul_bitsEq_congr hP hea hea)
  | fma a b c wc1 wc2 iha ihb ihc =>
    rcases hwf with ⟨hwa, hwb, hwc, hw1, hw2⟩
    obtain ⟨hva, hea⟩ := iha hwa
    obtain ⟨hvb, heb⟩ := ihb hwb
    obtain ⟨hvc, hec⟩ := ihc hwc
    refine ⟨ufp64Fma_valid P hP _ _ _ hva hvb hvc wc1 wc2 hw1 hw2, ?_⟩
    exact bitsEq_trans (ufp64Fma_correct P hP _ _ _ hva hvb hvc wc1 wc2 hw1 hw2)
      (spec_fma_bitsEq_congr hP hea heb hec)
  | rcp b r0 wc ihb =>
    rcases hwf with ⟨hwb, hseed, hw⟩
    obtain ⟨hvb, heb⟩ := ihb hwb
    refine ⟨ufp64Rcp_valid P hP _ r0 hvb hseed wc hw, ?_⟩
    have h1 := ufp64Rcp_correct P hP _ r0 hvb hseed wc hw
    rw [ufp64ToDouble_one] at h1
    exact bitsEq_trans h1 (spec_div_bitsEq_congr hP (bitsEq_refl _) heb)
  | div a b r0 wc iha ihb =>
    rcases hwf with ⟨hwa, hwb, hseed, hw⟩
    obtain ⟨hva, hea⟩ := iha hwa
    obtain ⟨hvb, heb⟩ := ihb hwb
    refine ⟨ufp64Div_valid P hP _ _ r0 hva hvb hseed wc hw, ?_⟩
    exact bitsEq_trans (ufp64Div_correct P hP _ _ r0 hva hvb hseed wc hw)
      (spec_div_bitsEq_congr hP hea heb)
  | sqrt a y0 s0 sec iha =>
    rcases hwf with ⟨hwa, hseed⟩
    obtain ⟨hva, hea⟩ := iha hwa
    refine ⟨ufp64Sqrt_valid P hP _ y0 s0 sec hva hseed, ?_⟩
    exact bitsEq_trans (ufp64Sqrt_correct P hP _ y0 s0 sec hva hseed)
      (spec_sqrt_bitsEq_congr hP hea)

/-- **Every well-formed unpacked `ufp64` expression produces a `Valid` value.** -/
theorem evalUfp64_valid (P : Policy) (hP : StdPolicy P) (e : Ufp64Expr)
    (hwf : e.WellFormed P) : (evalUfp64 P e).Valid :=
  (evalUfp64_spec P hP e hwf).1

/-- **End-to-end chain bit-exactness**: unpacking once at the leaves, evaluating
any well-formed chain of `ufp64` operations unpacked, and packing once at the
root produces the exact same IEEE-754 binary64 bits (up to NaN payload) as
evaluating the expression directly with `IEEEFloat.Spec`. -/
theorem evalUfp64_correct (P : Policy) (hP : StdPolicy P) (e : Ufp64Expr)
    (hwf : e.WellFormed P) :
    bitsEq (ufp64ToDouble (evalUfp64 P e)) (evalIEEE P e) :=
  (evalUfp64_spec P hP e hwf).2

end Ufp64Proofs.Chain
