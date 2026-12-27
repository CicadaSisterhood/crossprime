# Bounded comparison: integral wrong values in widths one and two

**Scope.** This is the bounded comparison requested by `investigations/backlog/integral-wrong-values.md`: exact local seed sets for the matched C05/W03 systems, short words, and a test of whether the one-branch index predicts wrong-value frequency. The computations below are independent paper deductions and exact-rational replay, not Lean formalizations. They make no novelty claim.

## Models and local exactness

Work over $V=\mathbb Q_2^2$, $L=\mathbb Z_2^2$, and $J=2\mathbb Z_2\times\mathbb Z_2$. Both systems use
\[
R=\begin{pmatrix}0&6\\3/2&3\end{pmatrix},\qquad B_j(z)=Rz+jc,
\]
with selector $j=a\bmod 2$. C05 uses $c=(0,33/2)$; W03 changes only this translation to $c=(26,43/2)$.

For $z=(a,b)\in L$, the second coordinate of $B_j(z)$ is
\[
\frac{3a+6b+33j}{2}\quad\text{(C05)},\qquad
\frac{3a+6b+43j}{2}\quad\text{(W03)}.
\]
In either case it is integral exactly when $a\equiv j\pmod2$; the first coordinate is integral. Thus both satisfy the stated local selector test. Also \(\det R=-9\), so \(\delta_j=v_2(\det R)+v_2([L:J])=0+1=1\) for every branch in both systems.

## Exact width-one and width-two comparison

Words are written in composition order, so `10` means $B_1\circ B_0$. The set $A_v$ is the actual prescribed itinerary set, $I_v$ the integral-endpoint set, $F_v=I_v\setminus A_v$, and $W_v$ the seeds in $I_v$ where the formal endpoint differs from the actual iterate.

For width one, exact local selection gives $A_j=I_j=b_j+J$, the parity-$j$ coset, hence $F_j=W_j=\varnothing$, despite \(\delta_j=1\).

For width two,
\[
R^2=\begin{pmatrix}9&18\\9/2&18\end{pmatrix},\qquad
B_{10}(z)=R^2z+c,\qquad B_{01}(z)=R^2z+Rc.
\]
The selector domains and actual endpoints follow directly:

* For `10`, the first required branch is 0, so $a$ is even. Then $B_0(z)$ has even first coordinate (indeed (6b)), and cannot take the required next branch 1. Thus $A_{10}=\varnothing$. The second coordinate of $B_{10}(z)$ is $(9a+36b+33)/2$ in C05 and $(9a+36b+43)/2$ in W03; both are integral exactly for odd $a$. For odd $a$, the actual first branch is 1, followed by 0, so $H^2(z)=R^2z+Rc$. In both systems $Rc\ne c$. Therefore $I_{10}=F_{10}=W_{10}=\{a\text{ odd}\}\times L_b$.
* For `01`, $A_{01}$ is exactly the odd-$a$ coset: branch 1 takes an integral point to one with even first coordinate, and branch 0 is then selected. Since $Rc=(99,99/2)$ in C05 and $Rc=(129,207/2)$ in W03, the second coordinates of $B_{01}$ are respectively $(9a+36b+99)/2$ and $(9a+36b+207)/2$. In each case they are integral exactly for odd $a$. Thus $I_{01}=A_{01}$, and $F_{01}=W_{01}=\varnothing$ in both systems.

The resulting Haar measures are:

| System | word | \(\mu(A_v)\) | \(\mu(I_v)\) | \(\mu(F_v)\) | \(\mu(W_v)\) | \(\mu(W_v)/\mu(I_v)\) |
|---|---:|---:|---:|---:|---:|---:|
| C05 | `10` | 0 | 1/2 | 1/2 | 1/2 | 1 |
| C05 | `01` | 1/2 | 1/2 | 0 | 0 | 0 |
| W03 | `10` | 0 | 1/2 | 1/2 | 1/2 | 1 |
| W03 | `01` | 1/2 | 1/2 | 0 | 0 | 0 |

The distinction $F\setminus W$ is empty in these four width-two rows; it remains conceptually necessary in the definitions and in other systems.

## What the index does and does not predict

