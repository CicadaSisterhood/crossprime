# The run model, the missing congruence and a composite-selector counterexample

Private research report · 23 December 2026 · updated 26 December 2026 · [Continuation frontier](FRONTIER.md)

## Continuation results

1. **Number-field refutation verified in Lean.** [GaussianField.refutation](lean/GaussianRefutation.lean) negates an index-18 Gaussian specialization of Theorem 5. The selected-coset reading, a single common prime and the modulus in (1.4) are essential. Ratios omit zero and density uses punctured disks. [The second factor](lean/GaussianTwo.lean) fails even a one-step residue test. The [build record](lean/README.md) specifies all conventions and limits.
2. **The signed conditional proof passed independent mathematical review.** [Scalar audit](SCALAR_AUDIT.md) compares the positive-input core with Gonçalves–Greenfeld–Madrid and identifies a separate signed extension. For the expanding regime the Fourier bound reduces on paper to two intermediate estimates in Nashida's public r5 Lean source. Those declarations were inspected, without rebuilding the external project. The contracting regime needs only a deterministic bound.
3. **No new Fourier family selected.** The bounded next task is to reproduce those external estimates and verify the signed phase argument. A new decay search within this family would duplicate much of the existing work.

## Findings

**The proposed probabilistic comparison fails, including in the intended classical specialization.** The defects are distinguishable. Even with perfect input digits, maximal runs have the wrong length law for $p>2$. At $p=2$ the run lengths work, but the stopping rule gives a different random offset from Tao's. The later replacement of an arithmetic support test by a real ball also loses the weights needed for probability conservation.

**There is an independent counterexample to a substantive reading of Theorem 5.** With selection on the prescribed coset, logarithmic density on punctured balls, the explicit norm (1.4), and MH4 at the prime specified in Remark 6, an 18-branch map on $\mathbb Z[i]$ traps half the lattice in a class where every large input grows forever. This is a separate finding of this investigation. The literal all-input preservation clause in Def. 16 contradicts Def. 19. The counterexample does not address a prime-only or all-factor version. These readings matter for any discussion with the authors.

The commission asked for a reconstruction of the reported model error, a checked obstruction, a dependency and salvage audit and a recommendation between conditional and unconditional approaches. The supplied account identifies the model and the missing decay step at a high level. **The exact unpublished derivation cannot be identified from that account.** The following reconstruction establishes concrete failures in v1 independently. No unpublished revision was assumed.

## Evidence in order of dependence

| Question | Finding | Evidence |
|---|---|---|
| Can one infer uniform successive labels from a uniform selector residue? | One prime does not control the other factors. In the Gaussian example 81 of 324 ordered pairs are impossible. | [O §5](OBSTRUCTION.md), [finite checks](experiments/output.txt) |
| Do uniform words have the law of Def. 48? | A first run ends immediately with probability $(p-1)/p$, versus $1/p$ in S. For the ternary example Lemma 50 has a fixed discrepancy $1/3$ at arbitrarily high precision. | [O §1](OBSTRUCTION.md), `Runs.not_comparison` |
| Is the binary offset Tao's? | At depth one its zero mass modulo 3 is $1/2$ versus 0. This refutes Rem. 61 even after projection. The separate infinite Haar construction does work. | [O §2](OBSTRUCTION.md), `Binary.not_remark61` |
| Where does the Fourier bypass fail? | A completed word needs a final label change. Its inverse must land on the integer lattice. A proximity condition loses this support. With the intended run location a family of valid tuples makes (7.111) and (7.129) fail by a growing amount. | [O §§2–3](OBSTRUCTION.md), `Binary.sum_gap` and the block proof |
| Could the conclusion still follow from the final estimate? | Under the intended clock (7.150) even suppresses the mass of the full target. Under the literal clock the location can lie outside the target and (3.29) fails on a contracting example. | [O §§3–4](OBSTRUCTION.md), separate clock tests |
| Is almost-boundedness itself settled? | The one-prime composite reading fails for $f(z)=|z|-30$. Every subset of successes has at most $4/5$ of every punctured disk's logarithmic weight. The prime-only generalization remains unresolved here. | [O §5](OBSTRUCTION.md), `GaussianField.refutation` |

S is [Siegel–O'Dwyer v1](SOURCES.md). O is the [standalone derivation](OBSTRUCTION.md). The [proof crosswalk](PROOF_CROSSWALK.md) gives the exact hypotheses and quantifiers, version differences and a local summation correction to T7 Lemma 5.3. No conclusion here refutes Tao's theorem or resolves classical Collatz.

## What to keep

The clean input results are annular equidistribution at a specified depth, uniform word lifting under explicit branch bijections, the corrected geometric approximation and a log-density-one descent to a fixed power of initial height. Passage-to-density works with a single consistent clock and logarithmically decaying errors. A single descent does not justify repeated use of the original law.

**Original recommendation on 23 December.** [Repairs §§3–4](REPAIR_AND_STRUCTURE.md) give a paper proof for signed scalar maps with branches $z/p$ and $(qz+b_j)/p$, coprime $p,q$, exact selecting shifts and $\log q< p\log p/(p-1)$. Use successive visits to nonzero labels. A precise fine-mixing hypothesis suffices. A uniform all-power Fourier bound on new characters implies that hypothesis by a stopped prefix argument. The binary $q=3$ odd-shift case inherits the required estimate from Tao. This is a restricted result, with no priority claim. The general decay problem and the extension to arbitrary number-field operators remain open here. Neither approach can overcome the Gaussian invariant set without changing the hypotheses.

The [updated frontier](FRONTIER.md) records the disposition of those priorities, tests and stopping rules.

## Delivery and verification

| Artifact | Status |
|---|---|
| [Sources](SOURCES.md), [hashes](SHA256SUMS), [log](LOG.md) | Supplied and follow-up preprint PDFs verified locally. Full journal collation and unpublished model unavailable. |
| [Crosswalk](PROOF_CROSSWALK.md), [obstruction](OBSTRUCTION.md) | Reconstructed and checked on paper, with the two location conventions separated. |
| [Lean files and mapping](lean/README.md), [transcript](lean/output.txt) | Ten files built with warnings as errors. All 54 axiom reports used only standard foundations. The exact marginal, binary projection, weight inequality and single Gaussian number-field refutation are checked. Scalar analysis remains on paper. |
| [Human ledger](DEPENDENCY_AUDIT.md), [JSON graph](dependencies.json) | 64 nodes, 92 directed uses, validated against the table. Unchecked and unsupported results are labeled individually. |
| [Repairs](REPAIR_AND_STRUCTURE.md), [researchbase links](RESEARCHBASE_INTERSECTIONS.md) | Paper results, qualifications and proposals. No integration into the baseline. |
| [Experiments](experiments/check.py), [results](experiments/output.txt) | Deterministic tests, including [scalar inverses and pair phases](experiments/scalar.txt). Finite evidence only, with disk fractions rounded for display. |
| [Frontier](FRONTIER.md) | Priorities, unresolved interpretations, proof boundaries and private discussion points recorded. |

Run `bash investigations/siegel-odwyer-refutation/verify.sh` from the repository root. It checks the PDF hashes, reproduces the Python output, validates the ledger and rebuilds and compares the Lean transcript. The new work is confined to the investigation directory. No publication, outreach or changes to external notes.
