# Commission: Post-Milestone I consolidation and comprehensive literature review

Crossprime · Research gate · 18 December 2026

## 1. Mandate

Consolidate the research base following Tasks 006a–009 and the post-Task 009 reconciliation, then conduct a comprehensive, critical literature review of Crossprime's established results and proposed investigations. Prepare the evidence base for a short technical communiqué to Siegel and the researcher's adversarial seminar.

This is a **research gate**, not the next mathematical research tranche. Do not begin Tasks 010a–011a, advance Task 012, implement new mathematical infrastructure, pursue a parked investigation, or construct new examples or generalizations. Verification of existing claims, correction of errors, source comparison, and the calculations needed to understand existing work are authorized. If a verification turns into a new research problem, record it and stop that line of work.

The researcher has adopted the strategic decisions below after Seminars I–V. They supersede conflicting *recommendations* in the reconciliation report, not its historical record or mathematical evidence. Challenge substantive errors, unsupported assumptions and premature claims rather than laundering them into the consolidated record.

## 2. Establish the current checkout and evidence base

Read applicable repository instructions (including `AGENTS.md` if present), record the revision and working-tree status, and respect existing researcher changes. The directory layout has recently changed; use the actual checkout rather than assuming paths in earlier reports remain current.

Read at least:

- The root README and existing project/source manifests, if present.
- `agent_work_product/post-task009-reconciliation-results.md`, especially its mathematical audits, queue reconciliation, roadmap, and unresolved decisions.
- `agent_work_product/Task006a-009-results.md` and earlier task inventories and reports.
- `docs/research/correspondence-after-task009.md`
- `docs/research/hydra-formalism-review.md`
- `docs/research/roadmap.md`
- `docs/research/task-queue.md`
- `docs/research/solved-integer-hydra-benchmarks.md`
- Every investigation in `investigations/backlog/`, presently including:
  - `elementary-arithmetic-of-hydra-families.md`
  - `intrinsic-state-spaces.md`
  - `periodic-word-measures.md`
  - `state-measure-duality.md`
  - `Trajectory-Independent Certification of Hydra Hitting Relations.md`
- The earlier marked-lattice investigation, currently under `investigations/JerShuLattice/`; inspect its provenance and relevant conclusions.
- Existing material under `references/` and `research-notes/`, including `references/function-field-collatz.md`, and any other source annotations or investigations discovered in the checkout.
- Relevant declarations in `Crossprime/` and checks in `checks/`, especially `Crossprime/Converse/Conclusion.lean`, its dependencies, and the Task 003 and Task 009 checks.
- Siegel, arXiv:2601.17030v5, the pinned version against which the existing investigation was conducted. Check whether other versions exist and whether material differences affect source attribution; do not silently substitute a later version for v5.

Follow moved paths, repair active stale links, and report inaccessible or missing materials. Do not rewrite original commissions, historical results, or raw investigation records to make them agree with the current account. Add corrections, status notices or cross-references outside historical records as appropriate. Keep original source versions identifiable.

## 3. Researcher's adopted decisions

### 3.1 Milestone I: close the named formal interpretations

Mark Milestone I complete for the completed formal refutation of the specified-place and existential-witnessing-place readings of the converse of Theorem 6.1. Preserve the exact domain, quantifier and convergence qualifications of the verified result.

This is **not** a determination that either formal statement is identical to the author's intended theorem. That remains a human source-interpretation question, ideally clarified with Siegel. Do not represent the unrestricted converse, an all-completions interpretation, or every possible reading of v5 as formally refuted.

The source crosswalk should make the distinction intelligible to an outside mathematician.

### 3.2 Milestone II: validate the repaired theory

Milestone II requires:

1. A rigorously established, explicitly scoped repaired correspondence theorem, with the distinct forward-visibility and backward-admissibility obligations accounted for.
2. Symbolic rigidity for represented rational codes under the stated hypotheses, rather than recovery of periodic endpoints alone.
3. A verified benchmark application and discriminating regression examples demonstrating where the hypotheses matter.

