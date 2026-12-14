module

public import E943.Theorems

@[expose] public section

/-
Copyright 2025 The Formal Conjectures Authors.
Released under the Apache License, Version 2.0.
The `indicatorOne`, `sumConv`, `sumRep` and `erdos_943` declarations
are adapted from Formal Conjectures. See `docs/sources.md`.
-/

namespace Set

noncomputable def indicatorOne {α R : Type*} [One R] [Zero R] (A : Set α) : α → R :=
  indicator A (fun _ ↦ 1)

end Set

namespace AdditiveCombinatorics

def sumConv {R : Type*} [Semiring R] (f g : ℕ → R) (n : ℕ) : R :=
  ∑ p ∈ Finset.HasAntidiagonal.antidiagonal n, f p.1 * g p.2

noncomputable def sumRep (A : Set ℕ) : ℕ → ℕ :=
  sumConv (Set.indicatorOne A) (Set.indicatorOne A)

end AdditiveCombinatorics

namespace E943

open AdditiveCombinatorics Finset Filter
open scoped Asymptotics

/-- The catalogue counts all natural-number coordinates, including zero. -/
def cataloguePairs (n : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.HasAntidiagonal.antidiagonal n).filter fun p => Nat.Powerful p.1 ∧ Nat.Powerful p.2

theorem sumRep_eq_card (n : ℕ) : sumRep Nat.Powerful n = (cataloguePairs n).card := by
  classical
  unfold AdditiveCombinatorics.sumRep AdditiveCombinatorics.sumConv
  rw [cataloguePairs, card_filter]
  apply sum_congr rfl
  intro p _
  let P : Set ℕ := {a | Nat.Powerful a}
  change Set.indicatorOne P p.1 * Set.indicatorOne P p.2 = _
  have hpa : p.1 ∈ P ↔ Nat.Powerful p.1 := Iff.rfl
  have hqa : p.2 ∈ P ↔ Nat.Powerful p.2 := Iff.rfl
  by_cases hp : Nat.Powerful p.1 <;> by_cases hq : Nat.Powerful p.2 <;>
    simp [Set.indicatorOne, Set.indicator, hpa, hqa, hp, hq]

/-- At most two additional ordered pairs have a zero coordinate. -/
theorem sumRep_le_orderedPairs_add_two (n : ℕ) :
    (sumRep Nat.Powerful n : ℝ) ≤ ((orderedPairs n).card : ℝ) + 2 := by
  have hsub : cataloguePairs n ⊆ orderedPairs n ∪ {(0,n), (n,0)} := by
    rintro ⟨a,b⟩ hp
    obtain ⟨hab,ha,hb⟩ := mem_filter.mp hp
    have hsum : a + b = n := Finset.HasAntidiagonal.mem_antidiagonal.mp hab
    apply mem_union.mpr
    by_cases h0 : a = 0
    · exact Or.inr (by simp [h0, show b = n by omega])
    by_cases h1 : b = 0
    · exact Or.inr (by simp [h1, show a = n by omega])
    exact Or.inl (mem_filter.mpr
      ⟨hab, Nat.pos_of_ne_zero h0, Nat.pos_of_ne_zero h1, ha, hb⟩)
  have he : ({(0,n), (n,0)} : Finset (ℕ × ℕ)).card ≤ 2 :=
    (card_insert_le _ _).trans (by simp)
  have hc := (card_le_card hsub).trans ((card_union_le _ _).trans (Nat.add_le_add_left he _))
  rw [sumRep_eq_card]
  exact_mod_cast hc

/-- The eventual positive-pair bound implies the catalogue's little-o statement. -/
theorem catalogue_of_ordered_bound
    (h : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
        ((orderedPairs n).card : ℝ) ≤ (n : ℝ)^ε) :
    ∃ (o : ℕ → ℝ), o =o[atTop] (1 : ℕ → ℝ) ∧
      ∀ᶠ n in atTop, (sumRep Nat.Powerful n) ≤ (n : ℝ)^(o n) := by
  apply exponent (fun n => (sumRep Nat.Powerful n : ℝ))
  intro ε hε
  have hhalf : 0 < ε/2 := by positivity
  have ht : Tendsto (fun n : ℕ => (n : ℝ)^(ε/2)) atTop atTop :=
    (tendsto_rpow_atTop hhalf).comp tendsto_natCast_atTop_atTop
  filter_upwards [h (ε/2) hhalf, ht.eventually (eventually_ge_atTop (2 : ℝ)),
    eventually_gt_atTop (0 : ℕ)] with n hn ht₂ hn₀
  let t := (n : ℝ)^(ε/2)
  have ht₀ : 0 ≤ t := zero_le_two.trans ht₂
  calc
    (sumRep Nat.Powerful n : ℝ) ≤ ((orderedPairs n).card : ℝ) + 2 :=
      sumRep_le_orderedPairs_add_two n
    _ ≤ t + 2 := add_le_add hn le_rfl
    _ ≤ t + t := add_le_add le_rfl ht₂
    _ = t * 2 := by ring
    _ ≤ t*t := mul_le_mul_of_nonneg_left ht₂ ht₀
    _ = (n : ℝ)^ε := by
      dsimp only [t]
      rw [← Real.rpow_add (Nat.cast_pos.mpr hn₀), add_halves]

end E943

open AdditiveCombinatorics Nat Filter
open scoped Asymptotics

namespace Erdos943

/-- The statement of Erdős 943 in Formal Conjectures at commit b7b27215. -/
theorem erdos_943 :
    ∃ (o : ℕ → ℝ), o =o[atTop] (1 : ℕ → ℝ) ∧ ∀ᶠ n in atTop, (sumRep Powerful n) ≤ (n : ℝ)^(o n) := by
  exact E943.catalogue_of_ordered_bound ordered_powerful_pairs

end Erdos943
