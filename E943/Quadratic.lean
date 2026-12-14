module

public import Mathlib

@[expose] public section

/-! A direct divisor encoding of unit square roots avoids a separate 2-adic case. -/
noncomputable section
namespace E943
open Finset
open scoped Classical

theorem fiber_bound {α β : Type} [DecidableEq β] {s : Finset α} {t : Finset β}
    (f : α → β) {b : ℕ} (hm : ∀ x ∈ s, f x ∈ t)
    (hb : ∀ y ∈ t, (s.filter fun x => f x = y).card ≤ b) :
    s.card ≤ t.card * b := by
  by_contra! h
  obtain ⟨y, hy, hlt⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to hm h
  exact hlt.not_ge (hb y hy)

section Roots
variable {D x y z : ℕ}

/-- A common gcd allows one of the factors in a difference of squares
    to be exchanged between two roots. -/
private theorem swap_factor (hd : 0 < D) (hx : x^2 ≡ z^2 [MOD D])
    (hdv : D.gcd (x+z) ∣ y+z) :
    (y+z)*x ≡ (y+z)*z [MOD D] := by
  have he : (x+z)*x ≡ (x+z)*z [MOD D] := by
    rw [show (x+z)*x = x^2 + z*x by ring, show (x+z)*z = z^2 + z*x by ring]
    exact hx.add_right _
  have h := (he.cancel_left_div_gcd hd).mul_left' (D.gcd (x+z))
  rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left D (x+z))] at h
  obtain ⟨k, hk⟩ := hdv
  rw [hk, mul_comm (D.gcd (x+z)) k, mul_assoc k _ x, mul_assoc k _ z]
  exact h.mul_left k

private theorem same_gcd (hd : 0 < D) (hz : z.Coprime D)
    (hx : x^2 ≡ z^2 [MOD D]) (hy : y^2 ≡ z^2 [MOD D])
    (hg : D.gcd (x+z) = D.gcd (y+z)) :
    2*x ≡ 2*y [MOD D] := by
  have hx' := swap_factor (y := y) hd hx (by rw [hg]; exact Nat.gcd_dvd_right _ _)
  have hy' := swap_factor (y := x) hd hy (by rw [← hg]; exact Nat.gcd_dvd_right _ _)
  rw [← ZMod.natCast_eq_natCast_iff] at hx' hy' ⊢
  push_cast at hx' hy' ⊢
  apply ((ZMod.isUnit_iff_coprime z D).mpr hz).mul_left_cancel
  linear_combination hx' - hy'

theorem root_count {T : Finset ℕ} (hd : 0 < D) (hz : z.Coprime D)
    (ht : ∀ x ∈ T, x < D ∧ x^2 ≡ z^2 [MOD D]) :
    T.card ≤ D.divisors.card * 2 := by
  let code := fun x : ℕ => (D.gcd (x+z), (2*x)/D)
  have h : T.card ≤ (D.divisors ×ˢ range 2).card := by
    apply card_le_card_of_injOn code
    · intro x hx
      apply mem_product.mpr
      refine ⟨Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_left _ _, hd.ne'⟩, mem_range.mpr ?_⟩
      change (2*x)/D < 2
      exact (Nat.div_lt_iff_lt_mul hd).mpr (Nat.mul_lt_mul_of_pos_left (ht x hx).1 (by decide))
    · intro x hx y hy he
      change (D.gcd (x+z), (2*x)/D) = (D.gcd (y+z), (2*y)/D) at he
      obtain ⟨hg, hq⟩ := Prod.mk.inj he
      have hm := same_gcd hd hz (ht x hx).2 (ht y hy).2 hg
      have heq : 2*x = 2*y := (Nat.modEq_iff_eq_of_div_eq hq).mp hm
      omega
  simpa only [card_product, card_range] using h

end Roots

def slope (D x y : ℕ) : ℕ := ((x : ZMod D) * (y : ZMod D)⁻¹).val

private theorem slope_mul {D y : ℕ} (hd : 0 < D) (x : ℕ) (hy : y.Coprime D) :
    (slope D x y : ZMod D) * y = x := by
  letI : NeZero D := ⟨hd.ne'⟩
  rw [slope, ZMod.natCast_zmod_val, mul_assoc,
    ZMod.inv_mul_of_unit _ ((ZMod.isUnit_iff_coprime y D).mpr hy), mul_one]

private theorem slope_props {D c d x y : ℕ} (hd : 0 < D)
    (h : c*x^2 + d*y^2 = D) (ha : (c*x^2).Coprime D) (hb : (d*y^2).Coprime D) :
    slope D x y < D ∧ (slope D x y).Coprime D ∧
    (c : ZMod D) * (slope D x y : ZMod D)^2 + (d : ZMod D) = 0 := by
  letI : NeZero D := ⟨hd.ne'⟩
  have hx : x.Coprime D := ha.of_dvd_left
    (dvd_mul_of_dvd_right (dvd_pow_self _ (by decide : 2 ≠ 0)) _)
  have hy : y.Coprime D := hb.of_dvd_left
    (dvd_mul_of_dvd_right (dvd_pow_self _ (by decide : 2 ≠ 0)) _)
  have he := slope_mul hd x hy
  refine ⟨ZMod.val_lt _, ?_, ?_⟩
  · apply (ZMod.isUnit_iff_coprime _ _).mp
    apply isUnit_of_mul_isUnit_left (y := (y : ZMod D))
    rw [he]
    exact (ZMod.isUnit_iff_coprime _ _).mpr hx
  · have hh := congrArg (fun n : ℕ => (n : ZMod D)) h
    change ((c*x^2 + d*y^2 : ℕ) : ZMod D) = (D : ZMod D) at hh
    rw [ZMod.natCast_self] at hh
    push_cast at hh
    apply (((ZMod.isUnit_iff_coprime y D).mpr hy).pow 2).mul_right_cancel
    rw [zero_mul, add_mul, mul_assoc, ← mul_pow, he]
    exact hh

