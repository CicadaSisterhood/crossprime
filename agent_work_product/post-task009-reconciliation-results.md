# Crossprime post-Task 009 research reconciliation

**17 December 2026 · Advisory review**

## 1. Recommendation

**Commission a bounded investigation of admissibility and symbolic rigidity, combining the essential parts of Tasks 005, 010 and 011, with an early application to Task 012.**

The central question should be:

> When does an integral endpoint of a formally eventually periodic branch history force that history to be a genuine periodic orbit of the assembled arithmetic map?

This is now a substantially better-defined problem than reconstructing the Correspondence Principle in general. It admits elementary positive results, strong counterexamples, a scalar specialization, and an independently solved function-field application.

The strongest reason to choose this over developing general itinerary infrastructure first is that **the relevant obstruction can be expressed using finite histories and determinism alone**. Neither a general partition library nor an intermediate topological space is necessary to establish the core implication. The positive result should determine which abstractions merit implementation.

There is also a reason to prefer this commission over beginning with arithmetic measures. Task 009's coding map at 3 is injective, as shown below. Consequently, its exact analytic endpoint already contains the entire symbolic history. The outstanding problem is recognizing arithmetic admissibility from that information. An investigation of information loss must specify which observations discard it.

Four findings materially affect the proposed research program.

1. **The Task 009 converse refutation is complete under its stated readings.** I independently rebuilt and audited it.
2. **Task 004's proposed forward counterexample is defective, but the seminar's correction works.** The forward implication and converse therefore have distinct failures under the canonical positive-code reading.
3. **Pure periodicity, a common linear part, and common contraction can coexist with a false positive.** A small modification of Task 009 supplies a paper counterexample satisfying all three restrictions simultaneously.
4. **The proposed state–measure investigation admits an immediate separation theorem and an immediate obstruction.** Exact endpoints distinguish analytic histories in Task 009, whereas bounded-depth integrality observations cannot uniformly recognize genuine histories.

The third and fourth findings are deductions from this review. They have not been formalized in Lean.

---

## 2. Evidence and verification ledger

### 2.1 Repository and source record

The review began at revision `4a9c85da8ec14d69dc7207da8c78b4b1eaca9363`. During the review, HEAD advanced to `ae19e19cc950e8c85b2b5d15003a4522da5c90a4`, incorporating the three seminar notes and reconciliation prompt that were already present in the working tree. No Lean source changed between these revisions.

I read `AGENTS.md`, the commission, the relevant implementation and audit files, and the following research records.

| Material | Location |
|---|---|
| Project overview | [README.md](README.md) |
| Provisional planning | [Roadmap](docs/research/roadmap.md), [task queue](docs/research/task-queue.md) |
| Seminar findings | [Hydra formalism review](docs/research/hydra-formalism-review.md) |
| Earlier formalizations | [Task 001](agent_work_product/Task001-results.md), [Task 002](agent_work_product/Task002.md), [Task 003](agent_work_product/Task003-results.md) |
| Previous reconciliation | [Task 004](agent_work_product/Task004-results.md) |
| Completed commission | [006a–009 specification](agent_work_product/Task006a-009.prompt.md), [results](agent_work_product/Task006a-009-results.md) |
| Current proposals | [Correspondence](docs/research/correspondence-after-task009.md), [intrinsic states](docs/research/intrinsic-state-spaces.md), [duality](docs/research/state-measure-duality.md), [periodic-word measures](docs/research/periodic-word-measures.md) |
| Benchmarks | [Solved integer Hydra proposals](docs/research/solved-integer-hydra-benchmarks.md), [function-field bibliography](references/function-field-collatz.md) |
| Lattice investigation | [JerShuLattice report](investigations/JerShuLattice/README.md), [source manifest](investigations/JerShuLattice/SHA256SUMS) |

