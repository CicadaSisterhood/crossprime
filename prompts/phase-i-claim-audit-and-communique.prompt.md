# Commission: Phase I — Claim audit, technical communiqué, and preparation for mathematical scrutiny

Crossprime · 22 December 2026 · Research readiness  
Proposed repository location: `prompts/phase-i-claim-audit-and-communique.prompt.md`

## 1. Mandate and authorization

The researcher approves a claim-oriented Phase I commission following the post-Milestone I consolidation and literature review. The broad seminar sequence is suspended. Maxwell C. Siegel has entered into communication with the researcher, and preparation for substantive mathematical dialogue now takes priority.

Produce a rigorous, accessible account of Crossprime's work suitable for discussion with mathematicians, together with the technical evidence and preparation material needed for the researcher to defend that account. The original plan for a five-page communiqué centered on counterexamples to Siegel's theorem is superseded by a programme-wide communiqué of approximately the same length.

Crossprime began as a Lean formalization of aspects of Siegel's mathematics. It now also investigates the validity and scope of his hypotheses, arithmetic–analytic correspondence and its obstructions, and independent applications of cross-prime analysis in arithmetic dynamics. The document should accurately convey that evolution, acknowledge the research programme's intellectual starting point, and leave room for substantive input and collaboration.

**This is a bounded verification, synthesis, and writing commission.** The researcher authorizes the audit and document preparation described below, including necessary source-driven corrections to active documentation. The freeze continues for new mathematical research, exploratory investigations, and implementation work outside this scope. Do not initiate Phase II or later phases.

Do not take the author's intentions, agreement with our formalization, or willingness to collaborate for granted. If the researcher supplies correspondence or clarifications from Siegel, incorporate them into the private audit with appropriate attribution and access restrictions. If unavailable, identify the outstanding questions and proceed conditionally on what can be established from published sources. Do not reproduce private correspondence in public-facing documents or the repository without express authorization.

## 2. Establish the current evidence base

Read applicable repository instructions, including any `AGENTS.md`. Record the actual checkout revision, working-tree status, and relevant toolchain. The latest revision examined in planning was `348d356e539c557e246639773f494ca1fcc60416`; use the researcher's actual checkout if it is newer. Preserve unrelated local changes.

Begin with:

- `README.md`, `docs/research/roadmap.md`, `docs/research/task-queue.md`.
- `docs/research/claim-provenance.md`, `docs/research/literature-review.md`, `docs/research/hydra-formalism-review.md`, `docs/research/correspondence-after-task009.md`, and the benchmark documentation.
- `agent_work_product/consolidation-and-literature-review-results.md`, particularly its gate checklist and prior communiqué dossier. Reuse its evidence while replacing its proposed counterexample-centered document structure.
- `agent_work_product/post-task009-reconciliation-results.md`, `agent_work_product/Task006a-009-results.md`, earlier task reports and their commissions.
- Relevant Lean declarations in `Crossprime/`, especially Task 001's factorization conclusions, the Task 003 function-field results, and `Crossprime/Converse/Conclusion.lean` and dependencies; existing scripts and transcripts in `checks/`.
- `references/annotated-bibliography.md`, `references/crossprime.bib`, `references/literature-search-log.md`, and relevant primary sources.
- The report currently titled `docs/research/Open problems within reach of Crossprime`.
- The more recent investigations `integral-wrong-values.md`, `numen-bernstein-transport.md`, and `bruhat-tits-buildings-connection.md` under `investigations/backlog/`. Locate any additional seminar deductions and the localization/family brief if present. Missing or uncommitted material should be identified explicitly. Consult other backlog material insofar as it bears on the claims or programme overview.

Read Siegel's pinned arXiv:2601.17030v5 source and relevant earlier versions or antecedents identified by the prior review. Check for subsequent versions, corrections and author-provided clarifications where accessible. Do not silently substitute a later version for the historical target. If the exact relevant primary source is unavailable, record the gap and avoid definitive assertions about its contents.

The consolidated literature review is the baseline. Additional literature work in this commission should be targeted to claims actually used or evaluated for the communiqué. A second comprehensive literature review and exhaustive evaluation of every backlog investigation are deferred.

## 3. Adopted roadmap and boundaries

Preserve historical task IDs and the decisions adopted after Seminars I–V.

