import OAI.AlgebraicGeometry.AbhyankarSathaye.Counterexample

namespace AbhyankarSathaye

/-- Disproof of the Abhyankar–Sathaye embedding conjecture over `ℂ` in every dimension `n ≥ 4`:
there exists `F ∈ ℂ[X₀, …, Xₙ₋₁]` with `ℂ[X₀, …, Xₙ₋₁] / (F) ≃ₐ[ℂ] ℂ[Y₀, …, Yₙ₋₂]`
that is not a coordinate of `ℂ[X₀, …, Xₙ₋₁]`. -/
theorem exists_noncoordinate_polynomial (n : ℕ) (hn : 4 ≤ n) :
    ∃ F : MvPolynomial (Fin n) ℂ,
      Nonempty ((MvPolynomial (Fin n) ℂ ⧸ Ideal.span {F}) ≃ₐ[ℂ]
        MvPolynomial (Fin (n - 1)) ℂ) ∧
      ¬ ∃ (equiv : MvPolynomial (Fin n) ℂ ≃ₐ[ℂ] MvPolynomial (Fin n) ℂ)
        (index : Fin n), equiv (MvPolynomial.X index) = F :=
  OAI.AbhyankarSathaye.exists_noncoordinate_polynomial n hn

end AbhyankarSathaye
