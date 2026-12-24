import Mathlib

/-! The shortened Collatz specialization of Siegel–O'Dwyer v1. Use the
homomorphism on dyadic rationals to Z/3 in both laws. n=1 suffices.
The second part is the finite summation obstruction in (7.129). -/
namespace Binary
open Finset Filter
open scoped Topology

def branch (odd : Bool) (x : ZMod 3) : ZMod 3 :=
  if odd then (3*x+1)/2 else x/2

def offset (odd : Bool) (m : ℕ) := (branch odd)^[m] 0
def tao (m : ℕ) : ZMod 3 := (2 : ZMod 3)⁻¹ ^ m

theorem residues (n : ℕ) :
    offset false (n+1) = 0 ∧ offset true (n+1) = 2 ∧ tao (n+1) ≠ 0 := by
  have h (k : ℕ) : offset false k = 0 := by
    induction k with
    | zero => rfl
    | succ k ih =>
      unfold offset at *
      rw [Function.iterate_succ_apply', ih]
      decide
  refine ⟨h _, ?_, pow_ne_zero _ (by decide : (2 : ZMod 3)⁻¹ ≠ 0)⟩
  unfold offset
  rw [Function.iterate_succ_apply']
  exact (show ∀ x, branch true x = 2 by decide) _

noncomputable def runLaw (z : ZMod 3) : ℝ :=
  ∑' n : ℕ, (1/2:ℝ)^(n+1) *
    ((if offset false (n+1) = z then (1/2:ℝ) else 0) +
     (if offset true (n+1) = z then (1/2:ℝ) else 0))

noncomputable def taoLaw (z : ZMod 3) : ℝ :=
  ∑' n : ℕ, if tao (n+1) = z then (1/2:ℝ)^(n+1) else 0

theorem zero_mass : runLaw 0 = 1/2 ∧ taoLaw 0 = 0 := by
  constructor
  · unfold runLaw
    have h (n : ℕ) := (residues n).1
    have g (n : ℕ) := (residues n).2.1
    simp only [h, g, if_true, if_neg (by decide : (2 : ZMod 3) ≠ 0), add_zero, pow_succ]
    rw [tsum_mul_right,tsum_mul_right,tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    norm_num
  · have hn (n : ℕ) := (residues n).2.2
    simp [taoLaw,hn]

theorem not_remark61 : runLaw ≠ taoLaw := by
  intro h
  have hh := congrFun h 0
  rw [zero_mass.1,zero_mass.2] at hh
  norm_num at hh

/-- A prescribed one-step odd formula with integral input and output
need not be an entire run. The actual first run from 3 has length 2. -/
theorem endpoint :
    (3*3+1)/2 = (5:ℚ) ∧ (3*5+1)/2 = (8:ℚ) ∧
    (3:ℕ)%2 = 1 ∧ (5:ℕ)%2 = 1 ∧ (8:ℕ)%2 = 0 := by norm_num

/-- The integer target meets an archimedean cutoff once large enough, but the inverse
point for the odd affine formula can miss the entire integer lattice. -/
theorem missing_preimage (k : ℤ) : ¬ ∃ n : ℤ, 3*n+1 = 2*(3*k) := by
  rintro ⟨n,h⟩
  omega

/-- Binary (7.126) times (3.18), divided by the unweighted term in
(7.129). u = log(x)^0.6, s is the sum of run lengths. -/
noncomputable def factor (u : ℝ) (s : ℕ) (valid : Bool) : ℝ :=
  if valid then (2 * (2:ℝ)^(2+u)) * ((1/2) * (1/2:ℝ)^s) else 0

theorem small_factor (u : ℝ) (s : ℕ) (valid : Bool) (hs : 3+u ≤ s) :
    factor u s valid ≤ 1/2 := by
  cases valid
  · norm_num [factor]
  · have h := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2) hs
    rw [show 3+u = 1+(2+u) by ring, Real.rpow_add (by norm_num : (0:ℝ) < 2),
        Real.rpow_one,Real.rpow_natCast] at h
    simp only [factor,if_true,one_div, inv_pow]
    field_simp
    linarith

/-- Each w i includes the entire z-sum and common prefactor. This
controls the *aggregate* discrepancy even for a growing index set. -/
theorem sum_gap {ι : Type} (A : Finset ι) (u : ℝ) (s : ι → ℕ)
    (ok : ι → Bool) (w : ι → ℝ) (hw : ∀ i ∈ A, 0 ≤ w i)
    (hs : ∀ i ∈ A, 3+u ≤ s i) :
    (∑ i ∈ A, w i)/2 ≤ (∑ i ∈ A, w i) - ∑ i ∈ A, factor u (s i) (ok i)*w i := by
  have h : ∑ i ∈ A, factor u (s i) (ok i)*w i ≤ ∑ i ∈ A, (1/2)*w i :=
    sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (small_factor _ _ _ (hs i hi)) (hw i hi)
  rw [← mul_sum] at h
  linarith

/-- Growth factor in the explicit 16-run block lower bound. -/
theorem block_growth : Tendsto (fun b : ℕ =>
    ((Nat.choose 15 7 : ℝ)^2 * (3/4:ℝ)^16 / 4^8)^b) atTop atTop := by
  apply tendsto_pow_atTop_atTop_of_one_lt
  rw [show Nat.choose 15 7 = 6435 by decide]
  norm_num

end Binary

namespace Binary
open Filter MeasureTheory

/-- (7.150) for the full target is impossible for a genuine first-passage
location supported there. Applies also to a subpopulation of fixed mass. -/
theorem not_vanishing {Ω : Type} [MeasurableSpace Ω]
    (μ : ℝ → Measure Ω) (E : ℝ → Set Ω) (δ : ℝ) (hd : 0 < δ)
    (h : ∀ᶠ x : ℝ in atTop, δ ≤ (μ x).real (E x)) :
    ¬ ∃ C c : ℝ, 0 < c ∧ ∀ᶠ x : ℝ in atTop, (μ x).real (E x) ≤ C * x ^ (-c) := by
  rintro ⟨C,c,hc,he⟩
  have ht := (tendsto_rpow_neg_atTop hc).const_mul C
  rw [mul_zero] at ht
  obtain ⟨x,⟨hx,hx'⟩,hl⟩ := ((h.and he).and (ht.eventually_lt_const hd)).exists
  exact hl.not_ge (hx.trans hx')

end Binary