- **Milestone I remains complete for the two named formal readings** of the converse of Theorem 6.1 (specified witnessing place and existential witnessing place). The formal result is distinct from the question of whether either reading captures Siegel's intended statement. Record any new source or author clarification without retroactively altering the theorem that was checked.
- **Milestone II remains open:** an explicitly scoped repaired correspondence with both visibility and admissibility, appropriate symbolic rigidity, and verified benchmark validation. Independent applications of repaired correspondence are subsequent research objectives associated with Task 012.
- Retain the two permeable superstreams: arithmetic–analytic correspondence / obstruction theory, and general Hydra theory.
- Tasks 010a–011a, any early Task 012 diagnostic, and all alternatives remain provisional. Their priority will be reconsidered after dedicated portfolio evaluation.
- Quantitative wrong-value recognition remains a promising correspondence-related direction. Reconstruction, periodic-word measures, intrinsic states, state–measure duality, geometric families and related investigations retain their independently motivated status. No general duality, natural state space, building-based realization, or classification is presumed established.

The post-seminar sequence is:

1. **Phase I (this commission):** claim audit, broad communiqué, and targeted preparation. Researcher acceptance and targeted adversarial discussion follow delivery.
2. **Phase II:** independently evaluate the complete investigation portfolio and competing opportunities, including the open-problems survey; undertake strategic roadmap and queue reconciliation only after that evaluation.
3. **Phase III:** if authorized following Phase II, conduct an independent mathematical and literature audit of the candidate answers to Weitzer's Question 14, pursue necessary intermediate results, and establish the strongest defensible theorems.
4. **Phase IV:** contingent on Phase III, formalize as appropriate, prepare a manuscript, conduct adversarial review, and consider submission and collaboration. The end-of-January 2027 preprint objective is provisional.
5. **Phase V:** resume the broader programme using the reconciled roadmap, including Siegel-adjacent research as appropriate.

Question 14 is the researcher's presently preferred first independent publication opportunity. Phase II remains a genuine comparative evaluation. Do not predetermine its conclusion or turn this preference into a task dependency.

## 4. Stage A — Claim-oriented technical audit

### 4.1 Select the claims

Construct a finite list of the substantial claims that the communiqué might make, and audit their prerequisites. Organize around the following core material. Include adjacent results only where needed for intelligibility, evidence, or a responsible account of the programme.

**A. Formal mathematical contributions and their source relationship**

- Task 001: the precise simultaneous scalar–isometry factorization/similarity criterion; the verified number-field obstruction and the exact relationship to the proposition in Siegel's source. Distinguish the general rational-linear setting, permitted local actions and coordinate changes, and any narrower source assumptions. Report the limits of the verified refutation.
- Task 009: both formal readings of the converse of Theorem 6.1. State the field, selector, integral domain, branch maps, width and seed conventions, witnessing place, convergence quantifiers, rational code, global endpoint, and no-positive-return condition precisely. Explain the exterior-reentry mechanism and why an expanding upper operator norm alone does not exclude it. Check actual numerical identities against the proof and source.
- Corrected forward and pure-period converse paper controls: distinguish the withdrawn original example (W01) from the corrected and additional controls (consult the actual ledger IDs). Include only the strongest illustrative controls justified by the evidence. Verify the all-zero visibility issue separately from the wrong-value issue.
- Check whether source text or author clarification changes the applicability, interpretation, or presentation of any example. Preserve the independent mathematical statements even if their relationship to a published proposition changes.

**B. Mathematical understanding gained**

- The separation of the two correspondence directions: visibility of genuine arithmetic cycles through analytic coding, and arithmetic admissibility/recovery of formal histories.
- Exact local selection, backward integrality/exterior invariance, lattice inverse-image indices and the distinction between upper operator norm and minimum expansion. Explain what these sufficient conditions establish and which reachability/analytic-extraction/rigidity obligations remain.
- Quantitative obstruction direction: verify the existing finite-word wrong-value diagnostic and its hypotheses if used, including the distinction between seed frequencies, wrong itineraries, wrong endpoints and isolated cycle-closing seeds.
- Numen–Bernstein periodic transport: if included, check the existing paper deductions, including the direction and order of inverse compositions, reversal and rotation, rational witnesses, all-zero case, and the admissible-prefix hypothesis. Do not assert a general map between completions or a proof of rational periodicity.
- Other seminar deductions or existing finite observations only where they support selected claims. Keep conditions and limitations attached to the statements they qualify.

**C. Independent applications and future programme**

