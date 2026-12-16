# Hydra maps, marked lattices and local characters

Literature reconnaissance · 16 December 2026 · Siegel v5 · number fields

**Proof status.** The lattice identifications and inversion test are informal deductions. The test uses the unscaled local trace character and the literal frequency quotient in v5 (7.45). The dual-lattice correction is proposed here. The word counts are finite computational evidence. None of this investigation has been checked in Lean.

**The recollection has a precise realization.** In an imaginary quadratic field the branch alphabet is the kernel of an isogeny of complex tori. In the cyclic case this gives exactly the kind of marked elliptic curve classified by Diamond and Shurman. It remembers which labels exist. It forgets what each branch does. For actual iteration, keep the integral lattice and the congruence tests.

**The first thing I would pursue is Fourier inversion.** Shurman’s *Quadratic Reciprocity, after Weil*, p. 2, suggests a test at a ramified prime. Below, a seven-branch Hydra gives probability **1/7** directly and **1** from a literal reading of Siegel (7.45). The distinction concerns the trace character. It survives restriction to scalar slopes and uniform contraction.

Bracketed keys refer to the bibliography below. Results labeled deductions or tests are calculations for this report. No priority claim is intended. I use number fields throughout. The real vector space argument does not cover global function fields.

## 1. Which quotient does what?

[S, pp. 9–12, Definitions 5.1–5.4, 6.1–6.3 and Proposition 6.1]. Write O for the integer ring, I for the proper nonzero ideal, A = O/I, and m = |A| for Siegel’s p. Use j for a residue and a_j for a chosen lift. The branch h_j(x) = r_j(x) + c_j has invertible F-linear part, possibly non-scalar. Four tests keep the hypotheses separate.

* A pre-Hydra gives a Hydra exactly when h_j(a_j) lies in O and r_j(I) lies in O for each j. Subtract the value at the lift to see necessity.
* Given this, **integral** in Siegel’s stronger sense means O ∩ r_j⁻¹(O) = I for each j. Translate the integral-input set by −a_j. For scalar r this intersection is its denominator ideal.
* Proper means 1 − r₀ is invertible. Centered means c₀ = 0. Neither tests general word products.
* Descent to a function A → A requires r_j(I) ⊆ I on every branch. For shortened Collatz [S, (5.11)], 0 and 2 have the same label and go to 0 and 1. Thus even a proper centered integral Hydra can fail descent.

For a word uv, write h_w(x) = M_w x + X_w. Then

$$
M_{uv}=M_u M_v,\qquad X_{uv}=X_u+M_u X_v,\qquad X_w=h_w(0).
$$

This is the affine group law, with a translation cocycle. The rightmost digit acts first. X_w uses the unrestricted affine maps. It can be nonintegral even though H maps O into O. Enumerating A with zero first gives the digit space of [S, Definitions 6.3–6.5]. Centering allows padding at the high end for X, generally changing M. Keep the length when repeating a block.

### Deduction A · the geometric kernel

Let V = K ⊗_ℚ ℝ. In an integral basis the inclusion I ⊂ O is a full-rank integer matrix B. The quotient map induced by the identity has exact sequence

$$
0\longrightarrow O/I\longrightarrow V/I\longrightarrow V/O\longrightarrow 0.
$$

Indeed the points above zero are exactly the classes of elements of O. The covering degree is |det B| = N(I), the ratio of covolumes. Smith factors give the additive label group. Multiplication on O/I needs additional ring data. [I, §§8–11, especially Prop. 9.1, Def. 10.3 and Prop. 11.3] supplies the imaginary quadratic lattice model and area computation.

There is more geometry here than the kernel alone. Each branch induces an affine map V/I → V/O by the first test above. For an integral Hydra its zero fiber **intersects A in exactly j**. On A, every actual selected output projects to zero in V/O. Thus the diagram can recover the selection rule yet loses the output needed for the next step. Iteration would require tracking lifts. For a non-scalar rational linear part the two real tori still work, while complex holomorphicity requires complex linearity.

When V = ℂ, [M, §§1.3–1.5, Thm. 1.5.1] identifies the relevant moduli problem. A cyclic A of order N marks (ℂ/I,A) on Y₀(N). Choosing a generator gives the Y₁(N) type of marking. Arbitrary digit numbering need not respect this generator. A general finite subgroup need not be cyclic. Even on the cyclic locus one must retain the O-action if it matters which embedding acts.

