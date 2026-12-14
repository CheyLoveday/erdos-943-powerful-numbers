import E943.Catalogue

open E943
open AdditiveCombinatorics Nat Filter
open scoped Asymptotics

namespace E943Witness

/- Statement declarations for odProof's scratch readback. -/
axiom weighted :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ u v : ℕ, 0 < u → 0 < v →
      ((E943.pairs n u v).card : ℝ) ≤ (n : ℝ)^ε

axiom ordered_powerful_pairs :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ((E943.orderedPairs n).card : ℝ) ≤ (n : ℝ)^ε

axiom erdos_943 :
    ∃ (o : ℕ → ℝ), o =o[atTop] (1 : ℕ → ℝ) ∧ ∀ᶠ n in atTop, (sumRep Powerful n) ≤ (n : ℝ)^(o n)

end E943Witness

-- The two columns count positive coordinates and all natural coordinates.
-- The catalogue's convolution agrees with the second count by sumRep_eq_card.
example : (orderedPairs 0).card = 0 ∧ (cataloguePairs 0).card = 1 := by decide +kernel
example : (orderedPairs 1).card = 0 ∧ (cataloguePairs 1).card = 2 := by decide +kernel
example : (orderedPairs 2).card = 1 ∧ (cataloguePairs 2).card = 1 := by decide +kernel
example : (orderedPairs 5).card = 2 ∧ (cataloguePairs 5).card = 2 := by decide +kernel
example : (orderedPairs 8).card = 1 ∧ (cataloguePairs 8).card = 3 := by decide +kernel
example : (orderedPairs 9).card = 2 ∧ (cataloguePairs 9).card = 4 := by decide +kernel

example : sumRep Powerful 0 = 1 := by
  rw [E943.sumRep_eq_card]
  decide +kernel

example : sumRep Powerful 9 = 4 := by
  rw [E943.sumRep_eq_card]
  decide +kernel
