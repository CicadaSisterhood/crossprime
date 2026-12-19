# Measuring and predicting integral wrong values

Crossprime · Research backlog · 18 December 2026 · Seminar VI

**Deferred investigation.** The research freeze remains in force. This brief assigns no task number, changes no milestone and creates no dependency for other investigations. It records a question and a worked diagnostic for later review. No novelty claim.

## The question

How much can we predict about the failure of wrong-value exclusion from the arithmetic of the branches? In particular, can we tell which defects can actually be reached, how frequently they occur, and when they matter for correspondence?

The distinction already matters in a two-letter example. In W03, half of all local integral seeds give an integral wrong value for the word $10$. Among the seeds giving integral outputs the proportion is **one**. Yet the seed that makes this particular formal word close into a cycle has Haar measure zero. Any account of frequency has to explain what it counts and what it can miss.

The researcher's question arose while comparing Siegel's scalar argument with the rational-linear examples. The definitions and W03 calculation below are assistant-proposed seminar deductions for independent checking. The underlying example is the earlier agent construction in [reconciliation §4.3](../../agent_work_product/post-task009-reconciliation-results.md), recorded as W03 in the [claim ledger](../../docs/research/claim-provenance.md). The calculation has no Lean verification.

## What counts as a failure?

Start with a finite-dimensional space $V$ over $\mathbb Q_q$, a full lattice $L$, and a finite-index sublattice $J$. Let $b_j+J$ partition $L$. Use affine branches $B_j(y)=R_jy+c_j$ on $V$ with invertible linear parts, and assemble $H:L\to L$ by the indicated labels. Assume exact local selection

$$
L\cap B_j^{-1}(L)=b_j+J.
$$

Check this hypothesis in each model. Global exactness can involve several primes. At a split prime distinguish a single factor from the full rational-prime component of the ledger's A05.

Write words in composition order, so $B_{10}=B_1\circ B_0$ applies branch zero first. For a word $v$ of length $n$, use normalized additive Haar measure $\mu(L)=1$ and define sets of **seeds** in $L$.

| Set | Membership test for $z$ |
|---|---|
| $A_v$ | Each branch agrees with the selector at its input, in order of application. |
| $I_v$ | $B_v(z)\in L$. |
| $F_v=I_v\setminus A_v$ | The endpoint is integral despite an incorrect itinerary. |
| $W_v$ | $z\in I_v$ and $B_v(z)\ne H^n(z)$. |

Thus $W_v\subseteq F_v\subseteq I_v$. Keep $F_v\setminus W_v$ visible. It records an incorrect itinerary that ends at the correct value. Siegel's comparison of values is relative to the seed and length. The same output may be legitimate in another history. Counting distinct outputs would require a separate convention.

Report $\mu(I_v)$, $\mu(F_v)$ and $\mu(W_v)$ together. Where $\mu(I_v)>0$, also report $\mu(W_v)/\mu(I_v)$. Leave the ratio undefined for a zero denominator. If $v$ also varies, specify its law. Averaging the conditional ratios weights words differently from conditioning a joint sample of seeds and words.

## What the one-branch index can see

Recenter at $b_j$. Since $B_j(b_j)\in L$, the full predecessor set is $b_j+R_j^{-1}L$. Subtracting correct inputs gives $R_jJ\subseteq L$. The finite quotient

$$
R_j^{-1}L/J\cong L/R_jJ,
\qquad
\delta_j=\log_q[L:R_jJ]=v_q(\det R_j)+v_q([L:J])
$$

has $q^{\delta_j}$ classes. After translating by $b_j$, the zero class gives the intended inputs. Exact local selection puts every other class entirely outside $L$.

The index counts ways back in. **Can a wrong first step land in one of those classes?** This is already a question about composition. Indeed, exact selection gives $F_j=W_j=\varnothing$ for every single letter, however large the index. For two letters, inspect the intersection of $B_i(L\setminus(b_i+J))$ with the exterior classes of $B_j^{-1}L$ for $B_{ji}$. Keep track of the original seeds when measuring the intersection.

## Worked diagnostic · W03

Take $V=\mathbb Q_2^2$, $L=\mathbb Z_2^2$, $J=2\mathbb Z_2\times\mathbb Z_2$. The selector reads the parity of $a$ in $z=(a,b)$. Set

$$
R=\begin{pmatrix}0&6\\3/2&3\end{pmatrix},
\qquad c=\binom{26}{43/2},
\qquad B_j(z)=Rz+jc.
$$

For integral inputs the second output coordinate is integral exactly when $a\equiv j\pmod 2$. Both first coordinates are even. Each branch has $\delta_j=1$ since $\det R=-9$ and $[L:J]=2$.

