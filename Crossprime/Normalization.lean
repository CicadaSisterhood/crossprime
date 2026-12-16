import Crossprime.PrimeTwo

namespace Crossprime.SqrtTwo
open IsDedekindDomain
open scoped NNReal
noncomputable section

theorem base_gt : 1 < NNReal.sqrt 2 := by
  rw [← NNReal.sqrt_one, NNReal.sqrt_lt_sqrt]
  norm_num

def v : AbsoluteValue K ℝ := primeTwo.adicAbv base_gt

theorem v_t : v t = (Real.sqrt 2)⁻¹ := by
  change primeTwo.adicAbv base_gt (algebraMap O K T) = _
  rw [HeightOneSpectrum.adicAbv_of_algebraMap]
  have hn : T ≠ 0 := fun h => t_ne (congrArg (algebraMap O K) h)
  change (↑(WithZeroMulInt.toNNReal (ne_zero_of_lt base_gt) (primeTwo.intValuation T)) : ℝ) = _
  rw [primeTwo.intValuation_singleton hn rfl]
  rw [WithZeroMulInt.toNNReal_neg_apply _ (by simp)]
  change ((NNReal.sqrt 2 ^ (-1 : ℤ) : ℝ≥0) : ℝ) = _
  simp

theorem v_two : v 2 = 1 / 2 := by
  rw [← t_sq, map_pow, v_t, inv_pow, Real.sq_sqrt (by norm_num), one_div]

theorem v_nat (n : ℕ) : v n = (padicNorm 2 n : ℝ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hz : n = 0
    · simp [hz, padicNorm.zero]
    by_cases hd : 2 ∣ n
    · obtain ⟨m, rfl⟩ := hd
      have hm := ih m (by omega)
      have hp : padicNorm 2 2 = 1 / 2 := by
        simpa using (padicNorm.padicNorm_p_of_prime (p := 2))
      rw [Nat.cast_mul, Nat.cast_mul, map_mul, padicNorm.mul, Rat.cast_mul, hm]
      rw [Nat.cast_ofNat, Nat.cast_ofNat, v_two, hp]
      norm_num
    · rw [(padicNorm.nat_eq_one_iff (p := 2) n).mpr hd, Rat.cast_one]
      have hn : (n : O) ∉ primeTwo.asIdeal := by
        intro h
        obtain ⟨m, he⟩ := Nat.not_even_iff_odd.mp (fun e => hd (even_iff_two_dvd.mp e))
        rw [he, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one] at h
        have hh := primeTwo.asIdeal.sub_mem h (primeTwo.asIdeal.mul_mem_right (m : O) two_mem)
        rw [add_sub_cancel_left] at hh
        exact primeTwo.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr hh)
      simpa [v] using (primeTwo.adicAbv_coe_eq_one_iff (K := K) base_gt (n : O)).mpr hn

theorem v_rat (q : ℚ) : v q = (padicNorm 2 q : ℝ) := by
  have hi (z : ℤ) : v z = (padicNorm 2 z : ℝ) := by
    obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg z
    · simpa using v_nat n
    · simpa [padicNorm.neg] using v_nat n
  conv => rhs; rw [← Rat.num_div_den q, padicNorm.div]
  rw [Rat.cast_div, Rat.cast_def, map_div₀, hi, v_nat]

end
end Crossprime.SqrtTwo
