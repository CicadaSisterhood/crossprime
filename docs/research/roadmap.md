---
title: Crossprime Research Roadmap
status: provisional
created_on: 2026-12-16
revision: 0.1.0
---

# Crossprime Research Roadmap

## Purpose and authority

Crossprime is an independently grounded investigation of arithmetic dynamical systems, particularly piecewise affine systems with arithmetic branch-selection conditions. Siegel's *The Hydra Map and Numen Formalisms for Collatz-Type Problems* (arXiv:2601.17030v5, 29 November 2026) is a reference and source of research problems, not an axiomatic foundation. The immediate goal is not a proof of the classical Collatz conjecture.

This roadmap is provisional. Repository declarations, audited proofs, and mathematical correctness take precedence. Task 004 must reconcile this document against the actual implementation and Mathlib before architectural or task boundaries are adopted. See [task queue](task-queue.md) and [seminar findings](siegel-v5-errata.md).

## Objectives

- Develop reusable algebraic foundations for arithmetic dynamics, keeping admissibility distinct from unrestricted branch evaluation.
- Verify, correct, and generalize results concerning Hydra maps, symbolic evaluation, and numens.
- Determine what information is preserved or lost by symbolic, local analytical, probabilistic, and spectral representations, and when lost information can be recovered.
- Maintain reproducible experiments, machine-verified proofs, mathematical audits, and explicit provenance and priority records.

## Baseline to reconcile

The following is the planning baseline from the reading seminars and prior repository review, not a fresh kernel audit. Task 004 must locate the precise declarations, report their scope and dependencies, and correct any discrepancies.

| Existing work | Reported status / scope |
|---|---|
| Task 001 | Kernel-verified refutation of the formalized Proposition 3.1 and exact simultaneous similarity criterion. |
| Task 002 | Verified components concerning descent, normalization and distortion; proposed inverse-lattice condition; informal Theorem 6.1 counterexample. |
| `Crossprime.Exploration.Orbit` | Verified rational-pair identities and nonreturn components; full correspondence counterexample not yet verified. |
| Task 003 / FFACC | Verified function-field example, convergence, periodic-point classification and orbit classes. Prior literature establishes the example's mathematical result; do not claim discovery. |
| JerShuLattice | Exploratory residue-label, marked-torus and ramified Fourier investigations; check actual verification status. |

Repository: https://github.com/CicadaSisterhood/crossprime

FFACC is a known-good test case with independently established dynamics. Preserve its priority disclaimer and annotated bibliography.

## Dependency structure

A (algebraic foundations) and B (local analysis and finite symbolic evaluation) support Milestone I (verified counterexample). C (reconstruction of correspondence) follows, culminating in Milestone II (a corrected, independently defensible theory tested on FFACC). D (Frames/F-series), E (regularity), and F (spectral methods) are longer-term research streams; exploration can proceed in parallel. These are mathematical dependencies, not fixed calendar phases.

## A. Algebraic foundations — immediate

**A.1. Piecewise arithmetic systems.** Distinguish the arithmetic state space, ambient space, branch domains, branch maps and assembled map. Do not require invertibility or affinity at the most general layer unless justified. Recover existing Hydras and FFACC as specializations. Choose conventions explicitly and reuse Mathlib where appropriate.

**A.2. Common refinements.** Formalize partitions and their common refinement via nonempty intersections. Investigate pullbacks, congruence conditions and composition. Compare the existing common-refinement construction with Siegel's string formalism. A refinement should carry the relevant branch data, not merely a collection of sets.

**A.3. Itinerary domains.** For a chronological word $u=(j_0,\ldots,j_{n-1})$, let $P_k=H_{j_{k-1}}\circ\cdots\circ H_{j_0}$, with $P_0=\mathrm{id}$. Define

$$D_u=\bigcap_{k=0}^{n-1}P_k^{-1}(D_{j_k}),\qquad H_u=P_n.$$

Prove $H^n|_{D_u}=H_u|_{D_u}$, with appropriate ambient/state-space coercions. Siegel writes words in composition order, opposite to this chronological convention; choose one internal convention and prove the translation.

**A.4. Composition.** Establish empty-word, concatenation, pullback and iteration identities, including $D_{uv}=D_u\cap H_u^{-1}(D_v)$ for chronological concatenation. Avoid unnecessary injectivity assumptions. Investigate equivalence under refinement.