Specify the theorem's domain and qualifications when the target is eventually commissioned. Do not make a universal repaired theorem a prerequisite for closure. A benchmark may use an independently known dynamical classification to validate the framework. An independent new mathematical application or proof by the resulting machinery (e.g. a noncircular numen-based proof of the function-field Collatz classification) is a **subsequent** research objective, presently more closely associated with Task 012. It is not a Milestone II acceptance criterion.

### 3.3 Two post-Milestone I work superstreams

Retain the conceptual distinction between:

- **Arithmetic–analytic correspondence:** finite admissibility and formal histories, arithmetic descent, selector certificates, forward visibility, symbolic rigidity, arithmetic recognition and a prospective obstruction theory, with concrete benchmark validation.
- **General Hydra theory:** independent symbolic, state-space, measure-theoretic, harmonic, local/global and geometric machinery, including marked presentations, hitting relations and potential geometry of spaces of Hydrae.

These are permeable organizational categories, not asserted mathematical dependencies or rigid task assignments. The overarching programme is broader than the correspondence problem; completion of a correspondence milestone does not exhaust Crossprime.

For the state–measure direction specifically:

- History reconstruction has independent value but limited demonstrated applicability to repairing correspondence. Do not presume it is a prerequisite for arithmetic recognition.
- Quantitative recognition of arithmetic predicates has higher priority *within correspondence-related work*, as a candidate component of an obstruction theory.
- Periodic-word measures have independent value and already offer concrete correspondence-related footholds. Their utility and that of reconstruction are expected to extend principally into downstream research.
- State–measure duality remains a research hypothesis, not an established duality. Information preservation does not imply admissibility, and an enlarged intermediate domain is not presumed to have desirable algebraic or topological properties.

The first formalization priority and actual next tranche are **deferred** until the research gate has closed and the backlog receives its dedicated evaluation. Tasks 010a–011a and the early 012 diagnostic are provisional candidates, not authorization.

## 4. Stage A — Consolidation and baseline reconciliation

Apply the research-base corrections supported by the reconciliation report and the above decisions. Before promoting any mathematical claim, check its actual evidence and assign the appropriate status.

### 4.1 Correct the record

At minimum, audit and address:

- Stale README claims about the formal status of the converse witness.
- The exact statements and named readings proved in Task 009, including place and word-width quantifiers, zero codes, global endpoint, and positive nonreturn.
- The invalid original Task 004 zero-label example, its corrected forward witness, the stronger pure-period common-linear-part counterexample, and the separate E06 witness. Distinguish analytically checked examples from kernel-verified declarations.
- E03 and padding/word-width issues; E04–E05 and the restricted convergence, functional-equation, uniqueness and measure statements that survive; E06–E07 and the limits of the correspondence results. Consult the actual ledger identifiers rather than assuming their meanings.
- Time orientation, exact integrality, local versus global admissibility, inverse-image conditions, determinant/index tests and scalar localization, single-prime versus full rational-prime completion, and compatible analytic tail extraction.
- The finite-depth integrality limitation, injectivity example, conditional output measures, periodic-word/Haar distinction, and trace-dual normalization and discontinuity. Do not infer stronger impossibility, undecidability, necessity or novelty claims from these examples.
- The exact established and proposed results for FFACC and the solved integer benchmarks; distinguish independently known dynamics from anything that would constitute an application of a repaired theorem.
- References to the invalid earlier example in active notes, errata links, and links broken by the reorganization.

Rerun existing relevant checks where feasible; follow the repository's actual Lean/Mathlib and audit practices. Record the literal commands, revision, dependency versions, outcome, and any axioms or assumptions exposed by the existing audit. A reported successful build is not a build you ran. Do not implement new Lean results or quietly repair a broken theorem by changing its statement. Identify material blockers.

### 4.2 Create a claim-level provenance ledger

Maintain a navigable ledger (suggested path `docs/research/claim-provenance.md`) with stable claim identifiers. Cover consequential claims already made in the project, not just headline results. Each entry should have:

