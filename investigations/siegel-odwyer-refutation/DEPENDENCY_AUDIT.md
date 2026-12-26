# Dependency audit and usable results

Read with [the crosswalk](PROOF_CROSSWALK.md), [proofs O](OBSTRUCTION.md) and [repairs R](REPAIR_AND_STRUCTURE.md). [JSON ledger](dependencies.json) mirrors the table. The arrows run from each listed prerequisite to the row. They name uses in the proof, including unsuccessful attempted uses. A status applies to the **specific claim** in that row. An independent proof may survive a bad incoming edge. S and T mean S v1 and T7.

* **V** verified independently here, by paper deduction unless a Lean name is given.
* **E** inherited result, used within its stated scope without rechecking the whole external argument.
* **C** conditional on the indicated assumptions.
* **I** invalid statement or inference, with the distinction in the row.
* **U** unsupported on this route, truth unresolved here.
* **O** open or unchecked, including material outside the path.

| ID | Status | Uses | Location | Claim and evidence |
|---|---|---|---|---|
| Tgap | E | - | T pp. 4–6,14,18–20 | Lemmas 2.1, 4.1 and Prop. 1.9 for odd-class input and genuine valuation gaps. |
| Tdecay | E | - | T pp. 12,33–56 | Prop. 1.17, including the corrected §7 chain in the crosswalk. Only the classical law. |
| Tmix | E | Tdecay | T pp. 11,28–33 | Prop. 1.14 uses prefix separation and independent tail, not pointwise inversion alone. R §4 gives an independent reduction for its scalar setting. |
| Tpass | E | Tgap Tmix | T pp. 8–9,20–28 | Prop. 1.11 via Prop. 5.2, exact (5.18), Lemma 5.3 with the uniform summation fix at the end of the crosswalk, and (5.20). Only the original positive odd inputs. |
| Tmain | E | Tpass | T pp. 3–4,16–18 | Thms. 3.1, 1.6, 1.3. No general Hydra conclusion inherited. |
| domain | I | - | S pp. 7–8,13 | Literal Defs. 16 and 19 incompatible. Def. 38 at zero undefined. See crosswalk. |
| setup | V | - | S pp. 3–4,7–8 | Nonvacuous selected-coset, punctured-ball reading, MH4 at Remark 6's P. O §§1,5 instantiate it. |
| affine | V | setup | S pp. 9,14,25–26 | Def. 23, Prop. 24, (3.1)–(3.2), Def. 58 and (4.16) with actual reversal. Distribute linear maps over sums in composition order. |
| seed | V | affine | S p. 10 | Props. 29–32. Base expansion up to high zeros, recursion by division with remainder. Value at 0 solves the fixed point equation. Zero seed descends through padding if centered. |
| infinite | O | seed | S pp. 11–12 | Lemma 35 as a whole and Rems. 36–37 are unnecessary for the finite proof. Specific issues below. |
| law | V | - | S pp. 13,19 | Defs. 39–40,48 and (3.18) as a synthetic law. O §1 derives the product. |
| runs | I | setup | S pp. 16–20 | Defs. 42,45,51 as total descriptions. Chronology clashes with (2.22), and the zero fixed point of shortened Collatz has no completed first run. Use Ex. 44 on paths with changes. |
| chernoff | I | - | S pp. 13–14 | Lemma 41 substitutes a one-sided coordinate sum for T Lemma 2.2's norm tail. Counterexample below. Positive scalar geometric sums still qualify for T. |
| scalarShift | V | setup | S pp. 33–35 | (6.3) adds valuations along actual words. R §1 derives the exact shift for a prime selector. |
| commute | I | scalarShift affine | S pp. 34–35 | (6.5),(6.9) move field scalars across rational-linear maps and use chronological prefixes instead of suffixes. Neither follows. |
| lift | I | scalarShift | S pp. 35,39 | Single-place congruence implies full composite selector control. O §5 disproves it. Even for prime selectors (6.31) omits the terminal alternatives. |
| tailProof | I | commute lift | S pp. 35–36 | (6.13)–(6.15) do not count all paths. O §1. |
| tail | U | tailProof | S p. 33 | Prop. 68 (6.1) in full generality. For word bijections, total length dominates each coordinate and the corrected coupling proves a tail at depth above the mean plus slack. |
| comparisonProof | I | tail law chernoff lift | S pp. 36–40 | (6.16)–(6.32) and final short sum. Multiplicity loss and missing absolute values, see O §1. |
| comparison | I | comparisonProof | S pp. 19–20 | Lemma 50 even reading (3.19) as a hypothesis. Runs.not_comparison. As an existence assertion for arbitrary N, a point mass already defeats (3.19). |
| srv | I | law affine | S p. 26 | Def. 60 using finite (4.15) is meaningful. Equality in Rem. 61 fails after projection, Binary.not_remark61. |
| clocks | I | runs | S p. 20 | Def. 53 (3.26) fails to locate the hit. O §4. |
| shell | V | setup | S pp. 23–25 | Lemma 57. Counting plus partial summation gives both asymptotics, assuming fixed exponents and log ratio tending to infinity. |
| window | V | setup | S pp. 22,26–27 | Defs. 56,62, Assumption 1 and Prop. 64 as interval inclusion under (4.22). Compare log coefficients, floors cost O(1). No hitting probability asserted. |
| multiplier | V | affine window | S pp. 28–29 | (4.26) on (4.19) follows directly from (4.27) and symmetric count deviations times log norms. |
| offsets | I | affine window | S pp. 28–31 | Prop. 65 (4.23)–(4.25) as printed. Order, products, missing translation size and division by a possibly nonpositive quantity. Replacement below. |
| orthogonality | V | - | S pp. 41–43 | Abstract finite dual, normalized inversion (7.9)–(7.13) and character sum (7.21). Sum over characters by translation. |
| sampleProof | I | orthogonality shell | S pp. 42–44 | (7.14),(7.18),(7.20),(7.24)–(7.30) mishandle normalization, coincidences and rates. See below. |
| sample | V | shell | S pp. 40–44 | Prop. 69 at a small rounded depth by R §1, independently of sampleProof. |
| counts | I | comparison sample chernoff | S pp. 44–47 | (7.31)–(7.38), (7.49)–(7.50), (7.57)–(7.58). Insufficient depth specification, wrong centers and event implications. |
| timeProof | I | counts tail multiplier offsets | S pp. 45–46 | (7.39)–(7.53). Conditions (7.43)–(7.44) unjustified. Bounding total length by an exponential cannot absorb it at the very same exponent. |
| time | I | timeProof | S p. 21 | (3.28) fails on escaping Gaussian inputs even with actual completed runs, O §5. |
| trimmed | V | shell window | S pp. 49–50 | Claim 72 (7.77) for some c by partial summation. Width lost O(log^0.8 x) out of order log x. The asserted c=1 in the proof generally fails. |
| localize | I | counts offsets multiplier trimmed | S pp. 47–51 | (7.59)–(7.83). (7.64) one-sided cannot give (7.65) both ways. (7.76) reverses the sufficient-event direction. |
| split | U | clocks localize | S pp. 51–52 | Claim 73 and (7.91)–(7.98) need consistent clocks and exclusion of earlier hits. Error intervals of the same order do not imply the exact ordering on p. 51. |
| endpoint | I | affine runs | S p. 52 | Deterministic inference after (7.99) loses final change. Binary.endpoint. |
| approx | U | split endpoint | S p. 47 | Lemma 70 (7.55) is unproved. The local event failure alone does not quantify the aggregate error. |
| haar | V | affine | S p. 53 | Example 74 (7.104) as projected infinite Haar law, O §2. Separate from srv. |
| inverse | V | affine shell | S pp. 54–55 | (7.110) and exact inverse weight with sign as in O §2. No congruence discarded. |
| ballProof | I | inverse multiplier offsets approx | S pp. 54–57 | (7.113)–(7.124) discard support and use an upper bound for an equality. Binary.missing_preimage. |
| ball | I | ballProof | S pp. 54–55 | Prop. 75 (7.111) false for the intended clock by O §3. Under the printed clock the displayed derivation still fails. |
| test | V | law | S pp. 57–58 | Def. 76, Prop. 77 at positive depth, finite offset and consistently defined cutoff. (7.127)–(7.128) are expectation identities by nonnegative summation. |
| reweight | I | test law window | S pp. 58–60 | Prop. 78 (7.129) false for the intended clock. Binary.sum_gap and O §3. (7.138) gives no aggregate bound on either reading. |
| smallTest | V | shell window | S p. 60 | Prop. 79 under MH3 and strict (4.22) for the artificial weight only. |
| remove | V | smallTest test | S pp. 60–61 | Prop. 80 by the uniform artificial test bound alone. No need for (7.144). |
| masses | I | ball reweight remove | S pp. 61–62 | (7.148)–(7.150) contradict positive mass on the genuine clock, O §3. Printed location need not be in the ball. |
| location | I | masses clocks | S p. 21 | (3.29) fails for the printed clock by O §4. No general proof for the intended one. |
| telescope | I | time location | S pp. 31–33 | Thm. 67 proof (5.7)–(5.16) has incompatible events and an invalid summation. A separate conditional result is R §2. |
| mainRoute | U | telescope | S pp. 3–4,31–33 | Proposed deduction of Thm. 5 via Lemma 54 cannot be used. |
| main | I | setup | S pp. 3–4 | Thm. 5 with Remark 6 and selected-coset reading, independently refuted by O §5, GaussianField.refutation with the actual ring of integers, quotient, adic norm and real-radius density. |
| two | V | setup | O §5, GaussianTwo.lean | GaussianField.image_zero, misses_one and two_test certify failure of pullback and of strict similarity expansion at the other factor. |
| prime | O | setup | narrowed question | Thm. 5 restricted to prime selectors unresolved here. |
| corrected | V | scalarShift sample | R §1 | Corrected geometric comparison with word bijections and adequate depth. |
| descent | V | sample | R §1 | Word bijections plus MH1 give a fixed power descent in logarithmic density. |
| transfer | C | - | R §2 | Same-clock nonhit and location bounds imply a uniform orbit tail and almost-boundedness. |
| Gpositive | E | - | SCALAR_AUDIT §3 | GGM v2 Thm. 1.3 under the positive-input hypothesis. Check the reflected list independently for negative inputs. |
| Gcount | I | - | GGM v2 p. 23, N App. B G18 | Counting the first h renewals does not restrict their columns to the first h. The displayed identity before (6.3) fails. |
| strip | E | - | SCALAR_AUDIT §4 | Nashida r5 public bundle, Family.black_structure and Family.renewal_white in the common triangle type. External declarations inspected, no local rebuild. |
| F | C | strip | SCALAR_AUDIT §4 | For p less than q, arbitrary signed shifts by fixed-label damping at a bounded loss of levels. Conditional here on the two external estimates. |
| contracting | V | - | SCALAR_AUDIT §4 | For q less than p the deterministic affine bound suffices for every signed orbit. |
| smooth | C | F | R §4 | F implies all-power M via prefix separation and Plancherel, under R §3 parameters. |
| scalar | C | smooth transfer | R §3 | M alone suffices for the signed scalar conclusion. F is one sufficient route. |
| oddShift | V | Tmix transfer | R §3 | Odd b, p=2, q=3 by direct projection of T7's law and the conditional proof. Paper result relative to Tmix. |
| signed | C | F smooth scalar contracting | SCALAR_AUDIT §§2–5 | Signed logarithmic-density conclusion throughout the restricted class relative to strip. No natural-density extension claimed. |

