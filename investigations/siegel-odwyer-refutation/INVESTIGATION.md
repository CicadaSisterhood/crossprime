# Commission: Siegel–O'Dwyer almost-boundedness — refutation, salvage, and research frontier

## Mandate

Conduct a research-level investigation of the flaw reported by Maxwell Siegel in his joint work with Rory O'Dwyer on extending Tao's almost-boundedness result to Hydra maps on number rings.

The objective is to leave the research programme in a position to resume mathematical work **exactly where the refutation leaves off**: a precisely localized and independently verified obstruction, a Lean 4 formalization of that obstruction, an audited account of the mathematical infrastructure that survives, an explicit continuation frontier, and concrete connections to work already in the researchbase.

Treat this as a research commission. Produce durable mathematical and computational artifacts, not merely a literature summary or informal critique. A repaired generalization would be welcome if supported by a complete proof; finding one is not a completion prerequisite. Establishing an honest, technically useful frontier is the primary objective.

## 0. Inputs, provenance, and scope

Read the repository's applicable AGENTS.md files and existing research/project conventions. Locate the researchbase, any index or graph of its dependencies, existing Lean 4 projects, and relevant computational tooling. Use actual repository paths and existing definitions rather than inferring them from names.

Primary inputs (located alongside this commission or otherwise supplied by Siobhán):

- Terence Tao, *Almost all orbits of the Collatz map attain almost bounded values*, arXiv:1909.03562v1 (2019).
- The revised arXiv:1909.03562v7 (2026), which includes corrections. Use the version relevant to each citation, reconcile differences, and default to the corrected statement for mathematical comparison.
- Maxwell Siegel and Rory O'Dwyer, *Almost-Boundedness of Collatz-Type Maps on Number Rings via Archimedean Methods*, arXiv:2609.33018v1 (2026).
- Maxwell's technical account of the flaw, to be supplied separately. Its underlying mathematics must be independently checked. Do not assume the nature, location, or logical consequences of the defect in advance.

Maintain a source manifest with filenames, versions, stable identifiers, hashes, and any other researchbase sources used. Distinguish paper statements, Maxwell's account, prior researchbase results, and deductions developed in this commission.

If Maxwell's technical account has not yet been supplied, perform source ingestion, proof mapping, and researchbase reconnaissance. You may record independently discovered suspected issues explicitly as such. Mark the targeted refutation and formalization as awaiting input; do not substitute a guessed defect for Maxwell's actual report. Once the account is present and authorized for AI-assisted analysis, resume from that checkpoint.

Treat unpublished correspondence and unpublished researchbase material as confidential. Do not publish, upload, or send them to external services, contact the authors, or make public repository changes. Work within this investigation directory, except for read-only inspection of the researchbase and use of already-authorized local tooling. Propose integration changes separately; do not silently rewrite existing research.

## 1. Localization and independent reconstruction

Reconstruct the argument at sufficient resolution to locate the first invalid inference in the defective proof path. In particular:

1. State precisely the theorem claimed by Siegel–O'Dwyer, including all hypotheses, domains, density notion, quantifier order, and growth conditions. State the relevant Tao result with comparable precision.
2. Build a crosswalk of proof obligations between the two papers: what is inherited, what is generalized, what is replaced, and what new mathematical assertions the replacement requires. Use section, theorem, lemma, and equation numbers with version and page references. Note where the archimedean approach diverges from Tao's approach.
3. Reconstruct Maxwell's reported defect from the definitions and preceding valid arguments. Identify the exact assertion or inference being challenged, formalize its hypotheses and conclusion, and state precisely why it fails.
4. Classify the defect: a false assertion with a counterexample; a non sequitur; a missing hypothesis; a quantifier or uniformity error; a failure of a construction, limit, or estimate; a circular dependency; or another precisely described category. Do not force the defect into a counterexample if that is not its actual mathematical form.
5. Where applicable, extract the smallest transparent witness, countermodel, or contradiction. Prove that it meets **every** relevant hypothesis and violates the conclusion, including any domain or admissibility conditions. If the gap is an unjustified implication rather than an established false statement, distinguish those possibilities and exhibit the missing proof obligation. Independently test the argument in the original symbols and definitions before abstracting it.
6. Determine whether the defect invalidates one proof, one intermediate proposition, the claimed theorem itself, or a specific stronger claim. An invalid proof alone does not establish falsity of its conclusion. Record any other independently identified issues separately.

