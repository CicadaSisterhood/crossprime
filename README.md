# Crossprime

Work in progress · 16 December 2026

Crossprime studies arithmetic dynamics through Maxwell C. Siegel’s [Hydra map and numen formalisms, arXiv:2601.17030v5](https://arxiv.org/pdf/2601.17030v5). A Hydra chooses an affine branch by residue class. We study how iteration interacts with local norms and what can be recovered from digit sequences through the numen. Concrete examples help test which hypotheses make these constructions work.

## Convergence over a function field

For a polynomial f over 𝔽₂, divide f by X if its constant term is zero. Otherwise send it to ((X+1)f+1)/X. **Every nonzero polynomial reaches 1.** Zero stays fixed.

The Lean proof uses two measures. Away from 0 and 1, the first branch lowers degree. The second preserves degree and lowers the exponent of X dividing f+1. [Task 003](agent_work_product/Task003-results.md) also verifies the branch conditions and classifies periodic points and irreducible preimage-invariant classes. See [the implementation](Crossprime/FunctionField.lean) and `Crossprime.FunctionField.converges`. This example establishes no implication for classical Collatz.

## Reading and importing the results

Use these imports independently with the corresponding compiled modules on `LEAN_PATH`.

| Import | Scope |
|---|---|
| `import Crossprime.FunctionField` | Task 003 above |
| `import Crossprime` | [Task 001](agent_work_product/Task001-results.md). Lean refutes the formalized Proposition 3.1 via ℚ(√2) and proves the exact simultaneous similarity criterion. The witness addresses the number-field case. |
| `import Crossprime.Factorization` | Abstract criterion and normalization alone |
| `import Crossprime.Exploration.Distortion` | [Task 002](agent_work_product/Task002.md). Four verified results on descent, normalization and distortion |
| `import Crossprime.Exploration.Orbit` | Rational-pair identities and nonreturn. The full counterexample to the converse of Theorem 6.1 under the common-place interpretation remains an informal argument. |

The [lattice investigation](investigations/JerShuLattice/README.md) connects residue labels with marked tori and tests Fourier inversion at a ramified prime. Its deductions and proposed correction are informal, with finite numerical checks. The [early feasibility study](agent_work_product/Task001.md) predates the Task 001 proofs.

### Sources and contributions (provisional, pending researcher approval)

The numbered [prompts](prompts/) record the questions. Reports in [agent_work_product](agent_work_product/) explain the mathematics. Lean sources and [audits](checks/) establish the formal results listed above. The following working attribution distinguishes supplied ideas from analysis developed during the investigations. Individual proof authorship remains unconfirmed.

* [001](prompts/Task001.prompt.md) supplies the witness and proposed repair from prior work, also credited to notes by the feasibility study. Confirm origin before assigning individual credit for either idea or the subsequent formalization.
* [002](prompts/Task002.prompt.md) sets the research direction beyond factorization. Provisionally attribute the descent analysis, examples and repairs to the agent investigation, following the report’s provenance section.
* [003](prompts/Task003.prompt.md) credits collaborative human–AI development of the map and descent strategy. The Lean implementation records the subsequent proof.
* The [exploratory prompt](investigations/JerShuLattice/exploratory_prompt_2026_12_16.md) supplies the researcher’s lattice question. Provisionally attribute the literature synthesis, trace test and enumeration to the agent investigation. The bibliography identifies the underlying authors.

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
```

Each script sets its own `LEAN_PATH` with a fresh temporary build first and the package library directories after it. It compiles with warnings as errors, runs the corresponding Lean signature and axiom checks and removes its temporary build on exit. Expect 9, 6 and 18 axiom reports respectively, using only subsets of `propext`, `Classical.choice` and `Quot.sound`. These checks cover the named statements. Interpretation of the literature requires separate review.

To compare the [Task 002 transcript](checks/Task002-output.txt) with a fresh run, use the following in Bash. For an intentional refresh, review the differences and copy the successful output over the transcript, recording the environment and date with the change.

```bash
output=$(mktemp)
bash checks/task002.sh > "$output" && diff -u checks/Task002-output.txt "$output"
```

## Optional reading material

The [bibliography and access record](investigations/JerShuLattice/README.md#bibliography-and-access-record) gives source links, editions and local filenames. To reproduce the local collection, create `resources/` at the root and save the seven linked PDFs with listed local paths there, including `resources/2601.17030v5.pdf`. From the root run `sha256sum -c investigations/JerShuLattice/SHA256SUMS` against the [recorded hashes](investigations/JerShuLattice/SHA256SUMS). A mismatch may indicate a changed edition. These files are ignored and unnecessary for Lean verification.

## AI use and human responsibility

The researcher and AI assistants jointly shape the project’s general mathematical direction. AI assistants help formulate research objectives and write Lean code, including definitions, theorem statements and proofs.

The researcher reviews results for mathematical correctness and fidelity to the intended questions. Lean’s kernel checks proofs against their formal statements. Whether those statements capture the intended mathematics remains a matter for human review. Review is ongoing.

The researcher bears ultimate responsibility for the repository’s contents and for deciding whether and when to make it public.
