# Correspondence after Task 009

Crossprime · Research ground · 17 December 2026

**Historical context.** The Lean claims below refer to [Conclusion.lean](../../Crossprime/Converse/Conclusion.lean) and the [Task 006a–009 report](../../agent_work_product/Task006a-009-results.md) at revision `4a9c85d`. The source interpretation remains subject to human review. The proposed repairs are paper arguments. This note commissions no work.

**18 December review.** See [C01–C06](claim-provenance.md#milestone-i), [the three independent controls](claim-provenance.md#controls) and [the recovery arguments](claim-provenance.md#recovery). Milestone I is closed for the named readings. The conditional deductions here remain informal.

## Which implication survived the test?

Write $B_j(y)=r_j y+c_j$ for an affine branch on a number field $K$, and $H$ for the map on $O=\mathcal O_K$ that selects $j$ by the residue of its input modulo $\Lambda$. Use a lift $b_j$ of each label. A word acts outermost letter first, so $B_{01}=B_0\circ B_1$. In forward time the input to this composition encounters branch 1 first.

[Siegel v5](https://arxiv.org/pdf/2601.17030v5), Theorem 6.1, pp. 19–20, relates periodic points to integral values of the numen at rational $p$-adic integers, with $p$ the alphabet size. Its contraction test ranges over positive integer codes and allows the place to depend on the code. Its expansion test uses one finite place over the selecting ideal for every branch. The limit in the conclusion carries no place index.

For fixed $K=\mathbb Q(\sqrt2)$ and $\Lambda=(\sqrt2)$, Lean refutes the implication from a rational code with integral value to periodicity. The supplied place must witness contraction for some positive code. Moving that place into an existential premise gives an equivalent implication because the conclusion does not mention the place. See `readings`, `concrete`, `not_specified` and `not_existential` in `Crossprime.Converse`. The proof does not quantify over all global fields or require agreement of values across completions. The witness works even if a single place must contract every nonempty word.

## Keep the intermediate state visible

In coordinates $a+b\sqrt2=(a,b)$, take

$$
R(a,b)=(6b,3a/2+3b),\qquad B_j(y)=Ry+(0,33j/2).
$$

For integral inputs the output is integral exactly when $a\equiv j\bmod 2$. At the place $A$ over 3 the max norm gives $\|R\|_A\le 1/3$. At the selecting place $P$ the operator norm is $\sqrt2$, yet $R^{-1}(1)$ lies outside the unit ball.

The code $-2$ begins with zero and continues with ones. Set

$$
w=(-9,-3/2),\qquad B_1(w)=w,\qquad x=B_0(w)=(-9,-18).
$$

At every width $N\ge1$ the evaluation is $x-R^Nw$. Thus the full sequence converges to $x$ at $A$. But $w\notin O$, and the actual first step from $x$ uses branch 1. The Lean proof of nonreturn excludes **every** positive return time. A mismatched first label alone would not exclude another periodic itinerary.

Two separate checks are needed after (6.63)–(6.64). A formal fixed point must follow the selected branches, and a prefix ending in $O$ must carry enough information to justify its intermediate states. Exact integrality only says

$$
O\cap B_j^{-1}(O)=b_j+\Lambda.
$$

Dropping the intersection changes the assertion. An operator norm above one supplies no lower bound in every direction.

## A sufficient condition worth testing

Suppose a global formal tail and prefix have already been obtained, with $B_v(w)=w$, $v$ nonempty, and $B_u(w)=x\in O$. Allow the empty prefix. Take a set $D\subseteq K$ containing $O$, partitioned into $D_j$ extending the residue classes on $O$. Assume

$$
B_j^{-1}(D)=D_j
$$

as subsets of **all of** $K$. Pull back from $x$ through the prefix and then once around the block. Each predecessor belongs to the indicated piece. Hence the assembled map on $D$ has a cycle through $w$, and $x$ is a forward iterate on that cycle. Since $H$ preserves $O$, the cycle through $x$ lies in $O$.

This proof uses a partition and inverse images. It needs no topology on $D$. The equality may be far stronger than necessary because only predecessors occurring in rational histories matter.

### A concrete test over rational primes

Here is a paper deduction to check independently. For each rational prime $q$ dividing $[O:\Lambda]$, take $L_q=O\otimes\mathbb Z_q$, $J_q=\Lambda\otimes\mathbb Z_q$ inside $K\otimes\mathbb Q_q$. Use the entire rational-prime component so that every $\mathbb Q$-linear part extends. Correct global branches imply $r_j J_q\subseteq L_q$ by subtraction and extension of scalars. Since $B_j(b_j)\in O$, exact local pullback is equivalent to $r_j J_q=L_q$. For invertible $r_j$, the index formula gives

$$
v_q([L_q:r_jJ_q])=v_q(\det r_j)+v_q([O:\Lambda]).
$$

Thus a determinant test suffices **given the inclusion**. Intersect the conditions $y\in L_q$ on global $y$ at these primes to obtain $D$. The simultaneous congruences modulo $J_q$ give one label by the primary decomposition of $O/\Lambda$. The exact local equalities give the required global pullback on $D$.

For Task 009 the right side at 2 is $0+1=1$. The image misses an index-two factor. For the [Task 004](../../agent_work_product/Task004-results.md) all-zero cycle example the branch 1 determinant is $9/4$, so the inclusion with index-two selector would be impossible. **That example is withdrawn.** Its proposed branch $B_1(a,b)=(3(a-1)/2,3b/2)$ sends the correctly labeled input $(1,1)$ outside $O$. The earlier seminar accepted this example too quickly.

The checked seminar correction is $B_1(a,b)=(3(a-1)/2,3b)$, leaving $B_0(a,b)=(a/2,-b)$ unchanged. Now parity is exact, the norm at 3 is $1/3$ for branch 1 and 1 for branch 0, and input 1 witnesses expansion at $P$ for both linear parts. Both determinants have valuation $-1$ at 2. This passes the canonical positive-code test. Its zero block is neutral in the second direction.

## Forward visibility deserves its own test

For the corrected pair, $(0,\pm1)$ form a zero-label two-cycle. Every positive canonical binary spelling contains a one, while every zero-seeded evaluation stays on the rational axis. At 3 this axis is closed. At an arbitrary completion, a rational code has a finite prefix and repeating block of width $k>0$ with $s$ ones. On the axis the block slope $3^s/2^k$ differs from 1. If the evaluations converge, remove the prefix by its scalar inverse along the complete-block subsequence. Its limit is the unique rational fixed point. Reapplying the prefix gives a rational limit, excluding $\pm\sqrt2$ by injectivity. This covers eventually zero streams too.

For a positive forward theorem, take a cycle phase fixed by a word whose multiplier contracts in a compatible completion. Keep the block width. For each partial block the error after $m$ complete blocks is the $m$th multiplier power applied to a fixed remainder error. Finitely many remainders give full convergence. Test the all-zero case separately whenever only canonical positive spellings are covered.

## Review outcome

The [source ledger](hydra-formalism-review.md) records the digit, domain and place qualifications. Compatible inverse-prefix extraction works under the hypotheses of A04. W03 and W04 answer the pure-period question negatively, including a common linear part in W03. A06 gives the scalar comparison and A05 records why an ambient lattice equality can be too strong. General recognition on attainable histories remains open.

See also [Intrinsic state spaces](../../investigations/backlog/intrinsic-state-spaces.md) and [State and measure duality](../../investigations/backlog/state-measure-duality.md).
