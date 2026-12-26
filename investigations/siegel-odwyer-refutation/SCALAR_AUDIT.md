# Signed scalar maps and prior coverage

26 December 2026 · Private continuation of [R §§2–4](REPAIR_AND_STRUCTURE.md) · [Source manifest](SOURCES.md)

**Disposition.** The conditional proof survives independent review on paper. Its positive-input core, the fine-scale law and the high-character estimate have close, explicit predecessors. The positivity condition in those dynamical statements matters. For the remaining signed cases, §4 below derives the required Fourier estimate from two intermediate results in Nashida's public proof for the same $p,q$. This is a paper deduction relative to identified external results. We did not compile that project or formalize the scalar argument here. There is no priority claim.

## 1. Precisely what was audited

Let $p,q\ge2$ be coprime integers, $\lambda=\frac p{p-1}\log p-\log q>0$, and $b_j\in\mathbb Z$ satisfy $b_j\equiv-qj\bmod p$ for $0<j<p$. On **all** integers take
$$
 H(z)=\begin{cases}z/p&p\mid z,\\(qz+b_j)/p&z\equiv j\not\equiv0\bmod p.\end{cases}
$$
Zero is absorbing. A zero numerator goes to zero. A nonzero numerator from a nonzero label is divided by the largest power of the **whole integer** $p$ in the accelerated map. $D=\{z:p\nmid z\}$ need not consist of units modulo $p$.

Use iid pairs $(J_i,G_i)$, each $(j,a)$ of mass $p^{-a}$ for $1\le j<p$, $a\ge1$. Thus labels are uniform and independent of gaps of mass $(p-1)p^{-a}$. Write $s_i=\sum_{u=1}^iG_u$. Reversing the iid pairs gives the offset law
$$
 \nu_n=\mathcal L\left(\sum_{i=1}^n q^{i-1}p^{-s_i}b_{J_i}\bmod q^n\right).
$$
The inverse powers here are modular. Write $U_m^n$ for **uniform lifting on each fiber**, leaving the lower law unchanged.

* M requires $\|\nu_n-U_m^n\nu_m\|_1\ll m^{-\sigma}$ for one $\sigma>7/10$ uniformly for $1\le m\le n$. The norm is the unhalved sum of absolute errors.
* F requires $|\widehat\nu_n(\xi)|\ll_A n^{-A}$ for every $A>0$ uniformly for $q\nmid\xi$. These include nonunits when $q$ is composite.
* The conclusion is a strict hit $|H^kz|<f(z)$ for some $k\ge0$ on a set of signed logarithmic density one, for every real $f$ tending to $+\infty$ as $|z|\to\infty$. Weights are $1/|z|$ on $0<|z|\le X$.

The audited implications are F to all-power M, and M to the conclusion. All-power M also implies F. The given single exponent only gives that exponent back. No implication from dynamics to F has been shown. No dimension constraint MH3 enters this result.

## 2. Independent proof checks

Two independent reviews separated the passage argument and the Fourier reduction. The checks below also give details for reproducing that judgment. The main proof remains in R.

**Sampling and termination.** For each fixed label the next residue modulo $p^k$ runs through every class once as the input ranges over lifts modulo $p^{k+1}$. The slope in the lift variable is 1 or $q$. Given initial nonzero, a specified sequence of pairs fixes $s$ letters and requires another nonzero. The two factors $(p-1)/p$ cancel, leaving $p^{-s}$. A zero numerator before completion forces an infinite zero suffix. Coupling the first $k$ letters to a uniform word thus bounds the unfinished probability by the residue error plus $\Pr(s_{n_0}\ge k)$, including this case. The logarithmic signed annulus estimate follows by summing both signs and conditioning on $D$.

