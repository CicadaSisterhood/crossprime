# Research Task 002 — Beyond Scalar–Isometry Factorization

## Context

Our investigation of Proposition 3.1 of Maxwell C. Siegel's *The Hydra Map and Numen Formalisms for Collatz-Type Problems* (arXiv:2601.17030v5) has identified a counterexample to the proposition as stated and motivated an amended proposition characterizing scalar–isometry factorability in terms of simultaneous similarity.

The present task is an exploratory investigation of the transformations excluded by that characterization.

Consult the original paper, the existing Task 001 research artifacts and implementation, and the research notes exposed through the workspace's `research-notes` symlink. Establish the current state of the formalization before proceeding. Do not assume that proposed results have already been verified.

## Research objective

Investigate what mathematically useful structure, classifications, decompositions, or estimates can be recovered for invertible base-field-linear transformations that are not similarities with respect to one or more places of a global field.

The broader motivation is to determine whether the theory of Hydra maps can accommodate nonuniformly scaling branches without sacrificing the mathematical machinery that motivates Proposition 3.1.

This is a speculative research assignment. The questions below are starting points, not an exhaustive specification or a commitment to particular mathematical approaches.

You are encouraged to identify and pursue additional questions arising naturally from the investigation.

## Initial directions of inquiry

### 1. Canonical normalization

For an invertible F-linear transformation r on K, consider the decomposition

$$
r(z)=r(1)u(z),\qquad u(1)=1.
$$

Investigate the structure of the normalized factor u independently of whether it is an isometry.

Questions of interest include:

- What properties of r are preserved under normalization?
- What algebraic structure is possessed by the collection of normalized transformations?
- Does normalization induce a useful classification, quotient, group action, or decomposition of the space of invertible transformations?
- Can the scalar–isometry decomposition be understood as a special case of a more general structural result?

### 2. Local scaling and distortion

For a place P and nonzero z, consider the scaling function

$$
D_{r,P}(z)=\frac{|r(z)|_P}{|z|_P}.
$$

Investigate its properties, including:

- Its invariance under multiplication of z by nonzero base-field scalars.
- Its relationship to projective space, valuations, and local field structure.
- Its possible ranges and extremal values.
- Its behavior under composition, inversion, and scalar multiplication of transformations.
- Whether its behavior admits a useful finite, discrete, or piecewise description under appropriate hypotheses.
- Whether it suggests natural invariants measuring departure from similarity.

Distinguish properties valid for arbitrary invertible linear transformations from those requiring additional analytic or arithmetic hypotheses.

### 3. Bounded distortion and local continuity

Investigate the existence of constants satisfying

$$
0<m_P\leq M_P<\infty
$$

and

$$
m_P|z|_P\leq |r(z)|_P\leq M_P|z|_P
$$

for every z.

In particular:

- Characterize when an invertible F-linear transformation is bounded at a selected place.
- Determine when it extends continuously to the corresponding completion.
- Determine when its inverse is also bounded.
- Investigate how these properties depend on the extension K/F and the behavior of places under that extension.
- Examine the relationship between upper and lower scaling bounds and operator norms.
- Construct counterexamples to plausible but invalid generalizations.

Do not assume that finite dimensionality over the global base field automatically guarantees continuity with respect to an individual place.

### 4. Alternative decomposition and classification theorems

Investigate whether existing mathematical machinery provides useful replacements for scalar–isometry factorization in the non-similarity case.

Potentially relevant areas include:

- Non-Archimedean linear algebra.
- Lattices over discrete valuation rings.
- Elementary divisors and Smith normal form.
- Cartan-type decompositions.
- Filtrations induced by valuations.
- Local and global projective geometry.
- Simultaneous decompositions across multiple places.

These are suggestions, not requirements. Establish whether the relevant hypotheses actually apply before importing results from these areas.

Pay particular attention to distinctions between linear transformations over the global base field, its completion, and the completed extension field.

### 5. Implications for Hydra maps

