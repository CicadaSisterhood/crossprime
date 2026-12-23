# Defending the Crossprime communiqué

**Private preparation for the researcher and seminar assistant · 22 December 2026.** Use with the [review draft](crossprime-communique.pdf), [audit](../../../agent_work_product/phase-i-claim-audit-and-communique-results.md) and [claim ledger](../claim-provenance.md). Keep this guide out of any circulation package. The questions below are a plan for targeted discussion. No seminar has been conducted and no readiness judgment is recorded.

## Two-minute opening

Crossprime began as a Lean formalization of Maxwell Siegel’s work on residue-selected affine dynamics. Think of the shortened Collatz map. Parity tells you which formula to apply. In a second construction, the numen, you choose a string of formulas yourself, start from zero and look for a limit. You can select at one prime and take the limit at another.

Why should an integral limit come from an actual cycle? In the scalar example a wrong parity introduces a denominator that subsequent steps cannot remove. That observation has a precedent in Siegel’s own work. With rational-linear maps we found a mechanism that defeats this argument. A matrix can expand strongly in one direction and bring an exterior point back into the lattice in another.

In a quadratic field we verified an example in Lean. Every nonempty word contracts at one place above three. The rational binary input minus two has a limit there equal to the image of a global integer. Yet no positive iterate returns that integer to itself. The conclusion addresses two precise ways of reading the unindexed value in Theorem 6.1. Which convention was intended remains a question for discussion.

The other direction has its own difficulty. A genuine cycle can use only zero labels and escape every rational address. We have a paper example and separate sufficient tests for visibility and for recovering a history.

We also work from known dynamics. Over the two-element polynomial ring we verified convergence of a shortened Collatz map by descent. A further question comes from Weitzer. Can digit expansions terminate on every rational input while the system preserves ordinary integers? We have two proposals to scrutinize, with different constraints on the formulas. The common question is what arithmetic information a symbolic description retains.

## A 13-minute board plan

| Time | Board action | Point to leave visible |
|---|---|---|
| 0–2 | Write $B_{10}=B_1B_0$ for shortened Collatz. Compare $2\to1\to2$ with the formal value $B_{10}(0)=1/2$. Write $X_3((10)^\infty)=\iota_3(2)$ and $Q(2)=(01)^\infty$. | A numen digit names an incoming branch. Forward parity starts at the present state. |
| 2–4 | Give the simultaneous criterion in two lines by evaluation at $1$. Draw $1,t$ and the diagonal distortion. Define the selector $P=(t)$, $t^2=2$. | General rational-linear maps include operators with unequal ratios. Keep the diagonal example separate from the next matrix. |
| 4–5 | Write (i), (ii), $W,V,T$ and the two implications. Name the place $A$ over 3. | A given witnessing completion suffices in these readings. |
| 5–8 | Write $R,c,w,x$. Check parity, both norms, $X_N=x-R^Nw$, then the negative invariant region. | A formal fixed tail outside the lattice can give an integral, nonreturning endpoint. |
| 8–9 | Change only $c$. Trace the false $10$ cycle and the actual successor. Display $1/2$ alongside the singleton. | Seed frequency and cycle closure ask different questions. |
| 9–11 | Draw two arrows for correspondence. Put the remainder formula and the corrected invisible pair under one. Put $B_j^{-1}D=b_j+J$ and the determinant index under the other. | Extraction, backward selection, forward invariance and uniqueness of labels each do different work. |
| 11–12 | Give the polynomial map and $H(f)+1=(X+1)(f+1)/X$ for odd inputs. Cite Snapp–Tracy and exclude zero. | Independent descent supplies a benchmark. |
| 12–13 | Describe Weitzer’s original choice of conditions and the two prospective prime-base approaches. Close with the place and exterior questions. | No answer or priority claim is being announced. |

For ten minutes omit the seed enumeration and the derivation of the determinant test. Keep the selector, the full limit, positive nonreturn, attribution and the forward control. For fifteen minutes add the complete-block argument at a split place and the reversal calculation below.

## Claim sheet

