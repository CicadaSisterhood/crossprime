# Intrinsic state spaces for Hydra dynamics

Crossprime · Research ground · 17 December 2026

**Status.** Exploratory. The constructions below pose alternatives for investigation. No preferred state space or implementation is prescribed.

## What would an intermediate space have to do?

The [correspondence review](../../docs/research/correspondence-after-task009.md) asks how a formal periodic tail could certify a genuine orbit. An auxiliary set with good inverse images suffices for one proof. A space intended to represent the dynamics has a different burden. It must say which histories exist, which histories can be distinguished and what survives arithmetic evaluation.

The seminar objection is fundamental. There is no a priori reason for a suitable object to lie between $O=\mathcal O_K$ and $K$ under inclusion. It may have multiple states over one point, no multiplication, a partial evaluation map or poor separation properties. Even the choice of topology needs justification. Judge each proposal by what it preserves and what it costs.

## Three constructions to compare

### 1. Arithmetic localization

For $S$ the prime ideals dividing $\Lambda$, put

$$
D_S=\{y\in K: |y|_v\le1\text{ for all }v\in S\}.
$$

Scalar multiplication respects the separate valuations. For a scalar slope $a_j$, exact integrality gives $O\cap a_j^{-1}O=\Lambda$ by subtracting the branch value at a lift. At each selecting prime this forces $-v(a_j)=v(\Lambda)>0$. Pulling back a local integral output therefore recovers the correct local input coset. This explains why localization appears naturally in the scalar proof.

General rational-linear operators can mix primes over a split rational prime. Conjugation exchanging two primes can carry an element integral at one and nonintegral at the other out of the first local ring. A single selected factor may lose information needed even to define the action continuously.

Grouping all factors over $q$ gives a finite-dimensional $\mathbb Q_q$-space $K\otimes\mathbb Q_q$ with marked lattices $\Lambda\otimes\mathbb Z_q\subseteq O\otimes\mathbb Z_q$. This resolves extension of rational-linear operators. Task 009 already has only one factor over 2 and still fails backward admissibility. Retain the grouping as a control for one specific defect.

### 2. Formal histories and their admissible subset

For an alphabet $J$, take invertible affine branches on $K$ and write

$$
\mathscr T=\{((j_n),(x_n))\in J^{\mathbb N_0}\times K^{\mathbb N_0}:
x_n=B_{j_n}(x_{n+1})\}.
$$

The left shift $\sigma$ forgets the outermost edge. Evaluation $\pi$ records $x_0$. Exact global integrality identifies histories entirely in $O$ with genuine infinite backward orbits carrying their forced labels. On that subset $H\pi\sigma=\pi$. The shift moves toward predecessors. In general $\pi\sigma$ is not $H\pi$.

**A degeneracy to exploit.** Given any endpoint and any stream, the recursion $x_{n+1}=B_{j_n}^{-1}(x_n)$ determines a unique formal history. Thus as a set $\mathscr T$ is just $K\times J^{\mathbb N_0}$. With discrete $K$ and the product topology this identification is a homeomorphism, since each coordinate uses finitely many labels. The raw construction imposes no analytic selection at all.

Compare three restrictions.

- **Arithmetic.** Require every coordinate in $O$, or test a specified local lattice at every depth.
- **Analytic.** Require each coordinate to agree with the zero-seeded limit of the corresponding shifted stream at a specified place. A global lift is extra data when existence has yet to be proved.
- **Periodic.** Require $\sigma^k\xi=\xi$, or allow a finite prefix before repetition. Periodic labels alone do not force a periodic state when the initial endpoint is free.

Task 009 gives the analytic, eventually periodic history $(x,w,w,\ldots)$ with integral endpoint and nonintegral tail. It does not establish that a genuine infinite backward orbit over the same endpoint exists. Any proposed collision of two restricted histories needs its own witness.

An infinite backward orbit requirement can also discard legitimate starting states without predecessors. Include finite histories if the intended question concerns hitting or transient dynamics. Every cycle phase does possess an infinite periodic history.

### 3. States defined by observations

Start with candidate histories and a family of experiments. Identify two histories exactly when all experiments give the same answers. Include shifted experiments to make the equivalence shift invariant. Compare the resulting quotient with the original arithmetic state space.

For periodic classification one could observe residue labels, local integrality at each depth, equality of two coordinates and arithmetic endpoint tests. Recording all coordinate values would settle separation by construction and may preserve far more information than the question needs. Conversely, adding “is a genuine cycle” as a primitive observation would assume the desired classification.

There is no canonical smallest family until the allowed experiments and target distinctions are fixed. A compact representation may introduce points that no global history realizes. The [duality note](state-measure-duality.md) proposes a finite test for this issue.

## A comparison exercise

For each candidate record the state, time direction, evaluation domain, criterion for a genuine edge, and an example of information lost. Use the same cases throughout.

| Case | Required explanation |
|---|---|
| Task 009 | Where does the first inadmissible predecessor appear? |
| Corrected zero-label pair, pending review | Can a genuine cycle remain inaccessible from the seed? |
| Scalar branch with exact parity | Which local conditions recover the label without global inverse integrality? |
| Split-prime conjugation | Which projection prevents a continuous action? |
| Task 003 function field | Can the definitions be transported without importing number-field assumptions? |

An informative negative result would be two systems indistinguishable by a proposed observation scheme but with different answers to a fixed arithmetic question. An informative positive result would be a factorization of that answer through a strictly smaller quotient, with the hypotheses exposed.
