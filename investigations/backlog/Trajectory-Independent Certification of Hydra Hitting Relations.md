---
status: deferred
created_on: 2026-12-17
---

# Trajectory-Independent Certification of Hydra Hitting Relations

## 1. Purpose and disposition

Investigate whether membership in a Hydra hitting locus can be certified using arithmetic, algebraic, or geometric information without constructing an actual trajectory or a formal symbolic history. Classical Collatz is a distinguished universal certification problem, not the sole measure of the programme's success.

**Disposition:** Park pending completion of the current Crossprime research gate. On resumption, reconcile terminology, hypotheses, and dependencies against the then-current research corpus before implementation or promotion of any conjecture. This note is a working investigation brief, not a literature review or formally verified result. It does not supersede existing gate tasks.

### Intellectual provenance

The motivating questions arose independently: a sophomore-year observation of an orbit equation and a proposed comparison of its formal solutions with actual trajectories; and a 2026 investigation of certificates for membership in the set of maps taking a fixed point to a fixed target. The present formulation connects these questions using the vocabulary developed in Crossprime. No priority or novelty claim is made.

## 2. Ambient data and hitting loci

Fix a global field $K$, a specified ring of integers $O$, and a proper nonzero selecting ideal $\Lambda\subset O$ with finite quotient $J=O/\Lambda$. In the function-field setting, specify the choice of ring of integers explicitly. Let $\mathscr H_\Lambda(K)$ denote the admissible Hydras with these ambient data. Use the current Crossprime definition of the allowed invertible linear parts; scalar multiplication is a special case.

