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
#print axioms Ufp64Proofs.Add.ufp64AddCancelling_valid
#print axioms Ufp64Proofs.Add.ufp64AddCancelling_correct
#print axioms Ufp64Proofs.Fma.ufp64Fma_valid
#print axioms Ufp64Proofs.Fma.ufp64Fma_correct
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
