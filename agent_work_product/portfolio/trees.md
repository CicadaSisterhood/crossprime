# Bruhat–Tits tree portfolio: an end-height character

## Objective and status

Bounded follow-up to `investigations/backlog/bruhat-tits-buildings-connection.md`: identify a concrete result beyond embedding affine maps as matrices. This is an elementary deduction from the standard lattice-tree model, not a novelty claim or Lean formalization.

## Theorem (height drift of an affine word)

Let K_v be a non-Archimedean local field, O_v its valuation ring, varpi a uniformizer, and v(varpi)=1. Vertices of the PGL_2(K_v) Bruhat–Tits tree are homothety classes of rank-two O_v-lattices. The upper triangular subgroup fixes the end xi=[1:0]. Define L_n=O_v varpi^n e_1 + O_v e_2 and x_n=[L_n]. These vertices form an apartment toward xi. Give its Busemann height h the normalization h(x_n)=n, extended to the whole tree.

For an upper triangular matrix g=[[a,b],[0,d]], its projective action obeys

    h(g x) - h(x) = v(a/d)

for every vertex x. Hence the end stabilizer has a homomorphism to Z given by this height drift; the formula is projectively well-defined. The sign is fixed by the displayed choice of L_n and height.

For a finite word w in affine branches x -> a_j x + b_j, the product matrix is upper triangular with diagonal ratio A_w=product_j a_j (with repetitions in word order). Therefore

    drift_v(w) = v(A_w) = sum over letters j in w of v(a_j).

This is an additive local word invariant beyond the representation itself.

**Argument.** Diagonal classes shift the apartment by the valuation of the diagonal ratio. Upper unipotents fix xi and preserve each horosphere based at xi, so have zero height drift. Factor an upper triangular class into diagonal and upper-unipotent parts. Since the action fixes xi, its Busemann displacement is constant over vertices. The standard lattice model supplies the apartment and the normalization.

## Information retained and lost

The character retains only the valuation of the branch multiplier, thus an additive word statistic. Across a finite set S of places it gives the vector (v(A_w))_{v in S}, reminiscent of the valuation/divisor map for S-units.

It forgets the translation B_w, unit parts of A_w, and any distinction between words with equal valuation vectors. For instance, x -> x and x -> x+1 have the same character at every place but are different affine maps. Zero drift need not mean a uniform displacement bound over all vertices: elements in the kernel can move within horospheres. The character alone therefore cannot encode admissibility, hitting loci, or wrong-value spectra; it applies to arbitrary formal branch words.

## Residue selectors: limited encoding

At a base vertex, incident edges correspond to one-dimensional subspaces of L/varpi L, hence to P^1 of the residue field. A one-step selector that is exactly a condition on reduction modulo the maximal ideal can thus be represented by selected root directions, in chosen integral coordinates. For integral affine maps with unit slope, the action on these directions is reduction x -> a_bar x + b_bar.

This does not encode a general iterated selector automatically. Higher prime powers require deeper cylinders/horoballs; nonintegral coefficients require coordinate changes; selectors depending on additional state need decorations. The root-star construction is local and coordinate-dependent.

## Outside use and transfer limits

Cartwright, Kaimanovich and Woess’s paper studies random products in the affine group of a local field acting on its homogeneous tree. It identifies the common fixed end and proves random-walk results (including law of large numbers, central limit theorem, boundary convergence, and Poisson boundary identification) under its probabilistic hypotheses. The height character is a natural additive statistic to inspect for a random branch walk. The stated stochastic conclusions do not transfer to deterministic hydra-selected words without checking the probability/moment assumptions and representing selection as a process on the relevant state space.

## Sources consulted

1. D. I. Cartwright, V. A. Kaimanovich and W. Woess, “Random walks on the affine group of local fields and of homogeneous trees,” Annales de l'Institut Fourier 44 (1994), no. 4, 1243–1288, DOI [10.5802/aif.1433](https://doi.org/10.5802/aif.1433), [Numdam article](https://www.numdam.org/articles/10.5802/aif.1433/). Primary article; the abstract states the common fixed end and random-walk results. Transfer limitation above is this investigation's assessment.
2. W. Casselman, *The Bruhat–Tits tree of PGL_2* (2014 notes), [PDF mirror](https://ncatlab.org/nlab/files/CasselmanOnBruhatTitsTree2014.pdf), lattice construction and residue-field description of neighbors. Expository, not primary research. The height formula is derived here from the lattice action, not cited as a numbered theorem.

## Scope and follow-up

No Collatz or function-field computation was needed for this structural result. A useful later test is to compare finite words with equal multiplier valuation vectors but different translations at p=2 and an auxiliary prime. The main limitation is structural: the common fixed end makes height drift easy to compute, while discarding translation and selection data central to hydra dynamics.

## Retaining translation by marking a ball

In the ball model the vertex of $c+\pi^n O$ has height $n$ (the fixed end lies in the direction of decreasing height). Its lattice has generators $(\pi^n,0),(c,1)$. The parent is the ball one level larger. The image under $az+b$ is the ball of center $ac+b$ and height $n+v(a)$, directly proving the drift. For the base ball and its image the smallest common ancestor has height $m=\min(0,v(a),v(b))$, using $v(0)=+\infty$. Their distance is $v(a)-2m$. Thus even with slope one, translation by $\pi^{-r}$ moves the base vertex by $2r$ for $r>0$. Each individual unit-slope affine map fixes a sufficiently large ball.

For the shortened Collatz branches at 2, the selected balls $j+2\mathbb Z_2$ map onto the base ball. At 3 the two words 10 and 01 have the same slope $3/4$ but translations $1/2$ and $1/4$. Their images of the base ball are disjoint siblings at height one. This separates order even where displacement alone does not. The scalar picture does not cover a general rational-linear branch on a field extension.
