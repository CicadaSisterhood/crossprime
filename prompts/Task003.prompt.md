# Research Task 003 — A Function-Field Collatz Theorem

## 1. Objective

Develop a kernel-verified Lean formalization of a toy Collatz-type dynamical system over the polynomial ring $\mathbb F_2[t]$, constructed during our study of Section 5 of Siegel's *The Hydra Map and Numen Formalisms for Collatz-Type Problems* (arXiv:2601.17030v5).

The objectives are to:

- Establish a concrete, analytically tractable example of a function-field Hydra.
- Verify its proposed global convergence theorem.
- Formalize the underlying termination argument in a potentially reusable form.
- Provide a mathematically understood test case for subsequent investigations of the numen formalism.

This construction arose during a human–AI reading session.

All standing requirements in `AGENTS.md` apply.

## 2. Mathematical construction

Let

$$
F=K=\mathbb F_2(t),\qquad
\mathcal O_K=\mathbb F_2[t],\qquad
\Lambda=(t).
$$

The quotient $\mathcal O_K/\Lambda$ is canonically isomorphic to $\mathbb F_2$.

Define the affine branches on $K$ by

$$
H_0(f)=\frac{f}{t},
$$

$$
H_1(f)=\frac{(t+1)f+1}{t}.
$$

The associated piecewise map on $\mathcal O_K$ is

$$
H(f)=
\begin{cases}
H_0(f),& f(0)=0,\\
H_1(f),& f(0)=1.
\end{cases}
$$

Hereafter, even and odd refer to the constant coefficient of a polynomial being zero or one, respectively.

## 3. Preliminary results

Formalize and verify the following properties:

1. Both affine branches are invertible affine $F$-linear transformations of $K$.
2. Each branch maps its assigned ideal coset into $\mathcal O_K$.
3. The resulting map is a Hydra in the sense of Definition 5.3.
4. The Hydra is integral, proper, and centered in the senses of Definition 5.4.
5. Both $0$ and $1$ are fixed points.
6. Nonzero polynomials are mapped to nonzero polynomials.

Distinguish Siegel's technical definition of integrality from the weaker requirement that the assembled map preserve the polynomial ring.

## 4. Principal theorem

**Theorem.** Every nonzero polynomial in $\mathbb F_2[t]$ eventually reaches $1$ under iteration of $H$.

Formally,

$$
\forall f\in\mathbb F_2[t],\quad
f\ne0\implies
\exists n\in\mathbb N_0,\quad H^{\circ n}(f)=1.
$$

As corollaries, establish that:

- The only periodic points are $0$ and $1$.
- Every nonzero polynomial belongs to the irreducible orbit class containing $1$.
- The singleton containing $0$ constitutes the other irreducible orbit class.

## 5. Proposed proof strategy

The proposed proof uses two interacting measures of progress: polynomial degree and the $t$-adic valuation of $f+1$.

### 5.1 Even branch

For a nonzero even polynomial $f$,

$$
H(f)=\frac{f}{t},
$$

and therefore

$$
\deg H(f)=\deg f-1.
$$

### 5.2 Odd branch

For an odd polynomial $f\ne1$, rewrite the odd branch as

$$
H(f)=f+\frac{f+1}{t}.
$$

Since $f\ne1$ is odd, it has positive degree. Consequently,

$$
\deg H(f)=\deg f.
$$

Furthermore, in characteristic two,

$$
H(f)+1=\frac{t+1}{t}(f+1).
$$

Since $v_t(t+1)=0$, this gives

$$
v_t(H(f)+1)=v_t(f+1)-1.
$$

Thus consecutive applications of the odd branch strictly decrease the valuation of $f+1$ until an even polynomial is reached.

### 5.3 Well-founded termination

On the nonterminal state space

$$
S=\mathbb F_2[t]\setminus\{0,1\},
$$

consider the ranking function

$$
\rho(f)=\big(\deg f,v_t(f+1)\big)
$$

with values in $\mathbb N\times\mathbb N$, ordered lexicographically with degree as the primary coordinate.

Both coordinates are finite and well-defined on $S$.

For any $f\in S$ such that $H(f)\in S$:

- If $f$ is even, the primary coordinate strictly decreases.
- If $f$ is odd, the primary coordinate remains unchanged and the secondary coordinate strictly decreases.

Therefore,

$$
\rho(H(f))<_{\mathrm{lex}}\rho(f).
$$

By well-foundedness of the lexicographic ordering, no trajectory can remain in $S$ indefinitely.

Since nonzero polynomials cannot reach zero, every nonzero trajectory must eventually reach $1$.

## 6. Formalization considerations

Consult relevant results from Research Tasks 001 and 002 and existing investigations.

Investigate Mathlib infrastructure relevant to:

- `ZMod 2`, polynomial rings, and rational function fields.
- Polynomial degree, constant coefficients, and divisibility by the polynomial variable.
- Multiplicity, polynomial order, and valuations.
- Function iteration and lexicographic well-founded relations.

It is acceptable to represent the secondary ranking coordinate using the multiplicity of the polynomial variable in $f+1$, or an equivalent polynomial invariant, rather than constructing the entire $t$-adic completion.

Do not introduce an artificial finite valuation for zero merely to make the ranking function total. Restrict its domain appropriately or explicitly handle terminal states.

If a general Hydra interface has not yet been implemented, formalize the concrete polynomial map and its convergence theorem independently.

Where appropriate, separate:

1. The abstract termination argument.
2. The concrete polynomial dynamics.
3. Verification of the Hydra-specific properties.

The degree–valuation termination argument is an explicit research objective, not merely a suggested means of proving the principal theorem.

## 7. Deliverables

Produce:

- Lean formalizations of the construction, preliminary results, principal theorem, and corollaries.
- `Task003-results.md`, conforming to the research reporting requirements in `AGENTS.md`.
- An assessment of whether the termination machinery could be generalized to other function-field Hydras.

## 8. Authorization and scope

This is a formalization and implementation task.

Proceed with implementation following repository inspection.

A general investigation of function-field Collatz problems, literature priority, or numen constructions is outside the scope of this task. Capture questions arising in these areas for subsequent investigations.