**Inversion.** Write a chronological prefix as $(q^rw+T)/p^s$, with $T$ integral. Its final state $M\in D$ requires $p^s M\equiv T\bmod q^r$. Write $T=qT_-+p^{s-a}b_j$ for the last pair. Reducing modulo $q$ makes $M_-=(p^a M-b_j)/q$ integral. Cancelling $q$ gives the preceding congruence $p^{s-a}M_-\equiv T_-\bmod q^{r-1}$. Moreover $M_-\equiv j\bmod p$ and $qM_-+b_j=p^a M$ has depth exactly $a$. This proves both directions recursively, even for composite bases. No zero numerator can occur along such a prefix. The inverse weight is $q^rp^{-s}/|M-F_r|$ with $F_r=T/p^s$. Dropping the congruence would change the measure.

**The two annuli.** Set $t=\log x$. The choices in R §3 allow $0<2\kappa<(\alpha-1)/\lambda$, $m=\lfloor\kappa t\rfloor$, $r=n-m\ge m$, $n\le n_0$ throughout both trimmed intervals for large $t$. On typical paths the additive error is $O(x^{1/8})$ and the multiplicative main term has magnitude at least $x^{7/8}$. The logarithmic position error $O(t^{0.6})$ is smaller than the intermediate shell half-width $t^{0.7}$, itself smaller than the trimmed time margin times $\lambda$, namely $\lambda t^{0.8}$. For $Z_r$ in that shell, all earlier typical states have log height at least $\log x+\lambda m-O(t^{0.7})$. Therefore the first-hit test on the remaining $m$ steps uses the **same** shell $S'$ for the two annuli and all $n$. This works for every target subset of the hit ball, whether or not zero belongs to the target. The cemetery can be charged separately. The time window loses probability $O(t^{-0.2})$. Requiring only the prefix to be typical costs at most the total atypical or incomplete probability per time, still negligible summed over $O(t)$ times.

**Uniformity and density.** For the progression test $c_r$ in R §3, each sign contributes at most $q^r/a+\log(b/a)$ on absolute endpoints $a,b$. Thus M costs $O(t^{0.7-\sigma})$ in each row. The annulus normalizer is of order $t$ and cancels the number of rows. The relative inverse-weight error is uniformly power-small since $|M|>x$ and $|F_r|=O(x^{1/8})$. Testing the full target bounds the common nonnegative main mass independently of $t$ (the relative coefficient tends to a positive constant). Monotonicity bounds every subtarget. Taking twice the supremum now gives the unhalved TV bound with exponent $\min(1/5,\sigma-7/10)>0$. In R §2 the comparison from $y$ to $y^{1/\alpha}$ uses $x=y^{1/\alpha^2}$. The last such $\log x$ is at least $\alpha^{-3}\log B$, so the sum of the inverse powers is geometric. Split the punctured ball from the outside in, e.g. at $\lfloor X\rfloor+1$ on the integers. The bounded remainder is negligible. Each initial $p^aD$ has weights scaled by $p^{-a}$, and the tail $p^A\mathbb Z$ costs $p^{-A}$. Finally discard the bounded set where $f\le B$ to obtain strict hits.

**Stopped prefix and smoothing.** In R §4 the stopping level is chosen below $n\log_p q$ by $K\log n$. The large-deviation event for the entire path proves coverage of prefix cells. Each retained cell itself depends only on the prefix. On a fixed $(k,s)$, the integer $T=p^sX_k$ has $|T|<q^n/2$, which prevents signed collisions. Modulo $p$ the last coefficient determines the last label because multiplication by $-q^k$ permutes residues. After subtraction the remainder is divisible by exactly $p^{a_k}$ in the sense of whole powers, since the preceding numerator is nonzero modulo $p$. Iterate and use $s$ to recover the first gap. Hence for each subprobability $g$, $q^n\sum g^2\le n^{K\log p}$. At a discarded frequency $q^j\xi'$ the independent tail is tested at level $n-k-j\ge m-k+1\gg n$ and still at a new character. Cauchy–Schwarz costs $q^{n/2}$, exactly offset by the $q^{-n/2}$ of inverse Plancherel. The polynomial loss and $O(n^2)$ cells are absorbed by choosing the power in F. Uniform lifts compose and preserve $\ell^1$ distances. Above a fixed threshold the intermediate levels shrink geometrically, and smaller $m$ use the bound 2. For the converse, a new character averages to zero on every fiber from $n$ to $n-1$. Absorb $n=1$ into the constant.

