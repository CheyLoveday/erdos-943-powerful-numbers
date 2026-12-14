import E943.SharpDependency

open OAI.NumberTheory.Vojta.Unbounded

namespace E943Witness

/- The sharp higher abc interface from the pinned OpenAI statement.
These declarations supply types for odProof's scratch readback. -/
axiom sharp_higher_abc :
  ∀ (n : ℕ), 2 ≤ n → ∀ (ε : ℝ), 0 < ε → ∀ (b : ℕ), 1 ≤ b →
    ∃ P : MvPolynomial (Fin n) ℚ,
      P ≠ 0 ∧ P.IsHomogeneous P.totalDegree ∧ (n = 2 → P = 1) ∧
      ∀ u : ℝ, 0 < u →
        ∃ C : ℝ, ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E]
          (a : Fin (n+1) → E),
          ∑ i, a i = 0 →
          (∀ i, a i ≠ 0) →
          MvPolynomial.aeval (a ∘ Fin.castSucc) P ≠ 0 →
          Module.finrank F (ratioField F a) ≤ b →
            tupleHeight a ≤ (1 + ε) * (radical a + charge F E) + C * cost u F

axiom fromOpenAI : E943.RationalSharp

end E943Witness

example : E943.RationalSharp =
    (∀ (k : ℕ), 2 ≤ k → ∀ η : ℝ, 0 < η →
      ∃ (F : MvPolynomial (Fin k) ℚ) (C : ℝ), F ≠ 0 ∧ F.IsHomogeneous F.totalDegree ∧
        ∀ a : Fin (k+1) → ℚ, (∑ i, a i) = 0 → (∀ i, a i ≠ 0) →
          MvPolynomial.aeval (a ∘ Fin.castSucc) F ≠ 0 →
            Height.logHeight a ≤ (1 + η) * E943.rationalRadical a + C) := rfl
