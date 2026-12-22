import AbhyankarSathaye

namespace Submission

/-- Target statement: counterexample to the Abhyankar–Sathaye embedding conjecture
in every dimension `n ≥ 4` over `ℂ`. -/
abbrev Target : Prop :=
  ∀ (n : ℕ), 4 ≤ n →
    ∃ F : MvPolynomial (Fin n) ℂ,
      Nonempty ((MvPolynomial (Fin n) ℂ ⧸ Ideal.span {F}) ≃ₐ[ℂ]
        MvPolynomial (Fin (n - 1)) ℂ) ∧
      ¬ ∃ (equiv : MvPolynomial (Fin n) ℂ ≃ₐ[ℂ] MvPolynomial (Fin n) ℂ)
        (index : Fin n), equiv (MvPolynomial.X index) = F

/-- Verified Lean 4 disproof of the Abhyankar–Sathaye conjecture for `n ≥ 4`. -/
theorem solution : Target :=
  fun n hn => AbhyankarSathaye.exists_noncoordinate_polynomial n hn

end Submission
