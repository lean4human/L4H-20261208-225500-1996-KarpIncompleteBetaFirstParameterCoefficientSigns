import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

open scoped BigOperators

/-- The degree-j coefficient in the normalized incomplete beta series, equation (1). -/
noncomputable def KarpIncompleteBetaFirst.coeff (a b : ℝ) (j : ℕ) : ℝ :=
  Real.Gamma (a + b + j) / (Real.Gamma b * Real.Gamma (a + j + 1))

/-- The degree-n coefficient of the normalized first-parameter Turánian, equation (6). -/
noncomputable def KarpIncompleteBetaFirst.psi (a b α β : ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (n + 1),
    (coeff (a + α) b k * coeff (a + β) b (n - k) -
      coeff a b k * coeff (a + α + β) b (n - k))

/-- Karp's Conjecture 2, covering both strict coefficient signs. -/
def wishpool_target_prop : Prop :=
  ∀ a b α β : ℝ, 0 < a → 0 < b → 0 < α → 0 < β →
    ∀ n : ℕ, (b < 1 → KarpIncompleteBetaFirst.psi a b α β n < 0) ∧
      (1 < b → 0 < KarpIncompleteBetaFirst.psi a b α β n)
