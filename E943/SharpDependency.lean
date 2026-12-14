module

public import E943.SharpInput
public import OAI.NumberTheory.Vojta.Unbounded.SharpHigherAbc

@[expose] public section

/-!
Specialise OpenAI's sharp higher abc theorem at the rational numbers.
Both fixed field terms can be included in the additive constant.
-/

namespace E943

open OAI.NumberTheory.Vojta.Unbounded

theorem fromOpenAI : RationalSharp := by
  intro k hk η hη
  obtain ⟨P, hp, hom, _, h⟩ := sharp_higher_abc k hk η hη 1 le_rfl
  obtain ⟨C, hC⟩ := h 1 one_pos
  refine ⟨P, (1 + η) * charge ℚ ℚ + C * cost 1 ℚ, hp, hom, ?_⟩
  intro a hsum hne hev
  have hr : Module.finrank ℚ (ratioField ℚ a) ≤ 1 := by
    simpa only [IntermediateField.finrank_top', Module.finrank_self] using
      IntermediateField.finrank_le_of_le_right
        (show ratioField ℚ a ≤ (⊤ : IntermediateField ℚ ℚ) from le_top)
  have ht : tupleHeight a = Height.logHeight a := by
    simp only [tupleHeight, Module.finrank_self, Nat.cast_one, div_one]
  have hrad : radical a = rationalRadical a := by
    simp only [radical, rationalRadical, Module.finrank_self, Nat.cast_one, div_one]
    exact finsum_congr fun _ => by split_ifs <;> rfl
  have hh := hC ℚ ℚ a hsum hne hev hr
  rw [ht, hrad, mul_add, add_assoc] at hh
  exact hh

end E943
