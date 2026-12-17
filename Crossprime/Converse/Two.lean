import Crossprime.Converse.Hydra
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

local notation "p2" => padicNorm 2
local notation "s2" => Real.sqrt 2

private theorem castQ (a : ℚ) : algebraMap ℚ K a = (a:K) := by
  simpa only [Rat.cast_id] using (map_ratCast (algebraMap ℚ K) a)

theorem weighted (a b : ℚ) :
    v (pair a b) = max (p2 a : ℝ) ((p2 b : ℝ)/s2) := by
  by_cases ha : a = 0
  · subst a
    rw [repr,map_zero,zero_add,map_mul,v_t]
    simp only [castQ]
    rw [v_rat,padicNorm.zero,Rat.cast_zero,div_eq_mul_inv,
      max_eq_right (mul_nonneg (by exact_mod_cast padicNorm.nonneg _)
        (by positivity))]
  rw [repr, v_at.1.add_eq_max_of_ne]
  · rw [map_mul,v_t]
    simp only [castQ]
    rw [v_rat,v_rat,div_eq_mul_inv]
  · rw [map_mul,v_t]
    simp only [castQ]
    rw [v_rat,v_rat,← div_eq_mul_inv]
    intro he
    apply irrational_sqrt_two.ne_rat (p2 b / p2 a)
    rw [Rat.cast_div, eq_div_iff (by exact_mod_cast padicNorm.nonzero ha)]
    exact (mul_comm _ _).trans ((eq_div_iff (by positivity : s2 ≠ 0)).mp he)

private theorem p2three : p2 3 = 1 := by
  simpa using padicNorm.padicNorm_of_prime_of_ne (p := 2) (q := 3) (by decide)

private theorem p2two : p2 2 = 1/2 := by
  simpa [one_div] using padicNorm.padicNorm_p_of_prime (p := 2)

private theorem p2six : p2 6 = 1/2 := by
  rw [show (6:ℚ) = 3*2 by norm_num, padicNorm.mul,p2three,p2two,one_mul]

theorem expansion_bound (x : K) : v (R x) ≤ s2 * v x := by
  obtain ⟨a,b⟩ := x
  change v (pair (6*b) (3*a/2+3*b)) ≤ s2 * v (pair a b)
  rw [weighted,weighted,padicNorm.mul,p2six]
  have hs : 0 < s2 := by positivity
  have hb : 0 ≤ (p2 b : ℝ) := by exact_mod_cast padicNorm.nonneg _
  have hmax := mul_le_mul_of_nonneg_left (le_max_right (p2 a : ℝ) ((p2 b : ℝ)/s2)) hs.le
  rw [mul_div_cancel₀ _ hs.ne'] at hmax
  apply max_le
  · push_cast; linarith
  · rw [div_le_iff₀ hs, mul_comm s2, mul_assoc, Real.mul_self_sqrt (by norm_num)]
    have h : (p2 (3*a/2+3*b) : ℝ) ≤
        max (p2 (3*a/2) : ℝ) (p2 (3*b) : ℝ) := by
      exact_mod_cast padicNorm.nonarchimedean
    apply h.trans
    rw [padicNorm.div,padicNorm.mul,padicNorm.mul,p2three,p2two]
    push_cast
    have hl := le_max_left (p2 a : ℝ) ((p2 b : ℝ)/s2)
    have hr := le_max_right (p2 a : ℝ) ((p2 b : ℝ)/s2)
    have hu : s2 ≤ 2 := by nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    have hlow := div_le_div_of_nonneg_left hb hs hu
    apply max_le <;> linarith

theorem expansion_one : v (R 1) = s2 := by
  change v (pair (6*0) (3*1/2+3*0)) = _
  rw [weighted]
  simp only [mul_zero,mul_one,add_zero,padicNorm.zero,Rat.cast_zero,
    padicNorm.div,p2three,p2two]
  push_cast
  rw [max_eq_right (by positivity),div_eq_iff (by positivity),Real.mul_self_sqrt (by norm_num)]
  norm_num

theorem neutral : v (R t) = v t := by
  change v (pair (6*1) (3*0/2+3*1)) = _
  rw [weighted,v_t]
  simp only [mul_one,mul_zero,zero_div,zero_add,p2three,p2six]
  push_cast
  rw [max_eq_right,one_div]
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]

theorem inverse_escape : 1 < v (R.symm 1) := by
  change 1 < v (pair ((2*0-1)/3) (1/6))
  rw [weighted]
  apply lt_max_of_lt_right
  rw [padicNorm.div,padicNorm.one,p2six]
  push_cast
  rw [lt_div_iff₀ (by positivity)]
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