- A precise statement or unambiguous reference to it, hypotheses, quantifiers, conventions and scope.
- Logical provenance: proof, derivation, dependencies, counterexample or computation that supports it.
- Verification provenance: repository revision, declaration/check, report section, independently checked paper deduction, computational evidence, or unresolved obligation.
- Historical/source provenance: exact sources and locations, closest known predecessor, relationship to our formulation, and review status.
- Appropriate epistemic status (kernel-verified; checked paper deduction; computational evidence; source-attribution claim; conjecture/proposal; unresolved; corrected/withdrawn). Multiple dimensions may coexist, e.g. formally proved but historical priority unknown.
- Links to corrections and limitations.

Keep distinct whether a statement is true, how it has been verified, whether it is an accurate reading of another author's statement, and whether its substance is already known in the literature. Use the ledger to support the eventual communiqué.

### 4.3 Baseline roadmap and work queue

Update `docs/research/roadmap.md` and `docs/research/task-queue.md` to reflect the factual current state and decisions in §3. Preserve historical task IDs, provenance and dispositions. Apply the supported retain/revise/merge/defer/close recommendations in §10 of the reconciliation report, marking any disputed or tentative disposition explicitly. Record unassigned work without prematurely assigning permanent IDs or implementing it.

Record the two superstreams and Milestone II criteria. Distinguish completed work, candidate generalizations, parked investigations and prospective commissions. Keep the proposed Tasks 010a–011a and alternatives visible as provisional.

This is **baseline reconciliation**: it establishes what we know and what we presently think the roadmap is. A second, strategic reconciliation will occur only after the literature-informed backlog evaluation. Preserve both stages in project history; do not conflate them.

### 4.4 Freeze and checkpoint

Record a baseline snapshot/revision and a summary of Stage A changes. Keep the gate visible in the README, roadmap and queue. No new exploratory mathematics is authorized during the freeze. Source-driven corrections and verification of existing results remain permitted, with changes logged.

Proceed to Stage B once the baseline is intelligible and material blockers are documented. If a blocker undermines Milestone I or prevents meaningful source attribution or review, stop and report it rather than assuming it away. Do not commit or push changes unless separately authorized; record a reproducible baseline using the base revision and changed-file manifest if necessary.

## 5. Stage B — Comprehensive literature review

### 5.1 Purpose and scope

Establish Crossprime's relationship to existing mathematics. This is both a retrospective review of the work already done and a prospective review of **all known parked directions**, including investigations that have not yet produced theorems.

Search for conceptual and technical predecessors even when they use wholly different terminology. A search restricted to "Hydra", "numen", or citations to Siegel is inadequate. Trace equivalent constructions, stronger established theorems, independently developed methods, and limitations that change the interpretation of our programme.

Use the repo inventory and claim ledger to build a coverage matrix. At minimum cover these overlapping families:

1. Collatz and generalized residue-class affine dynamics; parity-vector codings, inverse conjugacies, periodic rational expansions, periodic-point classification, divergence and hitting problems; Bernstein–Lagarias and the traditions preceding and following them.
2. Siegel's framework and its cited antecedents: hypotheses, correspondence, functional equations, real and non-Archimedean convergence, spectral and analytic methods; compare the pinned source with material version changes.
3. Arithmetic dynamics over number fields and function fields, including polynomial Collatz analogues, known proofs and exact formulations of FFACC, residue-selected affine systems and solved integer controls.
4. Formal word dynamics and admissibility: symbolic dynamics, shift spaces, finite histories, itineraries, coding versus realized orbits, finite observation/recognition, inverse limits, automata and reachability where relevant.
5. Arithmetic descent and obstruction mechanisms: local-global compatibility, localization and valuation criteria, lattices and indices, rational-linear versus scalar operators, completions and adelic methods, arithmetic conditions on parametric affine families.
6. Random affine iterations, random products and contraction, invariant and conditional laws, reconstruction and measurable coding, periodic approximation, quantitative rare-event and arithmetic-observation methods; distinguish Haar-typical and rational/periodic questions.
7. Finite harmonic analysis on residue quotients, trace/codifferent and dual lattices, characters and annihilators, lattice markings and changes of presentation; identify proven precedents and actual limits of applicability.
8. Intrinsic or intermediate state-space constructions and prospective state–measure relationships: relevant symbolic extensions, natural extensions, inverse-image constraints, realization spaces, and competing approaches that avoid enlarging the arithmetic domain.
9. Trajectory-independent hitting certificates, arithmetic or affine reachability, semigroup actions, hitting loci and parameter-space geometry of families of dynamical systems. Look for predecessors to these ideas without asserting that an appropriate geometry on Hydra spaces already exists.