The primary source examined directly was Maxwell C. Siegel, *The Hydra Map and Numen Formalisms for Collatz-Type Problems*, [arXiv:2601.17030v5](https://arxiv.org/pdf/2601.17030v5), dated 29 November 2026 in the local PDF, `resources/2601.17030v5.pdf`.

Its SHA-256 is:

```text
b041192f050966ceafb03a5f9a846d90357fbc8d05416f46e3e6d5caa76a28e5
```

All seven files in the lattice investigation's checksum manifest passed verification. I examined the relevant portions of v5 §§3, 5–7 directly. I did not independently reread all works in the function-field bibliography or all supporting literature from the lattice investigation. Their reported historical and bibliographic conclusions retain that qualification.

The filename `docs/research/siegel-v5-errata.md` referenced by the roadmap, queue and `AGENTS.md` is absent. The operative document is `docs/research/hydra-formalism-review.md`. The latter is present in repository history under that name. I found no basis for treating the missing filename as an additional unavailable mathematical source.

### 2.2 Verification performed

I ran the existing verification script:

```bash
bash checks/task009.sh
```

It completed successfully, rebuilding the required dependency chain in a temporary directory with warnings treated as errors.

| Item | Result |
|---|---|
| Lean | 4.29.0 |
| External Mathlib | `8a178386ffc0f5fef0b77738bb5449d50efeea95` |
| Task 009 build | Passed |
| Theorem axiom reports | 68 |
| Using `propext`, `Classical.choice`, `Quot.sound` | 66 |
| Using only `propext`, `Quot.sound` | 2 |
| Unexpected axiom dependencies | None found |

I inspected [checks/Task009.lean](checks/Task009.lean), including its definition prints, boundary examples and positive-period checks.

The successful standalone Task 001–003 checks are **reported results** in the existing commission report. I did not rerun all three historical scripts separately. The Task 009 build did rebuild the historical dependencies it imports.

I also performed exact rational calculations for the additional example in §4.3. No repository file, queue entry or Git state was changed by this review.

### 2.3 Epistemic status

| Finding | Status |
|---|---|
| Failure of the two formal quadratic binary converses | Kernel-verified and independently rebuilt |
| Task 009's field, ring, place bounds, full limit and nonreturn | Kernel-verified and independently rebuilt |
| Applicability of these formal statements to the intended universal v5 assertion | Human specialization and interpretation argument |
| Failure of Task 004's original zero-label example | Direct arithmetic disproof |
| Corrected zero-label forward counterexample | Checked paper deduction |
| Seminar E06 alternative | Checked paper deduction |
| Pure-period common-linear-part counterexample below | New deduction in this review, with exact arithmetic checks |
| Finite-history repair and scalar localization | Paper proofs |
| Determinant criterion and its failure as a necessary condition for correspondence | Paper proofs and explicit examples |
| Task 009 analytic injectivity and finite-depth obstruction | Paper proofs |
| State reconstruction from a designated observable algebra | Open research question |
| Arithmetic exclusion over unrestricted word widths by transform estimates | Open research question |

No claim of priority or novelty is intended.

---

## 3. What Task 009 actually closed

### 3.1 Correspondence with v5

The following is the source crosswalk I would retain in an updated ledger.

| Source obligation | Repository realization | Assessment |
|---|---|---|
| §3, Definition 3.4, (3.10), p. 6 | `ratios`, `op`, `op_bound`, `unit_ratios` in [Norms.lean](Crossprime/Converse/Norms.lean) | Faithful mathematically meaningful reading, with explicit exclusion of zero and boundedness |
| Definitions 5.1–5.3, pp. 9–10 | `System`, `System.B`, `Valid.assembled` in [Hydra.lean](Crossprime/Converse/Hydra.lean) | Invertible rational-linear parts, affine branches on the field, assembled map on the integer ring |
| Definition 5.4, p. 10 | `Valid.integral`, `Valid.proper`, `Valid.centered` | Correct domain for exact integrality, including exclusion of erroneous labels |
| Definitions 6.1–6.3, pp. 11–12 | `run`, `order`, `digits`, `quotient_binary`, `parity` | Outermost and least significant digit first, zero label respected |
| Definition 6.4 and Proposition 6.3, pp. 12–13 | `padding`, `padded`, `padding_changes` | Correct distinction between evaluation and multiplier |
| Definition 6.5 and (6.21), pp. 13–15 | `residue`, `spelling`, `System.X`, `Value`, `full_limit` | Actual binary residues and full truncation convergence |
| Theorem 6.1(i), p. 19 | `HypI`, `condition_i`, `every_word` | Correct positive integer quantifier, with a stronger concrete witness |
| Theorem 6.1(ii), p. 19 | `HypII`, `order_P`, `condition_ii` | One finite place before quantification over branches |
| Rational argument and global endpoint | `RationalInput`, `code`, `start_value` | Input and output distinguished correctly |
| Positive return | `nonperiodic`, `Function.mem_periodicPts` | Excludes every strictly positive return |
| Integrated refutation | [Conclusion.lean](Crossprime/Converse/Conclusion.lean) | Complete for the two explicitly formulated readings |

Several details matter for future work.

#### Norm domains and places

Definition 3.4 prints a ratio supremum that includes zero in its indexing condition. The formalization makes the necessary nonzero restriction explicit and includes actual finite upper bounds.

For the concrete places, rational scaling establishes the equivalence of unit-ball and unrestricted nonzero ratio sets. This avoids using an undefined or unbounded supremum to certify contraction.

The formal hypothesis is genuinely

\[
\forall n>0,\ \exists L,\quad \|M(\operatorname{digits}(n))\|_L<1,
\]

with the boundedness requirement included. It is not a common-place hypothesis. The witness separately satisfies the stronger common-place statement for **every nonempty word**.

Hypothesis (ii) chooses a single height-one prime and associated absolute value satisfying the ideal multiplicity requirement before considering the two branches. The distinction between prime exponent and the normalization of an extending absolute value is preserved.

The alphabet size \(p\) in v5 is the ideal quotient cardinality. It need not itself be prime in general. The binary specialization avoids the composite-base topological issues. It does not settle them.

#### Coding and zero

The finite spelling of zero is empty. A nonempty zero block is different data. For a centered system the zero-seeded evaluations agree, while their linear parts can differ.

The proved `padding_changes` is an especially useful diagnostic for (6.55)–(6.62). Proposition 6.3 supports descending the centered evaluation to integer codes. It does not establish that the multiplier descends.

The example uses the precise width-\(N\) spelling of \(-2\), including the special widths zero and one. It does not rely on identifying the canonical digit list of zero with a singleton zero list.

#### Rational arguments and completions

`RationalInput` uses membership of the binary integer's image in the rational subfield of the binary local field. The witness \(-2\) also avoids all natural casts. Consequently, the difference between the statement's rational domain and the proof sketch's exclusion of nonnegative integers does not rescue the converse.

The two formal readings differ in the position of a witnessing completion in the implication. `readings` proves their equivalence because the conclusion is independent of that completion.

This does **not** establish equivalence to a requirement that values agree across completions, or that every place of convergence produce the same global value.

### 3.2 The substantive failure

In the established notation,

\[
R(a,b)=(6b,3a/2+3b),\qquad
B_j(y)=Ry+(0,33j/2).
\]

Let

\[
w=(-9,-3/2),\qquad x=(-9,-18).
\]

Then

\[
B_1(w)=w,\qquad B_0(w)=x.
\]

The full sequence of truncations satisfies

\[
X_N=x-R^Nw,\qquad N\ge1,
\]

and converges at \(A\mid3\), since \(\|R\|_A\le1/3\).

Nevertheless \(w\notin O\), and \(x\) has no positive return under the assembled dynamics. The latter is proved by transporting the actual orbit to [Exploration/Orbit.lean](Crossprime/Exploration/Orbit.lean), rather than inferred from its first label.

The logical defect after (6.63)–(6.64), p. 20, is now isolated:

\[
O\cap B_j^{-1}(O)=b_j+\Lambda
\]

does not imply

\[
B_j^{-1}(O)\subseteq O.
\]

An upper operator norm greater than one supplies no such implication either.

### 3.3 What remains a human judgment

The foundational source uses an unindexed numen in Theorem 6.1 and employs integer-indexed multipliers without sufficiently distinguishing widths. Its proof also changes the argument domain.

The Lean work makes reasonable interpretations explicit. A universal theorem with these interpretations would imply the quadratic binary specialization. That final source-level specialization is a human mathematical argument.

I recommend marking Milestone I **complete for the specified and existential witnessing-place readings**, with a separate source-interpretation annotation. There is no remaining implementation requirement for those readings.

---

## 4. Counterexample audit

### 4.1 Task 004's zero-label example fails as originally written

Task 004 proposed

\[
B_0(a,b)=(a/2,-b),\qquad
B_1(a,b)=(3(a-1)/2,3b/2).
\]

At the correctly labeled integral input \((1,1)\),

\[
B_1(1,1)=(0,3/2)\notin O.
\]

This violates Definition 5.3 itself. The branch fails even before testing exact integrality under Definition 5.4.

The determinant diagnosis in the correspondence note is also correct. With selector index two, an integral image of the selector lattice would require

\[
v_2(\det r_1)+1\ge0.
\]

Here \(v_2(9/4)+1=-1\), which is impossible.

Task 004's acceptance of this example should be explicitly corrected, preserving the original report as a historical record.

### 4.2 The seminar's corrected zero-label pair works

Use instead

\[
B_0(a,b)=(a/2,-b),\qquad
B_1(a,b)=(3(a-1)/2,3b).
\]

#### Arithmetic and source hypotheses

| Test | Calculation |
|---|---|
| Invertibility | Determinants \(-1/2\) and \(9/2\) |
| Branch 0 integrality | Exactly \(a\) even |
| Branch 1 integrality | Exactly \(a\) odd |
| Centeredness | \(B_0(0)=0\) |
| Properness | \(I-r_0=\operatorname{diag}(1/2,2)\) is invertible |
| At \(P\mid2\) | Both operator norms equal 2 in the established weighted norm |
| At \(A\mid3\) | Norms 1 and \(1/3\), respectively |
| Positive canonical words | Every spelling contains a one, hence contracts at \(A\) |

Both residue classes are unrestricted in the second coordinate. The corrected pair therefore passes the complete integral-input test.

The actual cycle is

\[
(0,1)\longmapsto(0,-1)\longmapsto(0,1).
\]

It uses label zero throughout.

#### Exclusion at every place for every rational code

Every zero-seeded evaluation lies on the rational axis. At 3, that axis is closed in the quadratic completion.

The stronger all-place exclusion requires an additional argument, because at split places the rational axis can be dense.

Take any rational binary integer with a finite prefix \(u\) and repeating block \(v\) of width \(k>0\), containing \(s\) ones. On the rational axis,

\[
B_v(y)=my+c,\qquad
m=\frac{3^s}{2^k}\ne1,\quad c\in\mathbb Q.
\]

If the full truncations converge at any place, the complete-block subsequence converges. Applying the inverse rational-affine prefix gives convergence of \(B_v^d(0)\). The limit must satisfy the continuous scalar fixed-point equation, so it is

\[
\frac{c}{1-m}\in\mathbb Q.
\]

Reapplying the prefix gives a rational limit. Neither \(\sqrt2\) nor \(-\sqrt2\) equals a rational element under an injective field embedding.

The argument covers eventual-zero streams as well.

**Conclusion.** The forward implication fails under the canonical positive-integer reading of (i), even with the same contracting place for every positive canonical code. This witness does not satisfy contraction of every nonempty word. In particular, its zero block is neutral in the second coordinate.

This is an independent failure of visibility from the chosen seed. Strengthening backward admissibility alone cannot repair it.

### 4.3 A stronger pure-period counterexample with Task 009's linear part

The seminar asks whether pure periodicity and a common linear part might jointly prevent a false positive. They do not.

Retain exactly the Task 009 linear part and change the translation:

\[
R(a,b)=(6b,3a/2+3b),\qquad
B_0(y)=Ry,\qquad
B_1(y)=Ry+(26,43/2).
\]

Let \(x=(-1,-1)\). Direct calculation gives

\[
B_0(x)=(-6,-9/2),\qquad
B_1(B_0(x))=x.
\]

The word is \(v=(1,0)\) in the repository's composition convention. Its pure repetition represents

\[
\frac{1}{1-2^2}=-\frac13.
\]

The arithmetic checks are immediate but important:

- \(B_0(a,b)\) is integral exactly when \(a\) is even.
- \(B_1(a,b)\) is integral exactly when \(a\) is odd, since its second coordinate is \((3a+6b+43)/2\).
- Centeredness, properness, invertibility and both local norm calculations follow from the unchanged linear part.
- Both branches contract at 3, and every nonempty word contracts there.
- The fixed point equation for \(B_1B_0\) gives full zero-seeded convergence, including odd truncation widths, by the two-remainder argument.

The actual assembled orbit begins

\[
(-1,-1)\longmapsto(20,17)
\longmapsto(102,81)
\longmapsto(486,396).
\]

After the first step both coordinates are strictly positive. Both branches preserve that open positive cone. Hence no positive iterate returns to the negative starting point.

This example satisfies all of the following simultaneously:

- Pure periodicity of the rational code.
- A common invertible linear part.
- One common contracting place for every nonempty word.
- Exact integral selection.
- Properness and centeredness.
- One common expanding upper operator norm at the selecting place.
- An integral numen value without any positive return.

The construction is particularly economical because it changes only the translation in Task 009. It should become the preferred pure-period regression example if independently accepted.

The exact rational calculations above were checked computationally. The general nonreturn and local arguments are paper deductions.

### 4.4 The separate E06 example also survives

The seminar example in [E06](docs/research/hydra-formalism-review.md) uses

\[
B_0(a,b)=(3b,3a/2),\qquad
B_1(a,b)=((3a-7)/2,6b-8).
\]

It passes the arithmetic tests.

- Its linear determinants are \(-9/2\) and \(9\).
- \(\det(I-r_0)=-7/2\).
- The half-integral coordinate forces exactly the required parity in each branch.
- Both norms at 3 are \(1/3\).
- At 2 the first is multiplication by \(3\sqrt2/2\), of norm \(\sqrt2\), and the second has norm 2.

The formal word \(10\) fixes \((1,1)\), via the nonintegral intermediate point \((3,3/2)\). Its all-width zero-seeded limit at 3 is therefore \(1+\sqrt2\).

The actual orbit starts with \((-2,-2)\). Thereafter both coordinates remain negative, and the maximum coordinate magnitude strictly increases under each branch. This excludes every return.

E06 consequently remains a valid **independent** paper counterexample. Its unequal linear parts make it a useful second control. The common-linear-part example above is stronger against the specific proposed repair.

### 4.5 Separation of the failures

| Proposed restriction | Forward zero-label example | Task 009 | E06 | §4.3 |
|---|---:|---:|---:|---:|
| Exact integral selection | Yes | Yes | Yes | Yes |
| Common contraction for positive canonical codes | Yes | Yes | Yes | Yes |
| Contraction for every nonempty word | No | Yes | Yes | Yes |
| Common linear part | No | Yes | No | Yes |
| Pure-period false positive | — | Not the exhibited code | Yes | Yes |
| Eventual-period false positive | — | Yes | Yes | Yes |
| Genuine cycle invisible to all rational codes | Yes | — | — | — |

The proposed repair must therefore have at least two logically independent components: visibility of actual cycles, and admissibility of formal histories.

---

## 5. The shortest route to a repaired correspondence

### 5.1 Start with finite histories

Write

\[
B_u=B_{u_0}\circ\cdots\circ B_{u_{h-1}},
\]

and suppose

\[
B_v(w)=w,\quad |v|=k>0,\qquad B_u(w)=x\in O.
\]

There is a finite directed graph of formal edges obtained by traversing the block and then the prefix in dynamical order. Its block is a directed cycle through \(w\), and the prefix is a path from \(w\) to \(x\).

Here is the essential observation.

**Finite determinism lemma.** Suppose all occurrences of a source state in this finite graph have the same successor, and every edge whose source is in \(O\) agrees with the assembled map \(H\). Then \(H^k(x)=x\).

**Proof.** Starting at \(w\), the prefix must follow the same successors as the repeated cycle. Thus every prefix state, including \(x\), lies on the cycle. Starting at \(x\), the cycle follows \(H\) because \(H\) preserves \(O\). After \(k\) steps it returns to \(x\). ∎

For symbolic rigidity, strengthen the consistency requirement to include equality of the outgoing labels at repeated source states. This forces the prefix labels to continue the periodic itinerary. Consequently, the original digit stream is purely periodic, with period dividing \(k\).

The distinction between successor consistency and label consistency matters when different formal branches agree at a state.

This is a smaller sufficient condition than constructing a deterministic extension on a large auxiliary set. It directly identifies what must be recovered from arithmetic.

**Research consequence.** There is no immediate need to decide what the intrinsic state space is. First determine which local arithmetic certificates imply finite determinism for the histories in question.

### 5.2 The inverse-image argument is sound

The proposal in the correspondence note assumes a set \(D\supseteq O\), a partition \(D_j\) extending the arithmetic labels, and

\[
B_j^{-1}(D)=D_j
\]

as subsets of the whole ambient field.

Under these conditions, pulling back from \(x\) through the prefix and one traversal of the block certifies every formal predecessor and its label. The assembled dynamics on \(D\) is deterministic. The preceding lemma then establishes periodicity and, with label consistency, symbolic rigidity.

There are several useful reductions.

1. **No multiplication or additive structure on \(D\) is used.**
2. **No topology on \(D\) is used.**
3. **The global equality is stronger than needed.** Backward inclusion into a uniquely labeled subset suffices for edges occurring in the relevant histories.
4. **The reverse inclusion is automatic** if the selected branches are already known to preserve \(D\).
5. **A total extension on all of \(D\) is dispensable** if the finite graph itself has the required consistency.
6. In this combinatorial argument, invertibility, affine structure, contraction and properness are unnecessary. They enter when constructing or identifying the histories.

This separation is worth preserving in Lean.

### 5.3 A determinant test on full rational-prime components

The proposal using rational-prime components is correct with its inclusion hypothesis.

For each \(q\mid[O:\Lambda]\), put

\[
V_q=K\otimes_{\mathbb Q}\mathbb Q_q,\qquad
L_q=O\otimes\mathbb Z_q,\qquad
J_q=\Lambda\otimes\mathbb Z_q.
\]

Correct-coset preservation gives

\[
r_j\Lambda\subseteq O,
\]

by subtracting branch values on the same coset. Extension of scalars gives \(r_jJ_q\subseteq L_q\).

Since \(B_j(b_j)\in O\),

\[
B_j^{-1}(L_q)=b_j+r_j^{-1}L_q.
\]

Thus the desired exact local pullback is equivalent to

\[
r_jJ_q=L_q.
\]

For invertible \(r_j\), the lattice index formula is

\[
\log_q[L_q:r_jJ_q]
=
v_q(\det r_j)+v_q([O:\Lambda]).
\]

It follows from choosing lattice bases and taking determinants. Given inclusion, vanishing of the right-hand side is equivalent to equality.

The resulting global set is

\[
D=\{y\in K:y_q\in L_q\text{ for every }q\mid[O:\Lambda]\}.
\]

The local congruences jointly recover the global label by the primary decomposition of \(O/\Lambda\).

For Task 009, \(\det R=-9\), giving

\[
v_2(-9)+1=1.
\]

The index defect is exactly two. The same failure occurs in §4.3.

For the corrected zero-label example, both determinant valuations at 2 are \(-1\), so both pass. Its failure is entirely on the forward visibility side.

#### What the criterion does and does not characterize

It is necessary and sufficient for the stated exact local lattice equality, given the underlying inclusion.

It is **not necessary for arithmetic correspondence**.

For example, retain \(K=\mathbb Q(\sqrt2)\), use the parity selector and take

\[
B_0(a,b)=(3a/2,6b),\qquad
B_1(a,b)=(3(a-1)/2,6b).
\]

The determinants are both 9, and the determinant test fails at 2. Nevertheless:

- Every zero-seeded evaluation lies on the rational axis.
- Every periodic arithmetic point has \(b=0\), since \(6^n b=b\) forces \(b=0\).
- On the axis, the branches are scalar with exact parity.
- Both branches contract at 3.
- Scalar localization supplies the converse on that axis, and contraction supplies forward visibility.

This system has the sought correspondence for the specified 3-adic evaluation despite its ambient lattice defect.

The example identifies a potentially more informative research direction: **restrict the admissibility test to the arithmetic and analytic states actually accessible to the problem.**

It also shows why the ambient determinant condition should be developed as a convenient certificate, without advertising it as the necessary repair.

### 5.4 Single prime ideals versus rational-prime components

The full \(V_q\) construction always permits extension of rational-linear operators. A single completion \(K_P\) may not.

If \(q\) splits and a rational-linear operator exchanges two local factors, then the projection to one factor does not determine its output there. The obstruction is precisely the projection-kernel issue studied in [Distortion.lean](Crossprime/Exploration/Distortion.lean), `descent_iff`.

This distinction should remain explicit:

| Object | What it supplies |
|---|---|
| A single \(K_P\) | A local field and valuation, provided the operator descends |
| Full \(V_q\) | Continuous action of every rational-linear operator |
| Marked pair \(J_q\subseteq L_q\) | Exact integral and label pullback tests |
| A scalar localization at \(P\mid\Lambda\) | A smaller sufficient domain when branches preserve the individual factors |

Grouping all factors is a reliable way to handle mixing. It can impose unnecessary conditions at primes above \(q\) that do not divide \(\Lambda\).

For example, suppose \(q\) splits into distinct principal primes \(P=(\pi)\) and \(P'=(\pi')\) of equal norm, let \(\Lambda=P\), and take scalar slope \(a=\pi'/\pi\). Its valuation at \(P\) is exactly \(-1\), while it has positive valuation at \(P'\). The scalar selector barrier works at \(P\). On the whole \(q\)-component, the image of \(J_q\) still misses a factor at \(P'\).

Thus the grouped determinant condition and the scalar condition have different strengths, even with perfectly good scalar operators.

### 5.5 Scalar localization gives a genuine theorem

For a scalar branch \(B_j(y)=a_jy+c_j\), subtracting the value at a labeled lift yields

\[
O\cap a_j^{-1}O=\Lambda.
\]

By factorization of fractional ideals,

\[
\max(0,-v_P(a_j))=v_P(\Lambda).
\]

In particular, for every \(P\mid\Lambda\),

\[
v_P(a_j)=-v_P(\Lambda)<0.
\]

Let

\[
D_S=\bigcap_{P\mid\Lambda}\{y\in K:v_P(y)\ge0\}.
\]

If \(B_j(y)\in D_S\), then subtracting \(B_j(b_j)\) shows

\[
v_P(y-b_j)\ge v_P(\Lambda)
\]

at every selecting prime. These congruences recover the unique label. Conversely, the selected coset maps into \(D_S\).

The finite-history argument proves:

> For scalar integral branches, any global formal periodic tail with a finite prefix ending in \(O\) produces a genuine periodic endpoint. Its specified symbolic representation is purely periodic.

This conclusion allows an empty prefix and a zero block.

There is no need to prove that every \(B_j^{-1}(O)\) is contained in \(O\). For example, the odd shortened Collatz formula maps \(1/3\) to 1. The localization deliberately allows denominators away from the selecting primes.

The scalar result also removes several hypotheses from the arithmetic portion of the proof. Once the global formal identities are supplied, properness, centeredness, analytic contraction and a separate upper expansion hypothesis are redundant.

The function-field version should use discrete valuations or the relevant divisibility argument directly. It need not import a number-field local decomposition.

---

## 6. The analytic and forward obligations

### 6.1 Extracting a global tail can be cheaper than expected

The correspondence note proposes taking limits after applying a compatible inverse prefix. That argument is valid.

A convenient formulation uses an injective embedding \(i:K\to E\) into a Hausdorff space and continuous compatible affine equivalences for the prefix and block.

Suppose the full truncations of \(uv^\infty\) converge to \(i(x)\), with \(x\in K\). Along the complete-block subsequence,

\[
i(B_u(B_v^d(s)))\longrightarrow i(x).
\]

Apply the continuous compatible inverse of \(B_u\). Because \(B_u\) is a global bijection,

\[
i(B_v^d(s))\longrightarrow i(B_u^{-1}x).
\]

Set \(w=B_u^{-1}x\in K\). Continuity of \(B_v\) and uniqueness of limits give

\[
B_v(w)=w.
\]

This establishes a global formal tail without a contraction assumption, a matrix inverse for \(I-M_v\), or a prior local-to-global lifting theorem.

Only the required prefix inverse and block action need suitable continuity. In the scalar setting they are available directly. In the general rational-linear setting, the split-place obstruction must be checked.

An even weaker sequential formulation may suffice for a particular subsequence. It would be premature to formalize that generality before a concrete example requires it.

**Important distinction.** Hypothesis (i) does not automatically supply compatible inverses or convergence for a chosen rational stream at a single place. The proof sketch's assertion following (6.62) needs those issues resolved separately.

### 6.2 Forward recovery requires all widths

Let a genuine cycle phase \(x\) satisfy \(B_v(x)=x\), with \(k=|v|>0\), and assume a compatible completion in which

\[
\|M_v\|\le c<1.
\]

For \(N=dk+r\), \(0\le r<k\),

\[
B_{(v^\infty)|N}(s)-x
=
M_v^d(B_{v|r}(s)-x).
\]

Consequently,

\[
\|B_{(v^\infty)|N}(s)-x\|
\le
c^d
\max_{0\le r<k}\|B_{v|r}(s)-x\|.
\]

This supplies full convergence and the rational code

\[
\frac{m(v)}{1-p^k}.
\]

No Haar theory is involved. The norm-power equality used in the source proof is unnecessary and generally false. Submultiplicativity suffices.

Contraction of every nonempty word is a simple sufficient condition. It is stronger than necessary. It suffices for the particular remainder errors to decay, even if the operator has a neutral direction elsewhere.

Under canonical positive-code contraction, any itinerary with a nonzero symbol admits a rotation ending in a nonzero high digit. That rotation corresponds to a positive canonical integer. One may then recover other phases by suitable finite prefixes, provided those prefixes act compatibly and continuously at the chosen place.

The all-zero itinerary remains separate. The corrected pair in §4.2 demonstrates the exact danger.

### 6.3 A useful revision of the target theorem

A repaired correspondence should be presented as a family of implications.

| Component | Sufficient hypothesis |
|---|---|
| Actual positive return implies formal fixed word | Actual chronological itinerary |
| Formal periodic word gives a canonical value | All-width decay of remainder errors |
| Convergent global endpoint gives formal tail | Compatible inverse prefix and continuous block action |
| Integral formal history gives actual return | Finite determinism or a sufficient local pullback certificate |
| Symbolic representation is pure | Label consistency along the recovered cycle |
| Every cycle is visible | Appropriate decay or independent seed visibility for each cycle |

A single overarching theorem can later compose these statements. The individual implications are more useful for research and substantially easier to falsify.

---

## 7. States and measures

### 7.1 Raw histories are too large

The intrinsic-state note correctly identifies a degeneracy. For invertible branches, the unrestricted formal history space

\[
\mathscr T=
\{((j_n),(x_n)):x_n=B_{j_n}(x_{n+1})\}
\]

is determined by \(x_0\) and an arbitrary digit stream. As a set it is

\[
K\times J^{\mathbb N_0}.
\]

With discrete \(K\) and product topologies, the identification is a homeomorphism.

This construction does not solve an arithmetic or analytic selection problem. Its useful structure comes from restrictions.

| Restriction | Information recovered | Limitation |
|---|---|---|
| All coordinates integral | Genuine infinite backward orbits | Can omit transient arithmetic states |
| All coordinates in a suitable local domain | Local compatibility | May include non-global states |
| Canonical analytic realization | Histories chosen by truncation limits | May contain inadmissible arithmetic histories |
| Periodic states | Formal cycles | Periodic labels alone do not suffice |
| Ultimately periodic states | Finite prefix plus cycle | Prefix can create a false positive |
| Finite histories | Transient dynamics and finite admissibility certificates | No intrinsic asymptotic topology |

The shift has the direction

\[
H\pi\sigma=\pi
\]

on genuine histories. It moves to a predecessor. The generally incorrect identity \(\pi\sigma=H\pi\) would reverse the intended dynamics.

### 7.2 Task 009's endpoint has no integral predecessor

A useful strengthening of the intrinsic-state note is available immediately.

For the Task 009 endpoint \(x=(-9,-18)\),

\[
B_0^{-1}(x)=(-9,-3/2)=w.
\]

Since \(R^{-1}(0,33/2)=(11,0)\),

\[
B_1^{-1}(x)=w-(11,0)=(-20,-3/2).
\]

Neither predecessor is integral.

Thus \(x\) does not merely fail the exhibited itinerary. It has **no arithmetic predecessor at all**. In particular there is no genuine infinite arithmetic backward history over this endpoint.

This supplies another direct explanation of nonperiodicity. The existing Lean proof remains valuable because it establishes nonreturn through the earlier independent orbit argument.

It also rules out a proposed experiment comparing a genuine infinite arithmetic history over \(x\) with the exhibited analytic history. The required genuine history is absent.

### 7.3 The analytic coding map in Task 009 is injective

This further changes the proposed duality experiment.

At 3, write \(L=\mathbb Z_3^2\) in the established coordinates. The Task 009 linear part satisfies

\[
R(L)\subseteq3L,\qquad c=(0,33/2)\in3L\setminus9L.
\]

The zero-seeded attractor \(C\) lies in \(3L\). Hence

\[
B_0(C)\subseteq9L,\qquad B_1(C)\subseteq c+9L.
\]

These two sets are disjoint. Equality of analytic endpoints therefore forces equality of the first digit. Invertibility of the corresponding branch then forces equality of the tail endpoints. Induction gives equality of every digit.

The continuous coding map from compact binary sequences to its Hausdorff image is consequently a homeomorphism onto that image.

Three consequences follow.

1. There cannot be two distinct Task 009 canonical analytic histories with the same exact 3-adic endpoint.
2. Every shifted analytic coordinate factors through the exact endpoint on this attractor.
3. Adding a shifted coordinate to an exact endpoint observation cannot create a strictly finer partition of the canonical analytic histories.

This does not contradict the conditional-law calculation. It explains precisely why that calculation, by itself, cannot demonstrate information loss or establish a new duality.

It also suggests a useful distinction between **existence of a recovering function** and **availability of an arithmetic criterion using limited precision**.

### 7.4 The conditional-law calculation is correct

Let \(Z\) be a fair binary stream, \(u_n=01^{n-1}\) and \(Y\) an independent fair tail. On conditioning on the prefix \(u_n\),

\[
(X_A(Z),X_A(\theta Z))
\overset{\mathrm{law}}=
\big(B_0B_1^{n-1}(X_A(Y)),B_1^{n-1}(X_A(Y))\big).
\]

The bounded attractor and common contraction give uniform convergence to \((x,w)\). Therefore the joint conditional laws converge weakly to \(\delta_{(x,w)}\).

The endpoint conditional laws converge to \(\delta_x\).

Both coordinates are obtained at 3. Establishing that the second coordinate is nonintegral at 2 relies on its separately established global expression. There is no continuous conversion between those completions implicit in the argument.

The broader conditional concentration claim in the periodic-word note is also valid under its hypotheses. With multiplier decay, coupling to a common tail proves concentration without moment assumptions. Conversely, concentration plus multiplier decay forces deterministic seeded truncation convergence in probability, and hence ordinary convergence of the deterministic sequence.

This provides a useful analytical recovery theorem. Its scope should be stated in terms of a canonical truncation representative and known branch action.

### 7.5 There is a uniform obstruction to bounded-depth integrality tests

Here is a concrete falsifiable result for the proposed finite observation program.

Consider testing a canonical global history by the integrality of its first \(d+1\) state coordinates.

For every fixed \(d\), the Task 009 system admits:

- A genuine history integral at all depths, namely the zero history.
- A canonical eventually periodic history whose coordinates at depths \(0,\ldots,d\) are all integral, with a nonintegral coordinate at depth \(d+1\).

For the second history, start with the known history

\[
(x,w,w,\ldots).
\]

Prepend \(d\) actual forward successors of \(x\), using the genuine labels. The resulting coordinate list begins

\[
H^d(x),H^{d-1}(x),\ldots,x,w,w,\ldots.
\]

Every prepended edge is canonical analytically by continuity of the branches and the functional equation. The stream remains eventually periodic. All the displayed coordinates through \(x\) are integral, and \(w\) is not.

Therefore **no fixed number of initial integrality observations decides complete admissibility of all these eventually periodic analytic histories**.

This is stronger than a finite search producing a mixed cell. It supplies mixed cells at every prescribed observation depth.

The claim concerns integrality observations alone. It gives no impossibility theorem for arbitrary arithmetic observations, exact endpoints, or tests whose depth depends on the supplied word length.

### 7.6 The finite variance test is useful, with a narrower interpretation

On a finite full-support sample, for a binary predicate \(g\),

\[
\operatorname{Var}(g\mid F)=0
\]

on every occupied observation cell if and only if \(g\) factors through \(F\).

That equivalence is correct. Its mathematical content is constancy on fibers.

I recommend recording four predicates separately:

1. The canonical analytic value exists.
2. The analytic value has a global integral lift.
3. The specified formal history is admissible.
4. The endpoint is periodic under the assembled map.

The fourth is automatically a property of an exact arithmetic endpoint for a fixed system. The third generally depends on the history, although Task 009's analytic injectivity supplies a special factorization.

The proposed experiment should compare a restricted observation family with a fixed target predicate. Suitable observations include:

- Finite residue precision at the contracting place.
- Integrality flags at specified depths.
- Specified selector agreement tests.
- Coarse endpoint coordinates or valuations.
- The same observations after a finite number of shifts.

Every sample must retain inconsistent fixed-point systems, nonunique solutions, failures of convergence and failures of global realization. Conditioning them away changes the question.

### 7.7 What would amount to a substantive duality result?

The ordinary identity

\[
\int f\circ T\,d\mu=\int f\,d(T_*\mu)
\]

requires no special Hydra theory.

A worthwhile reconstruction theorem would have to establish something additional. For example:

> For a specified family of admissibility tests on rational histories, determine whether there exists a uniformly bounded observation scheme whose induced equivalence classes distinguish all admissible histories from inadmissible ones.

The preceding construction already refutes one natural choice of scheme. A positive theorem for a restricted arithmetic class, or a lower bound on necessary precision as a function of word length, would be consequential.

For Boolean or continuous observable algebras, injectivity of the evaluation map and realization of all characters must be investigated separately. Compactification can introduce additional states. The finite/cofinite ultrafilter example in the note is a correct warning.

I would retain state reconstruction as an exploratory research question. I would defer committing to a new state-space architecture.

---

## 8. Periodic-word measures and the §7 program

### 8.1 What the finite measures recover

For a width-\(k\) word \(u\), define

\[
a_u=\frac{m(u)}{1-p^k},\qquad
\nu_k=p^{-k}\sum_{|u|=k}\delta_{a_u}.
\]

The exact cylinder calculation in the periodic-word note is correct. For every cylinder of width \(n\le k\),

\[
\nu_k([v])=p^{-n}.
\]

Consequently the periodic input laws converge weakly to Haar probability on the digit space.

The rational indicator has integral 1 under each \(\nu_k\) and 0 under Haar. This identifies the precise failure of using weak convergence to recover arbitrary exceptional arithmetic predicates.

Other useful features of the proposal survive review.

- Rotations and repetitions must retain the declared width and original sampling multiplicity.
- Pure periodic sampling omits genuine transient prefixes such as the displayed Task 009 code.
- A countable mixture over widths and prefix lengths can give positive mass to every rational code.
- A general preperiod mixture need not be shift invariant.
- A density bound smaller than \(p^{-k}\) is needed to force zero exceptions in a uniform width-\(k\) sample.

The last observation should govern claims of arithmetic exclusion.

### 8.2 A corrected portion of Lemma 6.1

For continuous branches with finite positive Lipschitz bounds \(L_j\) at a fixed place, suppose

\[
\frac1p\sum_j\log L_j<0.
\]

The periodic-word note's exponential-moment argument is sound. A sufficiently small \(t>0\) gives

\[
q=\frac1p\sum_j L_j^t<1,
\]

and independent uniform sampling yields

\[
\Pr\!\left(\prod_iL_{u_i}\ge1\right)\le q^k.
\]

The same argument gives almost-sure exponential decay of prefix bounds and convergence of seeded evaluations. The indicated coupling to periodic fixed points then establishes their almost-sure approximation on the common random-prefix probability space, with failures separately flagged.

This is a credible route to a corrected analytic theorem and an interesting periodic approximation theorem.

It does not prove that every individual rational code converges. Indeed, because \(q\ge1/p\) whenever one branch has bound at least one, this particular estimate cannot in that setting beat the one-word threshold \(p^{-k}\).

That limitation is structural for this simple bounding method.

### 8.3 Consequences for E04–E05

The previous ledger's concerns remain justified against pp. 15–18, equations (6.20)–(6.25).

**E04.** To obtain an upper bound on average logarithmic growth from separate digit frequencies, negative logarithms require lower frequencies and positive logarithms require upper frequencies. The printed choices are reversed.

The alternating long-run shortened Collatz example from Task 004 remains a valid paper counterexample to the pointwise criterion. The increment sequence can fail even to tend to zero while the printed criterion is negative.

The almost-everywhere part can be established independently using the strong law or the exponential-moment proof above.

**E05.** The uncentered seed must appear in the nonarchimedean bound unless separately controlled. Task 004's example

\[
B_0(x)=5x/2+1,\qquad B_1(x)=(3x+1)/2
\]

has seed \(-2/3\), of 3-adic size 3, despite offsets of size 1 and nonexpanding linear parts at 3.

The functional equation alone also fails to supply unrestricted pointwise uniqueness. For example, for affine invertible branches, choose an aperiodic stream whose forward shift orbit has no repetitions, assign a different initial value, and propagate consistently by inverse branches along that orbit and by forward branches to its finite-prefix extensions. The resulting countable exceptional equivalence class supports a modified solution wherever the original total solution exists. A uniformly contracting system such as the rounded \(2x/3\) example at 2 provides a setting with an original continuous solution.

Continuity, canonical truncation limits, boundedness under appropriate contraction, and almost-everywhere uniqueness require their own formulations.

### 8.4 Fourier work has independent value

The lattice investigation should remain connected to this program, particularly through the distinction between marked lattices and the maps acting on them.

The findings worth retaining from the §7 review are:

- Remark 7.2, (7.6), p. 21, cannot characterize arbitrary measurable functions by finite integer samples. The indicator of the natural integers already separates the two averages.
- With the trace character in Definition 7.3, (7.31)–(7.33), pp. 24–25, the annihilator of the local integers is the codifferent. The finite frequency quotient and support assumptions must reflect the actual conductor.
- In (7.34), the correct general operation is pullback of characters by the linear part. A trace adjoint is needed when using field-coordinate frequencies.
- The stationary-law argument needs a separate uniqueness hypothesis, and ambient Haar \(L^1\) classes cannot specify pointwise values for singular measures.
- The ramified residue test in the JerShuLattice investigation remains a strong concrete control for E13. With \(\pi^2=2\), the trace matrix has diagonal entries \(2,4\), and the character represented by \(1/4\) tests parity of the rational coordinate. The corrected calculation gives probability \(1/7\), where the reported printed-frequency calculation gives 1.

I did not rerun the original numerical lattice enumeration. The trace-pairing deduction can be checked directly.

A useful connection with correspondence is that both local admissibility and finite Fourier inversion depend on the **actual marked lattice and its dual**, rather than merely the local field or its dimension.

A general correspondence theorem should not depend on Fourier inversion. A separate applied Fourier commission could begin once a precise local observable and an independently known answer have been selected.

---

## 9. Solved systems as discriminating benchmarks

### 9.1 Task 003 should move forward in the queue

The existing [FunctionField.lean](Crossprime/FunctionField.lean) already proves the necessary independent dynamics, including `converges`, `periodic`, `classes`, `integral`, `assembled`, `proper` and `centered`.

For

\[
B_0(f)=f/X,\qquad
B_1(f)=((X+1)f+1)/X,
\]

the exact increments give a particularly inexpensive analytic test.

At \(X+1\), each preceding one contributes one order of contraction and zeros are neutral. Infinitely many ones imply convergence. Finitely many ones give eventually constant truncations. Thus the canonical limit exists for every binary stream at this place.

At \(X\), an infinite sequence of ones gives increments of increasing magnitude. At other finite polynomial primes, excluding \(X+1\), those increments have unit magnitude. Accordingly convergence at those finite places requires finitely many ones.

At the degree place, for streams with infinitely many ones, convergence is equivalent to infinitely many zeros.

These are paper deductions from the explicit formulas, consistent with Task 004's diagnostic.

There is a sharper application at \(X+1\).

- The zero stream yields 0.
- The all-one stream yields 1.
- Every rational stream yielding an integral polynomial has a global formal tail by scalar prefix inversion.
- The scalar selector barrier at \(X\) forces periodicity and purity.
- The independently established `periodic` theorem gives only 0 and 1.
- Their genuine itineraries are constant, forcing the original code to be respectively 0 or \(-1\).

Consequently the proposed benchmark target is

\[
\left\{
a\in\mathbb Z_2\cap\mathbb Q:
X_{H,X+1}(a)\in\mathbb F_2[X]
\right\}
=
\{0,-1\}.
\]

This statement is a **paper consequence of the proposed repair together with the existing dynamical classification**. It is not yet a Lean theorem.

It is stronger and more discriminating than merely recovering the two known periodic values. It tests the symbolic rigidity conclusion, neutral zero blocks, the distinction between input and output fields, and the handling of eventual-zero codes.

The [annotated bibliography](references/function-field-collatz.md) should remain attached to this work. It identifies the prior polynomial analogue due to Hicks, Mullen, Yucas and Zavislak and subsequent stopping-time literature. The benchmark application must preserve the distinction between previously known dynamics and the proposed correspondence analysis.

### 9.2 Integer control

For a first number-field comparison, use the rounded \(2x/3\) map with an explicitly specified rounding convention, for example

\[
H(3n)=2n,\quad H(3n+1)=2n+1,\quad H(3n+2)=2n+1.
\]

Its scalar slopes are \(2/3\), with uniform contraction both at 2 and at the real place. Its fixed points are \(-1,0,1\), and elementary descent outside those points gives independent dynamics.

This control tests a different phenomenon from FFACC: simultaneous convergence in multiple topologies without assuming agreement of arbitrary analytic values.

I would retain the proposed mixed-expansion solved integer systems as a subsequent benchmark search. None should be assumed to have an established global classification solely from the present candidate note.

### 9.3 The benchmark matrix

| System | What it tests |
|---|---|
| Task 009 | Eventual false positive, no integral predecessor, exact analytic injectivity |
| Corrected zero-label pair | Visibility failure despite exact local pullback |
| §4.3 modified Task 009 | Pure false positive under common linear contraction |
| E06 | Pure false positive with differing linear parts |
| Diagonal example in §5.3 | Ambient determinant condition stronger than necessary |
| FFACC | Scalar recovery, neutral digit, independent classification |
| Rounded \(2x/3\) | Uniform contraction and multiple completions |
| Split-factor conjugation | Failure of single-place descent |
| Ramified trace example | Correct finite dual and conductor |

These examples should become a shared test inventory. Their role is to distinguish assertions that initially appear equivalent.

---

## 10. Queue reconciliation

The current queue mixes completed work, unimplemented generalizations and proposed research programs. Historical IDs should be retained.

| ID | Disposition | Recommended treatment |
|---|---|---|
| 001 | **Retain, complete** | The factorization refutation and similarity criterion remain foundational independent results. |
| 002 | **Retain, update status** | Preserve distortion, descent and orbit work. Cross-reference Task 009 for completion of the concrete converse test. |
| 003 | **Retain, complete** | Independent benchmark. Bring its application forward. |
| 004 | **Close with correction** | Preserve the review and add the failed original zero-label calculation and corrected version. |
| 005 | **Split and merge** | Merge minimal ordered-history and iterate identities into 010/011. Defer general common refinements pending an application. |
| 006 | **Close concrete slices** | Record 006a and 006b complete. Keep general component descent and lattice distortion as separate research work. |
| 007 | **Close 007a, revise remainder** | Retain generic word, seed, padding and repetition algebra. Avoid duplicating `run`, `order` and `padding`. |
| 008 | **Close 008a, revise remainder** | Retain general remainder convergence and analytic tail extraction as separate implications. |
| 009 | **Close for named readings** | Record the human source-interpretation qualification and successful audit. |
| 010 | **Retain and narrow** | Formalize finite admissibility and fixed-word correspondence alongside the determinism lemma. |
| 011 | **Highest priority, split** | Separate arithmetic recovery, analytic extraction, visibility, rigidity, and counterexample boundaries. |
| 012 | **Retain and advance** | Use FFACC to test the first arithmetic repair before finishing a general global-field theory. |

### Unassigned work

The following work deserves explicit entries only if the researcher adopts it.

| Proposed work | Priority | Dependency |
|---|---|---|
| Forward correction and pure-period regression witnesses | High | Existing quadratic infrastructure |
| Scalar selector barrier and symbolic rigidity | High | Finite-history argument |
| Local determinant/index certification | High as paper work, medium as Lean infrastructure | Marked lattices and arithmetic pullback target |
| Reachable-state restriction of lattice tests | Medium-high | Explicit examples separating necessity |
| Conditional concentration and periodic approximation | Medium | Corrected contraction framework |
| Observation complexity for admissibility | Medium | Fixed observation classes and benchmark histories |
| General state reconstruction | Exploratory | A demonstrated information-recovery problem |
| Correct trace-dual finite inversion | Independent medium priority | Existing ramified benchmark |
| General common refinements | Defer | A concrete problem involving multiple partitions |
| General frames and cross-completion gluing | Defer | Explicit overlap maps and compatibility targets |

Assigning new numbers now would prematurely settle the organization. The next commission can use the historical IDs with scope suffixes.

---

## 11. Revised roadmap

### Phase I — Correct the record and isolate the implications

Human review should update the README, ledger, roadmap and queue to reflect the completed specialization.

In particular:

- The README's statement that the full converse example remains informal is stale.
- E06 should distinguish the completed Task 009 witness from the independently checked seminar example.
- E03 should record the proved concrete padding distinction while retaining the general source issue.
- E07 should distinguish the invalid original proposal, its corrected forward witness, and the unresolved scope of possible repaired theorems.
- The periodic-word note's reference to the Task 004 all-zero example should identify the corrected branch.
- E04–E05 should record the surviving analytical results separately from the defective unrestricted claims.
- The stale errata links should point to the actual review ledger.

Historical reports should remain available unchanged, with subsequent corrections linked explicitly.

### Phase II — Arithmetic correspondence and its boundary

The main dependency chain should be

\[
\begin{array}{c}
\text{finite ordered histories}\\
\downarrow\\
\text{determinism and label consistency}\\
\downarrow\\
\text{arithmetic pullback certificates}\\
\downarrow\\
\text{periodicity and symbolic rigidity}.
\end{array}
\]

In parallel:

- Verify the corrected forward counterexample and §4.3 regression example.
- Establish compatible inverse-prefix extraction.
- Test the scalar barrier on FFACC.
- Investigate the determinant criterion and restricted-state alternatives on paper.

These activities inform one another without requiring a common global-field Lean abstraction.

### Phase III — Visibility and benchmark completion

Combine the arithmetic result with:

- Full-width periodic evaluation.
- Explicit rational spelling.
- The zero-block visibility test.
- FFACC and one integer benchmark.

The revised second milestone should require a scoped corrected correspondence theorem, an independent application, and explicit examples showing where its hypotheses matter.

### Phase IV — Analytical laws and finite observations

Proceed with two linked but separately testable projects.

1. A corrected negative-average-log convergence theorem and periodic approximation.
2. A quantitative investigation of how much observation depth or local precision recognizes arithmetic properties of the resulting histories.

Only after demonstrating a substantive reconstruction problem should the program commit to a general intrinsic state space.

### Phase V — Harmonic analysis and marked lattices

Use the ramified trace witness and a known arithmetic observable to test finite Fourier inversion, conductor normalization and adjoint action.

A promising bridge would be a precise result relating arithmetic lattice tests to finite character observations. For instance, the indicator of a specified lattice coset is recoverable from the appropriate finite annihilator quotient. Whether that detects a complete itinerary at a useful cost is a further question.

Marked lattices retain independent significance for descent, finite duals and change of presentation. The earlier investigation's observation that an ideal-class or torus marking forgets branch dynamics remains decisive. General moduli machinery is unwarranted until the branch and itinerary information to be classified is specified.

### Alternative roadmap if the central hypothesis fails

The principal bet is that local arithmetic certificates, perhaps restricted to reachable histories, yield useful general correspondence theorems.

If this proves too restrictive, pivot toward **certified classification of individual formal words and families of words**.

That alternative would combine:

- The unconditional finite itinerary theorem.
- Exact solution of affine fixed-point systems, including singular cases.
- Direct admissibility checks.
- Independently proved dynamical classifications.
- Parametric families permitting uniform exclusions.

It would still produce reusable mathematics and a reliable benchmark methodology. The measure and Fourier programs could then be evaluated according to whether they reduce the cost of these classifications.

No resolution of the classical Collatz conjecture is required for either roadmap to succeed.

---

## 12. Proposed first bounded commission

### Working title

**Tasks 010a–011a, with an early 012 diagnostic — Finite admissibility, scalar recovery and symbolic rigidity**

### Objective

Establish the smallest reusable theorem that takes a global formal eventually periodic history with an integral endpoint to an actual periodic orbit under explicit admissibility hypotheses. Demonstrate its use on the polynomial benchmark and its failure when the admissibility hypotheses are removed.

The commission should have three distinct deliverables.

### A. Human mathematical review

Before implementation, settle the exact intended statements and record a source crosswalk.

1. Verify the original and corrected zero-label pairs against Definitions 5.1–5.4.
2. Independently verify the §4.3 common-linear-part counterexample.
3. Check the finite determinism lemma and distinguish successor consistency from label consistency.
4. Check the scalar localization proof, especially its extension from a cycle to an arbitrary finite prefix.
5. State the analytic tail-extraction theorem with explicit compatibility assumptions.
6. Confirm whether the commissioned symbolic theorem quantifies over streams presented as prefix/block pairs or over an existing encoded rational digit type.

I recommend using prefix/block pairs first. This gives an exact symbolic theorem while keeping general rational-digit equivalence separate.

### B. Lean implementation

#### B1. Minimal finite word interface

Use an arbitrary ambient type \(K\), a predicate or subset \(O\), a label type \(J\), branches \(B:J\to K\to K\), a selector on the arithmetic domain, and an assembled self-map.

Generalize the existing right-fold word convention only where necessary. Preserve compatibility with [Binary.lean](Crossprime/Converse/Binary.lean).

The first group of proposed declarations should cover:

- Empty word and concatenation.
- Chronological and composition-order reversal.
- Admissibility of a finite word from a starting state.
- Equality of the assembled iterate and the word evaluation under admissibility.
- Correspondence between positive return and an admissible nonempty fixed word.

Mathematically, for every \(n\) and \(x\in O\),

\[
H^n(x)=x
\iff
\exists u,\quad |u|=n,\quad
B_u(x)=x,\quad
u\text{ is admissible from }x.
\]

Include \(n=0\) in the finite identity. Require \(n>0\) for periodic-point conclusions.

No injectivity, linearity or topology should enter the first identity.

#### B2. Recovery from an auxiliary deterministic domain

A clean first implementation target is the following sufficient theorem.

For all types and data above, suppose \(O\subseteq D\subseteq K\), with a selector \(\delta:D\to J\) extending the arithmetic selector. Assume

\[
B_j(y)\in D
\Longrightarrow
y\in D\ \land\ \delta(y)=j
\]

for every \(j,y\), together with the appropriate preservation of the selected map on \(D\).

For every \(u,v,w,x\) satisfying

\[
|v|>0,\qquad
B_v(w)=w,\qquad
B_u(w)=x,\qquad
x\in O,
\]

prove

\[
H^{|v|}(x)=x.
\]

Then prove that the specified infinite digit stream \(uv^\infty\) has period \(|v|\) from its beginning.

The proof may instead use a finite consistency predicate if that produces a simpler natural interface. Any replacement must be explicitly related to this sufficient-domain theorem.

Inspect and reuse available Mathlib results including `Function.IsPeriodicPt.apply_iterate`, `Function.mem_periodicPts`, and the periodic-orbit and minimal-period infrastructure in `Mathlib/Dynamics/PeriodicPts/Defs.lean`.

#### B3. Concrete function-field selector certificate

Specialize to the existing `Crossprime.FunctionField` implementation.

At \(X\), establish a local integrality predicate for the rational function field and prove exact predecessor selection for the two existing scalar branches.

A direct divisibility or \(X\)-valuation proof is sufficient. A general Dedekind-domain localization library is outside this bounded commission.

For every finite prefix and nonempty repeating block whose global formal endpoint is a polynomial, prove periodicity by the recovery theorem. Use the existing independent `periodic` result to conclude that the endpoint is 0 or 1.

Where the symbolic compatibility has been established, prove the stronger conclusion that the representation is respectively the constant-zero or constant-one stream.

This deliverable does not require constructing the entire \(X+1\)-adic completion in Lean.

### C. Analytical and computational report

Provide independent paper proofs of:

- Compatible inverse-prefix extraction of a global tail.
- All-width contraction by finite remainder classes.
- The FFACC convergence-domain calculations.
- The resulting conditional route to the rational-code classification \(\{0,-1\}\).
- The distinction between exact analytic endpoints and bounded-depth integrality observations in Task 009.

Use exact calculations for the finite regression examples. Keep analytic convergence, global solvability, integrality, admissibility and actual return as separate columns.

A small enumeration is useful for debugging. It is not an acceptance substitute for the unrestricted finite-history theorem.

### Required test cases

| Test | Expected outcome |
|---|---|
| Empty prefix | Pure-block recovery |
| Empty block | Rejected by the periodic conclusion |
| Singleton zero block | Explicit seed and label handling |
| Nonprimitive repeated block | A valid period, without assuming minimality |
| Task 009, \(0\,1^\infty\) | Recovery certificate fails at the nonintegral predecessor |
| §4.3, \((10)^\infty\) | Pure formal fixed point fails admissibility |
| Corrected zero-label cycle | Arithmetic recovery succeeds when supplied a genuine history, visibility remains separate |
| FFACC constant streams | Recover 0 and 1 |
| FFACC nonconstant eventual presentation | Exclude integral endpoints when the proved formal-tail hypotheses hold |

### Verification requirements

- Use the existing Lean 4.29.0 and external Mathlib checkout.
- Preserve existing declarations, imports and historical checks unless a specific change is justified.
- Compile every new module with warnings treated as errors.
- Print the principal definitions and theorem statements.
- Run `#print axioms` for principal results.
- Rebuild the historical checks affected by imports, including Tasks 003 and 009.
- Record the exact verification commands and their actual results.
- Preserve the distinction between kernel-verified results and paper arguments.

### Explicit exclusions

This tranche should not attempt:

- A full global-field Hydra framework.
- A general theory of common refinements.
- A complete proof of rational digit expansion for every composite base.
- Arbitrary rational-linear descent to local factors.
- A general determinant/index formalization over completed tensor products.
- General Haar, Fourier, Stone or character-space infrastructure.
- A classification of divergent arithmetic orbits.
- An unrestricted corrected version of every assertion in v5.

### Stopping criteria

The commission succeeds if it establishes:

1. An unconditional finite admissibility theorem.
2. A reusable sufficient recovery theorem for nonempty formal cycles with arbitrary prefixes.
3. A precise symbolic rigidity statement, or a documented obstruction requiring an additional explicit hypothesis.
4. A verified application to the existing function-field branch selection or a sharply located implementation blocker with the arithmetic theorem independently complete.
5. A reviewed regression inventory identifying exactly which proposed hypotheses each counterexample defeats.

If a natural theorem fails, preserve its original formulation, exhibit the defect and isolate the smallest candidate correction. Do not weaken the target silently to obtain a successful build.

### Expected artifacts

For a separately authorized commission, I would request:

- A small collection of Lean modules following existing module conventions.
- A dedicated check script and axiom-audit file.
- A mathematical report in `agent_work_product/`.
- An exact regression table with source and provenance annotations.
- A recommendation on whether general scalar localization, finite consistency, or local lattice certification should come next.

---

## 13. Evidence that would change the recommendation

| Evidence | Consequence |
|---|---|
| An overlooked ambiguity invalidates the corrected forward witness under the accepted v5 reading | Retain it as a counterexample to the canonical-code formulation and revise the visibility target |
| A counterexample to finite recovery under the stated deterministic pullback assumptions | Stop implementation of the affected theorem and isolate the missing logical condition |
| A simpler characterization of accessible arithmetic histories closed under composition | Promote it ahead of general tensor-product lattice infrastructure |
| A nontrivial arithmetic observation scheme with uniform finite-depth recovery | Advance the state–measure stream |
| A rigorous lower bound on precision needed to distinguish exceptional periodic words | Prioritize quantitative observation complexity and targeted transforms |
| A transform estimate strong enough to give uniform arithmetic exclusions over all widths | Advance the Fourier program substantially |
| The direct FFACC certificate requires disproportionately large local-field infrastructure | Complete the abstract theorem and use a smaller scalar integer control before returning to FFACC |
| General common refinements become necessary for a concrete composition or conjugacy application | Restore the deferred parts of 005 |

The first step should earn its continuation through a theorem or discriminating counterexample. The present evidence does not justify making any one of the three seminar streams the universal organizing principle.

---

## 14. Unresolved choices for the researcher

Four decisions genuinely require research judgment.

1. **Source attribution.** Whether Milestone I should be publicly described as a refutation of the intended converse of Theorem 6.1, with the named readings stated explicitly, or more conservatively as a refutation of those formal readings pending additional authorial clarification.

2. **First formalization priority.** Whether the next commission should prioritize the positive recovery theorem recommended here or first formalize the corrected forward counterexample and the stronger pure-period regression witness. The existing quadratic infrastructure makes the latter a credible, relatively bounded alternative.

3. **Strength of the arithmetic objective.** Whether recovering periodic endpoints is sufficient for Milestone II, or whether symbolic rigidity of every represented rational argument is required. I recommend including rigidity because the scalar argument appears to supply it and the FFACC benchmark can test it sharply.

4. **Purpose of the state–measure program.** Whether its primary objective is reconstruction of histories, quantitative recognition of arithmetic predicates, or a new analytical route to orbit classification. Those goals require different observable families and different standards of success.

My recommendation is to adopt the finite admissibility and scalar recovery commission, retain the stronger regression witnesses as mandatory controls, and develop the state–measure program around explicit observation and precision questions.

The central opportunity after Task 009 is that the arithmetic, analytic and symbolic problems have become separable enough to investigate independently, while still admitting a concrete test of their eventual recombination.