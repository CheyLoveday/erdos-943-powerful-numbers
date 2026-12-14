module

public import Mathlib

@[expose] public section

/-! The exceptional equation is read on the first m+1 coordinates.
    The finite grid has arbitrary repeated choices. -/
noncomputable section
namespace E943
open Finset MvPolynomial
open scoped Classical

variable {m : ℕ}

def entry {R : Type*} [Zero R] (x : Fin m → R) (k : ℕ) : R :=
  if h : k < m then x ⟨k, h⟩ else 0

@[simp] theorem entry_val {R : Type*} [Zero R] (x : Fin m → R) (i : Fin m) :
    entry x i.val = x i := by simp [entry, i.isLt]

def pref {R : Type*} [CommMonoidWithZero R] (x : Fin m → R) (k : ℕ) : R :=
  ∏ j ∈ range k, entry x j

theorem pref_succ {R : Type*} [CommMonoidWithZero R] (x : Fin m → R) (k : ℕ) :
    pref x (k+1) = pref x k * entry x k := prod_range_succ _ _

def chart {R : Type*} [CommRing R] (x : Fin m → R) : Fin (m+1) → R :=
  Fin.cons (-1) (fun i : Fin m => (1 - x i) * pref x i.val)

def residue {R : Type*} [CommRing R] (y : Fin (m+1) → R) (k : ℕ) : R :=
  -y 0 - ∑ j ∈ range k, entry (fun i : Fin m => y i.succ) j

theorem eval_scaled {ι : Type} {P : MvPolynomial ι ℚ}
    (hom : P.IsHomogeneous P.totalDegree) (x : ι → ℚ) (c : ℚ) :
    eval (fun i => c * x i) P = c ^ P.totalDegree * eval x P := by
  rw [eval_eq, eval_eq, mul_sum]
  refine sum_congr rfl fun s hs => ?_
  simp only [mul_pow, prod_mul_distrib, prod_pow_eq_pow_sum]
  rw [← hom.degree_eq_sum_deg_support hs]
  ring

private theorem generic_point (P : MvPolynomial (Fin (m+1)) ℚ) (hp : P ≠ 0) :
    ∃ y : Fin (m+1) → ℚ, eval y P ≠ 0 ∧ ∀ k ≤ m, residue y k ≠ 0 := by
  let V : Fin (m+1) → MvPolynomial (Fin (m+1)) ℚ := X
  let G := ∏ k ∈ range (m+1), residue V k
  have he (y : Fin (m+1) → ℚ) :
      eval y G = ∏ k ∈ range (m+1), residue y k := by
    simp [G, residue, entry, V, apply_dite, map_prod, map_sum]
  have hg : G ≠ 0 := by
    let u : Fin (m+1) → ℚ := Fin.cons (-1) (fun _ => 0)
    have hu : eval u G = 1 := by
      rw [he]
      refine prod_eq_one fun k _ => ?_
      have hz (j : ℕ) : entry (fun i : Fin m => u i.succ) j = 0 := by
        unfold entry
        split
        · rename_i hj
          change u ((⟨j, hj⟩ : Fin m).succ) = 0
          exact Fin.cons_succ (α := fun _ => ℚ) (-1) (fun _ => 0) ⟨j, hj⟩
        · rfl
      rw [residue]
      simp only [hz, sum_const_zero, sub_zero, u, Fin.cons_zero, neg_neg]
    intro h
    simp [h] at hu
  obtain ⟨y, hy⟩ : ∃ y, eval y (P * G) ≠ 0 := by
    by_contra! h
    apply mul_ne_zero hp hg
    apply MvPolynomial.funext
    intro x
    rw [h, map_zero]
  rw [map_mul, he] at hy
  exact ⟨y, left_ne_zero_of_mul hy, fun k hk =>
    prod_ne_zero_iff.mp (right_ne_zero_of_mul hy) k (mem_range.mpr (by omega))⟩

