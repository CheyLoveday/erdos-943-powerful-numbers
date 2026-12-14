module

public import E943.Quadratic
public import E943.Statement

@[expose] public section

/-! Clear the common factor first. Only primes away from S require a square. -/
noncomputable section
namespace E943
open Finset

def outside (S A : ℕ) : ℕ := ∏ p ∈ A.primeFactors.filter (fun p => ¬ p ∣ S), p
def rest (S A : ℕ) : ℕ := A / (outside S A)^2
def cost (S D a : ℕ) : ℕ := outside S a * outside S (D-a)
def coeff (S D a : ℕ) : ℕ := rest S a * rest S (D-a)

theorem outside_pos (S A : ℕ) : 0 < outside S A :=
  Finset.prod_pos fun _ h => (Nat.prime_of_mem_primeFactors (mem_filter.mp h).1).pos

theorem cost_pos (S D a : ℕ) : 0 < cost S D a :=
  Nat.mul_pos (outside_pos _ _) (outside_pos _ _)

theorem outside_dvd {S A p : ℕ} (hA : 0 < A) (hp : p.Prime) (ha : p ∣ A)
    (hs : ¬ p ∣ S) : p ∣ outside S A := by
  exact dvd_prod_of_mem (fun q : ℕ => q)
    (mem_filter.mpr ⟨Nat.mem_primeFactors.mpr ⟨hp, ha, hA.ne'⟩, hs⟩)

private theorem square_product {A : ℕ} (T : Finset ℕ)
    (h : ∀ p ∈ T, p.Prime ∧ p^2 ∣ A) : (∏ p ∈ T, p^2) ∣ A := by
  induction T using Finset.induction_on with
  | empty => simp
  | @insert p T hpt ih =>
    rw [prod_insert hpt]
    obtain ⟨hp, hd⟩ := h p (mem_insert_self _ _)
    have ht (q : ℕ) (hq : q ∈ T) := h q (mem_insert_of_mem hq)
    have hc : Nat.Coprime (p^2) (∏ q ∈ T, q^2) := by
      refine Nat.coprime_prod_right_iff.mpr fun q hq => ?_
      have hne : p ≠ q := by rintro rfl; exact hpt hq
      exact (((Nat.coprime_primes hp (ht q hq).1).mpr hne).pow_left 2).pow_right 2
    exact hc.mul_dvd_of_dvd_of_dvd hd (ih ht)

theorem peel {S g u P A : ℕ} (hg : g ∣ S) (hu : u ∣ S)
    (he : u*P = g*A) (hp0 : 0 < P) (hpow : Nat.Powerful P) :
    rest S A * outside S A ^ 2 = A := by
  unfold rest
  apply Nat.div_mul_cancel
  unfold outside
  rw [← Finset.prod_pow]
  apply square_product
  intro p h
  obtain ⟨hm, hs⟩ := mem_filter.mp h
  obtain ⟨hp, ha, _⟩ := Nat.mem_primeFactors.mp hm
  have hpg : ¬ p ∣ g := fun d => hs (d.trans hg)
  have hpu : ¬ p ∣ u := fun d => hs (d.trans hu)
  have hpp : p ∣ P := by
    have hh : p ∣ u*P := by rw [he]; exact dvd_mul_of_dvd_right ha _
    exact (hp.dvd_mul.mp hh).resolve_left hpu
  refine ⟨hp, ((hp.coprime_iff_not_dvd.mpr hpg).pow_left 2).dvd_of_dvd_mul_left ?_⟩
  rw [← he]
  exact dvd_mul_of_dvd_right (hpow p (Nat.mem_primeFactors.mpr ⟨hp,hpp,hp0.ne'⟩)) _

structure Good (S D a : ℕ) : Prop where
  pos : 0 < a
  lt : a < D
  cop : a.Coprime D
  left : rest S a * outside S a^2 = a
  right : rest S (D-a) * outside S (D-a)^2 = D-a

theorem Good.factor {S D a : ℕ} (h : Good S D a) :
    cost S D a ^ 2 * coeff S D a = a * (D-a) := by
  calc
    _ = (rest S a * outside S a^2) * (rest S (D-a) * outside S (D-a)^2) := by
      unfold cost coeff
      ring
    _ = _ := congrArg₂ (· * ·) h.left h.right

theorem Good.coeff_pos {S D a : ℕ} (h : Good S D a) : 0 < coeff S D a := by
  have hp := Nat.mul_pos h.pos (Nat.sub_pos_of_lt h.lt)
  rw [← h.factor] at hp
  exact (Nat.pos_of_mul_pos_left hp)

/-- If the residual product is large, the product of the new primes is small. -/
theorem Good.saving {S D a n : ℕ} (h : Good S D a) (hn : 0 < n) {δ : ℝ}
    (hbig : ⌊(n : ℝ)^δ⌋₊ < coeff S D a) :
    Real.log (cost S D a) ≤ Real.log D - δ/2 * Real.log n := by
  have hd := h.pos.trans h.lt
  have hp := cost_pos S D a
  have h1 : cost S D a ^ 2 * coeff S D a ≤ D ^ 2 := by
    rw [h.factor, sq]
    exact Nat.mul_le_mul h.lt.le (Nat.sub_le _ _)
  have h2 : (cost S D a : ℝ)^2 * (n : ℝ)^δ ≤ (D : ℝ)^2 := by
    refine le_trans (mul_le_mul_of_nonneg_left (Nat.lt_of_floor_lt hbig).le (sq_nonneg _)) ?_
    exact_mod_cast h1
  have hl := Real.log_le_log (by positivity) h2
  rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow,
    Real.log_rpow (by positivity)] at hl
  push_cast at hl
  linarith

end E943
