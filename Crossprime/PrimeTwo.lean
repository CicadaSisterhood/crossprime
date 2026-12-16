import Crossprime.SqrtTwo

namespace Crossprime.SqrtTwo
open NumberField IsDedekindDomain
noncomputable section

abbrev O := RingOfIntegers K

def T : O := ⟨t, IsIntegral.of_pow (n := 2) (by decide) (by
  rw [t_sq]
  simpa using (isIntegral_algebraMap : IsIntegral ℤ (algebraMap ℤ K 2)))⟩

theorem T_sq : T ^ 2 = 2 := by
  apply (IsFractionRing.injective O K)
  rw [map_pow, map_ofNat]
  exact t_sq

def P : Ideal O := Ideal.span {T}

theorem P_sq : P ^ 2 = Ideal.span {(2 : O)} := by
  rw [P, Ideal.span_singleton_pow, T_sq]

theorem norm_P : Ideal.absNorm P = 2 := by
  have h : Algebra.norm ℤ (2 : O) = 4 := by
    apply Int.cast_injective (α := ℚ)
    rw [Algebra.coe_norm_int]
    have h2 : ((2 : O) : K) = algebraMap ℚ K 2 := by
      change algebraMap O K 2 = _
      rw [map_ofNat, map_ofNat]
    rw [h2, Algebra.norm_algebraMap]
    convert (show (2 : ℚ) ^ 2 = (↑(4 : ℤ) : ℚ) by norm_num) using 2
    convert degree using 2
    all_goals exact Subsingleton.elim _ _
  have e := congrArg Ideal.absNorm P_sq
  rw [map_pow, Ideal.absNorm_span_singleton, h] at e
  norm_num at e
  nlinarith

def primeTwo : HeightOneSpectrum O :=
  ⟨P, Ideal.isPrime_of_irreducible_absNorm (by
    rw [norm_P, Nat.irreducible_iff_prime, ← Nat.prime_iff]
    exact Nat.prime_two), by
      intro h
      have := norm_P
      rw [Ideal.absNorm_eq_zero_iff.mpr h] at this
      contradiction⟩

theorem two_mem : (2 : O) ∈ P := by
  rw [← T_sq]
  exact Ideal.pow_mem_of_mem P (Ideal.subset_span (Set.mem_singleton T)) 2 (by decide)

theorem unique_above_two (Q : Ideal O) (hq : Q.IsPrime) (h : (2 : O) ∈ Q) :
    P = Q := by
  apply (primeTwo.isPrime.isMaximal primeTwo.ne_bot).eq_of_le hq.ne_top
  change Ideal.span {T} ≤ Q
  exact (Ideal.span_singleton_le_iff_mem Q).mpr (hq.mem_of_pow_mem 2 (by rwa [T_sq]))

end
end Crossprime.SqrtTwo
