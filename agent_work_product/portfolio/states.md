# Shifted observations, collisions, and realization

**Scope and status.** Bounded paper investigation of [Intrinsic state spaces](../../investigations/backlog/intrinsic-state-spaces.md) and [State and measure duality](../../investigations/backlog/state-measure-duality.md). The deductions below are informal but elementary; no Lean verification or literature novelty claim is intended.

## Task 009: what the shift does and does not certify

Use the notation in [Correspondence after Task 009](../../docs/research/correspondence-after-task009.md):
\[
w=(-9,-3/2),\qquad B_1(w)=w,\qquad x=B_0(w)=(-9,-18).
\]
The formal history with labels \((0,1,1,\ldots)\) has state coordinates \((x,w,w,\ldots)\). Its endpoint is integral, while its first predecessor is not in \(O=\mathbb Z[\sqrt2]\). In particular, the shifted endpoint observation detects the obstruction immediately: \(\pi(\sigma\xi)=w\notin O\). More basically, the first backward step from zero already fails: \(B_1(0)=(0,33/2)\notin O\). Thus the zero-seeded calculation does not yield an admissible backward edge.

This is **not** a collision between two histories in the arithmetic-history subset. The note supplies one formal analytic history with an inadmissible tail, and explicitly does not establish a genuine infinite backward orbit over the same endpoint. The sound conclusion is that endpoint integrality and analytic convergence fail to certify admissibility; it would overstate the evidence to claim that a genuine history is hidden by the endpoint map here.

The corrected zero-label example gives a separate accessibility control. Its cycle \((0,1)\leftrightarrow(0,-1)\) is genuine, but zero-seeded evaluations remain on the rational axis, and for eventually periodic addresses any convergent evaluation is rational by the scalar block argument in W02 of the ledger. This is a genuine cycle inaccessible from that seed protocol, not two histories colliding over one endpoint.

## A finite collision resolved by shifting

For a minimal exact example, let \(K=\mathbb Z\), use two invertible affine maps \(B_0(y)=y\) and \(B_1(y)=y+1\), and consider formal histories satisfying \(x_n=B_{j_n}(x_{n+1})\). The two histories
\[
\xi=((0,0,0,\ldots),(0,0,0,\ldots)),\qquad
\eta=((1,0,0,\ldots),(0,-1,-1,\ldots))
\]
both satisfy the edge equations and have the same endpoint \(x_0=0\). The endpoint observation collides, but the one-step shifted state distinguishes them: \(x_1(\xi)=0\), whereas \(x_1(\eta)=-1\). This example is formal and is not asserted to arise from a residue-selected Hydra map. It isolates exactly the observation phenomenon requested.

For any history space with coordinates \((j_n,x_n)\), the family of all shifted observations \(\{(j_n,x_n):n\ge0\}\) separates histories by definition. If branch labels are omitted, shifted states separate only when the branch system has no distinct labels producing the same state sequence. A depth-\(N\) observation cannot uniformly separate arbitrary infinite histories: for every fixed \(N\), choose two label streams agreeing through depth \(N\), then differing at \(N+1\), with the same endpoint and recursively defined coordinates. So there is a useful distinction:

* all shifts give pointwise separation of the full history (with labels included);
* no fixed finite observation depth gives separation uniformly over unrestricted histories;
* neither fact implies realization by a desired arithmetic subset.

## Uniform realization obstruction

The compact Stone space of an observation algebra can strictly exceed the set of states it observes. Take the state set \(S=\mathbb Z\), with observations \(e_m(n)=1\) iff \(n=m\). Finite Boolean combinations generate exactly the finite/cofinite subsets of \(\mathbb Z\). Their ultrafilters consist of the principal ultrafilters (one for each integer) and one nonprincipal cofinite ultrafilter. The latter is a point of the Stone space but is not evaluation at any integer. If dynamics is \(T(n)=n+1\), including every shift of these singleton tests still generates the same finite/cofinite algebra; the extra point persists (and the induced shift fixes it).

This supplies a uniform negative answer to the blanket realization hope: separating all actual states with a shift-stable Boolean observation family does not ensure every compactified observation state is realized. Realization needs an additional compactness/closed-image condition on the state-to-ultrafilter map, or the target must deliberately include the added ideal/limit states. A countable collection of finite tests does not by itself provide that condition. For a concrete finite-width experiment, the variance criterion in the duality note remains exact on its finite full-support sample; it says nothing about realization in a limit.

## Outside applications

The same distinctions occur in symbolic dynamics and automata: a finite observation window may identify long histories, while the full shift separates them; compactifications of path or language spaces can add infinite behaviors not represented by concrete paths unless a closedness condition is proved. In hidden-state or Markov models, equality of projected endpoint laws means endpoint observables cannot recover hidden predecessor information; shifted joint observations can recover some of it, but only under an observability condition. In arithmetic dynamics, local membership tests are especially relevant: an endpoint may be integral while a shifted predecessor is not, so checking the endpoint alone cannot certify an edge.

These are structural analogies, not imported theorems about Hydra systems. For this project the safest next finite experiment is to tabulate histories together with \((x_0,\ldots,x_N)\), labels, and arithmetic admissibility separately, then record whether an actual mixed observation cell occurs. The Task 009 witness should be entered as “analytic formal history, inadmissible at depth one,” not as a two-history collision.

## Stronger test on the actual Task 009 coding space (lead deduction)

Use the sup norm on the two coordinates over $\mathbb Q_3$. By [the concrete definitions](../../Crossprime/Converse/Hydra.lean),
$R=3U$ with $U=((0,2),(1/2,1))$ in row notation. Both $U$ and its inverse are integral at 3 (determinant $-1$), hence $U$ is an isometry. The translation $c=(0,33/2)$ has norm $1/3$. The full-width limit on every stream is $X(a)=\sum_{i\ge0}R^i c a_i$. If the first mismatch is at index $r$, its term has norm $3^{-r-1}$ and every later term is strictly smaller. Consequently
$$\|X(a)-X(b)\|_3=3^{-r-1}.$$
This proves **no endpoint collision at any width or between distinct infinite codes** in this model, even with a transient prefix. Compare finite words at fixed width or after zero padding. Appending zero to a finite word preserves its seeded value. Equal repeated streams with different declared widths still coincide. Reduction modulo $3^{n+1}$ recovers exactly the first $n$ bits on the image. All cylinder probabilities are therefore read from endpoint ball masses, determining any Borel stream law by uniqueness on cylinders. At precision $3^{k+1}$ in the modulus, every width-$k$ periodic word occupies its own residue cell. The ambient image is compact by continuity on the compact binary product, so compatible occupied cells at all precisions realize an actual stream by nested compactness. No arithmetic claim follows about the recovered phases at 2.

More generally this argument works for $R=\pi U$ with $U$ a lattice automorphism and digit translations pairwise distinct modulo $\pi$ after dividing out a common scale, provided all scaled translations are integral. It supplies exact readout for vector digit encoders, including recovery of the finite-depth law in the presence of errors strictly smaller than the last resolved digit. It also gives a direct contrast with overlapping observations in [ground-field recognition](ground.md).