A branch has the form $H_j(x)=r_jx+c_j$, selected by $x\bmod\Lambda=j$, and maps its selecting coset into $O$. Distinguish ordinary coset preservation of integrality from exact integrality (Siegel's integral condition). Properness, centering, and exact integrality are optional restrictions on the parameter space, not implicit in the hitting relation.

Define

$$\mathscr L_\Lambda(z,w)=\{H\in\mathscr H_\Lambda(K):\exists n\geq0,\ H^n(z)=w\}.$$

The convention $n\geq0$ makes $z=w$ an immediate hit. Hitting does not require the target to be fixed or periodic. For a fixed Hydra, the corresponding fiber is the set of starting points that hit $w$. Both fibers arise from the incidence relation

$$\mathcal R_\Lambda=\{(z,w,H):H\in\mathscr L_\Lambda(z,w)\}.$$

For a domain $D\subseteq O$, simultaneous hitting is represented by $\bigcap_{z\in D}\mathscr L_\Lambda(z,w)$. Finite intersections interpolate between individual and universal hitting questions.

## 3. History-indexed parameter geometry (baseline, not the desired certificate)

For a chronological word $\mathbf j=(j_0,\ldots,j_{n-1})$, define the formal affine composition

$$H_{\mathbf j}(z)=M_{\mathbf j}z+X_{\mathbf j},$$

$$M_{\mathbf j}=r_{j_{n-1}}\cdots r_{j_0},\qquad X_{\mathbf j}=\sum_{i=0}^{n-1}r_{j_{n-1}}\cdots r_{j_{i+1}}c_{j_i}.$$

Empty products are identities. The order matters for general linear parts. The endpoint condition $M_{\mathbf j}z+X_{\mathbf j}=w$ is polynomial in scalar parameters, or a polynomial system in matrix and translation coordinates after choosing a basis. The actual history locus additionally requires each intermediate state to lie in its prescribed selecting coset. Denote this admissible locus by $V_{\mathbf j}(z,w)$. Then

$$\mathscr L_\Lambda(z,w)=\bigcup_{\mathbf j\in J^*}V_{\mathbf j}(z,w).$$

A bounded hitting-time locus is a finite union; first hitting time gives disjoint strata. These are arithmetic loci cut out by polynomial identities and congruences, not automatically algebraic subvarieties in their entirety. Formal composition gives a correspondence over the shared parameter space; concatenation corresponds to composition, subject to admissibility.

For fixed admissible linear parts, choose representatives $a_j$ and write $H_j(x)=r_j(x-a_j)+b_j$, with $b_j\in O$. In a number field, the parameter space of translations is an additive lattice. For a fixed word, endpoint and selecting-coset conditions are affine linear equations and congruences. Their common solution set is empty or a coset of an additive subgroup of that lattice. Centering fixes $b_0=0$ with $a_0=0$. Exact integrality is equivalent to $O\cap r_j^{-1}(O)=\Lambda$ for each branch in this parameterization. These statements are elementary deductions, subject to reconciliation with the precise linear-part conventions of the parent programme.

This baseline gives useful comparison data but does **not** meet the trajectory-independent objective.

## 4. Worked arithmetic baseline: the shortened integer family

Fix $K=\mathbb Q$, $O=\mathbb Z$, $\Lambda=2\mathbb Z$, and positive odd $q$. Set $T_q(x)=x/2$ on even integers and $(qx+1)/2$ on odd integers. These are proper, centered, exactly integral Hydras. Let $S(z)=\{q>0:q\text{ odd},\ T_q^n(z)=1\text{ for some }n\geq0\}$.

For a length-$n$ word with $k$ odd steps at zero-based positions $d_0<\cdots<d_{k-1}$, the formal endpoint equation is

$$2^nw=q^kz+\sum_{i=0}^{k-1}2^{d_i}q^{k-1-i}.$$

For odd integral $q$, integral endpoints imply admissibility of this finite word: a first incorrect parity selection produces a state of negative 2-adic valuation; each subsequent formal branch decreases that valuation by one, since its multiplier numerator is odd and its additive numerator is integral. Thus the final state cannot be integral. This is a family-specific deduction, not an assertion for arbitrary Hydras.

For $z>0$, write $z=2^au$ with $u$ odd. If $u=1$, every parameter hits. Otherwise, writing $d=\operatorname{ord}_u(2)$, the distinct parameters

$$q_m=(2^{md}-1)/u,\qquad m\geq1,$$

all hit 1: the initial even steps reach $u$, the next step reaches $2^{md-1}$, and even steps finish the hit. This classifies the positive odd parameters whose first hitting history contains exactly one odd step. In particular $S(z)$ is infinite for every positive $z$.

For $z>0$, $w=1$ and a fixed word containing at least one odd step, the endpoint polynomial is strictly increasing in positive $q$, so it determines at most one positive parameter. Reduction modulo $q>1$ also gives $\operatorname{ord}_q(2)\mid n-d_{k-1}$.

These deductions motivate parameter-space questions (density, simultaneous hitting, rigidity, and higher odd-step strata), but the one-odd-step construction is history-derived and is not evidence of a trajectory-independent discovery method. Keep such investigations subordinate to the certification objective unless separately scoped.

## 5. Certificate semantics and research obligations

Let $\mathcal C$ be a specified language of finite certificates and $V(K,O,\Lambda,H,z,w,C)$ an effective verifier. Require soundness:

$$V(K,O,\Lambda,H,z,w,C)=1\Longrightarrow H\in\mathscr L_\Lambda(z,w).$$

The desired certificate must not require a formal or actual trajectory, including compressed histories, as a witness. Distinguish the following obligations:

- **Soundness:** establish the implication above for all inputs in the declared scope.
- **Expressiveness:** characterize which successful instances admit certificates in the language. Completeness is a research question, not an assumption.
- **Verification:** check the certificate without constructing a trajectory or formal history.
- **Discovery:** construct certificates without first finding a trajectory or formal history. This is a separate, stronger operational requirement than trajectory-independent verification.
- **Complexity:** study certificate size, discovery and verification costs, and dependence on parameter and input size. Avoid equating absence of orbit traversal with efficiency.

Trajectories may be used as independent experimental ground truth, not as inputs to the candidate discovery procedure. Define the admissible computational operations and audit dependencies before claiming trajectory independence; merely hiding traversal inside a subroutine does not qualify. A certificate may reason about all transitions symbolically or quantify over states without enumerating a particular history.

For each certificate language define its certified locus

$$A_{\mathcal C}(z,w)=\{H:\exists C\in\mathcal C,\ V(K,O,\Lambda,H,z,w,C)=1\}.$$

Soundness gives $A_{\mathcal C}(z,w)\subseteq\mathscr L_\Lambda(z,w)$. Study independently defined arithmetic subsets of this locus and their coverage. A certificate for a whole parameter family can be instantiated at an individual Hydra. Do not assume certified loci are algebraic, decidable, or effectively enumerable without stating the relevant hypotheses (effective finite certificate enumeration and verification would imply effective enumerability for effectively presented inputs).

## 6. Candidate certificate mechanisms

### 6.1 Well-founded descent

A sufficient abstract criterion is a domain $D$ containing $z,w$, a well-founded strict order on $W$, and a function $\rho:D\to W$ satisfying, for every $x\in D\setminus\{w\}$,

$$H(x)\in D,\qquad \rho(H(x))<\rho(x).$$

An infinite orbit avoiding $w$ would contradict well-foundedness. To be investigation-ready, restrict $D$ and $\rho$ to a specified finite representation and require checkable proofs of the conditions. An orbit-derived ranking function is excluded as a discovery method.

Baseline: $T_1(x)=\lceil x/2\rceil$ on positive integers. For $x>1$, $1\leq T_1(x)<x$. Positivity and ordinary integer descent certify every positive input without computing its orbit.

### 6.2 Other candidate mechanisms (open)

- Height or norm descent, possibly through a certified trapping region; contraction alone does not establish hitting a particular point.
- Valuation, ideal-theoretic or local-global conditions; distinguish necessary constraints from sufficient hitting criteria.
- Algebraic identities or operator relations that imply hitting without specifying a word.
- Structural classification of invariant or recurrent sets, coupled with a proof that every relevant orbit reaches the classified region.
- Transport through marked conjugacy to a known-good Hydra. Require intertwining and transport of both endpoints; do not infer preservation of a fixed hitting question from unmarked conjugacy.
- Parametric certificates that establish hitting simultaneously over a family of Hydras or starting points.

These are proposed mechanisms, not established general certificate constructions. Negative certificates (e.g. an invariant set containing the start and excluding the target) are useful for soundness testing, but nonmembership certification is a secondary question.

## 7. Classical Collatz as universal certification

For the shortened classical map $T_3$, the positive-integer Collatz conjecture is equivalent to $3\in\bigcap_{z>0}S(z)$. A sufficient proof strategy is to construct a function

$$f:\mathbb Z_{>0}\to\mathcal C$$

and prove its totality and

$$\forall z>0,\quad V(\mathbb Q,\mathbb Z,2\mathbb Z,T_3,z,1,f(z))=1.$$

Soundness then proves Collatz. The ordinary unshortened map has the same positive hitting property. The claim is not over all integers: zero and negative cycles obstruct that formulation.

A program that produces valid certificates for tested inputs is not a proof of totality. A procedure that searches for a successful history merely relocates the original termination problem. Even a genuinely trajectory-independent procedure requires an independent proof of totality and validity. No assertion is made that a suitably restricted certificate language is complete or that such a producer exists.

## 8. Deferred investigation plan

| Stage | Work | Exit evidence |
|---|---|---|
| 0. Reconciliation | Complete current research gate; reconcile this note with current definitions, Conditions A/B, exact integrality, admissibility and known counterexamples. Check relevant literature. | Dependency map; corrected statements; explicit scope and gate decision. |
| 1. Known-good cases | Extract structural convergence arguments from FFACC (subject to confirming the existing proof and its hypotheses) and elementary integer examples such as $T_1$. | At least one fully specified trajectory-independent certificate and proof of soundness. |
| 2. Language design | Abstract certificate mechanisms; specify representation, verifier, discovery constraints and arithmetic domains. | Formal specification, proof obligations and independence audit. |
| 3. Experimental validation | Use known-good cases, successful points in non-universal Hydras, and independently established non-hitting examples. | Reproducible tests, counterexamples and explicit distinction between rejection, unknown and nonmembership. |
| 4. Expressiveness | Investigate certified subloci, limitations, parameter deformations and simultaneous hitting. | Proved inclusions or counterexamples; clear boundaries of each certificate language. |
| 5. Uniform production | Seek provably total certificate producers on restricted domains and families before considering classical Collatz. | Totality and validity proofs, or documented obstructions. |

Finite experiments cannot establish soundness or completeness. A timeout in orbit search is not evidence of nonmembership. An unsuccessful certificate search is not evidence of non-hitting. Preserve reproducibility and record exact parameter domains, hypotheses, and independent ground truth.

## 9. Instructions for later Codex reconciliation

1. Read the completed gate artifacts and current Hydra definitions before adopting any terminology or result here.
2. Compare the elementary deductions in sections 2–4 against existing proofs and counterexamples; flag discrepancies rather than silently repairing or promoting claims.
3. Identify which existing results actually support trajectory-independent certification, as opposed to formal-history admissibility. In particular, Conditions A/B may simplify history verification without solving this programme's stronger problem.
4. Locate the FFACC convergence proof and assess whether its argument yields an effective, finitely represented certificate language and a discovery procedure independent of trajectories.
5. Conduct a literature review covering termination/ranking functions, arithmetic dynamics, parameterized Collatz maps, invariant synthesis, and proof certificates. Do not assume novelty from the present formulation.
6. Recommend a narrowly scoped first investigation with falsifiable hypotheses, test fixtures, proof obligations and exit criteria. Keep this programme deferred until explicitly authorized after the gate; do not modify active research tasks merely because this note exists.

## 10. Central research question

Which arithmetic or geometric properties of a Hydra and its marked endpoints certify membership in a hitting locus without constructing a formal or actual trajectory, and on what domains can such certificates be produced by a provably total function?