Include other lines revealed by the checkout or the literature. For ideas only described in the seminars (e.g. geometry of marked Hydra families and fibers of hitting loci), treat the above descriptions as search briefs, not as new mathematical tasks. For each backlog document explicitly identify the closest relevant predecessors, known results that might subsume its questions, techniques worth remembering, gaps and prior limitations.

### 5.2 Review method and evidentiary standard

- Use the pinned primary sources, existing annotations, scholarly indexes, repositories, books and article databases available to you. Search across terminology, follow backward and forward citation chains where available, and pursue promising adjacent literature. Include historical sources and recent relevant work.
- Maintain an auditable search log recording databases or channels, query families, search dates, useful citation chains, sources assessed, inclusion/exclusion rationale, and access constraints. Avoid redundant query logging when it adds no reproducibility.
- Inspect actual primary-source text for substantive attributions. Verify authors, titles, publication details, version and persistent links. Distinguish full-text inspection, partial inspection, abstract-only evidence, secondary citation, and unverified lead.
- Cite exact theorem, definition, page, section or equation where practical. Compare hypotheses, domains, time orientation, quantifiers, type of conclusion and strength; do not confuse shared vocabulary with equivalent mathematics.
- Where an existing result appears to subsume ours, explain the mathematical relationship. Where it only suggests a possible connection, mark that as a lead. Do not require the literature to corroborate the project's preferred direction.
- Report sources that contradict, narrow, anticipate or simplify our claims. Preserve source-dependent conventions and uncertainty. Do not claim firstness based on a search that found no predecessor.
- Do not fabricate citations, bibliographic fields, access, quotations or verification. Respect source access and redistribution restrictions; use persistent links and limited quotations rather than copying texts into the repo.

Use a coverage-based stopping criterion: assess every major claim family and every backlog item, pursue relevant citation trails until additional searches are mostly redundant or explicit limits intervene, and identify remaining material gaps. A large reference count alone is insufficient. If substantial necessary literature cannot be accessed, report a partial review and the missing work; do not declare comprehensive review complete. Seek a bounded follow-up decision if the scope or resources become impracticable.

### 5.3 Annotated bibliography as an enduring deliverable

Create or extend a coherent source collection under `references/` consistent with existing conventions. Prefer a human-readable annotated bibliography/index with stable source keys, machine-usable BibTeX entries (or the existing equivalent), and linked detailed reading notes for complex sources. Preserve existing source notes and avoid duplicating a second incompatible bibliography.

For each substantively relevant source record:

- Complete verified citation, DOI/arXiv identifier or stable URL, edition/version and access status.
- Mathematical objects, principal relevant definitions and results, with exact locations.
- Hypotheses, domain, scope, limitations and proof techniques.
- Relationship to specific claim IDs, benchmark systems, research directions or backlog documents.
- Assessment: exact or equivalent predecessor; stronger/weaker or partial precedent; methodological resource; contextual reference; or unresolved lead. Justify significant assessments.
- Open questions, unresolved comparisons, and promising citation trails for later investigations.

Organize by useful mathematical themes and cross-reference sources across them. Include a reading order for the researcher, prioritizing the works needed to understand and defend current Crossprime results before moving into future directions. The bibliography must be usable independently of the review report and extensible by future agents and the researcher.

### 5.4 Synthesis and provenance reconciliation

