module

public import E943.Asymptotics
public import E943.SharpDependency

@[expose] public section

namespace Erdos943

open Filter

/-- Uniform subpower growth for positive ordered solutions with positive weights. -/
theorem weighted :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ u v : ℕ, 0 < u → 0 < v →
      ((E943.pairs n u v).card : ℝ) ≤ (n : ℝ)^ε := by
  intro ε hε
  filter_upwards [E943.weighted_with_endpoints E943.fromOpenAI hε] with n hn
  intro u v hu hv
  exact (le_add_of_nonneg_right (by norm_num : (0 : ℝ) ≤ 2)).trans (hn u v hu hv)

/-- Erdős problem 943. For every positive exponent, the number of ordered
pairs of positive powerful numbers summing to `n` is eventually at most
`n` raised to that exponent. -/
theorem ordered_powerful_pairs :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ((E943.orderedPairs n).card : ℝ) ≤ (n : ℝ)^ε := by
  intro ε hε
  filter_upwards [weighted ε hε] with n hn
  rw [E943.orderedPairs_eq_pairs]
  exact hn 1 1 (by decide) (by decide)

end Erdos943