- Task 003's function-field Collatz map and convergence proof, including the lexicographic descent, classification and precise scope of the verified declarations. Establish the literature attribution. This is a useful independent application and benchmark; do not claim discovery of the known convergence theorem, or a numen proof where the actual proof uses independent descent.
- Weitzer's Question 14: identify the exact problem, version, and proposed meaning of the integer-preserving condition from the primary source if accessible. Summarize the existing candidate positive construction and complementary finite rational-polynomial obstruction, explicitly as results awaiting a dedicated audit and priority search. The proposed extension to arbitrary polynomial coefficients is an open line of investigation. Verify only the necessary source attribution and status for accurate reporting; do not commission a new proof campaign here.
- Other prospective directions, including Question 6, the localization/direct-system idea if present, trajectory-independent hitting certificates, and geometric or measure-theoretic approaches. Select the smallest set that communicates the programme's breadth and coherent direction. Indicate the status of each. Avoid placing every backlog item in the five-page document.

### 4.2 Raise the evidentiary standard for every communicated claim

For each selected claim, produce a precise theorem or proposition statement, its assumptions and conclusion, an explanation of its mathematical mechanism, and its evidence trail. Verify source hypotheses and conventions rather than relying on shared terminology. Track local versus global assertions, fields and embeddings, word order and width, branch selection and exactness, invariance, convergence, and positive return separately.

Rerun existing relevant Lean audits using the repository's documented toolchain, as feasible; prefer all four existing checks (`task001.sh`, `task002.sh`, `task003.sh`, `task009.sh`). Record exact commands, revision, dependencies, exit status, theorem/axiom reports, warnings, and reproducibility constraints. Distinguish a fresh run from a previously recorded transcript. Do not change a mathematical theorem, introduce a new formalization, modify a proof to make a stronger statement appear verified, or claim that a theorem's Lean verification validates its correspondence with the intended paper statement. If a check fails, investigate within the verification scope and report the consequence before promoting the affected claim.

Check the relevant paper deductions independently by reconstructing the arguments; retain explicit hypotheses and pinpoint any unsupported inference. Record computations with exact inputs, method and results; numerical checks alone cannot establish a universal statement.

Separate, at claim level:

- Mathematical validity and precise scope.
- Kernel verification, audited paper proof, computation, or conjectural/proposed status.
- Faithfulness to a particular source statement or authorial clarification.
- Literature precedent, novelty assessment, and unresolved attribution.
- Human/agent provenance where recoverable; mark uncertainty instead of assigning authorship speculatively.

Use the existing claim ledger and stable IDs. Supplement or correct it only where this commission generates justified changes. Preserve historical reports and prior commissions as historical records. Do not treat missing evidence as a negative result, or an unsuccessful novelty search as evidence of priority.

### 4.3 Technical audit deliverable

Produce `agent_work_product/phase-i-claim-audit-and-communique-results.md` as a self-contained technical report and handoff. Include:

1. Revision, working-tree and toolchain record; audited sources and access limitations.
2. Claim-selection rationale, including significant excluded claims and why they were excluded.
3. Claim-by-claim evidence table, linking to declarations, exact source locations, proof checks, ledger IDs and necessary qualifications. Give enough detail to reproduce the principal arguments.
4. A source-to-formal-statement crosswalk for the claims about Siegel. If multiple readings remain live, explain each and which statements address it.
5. Explicit corrections, mathematical problems discovered, unresolved questions, and their impact on the communiqué.
6. A record of fresh verification results, targeted literature work, remaining historical/novelty gaps, and the difference between publication-ready claims and promising leads.
7. Deliverable paths, reproducibility commands, changed-file manifest, and a Phase I completion checklist.

If a material flaw affects a headline claim, omit or downgrade it in the communiqué, document it precisely, and bring it to the researcher's attention. If no responsible communiqué can be produced without settling new mathematical work or unavailable source questions, stop that portion of the commission and request a decision. The researcher's desired narrative does not determine what the evidence establishes.

## 5. Stage B — Crossprime technical communiqué

### 5.1 Audience and purpose

Prepare a **standalone research communiqué of approximately five pages (target 4–5 pages of main text, bibliography excluded)**, typeset in LaTeX and rendered to PDF.

Write for a mathematically mature reader familiar with algebra or arithmetic dynamics who need not know the repository, Crossprime's internal task numbers, or the Hydra/numen terminology. The document should be suitable for the researcher's review before optional circulation to Siegel or other mathematicians. Address a general mathematical audience. Use precise, collegial language and a restrained research register.

