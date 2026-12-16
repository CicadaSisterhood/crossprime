# Task 001 · Verified results

Use `import Crossprime` for all results or `import Crossprime.Factorization` for the abstract theorem alone. Run `bash checks/task001.sh` from the repository to rebuild in a temporary directory and inspect signatures and axiom dependencies. The script uses Lean on PATH and existing package builds from ~/Research/Lean-v4.29.0 (override with LEAN_ENV_ROOT). It installs nothing. The verification run used Lean 4.29.0 and the [inventory's Mathlib checkout](Task001-inventory.md).

## Public results in namespace Crossprime

* [factors_iff_similar](../Crossprime/Factorization.lean) proves both directions for any family of real-valued absolute values on a field extension.
* [exists_normalized](../Crossprime/Factorization.lean) takes similarity alone. Its witnesses are μ = r(1) and u(z) = μ⁻¹r(z).
* [normalized_unique](../Crossprime/Factorization.lean) equates both witnesses of any two normalized factorizations. Normalized means u(1) = 1. Without this condition one may absorb a simultaneous unit of absolute value one into the scalar and its inverse into the isometry.

Factors existentially quantifies the witnesses of IsFactorization. The latter retains all three clauses of [§3, (3.12)–(3.14)](https://arxiv.org/pdf/2601.17030v5), reading μ and ϖ as the same scalar.

## Refutation

[Statement](../Crossprime/Statement.lean) takes the conjunction of the number and function field claims in Type 0. AtPrime uses the integral membership test for association, quantifying over representatives. Factors is invariant under equivalent choices by factors_congr. The formalization does not construct all function-field places or prove a general correspondence theorem for this test. The refutation needs only one actual place, constructed directly.

[The quadratic model](../Crossprime/SqrtTwo.lean) has t² = 2 and the diagonal map on coordinates (a,b) ↦ (a,2b). [PrimeTwo](../Crossprime/PrimeTwo.lean) proves (t)² = (2), ideal norm two, primality and uniqueness among primes containing 2. [Normalization](../Crossprime/Normalization.lean) chooses exponential base √2. Its v_rat proves restriction to the ordinary 2-adic norm for every rational, and v_two proves the value 1/2.

[Refutation](../Crossprime/Refutation.lean) proves SqrtTwo.counterexample for every associated representative at this singleton, SqrtTwo.normalized_counterexample for the explicit one, and not_proposition31 by instantiating the number-field branch. Here “normalized” in the counterexample name refers to the absolute value. The conclusion rules out **all** factorizations, including those with no condition on u(1).

The clean build passed with warnings treated as errors. The [audit](../checks/Task001.lean) reported only propext, Classical.choice and Quot.sound for each inspected result.
