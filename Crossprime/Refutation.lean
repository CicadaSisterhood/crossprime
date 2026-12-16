import Crossprime.Statement
import Crossprime.Normalization

namespace Crossprime
namespace SqrtTwo
-- Use the coordinate algebra for the diagonal map. The rational algebra
-- from NumberField agrees by uniqueness (see not_numberClaim).
attribute [local instance high] QuadraticAlgebra.instAlgebra

theorem v_at : AtPrime (algebraMap O K) primeTwo v :=
  ⟨primeTwo.isNonarchimedean_adicAbv base_gt,
    fun x => primeTwo.adicAbv_coe_lt_one_iff base_gt x⟩

abbrev S := ({primeTwo} : Finset (IsDedekindDomain.HeightOneSpectrum O))

theorem counterexample (A : ↥S → AbsoluteValue K ℝ)
    (h : ∀ i, AtPrime (algebraMap O K) i.val (A i)) :
    ¬ Factors (F := ℚ) A diagonal := by
  let i : ↥S := ⟨primeTwo, Finset.mem_singleton_self _⟩
  have small : A i 2 < 1 := by
    simpa using ((h i).2 (2 : O)).mpr two_mem
  intro hf
  obtain ⟨c, _, hc⟩ := (factors_iff_similar (F := ℚ) A diagonal).mp hf i
  have one := hc 1
  rw [diagonal_one, map_one, mul_one] at one
  have eq := hc t
  rw [diagonal_t, map_mul, ← one, one_mul] at eq
  exact small.ne (mul_right_cancel₀ ((A i).pos_iff.mpr t_ne).ne' (eq.trans (one_mul _).symm))

/-- The specific representative extending the usual 2-adic norm (see v_rat). -/
theorem normalized_counterexample : ¬ Factors (F := ℚ) (fun _ : ↥S => v) diagonal := by
  apply counterexample
  intro i
  rw [Finset.mem_singleton.mp i.property]
  exact v_at

theorem not_numberClaim : ¬ NumberClaim := by
  intro h
  let A : ↥S → AbsoluteValue K ℝ := fun _ => v
  have ha : ∀ i, AtPrime (algebraMap O K) i.val (A i) := by
    intro i
    change AtPrime _ _ v
    rw [Finset.mem_singleton.mp i.property]
    exact v_at
  apply counterexample A ha
  have claim : Claim ℚ (algebraMap O K) := by
    convert h K using 1
    all_goals exact Subsingleton.elim _ _
  exact claim S A ha diagonal

end SqrtTwo

theorem not_proposition31 : ¬ Proposition31 := fun h => SqrtTwo.not_numberClaim h.1

end Crossprime