The communiqué should make the mathematical questions, principal established findings, significance of the distinctions discovered, and plausible next steps legible as a coherent whole. Reuse the best evidence from the previous communiqué dossier while broadening the scope. Define notation and necessary hypotheses before using them; explain why the examples establish the stated conclusions. Distinguish analytic and arithmetic constructions sharply for a first-time reader.

### 5.2 Suggested narrative (adjust after the audit)

The following is a proposed allocation of the scarce page budget. Adapt it to the strongest defensible account and record significant editorial choices in the handoff.

1. **Motivation and framework (roughly one page).** Introduce residue-selected affine dynamics, numen coding, selecting and auxiliary places, and Crossprime's evolution from formalization to mathematical investigation. Give the reader a concrete example and the central question of symbolic–arithmetic correspondence.
2. **Verified foundational results and their limits (roughly one to one-and-a-half pages).** Present the simultaneous-factorization criterion/obstruction and the principal converse witness with sufficient precision to understand its mechanism. State exact formal readings and remaining interpretive questions. Clearly identify what the Lean proofs establish. If justified and space permits, use the corrected forward pathology to show the independent visibility issue.
3. **Towards an obstruction theory (roughly one page).** Explain visibility versus admissibility, the role of contraction/expansion and exterior re-entry, and the local lattice/descent criteria or verified finite-word diagnostics that support a programme of repair. Identify the missing analytic and symbolic obligations; avoid presenting a universal correspondence theorem.
4. **Independent applications and next mathematical questions (roughly one page).** Include the established function-field result and its attribution. Describe the promising Question 14 existence/obstruction pair at proposal-level precision, along with a judicious selection of other directions (e.g. symbolic transport or arithmetic realizations). State what remains before publication and invite mathematical input on the appropriate questions.
5. **Closing perspective and references.** Make the programme's mathematical coherence clear and acknowledge its origin in Siegel's work without implying authorial agreement, a jointly developed result, or any commitment to collaborate.

The strongest counterexample may justify a relatively large fraction of the document. Aim for an intelligible balance across the programme rather than a comprehensive catalog of counterexamples, task history or speculative investigations.

### 5.3 Editorial and citation requirements

- Use a concise common mathematical vocabulary and consistent symbols throughout. Explain the relevant completions and distinguish a global witness from its images.
- State and prove enough of the key claims for a reader to understand why they hold. A theorem statement, a decisive calculation and a short proof sketch can be appropriate when accompanied by sufficient evidence and qualifications. Provide stable references to longer proofs and the public repository where appropriate. Internal claim IDs may be used in the supporting private audit.
- Cite primary literature by persistent references, exact versions and relevant sections or theorem numbers where practical. Use verified bibliography keys or extend the existing bibliography carefully. No fabricated citations, novelty claims, or assumed source access.
- Acknowledge independently known results and the researcher/AI-assisted verification process accurately, concisely and transparently. Do not make unsupported priority or individual authorship claims.
- Treat the Question 14 material as prospective research unless separately authorized and actually established. Do not include purported completed new solutions, a claimed unsolved status without sufficient literature evidence, or the unverified general-polynomial extension as a theorem.
- Clearly distinguish facts, paper deductions and open questions in prose. Use a tone suitable for constructive source clarification and collaboration.
- Author the document for review; no private exchange or personal detail is to appear without permission. Do not circulate, submit, email, contact researchers, post a preprint, or release any material externally.

### 5.4 Files and rendering

Use existing project conventions if present. Otherwise create a dedicated source folder, suggested `docs/research/communique/`, containing:

- `crossprime-communique.tex` (and necessary local source dependencies).
- `crossprime-communique.pdf` (the rendered draft).
- A small README or equivalent reproducible build instructions identifying the compilation command, engine, bibliography input and output path, with any dependencies.

Prefer the existing verified BibTeX collection or a reproducible, appropriately scoped subset; keep the references aligned with the source index. Use ordinary, accessible mathematical typesetting.

Build the LaTeX source and inspect the actual rendered PDF. Confirm that the main text is within the specified budget, references resolve, displayed equations fit, figures (if any) are legible and mathematically correct, fonts/encoding work, internal cross-references resolve, and no unintended overfull material, clipped notation, broken URLs or troublesome page breaks impair reading. Fix any such problems and rebuild. Record the final page count and how the bibliography is counted. If TeX is unavailable, document attempts and blockers; a TeX source alone does not satisfy the rendering requirement. Respect repository conventions regarding generated artifacts. If the PDF is excluded from version control, provide it separately to the researcher at a reproducible local path.

