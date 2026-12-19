# Symbolic Transport Between Numen and Bernstein Addresses

## Setting

Consider the shortened Collatz map \(T\), with rational affine branches

\[
B_0(x)=\frac{x}{2},\qquad
B_1(x)=\frac{3x+1}{2}.
\]

Let \(X_3\) denote the 3-adic numen and \(\Phi\) the Bernstein inverse parity map, satisfying the respective functional equations

\[
X_3(j+2a)=B_j(X_3(a)),
\]

\[
\Phi(j+2a)=B_j^{-1}(\Phi(a)).
\]

Write \(Q_\infty=\Phi^{-1}\) for the forward parity encoding.

For a finite word \(v=j_0\cdots j_{k-1}\), written in least-significant-digit-first order, define

\[
B_v=B_{j_0}\circ\cdots\circ B_{j_{k-1}}.
\]

Let \(v^{\mathrm{rev}}\) denote word reversal and \(\overline v\) denote infinite periodic repetition.

## Proposition 1 — Purely periodic transport

For every nonempty binary word \(v\), there exists a unique rational number \(r_v\) such that

\[
X_3(\overline v)=\iota_3(r_v),
\qquad
\Phi(\overline{v^{\mathrm{rev}}})=\iota_2(r_v),
\]

where \(\iota_p:\mathbb Q\hookrightarrow\mathbb Q_p\) denotes the canonical embedding.

### Proof

Write

\[
B_v(x)=M_vx+C_v.
\]

If \(s\) is the number of nonzero digits in \(v\), then

\[
M_v=\frac{3^s}{2^k}\ne1.
\]

Consequently, \(B_v\) has a unique rational fixed point

\[
r_v=\frac{C_v}{1-M_v}.
\]

The numen functional equation identifies \(X_3(\overline v)\) with the image of this fixed point in \(\mathbb Q_3\). Convergence follows from 3-adic contraction when \(s>0\), and from the centered zero seed when \(s=0\).

On the other hand,

\[
B_v^{-1}
=
B_{j_{k-1}}^{-1}\circ\cdots\circ B_{j_0}^{-1}.
\]

The Bernstein functional equation therefore identifies \(\Phi(\overline{v^{\mathrm{rev}}})\) with the unique fixed point of \(B_v^{-1}\) in \(\mathbb Q_2\).

Since an invertible map and its inverse have identical fixed-point sets, both constructions recover the canonical images of \(r_v\). \(\square\)

## Proposition 2 — Admissible prefix transport

Let \(a=u\overline v\) be an eventually periodic numen address, where \(u\) is a finite word of length \(m\) and \(v\) is nonempty.

Suppose the formal periodic history associated with \(v\), together with the prefix transport associated with \(u\), constitutes a genuine integral Collatz history.

Then the global rational witness \(x\) of \(X_3(a)\) has purely periodic Bernstein address

\[
Q_\infty(x)
=
\overline{\operatorname{rot}_m(v^{\mathrm{rev}})},
\]

where \(\operatorname{rot}_m\) denotes left cyclic rotation by \(m\) positions.

### Proof

By Proposition 1, the periodic tail determines a rational fixed point \(r_v\) whose Bernstein address is

\[
Q_\infty(r_v)=\overline{v^{\mathrm{rev}}}.
\]

The numen functional equation gives the endpoint

\[
x=B_u(r_v).
\]

By the assumed admissibility of the prefix history, its branches coincide with the actual selections of \(T\). Hence

\[
x=T^m(r_v).
\]

The Bernstein–Lagarias conjugacy satisfies

\[
Q_\infty\circ T=S\circ Q_\infty,
\]

where \(S\) removes the least significant digit of an address.

It follows that

\[
\begin{aligned}
Q_\infty(x)
&=Q_\infty(T^m(r_v))\\
&=S^m(Q_\infty(r_v))\\
&=S^m(\overline{v^{\mathrm{rev}}})\\
&=\overline{\operatorname{rot}_m(v^{\mathrm{rev}})}.
\end{aligned}
\]

In particular, the resulting address is purely periodic. \(\square\)

## Interpretation

The resulting symbolic transport is

\[
u\overline v
\longmapsto
\overline{\operatorname{rot}_{|u|}(v^{\mathrm{rev}})}.
\]

It consists of two algebraically distinct operations:

- **Reversal of the periodic block**, arising from inversion of a finite affine composition.
- **Cyclic rotation of the reversed block**, arising from admissible forward transport along the corresponding arithmetic cycle.

No reversal of an infinite sequence is required. The finite prefix is absorbed into the phase of the periodic orbit.

The transport requires neither evaluation of the defining infinite series nor a map between the two completions. Its correctness is mediated by a shared global rational witness.

## Scope and limitations

The transport does not independently certify arithmetic admissibility, nor does it establish convergence for arbitrary Hydra numens. It translates between symbolic representations once the necessary arithmetic and analytic conditions hold.

The underlying argument uses inversion of finite compositions, uniqueness of their fixed points, admissible prefix transport, and forward symbolic conjugacy. These ingredients suggest a possible extension to general invertible affine Hydrae admitting suitable forward and backward coding constructions.

Such an extension is left open.

*Status: paper deduction; not formally verified.*