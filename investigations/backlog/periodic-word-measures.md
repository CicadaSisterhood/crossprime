# Periodic-word measures and the arithmetic values of a numen

Crossprime · Research ground · 17 December 2026

**Status.** Exploratory note for both post-RCPT research streams. The arguments below are paper deductions, without Lean verification or a priority claim. This note commissions no implementation.

> **Correction, 18 December.** In §5 use [W02](../../docs/research/claim-provenance.md#controls), with $B_1(a,b)=(3(a-1)/2,3b)$. Task 004's original $3b/2$ fails even on $(1,1)$. The second control is now verified for the two Task 009 readings.

## The question

Can we recover the values that matter to the Correspondence Principle by studying periodic words at finite resolution, before taking a Haar limit?

A rational code has a finite description and zero Haar mass. Those two facts suggest keeping two views of the same experiment. Draw a finite block uniformly. Repeat it forever to study a particular rational point, or let its width grow to study typical inputs. At every finite width we know exactly which codes we sampled. The challenge is to retain that information when we pass to a limit.

There is a second route back. Even when a single code has zero probability, each of its finite prefixes has positive probability. If the branches along that code progressively erase the effect of an unknown tail, the distribution conditional on its prefix should concentrate at the canonical numen value. Section 4 gives a sufficient condition and proof. This is the most direct connection I see between the analytical and arithmetic questions.

## 1. What information disappears?

Use prime base $p$ for clarity. Write $D=\mathbb Z_p$, with Haar probability $\lambda$, and read digits least significant first. At a specified place $\ell$, work in a complete normed space $E$ where the branches act continuously. For a word $u$ of width $k$ write

$$
B_u=B_{u_0}\circ\cdots\circ B_{u_{k-1}},
\qquad B_u(y)=M_u y+C_u.
$$

For a centered map use seed $s=0$. More generally specify a seed fixed by $B_0$ and keep $B_u(s)$ distinct from $C_u$. The canonical value $X(z)$ is the limit of $B_{z|n}(s)$ through **all** widths when it exists. Here $z|n$ denotes the first $n$ digits, retaining zeros.

The rational codes $D\cap\mathbb Q$ are countable. Changing a measurable function on all of them preserves its Haar pushforward and therefore every statistic computed solely from that law. Such changes need not preserve the canonical limit or the functional equation. Those extra structures are precisely where recovery might come from.

An enlargement with projection $\pi$ and $\pi_*\widetilde\lambda=\lambda$ still assigns mass zero to the full preimage of the rational codes. We therefore change the sampling law at finite widths and keep the projection explicit.

## 2. A finite probability space for every block width

For $k\ge1$ let $W_k=\{0,\ldots,p-1\}^k$ with uniform probability. This is normalized counting measure, equivalently Haar probability on the additive group $\mathbb Z/p^k\mathbb Z$ via canonical representatives. Put

$$
m(u)=\sum_{i=0}^{k-1}u_i p^i,
\qquad a_u=\frac{m(u)}{1-p^k},
\qquad \nu_k=p^{-k}\sum_{u\in W_k}\delta_{a_u}.
$$

The geometric series in $D$ identifies $a_u$ with infinite repetition of $u$. Each atom represents a code whose least period divides $k$. The coding map uses the chosen representatives and need not preserve addition.

**Why width belongs in the data.** In base two, the blocks $(1)$ and $(1,0)$ both encode the finite integer 1. Their infinite repetitions represent $-1$ and $-1/3$. Their translations agree for a centered map, while their multipliers can differ. Dropping the width before repetition changes the arithmetic question.

**Exact cylinder matching.** If $v$ has width $n\le k$, exactly $p^{k-n}$ blocks start with $v$. Hence for its cylinder $[v]$,

$$
\nu_k([v])=p^{-n}=\lambda([v]).
$$

Every function of the first $n$ digits has exactly the same average under both laws once $k\ge n$. For continuous $g$ the error is bounded by the largest oscillation of $g$ on a width-$k$ cylinder, which tends to zero by compactness. Thus $\nu_k\Rightarrow\lambda$.

For the indicator of rational codes the two averages are 1 and 0 at every width. This is the exact limit passage that fails. A single distinguished block also contributes only $p^{-k}$ to a normalized count. An asymptotic density of zero cannot establish that no such block exists.

Uniform sampling is invariant under cyclic rotation of the block. The mixture $\sum_{k\ge1}2^{-k}\nu_k$ therefore gives positive mass to every purely periodic code and is invariant under digit shift. It is not translation-invariant Haar measure. For preperiod $h$ sample an independent uniform prefix $v$ of width $h$ and use $m(v)+p^h a_u$. Mixing over all $h\ge0,k\ge1$ with weights $2^{-h-1}2^{-k}$ covers every rational code. Keep the indices when multiple presentations matter. Shift invariance is lost for this latter mixture.

## 3. How much of Lemma 6.1 can we recover?

Suppose the branches have finite positive Lipschitz bounds $L_j$ at this place and

$$
\gamma=\frac1p\sum_j\log L_j<0.
$$

For a block put $L(u)=\prod_i L_{u_i}$. Under uniform sampling, the average log bound tends to $\gamma$ in probability. For a stronger estimate choose a small $t>0$ with $q=p^{-1}\sum_j L_j^t<1$. This exists because the derivative at zero is $\gamma$. Independence gives

$$
\mathbb E L(u)^t=q^k,
\qquad \Pr(L(u)\ge1)\le q^k.
$$

Thus the fraction of blocks for which this test fails decreases exponentially. Failure of the test alone says nothing decisive about the actual operator.

For a contracting block $B_u$ let $y_u$ be its unique fixed point in $E$. At width $N=dk+r$, the truncation of the repeated code is $B_u^d(B_{u|r}(s))$. Its distance to $y_u$ is at most

$$
L(u)^d\max_{0\le r<k}\|B_{u|r}(s)-y_u\|.
$$

This proves convergence through every remainder class. An outer finite prefix acts continuously on the resulting limit. A local fixed point still needs a global arithmetic interpretation.

**A bridge to typical convergence.** Couple all widths by taking prefixes of one Haar-random stream $Z$. Choose $q^{1/t}<b<1$. The chance that $L(Z|k)\ge b^k$ is at most $(q/b^t)^k$. These probabilities are summable, so almost surely the prefix bounds eventually decay exponentially. The increments of $B_{Z|k}(s)$ are bounded by $L(Z|k)\max_j\|B_j(s)-s\|$. Completeness gives a measurable almost-everywhere limit $X(Z)$, assigning a default on the exceptional set.

On the same stream, eventually every sampled block is contracting. Its periodic fixed point satisfies

$$
\|y_u-B_u(s)\|\le \frac{L(u)}{1-L(u)}\|B_u(s)-s\|.
$$

This follows by comparing $B_u(y_u)$ with $B_u(s)$ and using the triangle inequality. The right side tends to zero almost surely because the truncations converge. Consequently the periodic fixed points converge almost surely to $X(Z)$ under this coupling. Assigning a fixed default on uncertified blocks yields weak convergence of their output laws against bounded continuous tests. Record the failure flag separately.

This gives an argument for a version of Lemma 6.1's almost-everywhere clause and a periodic approximation result under the stated hypotheses. It does not establish the printed pointwise density criterion, unrestricted uniqueness, or the uncentered bound. Under uniform contraction, the same increment estimate gives uniform convergence and continuity. For an individual stream, a negative limsup of the actual average log bounds suffices. Replacing that average with separate frequency bounds requires lower frequencies for negative terms and upper frequencies for positive terms.

## 4. Recovering an individual code by conditioning

Suppose $X$ is the canonical Haar-a.e. limit above, with law $\mu$. Fix a particular code $a$, even one outside the full-measure set used in the proof. Write $u_n=a|n$. Conditioning on $[u_n]$ leaves a fresh Haar tail. The a.e. functional equation gives the exact conditional law

$$
\mathcal L(X(Z)\mid Z\in[u_n])=(B_{u_n})_*\mu.
$$

Each conditioning event has mass $p^{-n}>0$. The exceptional set remains null inside each such cylinder.

**Pointwise recovery criterion.** Assume $B_{u_n}(s)\to x$ and $\|M_{u_n}\|\to0$. Then the conditional laws converge weakly to $\delta_x$. Indeed, for a single random variable $Y$ with law $\mu$,

$$
\|B_{u_n}(Y)-x\|
\le \|M_{u_n}\|\,\|Y-s\|+\|B_{u_n}(s)-x\|\to0
$$

almost surely. No moment assumption on $Y$ is needed. Conversely, under the same multiplier decay, concentration at $x$ forces the deterministic truncations to tend to $x$ by the same comparison in probability.

This equivalence lets us ask for concentration instead of presupposing the canonical value. It uses the known branch action together with the law. An arbitrary measurable representative can still disagree at $a$. For a contracting repeated block, Section 3 supplies the decay and the canonical value. For a neutral direction, investigate whether the law lives in a smaller subspace on which the products decay, and whether that subspace includes the arithmetic points sought.

A finite experiment follows directly. Fix $n$, sample width $k\ge n$ blocks with prefix $u_n$, then take $k\to\infty$. The coupling in Section 3 remains valid conditional on this positive-probability event. Afterwards let $n\to\infty$. A diagonal limit where both grow together requires its own estimate. At $n=k$ only one block remains.

## 5. What would this recover for correspondence?

For each repeated block record the width, digits, place, multiplier, translation, contraction certificate, fixed point if certified, and the result of the arithmetic checks. Keep these questions separate.

| Question | Evidence required |
|---|---|
| Does a code have a canonical value? | All-width convergence at a stated place |
| Does that value come from the global ring? | A global lift and integrality proof |
| Does a formal fixed point describe the Hydra? | Correct selector at every step in dynamical order |
| Does every genuine cycle appear? | A code for each phase, including all-zero itineraries |
| Can prefixes create false positives? | A separate argument for eventually periodic codes |

For a block of width $k$, applying its affine formula to a fixed point gives $(I-M_u)x=C_u$. The actual itinerary must be checked in reverse composition order. Width, minimal symbolic period and minimal dynamical period require separate bookkeeping.

Task 004 supplies two decisive controls. The all-zero two-cycle has points outside the rational axis reached from the seed. Sampling that code more frequently cannot restore information the construction never captured. The Task 002 input $-2$ has a prefix followed by a contracting tail. Its integral limit still fails the dynamical return test. Perfect analytical recovery can reproduce a false positive perfectly.

Accordingly this approach could support a repaired interpolation theory and the analytic portions of the RCPT. The reported counterexamples preclude recovering the unrestricted printed claims under those readings. Periodic-point classification also leaves the exclusion of divergent orbits open.

## 6. First comparisons worth keeping in view

- **Rounded $2x/3$.** At 2 every slope contracts. Compare uniform periodic approximation with the independently known fixed points $-1,0,1$. Test the rational-input restriction separately from the full local image.
- **FFACC at $X+1$.** Each one contributes contraction and zeros are neutral. Only the all-zero block escapes the product test at width $k$. Its seed evaluation is exactly zero. Compare with the independently verified periodic set $\{0,1\}$.
- **Shortened Collatz.** At 3 the same one-digit contraction pattern occurs. At the real place the average log bound is negative, yet the all-one block expands. Track the place explicitly. The all-one input illustrates why rare blocks cannot simply be discarded.

The highest-value open question is whether one can obtain **uniform arithmetic exclusions over all block widths** from estimates on these conditional laws or their transforms. A bound on the fraction of offending blocks would need to beat $p^{-k}$ strictly at width $k$ to force a zero count there. The natural comparison is between the precision needed to distinguish one code and the precision supplied by the analysis.

## Provenance

Developed from the Crossprime discussion of periodic-word sampling and the Task 004 review (E04–E07, R02, 012). Compare M. C. Siegel, [v5 manual](https://arxiv.org/pdf/2601.17030v5), §§5–7, especially (6.20)–(6.25) and Theorem 6.1. The proposed arguments are independent deductions for review. No literature search or claim of novelty accompanies this note.