Produce a research review explaining what the literature changes about our understanding. Separate established mathematics, equivalences established by comparison, potential connections, and questions still requiring investigation. Update the historical-provenance dimension of the claim ledger and flag any corrected source interpretation or mathematical claim in the active research base.

Include a claim-to-source and investigation-to-source crosswalk. Do not use discovery of a promising predecessor as permission to execute an investigation or strategically reprioritize the roadmap. Record implications and recommendations for later consideration without adopting them.

## 6. Stage C — Prepare the handoff for the communiqué

Provide a compact, claim-ID-linked dossier for a 3–5 page LaTeX-rendered technical communiqué to Siegel (target five pages of main text, bibliography excluded). Include:

- Exact scope of what Crossprime has established and what remains open.
- The verified converse witness and the key logical gap, with source-attribution qualifications.
- Independently checked forward and pure-period controls, clearly distinguished from Lean results.
- The separation of arithmetic, analytic and symbolic obligations; proposed repairs and their current evidence status.
- The most pertinent prior work, benchmark context, and questions worth raising with Siegel.
- A suggested page budget, essential equations and source references, and likely mathematical objections or clarification requests.

Do not try to fit the whole literature review or investigation backlog into the communiqué. The dossier is preparatory, not the final PDF and not an adversarial seminar substitute. A separate writing/review commission follows acceptance of the consolidation and literature review. The researcher must be able to independently explain, reconstruct and defend the claims; the final research gate cannot be closed by an agent's report alone.

## 7. Expected artifacts and reporting

Use existing project conventions where compatible; the following are suggested destinations for new artifacts, not a mandate to duplicate existing files:

- Updated root README, active research/errata ledger, roadmap and queue in their existing locations, and repaired active references.
- `docs/research/claim-provenance.md` or equivalent linked claim-level ledger.
- `references/annotated-bibliography.md` and a verified bibliography database, with detailed reading notes as warranted.
- `references/literature-search-log.md` or equivalent reproducible search/coverage record.
- `docs/research/literature-review.md` or equivalent lasting synthesis with both claim and investigation coverage.
- `agent_work_product/consolidation-and-literature-review-results.md`: executive findings, changes and their justifications, actual verification, review coverage and limitations, material corrections, unresolved decisions, and communiqué handoff dossier.

Preserve historical reports and investigations. Produce active Markdown cross-links that survive the current directory organization. Report every new, edited or moved file and any broken-link or verification issue. Explain deviations from the proposed layout rather than silently creating parallel authorities.

Close with a gate checklist distinguishing complete, partial, blocked and not authorized work. A successful commission leaves the research base factually reconciled and frozen, every consequential claim and parked investigation covered by the provenance/review machinery, and a defensible source base ready for human review. It does not require finding literature that endorses our ideas.

## 8. Subsequent phases — Explicitly outside this commission

For continuity, record the authorized *plan*, not authorization to execute it:

1. Researcher reviews the consolidation and literature review, requests any required remediation, and accepts the evidence base.
2. Separately commission the five-page LaTeX communiqué and private seminar-preparation material. Render and inspect the PDF; conduct adversarial seminars with the researcher and revise the document as required. Keep unproven and historically uncertain claims qualified. Research remains frozen until the researcher accepts the gate.
3. After reopening, conduct a dedicated advisory evaluation of **every** parked investigation, informed by the completed literature review, verified results and new evidence. Give the investigations independent consideration rather than treating them as background for Tasks 010a–011a. Compare rival research programmes, identify newly exposed dependencies, testable questions and likely value, and recommend which to advance, combine, defer or abandon. Seek researcher authorization before executing any of them.
4. Conduct strategic roadmap/queue reconciliation *after* that evaluation, preserving the baseline and historical IDs. Reassess the proposed next tranche, including whether Tasks 010a–011a and the early 012 diagnostic still earn their place; substantial revision is welcome where supported by evidence.
5. Obtain explicit researcher approval of the next mathematical commission before commencing it.

The project may discover that its strongest opportunities lie somewhere other than the currently nominated tasks. The point of this sequence is to make that discovery possible without conflating new research, historical attribution, mathematical verification, and decisions about what to do next.
