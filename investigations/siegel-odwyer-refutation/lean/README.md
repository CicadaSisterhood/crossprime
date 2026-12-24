# Verification and interpretation

From the repository root run

```bash
bash investigations/siegel-odwyer-refutation/lean/check.sh
```

[bash script](check.sh) checks Lean 4.29.0 release `98dc76e3c0a9b856c9b98726b713fb04fab16740` and external Mathlib `8a178386ffc0f5fef0b77738bb5449d50efeea95`. It follows [the existing setup](../../../README.md#rebuild-and-audit) with `LEAN_ENV_ROOT` defaulting to `$HOME/Research/Lean-v4.29.0`, fresh temporary compiled files, and warnings as errors. No project dependencies changed. [Exact output](output.txt) includes the signature and axiom checks in [Audit.lean](Audit.lean). Exit 0, 31 reports. Only subsets of propositional extensionality, classical choice and quotient soundness occurred. These are standard Lean foundations. Ordinary `decide` checks reduce in the kernel. There is no native decision oracle, custom assumption or external numerical input to the proofs.

## Paper-to-Lean dictionary

All three developments import Mathlib directly. There is no existing parameterized run or probability interface in the local modules, and the quadratic systems in `Crossprime.Converse` fix a different field and binary selector. This is why the proofs use elementary coordinates, iterates, `padicNorm`, finite sums, `ZMod`, real series and filters. See [O](../OBSTRUCTION.md) for the mathematical arguments and [researchbase links](../RESEARCHBASE_INTERSECTIONS.md) for prior results.

### [Runs.lean](Runs.lean)

* S Def. 19, MH1–4 for $O=\mathbb Z,\Lambda=3\mathbb Z$. `Runs.selection` is exact denominator divisibility for every integer, `parameters` the nonzero and proper slopes, real product inequalities and 3-adic shift. Scalar multiplication by $1/3$ and the identity give MH4. `selected` checks that the positive sample uses those branches. `cycles` and `changes` ensure infinitely many changes so no default run lengths enter.
* S (3.13)–(3.15), (3.19). `oneRun` tests unequal initial and next labels. `prob k` averages it over $i+1$ for $0\le i<3^k$. This is exact uniformity modulo $3^k$ by translation of a full interval of residues. `periodic` and `count` are the complete block proof.
* S (2.43), Def. 48 and Lemma 50. `geom 3 1` is the synthetic first-coordinate mass by the independent geometric marginal. `gap` holds for every $k\ge2$. `event_bound` is the pushforward inequality on summable masses, hence applies to the two discrete probability laws. `MarginalComparison` is an explicitly **necessary consequence** of (3.20), negated by `not_comparison`. Indeed choose the exact uniform samples for arbitrarily permitted depths, use the first-length-one event for every $n\ge1$ and take $r=3^{-c}$. Allowing merely one precision $k\ge2$ at each $n$ only weakens that consequence. These identifications are the paper reduction. Lean does not package all run vectors into a probability-space API.

### [Binary.lean](Binary.lean)

* S (2.19), (4.14)–(4.17), Rem. 61 and T7 (1.22). The ring map from dyadics to `ZMod 3` sends $1/2$ to the inverse of 2. `offset` iterates the projected **same** branch. `tao` projects one odd-to-odd offset. `runLaw` averages over a fair first label and geometric length $n+1$, `taoLaw` over the geometric gap. `zero_mass` evaluates the infinite sums and `not_remark61` negates equality of these probability functions.
* `endpoint` and `missing_preimage` are exact local arithmetic tests on (7.99) and (7.117)–(7.120). They do not assert the whole asymptotic failure. `factor` and `sum_gap` are the exact binary reweighting obstruction of (7.126)–(7.129) after dividing out the common prefactor. `block_growth` verifies the resulting numerical base diverges under powers. `not_vanishing` excludes a power-small probability in the presence of a fixed positive mass, used for (7.150). O §§2–4 supplies the specialization, shell counts, parameter limits and the separate printed-clock proof on paper. No kernel proof of the entire asymptotic passage calculation is claimed.

### [Gaussian.lean](Gaussian.lean)

* `Point` means Cartesian coordinates, `selector` proves equality of labels iff the difference is $3(1+i)(a+ib)$ for integer $a,b$. `is_label`, `representatives` and `census` exhibit all 18 cosets and the 9/9 split. `exactSelection`, `selected` and `linear_num` connect the integer formulas and rational matrices. `matrices` proves trivial kernels for both slopes and $I-r_0$, equivalent to invertibility in finite dimension.
* `inert` verifies the residue norm test. `mu` and `similarity` compute the scalar valuation, isometry of $3R$ and exact 3-adic ratio in the unimodular coordinates. `archimedean` and `dimension` prove the bounding forms and strict inequalities used for MH1 and MH3. The identifications of $O_K$, the prime, valuation, operator bounds and the multiplication of bounds over labels are given explicitly in O §5. They are a paper reduction from number-field notation, not a Lean instantiation of a general number-field theorem.
* `trap` is the even difference. `invariant`, `largeStep` and `escape` cover all times. `test` and `growth` specify an unbounded threshold with an explicit modulus. `succeeds` uses existence of a strict hit, equivalent here to the minimum condition since squared radii are natural numbers. `mass`, `ratio`, `mem_disk` and `no_density_one` rule out every candidate set. Logarithmic weights use the reciprocal of the squared radius, and a full real-radius limit of 1 would hold on integer radii in particular. These are closed coordinate proofs, independent of any comparison of symbolic laws.