* In ℤ[i], I = (1+i) gives two labels. Multiplication by 1/(1+i) identifies ℂ/I with ℂ/O and sends the nonzero label to (1−i)/2 modulo O. The covering becomes multiplication by 1+i. By contrast (2) gives the full two-torsion, of type (2,2), outside the cyclic order-four problem.
* Even the same marked pair supports different dynamics. Put d = 1+i, h₀(x) = x/d and h₁(x) = (x−1)/d + b with b = 0 or 1. Both are proper, centered and integral by the tests above. For b = 1 the point 1 is fixed. For b = 0 it goes to 0, and the other branch’s fixed-point candidate solves (d−1)x = −1, giving i, also odd. In fact these maps are conjugate by a unit scaling (the nonzero fixed points are exchanged by a rotation). Thus the example separates **marked inputs**, not conjugacy classes. To separate even affine conjugacy replace the second slope by 3/d and use h₁(x) = 3(x−1)/d. The denominator remains (d), and the linear parts now have different real determinants from the original pair.

### Classification decision

[I, pp. 17–22] reduces fractional ideals up to scaling to ideal classes. Even a complex homothety between two such ideals lies in K by taking a ratio of corresponding nonzero elements. Theorem 11.2 proves finiteness. This reduction discards the inclusion into O. For instance (2) and (3) are principal with different indices. Simultaneously scaling **both** lattices preserves the pair. With ambient O fixed, scalar automorphisms are units.

A workable first family is the groupoid of presentations with arrows g(x) = ux + b for u a unit and b integral, transporting the ideal, labels and branches by conjugation. Here j goes to uj+b modulo I, r′ = uru⁻¹ and c′ = uc+b−r′b. For words X′ = uX + (1−uMu⁻¹)b. Fix the origin to preserve zero labeling and centering automatically. Mark the starting point and target for the question in *Bernstein-Lagarias 1996.md*. Otherwise conjugation transports the hitting question to different points. An arrow preserves hitting when it intertwines the maps and transports both points. Existence of such arrows between all maps of interest remains open in this restricted category.

**Concrete next test.** For fixed I and bounded coefficients in ℤ[i], enumerate the data passing the first two tests and quotient by the four origin-preserving units. Compare word fixed points up to rotation. To enlarge the equivalence, specify whether one identifies refinements of a presentation. Refining I duplicates branches and generally destroys strong integrality. A moduli space would also need families, isomorphisms over a base and a reason to retain stabilizers. No such result follows from modular uniformization.

## 2. Iteration and the Correspondence Principle

[K, Def. 1 and monoid statement] gives an existing family, residue-class-wise affine maps. Over ℤ, clear denominators on every Hydra branch to obtain an rcwa map. Conversely a presentation with nonzero slopes and proper modulus gives a Hydra there. Kohl uses minimal modulus and permits constant pieces. The permutation subgroup misses noninjective examples such as T₃(0) = T₃(−1) = 0. Nonprincipal ideals and arbitrary F-linear maps require a wider presentation than this scalar definition.

**Deduction B · retain admissibility.** For a forward itinerary j₁,…,jₙ set P₀ = id and Pₖ = h_{jₖ} ∘ Pₖ₋₁ with linear part Lₖ. Its domain is

$$
D=O\cap\bigcap_{k=0}^{n-1}P_k^{-1}(a_{j_{k+1}}+I).
$$

If x₀ belongs to D, subtraction gives D = x₀ + (O ∩ ⋂ Lₖ⁻¹ I), with the same index range. These rational lattices are commensurable, so a nonempty domain has finite index in the sense of its translation lattice. Solve simultaneous linear congruences after clearing denominators. A rational linear inverse image need not be an ideal, but the intersection contains some dO for a positive integer d. Common refinement thus suffices for finite compositions. This supplies a direct arithmetic version of the fixed-locus question in *more collatz notes lmao.md*, “Geometry replacing recursion”.

Intersect D with (1−Lₙ)x = Pₙ(0). This is exactly the set realizing that itinerary and returning after n steps, including smaller periods. If singular, solve the affine system before intersecting. For T₃ and forward digits (1,0), D = 1+4ℤ, P₂(x) = (3x+1)/4, and x = 1 passes. The numen word is (0,1). Its X = 1/4 and M = 3/4 give the same point. The reversed itinerary gives 2. For a failing example take the non-integral Hydra with even branch x/2 and odd branch x+1. Forward digits (0,1,1) give x/2+2, fixing 4. Its first image 2 violates the second digit.

[S, Thm. 6.1, pp. 19–20] asserts equivalence of periodicity in O with being a numen value at a rational m-adic integer. It assumes properness, centering, integrality, a contracting place for each positive integer’s multiplier (place may vary), and a common nonarchimedean place dividing I with every branch norm greater than one. Distinguish the input code from its output. For a fixed word w of length n with a genuine contracting operator at one place, repeating gives