Examine subsequent sections of Siegel's technical manual for dependencies on Proposition 3.1 or on related assumptions about the metric behavior of linear transformations.

For each significant dependency, determine whether the argument requires:

- Exact uniform scaling.
- Bounded distortion.
- Uniform contraction.
- Uniform expansion.
- Some weaker or alternative property.

Investigate whether suitable replacements could preserve the generality of the Hydra formalism.

Do not silently restrict the definition of a Hydra map to accommodate the amended proposition.

Where a downstream result appears to require repair, distinguish among:

1. An unnecessary invocation of Proposition 3.1.
2. A proof requiring a weaker replacement lemma.
3. A result requiring additional hypotheses.
4. A result that is genuinely false as stated.

Construct explicit witnesses or counterexamples where appropriate.

## Formalization mandate

Unlike a preliminary feasibility study, this task authorizes implementation of mathematically significant findings in Lean.

Use your judgment to identify results worth formalizing. Prioritize:

- General structural theorems.
- Useful characterization and equivalence results.
- Explicit counterexamples.
- Results with potential downstream applications to Hydra maps.
- Reusable mathematical infrastructure.

You need not formalize every elementary observation made during the investigation.

Prefer appropriately general theorem statements and existing Mathlib abstractions. Reuse Task 001 infrastructure where suitable.

Where a promising result cannot reasonably be formalized with the available infrastructure, document its mathematical statement, proposed proof, dependencies, and formalization blockers.

A failed formalization attempt is an acceptable research outcome. A misleadingly successful formalization is not.

## Research integrity

The following constraints are mandatory:

- Do not use `sorry`, `admit`, or new project-specific axioms to certify results.
- Do not silently strengthen hypotheses or weaken conclusions to obtain successful compilation.
- Do not present an unverified mathematical argument as a kernel-verified theorem.
- Do not present a formalized theorem as mathematically relevant without establishing its relationship to the motivating question.
- Do not conflate a failure of available Mathlib infrastructure with a mathematical obstruction.
- Do not claim mathematical novelty merely because a result is absent from Mathlib or unfamiliar to you.
- Preserve distinctions between Siegel's original statements, our previous findings, established external mathematics, and findings generated during this investigation.
- Audit the assumptions of significant formalized results using `#print axioms`.
- Preserve the pinned toolchain and existing project dependencies.
- Do not modify the Obsidian vault through the research-notes symlink.
- Do not modify previously established theorem statements without explicit researcher approval.

If an existing result appears incorrect, document the issue rather than silently repairing it.

## Deliverables

Produce a research report containing:

1. **Executive summary:** The most significant mathematical findings and their potential relevance.
2. **Investigation:** Questions pursued, mathematical arguments, examples, counterexamples, and abandoned approaches.
3. **Formalized results:** Exact Lean declarations, their mathematical interpretations, hypotheses, dependencies, and verification status.
4. **Downstream implications:** Identified dependencies in Siegel's formalism and possible repairs or extensions.
5. **Open questions:** Unresolved mathematical problems, conjectures, and promising directions for further investigation.
6. **Infrastructure assessment:** Relevant Mathlib capabilities and missing infrastructure.
7. **Researcher recommendations:** Which findings merit further investigation and why.
8. **Provenance and limitations:** Sources consulted, decisions made autonomously, and the boundaries of established results.

Organize new Lean modules coherently within the existing project. Keep exploratory results distinguishable from source-faithful formalizations.

Run the relevant builds and report their actual outcomes.

## Standard of success

Success is not contingent on discovering a new theorem, repairing every downstream result, or establishing a comprehensive theory of nonuniformly scaling Hydra branches.

Success consists in improving our mathematical understanding of this territory, establishing rigorous results where possible, and identifying worthwhile questions that were not apparent before the investigation.

Follow mathematically productive leads even when they depart from the initial questions. Exercise discretion about when an avenue has become disproportionately expensive relative to its apparent mathematical value.

Treat this as research, not as a checklist of implementation requirements.