Use $K=\mathbb Q(t)$, $t^2=2$, $O=\mathbb Z[t]$, $(a,b)=a+bt$, $P=(t)$ and $A=3O$ on pp. 2–4. The letters $P,A$ denote primes and their indicated absolute values by context. $Q$ on p. 1 records parities. $T$ on p. 2 denotes a proposition, while on p. 5 it denotes an induced transition. The seed is zero. Repetition keeps the actual width.

### Page 1 · Two directions of coding

**A07, paper.** In shortened Collatz each $v$ of width $k>0$ with $s$ ones has one rational fixed point $r=C_v/(1-3^s/2^k)$. The numen of $v^\infty$ in $\mathbb Q_3$ and inverse parity at the reversed repetition in $\mathbb Q_2$ are the two images of $r$. For $s>0$ use block contraction at 3, including remainders. For $s=0$ use centering. Under actual integral prefix transport $B_u r=H^{|u|}r$, the forward parity address rotates left by $|u|$. Reversal comes from inverse composition. Rotation comes from time. BL §1 supplies the conjugacy. This comparison neither defines a map between completions nor establishes ultimate periodicity for every rational input.

### Page 2 · Norms and theorem translation

**L01, Lean.** For arbitrary $K/F$, $R\in\mathrm{GL}_F(K)$ and real absolute values $A_i$, factorization with one scalar and a simultaneous isometry is equivalent to $A_i(Ry)=d_i A_i(y)$ for every $y$, with $d_i>0$ independent of direction. Evaluate at 1. Uniqueness requires $U(1)=1$. The map $(a,b)\mapsto(a,2b)$ gives ratios $1,1/2$ at the extending $P$ value. The number-field case suffices to defeat the conjunction. L02 checks algebraic descent along a projection. Its use for continuous extensions is a paper argument.

**C01–04, Lean targets and source interpretation.** For every such quadratic binary system take $R_j\in\mathrm{GL}_{\mathbb Q}(K)$, $c_j\in K$, $B_j(y)=R_j y+c_j$. On $O$, $H$ selects by $a\bmod2$ and $B_j(y)\in O$ iff $j$ is selected. Require $I-R_0$ invertible and $B_0(0)=0$. Norms are suprema of bounded ratios on nonzero global inputs of size at most one. Require

$$
\forall n>0\ \exists L,\quad \|M_{d(n)}\|_L<1,\qquad
\exists P'\mid P\ \forall j,\quad \|R_j\|_{P'}>1 .
$$

Here $d(n)$ is canonical, and the second test uses one associated absolute value and prime exponent at least one. For every global $x\in O$ and $\alpha\in\mathbb Z_2\cap\mathbb Q$, let $W(L)$ mean contraction of some positive canonical code, $V(L)$ mean every-width convergence to $\iota_L(x)$ and $T$ mean $\exists k>0,\ H^kx=x$. Both $\forall L\,((W(L)\land V(L))\Rightarrow T)$ and $(\exists L\, [W(L)\land V(L)])\Rightarrow T$ fail as universal claims. Their equivalence uses independence of $T$ from $L$. Source intent is unresolved.

### Page 3 · Keep the examples apart

| ID and status | Branches in the quadratic model | Mechanism and limit of inference |
|---|---|---|
| C05–06 · Lean | $R(a,b)=(6b,3a/2+3b)$, $B_j(y)=Ry+j(0,33/2)$ | $w=(-9,-3/2)$ fixed by one, $x=(-9,-18)=B_0w$. Full limit at $A$ for $-2$. Negative region excludes every return. No all-completions claim. |
| W03, W05 · paper and finite check | Same $R$, odd offset $(26,43/2)$ | $10$ closes at $(-1,-1)$ through an exterior point. True successor $(20,17)$. Half the local seeds yield integral wrong endpoints. Only one closes. |
| W02 · paper, p. 4 | $(a/2,-b)$ and $(3(a-1)/2,3b)$ | Exact selection and positive-code contraction still miss the zero-label cycle $\pm t$. W01 used $3b/2$ and fails on $(1,1)$. |
| W04 · paper, reserve | $(3b,3a/2)$ and $((3a-7)/2,6b-8)$ | Different linear parts. $10$ closes at $(1,1)$ through $(3,3/2)$ while the selected successor $(-2,-2)$ stays negative. |

