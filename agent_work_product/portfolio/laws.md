# Uniform block estimates for periodic-word measures

**Scope.** Bounded investigation commissioned by the lead agent from `investigations/backlog/periodic-word-measures.md`: test a uniform theorem or obstruction, give an exact nontrivial example, and identify possible uses outside the Hydra setting. This note is an informal mathematical report; no Lean implementation or novelty claim is made.

## Finding: a very strong uniform certificate

Let an alphabet have size $p$, and let each letter act on a normed space by an affine map with linear part $M_j$. Choose finite bounds $L_j\geq\|M_j\|$. For a width-$k$ word $u$, put $L(u)=\prod_{i<k}L_{u_i}$. For any $t>0$, define
\[
q_t=\frac1p\sum_{j=0}^{p-1}L_j^t.
\]
If $q_t<1/p$, then **every** width-$k$ word satisfies $L(u)<1$, for every $k\geq1$. Indeed the number of words with $L(u)\geq1$ is at most
\[
\sum_u L(u)^t=\left(\sum_jL_j^t\right)^k=(p q_t)^k<1,
\]
and this count is a nonnegative integer. Thus each block is a strict contraction and has a unique fixed point in a complete space. This is a valid all-width conclusion, stronger than an exponentially small bad fraction.

The condition is extremely restrictive. If any branch bound is at least one, then $q_t\geq1/p$ for every $t>0$; consequently this particular moment argument cannot certify that every word contracts. Even when it does apply, it gives contraction and fixed points, not integrality, admissible branch itinerary, global-ring membership, or a Correspondence Principle. It is therefore an analytic certificate, not an arithmetic exclusion theorem.

## Exact obstruction: the corrected W02 control

Use the two-dimensional affine branches recorded as W02 in the repository:
\[
B_0(a,b)=(a/2,-b),\qquad B_1(a,b)=(3(a-1)/2,3b).
\]
At the stated $A$-place their operator norm bounds are $L_0=1$ and $L_1=1/3$ (both coordinates give these norms in the 3-adic sup norm). For width $k$, a word with $r$ ones has $L(u)=3^{-r}$. Exactly one word, $0^k$, has $L(u)=1$; all other $2^k-1$ words are strict contractions. The fraction of noncontracting blocks is exactly $2^{-k}\to0$, while the exceptional block remains present at every width.

Here
\[
q_t=(1+3^{-t})/2>1/2=1/p,
\]
so the sufficient all-word certificate correctly fails. More decisively, $B_0^2(a,b)=(a/4,b)$, whose fixed points include $(0,1)$ and $(0,-1)$. They form the genuine zero-label two-cycle under $B_0$. This verifies that the one exceptional word can encode actual periodic arithmetic data; counting it as negligible loses exactly the case the correspondence question must retain. This is consistent with the repository's W02 audit, which also records that these cycle points are not values at rational binary codes in any completion. The latter non-recovery claim is taken from that existing audit, not independently reproved here.

This example is nontrivial in the needed sense: almost every block at large width passes the strict-contraction test, but the all-zero word has a neutral direction and gives a genuine cycle. No estimate of the form “the bad fraction tends to zero” can imply absence of a bad word. To force absence by a first-moment count, one needs a bound strictly below $2^{-k}$ on the bad-word probability at width $k$, whereas this example has exactly $2^{-k}$.

## Relation to the primary source

I examined Maxwell C. Siegel, *The Hydra Map and Numen Formalisms for Collatz-Type Problems*, arXiv:2601.17030v5, dated 17 January 2026 / submitted version v5 dated 29 November 2026: <https://arxiv.org/abs/2601.17030> (PDF examined: <https://arxiv.org/pdf/2601.17030v5>). Section 6, pp. 14–15, Lemma 6.1, equations (6.20)–(6.25), states an almost-everywhere extension under the product-of-branch-norms condition and a pointwise digit-density criterion; uniform convergence is separately asserted when every branch norm is strictly below one. The source explicitly distinguishes these claims. The moment/counting observation above is an independent elementary deduction and does not verify or refute the lemma's pointwise density clause. The paper's Theorem 6.1 is the stated Correspondence Principle; the report here does not treat its arithmetic conclusion as implied by the measure argument.

## Possible uses outside Hydra maps

The counting lemma applies unchanged to finite families of affine maps and, with submultiplicative bounds, to operator-valued digit cocycles. It can be used as a sufficient condition for every finite word map to contract, hence for unique fixed points of all periodic codes in iterated-function-system models. In random products it provides a simple exponential-moment bound on the proportion of words whose product norm reaches a threshold. For lattice or automaton applications, however, it only controls norm growth: exact endpoint membership and symbolic admissibility require separate arithmetic checks. W02 is a concrete warning against promoting the probabilistic estimate to a classification result.

## Verification and limits

The algebraic count is proved in the text. The W02 word counts, norm products, and $B_0^2$ formula are exact computations. No program or Lean checker was used. No second primary source was needed for this general elementary estimate; the only literature source examined directly was the v5 foundational paper above. The proposed uniform certificate is equivalent, when one can vary the exponent, to all supplied bounds being strictly below one (take the exponent large), and no broader arithmetic-exclusion theorem was established.

## Exact arithmetic event under the width law (lead)

For C05 and W03, sample all $2^k$ declared width-$k$ words equally. Every formal block has a unique rational fixed point, since $R^k$ contracts at 3 and $I-R^k$ is rational and nonsingular. All phases converge from zero. Ask for an integral fixed point **with every phase selected**. Every assembled output has even first coordinate, so on a genuine cycle all labels must be zero. Then contraction forces the fixed point to be zero, which works. The probability is exactly $2^{-k}$ in either model for every $k>0$. This counts words, without identifying rotations. It excludes every word with a one for this particular arithmetic event. Removing selection changes the result already for W03 at width two by the formal fixed point for 10.

More generally if output labels evolve by a function on the alphabet, cyclic histories project to periodic labels. There are at most as many possible declared words at width $k$ as letters fixed by the $k$th power of that function, since a start label determines all forward labels and reversal gives the composition order. For a relation given by a zero-one adjacency matrix $G$, the analogous upper bound is $\operatorname{tr}(G^k)$ by counting closed labeled walks with distinguished start. Neither estimate ensures compatibility of the intermediate arithmetic states. This separates a finite obstruction to legal cycles from estimates on affine norm products.
