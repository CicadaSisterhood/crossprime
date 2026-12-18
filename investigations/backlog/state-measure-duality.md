# State and measure duality

Crossprime · Research ground · 17 December 2026

**Status.** Speculative synthesis of [periodic-word measures](periodic-word-measures.md) and [intrinsic state spaces](intrinsic-state-spaces.md). The finite calculation below is a paper deduction. A dual characterization of the desired state space remains open.

## Two directions of inquiry

Starting with a state space, we can ask which laws retain enough information to recognize genuine arithmetic cycles. Starting with an observable algebra and a class of laws, we can ask what states those observations represent. The seminar hypothesis is that these two investigations might determine each other.

Fix a measurable space $X$ with measurable dynamics $T$. For bounded measurable $f$ and a probability law $\mu$,

$$
\int f\circ T\,d\mu=\int f\,d(T_*\mu).
$$

This pairing is automatic. Reconstruction needs more. Specify observables, the equivalence they induce, the permitted measures, and whether the recovered space should contain exactly the original points or also limits of them.

For a measurable arithmetic realization $\pi$, two histories over one endpoint have identical projected Dirac laws. A test distinguishing the histories cannot factor through that endpoint. If $\pi$ is partial, first restrict to its measurable domain and keep the missing mass explicit, or adjoin a failure symbol. Conditioning on successful realization silently changes the sampling question.

## A test with an exact answer

Use the Task 009 system from [Correspondence after Task 009](../../docs/research/correspondence-after-task009.md). At the place $A$ over 3 the common linear part contracts by at least a factor of three per digit. The coding map $X_A$ exists on every binary stream and is continuous by uniform contraction and bounded translations. Let $Z$ be a fair stream, $\theta$ the digit shift, and $u_n=01^{n-1}$.

Condition on the first $n$ digits being $u_n$. Coupling the remaining digits to an independent fair tail $Y$ gives

$$
(X_A(Z),X_A(\theta Z))
\ \stackrel{\mathrm{law}}{=}\
(B_0 B_1^{n-1}(X_A(Y)), B_1^{n-1}(X_A(Y)))
$$

under that conditioning. The right side tends uniformly in $Y$ to $(x,w)$ since $B_1(w)=w$ and $B_0(w)=x$. Thus the joint laws tend weakly to $\delta_{(x,w)}$, while the endpoint laws tend to $\delta_x$. The second coordinate displays the predecessor used in the calculation.

Both limits here live at **3**. Recognizing $w=-9-3\sqrt2/2$ as nonintegral at **2** uses its independently established global identity. There is no assumed continuous conversion between completions.

For a direct check, $B_1(0)=(0,33/2)$ already lies outside $O$. Zero seeding alone gives no guarantee that intermediate evaluations follow admissible edges.

## Begin with a finite experiment

For width $k$ give every word $u$ mass $p^{-k}$, retaining rotations and repetitions with their original multiplicities. For each word solve

$$
(I-M_u)y=C_u,\qquad B_u(y)=M_uy+C_u.
$$

Record inconsistent and nonunique cases separately. A global unique solution need not equal a zero-seeded limit. Record convergence independently. For a unique solution recover each successive phase by applying the inverse of the outermost remaining branch. The last phase must return to the initial state.

On this finite sample space record the joint table of endpoint, shifted phases, local membership, label agreement and analytic status. Keep a separate table for prefix/block pairs with fixed prefix length and block width. The Task 009 code has a transient zero and is absent from the purely periodic sample.

For a binary test $g$ of interest and an observation map $F$ on a finite sample with full support,

$$
g=h\circ F\ \text{for some }h
\quad\Longleftrightarrow\quad
\operatorname{Var}(g\mid F)=0\ \text{on every occupied cell}.
$$

Indeed a mixed cell has positive variance, and on a constant cell its common value defines $h$. A single mixed cell gives two explicit witnesses to information loss. No mixed cells through a finite width prove only the tested cases. Keep “this history is admissible” separate from “this endpoint is periodic under $H$”. The second is already a property of the endpoint for fixed $H$.

## What might survive the limit?

Periodic input laws agree with Haar on every cylinder once the block is sufficiently long. Every individual rational stream still has Haar mass zero. Equality modulo Haar-null sets can erase all of the target streams at once. Continuous observables on a full-support compact symbolic space avoid this particular identification, but the arithmetic predicates may be discontinuous.

One possible experiment is to generate a Boolean algebra from finite observations and their shifted copies. Stone representation gives a compact space of ultrafilters. Each actual history supplies an evaluation ultrafilter. Separation asks whether that map is injective. Realization asks whether every ultrafilter comes from a history. These questions differ. For example, tests of equality to individual integers and their finite Boolean combinations yield the finite/cofinite algebra on an infinite integer set. Its cofinite ultrafilter is an additional point.

A second experiment uses a unital uniformly closed self-adjoint algebra of bounded complex observables and its character space. Identify what the added characters mean before attributing them arithmetic significance. Neither construction guarantees that a chosen family of sampled laws determines all observable values.

**Proposed decision point.** Find a finite collision resolved by a shifted observation, or prove why the chosen family cannot exhibit one. Then ask whether a single observation scheme works uniformly over widths and preserves exceptional points. A uniform theorem here would connect the two research directions. A finite variance calculation alone does not establish duality.
