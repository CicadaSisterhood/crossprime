# Phase I claim audit and communiqué

Crossprime · 22 December 2026 · Researcher handoff · [Commission](../prompts/phase-i-claim-audit-and-communique.prompt.md) · [Review PDF](../docs/research/communique/crossprime-communique.pdf) · [Private guide](../docs/research/communique/researcher-preparation.md)

## Decision summary

The strongest defensible statement is precise. **A single auxiliary place contracts every nonempty word, the full sequence at the rational binary address $-2$ converges there to a global algebraic integer, and that integer has no positive return.** This refutes two equivalent formal versions of the converse of Theorem 6.1 in the quadratic binary specialization. The author’s intended meaning of an unindexed numen remains unresolved. No author clarification was supplied for this audit.

The obstruction is arithmetic. A branch can bring an exterior point back inside the selecting lattice. A separate paper example has a genuine cycle that the centered coding cannot see. A third calculation shows how frequently seeds give a wrong integral endpoint for one word, and how little that frequency tells us about closing a cycle. These observations motivate separate tests for visibility, recovery and the actual symbolic address.

The other principal findings are a verified simultaneous similarity criterion with a number-field counterexample, and verified descent and classification for a known polynomial map. The periodic comparison with inverse parity is a paper argument. The proposals concerning Weitzer are **leads awaiting audit**. No mathematical priority or current open status is claimed. These are review materials. Acceptance, circulation and release of the freeze are separate decisions.

## Record and coverage

