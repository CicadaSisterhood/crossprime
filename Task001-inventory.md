# Appendix A · Checked Lean inventory

[Feasibility report](Task001.md) · Lean 4.29.0, x86_64 Linux, commit 98dc76e3c0a9b856c9b98726b713fb04fab16740. The workspace has no Lean manifest. The installed environment at ~/Research/Lean-v4.29.0 pins mathlib v4.29.0 at 8a178386ffc0f5fef0b77738bb5449d50efeea95. Its checkout HEAD matched. I ran lean on a temporary file using LEAN_PATH set to the existing package build directories. Exit status 0. No Lake update or project build.

**Import for every entry below** — `import Mathlib` suffices on this revision. This is the tested import, without a minimal-import claim. The following source locations help narrow imports later. The transcript gives the exact pretty-printed signatures, including instance requirements. Lean prints ⋯ for some proof terms. Braces denote inferred arguments, brackets denote instance search. The final local instance is conditional on a Fact supplied as a variable. It tests compatibility only. Q2 in this probe denotes a quadratic field model, never the 2-adic completion.

| Area and source modules under Mathlib | Use and limitations |
|---|---|
| NumberTheory.NumberField.Basic, NumberTheory.FunctionField | Distinct branches. FunctionField abbreviates finite dimension, so require finiteness of the constants separately. Its integers require a compatible polynomial algebra. |
| RingTheory.Ideal.GoingUp, RingTheory.DedekindDomain.AdicValuation | Lying over supplies existence under the printed hypotheses. Neither generator nor uniqueness follows from existence alone. Generic adicAbv takes a base greater than one and a fraction field. |
| NumberTheory.NumberField.Completion.FinitePlace, Analysis.AbsoluteValue.Equivalence | Number-field representative and prime correspondence, comparisons by inequalities or positive powers. The equivalence theorem does not compute a scaling exponent. |
| Algebra.QuadraticAlgebra.Defs and Basic | Coordinates, basis, finite module and conditional field. Fact requires exclusion of all rational roots. Direct inference of the NumberField finite-dimensional field failed. Unfolding and converting via uniqueness of the rational module succeeded below. |
| NumberTheory.NumberField.Norm, RingTheory.Ideal.Norm.AbsNorm | Convert an integer norm to a rational field norm, then show primality via irreducible ideal norm. The converse of this sufficient test is unnecessary. |
| Algebra.Module.Equiv.Basic and the linear equivalence API | smulOfUnit initially acts over K. The checked composition below restricts to F. Isometry, Dilation and LinearIsometryEquiv use metric or norm instances. Explicit indexed absolute values avoid changing these instances. |
| Ramification and p-adic checks below | Ideal indices are definitions. padicNorm returns a rational. No single verified declaration here builds the requested normalized extension or computes these indices for this field. The proposed bridge is in the report. |

## Temporary probe

