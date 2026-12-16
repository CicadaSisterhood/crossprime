# Task 001 · Non-Archimedean factorization

**Recommendation** — Approve an abstract theorem and the exact ℚ(√2) example in separate modules. The key arithmetic shortcut is to compute the norm of the **ideal** (√2) by squaring it. There is no need to classify all algebraic integers in the field. The abstract theorem is low risk. Most work lies in transporting rational structures and verifying the chosen normalization.

This is a feasibility study. The arguments below are mathematical proofs and proposed interfaces. No project theorem has been implemented or kernel-certified. [Appendix A](Task001-inventory.md) gives the checked declarations, exact Lean output and reproducible probe.

## Reading the source

The authority is [Siegel, arXiv:2601.17030v5](https://arxiv.org/pdf/2601.17030v5), printed pp. 4–7, §3. The notes supply the candidate witness and repair. Three distinctions affect the specification.

* The opening of §3 fixes F to ℚ or k(T) for a finite field k, and K/F to a finite extension. Use ℤ or k[T] and their integral closures. No arbitrary base number field or separability hypothesis occurs here. Even a single counterexample over ℚ refutes this universal assertion.
* Definition 3.3 means all invertible F-linear maps. Definition 3.5 requires equality of absolute values on K. Neither boundedness, continuity, extension to a completion nor preservation of multiplication is a premise. Avoid relying on the density argument of Remark 3.1. Density alone does not ensure extension.
* Proposition 3.1 introduces μ and uses ϖ in (3.12) and (3.14). Read these as the same scalar, with no uniformizer requirement. Record (3.14) explicitly. Interpret the finite collection as a Finset since order and repetitions have no effect. The empty case is automatic. The subsequent naming of decompositions over ideals adds no existence condition.

Definition 3.2 and (3.7) identify representatives differing by a positive power. Equations (3.8)–(3.9) suggest the extension convention when the base uniformizer has value 1/p. The proposition does not spell out a separate normalization formula covering every function-field prime. Keep this choice visible. Mathlib's number-field adic absolute value uses residue cardinality as exponential base, giving **1/4** on 2 at this prime. The extension of the usual 2-adic value gives **1/2**. Both yield the contradiction. Never assert the latter for the former API.

## Proposed interfaces

Read ≃ₗ as a bundled linear map with an inverse. Kˣ packages a nonzero scalar with its inverse. The following are proposed Lean signatures and bodies for predicates, under field and algebra instances. They are design sketches. A family indexed by ι lets several absolute values coexist without installing competing metrics on K.

```lean
variable {F K ι : Type*} [Field F] [Field K] [Algebra F K]
variable (A : ι → AbsoluteValue K ℝ) (r : K ≃ₗ[F] K)

def Factors : Prop :=
  ∃ (μ : Kˣ) (u : K ≃ₗ[F] K),
    (∀ z, r z = (μ : K) * u z) ∧
    (∀ i z, A i (u z) = A i z) ∧
    (∀ i z, A i (r z) = A i ((μ : K) * z))

def Similar : Prop :=
  ∀ i, ∃ c : ℝ, 0 < c ∧ ∀ z, A i (r z) = c * A i z
```

Pointwise equality in the first conjunct is equality of maps by extensionality. The third follows from the first two by multiplicativity. The theorem target is `Factors A r ↔ Similar A r`. Also expose the reverse implication with the specified witness and u(1) = 1. Do not require that normalization of every factorization.

**Source wrapper.** For each branch take R = the appropriate ring of integers, I = `IsDedekindDomain.HeightOneSpectrum R` (its data are simply a nonzero prime ideal), S : Finset I and index by ↥S. Use A i equal to the normalized absolute value at i.val. For the number branch the Mathlib representative is `(NumberField.FinitePlace.mk i.val).val`. For either branch with Dedekind and fraction field instances the generic constructor is `i.val.adicAbv (K := K) hb` for hb : 1 < b in NNReal. A suitable base must be supplied for each prime.

Define the branch assertion as `∀ (S : Finset I) (r : K ≃ₗ[F] K), Factors (fun i : ↥S => V i.val) r` for the specified family V. The original is the conjunction of its universal closures over (i) K with NumberField K and (ii) finite fields k, fields K with Algebra (RatFunc k) K and FunctionField k K, using the induced polynomial action. Use Type 0 for a concrete refutation, or universe-polymorphic branch statements with a Type 0 instance. Define the amendment by inserting Similar for the same S, V and r as antecedent. Define propositions as values of type Prop, never as axioms.

For a source statement independent of normalization, prove that replacing each V by an equivalent representative preserves Factors in both directions. AbsoluteValue.IsEquiv compares all pairs in both orders, hence preserves equalities. Similar then transports by the iff theorem. For the refutation prove failure for **every** representative equivalent to the constructed one, and exhibit the extension-normalized representative too. Avoid a universal conditional over possibly empty sets of representatives.

**Positive characteristic caveat.** In Mathlib/NumberTheory/FunctionField.lean the displayed Dedekind instance for the integral closure requests separability. The source allows inseparable extensions. Keep the statement independent of that instance by describing association directly, for example require IsNonarchimedean and, for integral x, V(x) < 1 iff x belongs to the prime. To justify this characterization, first establish V ≤ 1 on the integral closure. Indeed if V(x) > 1 for integral x, take a nonzero y in the prime. Then V(y xⁿ) eventually exceeds 1 although y xⁿ stays in the prime. Thus integral elements outside the prime have value one, as do their inverses. In the DVR every fraction is a unit times a power of a uniformizer. Thus this test determines the place. Prove the comparison or supply the full Dedekind bridge before claiming complete source coverage. Merely assuming a family satisfying the test proves a conditional wrapper. A missing construction in this branch need not delay a refutation via the number branch of an explicitly defined assertion.

## Proof plan

1. From a factorization choose cᵢ = Aᵢ(μ), positive by nonvanishing. Conversely r(1) ≠ 0 by injectivity. Evaluating similarity at 1 forces cᵢ = Aᵢ(r(1)). Bundle μ with Units.mk0. Compose r first, then the K-linear equivalence multiplying by μ⁻¹ restricted to F. Multiplicativity gives Aᵢ(u z) = Aᵢ(μ)⁻¹ Aᵢ(μ) Aᵢ(z) = Aᵢ(z), including z = 0. No approximation theorem, finiteness or ultrametric inequality is involved. The same μ works even for an empty family.
2. Set K = QuadraticAlgebra ℚ 2 0, t = omega. Its basis gives coordinates (a,b) and t² = 2. Discharge the field instance's Fact by casting a hypothetical rational square root q to ℝ, obtaining √2 = |q| via Real.sqrt_sq_eq_abs, contradicting irrational_sqrt_two at the rational |q|. This is a model of ℚ[X]/(X²−2) by the basis and relation. No distinguished real embedding is needed.
3. Define the coordinate equivalence (a,b) ↦ (a,2b) with inverse (a,b/2). Check additivity, rational scalar compatibility and both inverse laws by QuadraticAlgebra.ext. Prove r 1 = 1, r t = 2*t and t ≠ 0 explicitly. Align the coordinate module with the rational module induced by the field before passing to the number branch.
4. Lift t to T in 𝓞 K by IsIntegral.of_pow at exponent 2. Put P = (T). Then P² = (2) by Ideal.span_singleton_pow. Applying Ideal.absNorm gives N(P)² = 4, since the norm of (2) is the absolute integer norm of 2, computed over ℚ via Algebra.coe_norm_int and Algebra.norm_algebraMap in degree two. Hence N(P) = 2. Ideal.isPrime_of_irreducible_absNorm gives primality and the zero norm test excludes ⊥. Its contraction contains (2) and is proper, hence equals (2) by maximality in ℤ. Every prime over 2 contains T², hence T, and equals P by maximality. The ideal square identity also gives ramification exponent two. A separate theorem about the API ramificationIdx is optional.
5. Use intValuation_singleton to evaluate T at exponent −1. Choose b = √2 in the generic constructor, so A(t) = 1/√2 and A(2) = 1/2. To certify restriction on all ℚ, odd integers have value 1 by contraction and the integral unit test. Factor each nonzero integer into a power of 2 times an odd part, then pass to quotients and handle zero. Compare with the real cast of padicNorm 2. This bridge and the real/NNReal conversions still require proofs. For the normalization-independent lemma, ideal membership alone gives A(2) < 1. Equivalence preserves this inequality.
6. For S = {P}, similarity at 1 forces c = 1. At t it forces A(2) A(t) = A(t). Cancel the positive A(t), contradicting A(2) < 1. Apply this denial to the number-field conjunct of the proposed original, instantiated with the actual field, singleton and operator. A generic failure for an unrelated absolute value would leave that step open.

## Implementation order and review gates

| Proposed module | Deliverable and check | Difficulty |
|---|---|---|
| Factorization.Basic | Factors, Similar, explicit normalization, iff, amendment and two-vector obstruction | Low |
| Places.Statement | Source predicate, equivalence invariance, number and function branch interfaces | Moderate |
| Examples.SqrtTwo | Field, rational module alignment, coordinate equivalence and evaluations | Moderate |
| Examples.PrimeTwo | Integral lift, ideal norm, unique prime, square identity | Moderate–high |
| Examples.Refutation | Singleton specialization and negation of the original via the number branch | Low once dependencies exist |
| Examples.Normalization | Exact 1/2 and restriction on ℚ, comparison with residue normalization | Moderate–high |
| Places.FunctionField | Unconditional construction and comparison for all finite extensions if desired | High, unresolved for inseparability |

At review, inspect printed theorem statements and dependencies with Lean's #print and #print axioms. Check that the nonsquare Fact, existence of the place and the failure of similarity have all been discharged in the final negation. Check the same μ and u occur across all primes, and that (3.14) is present. Reject any placeholder or project axiom. Compilation alone would miss an unintended restriction of the source domain.

**Fallbacks, pending approval.** Within the same field one can first use existence of a maximal ideal over (2) and the strict inequality test. That postpones the generator, uniqueness and normalization checks. A different genuine example is ℚ(i), represented by QuadraticAlgebra ℚ (-1) 0. Rational squares are nonnegative, and the same diagonal operator and any prime over 2 work. It saves the irrationality step but retains most of the arithmetic bookkeeping. A split product ℚ × ℚ is not a field. It would be unsuitable. No substitution is proposed.

**Researcher decisions.** Confirm the μ/ϖ reading and whether the explicit restriction theorem on all rationals is required for the first milestone. I recommend retaining it as a separate check after the representative-independent refutation. Decide whether the first release should include unconditional function-field place construction or just the source assertion, its refutation and the amended proof for every supplied associated family. The latter leaves the construction obligation visible. No uncertainty about the two-vector contradiction depends on these decisions.
