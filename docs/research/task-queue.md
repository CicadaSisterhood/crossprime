---
title: Crossprime Research Task Queue
status: provisional
created_on: 2026-12-16
revision: 0.1.0
roadmap: roadmap.md
---

# Crossprime Research Task Queue

Companion documents: [roadmap](roadmap.md), [Siegel v5 seminar findings](siegel-v5-errata.md).

## Interpretation

Tasks 004–012 are candidate work packages, not authorized implementation orders. Their numbering, scope and dependencies are provisional. Existing Tasks 001–003 are the reported baseline; consult repository reports for exact status. Task 004 is a review, not an implementation task. After human approval, revise this queue before commissioning further work. Dependencies mean mathematical prerequisites, not necessarily sequential execution. Do not duplicate existing Lean or Mathlib work. Prefer the smallest reusable abstractions justified by the research targets.

| Task | Objective | Proposed dependencies |
|---|---|---|
| 004 | Repository reconciliation and feasibility review | 001–003 |
| 005 | Common refinements and itinerary domains | 004 |
| 006 | Quadratic-field integration and local estimates | 004 |
| 007 | Finite affine compositions, numens and digit encodings | 004–005 |
| 008 | Periodic-string convergence and finite prefixes | 006–007 |
| 009 | Complete counterexample to Theorem 6.1 | 005–008 |
| 010 | General finite itinerary fixed-point correspondence | 005–007 |
| 011 | Repaired Correspondence Principle | 009–010 |
| 012 | FFACC benchmark | 011 |

Task 010 is mathematically elementary given the itinerary theory and can be completed earlier if appropriate. Task 009 may need only a narrow subset of Tasks 005–008; Task 004 should find that minimal path.

## Task 004 — Research roadmap reconciliation and feasibility review

**Status:** proposed next task, read-only mathematical/architecture review.

Read the roadmap, queue, seminar findings, repository instructions, existing task reports, Lean sources and relevant Mathlib declarations. Treat the plans as hypotheses, not requirements. Independently scrutinize all mathematical claims, including source fidelity and possible counterexamples.

Deliver a report that:

1. Maps each near-term requirement to existing declarations, files, proof status and dependencies, or identifies it as missing.
2. Identifies reusable Mathlib infrastructure and concrete gaps (including local-field and p-adic digit representations).
3. Reconciles the rational-pair witness, existing quadratic-field model and exact revision-5 hypotheses, including ambiguous source notation.
4. Identifies the smallest sound dependency path to a full refutation of Theorem 6.1 and distinguishes essential prerequisites from longer-term generalizations.
5. Evaluates proposed branch/partition/itinerary abstractions, composition convention and module boundaries; flags premature abstractions, redundant tasks and missing prerequisites.
6. Audits the errata ledger and separates proven, plausible, unresolved and source-transcription issues; identifies any erroneous seminar deductions.
7. Recommends revisions to roadmap, queue, acceptance criteria and verification requirements, with rationale and references to declarations.

**Acceptance:** a repository-grounded report and proposed document revisions for human approval; no implementation of new mathematical definitions, no unilateral roadmap adoption. Report any build/audit commands actually run and their results; do not claim tests not performed.

## Task 005 — Common refinements and finite itinerary domains

**Status:** provisional. **Scope:** roadmap A.1–A.4.

Develop or reuse a minimal interface for a state space, ambient branch maps, partition and assembled map. Formalize nonempty common refinements, pullback domains, empty words and concatenation, and prove the restriction identity for iterates. State chronological versus composition-order conventions explicitly.

**Acceptance:** verified definitions and identities, with existing Hydras or a representative instance demonstrating compatibility. Do not assume injectivity or global affine structure unless needed. Identify any state-space preservation conditions.

## Task 006 — Quadratic-field integration and local estimates

**Status:** provisional. **Scope:** roadmap B.1–B.3.

Reuse Tasks 001–002 and the existing counterexample. Establish the correspondence between rational pairs and the relevant field/ring, residue classes modulo $(\sqrt2)$, and the local estimates at the places above 2 and 3. Address descent explicitly. Prefer witness-specific lemmas to implementing a general local-field library unnecessarily.

**Acceptance:** verified bridge between the existing orbit witness and the exact arithmetic/local hypotheses required by the theorem; document any remaining representation assumptions. Distinguish upper operator norm from uniform expansion.

