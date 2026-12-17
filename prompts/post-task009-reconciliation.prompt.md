# Commission for a post-Task 009 research reconciliation

Work from the current Crossprime checkout. Conduct a read-only review of the research program after Tasks 006a–009. Return one Markdown report in your response. Leave tracked files, planning documents, work queue and Git state unchanged. Temporary calculations and checks outside the checkout are welcome. Do not implement the next tranche.

## Decision we need

What should Crossprime investigate next, in what order, and what evidence would change that recommendation? Task 004 found a path across existing queue boundaries. Look for another such opportunity, but retain the current plan where it still earns its place. You are free to reject the seminar's proposed organization.

## Establish the evidence

Read `AGENTS.md` and record the revision. Locate the current README, roadmap, queue, Hydra review or successor ledger, bibliography and source manifest. Trace Task 004, the 006a–009 commission and results into `Crossprime/Converse/Conclusion.lean`, its dependencies and `checks/Task009.lean`. Inspect earlier results, the function-field benchmark and the lattice investigation where they affect your recommendations. Follow renamed files and flag stale links.

Read these notes together under `docs/research/`.

- `correspondence-after-task009.md`
- `intrinsic-state-spaces.md`
- `state-measure-duality.md`
- `periodic-word-measures.md`

Treat the notes as proposals subject to correction. Compare with Siegel, arXiv:2601.17030v5, especially §§3, 5–7, Lemma 6.1 and Theorem 6.1. Prefer the pinned local source. Identify the version actually inspected and distinguish unavailable evidence from a negative finding. Give paths, declarations, page or equation references for consequential claims. Distinguish builds you ran from reported checks. Use the project's existing verification practice if rerunning checks is useful and available.

## Questions to pursue

1. **What has closed?** Compare the Lean targets with v5, including prime and place quantifiers, operator domains, word width, zero codes, rational inputs, limit interpretation and positive return. Separate the human specialization argument from formal results. Identify documentation and ledger changes warranted now.
2. **Which counterexamples survive scrutiny?** Recalculate Task 004's zero-label pair on $(1,1)$ and audit the proposed correction independently. Check exact integrality on every residue class, properness, centeredness, local bounds, actual cycle and exclusion of rational codes at every claimed place. Audit E06 separately. Distinguish pure periodicity, eventual periodicity, common linear parts and common contraction. A label mismatch alone proves no nonreturn.
3. **Which repairs buy the most?** Test the inverse-image argument, determinant/index criterion, scalar localization, analytic extraction of a global tail, and all-width forward recovery. Look for redundant hypotheses, counterexamples to necessity, and distinctions between a single prime ideal and a full rational-prime component. Identify the cheapest decisive proof or disproof.
4. **Can states and measures inform one another?** Challenge the need for an intermediate ring or any enlarged space. Compare raw histories with restricted histories. Check time orientation, attainable fibers, local versus global lifts, the conditional-law calculation and the finite observation test. Decide whether any proposed duality says more than ordinary pushforward pairing. Specify a falsifiable claim or explain what is missing. Preserve exceptional codes when discussing almost-everywhere results.
5. **What cuts across the queue?** Consider corrected correspondence, intrinsic states and arithmetic measures as provisional streams. Look for competing decompositions and dependencies involving distortion, marked lattices, Fourier analysis and solved examples. Explain which earlier tasks retain independent value. Avoid forcing a common framework before it resolves a concrete problem.

Prioritize consequential findings. Give short derivations or explicit witnesses for corrections. Mark unresolved issues plainly rather than attempting to settle an entire research program in one review.

## Return a decision document

- Open with the recommended next commission and the strongest reason to choose it over its nearest alternative.
- Give a compact evidence ledger separating Lean results, source interpretations, checked paper deductions, computations, conjectures and open decisions.
- Map current queue IDs to retain, revise, merge, defer or close, with reasons and prerequisites. Preserve historical numbering and identify any unassigned work.
- Propose a revised roadmap with dependencies, parallel opportunities and decision points. Include a credible alternative if the central hypothesis fails.
- Specify the first bounded tranche in enough detail to commission separately. Give mathematical targets and quantifiers, reusable declarations, test cases, verification steps, explicit exclusions, stopping criteria and expected deliverables. Distinguish human review from Lean work and exploratory calculations.
- End with unresolved choices that genuinely require the researcher. Include any finding that materially changes the framing, even if it falls outside the questions above.

The report is advisory. No roadmap revision, implementation or claim of novelty is authorized by this commission.
