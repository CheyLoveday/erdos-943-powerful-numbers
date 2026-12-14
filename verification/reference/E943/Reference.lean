import E943.Asymptotics
import E943.SharpDependency

/-
Copyright 2025 The Formal Conjectures Authors.
Released under the Apache License, Version 2.0.
The catalogue definitions and target use the Formal Conjectures specification.
-/
namespace Set

noncomputable def indicatorOne {α R : Type*} [One R] [Zero R] (A : Set α) : α → R :=
  Set.indicator A (fun _ => 1)

end Set

namespace AdditiveCombinatorics

def sumConv {R : Type*} [Semiring R] (f g : ℕ → R) (n : ℕ) : R :=
  (Finset.HasAntidiagonal.antidiagonal n).sum (fun p => f p.1 * g p.2)

noncomputable def sumRep (A : Set ℕ) : ℕ → ℕ :=
  sumConv (Set.indicatorOne A) (Set.indicatorOne A)

end AdditiveCombinatorics

namespace E943

open AdditiveCombinatorics Finset

def cataloguePairs (n : ℕ) : Finset (ℕ × ℕ) :=
  Finset.filter (fun p => Nat.Powerful p.1 ∧ Nat.Powerful p.2) (Finset.HasAntidiagonal.antidiagonal n)

private theorem catalogue_count (n : ℕ) :
    sumRep Nat.Powerful n = (cataloguePairs n).card := by
  classical
  unfold AdditiveCombinatorics.sumRep AdditiveCombinatorics.sumConv
  rw [cataloguePairs, card_filter]
  apply sum_congr rfl
  intro p _
  let powerful : Set ℕ := {a | Nat.Powerful a}
  change Set.indicatorOne powerful p.1 * Set.indicatorOne powerful p.2 = _
  have h₁ : p.1 ∈ powerful ↔ Nat.Powerful p.1 := Iff.rfl
  have h₂ : p.2 ∈ powerful ↔ Nat.Powerful p.2 := Iff.rfl
  by_cases ha : Nat.Powerful p.1 <;> by_cases hb : Nat.Powerful p.2 <;>
    simp [Set.indicatorOne, Set.indicator, h₁, h₂, ha, hb]

private theorem at_most_two_endpoints (n : ℕ) :
    (sumRep Nat.Powerful n : ℝ) ≤ ((pairs n 1 1).card : ℝ) + 2 := by
  let ends : Finset (ℕ × ℕ) := {(0, n), (n, 0)}
  have hends : ends.card ≤ 2 := by
    refine (card_insert_le _ _).trans ?_
    simp
  have hsubset : cataloguePairs n ⊆ orderedPairs n ∪ ends := by
    rintro ⟨a, b⟩ hp
    obtain ⟨hab, ha, hb⟩ := mem_filter.mp hp
    have hsum : a + b = n := Finset.HasAntidiagonal.mem_antidiagonal.mp hab
    apply mem_union.mpr
    by_cases hpos : 0 < a ∧ 0 < b
    · exact Or.inl (mem_filter.mpr ⟨hab, hpos.1, hpos.2, ha, hb⟩)
    · apply Or.inr
      have hz : a = 0 ∨ b = 0 := by omega
      rcases hz with h | h
      · have hb' : b = n := by omega
        simp [ends, h, hb']
      · have ha' : a = n := by omega
        simp [ends, h, ha']
  have hcount : (cataloguePairs n).card ≤ (orderedPairs n).card + 2 :=
    (card_le_card hsubset).trans ((card_union_le _ _).trans (Nat.add_le_add_left hends _))
  rw [catalogue_count, ← orderedPairs_eq_pairs]
  exact_mod_cast hcount

end E943

namespace Erdos943

open AdditiveCombinatorics Nat Filter
open scoped Asymptotics

theorem weighted :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ u v : ℕ, 0 < u → 0 < v →
      ((E943.pairs n u v).card : ℝ) ≤ (n : ℝ)^ε := by
  intro ε hε
  refine (E943.weighted_with_endpoints E943.fromOpenAI hε).mono ?_
  intro n hn u v hu hv
  linarith only [hn u v hu hv]

theorem ordered_powerful_pairs :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ((E943.orderedPairs n).card : ℝ) ≤ (n : ℝ)^ε := by
  intro ε hε
  refine (weighted ε hε).mono ?_
  intro n hn
  simpa only [E943.orderedPairs_eq_pairs] using hn 1 1 one_pos one_pos

theorem erdos_943 :
    ∃ (o : ℕ → ℝ), o =o[atTop] (1 : ℕ → ℝ) ∧ ∀ᶠ n in atTop, (sumRep Powerful n) ≤ (n : ℝ)^(o n) := by
  apply E943.exponent (fun n => (sumRep Powerful n : ℝ))
  intro ε hε
  refine (E943.weighted_with_endpoints E943.fromOpenAI hε).mono ?_
  intro n hn
  exact (E943.at_most_two_endpoints n).trans (hn 1 1 one_pos one_pos)

end Erdos943
