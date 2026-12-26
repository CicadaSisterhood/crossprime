# When does a numen value come from the ground field?

Crossprime · Research backlog · 26 December 2026 · Deferred

The researcher proposed isolating the equation on the hypothesis side of converse correspondence. This brief and its [worked examples](numen-equations/examples.md) are assistant-developed proposals and informal deductions. No task is activated, no ledger status changes and no novelty is claimed.

## The fixed input problem

Given a Hydra $H$ over $K$, an address $\alpha$ and a place $v$ where the evaluation exists, solve

$$
\chi_{H,v}(\alpha)=\iota_v(x),\qquad x\in K.
$$

Here $\iota_v:K\hookrightarrow K_v$ is the completion embedding. There is at most one solution. **Can the local limit be recognized as a ground-field element, and can we recover it exactly or certify that none exists?** Even when every approximant comes from $K$, completeness only supplies a limit in $K_v$. Density makes finite precision alone inconclusive.

Keep the address fixed. Allow arbitrary addresses, including terminating ones. Record eventual periodicity as a property of the input. Test $x\in\mathcal O_K$ separately when that ring is specified. Neither an integral target nor an admissible itinerary is required. Searching over addresses for a prescribed $x$ reverses the quantifiers and belongs to a later question.

## Evaluation convention

Fix the residue enumeration, with zero first, and let $p$ be the alphabet size. Read digits $a_0,a_1,\ldots$ least significant first. For $w=a_0\ldots a_{n-1}$ put

$$
B_w=B_{a_0}\circ\cdots\circ B_{a_{n-1}}=M_w(\cdot)+c_w,\quad
S_n=B_w(0),\quad \chi_{H,v}(\alpha)=\lim_n\iota_v(S_n).
$$

The empty word acts by identity. This is the full sequence of widths. For centered maps deleting final zeros preserves $S_n$ but may change $M_w$. For a noncentered map explicitly distinguish this word convention from evaluating canonical integer representatives. Use the supplied evaluation convention if different and establish compatibility before transferring conclusions. A divergent sequence lies outside the question.

Compute finite compositions over $K$. An invertible base-field-linear map need not extend continuously at a chosen single place. Justify any passage through a limit, including inverse branches. A rational-prime component containing several places requires a separate comparison with the specified factor.

## Proposed first investigation

1. **Establish a baseline for eventually periodic inputs.** For $\alpha=u w^\infty$, $w$ nonempty, first handle scalar branches. If $|M_w|_v<1$, take $y=c_w/(1-M_w)$ and return $B_u(y)$. Indeed, for each proper prefix $t$ of $w$, the approximant is $B_u(y+M_w^k(B_t(0)-y))$ at width $|u|+k|w|+|t|$. There are finitely many phases. Investigate what existence alone forces outside contraction, including identity blocks and stationary sequences. For linear operators distinguish solving $(I-M_w)y=c_w$ globally from proving convergence to that solution locally.
2. **Find a criterion that also excludes solutions.** Start with the [binary example](numen-equations/examples.md). Identify separately what keeps denominators bounded, what bounds the other absolute values and what forces the next digit. Test which implications survive overlap of branch images. Repeated remainder states alone need not force repeated digits.
3. **Specify the evidence available about the address.** A finite preperiod and block, a digit rule with a proved property and a stream of observed digits support different conclusions. Seek certificates for stated input classes. Do not promise a terminating decision procedure for arbitrary streams.

The first report should give precise hypotheses for one recognition criterion, an exact recovery formula, a convergent example with no solution and a test of a failed generalization. For each case record the place, address description, convergence argument, field membership and optional integrality. Mark unresolved cases explicitly. Stop before inferring any dynamical consequence or starting Lean work.

## Sources and boundaries

Maxwell C. Siegel, [*The Hydra Map and Numen Formalisms for Collatz-Type Problems*, arXiv:2601.17030v5](https://arxiv.org/pdf/2601.17030v5), [local copy](../../resources/2601.17030v5.pdf), Defs. 5.3–5.4 p. 10, Defs. 6.1–6.3 and Prop. 6.1 pp. 11–12, Lemma 6.1 (6.21), (6.24) pp. 14–15, Thm. 6.1 pp. 19–20. These passages were consulted directly. The theorem asks for a rational address for an integral point and leaves the evaluation place implicit in the conclusion. The present place index is deliberate. No density test or correspondence implication is assumed.

Compare [the existing Lean witness](../../Crossprime/Converse/Conclusion.lean), [its truncations](../../Crossprime/Converse/Limit.lean) and [the historical analysis](../../docs/research/correspondence-after-task009.md). The [Bernstein transport brief](numen-bernstein-transport.md) studies a different relation between addresses. The [wrong-values brief](integral-wrong-values.md) tests selected histories. Neither is a prerequisite.
