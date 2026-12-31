import Ufp64Proofs

/-!
# Axiom audit for end-to-end PTX translation-validation theorems

Verifies that every top-level theorem on lifted `nvcc -O3` PTX depends only on
Lean's standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`) and
Lean's `bv_decide` LRAT-checked bit-vector decision certificates — zero `sorryAx`
and zero custom axioms.
-/

#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_from_double_equiv
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_to_double_equiv
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_roundtrip
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_mul_correct
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_sqr_correct
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_mul_rd_correct
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_mul_ru_correct
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_mul_rz_correct
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_lt_correct
#print axioms Ufp64Proofs.PtxEquiv.ptx_ufp64_eq_correct
#print axioms Ufp64Proofs.PtxAddEquiv.ptx_ufp64_add_correct
#print axioms Ufp64Proofs.PtxAddEquiv.ptx_ufp64_sub_correct
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_from_double
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_to_double
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_mul
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_sqr
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_mul_rz
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_mul_rd
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_mul_ru
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_add
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_sub
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_lt
#print axioms Ufp64Proofs.PtxArchEquiv.sm86_eq_sm120_eq
