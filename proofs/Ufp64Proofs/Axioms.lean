import Ufp64Proofs

/-!
# Axiom audit for all top-level `ufp64` theorems

Verifies that every top-level theorem depends only on Lean's standard logical
axioms (`propext`, `Classical.choice`, `Quot.sound`) and Lean's `bv_decide`
LRAT-checked bit-vector decision certificates — zero `sorryAx` and zero custom
axioms.
-/

#print axioms Ufp64Proofs.Spec.ufp64FromDouble_valid
#print axioms Ufp64Proofs.Spec.ufp64ToDouble_fromDouble
#print axioms Ufp64Proofs.Mul.ufp64Mul_valid
#print axioms Ufp64Proofs.Mul.ufp64Mul_correct
#print axioms Ufp64Proofs.Mul.ufp64Sqr_valid
#print axioms Ufp64Proofs.Mul.ufp64Sqr_correct
#print axioms Ufp64Proofs.Add.ufp64Add_valid
#print axioms Ufp64Proofs.Add.ufp64Add_correct
#print axioms Ufp64Proofs.Add.ufp64Sub_valid
#print axioms Ufp64Proofs.Add.ufp64Sub_correct
#print axioms Ufp64Proofs.Add.ufp64PureAdd_valid
#print axioms Ufp64Proofs.Add.ufp64PureAdd_correct
#print axioms Ufp64Proofs.Add.ufp64PureSub_valid
#print axioms Ufp64Proofs.Add.ufp64PureSub_correct
#print axioms Ufp64Proofs.Add.ufp64AddCancelling_valid
#print axioms Ufp64Proofs.Add.ufp64AddCancelling_correct
#print axioms Ufp64Proofs.Fma.ufp64Fma_valid
#print axioms Ufp64Proofs.Fma.ufp64Fma_correct
#print axioms Ufp64Proofs.Fma.deep_fma_iff_amt_ge21
#print axioms Ufp64Proofs.Fma.ufp64MulHi96Presplit_eq
#print axioms Ufp64Proofs.Fma.ufp64PresplitReconstruct
#print axioms Ufp64Proofs.Fma.ufp64FmaFastExactTie_valid
#print axioms Ufp64Proofs.Fma.ufp64FmaFastExactTie_correct
#print axioms Ufp64Proofs.DivSqrt.ufp64Rcp_valid
#print axioms Ufp64Proofs.DivSqrt.ufp64Rcp_correct
#print axioms Ufp64Proofs.DivSqrt.ufp64Div_valid
#print axioms Ufp64Proofs.DivSqrt.ufp64Div_correct
#print axioms Ufp64Proofs.Sqrt.ufp64Sqrt_valid
#print axioms Ufp64Proofs.Sqrt.ufp64Sqrt_correct
#print axioms Ufp64Proofs.Sqrt.ufp64Rsqrt_valid
#print axioms Ufp64Proofs.Sqrt.ufp64Rsqrt_1ulp
#print axioms Ufp64Proofs.Sqrt.ufp64Rsqrt_specials
#print axioms Ufp64Proofs.Chain.evalUfp64_valid
#print axioms Ufp64Proofs.Chain.evalUfp64_correct
#print axioms Ufp64Proofs.PureFma.ufp64FmaExactInt_valid
#print axioms Ufp64Proofs.PureFma.ufp64FmaExactInt_correct
#print axioms Ufp64Proofs.PureFma.ufp64PureFma_valid
#print axioms Ufp64Proofs.PureFma.ufp64PureFma_correct
#print axioms Ufp64Proofs.PureFma.ufp64PureFmaShipped_valid
#print axioms Ufp64Proofs.PureFma.ufp64PureFmaShipped_correct
#print axioms Ufp64Proofs.Cmp.ufp64IsNaN_correct
#print axioms Ufp64Proofs.Cmp.ufp64IsZero_correct
#print axioms Ufp64Proofs.Cmp.ufp64IsInf_correct
#print axioms Ufp64Proofs.Cmp.ufp64IsFinite_correct
#print axioms Ufp64Proofs.Cmp.ufp64Signbit_correct
#print axioms Ufp64Proofs.Cmp.makeExactOrdKey_zero_iff
#print axioms Ufp64Proofs.Cmp.makeExactOrdKey_inf_iff
#print axioms Ufp64Proofs.Cmp.makeExactOrdKey_finite_cmp
#print axioms Ufp64Proofs.Cmp.ufp64Eq_correct
#print axioms Ufp64Proofs.Cmp.ufp64Lt_correct
#print axioms Ufp64Proofs.Cmp.ufp64Le_correct
#print axioms Ufp64Proofs.Cmp.ufp64Fmin_valid
#print axioms Ufp64Proofs.Cmp.ufp64Fmax_valid
#print axioms Ufp64Proofs.Cmp.ufp64Fmin_correct
#print axioms Ufp64Proofs.Cmp.ufp64Fmax_correct
#print axioms Ufp64Proofs.Round.roundBits_ne_overflow
#print axioms Ufp64Proofs.Round.roundBits_ne_underflow
#print axioms Ufp64Proofs.Round.roundBits_ne_subnormal
#print axioms Ufp64Proofs.Round.roundBits_ne_normal
#print axioms Ufp64Proofs.Round.roundBits_exact_f64
#print axioms Ufp64Proofs.Round.ufp64RoundInt_valid
#print axioms Ufp64Proofs.Round.ufp64Trunc_valid
#print axioms Ufp64Proofs.Round.ufp64Floor_valid
#print axioms Ufp64Proofs.Round.ufp64Ceil_valid
#print axioms Ufp64Proofs.Round.ufp64Round_valid
#print axioms Ufp64Proofs.Round.ufp64Rint_valid
#print axioms Ufp64Proofs.Round.ufp64RoundInt_correct
#print axioms Ufp64Proofs.Round.ufp64Trunc_correct
#print axioms Ufp64Proofs.Round.ufp64Floor_correct
#print axioms Ufp64Proofs.Round.ufp64Ceil_correct
#print axioms Ufp64Proofs.Round.ufp64Round_correct
#print axioms Ufp64Proofs.Round.ufp64Rint_correct
#print axioms Ufp64Proofs.Round.ufp64Ldexp_valid
#print axioms Ufp64Proofs.Round.ufp64Ldexp_correct
#print axioms Ufp64Proofs.Cvt.cudaPolicy_stdF32
#print axioms Ufp64Proofs.Cvt.clz32_spec
#print axioms Ufp64Proofs.Cvt.clz64_spec_general
#print axioms Ufp64Proofs.Cvt.ieeeToIntSat_of_toInt?_some
#print axioms Ufp64Proofs.Cvt.normForCmp_spec
#print axioms Ufp64Proofs.Cvt.ufp64FromInt_valid
#print axioms Ufp64Proofs.Cvt.ufp64FromInt_correct
#print axioms Ufp64Proofs.Cvt.ufp64FromUint_valid
#print axioms Ufp64Proofs.Cvt.ufp64FromUint_correct
#print axioms Ufp64Proofs.Cvt.ufp64FromUint64_valid
#print axioms Ufp64Proofs.Cvt.ufp64FromUint64_correct
#print axioms Ufp64Proofs.Cvt.ufp64FromInt64_valid
#print axioms Ufp64Proofs.Cvt.ufp64FromInt64_correct
#print axioms Ufp64Proofs.Cvt.ufp64FromFloat_valid
#print axioms Ufp64Proofs.Cvt.ufp64FromFloat_correct
#print axioms Ufp64Proofs.Cvt.ufp64ToIntTrunc_correct
#print axioms Ufp64Proofs.Cvt.ufp64ToUintTrunc_correct
#print axioms Ufp64Proofs.Cvt.ufp64ToInt64Trunc_correct
#print axioms Ufp64Proofs.Cvt.ufp64ToUint64Trunc_correct
#print axioms Ufp64Proofs.Cvt.ufp64ToIntTrunc_of_toInt?_some
#print axioms Ufp64Proofs.Cvt.ufp64ToUintTrunc_of_toInt?_some
#print axioms Ufp64Proofs.Cvt.ufp64ToInt64Trunc_of_toInt?_some
#print axioms Ufp64Proofs.Cvt.ufp64ToUint64Trunc_of_toInt?_some
#print axioms Ufp64Proofs.Cvt.ufp64ToFloat_correct
#print axioms Ufp64Proofs.Directed.ufp64MulDir_valid
#print axioms Ufp64Proofs.Directed.ufp64MulDir_correct