Deliver explicit derivations, with no unexplained critical steps. If the account is ambiguous or the reconstruction fails, document the ambiguity, what has been checked, and the smallest question required to resolve it. Preserve conflicting interpretations until evidence resolves them.

**Research gate:** complete independent localization before proposing substantive repairs. A preliminary proof map may be assembled earlier; conjectures must never be presented as established findings.

## 2. Lean 4 formalization of the obstruction (mandatory)

Formalize the actual mathematical witness or argument identified in §1 in Lean 4. Use the researchbase's existing Lean infrastructure and mathlib version if available; otherwise create a self-contained, version-pinned Lake project inside the investigation directory. Keep the proof small enough to understand and maintain, while remaining faithful to the mathematics that fails.

The formalization must:

- Encode the precise challenged proposition, or a mathematically justified reduction of it, with explicit hypotheses and quantifiers. Provide a paper-to-Lean mapping of definitions and assumptions.
- Formalize the actual witness, countermodel, contradictory consequences, or failure of the claimed implication. Where appropriate, prove the witness satisfies all hypotheses, the failure of the conclusion, and the resulting negation of the exact proposition. For nonconstructive or analytic obstructions, formalize the corresponding valid contradiction or logically sufficient obstruction.
- If using a simpler model, prove the transfer/reduction that makes it relevant to the published claim, or explicitly identify the remaining bridge as an open obligation. A counterexample to an unrelated abstraction, a syntactic toy implication, or a strengthened claim is insufficient.
- Distinguish refuting an intermediate assertion from refuting the principal theorem. When the issue is merely a gap without a known counterexample, formalize any verified sub-obstruction and represent the unproved inference as a distinct pending theorem/obligation. Never manufacture a refutation by assuming the negation of the desired conclusion.
- Reuse proven researchbase definitions and lemmas where they are applicable. Record any incompatibilities, and explain any new definitions before introducing them.
- Use no `sorry`, `admit`, custom axioms, or unproved assumptions disguised as hypotheses in any claimed completed refutation. Ordinary mathematical hypotheses appearing in the actual paper remain legitimate. Inspect transitive dependencies for hidden admitted results and report `#print axioms` for the final theorem(s); explain any standard foundational axioms or computational trust assumptions used. Prefer kernel-checkable exact arithmetic and proofs.
- Build and check the project using the pinned toolchain. Record the exact build command, output, toolchain and mathlib revisions, theorem names, and paths. Add a minimal verification command or script that a subsequent researcher can rerun. If computational witness search was used, preserve the search code and independently certify its mathematical output in Lean or by an explicit proof.
- Include readable commentary tying the Lean theorem to the original proof location. Make the obstruction reusable as an independent theorem where mathematically natural.

A completed formalization is a compulsory commission deliverable. If the mathematics or tooling prevents completion, report the commission as **partially complete**, with the exact unproved statements, attempted reductions, compiler output where relevant, and next executable task. Do not claim a proof has been checked unless it actually builds. Do not weaken the mathematical target merely to obtain a green build.

## 3. Dependency audit and salvageability

Construct a directed dependency graph or equivalent explicit ledger of the relevant proof. Track the dependencies of every important definition, lemma, estimate, proposition, and theorem in the affected proof path, making any implicit assumptions visible.

For each node assign a status with evidence:

- **Verified independently** — proof checked in the present investigation, with its assumptions recorded.
- **Inherited / externally established** — cited and applicable under verified hypotheses, but not independently reproved here.
- **Conditional** — valid if specified still-unproved claims hold.
- **Invalid / refuted** — evidence of an actual error or counterexample.
- **Unsupported / affected** — depends on a failed or unverified obligation, with no independent proof established.
- **Open / unchecked** — not yet audited.

