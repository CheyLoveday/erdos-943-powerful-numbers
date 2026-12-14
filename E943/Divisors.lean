module

public import Mathlib

@[expose] public section

/-! The elementary divisor bound, with all constants uniform in n. -/
noncomputable section
namespace E943
open Filter Finset
open scoped Topology

private theorem linear_vs_pow {r : ℝ} (hr : 1 < r) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ e : ℕ, (e : ℝ) + 1 ≤ K * r^e := by
  have ht : Tendsto (fun e : ℕ => (e : ℝ) / r^e) atTop (𝓝 0) := by
    simpa only [pow_one] using tendsto_pow_const_div_const_pow_of_one_lt 1 hr
  obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  refine ⟨(N : ℝ)+2, by linarith [(Nat.cast_nonneg (α := ℝ) N)], ?_⟩
  intro e
  have hr' : 1 ≤ r^e := one_le_pow₀ hr.le
  have hK : 2 ≤ (N : ℝ)+2 := by linarith [(Nat.cast_nonneg (α := ℝ) N)]
  by_cases h : N ≤ e
  · have hlt : (e : ℝ) < 1 * r^e := (div_lt_iff₀ (by linarith : 0 < r^e)).mp (hN e h)
    linarith only [hr', hlt, mul_le_mul_of_nonneg_right hK (show 0 ≤ r^e by linarith)]
  · have hl : (e : ℝ) < N := by exact_mod_cast lt_of_not_ge h
    linarith only [hl, mul_le_mul_of_nonneg_left hr' (show 0 ≤ (N : ℝ)+2 by positivity)]

private theorem two_pow (e : ℕ) : (e : ℝ) + 1 ≤ 2^e := by
  induction e with
  | zero => norm_num
  | succ e ih =>
    rw [Nat.cast_succ, pow_succ]
    linarith [(Nat.cast_nonneg (α := ℝ) e)]

private theorem distribute (T : Finset ℕ) (f : ℕ → ℕ) (δ : ℝ) :
    (∏ p ∈ T, ((p : ℝ)^f p)^δ) = (∏ p ∈ T, (p : ℝ)^f p)^δ := by
  induction T using Finset.induction_on with
  | empty => simp
  | @insert p T h ih =>
    rw [prod_insert h, prod_insert h, ih, Real.mul_rpow (by positivity)
      (Finset.prod_nonneg fun _ _ => by positivity)]

theorem divisor_bound {δ : ℝ} (hδ : 0 < δ) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ n : ℕ, 0 < n → (n.divisors.card : ℝ) ≤ K * (n : ℝ)^δ := by
  obtain ⟨K,hK,hlin⟩ := linear_vs_pow (Real.one_lt_rpow (by norm_num : (1 : ℝ) < 2) hδ)
  have ht : Tendsto (fun p : ℕ => (p : ℝ)^δ) atTop atTop :=
    (tendsto_rpow_atTop hδ).comp tendsto_natCast_atTop_atTop
  obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (eventually_ge_atTop 2))
  refine ⟨K^N, one_le_pow₀ hK, ?_⟩
  intro n hn
  have local_bound (p : ℕ) (hp : p ∈ n.primeFactors) (e : ℕ) :
      (e : ℝ)+1 ≤ (if p < N then K else 1) * ((p : ℝ)^e)^δ := by
    rw [← Real.rpow_natCast_mul (by positivity), mul_comm (e : ℝ),
      Real.rpow_mul_natCast (by positivity)]
    split_ifs with h
    · have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le
      exact (hlin e).trans (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by positivity) (Real.rpow_le_rpow (by norm_num) hp2 hδ.le) e)
        (zero_le_one.trans hK))
    · rw [one_mul]
      exact (two_pow e).trans (pow_le_pow_left₀ (by norm_num) (hN p (le_of_not_gt h)) e)
  have hsmall : (∏ p ∈ n.primeFactors, if p < N then K else 1) ≤ K^N := by
    rw [← Finset.prod_filter (fun p : ℕ => p < N) (fun _ => K), Finset.prod_const]
    apply pow_le_pow_right₀ hK
    refine le_trans (card_le_card (t := range N) ?_) (card_range N).le
    exact fun p hp => mem_range.mpr (mem_filter.mp hp).2
  have hfac : (∏ p ∈ n.primeFactors, (p : ℝ)^n.factorization p) = (n : ℝ) := by
    exact_mod_cast (Nat.prod_primeFactors_pow_factorization hn.ne').symm
  rw [Nat.card_divisors hn.ne', Nat.cast_prod]
  calc
    _ ≤ ∏ p ∈ n.primeFactors, ((if p < N then K else 1) *
          ((p : ℝ)^n.factorization p)^δ) := by
      refine Finset.prod_le_prod₀ (fun p _ => Nat.cast_nonneg _) ?_
      intro p hp
      simpa only [Nat.cast_add, Nat.cast_one] using local_bound p hp (n.factorization p)
    _ ≤ _ := by
      rw [prod_mul_distrib, distribute, hfac]
      exact mul_le_mul_of_nonneg_right hsmall (by positivity)

end E943
