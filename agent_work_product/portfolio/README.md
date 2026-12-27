# Backlog portfolio · 26 December 2026

**Decision.** Pursue rational digit recognition and random lattice equations as independent questions first. The most reusable result for the existing programme is a precise digit recovery test for vector affine series. Keep it here pending separate review. No change to a theorem, queue, ledger or research gate is proposed as an immediate action.

This is the researcher's bounded all-backlog commission at base 21f304d. It covers the ten top-level [briefs](../../investigations/backlog/) and the ground-field supplement. The commission emphasized applications outside the programme, connections, isolation and preservation of negative results. I chose paper arguments and small exact experiments, respected the width-two stopping rules, and treated the separately gated hitting project as reconciliation only. This report is independent of the Phase I acceptance decision. All new results are agent-derived informal deductions unless identified as finite checks or attributed to earlier material. No claim of priority, Lean verification or implication for the classical Collatz conjecture is made.

## Results and limits

| Investigation | Finding | What remains open |
|---|---|---|
| [Numen equations](ground.md) | For a finite family with a common denominator and expanding signed powers of a single prime in the numerators, rationality is equivalent to eventual periodicity under either digit separation or the specified residue selection. In the second case the denominator bounds the preperiod. | Multiple numerator primes can defeat the denominator bound. General computable streams already preclude a total rationality decider in the binary control. |
| [State spaces and measure duality](states.md) | For Task 009 the first differing bit at index $r$ gives endpoint distance $3^{-r-1}$. Ball masses recover arbitrary stream laws. Shifted states can resolve collisions in other formal systems. | An endpoint at 3 can encode a history perfectly while its first predecessor fails integrality at 2. Separation alone does not realize all abstract observation states. |
| [Hydraspace metrics and measures](parameters.md) | For a random local branch with exact selection, the fixed-target predecessor probability depends only on dimension and selector rank modulo the prime. For free integer coefficient boxes, a fixed target has a predecessor with limiting probability zero. | Centered rules require separate analysis. There is no inferred distribution on equivalence classes. |
| [Elementary families](families.md) | An odd-parameter family has contracting formal blocks and a missed integral endpoint. Adding a prefix yields a point with a predecessor and still no positive return. Absolute parameter distinguishes integral label-preserving conjugacy classes. | Rational branch conjugacy identifies these parameters. No general classification. |
| [Wrong values](wrong.md) | For C05 and W03 the full short-word seed tables coincide. The unique formal 10 fixed points differ in global integrality. | Seed frequency cannot settle the closing equation. |
| [Periodic words](laws.md) | Exactly one of $2^k$ words gives a fully selected integral cycle in either matched model. In W02 exactly one word fails strict contraction, and a neutral direction carries a genuine cycle. | These are different events. The norm moment bound gives no stronger all-width criterion than checking the individual bounds. |
| [Numen and Bernstein transport](transport.md) | Reversal follows from inverse composition. For shortened Collatz, 2-integrality of the prefixed endpoint suffices for rotation. | The shortcut uses exclusion of return from the exterior. |
| [Buildings](trees.md) | Tree height records multiplier valuation. A marked ball distinguishes equal-slope words even at equal displacement. | Higher rank and endogenous branch selection remain outside this scalar calculation. |
| [Hitting certificates](hitting.md) | Existing descent proofs give controls for verifying a proposed rank. The history-indexed tests do not meet the independence objective. | Conditions A/B remain unidentified. Gate acceptance, general synthesis and broader literature review remain outstanding. |

## Connections that change the next experiment

**Determine which way a state determines an edge.** At the evaluation prime, separated digits allow forward decoding of tails. At selector primes a tail can instead determine its predecessor. Finiteness then forces a backward path into a cycle. This explains why one rationality proof survives overlap of local digit images. Without selection, the real base-two example admits arbitrary choices of equivalent blocks. A useful test in redundant numeration is to construct the finite remainder graph and check which direction, if either, is deterministic.

**Separate the sample spaces.** In one matched model half of all local seeds yield wrong integral endpoints for 10, only one seed closes that word, and no genuine cycle carries that label sequence. Varying the word gives a different denominator again. Varying the coefficients gives yet another law. A result about typical random systems cannot remove an exceptional word from a fixed system. The same distinction matters for random linear constraints with planted solutions versus independent targets.

**Measure precision against the question.** In Task 009 one more power of 3 resolves each additional bit. Uniform width-$k$ periodic sampling is thus exactly uniform on the occupied cells modulo $3^{k+1}$. At coarser precision modulo $3^{n+1}$ with $n<k$, each occupied cell contains $2^{k-n}$ words. A single exceptional word can be isolated by this observation only at the full resolving precision. Even then one needs a separate arithmetic test. This links the tree's marked balls, the law question and the state-space construction.

## Recommended next work, in order

1. **Redundant digit systems.** Test prime-power numerators against products of two primes, recording which local denominator bounds survive. Seek either a finite-state theorem using several completions or a rational value with a provably nonperiodic expansion satisfying the remaining selector assumptions. Verify precedents in rational-base numeration before any novelty assessment.
2. **Random integer equations.** Determine rates for box sampling of $Az=x-t$ with primitive columns imposed at selected primes. Begin with the one-dimensional divisibility sum, then compare square and rectangular matrices. Preserve the distinction between fixed, random and planted targets.
3. **Observation and coding.** For nonisometric linear parts, bound the precision required to separate cylinders using lower and upper lattice distortion. Stop if the first differing digit can be canceled by a tail and record that collision. This has a direct interpretation in exact recovery from finite-precision observations.
4. **Possible later export.** The vector digit distance lemma in [states](states.md) is a candidate for separate proof review and eventual formalization. It derives injectivity and law recovery from the existing matrix without idealizing arbitrary linear maps as similarities. It would strengthen the mathematical description of the existing witness without changing its correspondence statement. No implementation or export was made.

## Verification and provenance

The briefs and their worked examples remain the record of the starting proposals. The [frozen ledger](../../docs/research/claim-provenance.md), [reconciliation](../post-task009-reconciliation-results.md), [Phase I audit](../phase-i-claim-audit-and-communique-results.md) and concrete Lean definitions supplied controls. Source locations and examination limits are in each report. Literature checks were targeted. Two compute workers handled the family and seed experiments. Separate reviewers checked transport and recognition, with a further independent read of those arguments and the vector distance proof. Other agents drafted the state, word, tree and gate reports. The lead derived the parameter law, reverse recognition argument, vector readout and supplemental comparisons, checked the results and integrated corrections.

One draft incorrectly made the 01 integral set disjoint from its actual itinerary set. Exact composition and replay showed that they coincide. Other corrections included the selector valuation sign, the distinction between the binary address and the evaluation at 3, and attribution of the tree random-walk paper. The corrected arguments are in the linked reports.

Run from the repository root with standard Python 3. All three checks passed.

- `python3 investigations/portfolio/wrong_compare.py` checks 1,024 seeds per model per word for both widths one and two, including assertions for all four counts.
- `python3 investigations/portfolio/families-width-two.py` checks the named lattice controls and six signed odd parameter values.
- `python3 investigations/portfolio/precision.py` gives local probabilities $3/4,11/16,43/64$ modulo $2,4,8$ and verifies distinct seeded cells through width nine.

The unrestricted claims rely on the written arguments. No Lean modules were changed or rebuilt. The prior formal results retain their existing verification status.