private theorem chart_hits (y : Fin (m+1) → ℚ) (hy : ∀ k ≤ m, residue y k ≠ 0) :
    ∃ x : Fin m → ℚ, (fun i => (-y 0) * chart x i) = y := by
  let x : Fin m → ℚ := fun i => residue y (i.val+1) / residue y i.val
  have hprefix (k : ℕ) (hk : k ≤ m) : -y 0 * pref x k = residue y k := by
    induction k with
    | zero => simp [pref, residue]
    | succ k ih =>
      rw [pref_succ, ← mul_assoc, ih (by omega), entry, dite_eq_left (show k < m by omega)]
      change residue y k * (residue y (k+1) / residue y k) = _
      exact mul_div_cancel₀ _ (hy k (by omega))
  refine ⟨x, ?_⟩
  funext i
  cases i using Fin.cases with
  | zero => simp [chart]
  | succ i =>
    have step : residue y (i.val+1) = residue y i.val - y i.succ := by
      simp only [residue, sum_range_succ, entry_val]
      ring
    simp only [chart, Fin.cons_succ]
    rw [mul_left_comm, hprefix i.val i.isLt.le]
    dsimp only [x]
    rw [step]
    field_simp [hy i.val i.isLt.le]
    <;> ring

def pull (F : MvPolynomial (Fin (m+1)) ℚ) : MvPolynomial (Fin m) ℚ :=
  aeval (chart (X : Fin m → MvPolynomial (Fin m) ℚ)) F

theorem eval_pull (F : MvPolynomial (Fin (m+1)) ℚ) (x : Fin m → ℚ) :
    eval x (pull F) = eval (chart x) F := by
  change aeval x (aeval (chart (X : Fin m → MvPolynomial (Fin m) ℚ)) F) =
    aeval (chart x) F
  rw [comp_aeval_apply]
  apply congrArg (fun y : Fin (m+1) → ℚ => aeval y F)
  funext i
  cases i using Fin.cases with
  | zero => simp [chart]
  | succ i =>
    simp [chart, pref, entry, apply_dite, map_prod]

theorem pull_ne_zero {F : MvPolynomial (Fin (m+1)) ℚ} (hF : F ≠ 0)
    (hom : F.IsHomogeneous F.totalDegree) : pull F ≠ 0 := by
  obtain ⟨y, hy, hres⟩ := generic_point F hF
  obtain ⟨x, hx⟩ := chart_hits y hres
  intro h
  apply hy
  calc
    eval y F = eval (fun i => -y 0 * chart x i) F := by rw [hx]
    _ = (-y 0)^F.totalDegree * eval (chart x) F := eval_scaled hom (chart x) (-y 0)
    _ = 0 := by rw [← eval_pull, h, map_zero, mul_zero]

/-- Interpolation only needs a fixed finite degree bound. -/
theorem escape {F : MvPolynomial (Fin (m+1)) ℚ} (hF : F ≠ 0)
    (hom : F.IsHomogeneous F.totalDegree) (S : Finset ℕ) {D : ℕ} (hD : 0 < D)
    (hS : (pull F).totalDegree < S.card) :
    ∃ a : Fin m → ℕ, (∀ i, a i ∈ S) ∧
      eval (chart (fun i => (a i : ℚ) / D)) F ≠ 0 := by
  let f : ℕ → ℚ := fun a => (a : ℚ) / (D : ℚ)
  have hinj : Function.Injective f := by
    intro a b h
    have hd : (D : ℚ) ≠ 0 := by positivity
    exact Nat.cast_injective (R := ℚ) ((div_left_inj' hd).mp h)
  let T := S.image f
  have hT : T.card = S.card := card_image_of_injective S hinj
  by_contra! h
  apply pull_ne_zero hF hom
  apply eq_zero_of_eval_zero_at_prod_finset _ (fun _ => T)
  · intro i
    apply (degreeOf_le_totalDegree _ i).trans_lt
    rw [hT]
    exact hS
  · intro x hx
    have hmem (i : Fin m) : ∃ b ∈ S, f b = x i := mem_image.mp (hx i)
    choose a ha he using hmem
    have hx' : x = fun i => (a i : ℚ) / D := funext fun i => (he i).symm
    rw [eval_pull, hx']
    exact h a ha

end E943