At entry, `git rev-parse HEAD` gave `348d356e539c557e246639773f494ca1fcc60416`, equal to the planning revision. `git status --short --branch` gave `## main...origin/main` and only `?? prompts/phase-i-claim-audit-and-communique.prompt.md`. That untracked instruction file is preserved. Ignored `resources/` contained the seven listed PDFs. The external `research-notes/` link was read only. No second instruction file was found. No local TeX engine was on PATH. See [verification](#fresh-verification) for the external Lean build and temporary TeX setup.

The [18 December consolidation](consolidation-and-literature-review-results.md) at its recorded base `0a40e63a47aa3c28ba9ac8f70e2cc192f6a9f391` supplies the historical evidence map, dossier and limits. The [reconciliation](post-task009-reconciliation-results.md) §§3–6 supplies the controls and conditional arguments. Its proposed phases and queue are historical advice. I used the [roadmap](../docs/research/roadmap.md), [queue](../docs/research/task-queue.md), [ledger](../docs/research/claim-provenance.md), [seminar review](../docs/research/hydra-formalism-review.md), [correspondence note](../docs/research/correspondence-after-task009.md), [benchmark note](../docs/research/solved-integer-hydra-benchmarks.md), [literature synthesis](../docs/research/literature-review.md), [earlier commissions](../prompts/) and reports, actual Lean modules and checks. The [001 study](Task001.md) and [API inventory](Task001-inventory.md) concern feasibility. The later proofs control verification. Notes about Proposition 3.1, decomposing correspondence and stronger symbolic rigidity inform provenance only.

All three recent briefs and the [open-problems survey](../docs/research/Open%20problems%20within%20reach%20of%20Crossprime) are tracked. The [wrong-value note](../investigations/backlog/integral-wrong-values.md) identifies Seminar VI. The [transport note](../investigations/backlog/numen-bernstein-transport.md) contains two explicit propositions. There is an [elementary families brief](../investigations/backlog/elementary-arithmetic-of-hydra-families.md) and a localization discussion in [intrinsic states](../investigations/backlog/intrinsic-state-spaces.md) and reconciliation §5.5. Searches of the checkout and relevant linked notes found no distinct localization/direct-system brief or further identifiable later seminar transcript. This is an inventory gap. No such proposal was reconstructed from hints.

**Selection.** The draft follows a single word, $10$, from a working comparison to a failing one. This makes direction, width, convergence and selection testable before the general distinctions. The five pages give coding and transport, local operators and formal readings, the verified witness and its pure-period control, the forward obstruction and sufficient conditions, then independent dynamics and research questions. This replaces the earlier counterexample-centered dossier. A sixth page holds only bibliographic and verification information. I retained W03 over W04 because it keeps the linear part fixed and supports the seed calculation. W01 appears only as a withdrawal in supporting material.

**Boundaries.** The harmonic audit, random products, integer controls and unrelated errata were unnecessary for these claims. The polynomial numen diagnostic B02 depends on known dynamics. It cannot supply an independent proof here. [Question 6](https://arxiv.org/pdf/1911.09624v2#page=90) concerns products in Weitzer’s system group and known sets of ultimately periodic points. The survey’s unrestricted factorization proposal is unevaluated. [Hitting certificates](../investigations/backlog/Trajectory-Independent%20Certification%20of%20Hydra%20Hitting%20Relations.md), [periodic measures](../investigations/backlog/periodic-word-measures.md), [state–measure duality](../investigations/backlog/state-measure-duality.md), [family geometry](../investigations/backlog/Metrics%20and%20Measures%20on%20Hydraspaces.md) and [buildings](../investigations/backlog/bruhat-tits-buildings-connection.md) remain independent questions. The last starts from scalar affine actions. A matrix encoding of a branch alone does not specify the selector. None is ranked or made a prerequisite. No general classification, algorithm or duality is asserted.

## Claims and evidence

K denotes a kernel-checked statement in the fresh runs. P denotes a reconstructed paper argument. C denotes finite arithmetic. S denotes source wording or interpretation. Q denotes a proposal or unresolved question. These tags do not assess priority. IDs use the [ledger](../docs/research/claim-provenance.md) including its dated supplement. Page numbers in column one refer to the draft. Source keys resolve in the [index](../references/annotated-bibliography.md) and are expanded below.

| Page and claim | Statement, evidence and limits | Source relationship and provenance |
|---|---|---|
| 1 · C03, S03, A01 | Low digit outermost, centered seed, actual edges in reverse order. [Binary](../Crossprime/Converse/Binary.lean) `order` and `padding` K. Binary rationality and the $10$ calculation P. | Hydra5 pp. 4, 11–15. Source conventions plus project checks. |
| 1 · A07 | For shortened Collatz, periodic numen and inverse parity at the reversed block have a common rational witness. Rotation needs the selected prefix. [Transport](../investigations/backlog/numen-bernstein-transport.md) Props. 1–2 P. | BL §1 (1.3)–(1.6) gives conjugacy. Local comparison, individual authorship uncertain. No general transport or priority claim. |
| 2 · L01 | Simultaneous factorization iff direction-independent ratios at each place. [Factorization](../Crossprime/Factorization.lean) `factors_iff_similar`, `exists_normalized`, `normalized_unique` K. [Statement](../Crossprime/Statement.lean) and [Refutation](../Crossprime/Refutation.lean) `SqrtTwo.counterexample`, `normalized_counterexample`, `not_proposition31` K. | Hydra5 pp. 4–7, Prop. 3.1. [001 prompt](../prompts/Task001.prompt.md) already contains witness and repair. Individual origin uncertain. [001 results](Task001-results.md). |
| 2 · L02–03 | Descent along a surjection iff its kernel is preserved in the finite-dimensional target setting. [Distortion](../Crossprime/Exploration/Distortion.lean) `descent_iff`, `ratio_trans`, `factors_iff_ratio` K. Completion, basis and minimum norm consequences P. | Hydra5 Remarks 3.1–2, 5.2. [002](Task002.md) agent analysis, standard linear algebra. No automatic extension by density. |
| 2 · S01, C01–04 | Binary specialization, canonical multiplier, specified and existential implications. [Integers](../Crossprime/Converse/Integers.lean), [Hydra](../Crossprime/Converse/Hydra.lean), [Norms](../Crossprime/Converse/Norms.lean) and [Conclusion](../Crossprime/Converse/Conclusion.lean) `readings` K. Crosswalk S. | Hydra5 Defs. 3.4, 4.1, 5.1–4, (6.21), Th. 6.1. [006a–009 commission](../prompts/Task006a-009.prompt.md) fixes the readings. |
| 3 · C05–06 | The $-2$ witness. [Two](../Crossprime/Converse/Two.lean) `weighted`, `neutral`, `inverse_escape`, [Three](../Crossprime/Converse/Three.lean) `rat_norm`, `contract`, `A_at`, Norms `expansion`, `every_word`, [Limit](../Crossprime/Converse/Limit.lean) `truncation`, `full_limit`, [Orbit](../Crossprime/Exploration/Orbit.lean) `no_return`, Conclusion `concrete`, `not_specified`, `not_existential` K. | Hydra5 pp. 19–20. The [002 investigation](Task002.md) attributes its examples to that analysis. [Integration](Task006a-009-results.md) supplies the full Lean bridge. Arithmetic checks below P/C. |
| 3 · W03, W05 | Common matrix, new odd offset. Pure repetition fails even without prefix. Wrong endpoints have seed mass $1/2$ and a unique closing seed. P/C. | [Reconciliation §4.3](post-task009-reconciliation-results.md) agent construction. Researcher frequency question, assistant-proposed [Seminar VI diagnostic](../investigations/backlog/integral-wrong-values.md). Compare PartI Def. 17. |
| 4 · A03, W01–04 | Remainder decay suffices. A genuine zero-label cycle evades every rational code in W02. W01 withdrawn, W04 reserve. P/C. | Hydra5 (6.55)–(6.62). [004](Task004-results.md) E07, [seminar correction](../docs/research/correspondence-after-task009.md), [E06](../docs/research/hydra-formalism-review.md#e06-theorem-61-converse-under-named-readings). Seminar authorship uncertain. |
| 4 · A02, A04–06 | Global tail extraction under compatible continuous actions. Full inverse-image equality suffices for return and consistent labels. Determinant and scalar criteria P. | [Reconciliation §§5–6](post-task009-reconciliation-results.md) develops earlier project arguments. PartI pp. 33–39 and Thesis Ch. 5 anticipate important special cases. No necessity or universal repair. |
| 5 · B01 | Nonzero hit, fixed and periodic points, two irreducible classes K. [FunctionField](../Crossprime/FunctionField.lean) `integral`, `hydra`, `descent`, `exits`, `converges`, `periodic`, `classes`. | ST §2.1 Th. 2.1 with zero excluded. [003 prompt](../prompts/Task003.prompt.md) and [report](Task003-results.md) trace the map and strategy to a human–AI reading session. |
| 5 · Weitz | Exact question and induced transition S. Two proposed prime-base answers Q. | Weitz pp. 7–9, 16–17, 92. [Survey §§3–4](../docs/research/Open%20problems%20within%20reach%20of%20Crossprime) records a research prompt and response. Treat as session-generated proposals, with no further individual attribution. |

## Source comparison

**Primary target.** Maxwell C. Siegel, [*The Hydra Map and Numen Formalisms for Collatz-Type Problems*](https://arxiv.org/pdf/2601.17030v5), arXiv:2601.17030v5, 29 November 2026. The [submission history](https://arxiv.org/abs/2601.17030) ended at v5 on inspection. Its change note identifies Prop. 7.6 and Def. 5.3. I compared the relevant definitions, equations and proof directly, including visual checks of pp. 19–20. I found no public clarification resolving the place or expansion question in the targeted results. This is a limit of the search. No private statements or author positions are inferred.

| Passage in v5 | Translation and where a different reading matters |
|---|---|
| §3 pp. 4–7, Defs. 3.3–5, (3.10)–(3.14) | Base $\mathbb Q$ or $k(T)$ with $k$ finite, finite extension $K$. Invertible base-linear maps. One scalar, reading $\mu$ and $\varpi$ as the same witness. The scalar need not be a uniformizer. The formal conjunction uses Type 0 number and function fields and finite sets of height-one primes. `AtPrime` uses nonarchimedean representatives with $\lvert x\rvert<1$ exactly on the prime for integral $x$. `factors_congr` handles equivalent values. An actual normalized representative suffices for the negative conclusion. |
| Defs. 4.1–2 p. 7, 5.1–4 pp. 9–10 | Positive return and nonempty exact preimage-invariant classes. The binary instance has $H:O\to O$, global affine formulas and selector $O/P$. Neither general surjectivity of $H$ nor multiplication-only slopes are stipulated. Proper means $I-R_0$ invertible. Centered means $B_0(0)=0$. Exact integrality tests $O\cap B_j^{-1}O=b_j+P$. |
| Defs. 6.1–5, Props. 6.1–4 pp. 11–13, (6.21) p. 15 | Low digit outermost. $B_{uv}=B_u\circ B_v$, $B_\emptyset=I$. Canonical zero is empty. On a centered system, $B_{u0^m}(0)=B_u(0)$ while $M_{u0^m}=M_uR_0^m$. Thus use width for repetition and choose canonical spelling for the integer multiplier. The input is the ordinary binary inverse limit. A limit uses all residue widths, in one specified completion, with an embedded global endpoint. |
| Th. 6.1(i)–(ii) p. 19 | For each positive integer some contracting place. A possibly different single nontrivial finite place has prime exponent at least one in the selector and upper norms above one for every branch. Omit $0/0$ and require bounded ratios. A reading requiring all nonempty words at one place still admits C05 and W03. Requiring all-zero contraction excludes W02. |
| Remark 6.6 p. 18 and (6.55)–(6.62) | No general scalar geometric-series argument for matrix products is assumed. Work at fixed width, retain the original word, use submultiplicativity and check all remainders. Inverting $I-M_v$ would need justification. A formal fixed word is selected only with additional evidence. |
| (6.63)–(6.64) and following paragraph p. 20 | The statement includes rational binary integers, the converse sketch removes nonnegative integers and mentions some $\ell_n$ with $n\ge0$ though (i) starts at 1. C06 uses a non-natural input and a positive index. Formal prefixing and a fixed tail do not show the tail lies in the selector lattice or that the edges are selected. The proof cites [14] at this step. |

**Version boundary S01.** I rechecked p. 10 and the correspondence statements on pp. 19–20 of [v1](https://arxiv.org/pdf/2601.17030v1) (Def. 10, Th. 1), [v2](https://arxiv.org/pdf/2601.17030v2), [v3](https://arxiv.org/pdf/2601.17030v3) and [v4](https://arxiv.org/pdf/2601.17030v4) (Defs. 5.3–4, Th. 6.1 in the latter versions). All four require preservation on all integral inputs as printed, incompatible with exact wrong-label exclusion when there are two classes. V5 scopes preservation to the correct coset. V1–3 restrict rational codes and include an irrational divergence clause. V4 broadens the rational wording and drops that clause. A non-natural code handles the input restriction alone. Do not apply the examples to the earlier literal conjunction.

**Other regimes.** Siegel’s [Part I, arXiv:2007.15936v4](https://arxiv.org/pdf/2007.15936v4), Def. 17, Prop. 14 and Lemmas 6–7 pp. 33–34, Cor. 2 pp. 38–39, uses shortened odd-prime $qx+1$ branches. A wrong parity moves an integral seed outside $\mathbb Z_2$. For $|y|_2>1$ either branch gives size $2|y|_2$ by oddness and strict ultrametric dominance. The corollary concerns nonzero periodic integers, non-natural rational binary inputs and the $q$-adic value. The revision’s §4 Example 6 concerns a different irrational assertion. This comparison uses the revision, without asserting identity to the [2024 journal text](https://doi.org/10.1134/S2070046624020055) cited in v5.

Siegel’s [dissertation, arXiv:2412.02902v1](https://arxiv.org/pdf/2412.02902v1), Ch. 5 Defs. 5.4–5 pp. 309–311, uses surjectivity, field multiplication and adapted matrix restrictions including diagonal and permutation factors. See also Defs. 5.17, 5.19 pp. 322–323, 328, Prop. 5.14 p. 329 and Cor. 5.2 p. 333. Earlier propriety concerns wrong values escaping the local lattice. The semi-basic setting carries further hypotheses. In C05, $R(t)=6+3t\ne tR(1)=3$, and no point with odd first coordinate is in the arithmetic image. The comparison does not challenge the earlier corollary or certify that whole proof. Siegel and O’Dwyer’s [arXiv:2609.33018v1](https://arxiv.org/pdf/2609.33018v1), Th. 5 MH2 and MH4, Remark 6 pp. 3–4, separately **assumes** the scalar–isometry structure for an almost-boundedness result. L01 leaves such a conditional statement intact.

## Reconstruction of the claims

### Factorization, local action and the quadratic model

Let $K/F$ be any field extension and $(A_i)$ any indexed family of real-valued absolute values. For $R\in\mathrm{GL}_F(K)$, the existence of one $\mu\in K^\times$ and one $U\in\mathrm{GL}_F(K)$ with
$$R=\mu U,\qquad A_i(Uy)=A_i(y),\qquad A_i(Ry)=A_i(\mu y)\quad(\forall i,y)$$
is equivalent to $\forall i\ \exists d_i>0\ \forall y,\ A_i(Ry)=d_i A_i(y)$. Multiplicativity gives necessity. Conversely evaluate at $1$ to obtain $d_i=A_i(R(1))$. Taking $\mu=R(1)$ and $U=\mu^{-1}R$ works simultaneously and uniquely with $U(1)=1$, even for an empty family. Without this normalization one can move a common unit of absolute value one between factors. This argument needs neither finite dimension nor a local extension. It identifies exactly when the residual map of `split_one` is isometric.

For $K=\mathbb Q(t)$, $t^2=2$, the pair $(a,b)$ represents $a+bt$. The [quadratic model](../Crossprime/SqrtTwo.lean), [ideal calculation](../Crossprime/PrimeTwo.lean) and [normalization](../Crossprime/Normalization.lean) give $P=(t)$, $P^2=(2)$, absolute ideal norm two, uniqueness over 2 and the extending value $|2|_P=1/2$. The diagonal map fixes $1$ and sends $t$ to $2t$. Its ratios are $1$ and $|2|_P<1$ for every associated representative. This defeats **all** factorizations in the number-field instance and hence the conjunction. No function-field refutation was verified. Multiplication maps trivially satisfy the criterion. Transporting an operator by a change of coordinates also transports its norm, lattice, labels and multiplication. Independent input and output basis reductions, a new norm or a different marking do not reproduce the stated factorization.

For a finite extension and a compatible nontrivial base completion $E$, consider the natural projection $p:E\otimes_F K\to K_L$. Its image is a closed finite-dimensional span containing dense $K$. A continuous extension intertwines scalar extension with $p$ by density. Conversely, if $(1\otimes R)\ker p\subseteq\ker p$, a unique linear action descends by taking any lift. It is onto, hence invertible in finite dimension, and both directions are bounded over $E$. Only the algebraic projection lemma is formal here. For instance conjugation at a split prime above 7 exchanges the roots $\pm3\bmod 7$. Rational approximations $a_n\to t$ in that factor make $t-a_n\to0$ while the conjugates tend to $-2t$. This explains the caution about Remark 3.1. The actual witness uses explicit norms, without such an extension assumption.

For any invertible linear local action bounded in both directions, the minimum stretch in the sense of infimum is $1/\|R^{-1}\|$ by replacing $y$ by $Ry$ in the ratio. A maximum above one alone does not imply strict expansion in every direction. Controlling the inverse on a lattice also needs the correct coset and translation. These distinctions remain even for matrices preserving one ball in a ramified field.

### The two propositions actually tested

Here $O=\mathcal O_K=\mathbb Z[t]$. In `integral_pair`, integrality implies integral trace $U=2a$ and norm $C=a^2-2b^2$. Then $V=4b$ has integral square $2U^2-8C$ and is a rational integer. Reduction of $2U^2-V^2$ modulo 8 gives $2\mid U$, $4\mid V$. The converse follows from integrality of $t$. Multiplication by $t$ sends $(a,b)$ to $(2b,a)$, so $P=2\mathbb Z\times\mathbb Z$ in these coordinates. `mem_P`, `quotient_binary` and `parity` identify the two labels, zero first.

Fix **any** pair $B_j(y)=R_j y+c_j$ with $R_j\in\mathrm{GL}_{\mathbb Q}(K)$, $c_j\in K$ and a map $H:O\to O$. Require actual choice by parity of the first coordinate, exact selection on $O$, centeredness and properness as above. For low-first words define $M_v$ as the ordered product and $X_N(\alpha)=B_{d([\alpha]_{2^N})}(0)$ with least nonnegative residue and canonical digits $d$. This agrees with the width-$N$ word on this seed. Define a norm test by boundedness of the ratios over $y\in K$, $0<|y|_L\le1$, and the indicated inequality on their supremum. `unit_ratios` and `word_hom` justify unrestricted ratios at the two concrete places by scaling with powers of 2 or 3.

1. `HypI` requires $\forall n>0\ \exists L,\ \|M_{d(n)}\|_L<1$. Let $W(L)$ mean $\exists n>0$ passing this test there.
2. `HypII` chooses one height-one prime with exponent at least one in $P$ and a representative centered there, then requires both $\|R_j\|>1$. The exponent here is one. It differs from the real number $|t|_P$.
3. Universally quantify $x\in O$, $\alpha\in\mathbb Z_2$ with rational image in $\mathbb Q_2$. Let $V(L)$ assert $\iota_L(X_N(\alpha))\to\iota_L(x)$ as $N\to\infty$ in `Completion (WithAbs L)`. Put $T(x)\equiv\exists k>0,\ H^k(x)=x$.

Under these hypotheses the specified and existential conclusions are
$$
\forall L\,\bigl(W(L)\land V(L)\Rightarrow T(x)\bigr),\qquad
\bigl(\exists L\, [W(L)\land V(L)]\bigr)\Rightarrow T(x).
$$
Instantiate the first on the witness of the existential, or package any supplied place for the reverse implication. `readings` proves equivalence. This is one obstruction expressed in two forms. A universal theorem with these conventions specializes to this field and ideal at the source level. Lean quantifies over systems **in this specialization**. A weaker premise allowing any one convergent place is also defeated on paper. A specified rule choosing a different completion, an all-completions requirement, an extra similarity or exterior condition, or a different notion of value needs separate testing. None is attributed to the author.

### C05–06 and the failure after (6.64)

Set
$$
R=\begin{pmatrix}0&6\\3/2&3\end{pmatrix},\quad B_j(y)=Ry+(0,33j/2),\quad j=0,1.
$$
Directly $\det R=-9$ and $\det(I-R)=-11$. Lean checks the inverses by composition. For $a,b\in\mathbb Z$, $6b$ is integral and $(3a+6b+33j)/2$ is integral iff $a\equiv j\bmod 2$. Thus `valid` includes both directions and $B_0(0)=0$.

* At $P$, $|a+bt|_P=\max(|a|_2,|b|_2/\sqrt2)$ since the finite valuations have opposite parity in uniformizer units. With input size $D$, the two weighted output sizes are bounded by $|b|_2/2$ and $\max(2|a|_2,|b|_2)/\sqrt2$, both at most $\sqrt2 D$. Equality holds at 1. Yet $R(t)=(6,3)$ has size $1/\sqrt2$, and $R^{-1}(1)=(-1/3,1/6)$ has size $\sqrt2$.
* At $A=3O$, $a^2-2b^2$ is a unit for a primitive integral pair modulo 3, since $2$ is a nonsquare. Clearing denominators and removing common factors gives $|a^2-2b^2|_3=\max(|a|_3,|b|_3)^2$. This yields the multiplicative max norm. All entries of $R$ lie in $3\mathbb Z_3$. Therefore $\|M_v\|_A\le3^{-|v|}$ for every word, uniformly strict for positive width.
* The rational address $-2$ lies outside $\mathbb N_0$. Widths 0 and 1 have canonical digit list empty. At $N\ge2$ the residue $2^N-2$ spells $01^{N-1}$. Put $w=(-9,-3/2)$ and $x=(-9,-18)$. Then $B_1w=w$, $B_0w=x$. The difference between evaluations at $w$ and 0 is $R^Nw$, so $X_N=x-R^Nw$ for every $N\ge1$, including width one by centering. The full error is at most $3^{-N}|w|_A$. The limit is the image of $-9-18t$, a global integer.
* The tail $w$ is exterior even at $P$, while its image under branch zero is integral. On $x$ the selected branch is one and $H(x)=(-108,-51)$. From $a\le-9,b\le-18$ either branch gives $a'\le-108$ and $b'\le-51$. This invariant excludes **every** positive return, including under arbitrary future choices. An incorrect edge alone could leave some other cycle available.

Thus the analytic tail identity actually holds in this example. What fails is the inference from it to an arithmetic history. The local branch formula can exist on the field without mapping the whole local lattice into itself. The selected map and the unrestricted formula have different domains of validity.

### Paper controls and seed counts

**W01 withdrawn.** The original [Task 004 E07](Task004-results.md) odd branch $(3(a-1)/2,3b/2)$ sends $(1,1)$ to $(0,3/2)$, violating even selected-coset preservation. Equivalently $v_2(9/4)+1=-1$ precludes inclusion in the lattice test below. The original periodic-word discussion inherits this defect. Retain its [correction notice](../investigations/backlog/periodic-word-measures.md). This is a project example error.

**W02 forward.** Use $B_0(a,b)=(a/2,-b)$ and the corrected $B_1(a,b)=(3(a-1)/2,3b)$. First coordinates test parity, $I-R_0=\operatorname{diag}(1/2,2)$, $B_0(0)=0$, determinants $-1/2,9/2$. Both $P$ norms equal 2. The $A$ norms are 1 and $1/3$, hence every positive canonical spelling contracts there. The points $(0,\pm1)$ alternate under zero labels. They cannot be numen values at **any** completion for rational binary codes.

Indeed a reduced rational in $\mathbb Z_2$ has odd denominator $b>0$. The numerator update $a\mapsto(a-bd)/2$ with matching digit $d$ keeps its size bounded by $\max(|a|,b)$, so the digits eventually repeat. Conversely a block of width $k>0$ and digit sum $m$ repeated forever gives $m/(1-2^k)$, and finite prefixing preserves rationality. Write the code $uv^\infty$. Zero-seeded values stay on the rational axis. If they converge, undo the rational affine prefix on the subsequence of complete blocks, using its nonzero scalar slope. Shifting by one block fixes the resulting limit under the scalar block map of slope $3^s/2^k\ne1$, $s$ the number of ones. The fixed point is rational and so is the restored limit. Injectivity excludes $\pm t$ even at split places where rationals may be dense. This includes an eventually zero address. It is a failure of visibility under the positive-code test alone.

**W03 pure converse.** Change only the odd translation of C05 to $c=(26,43/2)$. The parity test uses $3a+6b+43j$, and both linear tests persist. For $z=(-1,-1)$, $B_0z=(-6,-9/2)$ and $B_1B_0z=z$. Width two gives $(10)^\infty=-1/3$. At $A$ the errors at widths $2d+r$ are $R^{2d}(B_{(10)|r}(0)-z)$ for $r=0,1$, both decaying. The actual successor $(20,17)$ remains strictly positive in both coordinates under subsequent steps, so there is no return. Purity and a common linear part do not repair C04.

**W05 diagnostic.** Use a full lattice $L$ in a finite-dimensional $\mathbb Q_q$-space, finite-index $J\subset L$, lifts partitioning $L$ into $b_j+J$, invertible affine formulas, and *local* exact selection $L\cap B_j^{-1}L=b_j+J$. Test this locally. Global exactness can use several primes. For a fixed word $v$ of length $n$ use normalized additive Haar measure on seeds in $L$. Let $A_v$ consist of selected itineraries, $I_v$ of integral endpoints, $F_v=I_v\setminus A_v$, and $W_v=\{y\in I_v:B_v(y)\ne H^n(y)\}$. Then $W_v\subseteq F_v\subseteq I_v$ since a selected itinerary gives the correct value. Wrong itineraries could agree in value. Frequencies are neither counts of distinct images nor a law on words. Condition on $I_v$ only when it has positive measure.

For W03 use $L=\mathbb Z_2^2$, $J=2\mathbb Z_2\times\mathbb Z_2$, where the parity calculation is local as well. A selected output always has even first coordinate, hence $A_{10}=\varnothing$. Compute
$$
R^2=\begin{pmatrix}9&18\\9/2&18\end{pmatrix},\quad
B_{10}(a,b)=\left(9a+18b+26,(9a+43)/2+18b\right).
$$
Precisely odd $a$ give integral outputs. Their actual sequence is one then zero, giving $R^2y+Rc$, with $Rc=(129,207/2)\ne c$. Thus $I_{10}=F_{10}=W_{10}$ has mass $1/2$ and conditional wrong-endpoint proportion one. The parity test also works on global integer pairs since only powers of two occur in denominators. Since $\det(I-R^2)=55$, only $z$ closes this formal word. A singleton has Haar measure zero by shrinking residue classes. Its convergence and nonreturn required the separate W03 argument. C06 even has an exterior tail, missed by sampling only integral tail seeds.

**W04 reserve.** The unequal pair $(3b,3a/2)$ and $((3a-7)/2,6b-8)$ tests parity in the second and first coordinates respectively. The determinants are $-9/2,9$, $\det(I-R_0)=-7/2$, and zero is centered. Weighted norms at $P$ are $\sqrt2,2$ by evaluating the scaled swap and diagonal. At $A$ both have norm $1/3$. The same block fixes $(1,1)$ through $(3,3/2)$ and both remainders decay. The selected successor $(-2,-2)$ stays in the negative quadrant. This independent seminar control is unnecessary to the five-page argument.

### Conditional recovery and visibility

**A01–04.** Write $D_v\subseteq O$ for the inputs whose actual labels are the reverse of $v$. Then $D_{uv}=D_v\cap(H^{|v|})^{-1}D_u$. By induction $H^n=B_v$ on $D_v$ for $|v|=n$, so $\operatorname{Fix}(H^n)=\bigcup_{|v|=n}(\operatorname{Fix}(B_v)\cap D_v)$. The empty case is identity and gives no positive return.

For visibility, fix a selected block $v$ of width $k>0$ returning $x$, seed $s$ and compatible continuous affine actions at one place. At width $dk+r$ subtract the evaluation at the fixed point after the $d$ whole blocks. This leaves $M_v^d(B_{v|r}s-x)$ for $0\le r<k$. Decay on this finite list suffices. Strict block contraction gives decay by submultiplicativity. Equality of norms of powers is unnecessary and can fail for the coordinate swap at $P$ with norm $\sqrt2$ and square identity. A nonzero label permits rotation to a canonical spelling and transport to the other phases by continuous prefixes. W02 prevents ignoring the alternative. The draft uses $s=0$ only.

Conversely, given a full limit $\iota_L(x)$ for $uv^\infty$ with $x\in O$ and $|v|=k>0$, suppose $B_u$ is globally invertible and its inverse and $B_v$ act continuously and compatibly in that completion. Apply the inverse prefix to $\iota_L(B_u B_v^d(0))$ to recover the limit $\iota_L(w)$ with $w=B_u^{-1}x\in K$. Shifting $d$ by one and using Hausdorff uniqueness and injectivity proves $B_vw=w$. This establishes extraction **given** a global endpoint. It provides no general convergence or global lift.

Suppose now $D\supseteq O$ is partitioned into pieces $D_j$ extending the selector, and $B_j^{-1}D=D_j$ in the whole ambient field. Pull back from $x$ through the prefix and then around the block. Every source has the required label. The deterministic extension on $D$ therefore has a $k$-periodic point $w$. Since $x$ is a forward iterate of $w$, it too returns after $k$ steps. From $x$, forward invariance keeps the whole cycle in $O$. The unique outgoing labels repeat around the cycle. Reading backwards from $x$ in composition order gives $uv^\infty$ periodic from the start with period dividing $k$. Deterministic successors suffice for return on the actual finite edges if these agree with $H$ on $O$. Repetition of the given labels also needs their consistency. This distinction matters if two labels yield the same successor.

**A05–06.** For number fields and selector $\Lambda$, let $q$ range over rational primes dividing $[O:\Lambda]$. Work in $V_q=K\otimes_{\mathbb Q}\mathbb Q_q$ with $L_q=O\otimes_{\mathbb Z}\mathbb Z_q$, $J_q=\Lambda\otimes_{\mathbb Z}\mathbb Z_q$. These are whole rational-prime components. Every rational-linear operator extends there. Subtracting the value at a correct lift $b_j$ gives $R_jJ_q\subseteq L_q$. Then
$$
 B_j^{-1}L_q=b_j+R_j^{-1}L_q,\qquad
 \log_q[L_q:R_jJ_q]=v_q(\det R_j)+v_q([O:\Lambda]).
$$
The index follows by writing a basis of $J_q$ in an $L_q$ basis and multiplying determinants. Zero exponent **with inclusion** means equality, precisely the full preimage test $B_j^{-1}L_q=b_j+J_q$. Intersecting on $K$ gives the partition above by the primary decomposition of $O/\Lambda$. At 2 the exponent is one for C05 and W03, zero for W02. For a locally exact system the quotient $R_j^{-1}L_q/J_q$ counts classes, including the correct one. All other translated classes lie outside $L_q$. For a single letter even a large index gives no integral wrong endpoint from an integral seed.

For scalar slopes $a_j\ne0$, subtract the correct lift in the global exactness condition to obtain $O\cap a_j^{-1}O=\Lambda$. Ideal exponents give $\max(0,-v_\mathfrak p(a_j))=v_\mathfrak p(\Lambda)$. Thus at every selecting prime, an integral output forces membership of the input in the correct local coset, and conversely. Intersect just these local conditions. Denominators away from those primes are allowed, as $B_1(1/3)=1$ for shortened Collatz illustrates. Full ambient equality is only sufficient for correspondence. In reconciliation §5.3, $(3(a-j)/2,6b)$ fails the 2-index test, yet at 3 all seeded limits lie on the closed rational-coordinate axis over $\mathbb Q_3$ and every global cycle has $6^n b=b$, hence $b=0$. On that axis the scalar test and contraction apply. What is necessary on reachable states remains open. Milestone II still needs a specified theorem with both directions, rigidity and verified benchmark validation.

### A07 · Periodic transport

For the shortened map $B_0(y)=y/2$, $B_1(y)=(3y+1)/2$, use [Bernstein and Lagarias, *The 3x+1 conjugacy map*](https://websites.umich.edu/~lagarias/doc/bernstein.pdf), §1 (1.3)–(1.6), author copy pp. 1–2. Its parity map $Q=\Phi^{-1}$ gives $QH=SQ$ on $\mathbb Z_2$, with $S$ the low-digit shift. Prescribed parity $j$ forces $\Phi(j+2a)=B_j^{-1}(\Phi(a))$. The two inverses are $2y$ and $(2y-1)/3$.

For $v=j_0\cdots j_{k-1}$, $k>0$, with $s$ ones, $B_v(y)=3^sy/2^k+C_v$ has unique rational fixed point $r=C_v/(1-3^s/2^k)$. At 3 the multiplier has size $3^{-s}$ and A03 covers every remainder for $s>0$. For $s=0$ all evaluations and $r$ are zero. At 2 iterating the inverse recursion on the **reversed finite block** gives $B_{j_{k-1}}^{-1}\circ\cdots\circ B_{j_0}^{-1}=B_v^{-1}$. Its unique fixed point is $\iota_2(r)$, giving $\Phi((v^{\rm rev})^\infty)=\iota_2(r)$ while $X_3(v^\infty)=\iota_3(r)$. The latter and former live in different fields. No integrality in $\mathbb Z$ is claimed for every $r$.

For the second proposition retain the genuine integral history hypothesis through the periodic cycle and the prefix $u$. Continuity gives $X_3(uv^\infty)=\iota_3(B_u r)$, selection in application order gives $B_u r=H^{|u|}r$, and conjugacy gives the left rotation by $|u|$ of $v^{\rm rev}$ repeated. For $10$, $B_{10}(y)=3y/4+1/2$, $r=2$, and the parity word is $01$. This connects the completions through a witness only. The opposite question about parity of arbitrary rational inputs remains outside the argument. Classical cycle algebra and BL are close antecedents. The exact comparison has no priority finding.

### B01 · Independent benchmark

Let $P_f=\mathbb F_2[X]\subset\mathbb F_2(X)$ with selector $f(0)$ modulo $(X)$. The two branches are $y/X$ and $((X+1)y+1)/X$. Their nonzero slopes give bijections on the field. The first fixes zero, $1-1/X$ is a unit there and the constant term tests divisibility of the selected numerator exactly. `residue_mk` and `hydra` implement the actual quotient, with `clears` reducing to a polynomial identity. This specializes the model directly.

For $f\ne0,1$ rank by $(\deg f,\operatorname{ord}_X(f+1))$ with degree first. An even step loses one degree and preserves nonvanishing. For odd $f$ put $g=(f+1)/X\ne0$. Then $Hf=f+g$ has the degree of $f$, while $Hf+1=(X+1)g$ loses one factor of $X$ relative to $f+1$. The generic `exits` only requires decrease when both states are active. Well-foundedness and nonvanishing force $\exists n\ge0,\ H^nf=1$ for $f\ne0$. Both 0 and 1 are fixed. A large multiple of a positive period forces any nonzero periodic point to equal 1. For nonempty $U$ with $H^{-1}U=U$, membership propagates both ways along the hit, so all nonzero points have identical membership. The two disjoint indecomposable classes are $\{0\}$ and its complement, matching v5 Def. 4.2.

[Snapp and Tracy, *The Collatz Problem and Analogues*](https://cs.uwaterloo.ca/journals/JIS/VOL11/Snapp/snapp.pdf), JIS 11 (2008), 08.4.7, §2.1 pp. 2–3, gives this exact shortened map. Their Th. 2.1 includes zero as printed, although it is fixed. Finiteness with nonincreasing degree gives eventual repetition, without guaranteeing a return of the starting polynomial. Pass to the repeating tail of a putative nonhitting nonzero orbit. Constant degree then forces only odd steps. The order identity above justifies the successive low-coefficient obstruction. Lean uses direct descent throughout. The result is independently known. No proof priority or independent numen derivation follows. For the neighboring unshortened convention and indirect Hicks et al. attribution see the [earlier comparison](../docs/research/literature-review.md#benchmark-evidence). I did not newly verify the Monthly text.

### Weitz · Source and status only

[Mario Weitzer, *An introduction to p-adic systems*, arXiv:1911.09624v2](https://arxiv.org/pdf/1911.09624v2), [history](https://arxiv.org/abs/1911.09624), 9 March 2021. Question 14 is on **p. 92**. For $p\ge2$ the paper describes prescribing tails on countable sets by a block-compatible digit table and asks, in particular, for a suitably “nice” system whose digit expansions on $\mathbb Q\cap\mathbb Z_p$ eventually consist entirely of zeros. A specific class and being “closed on the integers” are suggestions. See Th. 3.12 p. 16 and Lemma 3.15 p. 17. The author’s example with ternary integer inputs has a different target set.

In (2.23)–(2.31) pp. 7–8 the induced transition is $T(x)=(F_j(x)-[F_j(x)]_p)/p$ for $j=[x]_p$. In weak canonical form it is $F_j(x)/p$ on the selected class. Closure of the restriction to $\mathbb Z$ therefore naturally means $T(\mathbb Z)\subseteq\mathbb Z$. This reading concerns the effective transition. It imposes no independent requirement on every raw formula off its class. Digits are $[T^n x]_p$ and the block condition on p. 9 equates agreement of $k$ initial digits with congruence modulo $p^k$. An all-zero itinerary need not designate the state 0 without further conditions.

The survey’s **prime-base** candidate A would choose a surjective residue-preserving isometry $h$ fixing zero, mapping rational $p$-adic integers onto $\mathbb N_0$ and integers onto a shift-invariant subset via a colored dense-set construction. It proposes $T=h^{-1}Sh$, preservation of both sets of inputs, and exact basin $\bigcup_{n\ge0}T^{-n}\{0\}=\mathbb Q\cap\mathbb Z_p$. No finite presentation is supplied. Candidate B proposes failure of universal eventual-zero digits for any finite collection of nonconstant **effective** rational polynomial transitions, using a denominator at a second prime. The terminal state and raw-to-effective convention matter. These are descriptions of the proposals only. No verification of their proofs, priority search, extension to arbitrary polynomial coefficients, or conclusion about whether the question remains unsolved was undertaken. The survey’s “apparent solution” language is excluded.

## Fresh verification

### Environment and kernel reports

Linux x86_64, Bash, Lean 4.29.0 Release on PATH, external build under `$HOME/Research/Lean-v4.29.0`. The package checkout revisions matched the [documented set](../README.md#rebuild-and-audit) and showed no tracked edits. The scripts use prebuilt dependency libraries. This was a fresh project rebuild, without provisioning or rebuilding Mathlib from source.

```text
lean               98dc76e3c0a9b856c9b98726b713fb04fab16740
mathlib            8a178386ffc0f5fef0b77738bb5449d50efeea95
aesop              7152850e7b216a0d409701617721b6e469d34bf6
batteries          756e3321fd3b02a85ffda19fef789916223e578c
Cli                7802da01beb530bf051ab657443f9cd9bc3e1a29
importGraph        48d5698bc464786347c1b0d859b18f938420f060
LeanSearchClient   c5d5b8fe6e5158def25cd28eb94e4141ad97c843
plausible          83e90935a17ca19ebe4b7893c7f7066e266f50d3
proofwidgets       3c52dee17f0cd89c1ec14de78920d1bdaa3d26b3
Qq                 707efb56d0696634e9e965523a1bbe9ac6ce141d
```

Reproduce from the repository root. `P` was `/tmp/crossprime-phase-i.5nwEcY` in this run. Temporary logs, copies and tooling are disposable. The report records their checksums so they need not be tracked.

```bash
git rev-parse HEAD
git status --short --branch
export LEAN_ENV_ROOT="$HOME/Research/Lean-v4.29.0"
lean --version
for p in "$LEAN_ENV_ROOT"/.lake/packages/*; do
  echo "$p"
  git -C "$p" rev-parse HEAD
  git --no-optional-locks -C "$p" status --short --untracked-files=no
done
P=$(mktemp -d /tmp/crossprime-phase-i.XXXXXX)
for t in 001 002 003 009; do
  bash "checks/task$t.sh" > "$P/task$t.txt" 2>&1
  status=$?
  echo "task$t exit $status"
done
diff -u checks/Task002-output.txt "$P/task002.txt"
grep -h 'depends on axioms:' "$P"/task*.txt
sha256sum "$P"/task*.txt
```

| Fresh command and corresponding inspection file | Exit | Axiom lists | SHA-256 of combined output |
|---|---:|---:|---|
| `bash checks/task001.sh` · [Task001](../checks/Task001.lean) | 0 | 9 | `17a1e3e0d932f9dcd610549423999045fb010eff179b7065ef0c70b8f68a57b1` |
| `bash checks/task002.sh` · [Task002](../checks/Task002.lean) | 0 | 6 | `cf5b1cd5c06d0658cead718d6414fd2df87a43ac520357f873c6f39c15a69f90` |
| `bash checks/task003.sh` · [Task003](../checks/Task003.lean) | 0 | 18 | `fca3f99dd63e81df46a896ed644cb7554abd0f8cc7efc004385fffe62d67b55b` |
| `bash checks/task009.sh` · [Task009](../checks/Task009.lean) | 0 | 68 | `2467b1e13a5800a91a7f4a6af851e40d13f31e45da797710c10c34f84483ec48` |

Each script creates an empty temporary build first on `LEAN_PATH`, compiles with `-DwarningAsError=true` and runs the linked inspections including `#print axioms`. No Lean warnings or failures. Of 101 lists, 99 are exactly `[propext, Classical.choice, Quot.sound]`. `Crossprime.Converse.order` and `padding` use `[propext, Quot.sound]`. No unexpected dependencies. The four output hashes match the **historical** consolidation hashes. The [tracked 002 transcript](../checks/Task002-output.txt) also matched by direct diff. No transcripts or checks replaced.

I compared the printed factorization witnesses and conjunction, the six exploration results, the polynomial signatures including the exact set predicate, and the printed system, validity, norm, input, value and implication definitions to the statements above. The 009 boundary examples check composition order, widths zero and one, iterate zero and failure after one step. The quantified nonreturn comes from `nonperiodic`. Mathlib interfaces include `AbsoluteValue`, `HeightOneSpectrum.adicAbv`, `LinearEquiv`, `PadicInt.toZModPow`, `Completion (WithAbs L)`, `Function.mem_periodicPts`, `RatFunc.algebraMap_injective`, `X_dvd_iff`, `natTrailingDegree_mul` and `Prod.Lex`. No new declarations were needed.

### Exact arithmetic checks

Python 3.14.10, integers and `fractions.Fraction` only. Matrix columns were evaluated on $(1,0),(0,1)$, with two-by-two determinant $ad-bc$. The values for $R,I-R,R^2,I-R^2$ were $-9,-11,81,55$. I checked the displayed C06 and W03 identities, inverse image of 1, the W02 zero cycle, and W04 intermediate, return and successor. The C06 canonical values for widths 0 through 4 were $(0,0),(0,0),(99,99/2),(396,693/2),(2178,1683)$. Width checks through 12 passed for both C06 and W03. The following equivalent replay includes the finite population check. It counts $A,I,F,W$ and fixed seeds in that order.

```python
from fractions import Fraction as Q
from itertools import product

def R(y):
    a,b = y
    return 6*b, Q(3*a,2)+3*b

def add(y,z,k=1):
    return tuple(a+k*b for a,b in zip(y,z))

def B(j,y):
    return add(R(y),c,j)

def H(y):
    return B(int(y[0]) % 2,y)

def run(word,y):
    for j in reversed(word):
        y = B(int(j),y)
    return y

zero = (0,0)
c = (0,Q(33,2))
w,x = (-9,Q(-3,2)),(-9,-18)
assert B(1,w)==w and B(0,w)==x and H(x)==(-108,-51)
for n in range(1,13):
    w = R(w)
    assert run('0'+'1'*(n-1),zero)==add(x,w,-1)
c = (26,Q(43,2))
z = (-1,-1)
assert B(0,z)==(-6,Q(-9,2)) and run('10',z)==z
assert H(z)==(20,17) and H(H(z))==(102,81)
for n in range(13):
    d,r = divmod(n,2)
    e = add(run('1'[:r],zero),z,-1)
    for _ in range(2*d):
        e = R(e)
    assert run(('10'*6)[:n],zero)==add(z,e)
counts = [0]*5
for a,b in product(range(-16,16),repeat=2):
    y = (a,b)
    v = run('10',y)
    assert v==(9*a+18*b+26,Q(9*a+43,2)+18*b)
    A = a%2==0 and B(0,y)[0]%2==1
    I = all(t.denominator==1 for t in v)
    for i,test in enumerate((A,I,I and not A,I and H(H(y))!=v,v==y)):
        counts[i] += test
assert counts==[0,512,512,512,1]
```

The 1,024 inputs corroborate the local proof. The unrestricted counts use parity and Haar invariance, uniqueness uses the determinant, convergence uses contraction, and nonreturn uses the invariant region.

### Access, versions and reproducibility

The scope extends the [18 December log](../references/literature-search-log.md) only for selected claims. I checked arXiv histories for Hydra5, PartI, Arch and Weitz and searched for Siegel, `2601.17030`, `v6`, corrections, errata, Theorem 6.1, wrong values and correspondence. No superseding version or clarifying notice surfaced in those channels. No private messages were sought. I used the university copies of BL and ST directly. The prior review’s incomplete coverage of early parity sources, Hicks et al. and print versus revised preprints remains a historical limitation. No new broad novelty search was attempted.

`sha256sum -c investigations/JerShuLattice/SHA256SUMS` passed all seven entries. Web preview of the exact v5 PDF failed. Direct retrieval via `curl -fsSL` succeeded and matched `resources/2601.17030v5.pdf`. The local text was extracted with `pdftotext -layout resources/2601.17030v5.pdf "$P/siegel.txt"`. Poppler warned about font types on some source PDFs. The pages containing the decisive quantifiers, BL formulas and Question 14 were also read as images. Source coverage is targeted passages. The checks do not certify entire papers.

Files below were saved under `$P`. For numeric stems use `https://arxiv.org/pdf/` followed by the stem without `.pdf`. The two other links identify their exact copies. For each PDF the extraction used the same stem with `.txt`.

| Temporary file | SHA-256 |
|---|---|
| `2601.17030v1.pdf` | `381b0df3767db098abfb58c8e496c88aad8a15055300508e5124b8f0bf8a7bcd` |
| `2601.17030v2.pdf` | `761378556be7080cef02aafc26a11c3d4b316d783c2b5590960d8bf8679874f3` |
| `2601.17030v3.pdf` | `d596e33a651b05300d96a4c2719fae64022eb1abea6b2063a132f08a780139f8` |
| `2601.17030v4.pdf` | `1e14ba45db1e5f55b8f6b29ca9cbca9449ddd62e09a456930880fcca4b3234d5` |
| `2601.17030v5.pdf` | `b041192f050966ceafb03a5f9a846d90357fbc8d05416f46e3e6d5caa76a28e5` |
| `2007.15936v4.pdf` | `814285aae0b428d675deb8efd007581598a4b011b99bef905adaee385f3730e3` |
| `2412.02902v1.pdf` | `cf9de6c47d399768b0f5cff16577d60c54629666524fd0c91f73ed52a6fd4f34` |
| `2609.33018v1.pdf` | `dc9c9337be0ff2e3e03fd262172abdbb8d9651688691e40b7ac9230a27fc71ca` |
| `1911.09624v2.pdf` | `5129720632344579ac6753248cf4a01b821725dd68689f381100f6ee01e656e4` |
| [snapp.pdf](https://cs.uwaterloo.ca/journals/JIS/VOL11/Snapp/snapp.pdf) | `d782b79ee5617e88754a05250b7f948f5910aa629d3e562be75443bce3f235ce` |
| [bernstein.pdf](https://websites.umich.edu/~lagarias/doc/bernstein.pdf) | `476b0149d6d6f7944e9bf470a9347a14336547a116c5eb6877d020219a5b4c4e` |

### Rendering and inspection

No system TeX installation was changed. The temporary [Tectonic 0.17.0 release](https://github.com/tectonic-typesetting/tectonic/releases/tag/tectonic%400.17.0) for x86_64 Linux musl was checked against the release SHA-256 `8533d07f9ccbd7a65824b9e0459041bca34af1eb33daba48f59215593753a3b7` of `$P/tectonic.tar.gz`. Binary `$P/tectonic`, cache `$P/cache`, bundle index stem `6ffe055852f8faf66c0acbe1a7fb27f87b869a90bad1204f3bf4d9683f597c7c`. Initial offline compilation lacked fonts. Fetching the missing bundle resources fixed it. I reflowed an overlong proof reference, then repeated both the inspection build and a clean default-output build using cached resources.

```bash
export XDG_CACHE_HOME="$P/cache" PATH="$P:$PATH"
d=docs/research/communique
mkdir -p "$P/build"
tectonic -C --untrusted --keep-logs --keep-intermediates -o "$P/build" "$d/crossprime-communique.tex"
tectonic --only-cached --untrusted "$d/crossprime-communique.tex"
cmp "$P/build/crossprime-communique.pdf" "$d/crossprime-communique.pdf"
pdfinfo -url "$d/crossprime-communique.pdf"
pdffonts "$d/crossprime-communique.pdf"
pdftotext -layout "$d/crossprime-communique.pdf" "$P/build/out.txt"
pdftoppm -scale-to 960 -png "$d/crossprime-communique.pdf" "$P/build/page"
```

Both final builds succeeded, byte-identical in this run. PDF SHA-256 `8858514b1bd77479991c672a2a158aaf8feb05650b06f1787c6ceda6e74e7f5e`. **Six US Letter pages, five of main text plus one reference page.** I inspected all six rendered pages, the log, extracted text, PDF links and fonts. No final TeX warnings, overfull boxes, missing glyphs, unresolved citations, clipped equations or disruptive page breaks. All fonts embedded. Two math fonts lack Unicode maps, so use the TeX for copying formulas. The six bibliography targets and public [repository root](https://github.com/CicadaSisterhood/crossprime) were accessible by direct retrieval. I used the root and printed revision and module paths because web preview of the revision tree did not resolve. The bibliography is an inline subset of [crossprime.bib](../references/crossprime.bib) with checked locators. No external BibTeX run.

## Handoff and change manifest

**Researcher decisions.** Review the two formal readings against v5, especially the choice of completion, width, branch scope and whether an exterior condition should be separate. Judge the short paper proofs and attribution during targeted discussion. Decide whether to accept or revise the draft, whether any version may circulate and when to release the freeze. Nothing here implies endorsement by Siegel. No correspondence has been reproduced or sent.

| Path | Disposition |
|---|---|
| [agent_work_product/phase-i-claim-audit-and-communique-results.md](phase-i-claim-audit-and-communique-results.md) | New technical report, claim crosswalk and reproduction record. |
| [docs/research/communique/crossprime-communique.tex](../docs/research/communique/crossprime-communique.tex) and [PDF](../docs/research/communique/crossprime-communique.pdf) | New standalone source with inline bibliography and locally rendered review draft. The PDF is eligible for version control. |
| [docs/research/communique/README.md](../docs/research/communique/README.md) | New build and inspection instructions. |
| [docs/research/communique/researcher-preparation.md](../docs/research/communique/researcher-preparation.md) | New private guide, oral outlines, seven targeted clusters and separate solutions. Review its inclusion separately before any public commit. |
| [README.md](../README.md) | Replace the ambiguous gate sentence with active freeze and review status. |
| [docs/research/roadmap.md](../docs/research/roadmap.md) | Replace only the final gate paragraph with the authorized decision sequence. Both superstreams, milestones and historical baseline stand. |
| [docs/research/task-queue.md](../docs/research/task-queue.md) | Replace only the closing gate text. No reordering, new task IDs or adoption of 010a–011a or early 012. |
| [docs/research/claim-provenance.md](../docs/research/claim-provenance.md#phase-i-addendum) | Append dated W05 and A07 paper checks and Weitz proposal status. Preserve all earlier IDs and text. |
| [references/annotated-bibliography.md](../references/annotated-bibliography.md#weitz) | Extend only the existing Weitz locator and scope. Bibliography keys unchanged. |

The untracked commission predates this work. Include it in any later local incorporation decision since active links use that path. Prior reports, commissions, checks, Lean files, dependency setup, external notes and backlog files are unchanged. The old Stage A hash list describes its historical inputs. To replay the consolidation report’s checkpoint after these edits, read each path with `git show 348d356e539c557e246639773f494ca1fcc60416:<path>` and apply its recorded pre-concordance split for the ledger.

**Final checks.** The historical Stage A hashes passed using that method. A scan of the eight new or edited Markdown files resolved 328 local inline destinations, including 130 heading fragments, in this working tree. The six citation keys and URLs matched the existing BibTeX entries. The arithmetic replay above returned the stated counts. `git diff --check` passed, the staged diff was empty and HEAD was unchanged. The historical broken links documented in the prior consolidation were outside this scan.

**Deferred questions already raised in the materials.** The Seminar VI diagnostic asks which exterior classes are actually reached. The transport note asks how far the shared rational witness method generalizes. The survey suggests wider coefficient fields. These retain their original provenance and are not new commissions. Dedicated portfolio evaluation comes only after review and separate authorization. Question 14 is the current publication preference with no adopted priority. Milestone I remains complete for the two readings. Milestone II remains open.

## Phase I completion checklist

- [x] Finite public claim list and immediate dependencies traced to evidence, source boundaries and provenance. Withdrawals and independent paper proofs distinguished.
- [x] All four Lean checks freshly passed with 101 axiom reports. Exact computations replayed.
- [x] Pinned primary target and selected historical passages compared. Authorial interpretation, incomplete historical coverage and novelty gaps are explicit.
- [x] Standalone five-page main text plus references built, inspected and supplied with reproducible source.
- [x] Private preparation follows the draft and separates exercises from answers. No performance assessment or seminar execution.
- [x] Active gate records reflect draft delivery with acceptance pending. No changes to task priorities.
- [x] Manifest and limitations recorded. No material technical blocker remains for this delivery.

**Stop at review.** No new formalization, portfolio evaluation, Question 14 proof campaign, commit, push, contact or release.