```lean
import Mathlib
#check NumberField
#check FiniteDimensional
#check FunctionField
#check RatFunc
#check NumberField.RingOfIntegers
#check FunctionField.ringOfIntegers
#check IsDedekindDomain.HeightOneSpectrum.mk
#check Ideal.LiesOver
#check Ideal.exists_maximal_ideal_liesOver_of_isIntegral
#check Ideal.mem_of_liesOver
#check Ideal.ne_bot_of_liesOver_of_ne_bot
#check Ideal.ramificationIdx
#check Ideal.inertiaDeg
#check IsDedekindDomain.HeightOneSpectrum.valuation
#check IsDedekindDomain.HeightOneSpectrum.adicAbv
#check NumberField.FinitePlace
#check NumberField.FinitePlace.mk
#check NumberField.FinitePlace.mk_apply
#check NumberField.FinitePlace.norm_lt_one_iff_mem
#check NumberField.FinitePlace.equivHeightOneSpectrum
#check NumberField.HeightOneSpectrum.adicAbv
#check NumberField.HeightOneSpectrum.isNonarchimedean_adicAbv
#check AbsoluteValue
#check AbsoluteValue.pos_iff
#check map_mul
#check map_one
#check map_inv₀
#check mul_right_cancel₀
#check mul_inv_cancel₀
#check Isometry
#check Dilation
#check LinearIsometryEquiv
#check LinearEquiv.smulOfUnit
#check LinearEquiv.restrictScalars
#check LinearEquiv.trans
#check LinearEquiv.map_ne_zero_iff
#check Units.mk0
#check QuadraticAlgebra.mk
#check QuadraticAlgebra.ext
#check QuadraticAlgebra.omega
#check QuadraticAlgebra.omega_mul_omega_eq_mk
#check QuadraticAlgebra.basis
#check QuadraticAlgebra.finrank_eq_two
#check QuadraticAlgebra.linearEquivTuple
#check irrational_sqrt_two
#check Real.sqrt_sq_eq_abs
#check padicNorm
#check padicNorm.eq_zpow_of_nonzero
#check padicNorm.padicNorm_p_of_prime
#check Ideal.absNorm_span_singleton
#check Algebra.norm_eq_matrix_det
#check IsDedekindDomain.HeightOneSpectrum.adicAbv_coe_lt_one_iff
#check AbsoluteValue.IsEquiv
#check AbsoluteValue.isEquiv_iff_exists_rpow_eq
#check AbsoluteValue.isEquiv_iff_lt_one_iff
#check subsingleton_rat_module
#check Module.Finite.of_basis
#check Ideal.span_singleton_pow
#check Ideal.IsPrime.mem_of_pow_mem
#check IsIntegral.of_pow
#check Algebra.norm_algebraMap
#check Ideal.absNorm
#check LinearEquiv.ofBijective
#check LinearEquiv.injective
#check map_sub
#check Real.mul_rpow
section
variable {F K : Type*} [Field F] [Field K] [Algebra F K]
variable (r : K ≃ₗ[F] K) (a : K) (ha : a ≠ 0)
#check r.trans ((LinearEquiv.smulOfUnit (M := K) (Units.mk0 a ha)⁻¹).restrictScalars F)
end
abbrev Q2 := QuadraticAlgebra ℚ 2 0
variable [Fact (∀ r : ℚ, r ^ 2 ≠ 2 + 0 * r)]
#synth Field Q2
#synth CharZero Q2
#synth Module.Finite ℚ Q2
local instance : NumberField Q2 where
  to_charZero := inferInstance
  to_finiteDimensional := by
    unfold FiniteDimensional
    convert Module.Finite.of_basis (QuadraticAlgebra.basis (2 : ℚ) 0) using 1
    all_goals exact Subsingleton.elim _ _
#synth IsDedekindDomain (NumberField.RingOfIntegers Q2)
#check Algebra.coe_norm_int
#check QuadraticAlgebra.instField
#check QuadraticAlgebra.instFinite
#check QuadraticAlgebra.instCharZero
#check NumberField.RingOfIntegers.instIsDedekindDomain
#check Ideal.isPrime_of_prime
#check Ideal.isPrime_iff
#check Ideal.absNorm_eq_one_iff
#check Ideal.absNorm_eq_zero_iff
#check Nat.prime_two
#check Nat.prime_iff
#check Ideal.isPrime_of_irreducible_absNorm
#check Nat.irreducible_iff_prime
#check IsDedekindDomain.HeightOneSpectrum.intValuation_singleton
#check IsDedekindDomain.HeightOneSpectrum.adicAbv_of_algebraMap
#check IsDedekindDomain.HeightOneSpectrum.isNonarchimedean_adicAbv
#check Ideal.IsPrime.isMaximal
#check Ideal.span_singleton_prime
#check NumberField.HeightOneSpectrum.adicAbv_def
#check Rat.cast_abs
#check Irrational.ne_rat
#check FunctionField.ringOfIntegers
#check Ideal.IsMaximal.eq_of_le
#check Ideal.span_singleton_le_iff_mem
#check map_pow
#check AbsoluteValue.nonneg

```

## Lean output in probe order

