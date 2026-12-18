---
title: Hydra Formalism: Critical Review and Research Notes
status: frozen for researcher review
created_on: 2026-12-16
revision: 0.2.0
---

# Hydra Formalism: Critical Review and Research Notes

## Scope and verification policy

Source: Maxwell C. Siegel, *The Hydra Map and Numen Formalisms for Collatz-Type Problems*, arXiv:2601.17030v5 (29 November 2026), https://arxiv.org/pdf/2601.17030v5. References below use the numbering and printed pages of that revision. This is an internal research ledger derived from two reading seminars, not a publication-ready erratum or a priority claim. Earlier papers and cited proofs have not been exhaustively compared. See [roadmap](roadmap.md) and [task queue](task-queue.md).

**18 December update.** The [claim ledger](claim-provenance.md) controls scope, evidence and corrections. Paper arguments and source judgments below have no independent kernel status. See [the version comparison](claim-provenance.md#source-boundaries). The freeze remains in force.

## §3 — Local operators

### E01. Remark 3.1: descent to completions

**Status.** L02–L03. Algebraic descent verified in Lean, discontinuity at a split place checked on paper.

Density alone does not extend an arbitrary global $F$-linear endomorphism continuously to a chosen local completion. Boundedness is required. For example, conjugation in a number field with a split prime can interchange local components; an operator mixing components need not descend to the selected component. The relevant projection-kernel criterion is developed in existing Crossprime work. Reuse that criterion and distinguish the global map, scalar extension to a product of local fields, and descent to an individual factor.

### E02. Proposition 3.1: simultaneous scalar-isometry factorization

**Status.** L01. Task 001 verified the number-field obstruction using $(a,b)\mapsto(a,2b)$ at the ramified prime above 2.

The statement that every invertible linear operator decomposes as a scalar times an isometry at prescribed finite places would force equal norm distortion in every direction at each such place. This is false. An illustrative informal witness is $K=\mathbb Q(\sqrt2)$ at the inert prime 3, with $r(a+b\sqrt2)=3a+(b/3)\sqrt2$. Both $1$ and $\sqrt2$ have unit norm; their images have norms $1/3$ and $3$, respectively. No single scalar factor can explain both. The inert-prime illustration is separate from the Lean proof.

Downstream: an upper operator norm greater than one is not a uniform lower expansion bound. An invertible bounded operator with bounded inverse has uniform expansion when $\|r^{-1}\|<1$. Do not conflate this with lattice reflection.

## §5–6 — Branch domains, strings and numens

### E03. Digit encoding and zero padding (Definitions 6.1–6.4, Proposition 6.3)

**Status.** C03 and S02. Concrete padding distinction kernel-verified. Definition 6.5 requires a topology correction. Use the inverse limit with the base-power topology.

Siegel writes $H_{(j_1,\ldots,j_N)}=H_{j_1}\circ\cdots\circ H_{j_N}$, so chronological application order is reversed. The base-$p$ encoding places $j_1$ at the least significant position. Appending high-order zero digits leaves the encoding unchanged and, for centered systems, preserves evaluation at zero. It need not preserve the linear part $M_H$. Audit every use of $M_H(n)$, particularly hypothesis (i) of Theorem 6.1, and explicitly handle words ending in zeros and the all-zero word.

For uncentered proper systems the recursion seed is $x_0=(I-r_0)^{-1}c_0$; evaluation $H_u(x_0)$ is not in general the translation component of $H_u$. Preserve this distinction in the finite and infinite theories.

### E04. Lemma 6.1, (6.22)–(6.23): reversed density bounds

**Status.** N01–N02. Checked counterexample and restricted sufficient bounds on paper. Read frequencies at full width as in (6.30). In (6.29) the triangle estimate requires an inequality.

Let $f_j(N)$ be the proportion of digit $j$ in the first $N$ digits, counting padding. To bound the upper logarithmic growth rate of products of norms, one needs

$$\limsup_N\sum_j f_j(N)\log\|r_j\|_\ell\le\sum_j D_j\log\|r_j\|_\ell,$$

where $D_j=\liminf f_j(N)$ for contracting branches ($\|r_j\|_\ell\le1$) and $D_j=\limsup f_j(N)$ for expanding branches. Equation (6.23) assigns the opposite choices. For the real shortened Collatz numen, take alternating zero and one blocks, each sufficiently long to dwarf preceding blocks and, for one blocks, to make the multiplier product arbitrarily large. Both digits have lower density zero and upper density one. The printed criterion evaluates to $-\log2<0$, but the series terms in one blocks fail to tend to zero. This refutes the printed sufficient pointwise condition in that scalar example.

The almost-everywhere argument survives: under Haar probability on the base-$p$ symbolic space, digits are i.i.d. uniform, so the strong law gives average log norm $(1/p)\log\rho_{H,\ell}$. A negative value yields exponentially decaying upper bounds on the products, with bounded local operators and appropriate seed. In noncommutative systems the product of norms is an upper bound, not necessarily the actual product norm.

### E05. Lemma 6.1: uniqueness and uncentered boundedness

**Status.** N03–N04. Checked paper failures of the unqualified interpretations. At 3 the proper parity pair $5x/2+1,(3x+1)/2$ has seed $-2/3$ of size 3 and unit-size offsets. Use seeded increments. The two-branch $3x$ example distinguishes pointwise from almost-everywhere uniqueness. The continuous class is separate.

Continuity plus density of nonnegative integers gives uniqueness of continuous extensions of fixed finite evaluations. The functional equation alone need not specify values on exceptional symbolic orbits; measurable uniqueness up to null sets and pointwise uniqueness are separate questions. The canonical truncation-limit representative must be distinguished from arbitrary solutions. Establish the exact uniqueness hypotheses instead of relying on the convergence argument alone.

The bound by $\max_j|c_j|_\ell$ follows immediately for centered finite evaluations under nonarchimedean nonexpansiveness. For uncentered evaluations, include the seed or prove that it obeys the bound. If every translation is zero, avoid logarithms of zero in subsequent support estimates.

### E06. Theorem 6.1 converse under named readings

**Status.** [C01–C06](claim-provenance.md#milestone-i) are the controlling crosswalk. The Task 002 witness is now integrated in [Conclusion.lean](../../Crossprime/Converse/Conclusion.lean). For the specified and existential witnessing-place readings Lean proves a negative answer. The contraction quantifier in (i) ranges over positive canonical codes. The witness contracts every nonempty word at one place. The argument at $-2$ has global integral value but no positive return. The unindexed source and authorial intent require separate review.

See [W03 and W04](claim-provenance.md#controls) for two checked paper controls at $-1/3$. W03 retains the Task 009 linear part. W04 follows below.

#### Alternative informal witness from the seminar

For $K=\mathbb Q(\sqrt2)$, $\mathcal O_K=\mathbb Z[\sqrt2]$, and $\Lambda=(\sqrt2)$ (cosets distinguished by parity of $a$), set

$$H_0(a,b)=(3b,3a/2),\qquad H_1(a,b)=((3a-7)/2,6b-8).$$

Each branch sends integral pairs to integral pairs exactly on its designated parity class; $H_0$ is centered and $\det(I-r_0)=-7/2$. At the inert prime 3, the local norm is $\max(|a|_3,|b|_3)$ and both linear parts have norm $1/3$. At the ramified prime 2, $r_0$ is scalar multiplication by $3\sqrt2/2$ and has norm $\sqrt2$ (absolute value extending $|\cdot|_2$); $r_1(1)=3/2$ gives norm at least 2. The ideal valuation is 1 with uniformizer-normalized valuation. This verifies the norm tests on paper with the stated normalizations.

The formal cycle is $(1,1)\xrightarrow{H_0}(3,3/2)\xrightarrow{H_1}(1,1)$; its first step is inadmissible. The repeated composition $H_1\circ H_0$ contracts at 3 and has fixed point $(1,1)$, so the full digit truncations for $(1,0)^\infty$ give $X_H(-1/3)=1+\sqrt2$. The actual orbit begins $(1,1)\to(-2,-2)\to(-6,-3)\to(-9,-9)\to(-17,-62)$. Both coordinates remain negative thereafter; on negative integral pairs each branch increases the maximum absolute coordinate strictly (for $H_0$, by at least $3/2$; for $H_1$, the first coordinate magnitude increases by at least $3/2$ and the second by more than 6 times). Hence nonreturn. This is an informal independent check, not a formal proof audit or a priority claim.

### E07. Theorem 6.1: additional proof obligations and candidate repairs

**Status.** [W01–W02](claim-provenance.md#controls) withdraw Task 004's $3b/2$ second coordinate and check the $3b$ correction. The latter separates the forward implication from arithmetic pullback. [A01–A06](claim-provenance.md#recovery) supply conditional paper arguments, including prefixed scalar recovery and label rigidity. A scoped verified repair remains open.

- Forward representation: an admissible periodic word with contractive linear part in some completion yields a fixed point via the Neumann series. If $H_u(x)=Mx+C$, the value is $(I-M)^{-1}C$. Establish convergence along every truncation length (including incomplete blocks), not just repeated full blocks. Handle all-zero itineraries and padding separately; properness alone excludes fixed points of $r_0$ other than zero, not all periodic points of $r_0$.
- Scalar admissibility: for an integral scalar branch $a_jx+c_j$, taking differences from an integral representative gives $\mathcal O_K\cap a_j^{-1}\mathcal O_K=\Lambda$. Thus at each prime $P$, $v_P(\Lambda)=\max(0,-v_P(a_j))$. At primes dividing $\Lambda$, all branches expand and $|c_j|_P\le|a_j|_P$. If a point leaves the local unit ball there, every subsequent affine branch strictly increases its norm. Primes outside the ideal cannot introduce denominators from integral inputs. This proves the scalar *integral formal cycle* admissibility claim; it does not by itself establish the full prefixed rational converse.
- Eventually periodic strings: a finite prefix acts after evaluation of the periodic tail. The resulting value may be globally integral even when the tail value is not. Global integrality at the output does not imply global integrality at the input of a branch; Definition 5.4 assumes an integral input. Example: shortened Collatz $H_1(1/3)=1$. Audit page 20's claimed local correctness and admissibility of the prefix separately. If both are already established, a cycle meeting a forward-invariant subset lies entirely in it; this repairs the final integrality inference without a backward-integrality assumption. The local argument must account for all relevant prime factors of the ideal, rather than assume one place detects every coset.
- Explicit itinerary domains provide an unconditional finite correspondence: $\operatorname{Fix}(H^n)=\bigcup_{|u|=n}(\operatorname{Fix}(H_u)\cap D_u)$. The harder theorem asks when $D_u$ is redundant for integral fixed points. Examine Task 002's inverse-lattice condition.
- Symbolic rigidity is a separate candidate theorem: if an eventually periodic argument yields an integral value under suitably repaired hypotheses, must it be purely periodic? An admissible prefix following an admissible cycle just rotates the periodic word, but admissibility must first be proved. Purely periodic arguments correspond to rational numbers in $[-1,0]$ with denominator coprime to the base, while eventually periodic arguments include all rational base-$p$ integers. These claims require encoding conventions, including composite bases, to be stated precisely.

### R01. Derived regularity observation (not an erratum)

For centered systems with bounded local linear maps and $q=\max_j\|r_j\|_\ell<1$, a uniform tail bound is $Cq^N/(1-q)$, where $C=\max_j|c_j|_\ell$. The resulting numen is Hölder with exponent $-\log q/\log p$ in the standard prime-base metric. For a shared prefix of length $N$, the exact difference is the prefix operator applied to the difference of tail evaluations. Investigate local distortion, cylinder-specific contraction, exclusion bounds and multifractal regularity when uniform contraction fails. No novelty or exact local-exponent claim is made. Classical shortened Collatz has no place of strict contraction for both branches, so the global Hölder result does not apply directly.

## §7 — Harmonic analysis and probability

### E08. Page 21: Schwartz–Bruhat density

**Status.** F01, checked paper correction.

Locally constant functions are dense in $L^r$ for $1\le r<\infty$, not generally in $L^\infty$ with the essential supremum norm. Their uniform closure is the continuous functions on the compact symbolic group. Adjust the stated range.

### E09. Remark 7.2: finite averages versus Haar integration

**Status.** F01, checked paper counterexample.

The claim that convergence of $p^{-N}\sum_{n=0}^{p^N-1}f(n)$ implies Haar integrability and identifies the integral for arbitrary $f$ is false. The measurable indicator of the nonnegative integers has every finite average equal to 1 but Haar integral 0 because the set is countable. The continuous-function formula remains valid. Use dominated convergence of the actual truncation functions when available, not convergence of their numerical averages alone.

### E10. Definition 7.3: frequency space and trace pairing

**Status.** F02, checked conductor correction.

A characteristic function of a $K_\ell$-valued random variable is naturally defined on the dual of the entire additive local field. Here the random variable takes values in one fixed local field, not in a space of fields. For the trace-defined additive character over a finite extension of $\mathbb Q_q$, the annihilator of $\mathcal O_\ell$ is the codifferent $\mathfrak D_\ell^{-1}=\{t:\operatorname{Tr}(t\mathcal O_\ell)\subseteq\mathbb Z_q\}$. The trace pairing therefore identifies $\widehat{\mathcal O_\ell}$ with $K_\ell/\mathfrak D_\ell^{-1}$, not in general with the literal quotient by $\mathcal O_\ell$ (though a suitable normalization yields an isomorphic parametrization). Descent modulo a frequency subgroup requires almost sure support on its annihilator. For the literal quotient by the integer ring that support test is the codifferent. Check also the complex archimedean place: its full additive dual is two-dimensional real, not just $\mathbb R$. Use the full dual and compatible Haar normalizations.

### E11. Proposition 7.2, (7.34): dual operators

**Status.** F03, checked paper derivation and Task 002 countercheck.

For a continuous additive operator $r$, the dual action is $r^\vee(\chi)=\chi\circ r$. With the convention $\widehat\mu(\chi)=\mathbb E[\overline{\chi(X)}]$, Haar digit decomposition and the numen recursion imply

$$\widehat\mu(\chi)=\frac1p\sum_j\overline{\chi(c_j)}\,\widehat\mu(r_j^\vee\chi).$$

In trace coordinates this uses the trace adjoint $r_j^\dagger$, not generally $r_j$. The printed formula is valid for scalar multiplication and other appropriate self-adjoint operators, but cannot be assumed for arbitrary linear maps. This issue is independent of the failure of Proposition 3.1. Local descent is a prerequisite for defining the continuous dual action.

### E12. Proposition 7.3: stationary measure, signs, uniqueness, integrability

**Status.** F04–F05. See the checked paper replacements and their stated scope. No blanket validation of the printed proof.

Given a measurable numen defined almost everywhere, choose a measurable representative on the null exceptional set. The probability distribution exists directly as the pushforward of normalized Haar measure. Splitting the first digit from the independent Haar tail gives $Y\overset d=r_JY'+c_J$, hence $\mu=p^{-1}\sum_j(H_j)_*\mu$. No Wiener algebra or representation theorem is required for existence.

For Wiener test functions and consistent dual Haar measures, $\int f\,d\mu=\int\widehat f(t)\widehat\mu(-t)\,dt$. The printed proof on pp. 26–27 has a sign discrepancy in its extendibility calculation. Integrability against the resulting probability measure is not equivalent to integrability against ambient Haar measure (the probability can be singular). Interpret (7.41) for bounded Borel functions or functions integrable against the actual pushforward. Uniqueness does not follow from self-similarity alone: prove it under the explicit negative-average contraction hypothesis, e.g. by coupling random compositions and showing their dependence on the starting point vanishes in probability. Distinguish existence, stationarity and uniqueness.

### E13. Propositions 7.4–7.6: finite duals and residue probabilities

**Status.** F04–F05. See the checked paper replacements and their stated scope. No blanket validation of the printed proof.

Use residue field cardinality $Q$, uniformizer $\pi$ and finite quotient $G_n=\mathcal O_\ell/\pi^n\mathcal O_\ell$. Then $|G_n|=Q^n$; its trace-parametrized dual is $\pi^{-n}\mathfrak D^{-1}/\mathfrak D^{-1}$. Under a character normalized to have annihilator $\mathcal O_\ell$, this is instead $\pi^{-n}\mathcal O_\ell/\mathcal O_\ell$. Proposition 7.4's cardinality is compatible with residue degree $[K_\ell:\mathbb Q_q]/e$ under suitable normalization; the concern is the simultaneous use of the unnormalized trace pairing. Audit (7.44) separately: its summation variables, target functions and multiplication in the stated abelian group need clarification.

For an integral-valued random variable the abstract inversion identity is

$$\Pr(X\equiv a\bmod\pi^n)=Q^{-n}\sum_{\chi\in\widehat G_n}\chi(a)\widehat\mu(\chi).$$

For bounded but nonintegral values, rescale to an integral-valued variable first, or use the correct annihilator of the support lattice. More generally, on the full field use characters trivial on the target congruence subgroup and integrate over its compact annihilator with appropriately normalized Haar measure. Audit the scaling signs, frequency quotient and zero-translation case in (7.45)–(7.49); do not assume a quotient character is well-defined on nonintegral arguments. The abstract finite-group inversion remains valid.

### R02. Spectral information loss (not an erratum)

The rational symbolic arguments form a Haar-null set. A pushforward distribution and its characteristic function are unchanged by arbitrary modifications of the numen on such a set. The distribution alone therefore cannot specify the individual rational-argument values of an arbitrary representative. This does not rule out spectral methods under additional regularity, functional equations, support constraints or a canonical truncation-limit representative. Study precisely which hypotheses recover the required pointwise information.

## Remaining review

The [claim ledger](claim-provenance.md#harmonic-analysis) records the sign, support, conductor and fiber corrections and ramified check. R01–R02 are research observations. The [baseline](roadmap.md) supersedes the original ordering suggestions. See the [review](literature-review.md) for historical qualifications.
