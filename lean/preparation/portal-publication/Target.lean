import Mathlib

/-- The least host order forcing a triangle or an independent set of size k. -/
noncomputable def E544RamseyNumber (k : ℕ) : ℕ :=
  sInf {n : ℕ | ∀ G : SimpleGraph (Fin n),
    (SimpleGraph.completeGraph (Fin 3)).IsContained G ∨
      (SimpleGraph.completeGraph (Fin k)).IsContained Gᶜ}

/-- The signed difference of the two consecutive Ramsey numbers at index s. -/
noncomputable def E544RamseyGap (s : ℕ) : ℤ :=
  (E544RamseyNumber s : ℤ) - (E544RamseyNumber (s - 1) : ℤ)

def wishpool_target_prop : Prop :=
  ∃ d : ℤ, 2 ≤ d ∧ ∀ s : ℕ, 2 ≤ s →
    E544RamseyGap s - E544RamseyGap (s + 1) ≤ d