```text
NumberField.{u_1} (K : Type u_1) [Field K] : Prop
FiniteDimensional.{u_1, u_2} (K : Type u_1) (V : Type u_2) [DivisionRing K] [AddCommGroup V] [Module K V] : Prop
FunctionField.{u_1, u_2} (Fq : Type u_1) (F : Type u_2) [Field Fq] [Field F] [Algebra (RatFunc Fq) F] : Prop
RatFunc.{u} (K : Type u) [CommRing K] : Type u
NumberField.RingOfIntegers.{u_1} (K : Type u_1) [Field K] : Type u_1
FunctionField.ringOfIntegers.{u_1, u_2} (Fq : Type u_1) (F : Type u_2) [Field Fq] [Field F]
  [Algebra (Polynomial Fq) F] : Subalgebra (Polynomial Fq) F
IsDedekindDomain.HeightOneSpectrum.mk.{u_1} {R : Type u_1} [CommRing R] (asIdeal : Ideal R) (isPrime : asIdeal.IsPrime)
  (ne_bot : asIdeal ≠ ⊥) : IsDedekindDomain.HeightOneSpectrum R
Ideal.LiesOver.{u_2, u_3} {A : Type u_2} [CommSemiring A] {B : Type u_3} [Semiring B] [Algebra A B] (P : Ideal B)
  (p : Ideal A) : Prop
Ideal.exists_maximal_ideal_liesOver_of_isIntegral.{u_1, u_2} {R : Type u_1} [CommRing R] {S : Type u_2} [CommRing S]
  [Algebra R S] [Algebra.IsIntegral R S] [FaithfulSMul R S] (P : Ideal R) [P.IsMaximal] :
  ∃ Q, Q.IsMaximal ∧ Q.LiesOver P
Ideal.mem_of_liesOver.{u_2, u_3} {A : Type u_2} [CommSemiring A] {B : Type u_3} [Semiring B] [Algebra A B] (P : Ideal B)
  (p : Ideal A) [P.LiesOver p] (x : A) : x ∈ p ↔ (algebraMap A B) x ∈ P
Ideal.ne_bot_of_liesOver_of_ne_bot.{u_2, u_3} {A : Type u_2} {B : Type u_3} [CommRing A] [IsDomain A] [Ring B]
  [Nontrivial B] [Algebra A B] [Module.IsTorsionFree A B] {p : Ideal A} (hp : p ≠ ⊥) (P : Ideal B) [P.LiesOver p] :
  P ≠ ⊥
Ideal.ramificationIdx.{u, v} {R : Type u} [CommRing R] {S : Type v} [CommRing S] [Algebra R S] (p : Ideal R)
  (P : Ideal S) : ℕ
Ideal.inertiaDeg.{u, v} {R : Type u} [CommRing R] {S : Type v} [CommRing S] [Algebra R S] (p : Ideal R) (P : Ideal S) :
  ℕ
IsDedekindDomain.HeightOneSpectrum.valuation.{u_1, u_2} {R : Type u_1} [CommRing R] [IsDedekindDomain R] (K : Type u_2)
  [Field K] [Algebra R K] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) :
  Valuation K (WithZero (Multiplicative ℤ))
IsDedekindDomain.HeightOneSpectrum.adicAbv.{u_1, u_2} {R : Type u_1} [CommRing R] [IsDedekindDomain R] {K : Type u_2}
  [Field K] [Algebra R K] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) {b : NNReal} (hb : 1 < b) :
  AbsoluteValue K ℝ
NumberField.FinitePlace.{u_3} (K : Type u_3) [Field K] [NumberField K] : Type u_3
NumberField.FinitePlace.mk.{u_1} {K : Type u_1} [Field K] [NumberField K]
  (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K)) : NumberField.FinitePlace K
NumberField.FinitePlace.mk_apply.{u_1} {K : Type u_1} [Field K] [NumberField K]
  (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K)) (x : K) :
  (NumberField.FinitePlace.mk v) x = ‖(NumberField.FinitePlace.embedding v) x‖
NumberField.FinitePlace.norm_lt_one_iff_mem.{u_1, u_2} (K : Type u_1) [Field K] {R : Type u_2} [CommRing R]
  [Algebra R K] [IsDedekindDomain R] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) [Module.Finite ℤ R]
  [Module.Free ℤ R] (x : R) : ‖(NumberField.FinitePlace.embedding v) ((algebraMap R K) x)‖ < 1 ↔ x ∈ v.asIdeal
NumberField.FinitePlace.equivHeightOneSpectrum.{u_1} {K : Type u_1} [Field K] [NumberField K] :
  NumberField.FinitePlace K ≃ IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K)
NumberField.HeightOneSpectrum.adicAbv.{u_1, u_2} (K : Type u_1) [Field K] {R : Type u_2} [CommRing R] [Algebra R K]
  [IsDedekindDomain R] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) [Module.Finite ℤ R]
  [Module.Free ℤ R] : AbsoluteValue K ℝ
NumberField.HeightOneSpectrum.isNonarchimedean_adicAbv.{u_1, u_2} (K : Type u_1) [Field K] {R : Type u_2} [CommRing R]
  [Algebra R K] [IsDedekindDomain R] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) [Module.Finite ℤ R]
  [Module.Free ℤ R] : IsNonarchimedean ⇑(NumberField.HeightOneSpectrum.adicAbv K v)
AbsoluteValue.{u_5, u_6} (R : Type u_5) (S : Type u_6) [Semiring R] [Semiring S] [PartialOrder S] : Type (max u_5 u_6)
AbsoluteValue.pos_iff.{u_5, u_6} {R : Type u_5} {S : Type u_6} [Semiring R] [Semiring S] [PartialOrder S]
  (abv : AbsoluteValue R S) {x : R} : 0 < abv x ↔ x ≠ 0
map_mul.{u_4, u_5, u_9} {M : Type u_4} {N : Type u_5} {F : Type u_9} [Mul M] [Mul N] [FunLike F M N] [MulHomClass F M N]
  (f : F) (x y : M) : f (x * y) = f x * f y
map_one.{u_4, u_5, u_9} {M : Type u_4} {N : Type u_5} {F : Type u_9} [One M] [One N] [FunLike F M N] [OneHomClass F M N]
  (f : F) : f 1 = 1
map_inv₀.{u_3, u_5, u_6} {G₀ : Type u_3} {G₀' : Type u_5} {F : Type u_6} [GroupWithZero G₀] [GroupWithZero G₀']
  [FunLike F G₀ G₀'] [MonoidWithZeroHomClass F G₀ G₀'] (f : F) (a : G₀) : f a⁻¹ = (f a)⁻¹
mul_right_cancel₀.{u_1} {M₀ : Type u_1} [Mul M₀] [Zero M₀] [IsRightCancelMulZero M₀] {a b c : M₀} (hb : b ≠ 0)
  (h : a * b = c * b) : a = c
mul_inv_cancel₀.{u} {G₀ : Type u} [GroupWithZero G₀] {a : G₀} (h : a ≠ 0) : a * a⁻¹ = 1
Isometry.{u, v} {α : Type u} {β : Type v} [PseudoEMetricSpace α] [PseudoEMetricSpace β] (f : α → β) : Prop
Dilation.{u_1, u_2} (α : Type u_1) (β : Type u_2) [PseudoEMetricSpace α] [PseudoEMetricSpace β] : Type (max u_1 u_2)
LinearIsometryEquiv.{u_1, u_2, u_11, u_12} {R : Type u_1} {R₂ : Type u_2} [Semiring R] [Semiring R₂] (σ₁₂ : R →+* R₂)
  {σ₂₁ : R₂ →+* R} [RingHomInvPair σ₁₂ σ₂₁] [RingHomInvPair σ₂₁ σ₁₂] (E : Type u_11) (E₂ : Type u_12)
  [SeminormedAddCommGroup E] [SeminormedAddCommGroup E₂] [Module R E] [Module R₂ E₂] : Type (max u_11 u_12)
LinearEquiv.smulOfUnit.{u_1, u_5} {R : Type u_1} {M : Type u_5} [CommSemiring R] [AddCommMonoid M] [Module R M]
  (a : Rˣ) : M ≃ₗ[R] M
LinearEquiv.restrictScalars.{u_1, u_4, u_5, u_7} (R : Type u_1) {S : Type u_4} {M : Type u_5} {M₂ : Type u_7}
  [Semiring R] [Semiring S] [AddCommMonoid M] [AddCommMonoid M₂] [Module R M] [Module R M₂] [Module S M] [Module S M₂]
  [LinearMap.CompatibleSMul M M₂ R S] (f : M ≃ₗ[S] M₂) : M ≃ₗ[R] M₂
LinearEquiv.trans.{u_2, u_3, u_4, u_8, u_9, u_10} {R₁ : Type u_2} {R₂ : Type u_3} {R₃ : Type u_4} {M₁ : Type u_8}
  {M₂ : Type u_9} {M₃ : Type u_10} [Semiring R₁] [Semiring R₂] [Semiring R₃] [AddCommMonoid M₁] [AddCommMonoid M₂]
  [AddCommMonoid M₃] {module_M₁ : Module R₁ M₁} {module_M₂ : Module R₂ M₂} {module_M₃ : Module R₃ M₃} {σ₁₂ : R₁ →+* R₂}
  {σ₂₁ : R₂ →+* R₁} {σ₁₃ : R₁ →+* R₃} {σ₃₁ : R₃ →+* R₁} {σ₂₃ : R₂ →+* R₃} {σ₃₂ : R₃ →+* R₂}
  [RingHomCompTriple σ₁₂ σ₂₃ σ₁₃] [RingHomCompTriple σ₃₂ σ₂₁ σ₃₁] {re₁₂ : RingHomInvPair σ₁₂ σ₂₁}
  {re₂₃ : RingHomInvPair σ₂₃ σ₃₂} [RingHomInvPair σ₁₃ σ₃₁] {re₂₁ : RingHomInvPair σ₂₁ σ₁₂}
  {re₃₂ : RingHomInvPair σ₃₂ σ₂₃} [RingHomInvPair σ₃₁ σ₁₃] (e₁₂ : M₁ ≃ₛₗ[σ₁₂] M₂) (e₂₃ : M₂ ≃ₛₗ[σ₂₃] M₃) :
  M₁ ≃ₛₗ[σ₁₃] M₃
LinearEquiv.map_ne_zero_iff.{u_1, u_6, u_7, u_9} {R : Type u_1} {S : Type u_6} {M : Type u_7} {M₂ : Type u_9}
  [Semiring R] [Semiring S] [AddCommMonoid M] [AddCommMonoid M₂] {module_M : Module R M} {module_S_M₂ : Module S M₂}
  {σ : R →+* S} {σ' : S →+* R} {re₁ : RingHomInvPair σ σ'} {re₂ : RingHomInvPair σ' σ} (e : M ≃ₛₗ[σ] M₂) {x : M} :
  e x ≠ 0 ↔ x ≠ 0
Units.mk0.{u_3} {G₀ : Type u_3} [GroupWithZero G₀] (a : G₀) (ha : a ≠ 0) : G₀ˣ
QuadraticAlgebra.mk.{u} {R : Type u} {a b : R} (re im : R) : QuadraticAlgebra R a b
QuadraticAlgebra.ext.{u} {R : Type u} {a b : R} {x y : QuadraticAlgebra R a b} (re : x.re = y.re) (im : x.im = y.im) :
  x = y
QuadraticAlgebra.omega.{u_1} {R : Type u_1} {a b : R} [Zero R] [One R] : QuadraticAlgebra R a b
QuadraticAlgebra.omega_mul_omega_eq_mk.{u_1} {R : Type u_1} {a b : R} [CommSemiring R] :
  QuadraticAlgebra.omega * QuadraticAlgebra.omega = { re := a, im := b }
QuadraticAlgebra.basis.{u_1} {R : Type u_1} (a b : R) [Semiring R] : Module.Basis (Fin 2) R (QuadraticAlgebra R a b)
QuadraticAlgebra.finrank_eq_two.{u_1} {R : Type u_1} (a b : R) [Semiring R] [StrongRankCondition R] :
  Module.finrank R (QuadraticAlgebra R a b) = 2
QuadraticAlgebra.linearEquivTuple.{u_1} {R : Type u_1} (a b : R) [Semiring R] : QuadraticAlgebra R a b ≃ₗ[R] Fin 2 → R
irrational_sqrt_two : Irrational √2
Real.sqrt_sq_eq_abs (x : ℝ) : √(x ^ 2) = |x|
padicNorm (p : ℕ) (q : ℚ) : ℚ
padicNorm.eq_zpow_of_nonzero {p : ℕ} {q : ℚ} (hq : q ≠ 0) : padicNorm p q = ↑p ^ (-padicValRat p q)
padicNorm.padicNorm_p_of_prime {p : ℕ} [Fact (Nat.Prime p)] : padicNorm p ↑p = (↑p)⁻¹
Ideal.absNorm_span_singleton.{u_1} {S : Type u_1} [CommRing S] [Nontrivial S] [IsDedekindDomain S] [Module.Free ℤ S]
  [Module.Finite ℤ S] (r : S) : Ideal.absNorm (Ideal.span {r}) = ((Algebra.norm ℤ) r).natAbs
Algebra.norm_eq_matrix_det.{w, u_1, u_2} {R : Type u_1} {S : Type u_2} [CommRing R] [Ring S] [Algebra R S] {ι : Type w}
  [Fintype ι] [DecidableEq ι] (b : Module.Basis ι R S) (s : S) : (Algebra.norm R) s = ((Algebra.leftMulMatrix b) s).det
IsDedekindDomain.HeightOneSpectrum.adicAbv_coe_lt_one_iff.{u_1, u_2} {R : Type u_1} [CommRing R] [IsDedekindDomain R]
  {K : Type u_2} [Field K] [Algebra R K] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) {b : NNReal}
  (hb : 1 < b) (r : R) : (v.adicAbv hb) ((algebraMap R K) r) < 1 ↔ r ∈ v.asIdeal
AbsoluteValue.IsEquiv.{u_1, u_2} {R : Type u_1} [Semiring R] {S : Type u_2} [Semiring S] [PartialOrder S]
  (v w : AbsoluteValue R S) : Prop
AbsoluteValue.isEquiv_iff_exists_rpow_eq.{u_1} {F : Type u_1} [Field F] {v w : AbsoluteValue F ℝ} :
  v.IsEquiv w ↔ ∃ c, 0 < c ∧ (fun x => v x ^ c) = ⇑w
AbsoluteValue.isEquiv_iff_lt_one_iff.{u_1, u_2} {R : Type u_1} {S : Type u_2} [Field R] [Semifield S] [LinearOrder S]
  {v w : AbsoluteValue R S} [IsStrictOrderedRing S] : v.IsEquiv w ↔ ∀ (x : R), v x < 1 ↔ w x < 1
subsingleton_rat_module.{u_3} (E : Type u_3) [AddCommGroup E] : Subsingleton (Module ℚ E)
Module.Finite.of_basis.{u_1, u_2, u_3} {R : Type u_1} {M : Type u_2} {ι : Type u_3} [Semiring R] [AddCommMonoid M]
  [Module R M] [Finite ι] (b : Module.Basis ι R M) : Module.Finite R M
Ideal.span_singleton_pow.{u} {R : Type u} [Semiring R] (s : R) [(Ideal.span {s}).IsTwoSided] (n : ℕ) :
  Ideal.span {s} ^ n = Ideal.span {s ^ n}
Ideal.IsPrime.mem_of_pow_mem.{u} {α : Type u} [Semiring α] {I : Ideal α} (hI : I.IsPrime) {r : α} (n : ℕ)
  (H : r ^ n ∈ I) : r ∈ I
IsIntegral.of_pow.{u_1, u_3} {R : Type u_1} {B : Type u_3} [CommRing R] [Ring B] [Algebra R B] {x : B} {n : ℕ}
  (hn : 0 < n) (hx : IsIntegral R (x ^ n)) : IsIntegral R x
Algebra.norm_algebraMap.{u_3, u_4} {K : Type u_3} [Field K] {L : Type u_4} [Ring L] [Algebra K L] (x : K) :
  (Algebra.norm K) ((algebraMap K L) x) = x ^ Module.finrank K L
Ideal.absNorm.{u_1} {S : Type u_1} [CommRing S] [Nontrivial S] [IsDedekindDomain S] [Module.Free ℤ S] : Ideal S →*₀ ℕ
LinearEquiv.ofBijective.{u_1, u_3, u_5, u_7} {R : Type u_1} {R₂ : Type u_3} {M : Type u_5} {M₂ : Type u_7} [Semiring R]
  [Semiring R₂] [AddCommMonoid M] [AddCommMonoid M₂] {module_M : Module R M} {module_M₂ : Module R₂ M₂} {σ₁₂ : R →+* R₂}
  {σ₂₁ : R₂ →+* R} (f : M →ₛₗ[σ₁₂] M₂) [RingHomInvPair σ₁₂ σ₂₁] [RingHomInvPair σ₂₁ σ₁₂] (hf : Function.Bijective ⇑f) :
  M ≃ₛₗ[σ₁₂] M₂
LinearEquiv.injective.{u_1, u_6, u_7, u_9} {R : Type u_1} {S : Type u_6} {M : Type u_7} {M₂ : Type u_9} [Semiring R]
  [Semiring S] [AddCommMonoid M] [AddCommMonoid M₂] {module_M : Module R M} {module_S_M₂ : Module S M₂} {σ : R →+* S}
  {σ' : S →+* R} {re₁ : RingHomInvPair σ σ'} {re₂ : RingHomInvPair σ' σ} (e : M ≃ₛₗ[σ] M₂) : Function.Injective ⇑e
map_sub.{u_7, u_8, u_9} {G : Type u_7} {H : Type u_8} {F : Type u_9} [FunLike F G H] [AddGroup G] [SubtractionMonoid H]
  [AddMonoidHomClass F G H] (f : F) (a b : G) : f (a - b) = f a - f b
Real.mul_rpow {x y z : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) : (x * y) ^ z = x ^ z * y ^ z
r ≪≫ₗ LinearEquiv.restrictScalars F (LinearEquiv.smulOfUnit (Units.mk0 a ha)⁻¹) : K ≃ₗ[F] K
QuadraticAlgebra.instField
QuadraticAlgebra.instCharZero
QuadraticAlgebra.instFinite 2 0
NumberField.RingOfIntegers.instIsDedekindDomain Q2
Algebra.coe_norm_int.{u_1} {K : Type u_1} [Field K] [NumberField K] (x : NumberField.RingOfIntegers K) :
  ↑((Algebra.norm ℤ) x) = (Algebra.norm ℚ) ↑x
QuadraticAlgebra.instField.{u_1} {R : Type u_1} {a b : R} [Field R] [Hab : Fact (∀ (r : R), r ^ 2 ≠ a + b * r)] :
  Field (QuadraticAlgebra R a b)
QuadraticAlgebra.instFinite.{u_1} {R : Type u_1} (a b : R) [Semiring R] : Module.Finite R (QuadraticAlgebra R a b)
QuadraticAlgebra.instCharZero.{u_1} {R : Type u_1} {a b : R} [CommRing R] [CharZero R] :
  CharZero (QuadraticAlgebra R a b)
NumberField.RingOfIntegers.instIsDedekindDomain.{u_1} (K : Type u_1) [Field K] [NumberField K] :
  IsDedekindDomain (NumberField.RingOfIntegers K)
Ideal.isPrime_of_prime.{u_2} {A : Type u_2} [CommRing A] [IsDedekindDomain A] {P : Ideal A} (h : Prime P) : P.IsPrime
Ideal.isPrime_iff.{u} {α : Type u} [Semiring α] {I : Ideal α} :
  I.IsPrime ↔ I ≠ ⊤ ∧ ∀ {x y : α}, x * y ∈ I → x ∈ I ∨ y ∈ I
Ideal.absNorm_eq_one_iff.{u_1} {S : Type u_1} [CommRing S] [Nontrivial S] [IsDedekindDomain S] [Module.Free ℤ S]
  {I : Ideal S} : Ideal.absNorm I = 1 ↔ I = ⊤
Ideal.absNorm_eq_zero_iff.{u_1} {S : Type u_1} [CommRing S] [Nontrivial S] [IsDedekindDomain S] [Module.Free ℤ S]
  [Module.Finite ℤ S] {I : Ideal S} : Ideal.absNorm I = 0 ↔ I = ⊥
Nat.prime_two : Nat.Prime 2
Nat.prime_iff {p : ℕ} : Nat.Prime p ↔ Prime p
Ideal.isPrime_of_irreducible_absNorm.{u_1} {S : Type u_1} [CommRing S] [Nontrivial S] [IsDedekindDomain S]
  [Module.Free ℤ S] {I : Ideal S} (hI : Irreducible (Ideal.absNorm I)) : I.IsPrime
Nat.irreducible_iff_prime {p : ℕ} : Irreducible p ↔ Prime p
IsDedekindDomain.HeightOneSpectrum.intValuation_singleton.{u_1} {R : Type u_1} [CommRing R] [IsDedekindDomain R]
  (v : IsDedekindDomain.HeightOneSpectrum R) {r : R} (hr : r ≠ 0) (hv : v.asIdeal = Ideal.span {r}) :
  v.intValuation r = WithZero.exp (-1)
IsDedekindDomain.HeightOneSpectrum.adicAbv_of_algebraMap.{u_1, u_2} {R : Type u_1} [CommRing R] [IsDedekindDomain R]
  {K : Type u_2} [Field K] [Algebra R K] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) {b : NNReal}
  (hb : 1 < b) (r : R) : (v.adicAbv hb) ((algebraMap R K) r) = (v.intAdicAbv hb) r
IsDedekindDomain.HeightOneSpectrum.isNonarchimedean_adicAbv.{u_1, u_2} {R : Type u_1} [CommRing R] [IsDedekindDomain R]
  {K : Type u_2} [Field K] [Algebra R K] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) {b : NNReal}
  (hb : 1 < b) : IsNonarchimedean ⇑(v.adicAbv hb)
Ideal.IsPrime.isMaximal.{u_4} {R : Type u_4} [CommRing R] [Ring.DimensionLEOne R] {p : Ideal R} (h : p.IsPrime)
  (hp : p ≠ ⊥) : p.IsMaximal
Ideal.span_singleton_prime.{u} {α : Type u} [CommSemiring α] {p : α} (hp : p ≠ 0) : (Ideal.span {p}).IsPrime ↔ Prime p
NumberField.HeightOneSpectrum.adicAbv_def.{u_1, u_2} (K : Type u_1) [Field K] {R : Type u_2} [CommRing R] [Algebra R K]
  [IsDedekindDomain R] [IsFractionRing R K] (v : IsDedekindDomain.HeightOneSpectrum R) [Module.Finite ℤ R]
  [Module.Free ℤ R] {x : K} :
  (NumberField.HeightOneSpectrum.adicAbv K v) x =
    ↑((WithZeroMulInt.toNNReal ⋯) ((IsDedekindDomain.HeightOneSpectrum.valuation K v) x))
Rat.cast_abs.{u_5} {K : Type u_5} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (q : ℚ) : ↑|q| = |↑q|
Irrational.ne_rat {x : ℝ} (h : Irrational x) (q : ℚ) : x ≠ ↑q
FunctionField.ringOfIntegers.{u_1, u_2} (Fq : Type u_1) (F : Type u_2) [Field Fq] [Field F]
  [Algebra (Polynomial Fq) F] : Subalgebra (Polynomial Fq) F
Ideal.IsMaximal.eq_of_le.{u} {α : Type u} [Semiring α] {I J : Ideal α} (hI : I.IsMaximal) (hJ : J ≠ ⊤) (IJ : I ≤ J) :
  I = J
Ideal.span_singleton_le_iff_mem.{u} {α : Type u} [Semiring α] (I : Ideal α) {x : α} : Ideal.span {x} ≤ I ↔ x ∈ I
map_pow.{u_7, u_8, u_9} {G : Type u_7} {H : Type u_8} {F : Type u_9} [FunLike F G H] [Monoid G] [Monoid H]
  [MonoidHomClass F G H] (f : F) (a : G) (n : ℕ) : f (a ^ n) = f a ^ n
AbsoluteValue.nonneg.{u_5, u_6} {R : Type u_5} {S : Type u_6} [Semiring R] [Semiring S] [PartialOrder S]
  (abv : AbsoluteValue R S) (x : R) : 0 ≤ abv x
```