**A.5. Fixed points.** Prove the finite itinerary correspondence

$$\operatorname{Fix}(H^n)=\bigcup_{|u|=n}(\operatorname{Fix}(H_u)\cap D_u).$$

The union is interpreted in the arithmetic state space. This is a benchmark independent of analytical convergence. Prove as soon as prerequisites permit; its queue number is not a reason to delay it.

**Deliverable:** reusable finite symbolic arithmetic dynamics with explicit admissibility.

## B. Local analysis and finite symbolic evaluation — immediate

**B.1. Quadratic-field integration.** Reconcile the existing rational-pair witness with the quadratic-algebra model, ring of integers, ideal $(\sqrt2)$ and parity selection. Prefer the published witness over new examples unless audit finds a reason to change it.

**B.2. Descent.** Determine when a global linear operator extends continuously to a given completion. Reuse Task 002's projection-kernel criterion where applicable; account for local-component mixing. Do not assume arbitrary global linear maps descend.

**B.3. Distortion.** Distinguish upper and lower distortion $M_\ell(r)=\sup_{x\ne0}|rx|_\ell/|x|_\ell$ and $m_\ell(r)=\inf_{x\ne0}|rx|_\ell/|x|_\ell$. Treat uniform expansion, inverse bounds, lattice preservation and lattice reflection as separate properties. State finiteness and invertibility assumptions.

**B.4. Finite affine algebra.** Establish $H_u(x)=M_u x+C_u$, composition and repetition identities, and fixed-point formulas when $I-M_u$ is invertible. Keep this layer independent of topology.

**B.5. Finite numen.** For a proper uncentered system use seed $x_0=(I-r_0)^{-1}c_0$; for a centered system use zero. Distinguish $H_u(x_0)$ from the translation part $C_u$. Formalize digit encoding, padding and order. Appending high-order zero digits can preserve evaluation but change $M_u$; never infer that the multiplier descends to digit-equivalence classes without proof.

**B.6. Periodic convergence.** At a specified completion, prove convergence of the full sequence of digit truncations (including partial blocks), not just complete repetitions. For a periodic word with $\|M_u\|<1$, the limit is $(I-M_u)^{-1}C_u$. Establish compatibility with finite prefixes and rational digit encoding. Handle the all-zero word separately where needed. Haar measure and general interpolation are not prerequisites for this restricted result.

## Milestone I. Verify the counterexample to Theorem 6.1

Use the existing Task 002 witness, subject to repository reconciliation. In the seminar planning baseline it has rational-pair branches

$$R(a,b)=(6b,3a/2+3b),\qquad H_j(a,b)=R(a,b)+(0,33j/2),$$

with claimed $X_H(-2)=-9-18\sqrt2$ at the place above 3 and nonperiodicity under the assembled map. The witness specification must be checked against the actual report. Verify all hypotheses of the literal revision-5 theorem, the full truncation limit, and nonperiodicity. Keep any ambiguity in the source theorem explicit rather than silently repairing it. See Task 009.

## C. Reconstructing correspondence — following Milestone I

**C.1. Separate the theorems.** Distinguish finite itinerary correspondence, representation of genuine cycles by purely periodic strings, representation of formal fixed points by convergent periodic strings, converse for integral rational-argument values, and symbolic rigidity of the arguments themselves. Neither the false general converse nor unproved hypotheses may be imported as lemmas.

**C.2. Admissibility recovery.** Investigate when $\operatorname{Fix}(H_u)\cap\mathcal O_K\subseteq D_u$. Examine the existing inverse-lattice condition first. Distinguish detection of inadmissibility from persistence of a valuation escape. Test necessary versus sufficient conditions and isolate the scope of purely periodic versus prefixed words.

**C.3. Scalar specialization.** For scalar integral Hydra branches $a_jx+c_j$, the candidate derivation gives $\mathcal O_K\cap a_j^{-1}\mathcal O_K=\Lambda$. At primes dividing $\Lambda$, this implies $v(a_j)=-v(\Lambda)<0$ and a local one-way barrier. Formalize and determine exactly what follows for cycles and prefixes; a scalar cycle result alone does not prove the full eventual-periodic converse.