Identify the transitive downstream impact of the defect, as well as independent branches and side results that remain usable. Where a proposition has alternate proofs, distinguish failure of the original proof path from the proposition's truth. Avoid blanket invalidation of results solely because they appear in the same paper.

Extract a **salvaged mathematical toolkit**: clean reusable statements with exact assumptions, proofs or references and verification status. Identify the last fully supported assertions on each affected proof branch and the first genuinely open obligation(s) needed to continue.

Deliver a dependency artifact that is machine-readable (e.g. JSON or an existing researchbase format) and a human-readable mathematical ledger. Ensure every edge and status is traceable to the source or a checked derivation.

## 4. Repairability and structural significance

After localization, investigate plausible routes beyond the defect.

### A. Repair and partial theorems

Explore, where mathematically justified:

- Whether the failed assertion becomes valid under additional hypotheses; determine why these hypotheses matter and whether they are necessary or sufficient.
- Restricted Hydra families, number fields, selection ideals, branch maps, admissibility conditions, or dynamical regimes admitting a replacement argument.
- Alternative lemmas, bounds, transport mechanisms, or proof strategies drawn from Tao's original argument or the researchbase.
- Weaker conclusions that follow from the surviving structure, with their density notion and quantifiers made explicit.
- Whether the obstruction disappears in the classical Collatz specialization or exposes a more general limitation.

For each candidate record its precise statement, dependency delta, existing evidence, proof or counterexamples, and the first unresolved obligation. Test nontrivial candidate statements adversarially before elevating them to proposed theorems. Separate rigorous partial results from experiments, heuristics and conjectures.

### B. Structural analysis

Investigate what the defect teaches about the underlying arithmetic dynamics. Determine which features of the generalized systems are essential to the obstruction and which are incidental to the failed proof. Where appropriate, seek a reusable obstruction theorem, a family of counterexamples, sharpness examples, or a criterion characterizing situations in which the relevant transfer or estimate can hold.

Consider arithmetic constraints, realizability of symbolic trajectories, independence or mixing assumptions, valuations across selecting and auxiliary primes, and archimedean versus non-archimedean transfer only where the mathematics makes these relevant. Treat these as lines of inquiry; do not presuppose their involvement.

Prioritize insights that remain valuable even if the original theorem is irreparable. Preserve informative negative results and failed approaches.

## 5. Specific, bidirectional overlaps with the researchbase

Search the actual researchbase thoroughly enough to establish meaningful connections, using its terminology and dependency structure. Existing investigations into Hydra maps, numen formalisms, admissibility, cross-prime phenomena, selection ideals, symbolic rigidity, and realizability are starting points, not an exhaustive search list.

Investigate both directions:

- **Researchbase → obstruction:** existing lemmas, proof techniques, formalizations, counterexamples, computational tools, or constructions that could verify, characterize, circumvent, or repair this specific defect.
- **Obstruction → researchbase:** existing claims that may be weakened, refuted, strengthened, newly motivated, or made more tractable by the obstruction or surviving machinery.

For every substantive overlap supply:

- Exact source note/file path and heading, theorem, lemma, definition, or stable identifier; include line/section references or a repository revision when possible.
- Exact statement and status of the researchbase result and exact corresponding assertion in the papers or refutation.
- The mathematical bridge: a mapping of objects, hypotheses, domains, notation, and relevant dependencies. Show a derivation or explicit proposed proof obligation.
- Direction of relevance, verification status, qualifications, and the next concrete mathematical action.

Distinguish established overlap, plausible conjectural overlap, and superficial analogy. Reject keyword-only associations. Audit the preconditions of any tool or lemma before importing it into the proof. Flag existing researchbase work that conflicts with the new result, even when the conflict is inconvenient.

Deliver a cross-reference report suitable for later ingestion, with proposed links, new questions and dependencies following the researchbase's actual conventions. Include a prioritized shortlist of follow-up investigations. Do not auto-integrate anything into the main researchbase during this commission.

## 6. Computational evidence and reproducibility

Use computational experiments when they can discriminate among mathematical hypotheses or help find a witness. Reuse established infrastructure where practical; prefer exact arithmetic and deterministic, recorded inputs, execution commands, seeds and finite search bounds. Explicitly separate numerical evidence from proof.

