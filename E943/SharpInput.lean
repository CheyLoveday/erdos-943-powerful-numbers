module

public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.RingTheory.MvPolynomial.Homogeneous

@[expose] public section

/-!
The form of sharp higher abc used over the rational numbers.
-/

namespace E943

open NumberField IsDedekindDomain

open Classical in
noncomputable def rationalRadical {ι : Type} (a : ι → ℚ) : ℝ :=
  ∑ᶠ v : HeightOneSpectrum (𝓞 ℚ),
    if ∀ i j, v.valuation ℚ (a i) = v.valuation ℚ (a j)
    then 0 else Real.log (Ideal.absNorm v.asIdeal)

/-- The exceptional equation and the constant depend only on the tuple length and the loss. -/
def RationalSharp : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ η : ℝ, 0 < η →
    ∃ (F : MvPolynomial (Fin k) ℚ) (C : ℝ), F ≠ 0 ∧ F.IsHomogeneous F.totalDegree ∧
      ∀ a : Fin (k+1) → ℚ, (∑ i, a i) = 0 → (∀ i, a i ≠ 0) →
        MvPolynomial.aeval (a ∘ Fin.castSucc) F ≠ 0 →
          Height.logHeight a ≤ (1 + η) * rationalRadical a + C

end E943