For $10$, direct composition gives

$$
B_{10}(a,b)=R^2z+c
=\left(9a+18b+26,\frac{9a+43}{2}+18b\right).
$$

The endpoint is integral exactly when $a$ is odd. Such a seed already violates the prescribed first step. An even seed follows branch zero to another even first coordinate, so it cannot legitimately take branch one next. Thus $A_{10}=\varnothing$.

On odd seeds the actual two steps give $H^2(z)=R^2z+Rc$. The first coordinates of $Rc$ and $c$ are respectively $129$ and $26$, so equality is impossible. Therefore

$$
W_{10}=F_{10}=I_{10}=(1+2\mathbb Z_2)\times\mathbb Z_2,
\qquad \mu(W_{10})=\tfrac12.
$$

The coset computation also identifies exactly the global seeds in $\mathbb Z^2$ with this property, since only powers of two occur in the denominators. An exact-rational spot check on $-16\le a,b<16$ gave 512 integral wrong endpoints among 1,024 seeds. The parity argument establishes the unrestricted statement.

**The exceptional seed.** Imposing $B_{10}(z)=z$ cuts the entire coset down to $(-1,-1)$, since this point is fixed and $\det(I-R^2)=55$. Its formal intermediate state is $(-6,-9/2)$, while $H^2(-1,-1)=(102,81)$. To exclude *all* positive returns, use the actual first successor $(20,17)$ and invariance of the positive cone. The separate convergence argument at 3 for $(10)^\infty$ is in W03. None of these last conclusions follows from the proportion $1/2$ alone.

## A bounded first investigation, if commissioned

1. **Compare matched examples.** Keep $R$ and the selector fixed. Compare Task 009 (C05–06) with W03, changing only the odd translation. Include the invariant-axis example in A05 as a control for accessibility and the scalar family in A06 as a control for exclusion. Record which local and global hypotheses each control actually satisfies.
2. **Compute short words exactly.** Start with widths one and two. Compare $A_v$ and $I_v$ by affine congruences, then intersect $I_v$ with each actual itinerary domain $A_u$ of the same width. On each piece solve $B_v(z)=B_u(z)$ as an affine equation, retaining empty, singular and identically equal cases. A congruence at fixed precision can establish integrality after denominators are cleared. Agreement modulo that precision alone cannot establish equality. Preserve exceptional equality sets even when they have measure zero.
3. **Test predictive power.** Which quantities can be bounded before enumerating histories? Compare branch indices alone, the positions of predecessor cosets, and their intersections with reachable images. Look for systems with matching proposed invariants and differing outcomes. If a statistic fails, identify precisely what it forgot. A convincing negative comparison is a successful outcome.
4. **Test relevance to correspondence separately.** Check which failures meet a formal fixed locus. For an eventual code retain a separate tail $B_v(w)=w$ and prefix $B_u(w)=x\in O$. The tail may lie outside $L$, as in C06. A test restricted to integral tail seeds will miss it. Record analytic convergence, global integrality, itinerary failure and exclusion of every positive return separately.

Return a small exact comparison table, a derivation or counterexample for the most informative candidate predictor, and explicit limits of transfer. Stop before general asymptotics, construction of new Hydra families or formalization. A result that requires enumerating every word should be described with that cost.

## Literature and connections

Begin with [Siegel, Part I v4](https://arxiv.org/pdf/2007.15936v4), Definition 17, Proposition 14 and Lemmas 6–7, and the [review of earlier wrong-value arguments](../../docs/research/literature-review.md#the-antecedent-cited-at-the-decisive-step). Compare the actual hypotheses and versions before attributing any extension. The present question concerns the frequency and location of failures under weaker arithmetic control.

Before assessing originality, supplement the [source index](../../references/annotated-bibliography.md) and [search log](../../references/literature-search-log.md) with targeted searches on wrong values, admissible words in residue-class-wise affine dynamics, preimages of local lattices, and measures of affine congruence conditions. Check whether prior work counts seeds, words, images, or cyclic solutions and what it conditions on.

The [elementary families brief](elementary-arithmetic-of-hydra-families.md) asks how coefficients affect possible words. [Intrinsic states](intrinsic-state-spaces.md) asks which histories can occur. [Periodic-word measures](periodic-word-measures.md) and [state–measure duality](state-measure-duality.md) suggest ways to vary the sampling law. [Hydraspace measures](Metrics%20and%20Measures%20on%20Hydraspaces.md) would vary the system itself. Each changes the population under study. None is a prerequisite for the finite comparison above.
