import GaussianArch

/-! S (1.10) and MH4, using Mathlib's actual height-one valuation.
WithZero.exp n denotes the multiplicative value of additive order -n. -/
namespace GaussianField
open GaussianTrap NumberField
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

open scoped NNReal
open IsDedekindDomain

def A : AbsoluteValue K ℝ := primeThree.adicAbv (by norm_num : (1:ℝ≥0) < 3)

theorem val_three : primeThree.valuation K 3 = WithZero.exp (-1) := by
  rw [← map_ofNat (algebraMap O K) 3,primeThree.valuation_of_algebraMap]
  exact primeThree.intValuation_singleton (by norm_num) rfl

theorem val_scalar : primeThree.valuation K (1/3) = WithZero.exp 1 := by
  rw [one_div,map_inv₀,val_three,WithZero.exp_neg,inv_inv]

theorem A_three : A 3 = 1/3 := by
  unfold A
  let h : (3:ℝ≥0) ≠ 0 := by norm_num
  change (WithZeroMulInt.toNNReal h (primeThree.valuation K 3) : ℝ) = _
  rw [val_three,WithZeroMulInt.toNNReal_neg_apply _ (by simp)]
  change (((3:ℝ≥0)^(-1:ℤ) : ℝ≥0) : ℝ) = _
  norm_num [one_div]

theorem A_primitive (z : Point) (h : ¬(3 ∣ z.1 ∧ 3 ∣ z.2)) : A (pt z) = 1 :=
  (primeThree.adicAbv_coe_eq_one_iff (K := K) (by norm_num : (1:ℝ≥0) < 3) (pt z)).mpr
    (fun hz => h ((P_mem z).mp hz))

theorem A_two : A 2 = 1 := by
  have h : (pt (2,0):K) = 2 := by
    rw [show (2:K) = 1+1 by norm_num]
    change pair (2:ℤ) (0:ℤ) = _
    ext <;> norm_num [pair] <;> rfl
  rw [← h]
  exact A_primitive _ (by norm_num)

private theorem pt_three (x y : ℤ) :
    (pt (3*x,3*y):K) = 3*(pt (x,y):K) := by
  have h : pt (3*x,3*y) = 3 * pt (x,y) := by rw [three_pt,pt_mul]; simp
  rw [h]
  change algebraMap O K (3 * pt (x,y)) = _
  rw [map_mul,map_ofNat]

theorem num_isometry (e : Bool) (a b : ℤ) :
    A (pt (num e (a,b))) = A (pt (a,b)) := by
  by_cases hz : a = 0 ∧ b = 0
  · cases e <;> simp [num,hz.1,hz.2]
  by_cases h : 3 ∣ a ∧ 3 ∣ b
  · obtain ⟨⟨x,rfl⟩,⟨y,rfl⟩⟩ := h
    have hn : num e (3*x,3*y) = (3*(num e (x,y)).1,3*(num e (x,y)).2) := by
      cases e <;> ext <;> simp [num] <;> ring
    rw [hn,pt_three,pt_three,map_mul,map_mul,num_isometry e x y]
  rw [A_primitive (a,b) h,A_primitive]
  cases e <;> simp only [num,Bool.false_eq_true,if_false,if_true] <;> omega
termination_by a.natAbs + b.natAbs
decreasing_by simp at *; omega

private theorem scaled_pt (e : Bool) (z : Point) :
    2 * (3 * slope e (pt z)) = (pt (num e z):K) := by
  rw [on_pt,show (2:K) = 1+1 by norm_num,show (3:K) = 1+1+1 by norm_num]
  change _ = pair _ _
  simp only [add_mul,one_mul]
  ext <;> simp [pair] <;> ring

theorem iso (e : Bool) (z : K) : A (3 * slope e z) = A z := by
  have hi (a b : ℤ) : A (3 * slope e (pt (a,b))) = A (pt (a,b)) := by
    rw [← num_isometry e a b,← scaled_pt,map_mul A 2,A_two,one_mul]
  let d : ℚ := z.re.den*z.im.den
  have hd : d ≠ 0 := by unfold d; positivity
  have hd' : A (algebraMap ℚ K d) ≠ 0 := (A.pos_iff.mpr ((map_ne_zero_iff _ (algebraMap ℚ K).injective).mpr hd)).ne'
  have he : d • z = (pt (z.re.num*z.im.den,z.im.num*z.re.den):K) := by
    change d • z = pair _ _
    ext <;> simp [pair,d]
    · rw [mul_right_comm, mul_comm _ z.re,Rat.mul_den_eq_num]
    · rw [mul_comm (z.re.den:ℚ),mul_right_comm,mul_comm _ z.im,Rat.mul_den_eq_num]
  have hh := hi (z.re.num*z.im.den) (z.im.num*z.re.den)
  rw [← he,map_smul,Algebra.smul_def,Algebra.smul_def,mul_left_comm,map_mul A,map_mul A (algebraMap ℚ K d) z] at hh
  exact mul_left_cancel₀ hd' hh

theorem stretch (e : Bool) (z : K) : A (slope e z) = 3 * A z := by
  have h := iso e z
  rw [map_mul,A_three] at h
  linarith

theorem local_op (e : Bool) : BddAbove (ratios A (slope e)) ∧ op A (slope e) = 3 := by
  obtain ⟨hb,_,hu⟩ := op_bounds (fun z => (stretch e z).le)
  refine ⟨hb,hu.antisymm (le_csSup hb ?_)⟩
  exact ⟨1,one_ne_zero,by rw [stretch,map_one]; norm_num⟩

def unitPart (e : Bool) : K ≃ₗ[ℚ] K :=
  (slope e).trans (LinearEquiv.smulOfUnit (Units.mk0 (3:ℚ) (by norm_num)))

theorem unit_eq (e : Bool) (z : K) : unitPart e z = 3 * slope e z := by
  change (3:ℚ) • slope e z = _
  rw [Algebra.smul_def,map_ofNat]

theorem local_factor (e : Bool) :
    (∀ z, A (unitPart e z) = A z) ∧ ∀ z, slope e z = (1/3) * unitPart e z := by
  constructor
  · intro z; rw [unit_eq,iso]
  · intro z; rw [unit_eq,← mul_assoc]; norm_num

end
end GaussianField