$$
X_{w^k}=\sum_{a=0}^{k-1} M_w^a X_w \to (1-M_w)^{-1}X_w.
$$

Bounded partial-block remainders also vanish after multiplication by M_w^k. The repeated code is digits(w)/(1−mⁿ) in least-significant-first order [compare (6.58)–(6.62)]. An eventually periodic prefix acts on this limit by its affine map. This computation proves the local formula. It leaves two arithmetic obligations in the converse, namely correct digits and integrality of intermediate values. For T₃, an odd numerator over a power of 2 in lowest terms with positive denominator exponent gains another factor of 2 in the denominator under either branch. Thus a wrong digit from an integer can never return to ℤ. This proves admissibility for an integral fixed candidate in that case.

**Scope caution.** The existing *Siegel2026 Proposition 3.1.md* example r(a+b√2) = a+2b√2 changes the valuation by 0 on 1 and by 2 on √2 for v(√2)=1. This rules out [S, (3.14)] in that generality. A large operator norm alone need not expand every vector. Even extension to a single completion needs proof, since conjugation can exchange split places. Work over K ⊗ ℚ_q for rational linear maps, keeping all factors above q, or first restrict to scalars. The finite D test uses none of this. I have not verified the full converse of Thm. 6.1 or inferred its falsity from Prop. 3.1.

## 3. A local test of the value-distribution formula

[S, Lemma 6.1, Def. 7.3, Props. 7.2–7.6, especially (7.31)–(7.34), (7.39), (7.45)]. Haar digits are independent uniform labels because each length-n cylinder has mass m⁻ⁿ. Where the limit exists almost surely, stripping the first digit gives X distributed as h_J(X′) with J uniform and X′ an independent copy. Thus the law is stationary for the random affine maps. This is the self-similar measure perspective already present in Siegel. It does not count forward orbits of integers.

[U, §§2–6] explains the rational local character. [Q, §§1–2] passes to the trace. Write L/ℚ_q for a finite local extension with ring R and uniformizer π. Use ψ(x) = exp(2πi{Tr(x)}_q). **Distinguish the kernel of one character from the annihilator of a lattice.** The latter is

$$
C=\{t:\operatorname{Tr}(tR)\subseteq\mathbb Z_q\}=\mathfrak D^{-1}.
$$

The kernel wording on [Q, p. 2] needs this qualification. Nonzero trace-zero elements and all their rational multiples are in the single kernel, which therefore need not be a fractional ideal. The dual of R under this pairing is L/C. The abstract identification with L/R in [S] is available after rescaling the pairing by a generator of C. Keeping (7.32) literally while using L/R can duplicate frequencies.

**Deduction C.** If X lies in B = π⁻ᵇR almost surely, b ≥ 0, w ∈ B and n ≥ 0, then

$$
\Pr(X-w\in\pi^n R)=
\frac{1}{|B/\pi^n R|}
\sum_{t\in\pi^{-n}C/\pi^b C}
\mathbb E[\psi(-tX)]\psi(tw).
$$

Indeed the numerator lattice annihilates πⁿR and the denominator annihilates B. The quotient has the order of B/πⁿR, and its characters are distinct by definition. Averaging gives zero on each nonzero class by translating the sum by a character nontrivial there. This also explains why an enlarged support needs more frequencies. On the full local field the transform at t averages ψ(−tc_j) times the transform at r_j t for scalar branches. For continuous ℚ_q-linear operators use the trace adjoint defined by Tr(t r_j(x)) = Tr(r_j⁎(t)x). To descend this recursion to finite quotients check preservation of their lattices.

### Worked check at 2 (informal, unscaled trace)

Take K = ℚ(√2), O = ℤ[√2], π = √2, α = 3+π, I = αO of norm 7. The labels 0,…,6 are representatives since π ≡ −3 modulo I. Define

$$
h_j(x)=\frac{\pi}{\alpha}(x-j)+[j=1].
$$

The numerator and denominator ideals are coprime. Hence this is an integral Hydra, centered and proper. At π the common slope has valuation 1, so the norm product in (6.20) is less than one, all offsets lie in R and one is a unit. Thus B_{H,ℓ} = 0 in (7.46). The series converges uniformly and modulo π only the first offset survives. **The probability of residue 1 is 1/7.**

With e = 2, local degree 2 and n = 1, (7.45) uses two frequencies in π⁻¹R/R represented by 0 and 1/π. For x = a+bπ with a,b in ℤ₂, Tr(x/π) = 2b. Both characters are trivial on R, so the displayed right side at w = 1 is (1+1)/2 = **1**.

