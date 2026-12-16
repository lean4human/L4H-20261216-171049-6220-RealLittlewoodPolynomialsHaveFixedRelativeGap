import Mathlib

open scoped Polynomial

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ᶠ n : ℕ in Filter.atTop,
      ∀ P : ℂ[X], P.natDegree = n →
        (∀ k : ℕ, k ≤ n → P.coeff k = -1 ∨ P.coeff k = 1) →
        (⨆ z : Metric.sphere (0 : ℂ) 1, ‖P.eval (z : ℂ)‖) >
          (1 + c) * Real.sqrt (n : ℝ)
