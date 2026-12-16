import Mathlib

namespace Crossprime.SqrtTwo
noncomputable section

abbrev K := QuadraticAlgebra ℚ 2 0

scoped instance nonsquare : Fact (∀ r : ℚ, r ^ 2 ≠ 2 + 0 * r) := by
  constructor
  intro r h
  simp only [zero_mul, add_zero] at h
  have hr : (r : ℝ)^2 = 2 := by exact_mod_cast h
  apply irrational_sqrt_two.ne_rat |r|
  rw [Rat.cast_abs, ← Real.sqrt_sq_eq_abs, hr]

scoped instance numberField : NumberField K where
  to_charZero := inferInstance
  to_finiteDimensional := by
    unfold FiniteDimensional
    convert Module.Finite.of_basis (QuadraticAlgebra.basis (2 : ℚ) 0) using 1
    all_goals exact Subsingleton.elim _ _

theorem degree : Module.finrank ℚ K = 2 := QuadraticAlgebra.finrank_eq_two 2 0

def t : K := QuadraticAlgebra.omega

theorem t_sq : t ^ 2 = 2 := by
  rw [pow_two, t, QuadraticAlgebra.omega_mul_omega_eq_mk]
  rw [show (2 : K) = 1 + 1 by norm_num]
  apply QuadraticAlgebra.ext
  · change (2 : ℚ) = 1 + 1
    norm_num
  · change (0 : ℚ) = 0 + 0
    norm_num

theorem t_ne : t ≠ 0 := by
  intro h
  have := t_sq
  rw [h] at this
  norm_num at this

def diagonal : K ≃ₗ[ℚ] K where
  toFun x := ⟨x.re, 2 * x.im⟩
  invFun x := ⟨x.re, x.im / 2⟩
  left_inv x := by ext <;> simp
  right_inv x := by ext <;> simp; ring
  map_add' x y := by ext <;> simp [mul_add]
  map_smul' c x := by ext <;> simp; ring

theorem diagonal_one : diagonal 1 = 1 := by
  refine QuadraticAlgebra.ext rfl ?_
  exact mul_zero (2 : ℚ)

theorem diagonal_t : diagonal t = 2 * t := by
  rw [two_mul]
  ext <;> norm_num [diagonal, t]

end
end Crossprime.SqrtTwo