For comparison the trace matrix on (1,π) is diag(2,4), giving C = (1/(2π))R. Deduction C uses 0 and 1/4 modulo C. Tr(x/4) = a/2, so the second character is (−1)^a. The transform is 5/7 there and inversion gives (1−5/7)/2 = **1/7**. This tests the printed normalization, independently of the operator issue in §2. A different convention for the local character would need to be specified throughout. No claim is made here about other versions.

**Independent finite check.** I enumerated all length-n words and evaluated both character sums numerically. Exactly n digits suffice by contraction. Order representatives a+bπ lexicographically by (a,b) starting at zero, with a modulo 2^⌈n/2⌉ and b modulo 2^⌊n/2⌋. For each digit j acting right to left update the pair simultaneously to ((6b−2(a−j))/7 + [j=1], (3(a−j)−2b)/7) using modular inverses. For each representative u compare frequencies u/πⁿ and u/(2π·πⁿ), where π means √2. The entries below are probabilities multiplied by 7ⁿ.

|n|Direct counts and corrected inversion (rounded)|Printed pairing, every class|
|---|---|---|
|1|6, 1|7|
|2|26, 16, 1, 6|49|
|3|106, 56, 1, 16, 76, 56, 6, 26|343|

**Next experiment.** Vary the offsets to force support outside R in a local model and check the support factor separately. The notes’ §2.1 numerator warning in *Observations from Siegel's Technical Manual.md* is a separate indexing issue. Working with quotient characters avoids choosing reduced numerators.

## 4. How far does the solenoid go?

[U, pp. 3–5] identifies the dual of discrete ℤ[1/q] for prime q with the inverse limit of ℝ/qⁿℤ. The fiber over zero modulo ℤ is precisely lim ℤ/qⁿℤ = ℤ_q. This gives the digit space for m = q an actual place inside the solenoid. For composite m use the inverse limit directly and split it into the product over primes dividing m by CRT. The digit space is generally different from the ideal tower lim O/Iⁿ. For example I = (2) in ℤ[i] gives additive ℤ₂² there, whereas base 4 gives ℤ₂. Their quotients by doubling have different sizes. A bijection of digits supplies no additive identification.

**Transfer test for frames.** The notes *Siegel's talk notes on F-series analysis.md* and *more collatz notes lmao.md* ask whether different summations project from a common object. For finite rational partial sums in ℤ[1/q], [U, §3] places the real and q-adic copies in one compact group. Their maps agree on this localization by reduction at every level. Consequently if both limits exist their images coincide by continuity and Hausdorff uniqueness. Indeed for the same sequence convergence at both places forces eventual constancy, since a nonzero difference d in the localization satisfies |d|∞ |d|q ≥ 1. This severely limits direct gluing. With T₃, finite numens have denominators supported at 2 while contraction can occur at 3. The q = 3 localization misses 1/2 already.

[Q, §§1–2] supplies a genuine cross-place identity. The product of trace characters with the opposite infinite sign is trivial on diagonal K. For 1/2 the 2-adic and real factors are both −1 and the others 1. Use this to check phases of **finite** scalar numens. Arbitrary place-dependent limits need not form an adele or a diagonal value. Even in the full adele quotient every diagonal finite sum has class zero. Passing directly to this quotient erases the sequence.

**Speculative alternative.** Record triples (code, place, local limit) on the actual convergence domains of (6.21). On a finite set of places ask whether common periodic codes yield the same K-point through the block formula, then test eventually periodic prefixes. For general codes require a separately proved comparison map or common arithmetic lift. Before introducing a stack, exhibit transition maps on overlaps and verify compatibility under digit shift. Complex unitary characters here do not themselves supply nonarchimedean-valued Fourier analysis.

## 5. Reading order and stopping rules

|Priority|Reading and use|Limit or decision point|
|---|---|---|
|1 · now|[Q] §§1–2 with [U] §§2–5 and [S] §7. Reproduce the ramified test.|Resolve conductor and support before using inversion numerically.|
|2 · now|[I] §§8–11 with [S] §5. Compute kernel, Smith factors and admissibility for one ideal.|Skip the analytic class-number formula unless counting ideal classes becomes relevant.|
|3 · now|[K] and [S] §6. Compare common refinements with itinerary domains.|Do not restrict to permutation groups for noninjective maps.|
|4 · next|[M] §§1.3–1.5 and [E] §3.7 correction. Study automorphisms preserving a cyclic marking.|Stop at marked pairs unless branch data can be recovered or parametrized separately.|
|5 · later|[U] §§3,7 and [Q] §§1–2 for mixed limits.|First specify denominator primes and what survives the quotient.|
|6 · conditional|[H] §6 and [F] §1 for multiplicative invariants.|Hecke characters trivial on K× and compactness of norm-one idele classes concern multiplicative data. A diagonal scalar word multiplier has trivial class. A selected set of local components might survive, but needs a justified choice and omits X.|
|7 · defer|[G] Ch. 3 and §7.10, especially (7.10.1), for finite symmetry and recovery from an iterative output.|An invariant orbit sum suggests averaging over units preserving the data. No comparable icosahedral action or convergence theorem was found for Hydras. First exhibit equivariance and show the invariant separates the desired orbits.|