## 6. Stage C — Researcher preparation and targeted adversarial seminar plan

Produce a companion study guide, suggested `docs/research/communique/researcher-preparation.md`. This is private preparation material; avoid sensitive content and make its audience explicit. The researcher is mathematically trained and participating actively in the mathematics, so assume graduate-level fluency with appropriate reminders of notation or specific background as needed.

The preparation should enable the researcher to explain each included mathematical result from memory, reconstruct the key proof steps, articulate the assumptions that matter, and respond intelligently to a skeptical expert. Focus on claims actually in the communiqué, plus their immediate dependencies and nearest plausible objections.

Include:

- A short oral overview (about two minutes) and a longer seminar-length outline (about 10–15 minutes) of the entire programme.
- A compact claim sheet: exact proposition, intuition, proof mechanism, key calculation, hypothesis-sensitive steps, counterexample or limitation, source and verification status.
- A prioritized reading list tied to exact claims and passages, with necessary prerequisites and a short list of lower-priority deferred reading.
- An ordered set of adversarial mini-seminars or question clusters. Cover theorem translation and quantifiers; field/selector/branch hypotheses; norm and lattice reasoning; convergence and word order; the two correspondence directions; literature novelty and authorship; function-field benchmark; and the status and limits of independent research proposals insofar as relevant to the text.
- Concrete chalkboard exercises and expert objections with separate model answers or solution sketches. Flag questions that require the researcher to say that an issue remains unresolved. Include plausible alternative readings of the source and how they would change the strength of any attribution.
- A short list of constructive questions for potential dialogue with Siegel, grounded in the evidence and any authorized clarifications; keep these separate from conclusions about his position.
- A mastery checklist defining which explanations and proofs the researcher should be able to give without relying upon the agent.

Do not execute the interactive seminars, simulate the researcher's performance, or certify her readiness. The researcher and seminar assistant will conduct that review after delivery. Avoid restoring the expansive prior seminar queue as a gate requirement; prospective material without bearing on the communiqué is for later study.

## 7. Stage D — Minimal records and gate maintenance

Make appropriate narrow updates to the active README, roadmap, queue, claim ledger or source index if necessary to accurately reflect the authorized Phase I work and the revised post-seminar sequence above. Clarify the existing ambiguous wording about the research gate: the freeze remains active for work outside this commission. Distinguish delivered drafts, claims actually audited, and researcher acceptance still pending. Record the exact dispositions in the technical report.

Preserve historical task IDs, prior baseline revision and reports. Do not conduct a strategic roadmap reconciliation, assign new task IDs for future research, reorder parked investigations, or adopt competing Task 010–012 proposals. Phase II will address those decisions. Avoid nonessential cleanup or rewriting existing documentation for style.

Do not commit or push, modify Git history, open issues or pull requests, contact anyone, or publish anything without separate authorization. The researcher will inspect all changes and decide how to incorporate them. Respect any existing uncommitted work and repository instructions.

## 8. Completion criteria and stopping rule

The commission is complete for agent delivery when:

- [ ] The technical audit identifies every consequential communicated claim, its precise scope, source relationship, verification evidence and limitations.
- [ ] Principal Lean checks are freshly rerun or their blockers explicitly documented, and prior transcripts are identified accurately.
- [ ] The source comparison is as complete as the available primary texts and authorized clarifications permit; unresolved interpretations are visible.
- [ ] The communiqué is an accurate programme-wide account, matches the agreed audience and length, and has a verified rendered PDF with reproducible LaTeX source.
- [ ] The preparation guide and targeted adversarial seminar plan track the actual document and distinguish proved claims from proposals.
- [ ] Active records accurately preserve the evidence baseline, provisional research priorities, and freeze status.
- [ ] The results report identifies material blockers, editorial decisions, all delivered files, and the decisions needed from the researcher.

A complete agent delivery is **not** acceptance of the mathematical claims, authorization to circulate the communiqué, or release of the freeze. Those decisions require the researcher's review and targeted adversarial preparation, with revisions where necessary. Report any unmet criterion explicitly.

Stop after delivering these artifacts and a concise handoff. Do not begin Phase II, solve Weitzer's questions, pursue an extension of a candidate theorem, conduct the portfolio evaluation, implement new mathematical machinery, or proceed to publication. Record interesting new questions encountered during the work as deferred notes, with their provenance and minimal context.

The next action after acceptance will be a separate commission for Phase II, unless the researcher explicitly changes priorities in light of new evidence or communication.
