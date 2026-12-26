import GaussianMap

/-! S (1.4), (1.7)–(1.11). The operator norm is over nonzero field elements.
No coordinate supremum norm on the realification is substituted. -/
namespace GaussianField
open GaussianTrap NumberField
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

open Finset

def R : AbsoluteValue K ℝ := place (Classical.choice (inferInstance : Nonempty (K →+* ℂ)))

theorem embedding_sq (σ : K →+* ℂ) (x : K) :
    ‖σ x‖^2 = (x.re:ℝ)^2 + (x.im:ℝ)^2 := by
  have h : (σ t)^2 = Complex.I^2 := by rw [← map_pow,t_sq,map_neg,map_one,Complex.I_sq]
  have he (a : ℚ) : σ (algebraMap ℚ K a) = (a:ℂ) := by
    simp
  obtain ⟨a,b⟩ := x
  change ‖σ (pair a b)‖^2 = (a:ℝ)^2 + (b:ℝ)^2
  rw [repr,map_add,map_mul,he,he,← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with h|h <;> simp [h] <;> ring

theorem R_sq (x : K) : R x ^ 2 = (x.re:ℝ)^2 + (x.im:ℝ)^2 :=
  embedding_sq (Classical.choice inferInstance) x

theorem minkowski (x : K) : IsGreatest (Set.range (fun σ : K →+* ℂ => ‖σ x‖)) (R x) := by
  refine ⟨⟨Classical.choice inferInstance,rfl⟩,?_⟩
  rintro _ ⟨σ,rfl⟩
  exact ((sq_eq_sq₀ (norm_nonneg _) (R.nonneg _)).mp
    ((embedding_sq σ x).trans (R_sq x).symm)).le

theorem R_pt_sq (z : Point) : R (pt z)^2 = (sq z : ℝ) := by
  rw [R_sq]
  change ((z.1:ℚ):ℝ)^2 + ((z.2:ℚ):ℝ)^2 = _
  simp [GaussianTrap.sq]

theorem R_pt (z : Point) : R (pt z) = radius z := by
  rw [radius,← R_pt_sq,Real.sqrt_sq (R.nonneg _)]

def ratios (N : AbsoluteValue K ℝ) (r : K ≃ₗ[ℚ] K) :=
  {d : ℝ | ∃ z : K, z ≠ 0 ∧ d = N (r z) / N z}
def op (N : AbsoluteValue K ℝ) (r : K ≃ₗ[ℚ] K) := sSup (ratios N r)
def rho (s : System) := ∏ j, op R (s.r j)

theorem op_bounds {N : AbsoluteValue K ℝ} {r : K ≃ₗ[ℚ] K} {d : ℝ}
    (h : ∀ z, N (r z) ≤ d * N z) :
    BddAbove (ratios N r) ∧ 0 ≤ op N r ∧ op N r ≤ d := by
  have hu : d ∈ upperBounds (ratios N r) := by
    rintro _ ⟨x,hx,rfl⟩
    exact (div_le_iff₀ (N.pos_iff.mpr hx)).mpr (h x)
  have hm : N (r 1) / N 1 ∈ ratios N r := ⟨1,one_ne_zero,rfl⟩
  exact ⟨⟨_,hu⟩,(div_nonneg (N.nonneg _) (N.nonneg _)).trans (le_csSup ⟨d,hu⟩ hm),
    csSup_le ⟨_,hm⟩ hu⟩

def cap (e : Bool) : ℝ := if e then 4 else 1/18

theorem bound (e : Bool) (x : K) : R (slope e x) ≤ Real.sqrt (cap e) * R x := by
  apply (sq_le_sq₀ (R.nonneg _) (mul_nonneg (Real.sqrt_nonneg _) (R.nonneg _))).mp
  rw [mul_pow,Real.sq_sqrt (by cases e <;> norm_num [cap]),R_sq,R_sq]
  change (((lin e x.re x.im).1:ℝ)^2 + ((lin e x.re x.im).2:ℝ)^2) ≤ _
  have h := archimedean x.re x.im
  cases e <;> simp [lin,cap] <;> linarith

theorem product_bound : rho witness ^ 2 ≤ (4 * (1/18 : ℝ))^9 := by
  have h : (∏ j : J, cap (expanding j)) = (4 * (1/18 : ℝ))^9 := by
    rw [prod_coe_sort labels (fun j => cap (expanding j))]
    unfold cap
    rw [prod_ite,prod_const,prod_const,census.2.1,census.2.2,mul_pow]
  rw [← h,rho,← prod_pow]
  refine prod_le_prod (fun _ _ => sq_nonneg _) ?_
  intro j _
  obtain ⟨_,hn,hu⟩ := op_bounds (bound (expanding j))
  exact (pow_le_pow_left₀ hn hu 2).trans_eq (Real.sq_sqrt (by
    unfold cap; split <;> norm_num))

theorem contraction :
    rho witness < 1 ∧
    ((Nat.card (O ⧸ Λ) : ℝ)-1)^2 * rho witness ^ Module.finrank ℚ K < 1 := by
  rw [index,degree]
  norm_num
  constructor <;> nlinarith [product_bound]

end
end GaussianField
