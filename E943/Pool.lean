module

public import E943.Arithmetic
public import E943.Telescope

@[expose] public section

/-! A bound independent of S, D and the two weights. The only invocation of
sharp higher abc is in large_pool. -/
noncomputable section
namespace E943
open Finset Filter

private theorem cover_chain {m S D : ℕ} (hds : D ∣ S) {a : Fin m → ℕ}
    (ha : ∀ i, Good S D (a i)) :
    ∀ p : ℕ, p.Prime → ∀ i, p ∣ (chain D a i).natAbs →
      p ∣ S * ∏ j, cost S D (a j) := by
  apply chain_support
  intro p hp h
  by_cases hs : p ∣ S
  · exact dvd_mul_of_dvd_left hs _
  rcases h with hd | ⟨i,hi⟩
  · exact (hs (hd.trans hds)).elim
  have hc : p ∣ cost S D (a i) := by
    rcases hi with h1 | h2
    · exact dvd_mul_of_dvd_left (outside_dvd (ha i).pos hp h1 hs) _
    · exact dvd_mul_of_dvd_right (outside_dvd (Nat.sub_pos_of_lt (ha i).lt) hp h2 hs) _
  exact dvd_mul_of_dvd_right (hc.trans (dvd_prod_of_mem
    (fun j => cost S D (a j)) (mem_univ i))) _

private theorem log_budget {m S D n : ℕ} (hn : 0 < n) (hs : 0 < S)
    (hs' : S ≤ n^3) (a : Fin m → ℕ) {δ : ℝ}
    (ha : ∀ i, Real.log (cost S D (a i)) ≤ Real.log D - δ/2 * Real.log n) :
    Real.log ((S * ∏ j, cost S D (a j) : ℕ) : ℝ) ≤
      3 * Real.log n + (m : ℝ) * (Real.log D - δ/2 * Real.log n) := by
  have hp (i : Fin m) (_ : i ∈ univ) : (cost S D (a i) : ℝ) ≠ 0 :=
    (Nat.cast_pos.mpr (cost_pos _ _ _) : (0 : ℝ) < _).ne'
  have hprod := Finset.prod_ne_zero_iff.mpr hp
  rw [Nat.cast_mul, Nat.cast_prod, Real.log_mul (by positivity) hprod, Real.log_prod hp]
  apply add_le_add
  · have hh := Real.log_le_log (show (0 : ℝ) < S by positivity)
      (show (S : ℝ) ≤ (n : ℝ)^3 by exact_mod_cast hs')
    rw [Real.log_pow] at hh
    norm_num at hh
    exact hh
  · have hh := Finset.sum_le_sum (s := Finset.univ) (fun i _ => ha i)
    simpa only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] using hh

/-- All but a bounded number of primitive numerators have small coefficient product. -/
theorem large_pool (input : RationalSharp) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L : ℕ, ∀ᶠ n : ℕ in atTop, ∀ (D S : ℕ), 0 < D → D ∣ n → n ∣ S →
      0 < S → S ≤ n^3 → ∀ T : Finset ℕ,
      (∀ a ∈ T, Good S D a ∧ ⌊(n : ℝ)^δ⌋₊ < coeff S D a) → T.card ≤ L := by
  obtain ⟨m, hm⟩ := exists_nat_gt (12 / δ)
  have hmδ : 12 < (m : ℝ) * δ := (div_lt_iff₀ hδ).mp hm
  have hm0 : 0 < m := by exact_mod_cast (lt_trans (by positivity) hm : (0 : ℝ) < m)
  let η := δ / 8
  have hη : 0 < η := by unfold η; positivity
  obtain ⟨F, C, hF, hom, sharp⟩ := input (m+1) (by omega) η hη
  let b := (1+η) * ((m : ℝ)*δ/2 - 3) - η*m
  have hb : 0 < b := by
    have hbase : 0 < (m : ℝ)*δ/2 - 3 - η*m := by
      unfold η
      nlinarith only [hmδ]
    have hplus : 0 ≤ η*((m : ℝ)*δ/2 - 3) := by
      exact mul_nonneg hη.le (by linarith only [hmδ])
    have he : b = ((m : ℝ)*δ/2 - 3 - η*m) + η*((m : ℝ)*δ/2 - 3) := by
      unfold b
      ring
    rw [he]
    exact add_pos_of_pos_of_nonneg hbase hplus
  have hlog : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  refine ⟨(pull F).totalDegree, ?_⟩
  filter_upwards [hlog.eventually (eventually_gt_atTop (C/b)), eventually_gt_atTop 0]
    with n hnC hn
  intro D S hd hdn hns hs hs' T ht
  by_contra! hsize
  obtain ⟨a, ha, he⟩ := escape hF hom T hd hsize
  have hg (i : Fin m) := (ht (a i) (ha i)).1
  have hlt (i : Fin m) := (hg i).lt
  have hne := chain_nonzero hd (a := a) (fun i => ⟨(hg i).pos, hlt i⟩)
  have hf := sharp (fun i => (chain D a i : ℚ))
    (by rw [← Int.cast_sum, chain_sum hlt, Int.cast_zero])
    (fun i => by exact_mod_cast hne i)
    (by
      change MvPolynomial.eval (fun i : Fin (m+1) => (chain D a i.castSucc : ℚ)) F ≠ 0
      rw [chain_coordinates hd hlt, eval_scaled hom]
      exact mul_ne_zero (by positivity) he)
  have hR : 0 < S * ∏ i, cost S D (a i) :=
    Nat.mul_pos hs (prod_pos fun _ _ => cost_pos _ _ _)
  have hrad := radical_le_log (chain D a) hR (cover_chain (hdn.trans hns) hg)
  have hbudget := log_budget (D := D) (δ := δ) hn hs hs' a
    (fun i => (hg i).saving hn (ht (a i) (ha i)).2)
  have hh := (chain_height hd (a := a) (fun i => (hg i).cop)).trans
    (hf.trans (add_le_add (mul_le_mul_of_nonneg_left (hrad.trans hbudget)
      (show 0 ≤ 1 + η by positivity)) (le_refl C)))
  have hdlog := Real.log_le_log (show (0 : ℝ) < D by positivity)
    (show (D : ℝ) ≤ n by exact_mod_cast Nat.le_of_dvd hn hdn)
  have hlarge : C < Real.log n * b := (div_lt_iff₀ hb).mp hnC
  apply hlarge.not_ge
  have hnondif : η*(m : ℝ)*(Real.log D-Real.log n) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) (sub_nonpos.mpr hdlog)
  have hdiff :
      (m : ℝ)*Real.log D -
          (1+η)*(3*Real.log n + (m : ℝ)*(Real.log D-δ/2*Real.log n)) ≤ C := by
    apply sub_le_iff_le_add.mpr
    simpa only [add_comm C] using hh
  calc
    Real.log n * b =
        (m : ℝ)*Real.log D -
          (1+η)*(3*Real.log n + (m : ℝ)*(Real.log D-δ/2*Real.log n)) +
            η*(m : ℝ)*(Real.log D-Real.log n) := by
      unfold b
      ring
    _ ≤ C + 0 := add_le_add hdiff hnondif
    _ = C := add_zero C

end E943