For C05 the two norms are $\max(|a|_2,|b|_2/\sqrt2)$ and $\max(|a|_3,|b|_3)$. The first reflects ramification and the second inertness. The operator norm at $P$ is $\sqrt2$ and $R^{-1}(1)$ has size $\sqrt2$. At $A$ the bound for any word of length $k$ is $3^{-k}$. For C06, $X_N(-2)=x-R^Nw$ for $N\ge1$. In W03, $-1/3$ is the **code**. The endpoint is $-1-t$.

### Page 4 · Conditional paper lemmas

**Visibility A03.** For a selected returning word $v$ of width $k>0$ in a compatible completion, the error at $dk+r$ is $M_v^d(B_{v|r}(0)-x)$. Bound each of the $k$ remainders. W02 meets (i) while the returning word contains only zeros.

**Extraction A04.** With an embedded global endpoint for $uv^\infty$, compatible continuous inverse prefix and block, remove $B_u$ on whole blocks. The resulting limit is the image of $B_u^{-1}x$. Shifting one block gives the formal fixed tail. Existence of the endpoint was assumed.

**Recovery A02, A05–06.** In $K\otimes\mathbb Q_2$ let $D=O\otimes\mathbb Z_2$, $J=P\otimes\mathbb Z_2$. Given correct-coset inclusion, exact full preimage $B_j^{-1}D=j+J$ is equivalent to $R_jJ=D$, detected by $v_2(\det R_j)+1=0$. Pull back the prefix and one whole cycle. Determinism keeps the prefix on the cycle. Forward invariance from $x$ gives global return. Unique outgoing labels make the given address purely periodic. This certificate can be stronger than needed on reachable histories. Part I’s scalar argument is a precedent.

### Page 5 · Independent results and proposals

**B01, Lean.** In $\mathbb F_2[X]$ use $f/X$ on constant coefficient zero and $((X+1)f+1)/X$ on one. Numerator divisibility is exact. Degree falls on even nonzero inputs. For odd $f\ne1$, the degree stays fixed and $\operatorname{ord}_X(f+1)$ drops by one. Every nonzero input reaches 1, including time zero. Fixed points 0 and 1 exhaust periodic points. The irreducible nonempty classes with $H^{-1}U=U$ are $\{0\}$ and its complement. Snapp–Tracy §2.1 has the exact map. The printed quantifier needs the zero exception. This verification uses independent descent.

**Weitz, proposal only.** Question 14 asks for eventual zero digits on rational $p$-adic integers with some further desirable structure. We read integer closure as $T(\mathbb Z)\subseteq\mathbb Z$ on the induced transition. A prime-base proposal seeks a residue-preserving conjugacy with a prescribed image of the ordinary integers. A complementary proposal would obstruct universal termination for finitely many nonconstant rational polynomial transitions at a second prime. The proof status, originality, subsequent literature and arbitrary-coefficient extension are unresolved.

## Reading in order

Prerequisites are the ideal valuation versus a normalized absolute value, a full lattice over $\mathbb Z_q$, composition of affine maps, completeness and lexicographic descent. The only measure fact needed is that equal-index residue classes have equal Haar mass. Learn the signature of each Lean conclusion before studying tactic details.

