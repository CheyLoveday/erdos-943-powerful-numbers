module

public import E943.Grid
public import E943.Places

@[expose] public section

noncomputable section
namespace E943
open Finset MvPolynomial
open scoped Classical
variable {m : ℕ}

def middle (D : ℕ) (a : Fin m → ℕ) (k : ℕ) : ℕ :=
  D ^ (m - (k+1)) * (D - entry a k) * pref a k

def initial (D : ℕ) (a : Fin m → ℕ) : Fin (m+1) → ℤ :=
  Fin.cons (-(D : ℤ)^m) (fun i : Fin m => (middle D a i.val : ℤ))

def chain (D : ℕ) (a : Fin m → ℕ) : Fin (m+1+1) → ℤ :=
  Fin.snoc (initial D a) ((pref a m : ℕ) : ℤ)

theorem pref_pos {a : Fin m → ℕ} (ha : ∀ i, 0 < a i) {k : ℕ} (hk : k ≤ m) :
    0 < pref a k := by
  apply prod_pos
  intro j hj
  have hjm : j < m := (mem_range.mp hj).trans_le hk
  simpa only [entry, dif_pos hjm] using ha ⟨j,hjm⟩

theorem middle_pos {D : ℕ} (hd : 0 < D) {a : Fin m → ℕ}
    (ha : ∀ i, 0 < a i ∧ a i < D) (i : Fin m) : 0 < middle D a i.val := by
  rw [middle, entry_val]
  exact Nat.mul_pos (Nat.mul_pos (pow_pos hd _) (Nat.sub_pos_of_lt (ha i).2))
    (pref_pos (fun j => (ha j).1) i.isLt.le)

theorem chain_sum {D : ℕ} {a : Fin m → ℕ} (ha : ∀ i, a i < D) :
    (∑ i, chain D a i) = 0 := by
  have telescopes (k : ℕ) (hk : k ≤ m) :
      (∑ j ∈ range k, middle D a j) + D ^ (m-k) * pref a k = D^m := by
    induction k with
    | zero => simp [pref]
    | succ k ih =>
      have he : entry a k < D := by
        simpa [entry, show k < m from hk] using ha ⟨k,hk⟩
      rw [sum_range_succ, add_assoc, pref_succ a k]
      rw [show middle D a k = D ^ (m - (k+1)) * (D - entry a k) * pref a k from rfl]
      have hstep :
          D ^ (m - (k+1)) * (D - entry a k) * pref a k +
            D ^ (m - (k+1)) * (pref a k * entry a k) =
              D ^ (m-k) * pref a k := by
        conv_rhs => rw [show m-k = m-(k+1)+1 by omega, pow_succ]
        calc
          _ = D ^ (m-(k+1)) * ((D - entry a k) + entry a k) * pref a k := by ring
          _ = _ := by rw [Nat.sub_add_cancel he.le]
      rw [hstep, ih (by omega)]
  have he := telescopes m le_rfl
  rw [Nat.sub_self, pow_zero, one_mul] at he
  have hi : (∑ j ∈ range m, (middle D a j : ℤ)) + ((pref a m : ℕ) : ℤ) = (D : ℤ)^m := by
    exact_mod_cast he
  rw [Fin.sum_univ_castSucc]
  simp only [chain, Fin.snoc_castSucc, Fin.snoc_last]
  rw [Fin.sum_univ_succ]
  simp only [initial, Fin.cons_zero, Fin.cons_succ]
  rw [Fin.sum_univ_eq_sum_range (fun j => (middle D a j : ℤ)) m]
  linarith only [hi]

