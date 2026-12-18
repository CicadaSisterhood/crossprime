# Elementary arithmetic of Hydra families

Crossprime · Research backlog · 17 December 2026

**Deferred investigation.** Revisit after the consolidation milestone and literature review. This is a proposal for a bounded experiment. It assigns no task number and makes no classification or priority claim.

## The question behind the examples

Task 009 and the pure-period example in §4.3 of the post-Task 009 reconciliation use the same linear operator. Changing a translation changes which symbolic histories yield integral points. In both examples one can exclude periodicity by looking at the first output coordinate modulo 2.

How much of that behavior can we predict from the coefficients alone? In particular, can we describe whole families by congruences, then construct examples inside those families deliberately?

Keep three questions separate.

1. Which residue classes can the arithmetic map reach after one or more steps?
2. Which formal words have integral fixed points with a nonintegral intermediate state?
3. Which of those points are genuine numen values and provably nonperiodic under the assembled map?

A bad intermediate state disqualifies an itinerary. The endpoint might still lie on another cycle.

## Start with a lattice and two integer matrices

Use $O=\mathbb Z[\sqrt2]$ in coordinates $(a,b)$, with $P=(\sqrt2)=2\mathbb Z\times\mathbb Z$. Write $e=(1,0)^T$ and $D=\operatorname{diag}(2,1)$. Every input with label $j$ has a unique expression $je+Dz$ for $z\in\mathbb Z^2$.

Parameterize the branches by integer matrices $A_j$ and integer vectors $t_j$:

$$
B_j(y)=A_j D^{-1}(y-je)+t_j,\qquad
B_j(je+Dz)=A_jz+t_j.
$$

Here $t_j$ is the value at the chosen representative. The constant term of the affine formula is $c_j=t_j-jA_j e/2$. Confusing the two would change the experiment.

Use nonsingular $A_j$, $t_0=0$ and $\det(I-A_0D^{-1})\ne0$. Check exact selection by inspecting the first column of each $A_j$. On the wrong coset the only possible fractional contribution is half that column, up to sign. At least one entry must be odd. Verify all additional source hypotheses separately before treating an example as evidence about CorrPrin.

Begin with $A_0=A_1=A$. The formal multiplier at width $k$ is then $R^k$ for $R=AD^{-1}$. Holding $A$ fixed while varying $t_1$ isolates the contribution of the translation. Use unequal matrices as a control.

## Experiment 1 — Which outputs can occur?

For each branch the arithmetic image is $t_j+A_j\mathbb Z^2$. Begin with the first row $(r_j,s_j)$. Its attainable first coordinates form the progression

$$
(t_j)_1+\gcd(r_j,s_j)\mathbb Z.
$$

Use this as a cheap exclusion test. Passing it leaves the second coordinate and the coupling between coordinates unchecked. For a proposed endpoint $x$, solve $A_jz=x-t_j$ over the integers by Cramer's rule. Record the two divisibility checks for each branch. If neither branch admits a solution, the endpoint has no predecessor and cannot be periodic.

Questions for the first pass:

- Which coefficient congruences force every output into one selector class? What changes if the two branches force opposite classes?
- When both labels occur, how often does the full integer system exclude a predecessor that the first-coordinate test permits?
- Compare odd and even $\det A_j$ with the local pullback criterion in the [correspondence note](../../docs/research/correspondence-after-task009.md). Separate obstructions at 2 from divisibility failures at unrelated primes.
- If extending to two steps, track the same intermediate point through both edges. Two separately realizable transitions between labels need not concatenate.

## Experiment 2 — Design a family from a desired false positive

Keep the common linear part and write $B_0(y)=Ry$, $B_1(y)=Ry+c$. Start with the low-digit-first word $10$, so the fixed equation is $B_1(B_0(x))=x$. Work backwards from a proposed integral $x$ using

$$
c=(I-R^2)x,\qquad t_1=c+Re.
$$

Seek elementary conditions on $A$ and $x$ under which all of the following hold.

- $t_1$ is integral and the two branches have exact selection.
- $Rx$ is nonintegral.
- The arithmetic image excludes $x$, ideally by a single congruence.
- Every word contracts at a common place. For a first search, take $A$ entrywise divisible by 3 so that $R$ contracts in the coordinate max norm at 3.
- The selecting-place norm test holds in the weighted norm $\max(|a|_2,|b|_2/\sqrt2)$. Exhibit a vector with expansion and justify boundedness.

Verify convergence from seed zero along **both** even and odd widths before asserting the value at $-1/3$. Record separately whether the same coefficients admit an eventually periodic example with a genuine prefix. A useful first result would be an infinite parameter family with an elementary proof and an explicit account of which parameters amount only to a change of coordinates.

## Experiment 3 — Return to the digit polynomial

For a common linear part and a width-$k$ binary word $u$, put $f_u(T)=\sum_{i=0}^{k-1}u_iT^i$. Then

$$
B_u(y)=R^k y+f_u(R)c.
$$

Reduce powers using $R^2=(\operatorname{tr}R)R-(\det R)I$. Can two scalar recurrences for the coefficients of $I$ and $R$ turn integrality of a periodic candidate into a tractable divisibility test? Compare words of equal length and Hamming weight in different orders. Keep the declared width even if the highest digits vanish.

Solve $(I-R^k)x=f_u(R)c$ exactly. Keep singular cases separate. Check all intermediate phases, seed convergence and actual return independently. For a fixed system, distinguish dependence on trace and determinant from dependence on the placement of $e$, $P$ and $c$ in the lattice.

## Controls and stopping rule

| Control | Calculation to reproduce |
|---|---|
| Task 009 | $A=\left(\begin{smallmatrix}0&6\\3&3\end{smallmatrix}\right)$, $t_1=(0,18)$. First coordinates are multiples of 6. The value $(-9,-18)$ is missed. |
| Reconciliation §4.3 | Same $A$, $t_1=(26,23)$. First coordinates are even. The value $(-1,-1)$ is missed. |
| E06, reconciliation §4.4 | Both output labels occur. Test $(1,1)$ against each full image lattice. |
| Corrected forward pair, §4.2 | Check whether any output test explains failure of visibility for the actual cycle $(0,\pm1)$. |
| Shortened Collatz | $B_1(1/3)=1$ checks why a denominator prime to the selector requires separate treatment. |

Stop the first pass after Experiments 1 and 2 for width two. Return a small table of coefficient conditions, explicit witnesses and proofs or counterexamples to the proposed implications. Distinguish sufficient conditions from classifications. If a finite search is used, state its bounds, retain exact arithmetic and explain all exclusions. Defer wider words and general infrastructure until the first pass identifies a question they would resolve.

## Reading path

- [Task 006a–009 results](../../agent_work_product/Task006a-009-results.md) and [Lean conclusion](../../Crossprime/Converse/Conclusion.lean)
- Post-Task 009 reconciliation, §§4–5 and 7.2, especially the distinction between ambient and reachable states
- [Intrinsic state spaces](intrinsic-state-spaces.md) and [periodic-word measures](periodic-word-measures.md)

Before claiming novelty, check the consolidation bibliography for residue-class-wise affine maps, generalized Collatz systems, integer lattice images and matrix digit expansions.
