# Measuring families of affine lattice rules

[Hydraspace brief](../../investigations/backlog/Metrics%20and%20Measures%20on%20Hydraspaces.md) · independent paper deductions by the lead. Start with Siegel, [v5](https://arxiv.org/pdf/2601.17030v5), Definitions 5.1–5.4 pp. 9–10 (local PDF examined), and [the project's specialization](../../Crossprime/Converse/Hydra.lean). Fix a number field with integral lattice $L=\mathbb Z^d$ in a basis, a selector lattice $J=D L$ of finite index and fixed representatives $b_j$. Use rational-linear branches. Then
$$B_j(b_j+Dz)=t_j+A_j z$$
parametrizes selected integrality exactly by integral $t_j,A_j$, with $\det A_j\ne0$ for invertibility. Evaluation at $0,e_i$ in the $z$ coordinates proves necessity and uniqueness. Restrict the constructions explicitly if imposing centering, properness or exact selection. No claim about all function-field conventions.

## A choice of observation changes proximity

| Construction | Meaning and limitation |
|---|---|
| Weighted sum of disagreements on a full-support probability on $L$ | A metric on assembled maps. The finitely many determining inputs above make every point isolated. Even pointwise convergence forces eventual equality. Restriction to a reachable subset gives only a pseudometric on rules. |
| Coefficient congruence modulo $\ell^n$ | Maximum $\ell$-adic entry distance is an ultrametric. Equivalent to congruent outputs for every selected input at that precision by the same finite probes. Independent of integral basis, choice of lifts and basis of $J$. Invariant under simultaneous integral affine isometries preserving the partition with consistent relabeling. |
| All finite places | First disagreement along the nested moduli $n!$ gives a profinite metric (distance $2^{-n}$ at first failure). The completion can gain singular matrices and nonglobal coefficients. For example nonzero scalar slopes tending to zero factorially. |
| Operator and translation sizes at infinity | Euclidean coefficient distance depends on bases and lifts and is discrete here. Bounded boxes support finite sampling. A decaying height weight such as $\exp(-\|\text{coefficients}\|_1)$ normalizes on any nonempty subfamily but depends on choices. |
| Observed transition frequencies or finite path laws | Total variation of laws under a fixed seed distribution defines a pseudometric, invariant under compatible transport of seeds and observations. Unobserved states or forgotten labels can hide differences. Pairwise orbit-distance infima require an isometric action for the usual triangle argument and can collapse nonclosed orbits. |

At a selector prime finite precision can be lost on iteration. In the scalar parity system $H(x)=\lfloor x/2\rfloor$ perturb both outputs by $2^n$. From zero the second output changes by $2^n+2^{n-1}$ for $n\ge1$. Thus one-step congruence need not persist. In general, for a prime $\ell$, losing at most the largest $\ell$-valuation $s$ of a Smith factor of $D$ per subsequent step suffices **locally** when selected labels agree, since $D^{-1}$ costs at most $s$ digits. For a multi-prime selector ensure agreement at all selector primes to determine the next label.

## A computable local law and an obstruction to global sampling

Take one branch with independent Haar entries of $A,t$ over $\mathbb Z_\ell$, conditioned on exact local selection. In Smith bases let $r$ count selector factors divisible by $\ell$, ordered first. The induced map
$$D^{-1}L_\ell/L_\ell\longrightarrow \mathbb Q_\ell^d/L_\ell,\quad z\mapsto Az$$
must be injective. It suffices to test elements killed by $\ell$, since every nonzero kernel contains such an element. Hence the first $r$ columns must be independent modulo $\ell$, an event of probability $\prod_{i=0}^{r-1}(1-\ell^{i-d})$. Global exact selection is the conjunction at the finitely many selector primes by primary decomposition. Singular matrices have Haar measure zero by induction on variables for a nonzero polynomial.

For **any fixed target** $x\in L_\ell$ the conditional chance of a local predecessor in this branch is
$$\Pr(x\in t+A L_\ell\mid\text{exact})=
\frac{1-\ell^{-1}}{1-\ell^{-(d-r+1)}}.$$
Indeed averaging over $t$ gives $|\det A|_\ell$ by lattice index. Complete the first $r$ columns to an integral local basis. In that basis the remaining independent uniform columns have a uniform square bottom block of size $n=d-r$, whose determinant has the same absolute value. For an unrestricted $n$-square matrix the minimum valuation $k$ in column one has mass $(1-\ell^{-n})\ell^{-nk}$. Extract $\ell^k$ and send the primitive vector to the first basis vector. The remaining determinant is independent with the size $n-1$ law. Averaging multiplies the expectation by $(1-\ell^{-n})/(1-\ell^{-n-1})$ at each step, telescoping from size zero. In particular full selector rank forces local surjectivity. For the binary rank-two fixture at 2 the chance is $2/3$.

Now take independent uniform integer boxes growing in every coefficient, with fixed selector and exact selection, **free translations**, and finitely many branches. Every fixed target has asymptotic probability zero of having even one global predecessor. For a finite set of nonselector primes apply CRT first at fixed powers. Local image membership is the decreasing intersection of solvability modulo those powers by compactness. Thus the upper density for one branch is bounded by the product of the displayed factors with $r=0$ over that finite set. Removing singular matrices costs density zero by polynomial root counting. As the set grows, the numerator product tends to zero (the reciprocal product dominates partial harmonic sums) and the denominator product stays positive since $d+1\ge2$. A finite union bound finishes. No interchange of an infinite sieve with box density is needed. In particular a fixed positive return has density zero. This says nothing about existence of *some* cycle or about shrinking targets.

The local Haar law lives on completed parameters. Global integral parameters are countable and Haar-null. Counting measure, box densities and discrete priors answer different questions. Centering destroys the free-translation proof for branch zero and forces a predecessor of zero. Holding $A$ fixed instead gives exact density $1/|\det A|$ for a uniform box of translations by coset counting. These changes matter for random integer linear systems even without dynamics.

## Precedents and open test

Wang and Stanley, [The Smith Normal Form Distribution of a Random Integer Matrix, v2](https://arxiv.org/abs/1506.00160v2), abstract, study modular and integer matrix densities. Poonen and Stoll, [A local-global principle for densities](https://math.mit.edu/~poonen/papers/pennstate.pdf), abstract and introduction, motivate attention to the large-prime tail. These are targeted precedents, not a priority search or an invocation of their theorems. The conditional calculation above is derived independently. An outside follow-up is a quantitative box bound for random integral systems $Az=x-t$ with a prescribed primitive subframe. Separate large-prime control from small-determinant contributions and first test dimension one. No rate is claimed here.

For the rank-two check at 2 the remaining scalar is uniform after the primitive column is removed. At modulus $2^h$ its image fraction is $2^{-\min(v_2(a),h)}$, with mean $2/3+4^{-h}/3$ by the geometric series. [Finite replay](../../investigations/portfolio/precision.py) enumerates the original matrices and full images through modulus 8, independently of this reduction.
