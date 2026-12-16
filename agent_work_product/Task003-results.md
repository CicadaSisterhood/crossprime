# Task 003 · A function-field Collatz theorem

Every nonzero polynomial over the two-element field reaches 1 under the map in [Task 003](../prompts/Task003.prompt.md). The construction and degree–valuation strategy came from the human–AI reading session recorded there. The Lean proofs are in [Crossprime.FunctionField](../Crossprime/FunctionField.lean), under the namespace of that name. Import this module directly.

## Source and model

I checked Maxwell C. Siegel, [The Hydra Map and Numen Formalisms for Collatz-Type Problems, arXiv:2601.17030v5](https://arxiv.org/pdf/2601.17030v5), [local PDF](../resources/2601.17030v5.pdf), Definition 4.2 (p. 7), Definitions 5.2–5.4 and Remark 5.4 (p. 10). The definitions come from Siegel. The convergence theorem here concerns the prompt's example.

The verification specializes the definitions directly to B = ZMod 2, P = B[X] and K = F = RatFunc B with the specified integral ring P. It takes this model as given and does not develop a general global-field or Hydra interface. Tasks 001 and 002 concern norm factorization and higher-dimensional branch behavior. Neither result is needed for this one-dimensional argument.

* `ideal` and `ideal_bounds` identify the constant-coefficient kernel as the nonzero proper ideal (X). `residue` uses RingHom.quotientKerEquivOfSurjective with constant polynomial lifts. `residue_mk` verifies the projection.
* `affine` proves the scalar affine formula and bijectivity on K. Since F = K, scalar multiplication is precisely the form of a linear endomorphism in basis 1. Accordingly `proper` verifies that 1 minus the zero-branch slope is a unit, giving inverse multiplication by its reciprocal. `centered` checks the zero branch at zero.
* `clears` uses RatFunc.algebraMap_injective to reduce branch equality to a polynomial identity. `integral` uses X_dvd_iff to show that a polynomial output exists exactly when the input residue equals the branch label. This includes exclusion of every wrong coset. `assembled` supplies the actual output H on the right coset and `hydra` verifies (5.10) with the quotient projection.

## Kernel-verified dynamics

`fixed_zero` and `fixed_one` handle the terminals. For even nonzero f, `even_step` obtains X H(f) = f using X_mul_divX_add, hence nonvanishing and a degree drop of exactly one by natDegree_X_mul.

For odd f different from 1 put q = (f+1)/X. Then q is nonzero. Adding 1 back to Xq preserves its positive degree, so deg f = deg q + 1. Thus H(f) = f + q retains degree and cannot vanish. Also H(f)+1 = (X+1)q. The least exponent with nonzero coefficient is the X-adic order, since divisibility by X^k means precisely that all coefficients below k vanish. In `odd_step`, natTrailingDegree_mul and the nonzero constant coefficient of X+1 give order exactly one less than that of Xq. No completion is necessary.

`rank` only accepts states outside {0,1}. In particular f+1 is nonzero there by characteristic two. `descent` uses Prod.Lex with degree first. The generic `exits` applies wellFounded_lt.has_min to the ranks of a hypothetical infinite active trajectory. The next rank contradicts minimality. Combining exit with `nonzero` yields `converges` for all nonzero inputs.

`periodic` uses a sufficiently large multiple of any positive period to show a nonzero periodic input equals 1. For any nonempty preimage-invariant set, `contains_one` transports membership along iterates to 1 for every nonzero input. Consequently the only irreducible orbit classes are {0} and its complement. `classes` proves this equivalence including indecomposability under disjoint union.

## Verification and reuse

Ran `bash checks/task003.sh` successfully with Lean 4.29.0 and Mathlib v4.29.0 (8a178386ffc0f5fef0b77738bb5449d50efeea95) from the existing external environment. The script compiled the module in a fresh temporary build directory with warnings as errors. [The audit](../checks/Task003.lean) checked 18 signatures and reported only propext, Classical.choice and Quot.sound for each.

The exit theorem applies unchanged to any map with two natural-valued measures on active states. A candidate extension would use order at another irreducible polynomial of a difference from a fixed point. Each degree-preserving step must strictly lower that order, for example by removing one factor and multiplying by a coprime numerator. A degree increase or an order-preserving step would require a different argument. These conditions have not been verified for a wider family. No implication for classical Collatz is established.
