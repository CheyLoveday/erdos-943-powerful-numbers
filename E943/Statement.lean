module

public import Mathlib

@[expose] public section

/-
Copyright 2025 The Formal Conjectures Authors.
Released under the Apache License, Version 2.0.
The `Full`, `Powerful` and decidability declarations are adapted from
`FormalConjecturesForMathlib/Data/Nat/Full.lean`.
See `docs/sources.md` for the pinned source.
-/

namespace Nat

def Full (k n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p ^ k ∣ n

instance Full.decide (k n : ℕ) : Decidable (Full k n) := by
  dsimp [Full]
  infer_instance

abbrev Powerful : ℕ → Prop := (2).Full

end Nat

namespace E943

/-- The positive ordered solutions of `u * P + v * Q = n`. The two weights
are positive in the theorems using this set. -/
def pairs (n u v : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.Icc 1 n) ×ˢ (Finset.Icc 1 n)).filter fun p =>
    Nat.Powerful p.1 ∧ Nat.Powerful p.2 ∧ u * p.1 + v * p.2 = n

/-- The ordered representations of `n` as a sum of two positive powerful numbers. -/
def orderedPairs (n : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.HasAntidiagonal.antidiagonal n).filter fun p =>
    0 < p.1 ∧ 0 < p.2 ∧ Nat.Powerful p.1 ∧ Nat.Powerful p.2

theorem orderedPairs_eq_pairs (n : ℕ) : orderedPairs n = pairs n 1 1 := by
  ext p
  rcases p with ⟨a, b⟩
  unfold orderedPairs pairs
  constructor
  · intro h
    obtain ⟨hab, ha, hb, hPa, hPb⟩ := Finset.mem_filter.mp h
    have hsum : a + b = n := Finset.HasAntidiagonal.mem_antidiagonal.mp hab
    refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨?_, ?_⟩,
      hPa, hPb, by simpa only [one_mul] using hsum⟩
    · exact Finset.mem_Icc.mpr ⟨ha, by omega⟩
    · exact Finset.mem_Icc.mpr ⟨hb, by omega⟩
  · intro h
    obtain ⟨hm, hPa, hPb, hn⟩ := Finset.mem_filter.mp h
    obtain ⟨ha, hb⟩ := Finset.mem_product.mp hm
    have hsum : a + b = n := by simpa only [one_mul] using hn
    exact Finset.mem_filter.mpr ⟨Finset.HasAntidiagonal.mem_antidiagonal.mpr hsum,
      (Finset.mem_Icc.mp ha).1, (Finset.mem_Icc.mp hb).1, hPa, hPb⟩

end E943
