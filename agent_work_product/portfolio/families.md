# Width-two arithmetic families: first pass

Crossprime · bounded backlog experiment · 26 December 2026

## Objective and scope

This note carries out only Experiments 1 and 2 at width two from [the elementary-family backlog](../../investigations/backlog/elementary-arithmetic-of-hydra-families.md). It records exact image-lattice checks and one sufficient infinite family. No classification or novelty claim is made. Computations below use integer and rational arithmetic; the proofs are the displayed divisibility arguments, not finite-search extrapolations.

Use coordinates $O=\mathbb Z^2$, selector $P=2\mathbb Z\times\mathbb Z$, $e=(1,0)^T$, $D=\operatorname{diag}(2,1)$, and
\[
B_j(je+Dz)=A_jz+t_j.
\]
For any nonsingular $A$, an endpoint $x$ belongs to $t+A\mathbb Z^2$ exactly when both Cramer numerators
\[
\operatorname{adj}(A)(x-t)
\]
are divisible by \(\det A\). The first-row test is only the necessary condition $x_1-(t)_1\in\gcd(A_{11},A_{12})\mathbb Z$.

## Experiment 1: output classes and predecessor controls

| System and endpoint | First-coordinate image test | Full image-lattice result | What it isolates |
|---|---|---|---|
| Task 009: $A_0=A_1=\left(\begin{smallmatrix}0&6\\3&3\end{smallmatrix}\right)$, $t_0=0,t_1=(0,18)$, $x=(-9,-18)$ | Both branches have first coordinate $0\pmod 6$; $x_1=3\pmod6$. | No branch has a predecessor. | A single residue class excludes $x$. Here \(\det A=-18\) is even. |
| Reconciliation §4.3: same $A$, $t_1=(26,23)$, $x=(-1,-1)$ | Branch 0 gives $0\pmod6$, branch 1 gives $2\pmod6$; both outputs are even. | No branch has a predecessor. | Both labels' images together still lie in the even selector class. |
| E06: $A_0=\left(\begin{smallmatrix}0&3\\3&0\end{smallmatrix}\right),t_0=0$; $A_1=\left(\begin{smallmatrix}3&0\\0&6\end{smallmatrix}\right),t_1=(-2,-8)$; $x=(1,1)$ | Branch 0 fails mod 3. Branch 1 first row is $-2+3\mathbb Z$, so $1$ passes. | Branch 1 requires $z_1=1$, $z_2=9/6$, impossible. Thus no predecessor. | A first-coordinate pass is insufficient: the second coordinate fails divisibility by 6. \(\det A_0=-9\) is odd, while \(\det A_1=18\) is even. |
| Corrected forward pair: $A_0=\operatorname{diag}(1,-1)$, $A_1=3I$, $t_0=t_1=0$; $x=(0,1)$ or $(0,-1)$ | Branch 0 has all integer first coordinates. | $x=A_0(0,\mp1)$, so it has a predecessor on the stated zero-label 2-cycle. | Output-image exclusion cannot explain this cycle's invisibility from seed zero. |

For E06, the exact Cramer checks for branch 0 are $3\nmid1$ in both coordinates. For branch 1 they are
\[
z_1=\frac{1-(-2)}3=1,\qquad z_2=\frac{1-(-8)}6=\frac32,
\]
which makes the failure explicit. Branch 1 fails at 2 alone, while branch 0 fails at 3, whereas the first-coordinate test sees only the offset progression.

For common $A=\left(\begin{smallmatrix}0&6\\3&3\end{smallmatrix}\right)$, both branch determinants are $-18$; the associated $R=AD^{-1}$ has determinant $-9$, so its 2-adic determinant valuation is zero. With selector index two, the determinant equality in the correspondence note's local pullback criterion would require valuation minus one for the determinant of R, assuming the stated local inclusion. This explains a 2-adic backward-admissibility obstruction, but does not by itself identify all global image failures. In E06, the odd determinant of branch 0 does not prevent exclusion for the unrelated mod-3 reason above; determinant parity alone is not an output classification.

The shortened Collatz control $B_1(1/3)=1$ is not an endpoint image test on this $O=\mathbb Z[\sqrt2]$ lattice. It instead records a predecessor outside the integer domain whose denominator is prime to the selector prime 2. It must remain separate from the parity-image argument.

## Experiment 2: a common-linear-part family

Fix
\[
A=\begin{pmatrix}-6&-6\\-3&-6\end{pmatrix},\qquad
R=AD^{-1}=\begin{pmatrix}-3&-6\\-3/2&-6\end{pmatrix}.
\]
For every odd integer $m$, put
\[
x_m=(-3m,-3m),\quad c_m=(I-R^2)x_m=(213m,345m/2),\quad
t_{1,m}=c_m+Re=(213m-3,(345m-3)/2),
\]
and define $B_0(y)=Ry$, $B_1(y)=Ry+c_m$. Then $t_{1,m}\in\mathbb Z^2$ for odd $m$, and the parameterized branches have exactly the required lattice form.