1. **Translation first.** [Siegel v5](https://arxiv.org/pdf/2601.17030v5) pp. 9–10 Defs. 5.1–4, pp. 11–13 (6.2)–(6.10), p. 15 (6.21), pp. 19–20 Th. 6.1 and (6.55)–(6.64). Compare [Conclusion](../../../Crossprime/Converse/Conclusion.lean) and [Norms](../../../Crossprime/Converse/Norms.lean). Mark exactly where the proof first needs admissibility.
2. **Local structure.** V5 pp. 6–7 Defs. 3.3–5 and Prop. 3.1. Read [Factorization](../../../Crossprime/Factorization.lean), [Refutation](../../../Crossprime/Refutation.lean), [Task 002](../../../agent_work_product/Task002.md) on projection and the [integrated report](../../../agent_work_product/Task006a-009-results.md) with [Orbit](../../../Crossprime/Exploration/Orbit.lean) and [Limit](../../../Crossprime/Converse/Limit.lean).
3. **Closest earlier argument.** [Part I v4](https://arxiv.org/pdf/2007.15936v4#page=33) Def. 17 through Lemma 7 and pp. 38–39 (2.63)–(2.71). [Dissertation](https://arxiv.org/pdf/2412.02902v1) printed pp. 309–311, 328–333, especially Def. 5.19 and Prop. 5.14. Compare “proper” to v5. Use the [audit](../../../agent_work_product/phase-i-claim-audit-and-communique-results.md#source-comparison) for version changes.
4. **Controls.** [Reconciliation](../../../agent_work_product/post-task009-reconciliation-results.md) §§4.1–4.4, 5.1–5.5 and 6.1–6.2. [Seed diagnostic](../../../investigations/backlog/integral-wrong-values.md) through the exceptional seed. Check the first two coordinates yourself.
5. **Positive comparison.** [Bernstein–Lagarias](https://websites.umich.edu/~lagarias/doc/bernstein.pdf) §1 (1.3)–(1.6), then [transport](../../../investigations/backlog/numen-bernstein-transport.md) Props. 1–2. Write out the inverse branch order.
6. **Benchmark and status.** [Snapp–Tracy](https://cs.uwaterloo.ca/journals/JIS/VOL11/Snapp/snapp.pdf#page=2) §2.1 pp. 2–3, [FunctionField](../../../Crossprime/FunctionField.lean) `odd_step` through `classes`. [Weitzer v2](https://arxiv.org/pdf/1911.09624v2#page=92) Question 14, pp. 7–9 (2.23)–(2.31) and block definition, pp. 16–17 Th. 3.12 and Lemma 3.15. Read the [survey](../Open%20problems%20within%20reach%20of%20Crossprime) §§3.2, 3.6, 4.1, 4.4–5 for the proposed scope only.

**Defer** the Fourier audit, spectral papers beyond the cited scalar passage, general measure and building programmes, detailed stopping-time literature, Question 6 and proofs of the Question 14 proposals. These are outside this discussion plan.

## Adversarial mini-seminars

Use these in order, with the answer section covered. The first three defend the formal claims. The next two test the paper arguments. The last two test the independent work and the limits of attribution. Ask the speaker to label each step as formal, paper, computational or unresolved. A request for a stronger theorem should elicit the exact missing hypothesis.

### 1. What was translated?

1. **Board.** Starting with an empty board, quantify the system, $x$, address and places. Prove the logical equivalence. Does “specified” mean that one place has been chosen before the system?
2. **Objection.** “The proof excludes natural inputs. Your example has finite truncations, so the code is excluded.” What changes between v1–v4 and v5? What if the intended value is simultaneous?

### 2. What can change under a change of coordinates?

3. **Board.** Derive the full integer ring and selector. Check invertibility, exact integrality and the two local norms for C05. Distinguish the valuation of the selector ideal from $|t|_P$.
4. **Objection.** “Diagonalize separately at each place, or change the normalization. Then Proposition 3.1 is fine.” Give the obstruction and describe what one may change. Why does density fail to settle extension at a split place?

### 3. Can the full witness be reproduced?

5. **Board.** Give the canonical spellings and evaluations at widths $0,1,2$. Derive the error identity for all positive widths. Why does this avoid assuming that a matrix geometric series behaves like a scalar?
6. **Objection.** “The wrong branch at a single point might be irrelevant. Perhaps the endpoint is nevertheless periodic.” Prove a statement excluding this outcome, and identify exactly what fails after (6.64).

### 4. Can either direction be repaired cheaply?

7. **Board.** Reconstruct W01’s defect and W02’s correction. Show why no rational address in any completion gives either cycle point. Where would a proof based on a closed rational axis fail?
8. **Objection.** “Keep only purely periodic addresses and a common contracting linear part.” Work W03 both formally and arithmetically. Explain the two possible partial blocks.
9. **Board.** Derive the full predecessor equality and determinant condition. Why does equality imply periodicity and pure repetition even with a prefix? Could checking just one prime or measuring the largest stretch suffice?
10. **Objection.** “You’ve assumed the tail exists.” Starting with only the global endpoint limit, state precisely which compatible maps the extraction needs. What if the places vary along the approximants?

### 5. What is measured, and which way do the words run?

11. **Board.** For W03 derive the four seed sets at width two. Does the set of seeds that close the word have positive measure? What exactly has probability one?
12. **Objection.** “The inverse parity map uses the same address, or one must reverse an infinite string.” Use $10$ and a one-letter prefix, then prove the general formula including the all-zero case. Which step uses admissibility?

### 6. Does the benchmark test what was claimed?

13. **Board.** Run $1+X^2$ to 1. Explain the general rank drop, why it avoids zero and how to derive both classifications. Where is the rank undefined as an order-of-vanishing expression?
14. **Objection.** “The printed polynomial theorem already includes every polynomial. Is this claiming a new proof by numens?” Identify the quantifier defect, the finite-orbit issue and the exact Lean result.

### 7. How far can the public account go?

15. **Board.** Give Weitzer’s effective transition and block condition. Separate the condition on digits from a statement about hitting 0. Name both proposed classes and their limitations.
16. **Objection.** “Has Siegel accepted this reading? Who discovered these examples? Does kernel verification settle novelty?” Name the most precise supportable attributions and the decisions still open.

## Model answers and calculations

**1. Quantifiers.** Use the p. 2 claim sheet. The place in (i) may depend on $n$. The place in (ii) precedes both branch tests. A supplied $L$ in the conclusion must contract some positive canonical word and give the full value at the same $L$. Packaging that witness or eliminating the existential gives the two implications. “Specified” is universal over supplied places conditional on those facts. The concrete witness happens to use a single $A$ for every nonempty word. This stronger property belongs to the example.

**2. Input and versions.** Each approximation is finite by definition. The address $-2=01^\infty$ never terminates and lies in $(\mathbb Z_2\setminus\mathbb N_0)\cap\mathbb Q$. The displayed v5 statement includes naturals and its proof removes them. V1–3 have the narrower rational wording and an irrational clause, v4 broadens the former and drops the latter. V1–4 also require every branch to preserve all integral inputs as printed, inconsistent with exact exclusion. V5 corrects the branch domain. **Unresolved** whether an additional joint comparison or place rule was intended. A simultaneous premise would need separate evidence. A common contracting place is already present.

**3. Coordinates.** Trace $U=2a$ and norm $C=a^2-2b^2$ of an integer are integral. The rational $V=4b$ has square $2U^2-8C$ so is integral. Squares modulo eight give even $U$ and $4\mid V$. Conversely $t$ is integral. Multiplication by $t$ gives $(2b,a)$, so $P$ detects parity and occurs once in itself. Since $P^2=(2)$, $|t|_P=2^{-1/2}$ in the extending normalization. The two finite valuation parities are distinct, so there is no cancellation. At 3 divide out a common power and reduce $a^2-2b^2$ modulo 3. Only the zero pair vanishes, giving the max norm. The matrix determinants are $-9,-11$ for $R,I-R$. The second output coordinate is $(3a+6b+33j)/2$, integral exactly for the selected parity. The $P$ coordinate bound gives $\sqrt2$ attained at 1. All entries are in $3\mathbb Z_3$.

**4. Scalars and descent.** Any factorization forces constant ratios by multiplicativity. Evaluate at $1$ to normalize, then divide the operator by its value there. In the diagonal example the two eigenvectors have different ratios under every representative at $P$. Positive powers preserve the discrepancy. A passive basis change transports the metric and the action. Independent input and output bases or changing the norm asks a different question. In the single-factor extension problem an invertible action on $E\otimes_F K$ must preserve the kernel of projection to $K_L$, $E$ the completed base. Then it induces an onto endomorphism, invertible by finite dimension. At a split place over 7 approximate $t$ by rationals. Conjugation takes $t-a_n\to0$ to a sequence tending to $-2t$. Density gives uniqueness of continuous extensions if they exist.

**5. Widths.** The canonical words are empty, empty, $01$. The width-one padded word is $0$. Evaluations are $0,0,(99,99/2)$. Check $B_1w=w$, $B_0w=x$ by substitution. Evaluation of $01^{N-1}$ at $w$ minus evaluation at zero is $R^Nw$. Its $A$ norm is at most $3^{-N}|w|_A$. This direct estimate works for all $N\ge1$ and uses no division by $I-R$. The empty multiplier is $I$, while the one-zero multiplier is $R$. Centering justifies padding the evaluation.

**6. Nonreturn.** The input $w$ has second coordinate $-3/2$ and is exterior at $P$, so exactness on $O$ gives no backward inference from $B_0w=x$. Also $R^{-1}(1)=(-1/3,1/6)$ is exterior. At the actual start $x$ the label is one and $H(x)=(-108,-51)$. For either label the region $a\le-9,b\le-18$ implies $a'\le-108$, $b'\le-51$. This persists and excludes every positive return. The low digit at a numen endpoint describes how the endpoint was reached. A mismatch with its outgoing label by itself would prove nothing about another possible cycle.

**7. Missing visibility.** W01 sends the correctly labeled $(1,1)$ to $(0,3/2)$. Correct the second coordinate to $3b$. The zero branch negates $b$, hence the two-cycle. Both $P$ norms are 2 and at $A$ they are 1 and $1/3$. Every positive canonical word contains a one and thus contracts. Every rational binary integer has an eventually periodic address by bounded numerator updates with odd denominator. Along complete blocks, undo the rational scalar prefix on the axis. The limit must be fixed by a rational affine map of slope $3^s/2^k\ne1$. Restoring the prefix still gives a rational number, excluding $\pm t$. At a split prime $\mathbb Q$ can be dense, so rationality of finite evaluations alone would fail. A condition contracting all nonempty words removes this control. C06 survives it.

**8. Pure control.** With W03’s offset, $(-1,-1)$ goes formally by zero to $(-6,-9/2)$ then by one back. $H$ instead selects one, giving $(20,17)$ in the invariant positive quadrant. The two remainders use seeds $0$ and $B_1(0)=c$. For either seed $s$, the error after $d$ blocks is $R^{2d}(s-(-1,-1))$. Both errors go to zero at $A$. Discarding the terminal zero of $10$ changes its repeated code from $-1/3$ to $-1$.

**9. Lattices.** Subtract $B_j(j)$ and obtain $R_jJ\subseteq D$, $B_j^{-1}D=j+R_j^{-1}D$. In a lattice basis the image matrix is $R_j\operatorname{diag}(2,1)$, giving index exponent $v_2(\det R_j)+1$. Without inclusion that exponent alone cannot give equality. It is one in the witness and zero for both corrected forward branches. The full preimage test pulls every predecessor into the right piece. The deterministic prefix continues the same block cycle. Forward invariance from the global endpoint makes the cycle integral. Unique labels recover periodicity of the address itself. With several selector primes combine enough local congruences to determine one label. A single split factor may even fail descent. The minimum stretch is reciprocal inverse norm. A large upper norm gives no comparable lower estimate. **Unresolved** which weaker conditions on reachable histories suffice in general.

**10. Extraction.** For $|v|=k>0$ and prefix length $m$, use widths $m+dk$. Invert $B_u$ continuously in that completion on embedded values. The limit is the image of the global $w=B_u^{-1}x$. Continuity of the block and uniqueness of limits give $B_vw=w$ by injectivity. Contraction is unnecessary for this deduction. It was already assumed that a full global-endpoint limit existed. Independently varying completions do not supply this argument. **Unresolved** what additional compatibility is intended.

**11. Seed counts.** On $\mathbb Z_2^2$, $B_{10}(a,b)=(9a+18b+26,(9a+43)/2+18b)$. Every selected output has even first coordinate. No itinerary zero then one occurs. Integral outputs arise on precisely the odd coset. There the selected two steps give $R^2y+Rc$, and $129\ne26$ separates first coordinates. The itinerary set is empty. The three sets of integral endpoints, integral wrong itineraries and integral wrong endpoints coincide as seed sets here. Each has mass $1/2$. Conditional on an integral endpoint for this fixed word, a wrong endpoint has probability one. $\det(I-R^2)=55$ leaves one closing seed, of mass zero. The same comparison at another seed, length or law would be a different question.

**12. Transport.** For $10$ solve $r=3r/4+1/2$ to get $2$. The parity sequence starts $0,1$. Prefixing the numen with $0$ applies the actual even branch to $2$ and gives $1$, whose parity starts $1,0$. For general $v$ the reversed block in the inverse recursion acts by $B_{j_{k-1}}^{-1}\circ\cdots\circ B_{j_0}^{-1}=B_v^{-1}$. This fixes the same rational number as $B_v$. If $s=0$ contraction at 3 is unavailable, but zero stays zero. A prefix rotates parity only when its actual application from the cycle agrees with the chosen branches. No infinite reversal or transfer of arbitrary local points is involved.

**13. Descent.** The run is $1+X^2\to1+X+X^2\to X^2\to X\to1$. The first two transitions preserve degree and lower the order of $f+1$ from two to one to zero. The last two decrease degree. On odd $f\ne1$, $g=(f+1)/X$ is nonzero of smaller degree, and $H(f)+1=(X+1)g$ loses one $X$. Division of even nonzero $f$ by $X$ preserves nonvanishing. Rank is only needed off $0,1$, avoiding the degree of zero and the order of $1+1=0$. Take a sufficiently large multiple of a period and transport membership along the hit to obtain the two classifications.

**14. Prior work.** Snapp and Tracy already give the shortened formula and a coefficient argument. Zero is fixed. Finite bounded degree forces some repetition, possibly only on a later tail. On a repeating nonzero tail avoiding 1 every step would have to be odd, contradicting the order drop. The project proved direct lexicographic descent and classifications in Lean. These provide a benchmark. They do not yet validate a repaired correspondence or deduce the dynamics independently from a numen.

**15. Question 14.** Weitzer allows $p\ge2$. With $j=[x]_p$, use $(F_j(x)-[F_j(x)]_p)/p$. The first $k$ orbit residues agree exactly for inputs congruent modulo $p^k$. An eventually zero itinerary reaches the state with all-zero digits, which need not be the number zero. The candidate conjugacy is meant to fix zero and to realize the rational inputs as the exact terminating basin, preserving ordinary integers. The proposed obstruction concerns finitely many nonconstant effective polynomials over $\mathbb Q$. No finite formula is asserted for the first proposal. **Unresolved** whether either argument succeeds, how far the coefficient restriction can be relaxed and what prior work exists.

**16. Attribution.** The direction originates in Siegel’s framework and earlier scalar arguments. The 001 witness and criterion predate its implementation prompt. The record suggests the 002 agent supplied the quadratic converse example. The later integration checks it. W03 comes from the reconciliation agent, W05 from a researcher question and assistant calculation. The polynomial example and strategy arose in a human–AI reading session and have prior literature. Individual authorship of some notes, including the transport comparison, is uncertain. The kernel tests propositions. Source fidelity, historical priority, the author’s position and circulation are separate human questions. **Unresolved** authorial interpretation and acceptance. Never imply agreement, priority, joint authorship or a classical Collatz consequence.

## Constructive questions for dialogue

- In Theorem 6.1, should equality in (6.21) at a single witnessing completion suffice? Is there a prescribed choice for a periodic tail and its prefix?
- In (i), how should the multiplier retain the width of a string ending in zeros? Is a positive-width all-zero block intended to be covered?
- In (ii), is exclusion of exterior predecessors an additional hypothesis, or should it follow from the displayed upper norm? Which aspects of Part I’s scalar argument should carry over?
- For Proposition 3.1, is there a restricted class of base-linear actions or a different convention for transporting norms that would express the intended application?
- Should a repaired theorem classify integral values only, or also recover the itinerary of each representing address?

## Mastery checklist

Use a blank board and the draft’s page titles. Leave each item open until the researcher and seminar assistant decide it has been demonstrated independently.

- [ ] State the field, ideal, domains, branch inverses or determinant checks and both place quantifiers without consulting Lean.
- [ ] Normalize at 1, distinguish the two matrices and explain the split-place objection.
- [ ] Reconstruct both local norms, all boundary widths, the exact error and the nonreturn invariant.
- [ ] Correct W01 explicitly, prove W02 even at split places and compute both phases of W03.
- [ ] Distinguish seed frequencies, wrong itineraries, wrong endpoints and the isolated closing seed.
- [ ] Prove the remainder, extraction and lattice tests with their distinct hypotheses. Explain when label rigidity follows.
- [ ] Reverse a finite block, rotate an admissible prefix and handle the zero block without assuming contraction.
- [ ] Give the polynomial rank proof and both classifications, with prior attribution.
- [ ] State Weitzer’s question and the scope of the proposals without presenting a solution.
- [ ] Identify exactly which claims have kernel checks, which have paper proofs, and which questions about source meaning or priority remain unresolved.
