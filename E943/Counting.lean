module

public import E943.Pool

@[expose] public section

/-! Primitive numerators, then the fibres of the common divisor. -/
noncomputable section
namespace E943
open Finset Filter
open scoped Classical

private theorem small_count {S D M : ℕ} (hd : 0 < D) (T : Finset ℕ)
    (ht : ∀ a ∈ T, Good S D a ∧ coeff S D a ≤ M) :
    T.card ≤ M^2 * (D.divisors.card * 2) := by
  let f := fun a => (rest S a, rest S (D-a))
  have h : T.card ≤ ((Icc 1 M) ×ˢ (Icc 1 M)).card * (D.divisors.card * 2) := by
    apply fiber_bound f
    · intro a ha
      obtain ⟨hg, hm⟩ := ht a ha
      have hp := hg.coeff_pos
      unfold coeff at hp hm
      exact mem_product.mpr ⟨mem_Icc.mpr ⟨Nat.pos_of_mul_pos_right hp,
        (Nat.le_of_dvd hp (dvd_mul_right _ _)).trans hm⟩,
        mem_Icc.mpr ⟨Nat.pos_of_mul_pos_left hp,
        (Nat.le_of_dvd hp (dvd_mul_left _ _)).trans hm⟩⟩
    · rintro ⟨c,d⟩ _
      refine quadratic_count _ (outside S) (fun a => outside S (D-a)) (c := c) (d := d) hd ?_
      intro a ha
      obtain ⟨hat, he⟩ := mem_filter.mp ha
      change (rest S a, rest S (D-a)) = (c,d) at he
      obtain ⟨rfl,rfl⟩ := Prod.mk.inj he
      have hg := (ht a hat).1
      exact ⟨hg.pos,hg.lt,hg.cop,hg.left,hg.right⟩
  simpa [Nat.card_Icc, sq] using h

private theorem primitive_count (input : RationalSharp) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L : ℕ, ∀ᶠ n : ℕ in atTop, ∀ (D S : ℕ), 0 < D → D ∣ n → n ∣ S →
      0 < S → S ≤ n^3 → ∀ T : Finset ℕ, (∀ a ∈ T, Good S D a) →
      T.card ≤ L + ⌊(n : ℝ)^δ⌋₊ ^ 2 * (n.divisors.card * 2) := by
  obtain ⟨L,hL⟩ := large_pool input hδ
  refine ⟨L, ?_⟩
  filter_upwards [hL, eventually_gt_atTop 0] with n hl hn
  intro D S hd hdn hns hs hs' T ht
  let M := ⌊(n : ℝ)^δ⌋₊
  let big := fun a => M < coeff S D a
  have hb := hl D S hd hdn hns hs hs' (T.filter big) (fun a ha =>
    ⟨ht a (mem_filter.mp ha).1, (mem_filter.mp ha).2⟩)
  have hc := small_count (S := S) (M := M) hd (T.filter fun a => ¬ big a)
    (fun a ha => ⟨ht a (mem_filter.mp ha).1, le_of_not_gt (mem_filter.mp ha).2⟩)
  have hdv := card_le_card (Nat.divisors_subset_of_dvd hn.ne' hdn)
  rw [← card_filter_add_card_filter_not (s := T) big]
  exact Nat.add_le_add hb (hc.trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hdv)))

def common (u v : ℕ) (p : ℕ × ℕ) : ℕ := (u*p.1).gcd (v*p.2)

private theorem data_of_pair {n u v : ℕ} {p : ℕ × ℕ} (hp : p ∈ pairs n u v) :
    0 < p.1 ∧ 0 < p.2 ∧ Nat.Powerful p.1 ∧ Nat.Powerful p.2 ∧ u*p.1 + v*p.2 = n := by
  obtain ⟨hm,h⟩ := mem_filter.mp hp
  obtain ⟨h1,h2⟩ := mem_product.mp hm
  exact ⟨(mem_Icc.mp h1).1, (mem_Icc.mp h2).1, h⟩

private theorem common_dvd {n u v : ℕ} {p : ℕ × ℕ} (hp : p ∈ pairs n u v) :
    common u v p ∣ n := by
  rw [← (data_of_pair hp).2.2.2.2]
  exact dvd_add (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)

