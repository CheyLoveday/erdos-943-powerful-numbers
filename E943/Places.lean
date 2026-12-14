module

public import Mathlib
public import E943.SharpInput

@[expose] public section

/-! Rational primes are charged at most once, even if several coordinates meet them. -/
noncomputable section
namespace E943
open NumberField IsDedekindDomain Rat.HeightOneSpectrum Finset
open scoped Classical

private abbrev PlaceQ := HeightOneSpectrum (𝓞 ℚ)

private theorem generator_injective : Function.Injective (natGenerator (R := 𝓞 ℚ)) := by
  intro v w h
  apply (primesEquiv (R := 𝓞 ℚ)).injective
  exact Subtype.ext h

private theorem norm_generator (v : PlaceQ) :
    Ideal.absNorm v.asIdeal = natGenerator v := by
  let e := Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)
  have he : Ideal.span {(natGenerator v : ℤ)} = v.asIdeal.map e := span_natGenerator v
  have hs : Ideal.span {(natGenerator v : 𝓞 ℚ)} = v.asIdeal := by
    have hh := congrArg (Ideal.map e.symm) he
    rw [Ideal.map_span, Set.image_singleton, map_natCast, Ideal.map_symm,
        Ideal.comap_map_of_bijective _ e.bijective] at hh
    exact hh
  calc
    Ideal.absNorm v.asIdeal = Ideal.absNorm (Ideal.span {(natGenerator v : 𝓞 ℚ)}) :=
      congrArg Ideal.absNorm hs.symm
    _ = natGenerator v := by
      rw [Ideal.absNorm_span_natCast, NumberField.RingOfIntegers.rank,
        Module.finrank_self, pow_one]

private theorem unit_away (v : PlaceQ) (z : ℤ) (h : ¬ natGenerator v ∣ z.natAbs) :
    v.valuation ℚ (z : ℚ) = 1 := by
  have hz : (z : 𝓞 ℚ) ∉ v.asIdeal := by
    intro hz
    apply h
    let e := Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)
    have hm : e (z : 𝓞 ℚ) ∈ v.asIdeal.map e := Ideal.apply_mem_of_equiv_iff.mpr hz
    rw [map_intCast] at hm
    change z ∈ v.asIdeal.map (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) at hm
    rw [← span_natGenerator, Ideal.mem_span_singleton] at hm
    exact Int.natCast_dvd_natCast.mp (Int.dvd_natAbs.mpr hm)
  simpa only [map_intCast] using
    (v.valuation_eq_one_iff_notMem (K := ℚ) (r := (z : 𝓞 ℚ))).mpr hz

theorem radical_le_log {ι : Type} (z : ι → ℤ) {R : ℕ} (hR : 0 < R)
    (cover : ∀ p : ℕ, p.Prime → ∀ i, p ∣ (z i).natAbs → p ∣ R) :
    rationalRadical (fun i => (z i : ℚ)) ≤ Real.log R := by
  let g : PlaceQ → ℕ := natGenerator
  let S := R.primeFactors.preimage g generator_injective.injOn
  let w : PlaceQ → ℝ := fun v =>
    if ∀ i j, v.valuation ℚ (z i : ℚ) = v.valuation ℚ (z j : ℚ)
    then 0 else Real.log (Ideal.absNorm v.asIdeal)
  have supp : Function.support w ⊆ (S : Set PlaceQ) := by
    intro v hv
    change w v ≠ 0 at hv
    change v ∈ S
    by_contra hn
    have hu (i : ι) : v.valuation ℚ (z i : ℚ) = 1 := by
      apply unit_away
      intro hd
      exact hn (mem_preimage.mpr (Nat.mem_primeFactors.mpr
        ⟨prime_natGenerator v, cover _ (prime_natGenerator v) i hd, hR.ne'⟩))
    exact hv (if_pos fun i j => (hu i).trans (hu j).symm)
  have hsub : S.image g ⊆ R.primeFactors := by
    intro p hp
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hp
    exact mem_preimage.mp hv
  change (∑ᶠ v, w v) ≤ _
  rw [finsum_eq_sum_of_support_subset w supp]
  calc
    ∑ v ∈ S, w v ≤ ∑ v ∈ S, Real.log (g v) := by
      refine sum_le_sum fun v _ => ?_
      dsimp [w, g]
      rw [norm_generator]
      split
      · exact Real.log_nonneg (by exact_mod_cast (prime_natGenerator v).one_lt.le)
      · exact le_rfl
    _ = ∑ p ∈ S.image g, Real.log (p : ℝ) :=
      (sum_image (f := fun p : ℕ => Real.log (p : ℝ)) generator_injective.injOn).symm
    _ ≤ ∑ p ∈ R.primeFactors, Real.log (p : ℝ) := by
      refine sum_le_sum_of_subset_of_nonneg hsub fun p hp _ => Real.log_nonneg ?_
      exact_mod_cast (Nat.prime_of_mem_primeFactors hp).one_lt.le
    _ = Real.log ((∏ p ∈ R.primeFactors, p : ℕ) : ℝ) := by
      rw [Nat.cast_prod, Real.log_prod]
      exact fun p hp => Nat.cast_ne_zero.mpr (Nat.prime_of_mem_primeFactors hp).ne_zero
    _ ≤ Real.log R := by
      have hp : 0 < ∏ p ∈ R.primeFactors, p :=
        prod_pos fun _ h => (Nat.prime_of_mem_primeFactors h).pos
      exact Real.log_le_log (by exact_mod_cast hp)
        (by exact_mod_cast Nat.le_of_dvd hR (Nat.prod_primeFactors_dvd R))

/-- The projective logarithmic height dominates any chosen primitive coordinate. -/
theorem coordinate_le_height {ι : Type} [Fintype ι] [Nonempty ι]
    (z : ι → ℤ) (i j : ι) (hi : 0 < (z i).natAbs)
    (hcop : (z i).natAbs.Coprime (z j).natAbs) :
    Real.log ((z i).natAbs : ℝ) ≤ Height.logHeight (fun k => (z k : ℚ)) := by
  have hg : univ.gcd z = 1 := by
    have hd (k : ι) : (univ.gcd z).natAbs ∣ (z k).natAbs :=
      Int.natAbs_dvd_natAbs.mpr (Finset.gcd_dvd (mem_univ k))
    have hdiv := Nat.dvd_gcd (hd i) (hd j)
    rw [hcop.gcd_eq_one] at hdiv
    have hunit : IsUnit (univ.gcd z) :=
      Int.isUnit_iff_natAbs_eq.mpr (Nat.eq_one_of_dvd_one hdiv)
    exact (Finset.normalize_gcd (s := Finset.univ) (f := z)).symm.trans (normalize_eq_one.mpr hunit)
  change _ ≤ Height.logHeight (((↑) : ℤ → ℚ) ∘ z)
  rw [Rat.logHeight_eq_max_abs_of_gcd_eq_one hg]
  apply Real.log_le_log (by exact_mod_cast hi)
  have hh : ((z i).natAbs : ℤ) ≤ ⨆ k, |z k| := by
    rw [Int.natCast_natAbs]
    exact le_ciSup (Set.finite_range (fun k => |z k|)).bddAbove i
  simpa only [Int.cast_natCast] using (Int.cast_le (R := ℝ)).mpr hh

end E943