These priorities address the structural and dependency questions of *Formalization and Investigation of Cross-Prime Analysis.md*, §§4–7. The tower proposal in *tower formulation of collatz conjecture.md* concerns skipping even steps. Its tail relation needs an equivalence closure and a representative rule. It is distinct from additive ideal congruence. The informal discussion notes were motivation only. This investigation supplies no Collatz convergence result.

## Bibliography and access record

Paths are repository-relative. [Checksums](SHA256SUMS) identify the exact local copies. Dates for unversioned Reed notes are PDF creation metadata in Pacific time, not asserted publication dates. Attribution of unsigned course writeups follows [Shurman’s Reed index](https://people.reed.edu/~jerry/361/lectures/mats.html). [Q] and [F] acknowledge Paul Garrett’s writeups. Surveyed selected sections, not complete books or the entire course archive.

* **[S]** Maxwell C. Siegel, [*The Hydra Map and Numen Formalisms for Collatz-Type Problems*](https://arxiv.org/pdf/2601.17030v5), arXiv:2601.17030v5, 29 Nov 2026, §§2–3, 5–7. Pre-existing `resources/2601.17030v5.pdf`. Version from the local title page.
* **[I]** Jerry Shurman, [*The Ideal Class Number Formula for an Imaginary Quadratic Field*](https://people.reed.edu/~jerry/361/lectures/iqclassno.pdf), 38 pp., 2026-08-07. `resources/iqclassno.pdf`.
* **[U]** Cris Poor, Jerry Shurman and David S. Yuen, [*Self-Duality of ℚp and ℝ via the Solenoid*](https://people.reed.edu/~jerry/361/lectures/unitaryduals.pdf), 5 pp., 2026-07-27. `resources/unitaryduals.pdf`.
* **[Q]** Jerry Shurman, [*Quadratic Reciprocity, after Weil*](https://people.reed.edu/~jerry/361/lectures/qrweil.pdf), 11 pp., 2023-01-31. `resources/qrweil.pdf`.
* **[H]** Jerry Shurman, [*Hecke Characters Classically and Idèlically*](https://people.reed.edu/~jerry/361/lectures/heckechar.pdf), Def. 6.1, §§6–7, 12 pp., 2026-05-01. `resources/heckechar.pdf`.
* **[F]** Jerry Shurman, [*Fujisaki’s Lemma, after Weil*](https://people.reed.edu/~jerry/361/lectures/fujisaki.pdf), 3 pp., 2012-12-23. `resources/fujisaki.pdf`.
* **[G]** Jerry Shurman, [*Geometry of the Quintic*](https://people.reed.edu/~jerry/Quintic/quintic.pdf), [Wiley, 1997](https://books.google.com/books/about/Geometry_of_the_Quintic.html?id=URHnD88S_FAC). `resources/quintic.pdf`, Reed copy, 208 PDF pages, revision unspecified. Text extraction unreliable. Visually sampled preface, contents and printed p. 189. Chapter 3 is a reading lead only.
* **[M]** Fred Diamond and Jerry Shurman, [*A First Course in Modular Forms*](https://doi.org/10.1007/978-0-387-27226-9), Springer GTM 228, 2005. No local copy. Full authorized text not examined. Section pointers from previews and [E]. The moduli identification was cross-checked through the authors’ correction, without auditing the theorem’s proof.
* **[E]** Diamond and Shurman, [third-printing errata](https://people.reed.edu/~jerry/MF/errata3.pdf), §3.7 entry pointing to Thm. 1.5.1. Web excerpt only.
* **[K]** Stefan Kohl, [Gaeta 2003 poster on residue-class-wise affine mappings](https://stefan-kohl.github.io/rcwa/slides/gaeta2003poster.pdf), Def. 1 and accompanying monoid statement. Web excerpt only. External comparator. No GAP package or implementation examined.

Local notes cited by filename are under `research-notes/`. The underlying talk, social posts, Bernstein–Lagarias paper and earlier papers cited by Siegel were not independently reviewed. The finite calculations above do not rely on their claims.
