# Crossprime

Research freeze · 18 December 2026 · [Baseline roadmap](docs/research/roadmap.md) · [Queue](docs/research/task-queue.md) · [Evidence and corrections](docs/research/claim-provenance.md) · [Literature review](docs/research/literature-review.md)

Crossprime studies the foundations of cross-prime analysis and its potential applications in arithmetic dynamics beyond the classical Collatz conjecture. We work to understand and formalize existing mathematics, test and refine its hypotheses, investigate connections with other mathematical frameworks, and develop new results.

A starting point is Maxwell C. Siegel’s [*The Hydra Map and Numen Formalisms for Collatz-Type Problems*, arXiv:2601.17030v5](https://arxiv.org/pdf/2601.17030v5). A Hydra chooses an affine branch by residue class. We study how iteration interacts with local norms and what can be recovered from digit sequences through the numen.

## Milestone I

**Complete for two formal readings of the converse of Theorem 6.1.** In the binary specialization over $K=\mathbb Q(\sqrt 2)$ with selector $(\sqrt 2)$, Lean refutes both the specified-place and existential-witnessing-place implications. A single place above 3 contracts every nonempty word of the witness. All binary truncations of the rational code $-2$ converge there to the image of $-9-18\sqrt 2$, a global algebraic integer with no positive return. A branch applied to a nonintegral predecessor can produce an integral result.

See [the precise quantifiers and source comparison](docs/research/claim-provenance.md#milestone-i) and [the formal conclusions](Crossprime/Converse/Conclusion.lean). The author's intended interpretation remains open. The proofs establish neither agreement across completions nor a refutation of every reading. The separate forward and pure-period controls are [paper arguments](docs/research/claim-provenance.md#controls).

**Research freeze active · 22 December 2026.** The bounded Phase I [claim audit](agent_work_product/phase-i-claim-audit-and-communique-results.md) and [draft communiqué](docs/research/communique/crossprime-communique.pdf) are ready for researcher review and targeted discussion. Acceptance and circulation remain pending. Work outside this commission stays frozen. The [18 December baseline](agent_work_product/consolidation-and-literature-review-results.md) and [later decision sequence](docs/research/roadmap.md#gate-and-later-decisions) remain distinct.

## Convergence over a function field

In this application of Siegel’s framework, the constant term of a polynomial over the two-element field selects the branch. Define $H$ on $\mathbb{F}_2[X]$ by

```math
H(f)=
\begin{cases}
\dfrac{f}{X}, & f(0)=0,\\[6pt]
\dfrac{(X+1)f+1}{X}, & f(0)=1.
\end{cases}
```

**Theorem (verified in Lean).** Every nonzero polynomial reaches $1$ under iteration.

```math
\forall f\in\mathbb{F}_2[X]\setminus\{0\},
\quad \exists n\in\mathbb{N}_0:
\quad H^n(f)=1.
```

Here $H^n$ denotes the $n$-fold iterate, with $H^0$ the identity. Both $0$ and $1$ are fixed.

The proof orders the pair $(\deg f,\operatorname{ord}_X(f+1))$ lexicographically. Away from $0$ and $1$, the first branch lowers the degree by one. The second preserves degree and lowers the exponent of $X$ dividing $f+1$ by one. This descent forces the orbit to reach a fixed point, and a nonzero input stays nonzero.

This result has been independently derived during the course of this project but was previously established in the literature. See [the included annotated bibliography](references/function-field-collatz.md). No claim of originality is made for the present proof.

[Task 003](agent_work_product/Task003-results.md) also verifies the branch conditions and classifies periodic points and irreducible preimage-invariant classes. See [the implementation](Crossprime/FunctionField.lean) and `Crossprime.FunctionField.converges`. We make no claim of priority. This example establishes no implication for classical Collatz.

## Reading and importing the results

Use these imports independently with the corresponding compiled modules on `LEAN_PATH`.

| Import | Scope |
|---|---|
| `import Crossprime.FunctionField` | Task 003 above |
| `import Crossprime` | [Task 001](agent_work_product/Task001-results.md). Lean refutes the formalized Proposition 3.1 via ℚ(√2) and proves the exact simultaneous similarity criterion. The witness addresses the number-field case. |
| `import Crossprime.Factorization` | Abstract criterion and normalization alone |
| `import Crossprime.Exploration.Distortion` | [Task 002](agent_work_product/Task002.md). Four verified results on descent, normalization and distortion |
| `import Crossprime.Exploration.Orbit` | Rational-pair identities and nonreturn for arbitrary branch choices. |
| `import Crossprime.Converse.Conclusion` | [Tasks 006a–009](agent_work_product/Task006a-009-results.md) integrate the quadratic arithmetic, norms, coding, full limit and nonreturn. |

The [lattice investigation](investigations/JerShuLattice/README.md) connects residue labels with marked tori and tests Fourier inversion at a ramified prime. Its deductions and proposed correction are informal, with finite numerical checks. The [early feasibility study](agent_work_product/Task001.md) predates the Task 001 proofs.

## Research directions

**Research questions.** Task 002 asked which hypotheses let us recover periodic behavior from a numen value. The lattice investigation explores connections with residue-class-wise affine transformations, marked lattices and local harmonic analysis. Across these studies we also examine how human–AI collaboration contributes to mathematical discovery and formalization.

**Prospective work.** One goal is to formalize the foundational Hydra and numen constructions and develop reusable Lean tools for cross-prime analysis. The polynomial example suggests a concrete question for systems whose dynamics are already understood. What does the associated numen reveal about the two fixed points and their basins?

## Sources and contributions

The [historical prompts](prompts/) record the research questions. The [reports](agent_work_product/) trace the mathematical arguments, and the [Lean audits](checks/) identify the statements checked by the kernel. The record does not establish individual authorship of every proof.

[Task 001](prompts/Task001.prompt.md) began with a counterexample and a proposed repair already present in the research notes. Their individual origins remain uncertain. [Task 002](prompts/Task002.prompt.md) asked how to proceed beyond scalar–isometry factorization. The [report’s provenance account](agent_work_product/Task002.md#provenance-and-limits) suggests that the AI agent developed the descent analysis, examples and proposed repairs during that investigation.

The polynomial map and descent strategy emerged during a human–AI reading session documented in [Task 003](prompts/Task003.prompt.md). The subsequent Lean formalization verifies the convergence argument.

The researcher’s [recollection of Jerry Shurman’s work](investigations/JerShuLattice/recollection.txt) prompted the [question about lattices and moduli spaces](investigations/JerShuLattice/exploratory_prompt_2026_12_16.md). Shurman’s *Quadratic Reciprocity, after Weil* inspired the trace-character test. The literature synthesis, test and finite enumeration appear to be contributions of the AI agent conducting the investigation.

## Rebuild and audit

The supported setup uses Bash on x86_64 Linux, Lean 4.29.0 Release (commit `98dc76e3c0a9b856c9b98726b713fb04fab16740`) on PATH and an existing external build of Mathlib v4.29.0 and its dependencies. This checkout has no standalone Lake provisioning or CI. Each package below needs its compiled modules under `$LEAN_ENV_ROOT/.lake/packages/<name>/.lake/build/lib/lean`. Check the external checkouts against these tested revisions.

```text
aesop              7152850e7b216a0d409701617721b6e469d34bf6
batteries          756e3321fd3b02a85ffda19fef789916223e578c
Cli                7802da01beb530bf051ab657443f9cd9bc3e1a29
importGraph        48d5698bc464786347c1b0d859b18f938420f060
LeanSearchClient   c5d5b8fe6e5158def25cd28eb94e4141ad97c843
mathlib            8a178386ffc0f5fef0b77738bb5449d50efeea95
plausible          83e90935a17ca19ebe4b7893c7f7066e266f50d3
proofwidgets       3c52dee17f0cd89c1ec14de78920d1bdaa3d26b3
Qq                 707efb56d0696634e9e965523a1bbe9ac6ce141d
```

From a clean checkout at the repository root, set the external root if it differs from the default below. Check that the printed Lean version matches. Run each command and check for exit status zero.

```bash
export LEAN_ENV_ROOT="$HOME/Research/Lean-v4.29.0"
lean --version
bash checks/task001.sh
bash checks/task002.sh
bash checks/task003.sh
bash checks/task009.sh
```

Each script sets its own `LEAN_PATH` with a fresh temporary build first and the package library directories after it. It compiles with warnings as errors, runs the corresponding Lean signature and axiom checks and removes its temporary build on exit. Expect 9, 6, 18 and 68 axiom reports respectively, using only subsets of `propext`, `Classical.choice` and `Quot.sound`. These checks cover the named statements. Interpretation of the literature requires separate review.

To compare the [Task 002 transcript](checks/Task002-output.txt) with a fresh run, use the following in Bash. For an intentional refresh, review the differences and copy the successful output over the transcript, recording the environment and date with the change.

```bash
output=$(mktemp)
bash checks/task002.sh > "$output" && diff -u checks/Task002-output.txt "$output"
```

## Optional reading material

The [bibliography and access record](investigations/JerShuLattice/README.md#bibliography-and-access-record) gives source links, editions and local filenames. To reproduce the local collection, create `resources/` at the root and save the seven linked PDFs with listed local paths there, including `resources/2601.17030v5.pdf`. From the root run `sha256sum -c investigations/JerShuLattice/SHA256SUMS` against the [recorded hashes](investigations/JerShuLattice/SHA256SUMS). A mismatch may indicate a changed edition. These files are ignored and unnecessary for Lean verification.

## Research Status and Claims of Originality

This repository is an exploratory research and formalization project concerned with cross-prime analysis, Hydra maps, numens, and related arithmetic dynamical systems, primarily building upon the work of Maxwell C. Siegel.

**No claim of mathematical novelty or priority is presently being made for any result contained in this repository.**

Several constructions developed during the course of this project have been independently rediscovered and subsequently identified in the existing literature. In particular, the characteristic-two polynomial Collatz analogue implemented in `Crossprime.FunctionField` is an established mathematical construction whose eventual convergence and stopping-time properties have been studied extensively since at least 2008.

Independent derivation, alternative proofs, and formal verification should not be construed as evidence of mathematical novelty. The originality of particular proof techniques or formalizations has not yet been established.

The present objectives of this project are mathematical understanding, rigorous formalization, exploratory investigation, and the development of reusable mathematical infrastructure. Any future claims of original contributions will be made explicitly, with appropriate supporting arguments, attribution, and literature review.

This project makes use of AI-assisted mathematical investigation and formalization. Where applicable, research provenance is retained to distinguish independent derivation, literature-derived results, and speculative or unverified findings.

## AI use and human responsibility

The researcher and AI assistants jointly shape the project’s general mathematical direction. AI assistants help formulate research objectives and write Lean code, including definitions, theorem statements and proofs.

The researcher reviews results for mathematical correctness and fidelity to the intended questions. Lean’s kernel checks proofs against their formal statements. Whether those statements capture the intended mathematics remains a matter for human review. Review is ongoing.

The researcher bears ultimate responsibility for the repository’s contents and for deciding whether and when to make it public.