Preserve source code, test data, outputs, and verification commands in the investigation directory. Record negative searches and their scope. Avoid expansive experiments that do not advance an identified proof obligation. If a computation uncovers a discrepancy, investigate the implementation and the mathematical interpretation before attributing it to the paper.

## 7. Deliverables and end-state

Save the following artifacts inside this investigation directory (adapt paths to existing conventions, maintaining the separation of purposes):

- `REPORT.md` — technical overview, precise diagnosis, verified refutation, scope of impact, strongest defensible conclusions, and links to evidence.
- `PROOF_CROSSWALK.md` — Tao/Siegel–O'Dwyer proof correspondence and exact source references.
- `OBSTRUCTION.md` — standalone mathematical statement, complete human-readable derivation or precisely identified gap, witness and hypotheses, proof-to-Lean mapping, and limitations.
- `lean/` (or compatible local project) — checked formalization, pinned dependencies, verification instructions, theorem names, and build evidence.
- `DEPENDENCY_AUDIT.md` and machine-readable dependency ledger — status and impact analysis plus salvaged statements.
- `REPAIR_AND_STRUCTURE.md` — candidate routes, proven partial results, structural obstructions, and failed approaches.
- `RESEARCHBASE_INTERSECTIONS.md` — specific bidirectional overlaps, exact references, and proposed researchbase links/tasks.
- `experiments/` — reproducible code and results where used.
- `SOURCES.md` — source versions, provenance, confidentiality status, and researchbase references.
- `FRONTIER.md` — the authoritative handoff for resuming the research.

### Required content of FRONTIER.md

The continuation frontier is the central success criterion. Make it self-contained enough for a mathematically competent successor to begin substantive work with no need to rediscover the failure:

1. Identify the exact refuted proposition or unjustified inference, its source location, and the verified Lean theorem(s) or outstanding formalization obligations.
2. State the last proven result(s) immediately upstream of the failure, with complete assumptions, definitions, and references. If the proof has parallel branches, give the frontier of each affected branch.
3. State the minimally sufficient replacement obligation(s) that would restore the original proof under specified assumptions. Distinguish a sufficient bridge from a necessary condition; prove necessity only where established.
4. Give the strongest surviving unconditional results and any precise conditional theorems.
5. Identify whether the target theorem remains open, has been narrowed, has itself been disproved, or is unresolved in this investigation; provide evidence for the classification.
6. Specify the most promising next research tasks in order. Each must have a concrete mathematical target, known assumptions, prerequisites, candidate approaches, a discriminating test or proof obligation, and explicit criteria for completion or abandonment. Link applicable researchbase items.
7. List blockers, failed approaches, uncertainties, formalization gaps, and exactly how to rerun relevant computations or Lean checks.
8. Provide a concise briefing suitable for discussing the result privately with Maxwell: what has been independently confirmed, what survives, what remains uncertain, and the specific questions worth discussing with him. Do not compose or send correspondence automatically.

## 8. Quality gates

Before declaring this commission complete, verify:

- The source versions are pinned and all important claims have traceable references.
- Maxwell's actual reported flaw has been independently reconstructed; the exact failure and its logical reach are established.
- The Lean 4 artifact has been built, and its verified theorem corresponds to the actual mathematical obstruction. Any residual formalization gaps are explicitly classified rather than hidden.
- The dependency audit separates surviving mathematics from contaminated and unverified claims.
- Repair candidates and structural observations have precise mathematical content with honest proof status.
- Researchbase intersections cite existing artifacts and explain the technical connection in both directions.
- FRONTIER.md exposes an explicit starting point for further work, including the next open obligations and reproducible verification commands.

Use research-level mathematical language. Prefer explicit definitions, quantifiers, proofs, counterexamples, and dependency information over pedagogical analogies. Keep notation consistent or make conversions explicit.

Maintain an investigation log and update deliverables as findings emerge. At the end, report the actual completion status of each deliverable and the frontier, including limitations and blockers. The standard for success is reliable, actionable mathematics that can be continued immediately from the precise point of failure.