The one-branch index is identical $\delta_j=1$ in every row, and width-one wrong-value mass is zero in both systems. At width two, the words `10` and `01` have the same length and the same multiset of branch indices, but their $A_v,I_v,F_v,W_v$ differ. In particular W03 has $\mu(W_{10})=1/2$ and $\mu(W_{01})=0$. Therefore branch indices, even supplemented by word length and branch counts, cannot predict wrong-value frequency. They count exterior predecessor classes but omit where the image of the preceding branch lands relative to the next branch's predecessor cosets. The exact intersection with reachable images, and the order of the word, matters.

The named controls do not all meet the same hypotheses. A05's invariant-axis example satisfies exact selection on the lattice but fails full ambient inverse recovery, as recorded in the ledger; its periodic points and zero-seeded evaluations are confined to the invariant axis, so it is not a counterexample within the present locally exact comparison. A06 is a scalar/global descent control: it addresses a stronger all-selecting-primes integral-tail condition and does not supply a local two-dimensional frequency model. These controls support keeping accessibility and exclusion separate, but no frequency result is transferred to them here.

## Reproducibility and limits

Run:

```sh
python3 investigations/portfolio/wrong_compare.py
```

The script uses `fractions.Fraction` only and checks all $32^2=1024$ integer seeds in $[-16,16)^2$ per system and word. Its output is finite evidence only. The unrestricted Haar statements above follow from exact parity conditions on all of $L$, not from that box enumeration.

For the requested fixed-locus check, in W03 solving $B_{10}(z)=z$ gives $(I-R^2)z=c$. Since $\det(I-R^2)=55\ne0$, there is one solution, $z=(-1,-1)$. This is a singleton and hence has Haar measure zero in $L$; its formal intermediate state $B_0(z)=(-6,-9/2)$ is nonintegral. Thus it does not lie in $A_{10}$, consistently with $A_{10}=\varnothing$. The fixed-locus calculation is exact arithmetic and does not establish a general relationship between $\mu(W_v)$ and fixed points.

No asymptotics or general correspondence theorem is established here.

## Completion of the short-word table and arithmetic comparison (lead)

Write $v=ij$. In both systems the actual word is $0(a\bmod2)$ and the formal translation is $ic+jRc$. Both $c$ and $Rc$ have odd second numerator over 2. Hence $I_{ij}$ has input parity $i+j\bmod2$. This is a single actual itinerary piece. For $i=0$ it is the correct itinerary with identical endpoints. For $i=1$ the endpoint difference is $c+(2j-1)Rc$, nonzero by its first coordinate. There are no exceptional equality seeds. Thus the omitted row 00 has exactly the measures of 01 and 11 those of 10. Each single letter has measures $(1/2,1/2,0,0)$ and conditional ratio zero.

For 10 the inverse of $I-R^2$ has rows $(-17,18)/55,(9/2,-8)/55$. The C05 formal fixed point $(27/5,-12/5)$ belongs to the local wrong set but fails global integrality, while W03 gives $(-1,-1)$ with actual successor $(20,17)$ and no return by positivity. For 01 apply $R$ to those fixed points (cyclic rotation), giving a half-integral second coordinate at 2 in both cases. For 00 only zero closes. For 11 the fixed point is the unique fixed point of branch one, since its square has a unique fixed point. In C05 this is $w=(-9,-3/2)$, and in W03 the first coordinate is $(-52+129)/(-11)=-7$ and second $((3/2)26+43/2)/(-11)=-11/2$. Both lie outside the lattice. All these periodic evaluations converge over 3 by strict contraction and the finite residual phases. In C05 the prefixed code $01^\infty$ gives $Rw=(-9,-18)$, missed by all actual images by the first coordinate modulo 6. The same local masses therefore coexist with different global closing tests.

The A05 control $(3(a-j)/2,6b)$ forbids wrong integral endpoints for integral seeds at every width by the first-coordinate escape argument alone. The second coordinate can admit exterior predecessors, but starting integral it stays integral. In A06 the scalar valuation identity at each selecting prime gives full inverse recovery on that component for the corresponding local class. Intersect all these requirements for a global label. Compare Siegel [Part I v4](https://arxiv.org/pdf/2007.15936v4), Definition 17, Proposition 14 and Lemmas 6–7 pp. 33–34, and the [earlier review](../../docs/research/literature-review.md). Exterior invariance in the scalar binary argument is stronger than correct selection on integral inputs. It is precisely what fails for the matched matrices.
