import Mathlib.NumberTheory.Height.NumberField
import Mathlib.RingTheory.MvPolynomial.Homogeneous

namespace E943

open NumberField IsDedekindDomain

open Classical in
/-- Sum the log norms of the finite places that distinguish two coordinates. -/
noncomputable def rationalRadical {ι : Type} (a : ι → ℚ) : ℝ :=
  ∑ᶠ v : HeightOneSpectrum (𝓞 ℚ),
    if ∀ i j, v.valuation ℚ (a i) = v.valuation ℚ (a j)
    then 0 else Real.log (Ideal.absNorm v.asIdeal)

/-- The rational height input, uniform outside one homogeneous equation. -/
def RationalSharp : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ η : ℝ, 0 < η →
    ∃ (F : MvPolynomial (Fin k) ℚ) (C : ℝ), F ≠ 0 ∧ F.IsHomogeneous F.totalDegree ∧
      ∀ a : Fin (k+1) → ℚ, (∑ i, a i) = 0 → (∀ i, a i ≠ 0) →
        MvPolynomial.aeval (a ∘ Fin.castSucc) F ≠ 0 →
          Height.logHeight a ≤ (1 + η) * rationalRadical a + C

end E943
