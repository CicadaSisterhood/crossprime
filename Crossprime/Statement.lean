import Crossprime.Factorization

namespace Crossprime
open IsDedekindDomain NumberField

/-- The center of the non-Archimedean absolute value on the ring of integers.
Positive rescalings give the same test. -/
def AtPrime {R K : Type*} [CommRing R] [Field K] (j : R →+* K)
    (p : HeightOneSpectrum R) (v : AbsoluteValue K ℝ) : Prop :=
  IsNonarchimedean v ∧ ∀ x, v (j x) < 1 ↔ x ∈ p.asIdeal

/-- Proposition 3.1 for a given base and ring of integers, with all
representatives of the specified finite places. -/
def Claim (F : Type*) {K R : Type*} [Field F] [Field K] [Algebra F K]
    [CommRing R] (j : R →+* K) : Prop :=
  ∀ (S : Finset (HeightOneSpectrum R)) (A : ↥S → AbsoluteValue K ℝ),
    (∀ i, AtPrime j i.val (A i)) → ∀ r : K ≃ₗ[F] K, Factors A r

def NumberClaim : Prop :=
  ∀ (K : Type) [Field K] [NumberField K], Claim ℚ (algebraMap (RingOfIntegers K) K)

def FunctionClaim : Prop :=
  ∀ (k K : Type) [Field k] [Finite k] [Field K] [Algebra (RatFunc k) K]
    [FunctionField k K] [Algebra (Polynomial k) K] [IsScalarTower (Polynomial k) (RatFunc k) K],
    Claim (RatFunc k) (FunctionField.ringOfIntegers k K).val.toRingHom

def Proposition31 : Prop := NumberClaim ∧ FunctionClaim

theorem factors_congr {F K ι : Type*} [Field F] [Field K] [Algebra F K]
    {A B : ι → AbsoluteValue K ℝ} (h : ∀ i, (A i).IsEquiv (B i)) (r : K ≃ₗ[F] K) :
    Factors A r ↔ Factors B r := by
  have e (i : ι) (x y : K) : A i x = A i y ↔ B i x = B i y := by
    rw [le_antisymm_iff, le_antisymm_iff, h i x y, h i y x]
  simp only [Factors, IsFactorization, e]

end Crossprime
