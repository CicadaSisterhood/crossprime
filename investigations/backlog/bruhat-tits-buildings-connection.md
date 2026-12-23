# Bruhat–Tits Geometry of Hydra Actions

## Objective

Investigate whether Bruhat–Tits buildings provide a useful geometric realization of hydra branch actions, their compositions, and their relationships across non-Archimedean places.

The investigation should prioritize identifying naturally arising structures, determining what arithmetic and dynamical information they retain, and establishing whether existing results from building theory can be transported into the cross-prime research programme.

## Mathematical motivation

Let \(K\) be a global field and let \(H\) be a hydra whose branches are affine maps of the form

\[
H_j(x)=a_jx+b_j,
\qquad a_j\in K^\times,\quad b_j\in K.
\]

Each branch admits a representation in the affine subgroup of \(\operatorname{PGL}_2(K)\) via

\[
A_j=
\begin{pmatrix}
a_j & b_j\\
0 & 1
\end{pmatrix}.
\]

For every non-Archimedean place \(v\) of \(K\), the embedding into the completion \(K_v\) induces an action on the associated Bruhat–Tits tree

\[
\mathcal T_v
=
\mathcal B(\operatorname{PGL}_2(K_v)).
\]

Finite branch words consequently induce compositions of tree isometries. This provides a family of local geometric realizations of the same underlying affine branch system.

The distinguished boundary point at infinity fixed by the affine subgroup, together with the valuation-theoretic structure of the tree, may provide useful geometric interpretations of branch multipliers, translation terms, and residue-class constraints.

## Investigative questions

### 1. Branch and word geometry

- Characterize the actions induced by individual branches and finite branch words.
- Determine how valuations of word multipliers and translation terms manifest in vertex displacement, translation length, fixed-point sets, and boundary actions.
- Identify which arithmetic distinctions between branch words are preserved or lost under these realizations.

### 2. Selection and admissibility

- Investigate whether residue-class selection conditions admit natural representations through vertices, subtrees, boundary cylinders, or decorated tree structures.
- Determine whether admissible trajectories can be distinguished geometrically from arbitrary formal branch compositions.
- Identify any additional structure required to recover the selection mechanism.

### 3. Cross-prime geometry

- Investigate simultaneous realizations of hydra actions on Bruhat–Tits trees associated with distinct places.
- Determine whether diagonal actions on products or suitably restricted products of local trees expose arithmetic compatibility conditions.
- Explore whether disagreements between local geometric realizations provide meaningful cross-prime obstructions or invariants.
- Examine the relationship between these constructions and existing adelic formulations.

### 4. Hydra equivalence and hydraspace

- Determine how affine conjugation of hydrae interacts with their induced building actions.
- Investigate whether geometric equivalence of local actions induces meaningful equivalence relations on hydrae.
- Explore whether building actions furnish candidate local metrics, pseudometrics, or invariants on hydraspace.
- Determine whether such constructions interact naturally with hitting loci, wrong-value spectra, or other existing programme objects.

### 5. Transfer of existing mathematics

Survey relevant results concerning:

- Bruhat–Tits trees and their boundaries.
- Affine and solvable group actions on trees.
- Busemann functions and valuation-theoretic geometry.
- Bass–Serre theory.
- Products of trees and arithmetic group actions.
- Adelic and \(S\)-arithmetic geometric constructions.

Identify results whose hypotheses are satisfied by hydra-induced actions and investigate the consequences of transporting them into the programme.

## Initial test cases

Begin with computationally and theoretically tractable examples:

- The classical Collatz hydra at the selecting prime and auxiliary primes.
- Affine hydrae over rational function fields.
- Hydra families with controlled branch multipliers and translation terms.
- Affinely conjugate hydrae and hydrae sharing multiplier data while differing in translation or selection data.

Use these examples to establish what the geometric realizations can distinguish before pursuing general constructions.

## Limitations and safeguards

The affine matrix representation directly encodes branch maps and their compositions. Recovering the full hydra dynamics requires accounting for the selection mechanism.

Furthermore, the affine subgroup fixes a distinguished boundary point of each tree. The resulting actions may therefore exhibit substantial geometric degeneracy. Investigate this restriction explicitly, including whether it simplifies the relevant geometry or limits its expressive power.

No assumption should be made that a natural global building-based realization exists, that local realizations are faithful to all programme objects, or that building theory provides stronger results than existing valuation-theoretic methods.

## Expected deliverables

- A literature survey identifying relevant constructions and transferable results.
- A precise account of the information retained and discarded by the local geometric realizations.
- Worked examples over number fields and function fields.
- Candidate invariants, obstructions, or geometric formulations, where justified.
- An assessment of potential overlap with existing cross-prime, hydraspace, and hitting-locus investigations.
- A record of negative results and structural limitations.

## Scope and scheduling

This is an exploratory investigation prioritizing breadth over depth. It carries no commitment to a particular geometric realization and should neither depend upon nor block other investigative opportunities.

Further development should be contingent upon identifying concrete mathematical value beyond the initial affine representation.