private theorem reduce_pair {n u v g : ℕ} (hu : 0 < u) (hv : 0 < v)
    {p : ℕ × ℕ} (hp : p ∈ pairs n u v) (he : common u v p = g) :
    g * (u*p.1/g) = u*p.1 ∧ Good (n*u*v) (n/g) (u*p.1/g) := by
  obtain ⟨hp0,hq0,hp',hq',hs⟩ := data_of_pair hp
  have hgn : g ∣ n := he ▸ common_dvd hp
  have hgl : g ∣ u*p.1 := by rw [← he]; exact Nat.gcd_dvd_left _ _
  have hgr : g ∣ v*p.2 := by rw [← he]; exact Nat.gcd_dvd_right _ _
  have hu' := Nat.mul_pos hu hp0
  have hv' := Nat.mul_pos hv hq0
  have hg : 0 < g := by rw [← he]; exact Nat.gcd_pos_of_pos_left _ hu'
  let a := u*p.1/g
  let b := v*p.2/g
  have ha : g*a = u*p.1 := Nat.mul_div_cancel' hgl
  have hb : g*b = v*p.2 := Nat.mul_div_cancel' hgr
  have ha0 : 0 < a := Nat.pos_of_mul_pos_left (show 0 < g*a by rwa [ha])
  have hb0 : 0 < b := Nat.pos_of_mul_pos_left (show 0 < g*b by rwa [hb])
  have hab : a+b = n/g := by
    apply Nat.eq_of_mul_eq_mul_left hg
    rw [mul_add, ha, hb, hs, Nat.mul_div_cancel' hgn]
  have hc : a.Coprime b := by
    unfold a b
    rw [← he]
    exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left _ hu')
  have hgs : g ∣ n*u*v := dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hgn _) _
  refine ⟨ha, ha0, show a < n/g by omega, ?_, ?_, ?_⟩
  · rw [← hab]
    exact Nat.coprime_self_add_right.mpr hc
  · exact peel hgs (dvd_mul_of_dvd_left (dvd_mul_left _ _) _) ha.symm hp0 hp'
  · have hsub : n/g-a = b := by omega
    change rest (n*u*v) (n/g-a) * outside (n*u*v) (n/g-a)^2 = n/g-a
    rw [hsub]
    exact peel hgs (dvd_mul_left _ _) hb.symm hq0 hq'

theorem pair_count (input : RationalSharp) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L : ℕ, ∀ᶠ n : ℕ in atTop, ∀ u v : ℕ, 0 < u → 0 < v →
      (pairs n u v).card ≤ n.divisors.card *
        (L + ⌊(n : ℝ)^δ⌋₊ ^ 2 * (n.divisors.card * 2)) := by
  obtain ⟨L,hL⟩ := primitive_count input hδ
  refine ⟨L, ?_⟩
  filter_upwards [hL, eventually_gt_atTop 0] with n hl hn
  intro u v hu hv
  rcases (pairs n u v).eq_empty_or_nonempty with h | ⟨p,hp⟩
  · simp [h]
  obtain ⟨hp0,hq0,_,_,hpq⟩ := data_of_pair hp
  have hun : u ≤ n := (Nat.le_of_dvd (Nat.mul_pos hu hp0)
    (dvd_mul_right _ _)).trans (by omega)
  have hvn : v ≤ n := (Nat.le_of_dvd (Nat.mul_pos hv hq0)
    (dvd_mul_right _ _)).trans (by omega)
  have hs : n*u*v ≤ n^3 := by
    calc
      n*u*v ≤ n*n*n := Nat.mul_le_mul (Nat.mul_le_mul_left _ hun) hvn
      _ = _ := by ring
  refine fiber_bound (common u v) (fun p hp => Nat.mem_divisors.mpr
    ⟨common_dvd hp, hn.ne'⟩) ?_
  intro g hgm
  have hgn := (Nat.mem_divisors.mp hgm).1
  have hg := Nat.pos_of_mem_divisors hgm
  have hd := Nat.div_pos (Nat.le_of_dvd hn hgn) hg
  let T := (pairs n u v).filter fun p => common u v p = g
  let f := fun p : ℕ × ℕ => u*p.1/g
  have hr (p : ℕ × ℕ) (h : p ∈ T) := reduce_pair hu hv (mem_filter.mp h).1 (mem_filter.mp h).2
  have hinj : Set.InjOn f T := by
    intro x hx y hy he
    have hxy : u*x.1 = u*y.1 := (hr x hx).1.symm.trans
      ((congrArg (fun z => g*z) he).trans (hr y hy).1)
    have hx' := (data_of_pair (mem_filter.mp hx).1).2.2.2.2
    have hy' := (data_of_pair (mem_filter.mp hy).1).2.2.2.2
    exact Prod.ext (Nat.eq_of_mul_eq_mul_left hu hxy)
      (Nat.eq_of_mul_eq_mul_left hv (by omega))
  rw [← card_image_of_injOn hinj]
  apply hl (n/g) (n*u*v) hd (Nat.div_dvd_of_dvd hgn)
    (dvd_mul_of_dvd_left (dvd_mul_right _ _) _) (by positivity) hs
  intro a ha
  obtain ⟨q,hq,rfl⟩ := mem_image.mp ha
  exact (hr q hq).2

end E943
