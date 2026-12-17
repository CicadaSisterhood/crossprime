# Annotated Bibliography: Polynomial and Function-Field Collatz Analogues

**Initial literature review:** 2026-12-16  
**Related module:** `Crossprime.FunctionField`  
**Status:** Preliminary; non-exhaustive  
**Research method:** AI-assisted literature reconnaissance

## Context

During the exploratory formalization of Siegel's Hydra maps, a characteristic-two analogue of the shortened Collatz map was independently constructed over the polynomial ring $\mathbb{F}_2[t]$, viewed as the ring of integers of the global function field $\mathbb{F}_2(t)$ relative to its infinite place.

The construction and its global convergence properties were subsequently identified in the existing mathematical literature.

The following bibliography records relevant prior work, both to establish appropriate attribution and to identify potential directions for further investigation within the Hydra and numen formalisms.

## Directly Relevant Literature

### Hicks, Mullen, Yucas & Zavislak (2008)

Hicks, K., Mullen, G. L., Yucas, J. L., & Zavislak, R. (2008). *A Polynomial Analogue of the 3n + 1 Problem*. American Mathematical Monthly, 115(7), 615–622.

[DOI: 10.1080/00029890.2008.11920572](https://doi.org/10.1080/00029890.2008.11920572)

Introduces the polynomial Collatz map over $\mathbb{F}_2[x]$ of which the construction in `Crossprime.FunctionField` is a shortened variant. Establishes that every nonzero polynomial eventually reaches 1 and provides a quadratic upper bound on stopping time.

**Relevance:** Establishes prior publication of the underlying construction and its global convergence theorem.

### Alon, Behajaina & Paran (2024)

Alon, G., Behajaina, A., & Paran, E. (2024). *On the stopping time of the Collatz map in F₂[x]*. Finite Fields and Their Applications.

[arXiv:2401.03210](https://arxiv.org/abs/2401.03210)

Improves the quadratic stopping-time bound of Hicks et al. to $O(n^{3/2})$, where $n$ is the degree of the initial polynomial. Also investigates polynomial analogues of conjectures concerning classical Collatz stopping times.

**Relevance:** Provides stronger quantitative results against which future formalizations may be evaluated.

### Inselmann (2024; revised 2025)

Inselmann, M. *On the average stopping time of the Collatz map in F₂[x]*.

[arXiv:2401.12781v2](https://arxiv.org/abs/2401.12781v2)

Explicitly investigates the shortened polynomial Collatz map used in `Crossprime.FunctionField`. Establishes that the average stopping time of degree-$n$ polynomials is asymptotically $2n$ and supplies an alternative proof of the $O(n^{3/2})$ worst-case bound.

The analysis makes use of the formal Laurent series field $\mathbb{F}_2((x^{-1}))$.

**Relevance:** An exact match for the independently constructed map. Its use of the completion at infinity makes it particularly pertinent to cross-prime analysis.

## Generalizations and Related Literature

### Nichols (2018; published online 2016)

Nichols, D. *Analogues of the 3x + 1 Problem in Polynomial Rings of Characteristic 2*. Experimental Mathematics, 27(1), 100–110.

[DOI: 10.1080/10586458.2016.1227734](https://doi.org/10.1080/10586458.2016.1227734)

Investigates characteristic-two generalizations of polynomial Collatz dynamics and establishes an analogue of Terras's results concerning the asymptotic distribution of stopping times.

**Relevance:** Background for extending the construction beyond the simplest polynomial ring and investigating its geometric and statistical properties.

### Behajaina & Paran (2023)

Behajaina, A., & Paran, E. (2023). *The Collatz problem in Fₚ[x] and Fₚ[[x]]*. Finite Fields and Their Applications, 91, 102265.

[DOI: 10.1016/j.ffa.2023.102265](https://doi.org/10.1016/j.ffa.2023.102265)

Extends polynomial Collatz dynamics to arbitrary prime fields, establishes eventual periodicity with quadratic stopping-time bounds, classifies cycles, and investigates the corresponding dynamics on formal power series.

**Relevance:** Particularly useful for studying the relationship between polynomial dynamics and dynamics on non-Archimedean completions.

### Behajaina & Paran (2025)

Behajaina, A., & Paran, E. (2025). *The Collatz map analogue in polynomial rings and in completions*. Discrete Mathematics, 348(1), 114273.

[arXiv:2312.00390](https://arxiv.org/abs/2312.00390) | [DOI: 10.1016/j.disc.2024.114273](https://doi.org/10.1016/j.disc.2024.114273)

Generalizes polynomial Collatz constructions to arbitrary commutative coefficient rings. Establishes eventual periodicity in positive characteristic and characterizes eventually periodic formal power series over finite rings.

**Relevance:** Provides a broader algebraic framework for investigating generalized Collatz dynamics and their completions.

### Gallardo & Rahavandrainy (2026)

Gallardo, L. H., & Rahavandrainy, O. (2026). *A variant of Collatz's conjecture over binary polynomials*. Revista de la Unión Matemática Argentina, 69(1), 295–302.

[DOI: 10.33044/revuma.5555](https://doi.org/10.33044/revuma.5555)

Investigates a distinct binary polynomial Collatz analogue involving the factors $x$ and $x+1$.

**Relevance:** Provides an additional family of examples for investigating the expressive power of Hydra maps and the role of different prime ideals.

## Connection to Cross-Prime Analysis

Siegel, M. C. (2024). *(p,q)-adic Analysis and the Collatz Conjecture*.

[arXiv:2412.02902](https://arxiv.org/abs/2412.02902)

Siegel, M. C. (2026). *The Hydra Map and Numen Formalisms for Collatz-Type Problems*.

[arXiv:2601.17030v5](https://arxiv.org/abs/2601.17030v5)

These works provide the theoretical framework motivating the present formalization project. Siegel's generalized treatment of Hydra maps over global fields naturally accommodates polynomial Collatz analogues.

Potential directions for investigation include:

- Recovering established polynomial Collatz results through the numen formalism.
- Relating existing analyses of formal Laurent series to cross-prime analysis.
- Investigating structural differences between characteristic-zero and positive-characteristic Hydra dynamics.
- Using fully understood polynomial dynamical systems as test cases for generalized correspondence principles.

These are exploratory research directions, not claims of novelty.

## Assessment of Originality

| Component | Status |
|---|---|
| Polynomial Collatz construction | Previously published |
| Shortened polynomial Collatz map | Previously published |
| Global convergence theorem | Previously established |
| Lexicographic descent argument developed in this project | Originality not established |
| Lean formalization | Priority not established |
| Integration with the Hydra and numen formalisms | Subject to further investigation |

## Limitations

This bibliography is the product of a preliminary literature search rather than a comprehensive review. Not all cited proofs have been examined in full. In particular, a detailed comparison between the project's lexicographic descent argument and existing convergence proofs remains outstanding.

No claim of mathematical novelty, priority, or first formalization follows from this review.