theorem chain_nonzero {D : ℕ} (hd : 0 < D) {a : Fin m → ℕ}
    (ha : ∀ i, 0 < a i ∧ a i < D) (i : Fin (m+1+1)) : chain D a i ≠ 0 := by
  cases i using Fin.lastCases with
  | last =>
    simp only [chain, Fin.snoc_last, Int.natCast_ne_zero]
    exact (pref_pos (fun j => (ha j).1) le_rfl).ne'
  | cast i =>
    rw [chain, Fin.snoc_castSucc]
    cases i using Fin.cases with
    | zero =>
      simp only [initial, Fin.cons_zero, neg_ne_zero]
      exact pow_ne_zero m (Int.natCast_ne_zero.mpr hd.ne')
    | succ i => simpa [initial] using (middle_pos hd ha i).ne'

theorem chain_coordinates {D : ℕ} (hd : 0 < D) {a : Fin m → ℕ} (ha : ∀ i, a i < D) :
    (fun i : Fin (m+1) => (chain D a i.castSucc : ℚ)) =
      fun i => (D : ℚ)^m * chart (fun j => (a j : ℚ) / D) i := by
  have hdq : (D : ℚ) ≠ 0 := by positivity
  have hp (k : ℕ) (hk : k ≤ m) :
      pref (fun j => (a j : ℚ) / D) k = ((pref a k : ℕ) : ℚ) / (D : ℚ)^k := by
    induction k with
    | zero => simp [pref]
    | succ k ih =>
      have lt : k < m := hk
      rw [pref_succ, pref_succ, ih lt.le, pow_succ]
      simp only [entry, dif_pos lt, Nat.cast_mul, div_mul_div_comm]
  funext i
  rw [chain, Fin.snoc_castSucc]
  cases i using Fin.cases with
  | zero => simp [initial, chart]
  | succ i =>
    simp only [initial, Fin.cons_succ, chart, hp i.val i.isLt.le, middle, entry_val,
      Int.cast_mul, Int.cast_pow, Int.cast_sub, Int.cast_natCast,
      Nat.cast_mul, Nat.cast_pow, Nat.cast_sub (ha i).le]
    have he : (D : ℚ)^m = (D : ℚ)^(m-(i.val+1)) * (D : ℚ)^i.val * D := by
      rw [← pow_add, ← pow_succ, show m - (i.val+1) + i.val + 1 = m by omega]
    rw [he]
    field_simp [hdq] <;> ring

/-- All primes in a prefix come from a numerator already in the pool. -/
private theorem pref_cover {p R : ℕ} (hp : p.Prime) {a : Fin m → ℕ}
    (ha : ∀ i, p ∣ a i → p ∣ R) {k : ℕ} (hk : k ≤ m) (h : p ∣ pref a k) : p ∣ R := by
  induction k with
  | zero => simp [pref, hp.not_dvd_one] at h
  | succ k ih =>
    rw [pref_succ] at h
    rcases hp.dvd_mul.mp h with h | h
    · exact ih (by omega) h
    · apply ha ⟨k,hk⟩
      simpa only [entry, dif_pos (show k < m from hk)] using h

theorem chain_support {D R : ℕ} {a : Fin m → ℕ}
    (hc : ∀ p : ℕ, p.Prime → (p ∣ D ∨ ∃ i, p ∣ a i ∨ p ∣ D-a i) → p ∣ R) :
    ∀ p : ℕ, p.Prime → ∀ i, p ∣ (chain D a i).natAbs → p ∣ R := by
  intro p hp i
  have hD (h : p ∣ D) := hc p hp (.inl h)
  have hA (j : Fin m) (h : p ∣ a j) := hc p hp (.inr ⟨j,.inl h⟩)
  cases i using Fin.lastCases with
  | last =>
    simp only [chain, Fin.snoc_last, Int.natAbs_natCast]
    exact pref_cover hp hA le_rfl
  | cast i =>
    rw [chain, Fin.snoc_castSucc]
    cases i using Fin.cases with
    | zero =>
      simp only [initial, Fin.cons_zero, Int.natAbs_neg, Int.natAbs_pow,
        Int.natAbs_natCast]
      exact fun h => hD (hp.dvd_of_dvd_pow h)
    | succ i =>
      simp only [initial, Fin.cons_succ, Int.natAbs_natCast, middle, entry_val]
      intro h
      rcases hp.dvd_mul.mp h with h | h
      · rcases hp.dvd_mul.mp h with h | h
        · exact hD (hp.dvd_of_dvd_pow h)
        · exact hc p hp (.inr ⟨i,.inr h⟩)
      · exact pref_cover hp hA i.isLt.le h

theorem chain_height {D : ℕ} (hd : 0 < D) {a : Fin m → ℕ}
    (ha : ∀ i, (a i).Coprime D) :
    (m : ℝ) * Real.log D ≤ Height.logHeight (fun i => (chain D a i : ℚ)) := by
  have hc : D.Coprime (pref a m) := by
    apply Nat.coprime_prod_right_iff.mpr
    intro k hk
    have lt := mem_range.mp hk
    simpa only [entry, dif_pos lt] using (ha ⟨k,lt⟩).symm
  have h0 : (chain D a (Fin.castSucc 0)).natAbs = D^m := by
    simp [chain, initial]
  have hlast : (chain D a (Fin.last (m+1))).natAbs = pref a m := by simp [chain]
  have H := coordinate_le_height (chain D a) (Fin.castSucc 0) (Fin.last (m+1))
    (by rw [h0]; exact pow_pos hd _) (by rw [h0, hlast]; exact hc.pow_left m)
  rwa [h0, Nat.cast_pow, Real.log_pow] at H

end E943