## Checks behind the ledger

* **Lemma 41.** In dimension one put mass proportional to $k^{-5}$ at $-k$, $k\ge1$. The upper tail on the nonnegative axis vanishes, adjacent atoms exclude any proper lattice coset and the mean exists. At $n=1$ (2.47) would bound this polynomial left tail by an exponential. T7 (2.3) uses the norm. In particular T7 does apply to the scalar geometric variables.
* **Operators and offsets.** In $\mathbb Q(i)$, conjugation is isometric at the inert 3 but does not commute with multiplication by $i/3$. Even a scalar example defeats (4.23). For shortened Collatz, one application of each label $0,1$ in that order sends zero to $1/2$, whereas multiplying the nonzero translation by the earlier multiplier gives $1/4$. The literal product over labels contains empty sums as well. $R_H=1/3$ for the ternary example makes (4.24)'s RHS negative. At $R_H=1$ its denominator vanishes. The safe identity for chronological letters $j_1,\ldots,j_s$ is $X=\sum_{a=1}^s r_{j_s}\cdots r_{j_{a+1}}c_{j_a}$. On (4.19) each complete suffix of $l$ runs has counts $l+O(u)$ by subtraction of prefixes, $u=\log^{0.6}x$, and a partial run adds at most $p+2u$ letters by differencing total lengths. Hence each suffix product is at most $\rho^l e^{O_H(1+u)}$. Sum over at most $p+2u$ positions per run and over $l$ to obtain $|X|_{\rm Mink}\le e^{O_H(1+u)}$ under MH1. No commutation, lower bound or identity of the seed with the offset is required.
* **Input transform.** With S's $1/Q$ normalization, Cauchy–Schwarz on the spatial sum and Parseval give $D\le Q(\sum_{\xi\ne0}|\widehat N(\xi)|^2)^{1/2}$, not the factor $\sqrt Q$ in (7.14). Unnormalized, the squared sum over nontrivial frequencies is $Q\sum_{z\equiv w\bmod I}a_za_w-(\sum_z a_z)^2$, for $a_z=R(z)^{-d}$ on the annulus before probability normalization. Keeping only $z=w$ as in (7.20) misses positive pairs and can even give a negative answer. For $Q$ fixed the diagonal term tends to zero by Lemma 57 while total mass squared grows. One must retain the square root, the quotient size and the direction of power comparison in (7.24)–(7.28). R §1 uses no Fourier estimate.
* **Counts.** S (7.35)–(7.38) compare a simultaneous lower-tail event to a smaller scalar event, then bound a larger marginal by it. Under S's own law $\mathbb E\#_j=n$, so $P(\#_j\le C_0n)\ge1-1/C_0$ for $C_0>1$. If TV approximation holds, these probabilities cannot be exponentially small. The center $pn$ in (7.57) also disagrees with (4.19). For binary words the counts near $n$ follow from alternating labels and independent geometric lengths. For general corrected words control change counts and label counts at fixed letter depths first. The total length is near $pn/(p-1)$ and label counts near $n/(p-1)$ by concentration and a union bound over depths. In particular (4.19) generally has vanishing probability for $p>2$ on that law.
* **Artificial bound.** In (7.126) take fixed parameters with $L-m_x\ge c\log x$ by (4.22). All extra factors beyond $((p-1)^2\rho^d)^{L-m_x}$ are $e^{O_H(1+\log^{0.6}x)}$. Summing $R(z)^{-d}$ on (7.56) costs $O_H(1+\log^{0.7}x)$, hence the supremum of the artificial test is power-small. Restriction to any event changes expectation by at most this supremum. This explains both the validity of the last bounds and their inability to represent the original probabilities.
* **Transfer.** (7.101) is a common-mass target with logarithmic errors, weaker than (3.29). Even a correct derivation of that target could not promote the errors to a power of $x$. The last TV inequality on p. 62 needs a factor two and a supremum over the whole support. In §5 the infimum over the shorter tail is at least that over the longer orbit, and a sum of positive decreasing errors cannot be bounded uniformly by its final term as in (5.14). The starting scale controls that sum. R §2 proves the usable implication without (5.16).
* **Independent side branch.** S p. 4 expressly sets the infinite construction aside. Lemma 35 (2.33)–(2.34) repeats the reversed limsup/liminf issue in researchbase N01. For real shortened Collatz use a stream alternating dominant zero and one blocks, each longer than the preceding total by an unbounded factor. Extend each one block until the multiplier before its last digit exceeds the block number. The displayed sum uses upper zero density 1 and lower one density 0, yet the final one increments grow. This does not negate almost-sure convergence for iid digits. A nonzero fixed seed in Prop. 32 also need not agree with (4.15). No infinite interpolation result was needed above.

**Where to stop tracing.** Exact affine words, shell sampling and prefix bounds survive. At the selector require word bijections, at the run boundary require the change or a different acceleration, at passage require a two-sided window, at the inverse keep actual congruences, and at averaging compare a common law. Even replacing Lemma 50 would leave all the later independent errors. The [frontier](FRONTIER.md) lists the separate remaining obligations.
