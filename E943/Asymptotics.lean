module

public import E943.Counting
public import E943.Divisors

@[expose] public section

noncomputable section
namespace E943
open Filter
open scoped Asymptotics
open scoped Classical Topology

private theorem absorb {K L t d M : ℝ} (hk : 1 ≤ K) (hl : 0 ≤ L)
    (ht : 1 ≤ t) (hd0 : 0 ≤ d) (hd : d ≤ K*t) (hm0 : 0 ≤ M) (hm : M ≤ t)
    (hc : K*(L+2*K)+2 ≤ t) :
    d * (L + M^2 * (d*2)) + 2 ≤ t^5 := by
  have ht0 : 0 ≤ t := zero_le_one.trans ht
  have hk0 := zero_le_one.trans hk
  have h3 : 1 ≤ t^3 := one_le_pow₀ ht
  have h4 : 1 ≤ t^4 := one_le_pow₀ ht
  calc
    _ ≤ K*t * (L*t^3 + t^2 * (K*t*2)) + 2*t^4 := by
      have hL : L ≤ L*t^3 := le_mul_of_one_le_right hl h3
      have h2 : (2 : ℝ) ≤ 2*t^4 := le_mul_of_one_le_right (by norm_num) h4
      exact add_le_add (mul_le_mul hd
        (add_le_add hL (mul_le_mul (pow_le_pow_left₀ hm0 hm 2)
          (mul_le_mul_of_nonneg_right hd (by norm_num)) (by positivity) (sq_nonneg _)))
        (by positivity) (by positivity)) h2
    _ = (K*(L+2*K)+2)*t^4 := by ring
    _ ≤ t*t^4 := mul_le_mul_of_nonneg_right hc (by positivity)
    _ = t^5 := by ring

/-- The same threshold works for every pair of positive weights. -/
theorem weighted_with_endpoints (input : RationalSharp) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ u v : ℕ, 0 < u → 0 < v →
      ((pairs n u v).card : ℝ) + 2 ≤ (n : ℝ)^ε := by
  let δ := ε/5
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨L,hL⟩ := pair_count input hδ
  obtain ⟨K,hK,htau⟩ := divisor_bound hδ
  have ht : Tendsto (fun n : ℕ => (n : ℝ)^δ) atTop atTop :=
    (tendsto_rpow_atTop hδ).comp tendsto_natCast_atTop_atTop
  filter_upwards [hL, eventually_gt_atTop 0,
    ht.eventually (eventually_ge_atTop (K*((L : ℝ)+2*K)+2))] with n hl hn hc
  intro u v hu hv
  have hnt : 1 ≤ (n : ℝ)^δ :=
    Real.one_le_rpow (by exact_mod_cast (show 1 ≤ n from hn)) hδ.le
  have ha := absorb hK (Nat.cast_nonneg L) hnt (Nat.cast_nonneg _) (htau n hn)
    (Nat.cast_nonneg _) (Nat.floor_le (show 0 ≤ (n : ℝ)^δ by positivity)) hc
  have hh := (Nat.cast_le (α := ℝ)).mpr (hl u v hu hv)
  push_cast at hh
  refine (add_le_add hh (le_refl (2 : ℝ))).trans (ha.trans_eq ?_)
  rw [← Real.rpow_mul_natCast (by positivity)]
  rw [show δ * (↑(5 : ℕ) : ℝ) = ε by unfold δ; norm_num <;> ring]

/-- Construct the explicit exponent using log(max 1 r), so it is defined even
when r vanishes. No assertion about log n at n = 0 or n = 1 is needed. -/
theorem exponent (r : ℕ → ℝ)
    (hr : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, r n ≤ (n : ℝ)^ε) :
    ∃ o : ℕ → ℝ, o =o[atTop] (1 : ℕ → ℝ) ∧ ∀ᶠ n : ℕ in atTop, r n ≤ (n : ℝ)^(o n) := by
  let f := fun n => max 1 (r n)
  have hf (n : ℕ) : 1 ≤ f n := le_max_left _ _
  let o := fun n : ℕ => Real.log (f n) / Real.log n
  refine ⟨o, (Asymptotics.isLittleO_one_iff ℝ).mpr ?_, ?_⟩
  · apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [hr (ε/2) (by positivity), eventually_gt_atTop 1] with n hn hn1
    have h1 : (1 : ℝ) < n := by exact_mod_cast hn1
    have hln := Real.log_pos h1
    have h0 := Real.log_nonneg (hf n)
    have hle : f n ≤ (n : ℝ)^(ε/2) :=
      max_le (Real.one_le_rpow h1.le (by positivity)) hn
    have hl := Real.log_le_log (zero_lt_one.trans_le (hf n)) hle
    rw [Real.log_rpow (zero_lt_one.trans h1)] at hl
    have hl' : o n ≤ ε/2 := (div_le_iff₀ hln).mpr hl
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (show 0 ≤ o n from div_nonneg h0 hln.le)]
    linarith
  · filter_upwards [eventually_gt_atTop 1] with n hn
    have h1 : (1 : ℝ) < n := by exact_mod_cast hn
    have hln := Real.log_pos h1
    change r n ≤ (n : ℝ)^(Real.log (f n) / Real.log n)
    rw [Real.rpow_def_of_pos (zero_lt_one.trans h1), mul_div_cancel₀ _ hln.ne',
      Real.exp_log (zero_lt_one.trans_le (hf n))]
    exact le_max_right _ _

end E943