**C.4. Rational arguments.** For base $p\ge2$ (including composite bases interpreted via the inverse limit), eventual periodicity corresponds to rational digit expansions in $\mathbb Z_p$ with denominator coprime to $p$. Pure periodicity corresponds to the subset in the ordinary rational interval $[-1,0]$. Verify the precise statement in the chosen encoding. A finite prefix acts on the value of a periodic tail. Investigate whether integral rational-argument values force pure periodicity under repaired hypotheses (symbolic rigidity). This is a candidate, not a theorem in the general setting.

**C.5. Invariant subsets.** A periodic orbit of a map meeting a forward-invariant subset lies entirely in that subset. This can replace a faulty backward-integrality inference once local admissibility of the cycle and prefix are proved.

**C.6. FFACC benchmark.** Determine convergence domains, representations of its known periodic points, integral rational-argument values, and which repaired hypotheses and rigidity results hold. Compare with its independent dynamical classification; do not assume the correspondence in order to prove the benchmark.

**Milestone II:** a verified corrected correspondence theorem (or explicit family of scoped theorems), with independently checked hypotheses and a known-good application.

## D. Frames, F-series and topology-dependent convergence — exploratory

Preserve these earlier ideas as a distinct research stream; do not identify them with numens prematurely. Recover their existing definitions and research notes before formalization.

- D.1 Define place-specific convergence domains $\mathcal C_\ell$.
- D.2 Investigate overlap compatibility and common global lifts; convergence in two completions need not imply a common global value.
- D.3 Study compatibility with prefixing and digit deletion, including precise continuity/invertibility hypotheses.
- D.4 Compare overlap/refinement structures with algebraic common refinements without assuming equivalence.
- D.5 Review Siegel's *Infinite Series Whose Topology of Convergence Varies From Point to Point* (2023), and related literature before claiming novelty.

## E. Analytical regularity — medium-term

- E.1 Reconstruct Lemma 6.1, specifying local descent, seed, convergence, measurable representative and function class for uniqueness. Separate deterministic, almost-everywhere and uniform convergence. Correct the digit-density signs; handle uncentered bounds carefully.
- E.2 Investigate the exact prefix identity $X(n+p^Nz)-X(n+p^Nw)=M_u(X(z)-X(w))$ where all terms exist; exploit upper and lower distortion.
- E.3 Under uniform contraction prove quantitative Hölder estimates. Investigate pointwise regularity, cylinder-specific bounds, certified exclusion, and multifractal behavior under weaker hypotheses. Do not equate a norm growth bound with an exact local exponent without proof.
- E.4 Study noncommutative products and directional growth. Products of operator norms provide sufficient upper bounds; digit frequencies do not in general determine actual matrix-product growth. Review random matrix products and Lyapunov theory.

## F. Spectral arithmetic dynamics — longer-term

- F.1 Define symbolic probability spaces, initially uniform independent labels; distinguish them from distributions on admissible trajectories.
- F.2 Define pushforward measures directly, $\mu=(X_{H,\ell})_*\mu_p$. Derive $\mu=p^{-1}\sum_j(H_j)_*\mu$. Prove existence and uniqueness separately under appropriate conditions.
- F.3 Develop Pontryagin duality and induced maps $r^\vee(\chi)=\chi\circ r$. Derive the characteristic equation with dual operators, not an assumed self-adjoint scalar action.
- F.4 Continue JerShuLattice-related work on residue classes, annihilators, trace pairings, codifferents, and finite Fourier analysis with ramification.
- F.5 Compute or approximate local residue-class probabilities; compare with known-good examples and seek rigorous exclusion bounds.
- F.6 Investigate recovery of exceptional pointwise information. Rational symbolic arguments have Haar measure zero; the pushforward cannot distinguish arbitrary modifications on null sets. Study canonical representatives, regularity, functional equations, support and cross-place compatibility. This is a limitation of the distribution alone, not a proof that spectral techniques cannot inform periodicity.

## Research governance

Track mathematical status separately from priority/novelty: research question; conjecture; informal proof or counterexample; formal statement; kernel-verified proof; audited statement/proof fidelity. Record exact sources, assumptions, witness provenance, and whether claims have been independently checked. A Lean proof certifies its formal statement, not automatic fidelity to a published informal theorem. Preserve explicit attribution and no-priority disclaimers for known results.

Maintain reproducible experiments, verification scripts, axiom/dependency reports, annotated bibliographies and human review of foundational interfaces. Agent-generated recommendations are proposals until approved. Do not execute the provisional queue wholesale.