**Exact selector.** The first column of $A$ is $(-6,-3)^T$. On the correct coset $je+D\mathbb Z^2$, the branch value is $Az+t_{j,m}\in\mathbb Z^2$ with $t_0=0$; on the other coset, the difference is a half of that column up to sign, whose second entry is nonintegral. Thus integral output occurs exactly on the prescribed parity class.

**False-positive fixed point and excluded predecessor.** By construction,
\[
B_1(B_0(x_m))=R^2x_m+c_m=x_m.
\]
Both first rows of (A) are ((-6,-6)). The branch 0 first coordinates are (6\mathbb Z); branch 1 first coordinates are
\[
(213m-3)+6\mathbb Z=6\mathbb Z\quad(m\text{ odd}).
\]
But ((x_m)_1=-3m\equiv3\pmod6). Therefore neither branch image contains (x_m). Since a periodic point must have a predecessor, (x_m) is not periodic under the assembled map. This is a sufficient family, not a classification.

**Intermediate state and contraction.** We have
\[
R x_m=(27m,45m/2),
\]
which is nonintegral for odd $m$. Every entry of $R$ has 3-adic absolute value $1/3$, so the coordinate max norm gives $\|R\|_3\le1/3$. Hence $R^2$ contracts by at most $1/9$. The pure repeated word $10$ has affine map $B_1\circ B_0$, fixed point $x_m$, and code value $1/(1-2^2)=-1/3\in\mathbb Z_2$. At widths $2d$, the zero-seeded truncation is $(B_1\circ B_0)^d(0)$; at widths $2d+1$, it is $(B_1\circ B_0)^d(B_1(0))$. Both converge to $x_m$, since for either fixed starting vector $y$, the error is $R^{2d}(y-x_m)\to0$. This explicitly checks even and odd widths.

At the selecting place use the stipulated weighted coordinate norm (\max(|a|_2,|b|_2/\sqrt2)). The vector (e) has norm one, while (Re=(-3,-3/2)) has norm (\sqrt2>1), so it witnesses expansion. The fixed matrix (R) is bounded in this norm: each of its four scalar entries has finite 2-adic absolute value, and the weighted maximum gives a finite operator bound. No assertion that expansion holds in every direction is needed.

The odd parameters give infinitely many examples with the same linear part and a fixed congruence obstruction. They vary the point and translation; the width-two argument does not classify them up to coordinate changes or claim that they are inequivalent. The initial small witness was located by an exploratory exact search over matrices whose entries were in \(\{-6,-3,0,3,6\}\), with nonsingular matrices and an odd entry in the first column, and points in \([-3,3]^2\). That bounded search is only a discovery record; it implies nothing beyond its finite box. The family proof above is independent of the search bounds.

## Source and verification record

The primary source inspected was Maxwell C. Siegel, *The Hydra Map and Numen Formalisms for Collatz-Type Problems*, arXiv:2601.17030v5 (29 Nov 2026), §§5–6, especially Definition 5.1 and Theorem 6.1, [PDF](https://arxiv.org/pdf/2601.17030v5). Its stated formalism fixes the branch/map and numen conventions; it does not state the matrix family above. The coefficient experiment and family are agent-derived. The Task 009 and E06 formulas were checked against [Task 006a–009 results](../Task006a-009-results.md), [post-Task 009 reconciliation, §§4.3–4.4](../post-task009-reconciliation-results.md), and the E06 entry in [the formalism review](../../docs/research/hydra-formalism-review.md). These repository reports label their relevant paper deductions as such; this note does not upgrade those statuses.

The reproducible exact checks are in [families-width-two.py](../../investigations/portfolio/families-width-two.py); running `python3 investigations/portfolio/families-width-two.py` reports success. It checks the displayed matrix products and image exclusions for the named controls. No Lean module was changed or compiled; this was a bounded arithmetic investigation, not a formalization. Wider words, genuine-numen status beyond the exhibited convergence, general parameter equivalence and classification remain outside this first pass.

## Further checks within the two experiments (lead)

The family has $\det R=9$ and $\det(I-R)=19$, giving nonsingularity and properness. The parameter changes are conjugate over the rational vector space as **branch data** by scalar multiplication by $m'/m$. For integral linear changes preserving labels, the content of $2c_m$ is $3|m|$ and is invariant under unimodular changes. Hence only equal absolute parameters can be equivalent in this sense, and negation realizes the sign change, preserving the selector. An affine change conjugating branch zero must fix zero by properness.

There is also a genuinely preperiodic code $1(10)^\infty$. Its first two digits are both one, and the eventual alternating tail would require a zero before its first one for pure periodicity. Continuity gives endpoint $B_1(x_m)=(240m,195m)$. Its first coordinate is even, so every actual step uses $R$ since the first row preserves evenness. The coordinates have the same strict sign, changing sign together and growing in absolute value at each step. Thus this endpoint has a predecessor but no return.

For a general branch the output label is constant precisely when both first-row entries are even. The offset then fixes the label. Opposite forced labels give either identity or transposition on the two classes. For a uniformly sampled large box of endpoints conditional on passing that branch's first-row test, the fraction passing the full test tends to $\gcd(A_{11},A_{12})/|\det A|$ by the two lattice indices. This is a per-branch density. Combining branches requires accounting for intersections.