## 3. What the literature already supplies

G denotes [Gonçalves, Greenfeld and Madrid, arXiv:2111.06170v2](https://arxiv.org/pdf/2111.06170v2), the preprint of S [5]. N denotes [Hiroyuki Nashida, revision r5](https://doi.org/10.5281/zenodo.22986678). We checked G's v1 and v2 statements. In both, Def. 1.2 and Thm. 1.3 on p. 3 have the positivity rule and the same core hypotheses. The renewal theorem is numbered 1.6 in v1 and 1.9 in v2. All G locations below use v2. The [journal landing page](https://doi.org/10.1512/iumj.2025.74.60034) requires institutional access to the full article. We cannot assert that the journal proofs reproduce every display discussed below.

| Object | Source | Scope of transfer |
|---|---|---|
| Dynamics | G Def. 1.2, Thm. 1.3, p. 3 | Positive integers, $qj+b_j\ge1$ in addition to our conditions. G's $C$ inserts the state $qz+b_j=pH(z)$ before a mandatory division on a nonzero branch. This state cannot reduce the minimum. The accelerated maps agree on positive $D$. |
| Nonhits and locations | G Prop. 3.5, (3.10), pp. 13–14 | Same adjacent annuli with $\beta=\alpha$, log sampling on positive $D$ and an assigned output on failure. The nonhit bound controls changes of that output. |
| Projected law and M | G (4.1), Prop. 4.1, (4.2), p. 14 | Same reverse iid law and exact uniform lift with **every** power. R needs just one exponent. |
| F | G Prop. 5.1 p. 19, §§5–7 | Same new characters, including nonunits. Read the proof after the §2.2 reductions, pp. 8–9. The nontrivial reduced regime is $p<q$ and $\gcd(q,b_1,\ldots,b_{p-1})=1$. |
| Stronger positive-input result | N Thms. 1.1, 1.4, Cor. 1.3, pp. 3–4 | A preprint claiming power bounds in logarithmic and natural density. Its natural-density formal theorem has a Matveev hypothesis. We do not use that theorem or its Diophantine input. |
| Corrections and supporting estimates | N Props. 2.13, 2.15, 2.16, Rem. 2.17 pp. 11–12, §6.3 pp. 32–34, App. B pp. 71–76 | Explicit quantifiers, treatment of incomplete rows and joint separation, and a count within the strip. The two inputs actually used below are specified separately. |

For negative starts substitute $z=-u$ and $b^-_j=-b_{p-j}$. Thus G applies directly on both halves when $qj+b_j\ge1$ and $qj-b_{p-j}\ge1$ for all $j$. Its fixed-barrier statement implies strict hits for real thresholds by eventually exceeding the barrier. In particular $(p,q,b)=(3,4,(-1,1))$ is covered on both sides, even though $4(16/27)>1$ violates MH3. With $(2,3,3)$ the reflected numerator at 1 vanishes, so the positive theorem alone does not cover both signs. R's separate argument via [Tao v7](https://arxiv.org/pdf/1909.03562v7), Props. 1.14 and 1.17, still works. Multiplication by 3 loses exactly one projection level. In general an odd shift $b$ loses $v_3(b)$ levels, with the bounded low levels handled trivially.

**An important counting distinction.** G p. 23, immediately before (6.3), identifies marked columns through $h$ with the first $h$ renewals. The latter may lie beyond column $h$. For $h=1$, pair sums 2 then 3 have positive probability. There is no mark in column 1, whereas the first renewal occurs in column 2. With the bad set confined to the strip, this increases the outside count. Exponential damping then goes in the wrong direction for the needed upper bound. N App. B G18 records the issue and uses the stronger in-strip estimate for this specific renewal process. Also, G Lemma 7.2 (7.14), pp. 29, 31, uses a truncated visit count without the cutoff of T7 Lemma 7.9 (7.57). On paths with just one triangle and truncation at least two, visits counted only to the first entry need not include the subsequent exit. The induction cannot simply charge that exit on every path. We do not import this step or infer falsity of G's main theorem. See the [version comparison](PROOF_CROSSWALK.md) and the separate source boundary below.

## 4. Passing from the existing renewal estimates to arbitrary signed offsets

**Result relative to external lemmas.** For every map of §1 with $p<q$, F follows from the two estimates below. In particular a sign restriction and a common-divisor restriction on the actual $b_j$ can be dispensed with. Together with §2 this gives the signed logarithmic-density conclusion. If $q<p$, the elementary bound $|H(z)|\le(q/p)|z|+\max_j|b_j|/p$ gives a fixed bounded target for every orbit, with no Fourier input. Equality $p=q$ is excluded. The argument makes no decay claim when $q<p$.

### Exactly which external results

Take the auxiliary family $r(j)$ equal to the least positive residue of $-qj\bmod p$. Its values permute $1,\ldots,p-1$, so it meets positivity, divisibility and the collective gcd condition in [`Family`](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Basic.lean). Only $p,q$ and the following uniform estimates will be used from this family. We never identify its orbits or offset law with the signed ones.

For fixed sufficiently small $\varepsilon>0$, the [phase and triangle definitions](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Sec7/Setup.lean#L90) and the two declarations below give the following. Index pairs by $i=0,1,\ldots$ and use centered distance $\|\cdot\|_{\mathbb R/\mathbb Z}$. Interpret modular powers before dividing by the modulus.

1. [`Family.black_structure`](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Sec7/Triangles.lean#L80). For each level $N$ and **any integer** $c$ with $q^{2p+2}\nmid c$, put $h=\lfloor N/2\rfloor-p$ (use large $N$). A family $T$ of the specified separated triangles covers all points $(i,l)$ with $0\le i<h$, $l\in\mathbb Z$ and
$$
 \left\|\frac{c q^{2i}p^{1-l}\bmod q^N}{q^N}\right\|_{\mathbb R/\mathbb Z}\le\varepsilon .
$$
2. [`Family.renewal_white`](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Sec7/Bridge.lean#L429). For any such family and $h\ge1$, let $B_i$ be independent sums of two gaps as in §1 and $L_i=\sum_{a=0}^{i}B_a$. Then for every $A>0$,
$$
 \mathbb E\exp\left(-\varepsilon^3\#\{0\le i<h:B_i=3,\ (i,L_i)\notin\bigcup T\}\right)
 \le C_{A,\varepsilon,p,q} h^{-A}.
$$

The triangle type and separation parameter in the output of the first declaration agree with the input of the second. In [`Setup`](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Sec7/Setup.lean#L226) the edge width is $p$ and the slopes come from the weights $\log(q^2)$ horizontally and $\log p$ vertically. The Pascal law is the sum of two [independent geometric lengths](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Prob/Geometric.lean). The column test uses the inclusive total $L_i$. There is no claim here about general renewal increments. These two statements are stronger for this use than a decay estimate for the auxiliary map alone. A bound on the absolute value of one Fourier transform would not by itself bound the transform for different shifts.

### Deduction

Fix $A$ and choose one positive $\varepsilon\le1/p$ small enough for both estimates before choosing $n$ or $\xi$. Take a representative $0<\xi<q^n$ with $q\nmid\xi$. Set $d=(p-1)b_1\ne0$ since $p\nmid b_1$, and divide
$$
 d\xi=q^k c,\qquad q\nmid c,\qquad N=n-k .
$$
This is a bounded loss even for composite $q$. Indeed some prime $\ell\mid q$ has $v_\ell(\xi)<e_\ell=v_\ell(q)$. Then $k e_\ell\le v_\ell(d)+e_\ell-1$, hence
$$
 k\le\max_{\ell\mid q}\left\lceil v_\ell(d)/e_\ell\right\rceil.
$$
For large $n$, $h=\lfloor N/2\rfloor-p\asymp n$, and the remaining bounded levels cost only a constant. The integer $c$ satisfies the first estimate.

Condition on the sums $B_i=G_{2i+1}+G_{2i+2}$ of all complete pairs. In the reversed sum of §1 the contribution of pair $i$ is
$$
 q^{2i}p^{-L_i}\big(p^{G_{2i+2}} b_{J_{2i+1}}+q b_{J_{2i+2}}\big)\pmod{q^n}.
$$
Given the sums, the within-pair choices are independent across pairs. An unpaired last term, if present, contributes a conditional factor of modulus at most one. When $B_i=3$, the two gap orders are equiprobable. Restrict the first label in that pair to 1, of probability $1/(p-1)$, holding the second label fixed. The two character phases differ up to sign by
$$
 \frac{\xi b_1(p-1)q^{2i}p^{1-L_i}\bmod q^n}{q^n}
 \equiv \frac{c q^{2i}p^{1-L_i}\bmod q^N}{q^N}\pmod 1.
$$
This is equality in the circle by reduction of the modular inverse. The second shift cancels. The two-phase average has modulus $|\cos(\pi\theta)|$ with $\theta$ the centered phase difference. For $(i,L_i)$ outside the cover and $i<h$, $|\theta|>\varepsilon$. On $|\theta|\le1/2$, $1-|\cos(\pi\theta)|=2\sin^2(\pi\theta/2)\ge2\theta^2$. Averaging over the first label and bounding the other choices by 1 gives modulus at most
$$
 1-\frac{2\varepsilon^2}{p-1}\le e^{-\varepsilon^3}.
$$
Multiply the bounds conditionally, discarding all factors with $i\ge h$. The remaining expectation is bounded by the second estimate at level $N$. This gives F uniformly, as required. Compare the [paired calculation](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Sec7/Reduction.lean#L410) and [assembly](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/GGMCollatz/Tao/Sec7/Decay.lean#L71) for the positive family. The fixed first label and bounded change of level above are this investigation's deductions. No claim that G or N stated the signed theorem is needed.

## 5. Tests, limits and decision

[Exact Python check](experiments/scalar.py) and [counts](experiments/scalar.txt) cover both frontier examples, a composite selector $p=4$ with nonunit labels, and $p=5,q=6,b=(-96,3,2,6)$. In the last example $q+b_1=-90$ and $q-b_4=0$. Neither half-line meets G's positive-input requirement. With $n=9,\xi=729$, one loses seven full factors of 6 in the selected phase. For the expanding cases the script checks the pair-phase identity for every new character at levels 2–4 on the indicated test prefixes. It also compares the inverse test against actual signed trajectories and explicit backwards iteration. These are finite arithmetic tests, without any inference of asymptotic decay.

**Decision after the audit.** There is no remaining reason to seek a new Fourier estimate for a member of the constant-$q$ class solely to prove this conclusion. Both proposed benchmark cases already have routes through earlier work. The general signed extension reduces to two external estimates in §4. Outside this class no other family has been shown here to have the required compatible laws and a usable inverse count. The Gaussian witness fails earlier, at residue lifting. I therefore selected no new Fourier family.

**Next bounded task.** Independently reproduce the two named external declarations on their own pinned toolchain, audit their axiom dependencies, then check the signed character reduction in a separate proof with the exact external statement types. Test the nonunit phase example above. Stop when the two dependencies and the signed F implication are verified, or at the first genuine type or mathematical mismatch. Keep the argument from M to signed density as a separate paper result unless explicitly commissioned. Do not upgrade this repository to import the external project.

The source review here checked actual declarations, definitions and how they are used, including comparison to N App. B. The published project uses Lean 4.33.1. The local 4.29.0 build reports cover the Gaussian bridge and earlier obstruction files only. The [external axiom log](https://github.com/harappa/collatz-generalized-natural-density/blob/a390df858b5433039c7fbaeb6e8713d6ac247d8d/verify/axioms.log) is the author's evidence for the positive-family results. This audit did not replay it, check every supporting renewal lemma, collate the subscription edition of G, or establish priority for a signed theorem.