## Task 007 — Finite affine composition and numen

**Status:** provisional. **Scope:** roadmap B.4–B.5.

Formalize finite composition, linear/translation parts, repetition formulas, fixed-point algebra, and the finite numen with correct seed. Encode words by digits, including padding and empty-word cases; ensure the theorem's multiplier notation is not treated as invariant under padding without proof.

**Acceptance:** verified composition and recursion identities and agreement with the existing witness and source convention. No general Haar or Fourier theory required.

## Task 008 — Periodic symbolic convergence

**Status:** provisional. **Scope:** roadmap B.6.

Prove the relevant convergence in a fixed completion for periodic strings and prefixed periodic tails. Establish full truncation convergence using finite remainder classes, not only convergence of complete-block subsequences. Identify the resulting fixed point and rational digit encoding. Explicitly handle zero tails and seed assumptions.

**Acceptance:** verified convergence and value computation sufficient for the Task 009 witness; any broader theorem must state continuity, boundedness, invertibility and contraction hypotheses precisely.

## Task 009 — Formal refutation of Theorem 6.1 (Milestone I)

**Status:** provisional integration target; partial witness results reported in existing repository. Use the published Task 002 witness unless the audit justifies replacement.

- [ ] Identify the ambient field, ring of integers and residue-class ideal.
- [ ] Verify the assembled map and properness, centeredness and integrality as stated in Definition 5.4.
- [ ] Verify hypothesis (i) for every required nonempty encoded word and hypothesis (ii) as an operator-norm statement, including valuation normalization.
- [ ] Verify the rational symbolic argument and its exact digit expansion (reported witness: $-2$ in base 2).
- [ ] Prove convergence of the full numen truncation sequence in the specified completion.
- [ ] Identify its value with the claimed global algebraic integer (reported witness: $-9-18\sqrt2$).
- [ ] Establish nonperiodicity under the actual assembled Hydra using existing verified nonreturn lemmas.
- [ ] Combine these into a theorem refuting the literal converse, with an audit of correspondence to the source statement.
- [ ] Run the repository's verification and axiom audits; record actual results and any outstanding scope limitations.

Checkboxes are acceptance obligations, not an assertion that the component proofs are absent. A narrow verified refutation is preferable to unnecessary general infrastructure. Do not silently alter the source theorem to make it easier to refute.

## Task 010 — General finite itinerary fixed-point correspondence

**Status:** provisional. **Scope:** roadmap A.5.

Prove $\operatorname{Fix}(H^n)=\bigcup_{|u|=n}(\operatorname{Fix}(H_u)\cap D_u)$ in the chosen state-space formalism. Establish the associated periodic-point union for positive lengths and the elementary invariant-subset periodic-orbit lemma if absent in Mathlib.

**Acceptance:** verified theorem independent of local norms, numens or probability; demonstrate that explicit admissibility handles spurious fixed points of unrestricted compositions.

## Task 011 — Repaired Correspondence Principle

**Status:** provisional research task, not a commitment that a particular conjecture is true.

Investigate inverse-lattice conditions, scalar ideal barriers, and other natural admissibility criteria. Separate periodic representation, formal fixed-point representation, pure-periodic converse, eventual-periodic converse and symbolic rigidity. Determine which hypotheses are sufficient and which counterexamples delimit them. Audit all-zero itineraries and the distinction between local and global integrality.

**Acceptance:** precise scoped statements with verified proofs or counterexamples, or a documented unresolved obstruction. Do not assert the eventual-periodic converse merely from a purely periodic fixed-point result.

## Task 012 — FFACC benchmark (Milestone II)

**Status:** provisional. Apply the repaired theory to the existing function-field example. Establish actual local convergence domains and relevant symbolic representations; verify hypotheses against the example and compare outcomes with its independent periodic-point classification. Investigate rigidity if appropriate.

**Acceptance:** verified application or explicit explanation of why a hypothesis fails; preserve literature attribution and avoid circular reasoning. Record any needed revisions to the general theory.

## Beyond Task 012

Roadmap D–F remain research directions, not queued implementations. Assign tasks only after the earlier milestones and further literature review justify their scope. Maintain a claim/status ledger and reproducibility records throughout.
