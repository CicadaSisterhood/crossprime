# Task 002 · Beyond scalar–isometry factorization

## Executive summary

**Informal deduction for v5.** Here the numen at −2 means the limit of truncations at the fixed place over 3, identified with a global value through the embedding of K. Lean verifies the rational-pair identities and nonreturn, plus four structural lemmas below. The field interpretation, local estimates and coding argument are on paper.

**The converse of Theorem 6.1 fails under the printed hypotheses.** The binary example below has a common contracting place, and all branches have operator norm greater than one at the required prime. Yet a rational input with a genuinely infinite expansion maps to an algebraic integer that never returns. The obstruction is directional. A large maximum expansion gives no control of the inverse on the integral lattice.

There is a useful division of labor. Keep Definition 5.3 intact. Test descent before doing analysis at a single place. Use upper bounds for interpolation, inverse images of lattices for itinerary correctness, and dual operators for Fourier analysis. Normalization at 1 always works algebraically. Task 001 identifies exactly when the residual factor preserves all selected norms.

These are paper arguments except for the six Lean results listed below. In particular the counterexample is **partly formalized**.

## A test of the Correspondence Principle

Use the [v5 manual](https://arxiv.org/pdf/2601.17030v5), Definitions 5.2–5.4 and 6.2, (6.21), and Theorem 6.1, pp. 19–20. Take t² = 2, K = ℚ(t), O = ℤ[t] by the [quadratic integer formula](https://kconrad.math.uconn.edu/blurbs/ugradnumthy/quadraticgrad.pdf#page=2), Λ = (t). Write a+bt as (a,b). Since Λ consists of pairs with a even, use digits 0 and 1. Put

    R(a,b) = (6b, 3a/2 + 3b)
    H_j(a,b) = R(a,b) + (0,33j/2).

* det R = −9 and det(I−R) = −11. Thus both branches are invertible affine maps, H is proper, and H₀ fixes zero. On integer pairs the output is integral exactly when a+j is even. This proves both the Hydra condition and integrality.
* At 3 the polynomial X²−2 is irreducible modulo 3. The local norm is max(|a|₃,|b|₃), since after removing a common power of 3 a nonzero residue pair gives a unit (equivalently a²−2b² is a unit). Every matrix entry is divisible by 3 locally. Every nonempty word of length k has norm at most 3⁻ᵏ, proving (i) even with padding.
* At v = (t), |t| = 2⁻¹ᐟ² and |a+bt| = max(|a|₂,|b|₂/√2) by parity of valuations. Thus R is bounded, and R(1) has norm √2, proving (ii) with v(Λ)=1. In contrast R(t)=6+3t has norm |t|. Even R⁻¹(1) = (−1/3,1/6) lies outside the local integers.
* The digits of −2 in ℤ₂, least significant first, are 0,1,1,… . The point w = (−9,−3/2) satisfies H₁(w)=w. For N≥1 the truncation has value H₀(H₁^(N−1)(0)) = H₀(w) − R^N w. Hence X_H(−2) at 3 equals **(−9,−18)**. This is an equality in K via its embedding. It uses the same place for every truncation and every word.
* Starting there, a≤−9 and b≤−18 persist under either branch. The next first coordinate is ≤−108 and the next second coordinate is ≤−51. No positive iterate returns. In fact the second coordinate is at most 3b+3 at the next step, so it escapes.

The issue in (6.63)–(6.64) is visible directly. H₀ takes a nonintegral tail to an integral point whose first coordinate is odd. Definition 5.4(I) only tests **integral inputs**. Also X_H(pz+j)=H_j(X_H(z)) adds a prefix by applying a branch. Deleting that prefix need not follow the forward dynamics. Even if it did, an incoming path to a cycle alone would prove only preperiodicity.

### A sufficient replacement (proposed, informal)

Suppose a rational digit string has a global periodic-tail fixed point w in K, the coding respects its finite prefix, and each H_j⁻¹(O) is contained in O. Starting from an integral output, invert the prefix, then the period, one letter at a time. All intermediate points are integral. Definition 5.4(I) makes every reconstructed edge a genuine H edge. Thus w lies on a cycle and the output is a forward iterate of w on that cycle. The inverse condition can be checked as H_j⁻¹(O)=j+r_j⁻¹(O) using H_j(j)∈O. Equivalently require r_j⁻¹(O)⊆Λ under integrality. One may instead test only the actual intermediate points. A local inverse norm ≤1 and integral inverse translation suffice at that place. Checking one prime alone leaves other denominators uncontrolled.

For the forward direction choose the actual cycle word in composition order. A strict bound for its linear product M at one place gives convergence to the fixed point for repeated words, including partial final blocks since only finitely many suffix values occur. The same argument supplies w for a contracting period via (I−M)⁻¹ applied to the translation (injectivity over K suffices in finite dimension). A finite prefix needs continuity there to pass the limit. Use ‖M^k‖≤‖M‖^k in (6.58)–(6.61). Equality can fail even for the coordinate swap at (t), with norm √2 and square identity. Explicitly quantify over words including terminal zeroes, since padding preserves centered translations but can change M. The all-zero centered code already gives 0. These are sufficient conditions, without a claim of optimality.

## Structure and local classification

### Normalization and ratios

For any extension let G=GL_F(K), A the multiplication subgroup K×, B the stabilizer of 1. Evaluation gives a unique expression g=L_a u with a=g(1) and u∈B. Thus A×B→G is a set bijection, A\\G has representatives B, and G/B identifies equivariantly with K×. Given K=F·1 ⊕ W, B consists of block rows (1,λ),(0,C) with λ∈W* and C∈GL(W). Multiplication in the original coordinates uses

    (a,u)(b,v) = (a u(b), L_{u(b)}⁻¹ u L_b v).

A direct or semidirect product assumption is unsafe. For example in the quadratic model conjugating L_t by diag(1,2) sends 1 to 2t and t to 1, inconsistent with multiplication by 2t. The stabilizer is also nonnormal since a conjugate stabilizes t instead. Normalization preserves invertibility, continuity, boundedness and similarity status at each place. It changes absolute scale, determinant (by the inverse field norm of a in finite dimension), and potentially contraction.

For z≠0 put D_r(z)=|rz|/|z|. F-linearity cancels any nonzero F scalar, giving a function on projective F-lines. Direct cancellation gives

    D_{sr}(z)=D_s(rz)D_r(z),   D_{r⁻¹}(rz)=1/D_r(z),
    D_{L_a r}=|a|D_r,          D_u=D_r/D_r(1).

Constant ratios characterize Task 001 factorability place by place. With M=sup D and m=inf D, M(r⁻¹)=1/m(r) in extended values. The condition number M/m is invariant under output multiplication and inversion, submultiplicative, and equals one exactly for similarities. Its logarithm measures the oscillation of log D. In discrete valuation coordinates use v(rz)−v(z), additive under composition along the transported direction. Power renormalization raises the ratios and condition number to that power.

### Exactly when does a single completion work?

Let K/F be finite, P over a nontrivial place q, E=F_q, L=K_P, with compatible ordinary absolute values. Put V=E⊗_F K, T=1⊗r and p:V→L given by multiplication. This map is onto. Indeed the E-span of the images of a global basis is finite dimensional, hence complete and closed over E, and contains dense K. In particular L is finite dimensional. Then for invertible r the following are equivalent.

1. D is bounded above.
2. r is continuous at zero for P.
3. r extends continuously to L.
4. T preserves ker p.
5. r and its inverse both satisfy finite upper bounds.

An upper bound gives Lipschitz continuity by subtraction. Additive continuity gives uniform continuity and extension by limits, unique by density. The extension is E-linear by approximating scalars and vectors and intertwines p and T on pure tensors, hence everywhere. Conversely kernel preservation gives an induced surjection on L, automatically bijective. Both directions are bounded by finite-dimensional norm equivalence over the **complete** field E. This proves the cycle and gives m>0. The algebraic descent step is verified below. No separability is required for this argument.

In the separable case the [standard completion product decomposition](https://kokunoyumeto.github.io/open-math-courses-public/courses/NT-LOC/NT-LOC-05.html) identifies V with the product of completions above q (for general separable K use a primitive element and Chinese remaindering its distinct local irreducible factors). The P output row must have zero blocks from all other inputs. At all places above q together the matrix must be block diagonal for individual boundedness. On the whole product with maximum norm every T is bounded, so one can retain mixed branches by carrying a vector state. At different q apply independent tests. For inseparability the projection proof avoids assuming a reduced tensor product.

If p is injective every r passes. If ker p is nonzero some global invertible r fails, since invariance under all global elementary shears implies invariance under all off-diagonal matrix units by subtraction and then diagonal units by composition. There is no proper nonzero such subspace. For a concrete failure use conjugation on ℚ(t) at either prime over 7 (±3 are distinct roots modulo 7). Approximate the chosen local root t by rationals a_n. Then t−a_n tends to zero and its conjugate tends to −2t. The inverse is the same map. In fact any failed test gives sup infinity and inf zero by the inverse criterion. Conjugation even preserves O and defines a valid branch on every coset. This refutes Remark 3.1 and rules out automatic extension from v(Λ)≥1. In (3.10) omit zero and allow infinity. Base scalars shrink any vector into the unit ball without changing D.

### Ranges and a finite calculation

After descent, D extends continuously to projective E-space. Compactness gives extrema there and density gives the same sup and inf on K. At real places of a number field L=ℝ forces scalar action. On ℂ over ℝ the ordinary Euclidean singular values give the endpoints and connectedness gives the interval between. Global directions may miss the endpoints. For example in ℚ(i) the shear (a,b)↦(a+b,b) has Gram matrix with irrational eigenvalues (3±√5)/2, hence no rational extremizing line.

At a finite place the range is finite, locally constant and realized globally. More explicitly write B_i=π_L^i O_L, e=v_L(π_E). Multiplication by π_E shifts indices by e. For the descended S compute, for 0≤i<e,

    k_i = max { k : S B_i ⊆ B_k },     d = min_i (k_i−i).

These integers exist by compactness and invertibility. Then M=|π_L|^d. Every vector on shell i satisfies the upper estimate. For a minimizing i take a vector in B_i attaining output valuation k_i. Its input valuation must be i by the same estimate applied to its actual shell. Apply the algorithm to S⁻¹ for m. If D lies between |π_L|^b and |π_L|^d, enumerate each shell modulo B_N with N>i and N+d>i+b. Perturbations then change neither valuation. Density realizes each residue class in K. A similarity is exactly a common shift S B_i=B_{i+d} for all i, by testing membership in both directions.

Task 001's diagonal example has D=1 when the rational coordinate dominates and D=1/2 when the t coordinate dominates both before and after. There is also the intermediate value 1/√2 when dominance switches, for instance at 2+t. Parity excludes ties and the one-step change of the coefficient valuation exhausts the possibilities. Multiplying this branch by 2 makes it strictly contracting at (t) while retaining distortion 2.

For a coarser decomposition O_L is a free O_E-lattice of rank [L:E] (sandwich it between two scaled coordinate lattices by norm equivalence and use the PID property). Clear denominators and apply Smith reduction over O_E to obtain U diag(π_E^a_i) V with integral invertible outer factors. For e=1 these preserve all balls and the diagonal gives the exact extrema in the lattice basis. For e>1 preserving B₀ misses intermediate balls, as the swap above shows. Retain the periodic chain for metric questions. Smith reduction over O_L would require L-linearity, which in dimension one already forces multiplication. Independent local changes of basis give no simultaneous global basis assertion.

## Other downstream dependencies

I found no explicit later citation of Proposition 3.1 in the extracted text. The following audit tracks mathematical dependencies, including issues independent of that proposition.

* **§5 and §6 through Proposition 6.4.** Composition, digit identities and the initial fixed point use affine algebra. Centeredness handles trailing zeros. For a proper uncentered map the seed must be x₀=(I−r₀)⁻¹c₀. The finite expansion (6.26) needs the additional product applied to x₀ when computing the recursive numen. For example H₀(x)=2x+1 has seed −1, whereas the empty composition at 0 gives 0.
* **Lemma 6.1.** Assume finite operator bounds M_j. The difference of consecutive prefix values is bounded by the product of preceding bounds times max |H_j(x₀)−x₀|. Negative limsup of the average log bounds gives geometric decay and convergence. Independent uniform digits give average (log ρ)/p, hence almost sure convergence when ρ<1 and measurability by finite truncations. Max M_j<1 gives uniform convergence and continuity. Passing through a branch needs continuity. For centered maps, ultrametric nonexpansion gives (6.25) by induction. For uncentered maps include |x₀| in the maximum. Indeed H₀=4x+1, H₁=3x at 3 on the two parity classes of ℤ gives ρ<1 and |x₀|₃=3>1, contradicting the printed bound at input 0.
* **The particular density criterion (6.22)–(6.23) is false.** The signs require liminf for negative logs and limsup for positive logs for a sufficient upper estimate. At 3 take three digits modulo 3 on ℤ with H₀=H₂=9x and H₁=x/3+2/3 on the class 1. Then ρ=1/27. Alternate runs of 0 and 1 each longer than the square of the total previous length plus one. The printed sum is −2 log 3, yet near the ends of the 1 runs successive increments have norm 3^(1+#1−2#0), with counts taken before the increment. They do not tend to zero. No illegitimate branch is needed.
* **Uniqueness after (6.45).** Agreement on natural inputs only suffices for continuous solutions. Even for both branches 3x at 3, on the class of an aperiodic digit sequence s under eventual agreement after shifts, assign 3^(m−n) to y if shift^m y=shift^n s. Aperiodicity makes the exponent well-defined. Set zero elsewhere. This countably supported measurable solution satisfies the recurrence everywhere and differs from zero. Pointwise uniqueness of the prescribed limit itself is automatic.
* **Propositions 7.2–7.3.** For a measurable coding satisfying the recursion almost surely, its pushforward law is stationary by conditioning on the first digit. At a number-field completion use full additive frequencies and the trace pairing. In (7.34) replace r_j t by S_j* t defined by Tr((S_j* t)x)=Tr(t S_j x). Nondegeneracy gives existence and uniqueness. Similarity alone does not imply self-adjointness. Under negative average log bounds, couple two stationary starts independently of common digits. Their distance tends to zero almost surely by the product estimate, so bounded Lipschitz tests give identical laws by dominated convergence. This bypasses the extension argument in (7.37)–(7.39).
* **Explicit failure of (7.34).** At the inert 3 above use the same quadratic field, binary cosets modulo (t), S(a,b)=(3b,3a), translations (j,0). This is a centered proper Hydra with strict similarities. Its random output has a≡j mod 3 and b=3a′ for an independent tail. At frequency t/9 the actual negative trace phase averages (1+exp(−2πi·4/3))/2 since Tr(tX/9)=4b/9. The printed translation phases are one and S(t/9)=1/3 gives (1+exp(−2πi·2/3))/2. These differ.
* **(7.31) and Propositions 7.4–7.6.** For a compact support ball B containing B_n, apply finite character orthogonality on B/B_n. The probability of w+B_n for w∈B is the sum of the Fourier coefficients times the positive phases at w over B_n^⊥/B^⊥, divided by [B:B_n]. This follows by summing characters of X−w, which cancels off the zero class. No scaling hypothesis enters once support is known. With the standard trace character O_L^⊥ is the trace-dual lattice (inverse different by definition), not always O_L. At (t) the element 1/2 pairs integrally with all O_L since Tr((a+bt)/2)=a. Also a law outside O_L need not descend to frequencies modulo O_L. For example the constant output 1/3 at 3 distinguishes frequencies 0 and 1. Use the actual annihilators or normalize the character and support explicitly. This is a replacement derivation, not a verification of every indexing convention in §7.

## Lean results and reproducibility

The [audit transcript](../checks/Task002-output.txt) gives exact elaborated signatures. All names below have prefix Crossprime.Exploration. The [first module](../Crossprime/Exploration/Distortion.lean) imports Task 001 Factorization. The [second](../Crossprime/Exploration/Orbit.lean) imports Mathlib alone.

| Declaration | Scope and dependencies |
|---|---|
| descent_iff | Surjective linear p over a field, arbitrary source, finite-dimensional target, source automorphism T. Unique intertwining target automorphism iff kernel invariant. Uses a linear right inverse and injective_iff_surjective. |
| split_one | Any field algebra F→K and F-linear equivalence r of K. Unique equivalence fixing 1 after extracting r(1). Uses smulOfUnit and restrictScalars. |
| ratio_trans | Same setting, single real absolute value, two equivalences. Composition identity including zero by Lean's total division. The definition ratio is used mathematically only off zero. |
| factors_iff_ratio | Any indexed family including empty. Task 001 Factors iff all nonzero ratios equal the corresponding value at 1. Uses factors_iff_similar. |
| Orbit.tail_and_prefix | Concrete rational pair arithmetic for the two affine identities. |
| Orbit.no_return | Every infinite sequence of rational pairs from start following either branch at each step avoids start at every positive time. Inductive inequalities with linarith. |

Both bash checks/task001.sh and bash checks/task002.sh exited 0 using the existing Lean 4.29.0 environment with warnings as errors. All six new #print axioms checks returned only propext, Classical.choice and Quot.sound. The new script builds in temporary storage. Explorations are deliberately outside the main import. No established statement, dependency or vault file was changed.

## Infrastructure, open questions and priorities

1. **Finish the counterexample first.** Connect the pair model to Task 001's QuadraticAlgebra, identify the integer lattice by trace and norm, prove parity membership, establish the inert norm formula and bound truncation errors by 3⁻ᴺ times |w|. The project currently lacks a Hydra coding predicate and the bridge from those coordinates to the two completed norms. This is integration work. The Lean orbit result alone does not certify a counterexample to a Lean statement of Theorem 6.1.
2. **Formalize descent analytically.** Build the multiplication projection by tensor lifting, prove surjectivity by closed finite-dimensional span, then transport bounds via continuous linear equivalences. Explicit indexed absolute values need compatible normed space instances for each completion. No claim that Mathlib lacks these ingredients. For lattice computations Mathlib/LinearAlgebra/FreeModule/PID.lean provides Submodule.smithNormalFormOfRankEq. Connecting its bases to the entire ramified chain remains open here.
3. **Investigate word bounds and reachable tails.** Group independent digits into blocks of length k. Negative average log norm over all block products suffices by the same law of large numbers, with bounded leftover factors. Can short blocks certify examples missed by single-letter bounds? Which reachable tail sets permit the inverse-lattice condition to be relaxed? Can mixed-place product coding descend to a single observable even when individual branches fail descent?

## Provenance and limits

I used the local v5 PDF, Task001.md, Task001-inventory.md, Task001-results.md, the existing Lean definitions and checks, and the read-only notes “Siegel2026 Proposition 3.1” and “Observations from Siegel's Technical Manual”. Task 001's feasibility report predates its implemented results. The rebuild and source determine verification status. External references linked above supply background on quadratic integers and completion products. The descent argument, examples, proposed repairs and audit are this investigation's analysis, with no novelty claim. I prioritized the correspondence converse and selected analytic dependencies over a full review of the manual or its cited works. No claim is made about other versions.