private theorem cross_lt {c d x y D : ℕ} (ha : 0 < c*x^2) (hb : 0 < d*y^2)
    (h1 : c*x^2 < D) (h2 : d*y^2 < D) : x*y < D := by
  have hx : x^2 < D := (Nat.le_of_dvd ha (dvd_mul_left _ _)).trans_lt h1
  have hy : y^2 < D := (Nat.le_of_dvd hb (dvd_mul_left _ _)).trans_lt h2
  apply (sq_lt_sq₀ (Nat.zero_le _) (Nat.zero_le _)).mp
  rw [mul_pow, pow_two D]
  calc
    x^2 * y^2 ≤ D * y^2 := Nat.mul_le_mul_right _ hx.le
    _ < D * D := Nat.mul_lt_mul_of_pos_left hy (by omega)

/-- Each residue class of slopes identifies at most one numerator. -/
theorem quadratic_count (T : Finset ℕ) (x y : ℕ → ℕ) {c d D : ℕ} (hd : 0 < D)
    (ht : ∀ a ∈ T, 0 < a ∧ a < D ∧ a.Coprime D ∧
      c * x a ^ 2 = a ∧ d * y a ^ 2 = D-a) :
    T.card ≤ D.divisors.card * 2 := by
  rcases T.eq_empty_or_nonempty with h | ⟨a₀,h₀⟩
  · simp [h]
  let f := fun a => slope D (x a) (y a)
  have hc : c.Coprime D := (ht a₀ h₀).2.2.1.of_dvd_left
    (by rw [← (ht a₀ h₀).2.2.2.1]; exact dvd_mul_right _ _)
  have right (a : ℕ) (ha : a ∈ T) : (D-a).Coprime D := by
    obtain ⟨_, hlt, hcop, _⟩ := ht a ha
    exact (Nat.coprime_self_sub_right hlt.le).mpr hcop.symm |>.symm
  have props (a : ℕ) (ha : a ∈ T) :
      f a < D ∧ (f a).Coprime D ∧ (c : ZMod D) * (f a : ZMod D)^2 + d = 0 := by
    obtain ⟨_, hlt, hcop, he, he'⟩ := ht a ha
    exact slope_props hd (by rw [he, he']; omega) (by rw [he]; exact hcop)
      (by rw [he']; exact right a ha)
  have he (a : ℕ) (ha : a ∈ T) : (f a : ZMod D) * y a = x a := by
    apply slope_mul hd
    apply (right a ha).of_dvd_left
    rw [← (ht a ha).2.2.2.2]
    exact dvd_mul_of_dvd_right (dvd_pow_self _ (by decide : 2 ≠ 0)) _
  have bound (a b : ℕ) (ha : a ∈ T) (hb : b ∈ T) : x a * y b < D := by
    obtain ⟨hpos, hlt, _, hx, _⟩ := ht a ha
    obtain ⟨hpos', hlt', _, _, hy⟩ := ht b hb
    exact cross_lt (c := c) (d := d) (x := x a) (y := y b) (D := D) (by rwa [hx]) (by rw [hy]; omega)
      (by rwa [hx]) (by rw [hy]; omega)
  have hinj : Set.InjOn f T := by
    intro a ha b hb hab
    have hm : x a * y b ≡ x b * y a [MOD D] := by
      rw [← ZMod.natCast_eq_natCast_iff, Nat.cast_mul, Nat.cast_mul, ← he a ha, ← he b hb, hab]
      ring
    have hh := hm.eq_of_lt_of_lt (bound a b ha hb) (bound b a hb ha)
    have hmul := congrArg (fun t : ℕ => c * d * t^2) hh
    have hid : a * (D-b) = b * (D-a) := by
      calc
        a * (D-b) = (c*x a^2) * (d*y b^2) := by
          rw [(ht a ha).2.2.2.1, (ht b hb).2.2.2.2]
        _ = c*d*(x a*y b)^2 := by ring
        _ = c*d*(x b*y a)^2 := hmul
        _ = (c*x b^2) * (d*y a^2) := by ring
        _ = b * (D-a) := by rw [(ht b hb).2.2.2.1, (ht a ha).2.2.2.2]
    have hab₁ := Nat.sub_add_cancel (ht a ha).2.1.le
    have hab₂ := Nat.sub_add_cancel (ht b hb).2.1.le
    apply Nat.eq_of_mul_eq_mul_right hd
    calc
      a*D = a*((D-b)+b) := congrArg (fun t => a*t) hab₂.symm
      _ = a*(D-b)+a*b := by rw [mul_add]
      _ = b*(D-a)+b*a := by rw [hid, mul_comm a b]
      _ = b*D := by rw [← mul_add, hab₁]
  rw [← card_image_of_injOn hinj]
  apply root_count hd (props a₀ h₀).2.1
  intro b hb
  obtain ⟨a, ha, rfl⟩ := mem_image.mp hb
  refine ⟨(props a ha).1, ?_⟩
  rw [← ZMod.natCast_eq_natCast_iff, Nat.cast_pow, Nat.cast_pow]
  apply ((ZMod.isUnit_iff_coprime c D).mpr hc).mul_left_cancel
  exact add_right_cancel ((props a ha).2.2.trans (props a₀ h₀).2.2.symm)

end E943
