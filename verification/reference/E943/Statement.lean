import Mathlib

/-
Copyright 2025 The Formal Conjectures Authors.
Released under the Apache License, Version 2.0.
The `Full`, `Powerful` and decidability declarations use the specification
from FormalConjecturesForMathlib/Data/Nat/Full.lean.
-/
namespace Nat

def Full (k n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p ^ k ∣ n

instance Full.decide (k n : ℕ) : Decidable (Full k n) := by
  unfold Full
  infer_instance

abbrev Powerful : ℕ → Prop := (2).Full

end Nat

namespace E943

/-- Count ordered points in the positive integer square with the given weighted sum. -/
def pairs (n u v : ℕ) : Finset (ℕ × ℕ) :=
  Finset.filter (fun p => Nat.Powerful p.1 ∧ Nat.Powerful p.2 ∧ u * p.1 + v * p.2 = n)
    (Finset.Icc 1 n ×ˢ Finset.Icc 1 n)

/-- Count the positive powerful points on the ordered antidiagonal. -/
def orderedPairs (n : ℕ) : Finset (ℕ × ℕ) :=
  Finset.filter (fun p => 0 < p.1 ∧ 0 < p.2 ∧ Nat.Powerful p.1 ∧ Nat.Powerful p.2)
    (Finset.HasAntidiagonal.antidiagonal n)

theorem orderedPairs_eq_pairs (n : ℕ) : orderedPairs n = pairs n 1 1 := by
  ext p
  rcases p with ⟨a, b⟩
  simp only [orderedPairs, pairs, Finset.mem_filter, Finset.HasAntidiagonal.mem_antidiagonal,
    Finset.mem_product, Finset.mem_Icc, one_mul]
  constructor
  · rintro ⟨hs, ha, hb, hPa, hPb⟩
    exact ⟨⟨⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩, hPa, hPb, hs⟩
  · rintro ⟨⟨⟨ha, _⟩, ⟨hb, _⟩⟩, hPa, hPb, hs⟩
    exact ⟨hs, by omega, by omega, hPa, hPb⟩

end E943
