# Repairs after localization

**Review of 26 December.** The [scalar audit](SCALAR_AUDIT.md) checks §§2–4 and supersedes the pending literature comparison and decay priorities below. It distinguishes the original conditional proof, direct positive-input coverage and a subsequent signed reduction to external estimates.

These are paper arguments from this investigation. They are separate from the source statements and are not priority claims. [Obstruction](OBSTRUCTION.md) fixes the readings. The full composite class there has an escaping subsystem, so neither a different run law nor a replacement Fourier argument can prove almost-boundedness for every such map.

## 1. What can be carried through the input side

**Logarithmic sampling.** Let $I$ be an integral ideal of index $Q$ in the fixed degree-$d$ field, $R$ the embedding maximum, and $N$ logarithmic on $y\le R\le y^\alpha$, fixed $\alpha>1$. Then for $Q=o(y)$
$$
 D(N\bmod I,\mathrm{Unif})\ll_K Q/((\alpha-1)y\log y).
$$
Indeed $QO\subset I$. In an integral basis each coset of $QO$ has counting function $C_K r^d/Q^d+O_K((r/Q)^{d-1})$ for $r\ge Q$, uniformly in the translate. Tile by translated fundamental cells of diameter $O_K(Q)$ and bound the boundary layer by the volume difference of balls of radii $r\pm O_K(Q)$, enlarging the constant for $r\asymp Q$. A coset of $I$ comprises $Q^{d-1}$ such classes. Partial summation against $r^{-d}$ gives $C_Kd(\alpha-1)\log y/Q+O_K(1/y)$ per coset including endpoints. Normalize and sum errors. In particular S Prop. 69's conclusion follows at a sufficiently small rounded depth with $p^{2k}\le y$. To use a path comparison at depth $n$, arrange the **required** $k$ first and then choose $n$ small enough. No offset decay entered this estimate.

**Exact finite word law.** Assume the correct branch acts as a bijection
$$
 (j+\Lambda)/\Lambda^{k+1}\longrightarrow O/\Lambda^k
$$
for every label $j$ and integer $k\ge1$, with the obvious equivalence relation on the left. Induction by removing the first label gives a bijection of residues modulo $\Lambda^k$ with chronological words of length $k$. Conversely these word bijections at all depths imply the branch bijections by deleting the first letter. For a prime selector $P$, MH4 gives a valuation shift $-h\le-1$. Selected integrality applied to differences in $P\setminus P^2$ gives $h\le1$. Thus the shift is $-1$. Two inputs of that branch have outputs congruent modulo $P^k$ exactly when the inputs agree modulo $P^{k+1}$, and cardinalities agree. The same argument works for exact **scalar** selection at all prime factors using [A06](RESEARCHBASE_INTERSECTIONS.md), shifting by $-v_P(\Lambda)$ at each. For general operators and composite selectors test the displayed maps. A single distinguished place does not suffice.

Consequently for residue error $\varepsilon$ in unhalved TV and $k\ge(p/(p-1)+\delta)n+1$, $\delta>0$, the first $n$ runs differ from the corrected law of [§1](OBSTRUCTION.md) in TV by at most $\varepsilon+O_{p,\delta}(e^{-cn})$. Indeed under uniform words the first $k-1$ change indicators are iid Bernoulli of mean $(p-1)/p$. Exponentially few words have fewer than $n$ changes by the exponential Markov bound. Push both laws through truncation, with a failure symbol, or couple on the common mass and charge this tail twice. This also bounds the cost of any convention for unfinished runs. Mean applications per label per run are $1/(p-1)$ by symmetry. For $p>2$ the predicted contraction per run changes to $\rho^{1/(p-1)}$. Merely changing $p$ in a Chernoff bound will not correct S (4.19) or (4.20).

**A weaker unconditional result.** Under those word bijections and MH1, some $\theta<1$ satisfies
$$
 \min_{k\ge0} R(H^kz)\le R(z)^\theta
$$
for log-almost all $z$ in punctured balls. In a dyadic shell $Y\le R<2Y$ use $k=\lfloor\eta\log Y\rfloor$ individual steps with $p^k\le Y^{1/2}$ and $\eta\log\max(1,R_H)<1/3$. The same counting proof gives shell residue error $O_K(p^k/Y)$ (constant log width). For $L_j=\|r_j\|$, $p^{-1}\sum L_j^s<1$ for sufficiently small $s>0$ by differentiating at zero. Choose $\varepsilon>0$ with $e^{s\varepsilon}p^{-1}\sum L_j^s<1$. Markov's inequality bounds the chance of product above $e^{-\varepsilon k}$ exponentially in $k$. The additive term is at most $k\max_j R(c_j)\max(1,R_H)^k$. Thus any $\max(1-\varepsilon\eta,1/3)<\theta<1$ works for large shells. Sum the power-saving exceptional weights over dyadic shells, divide by the diverging logarithm, and bound a final partial shell by its full weight. This is a single descent, with no right to restart the original input law at the new location.

## 2. A valid passage-to-density lemma

Use any deterministic discrete dynamics with height $R\ge0$, finite bounded sets, and log samples $N_y$ on $[y,y^\alpha)$ for a fixed $\alpha>1$. Suppose the full punctured ball weight tends to infinity. Take the first hit of $R\le x$ including time zero, with **location in the same dynamics**, fixed cemetery output on failure. Suppose for $y=x^\alpha,x^{\alpha^2}$ the nonhit probabilities and the TV distance between the two location laws are $O((\log x)^{-c})$, $c>0$, for all sufficiently large $x$.

Let $G_B$ be the event of ever reaching $R\le B$ and $b(y)=P(N_y\in G_B)$. For $x>B$, hitting $B$ entails hitting $x$, so
$|b(x^\alpha)-b(x^{\alpha^2})|\ll(\log x)^{-c}$ by testing $G_B$ and charging nonhits. For $x\le B$ each sample hits $B$ except possibly on nonhit of $x$, giving the same comparison. If $y\le B^{1/\alpha}$ success is automatic. For larger $y$ descend by $y\mapsto y^{1/\alpha}$ until the argument first drops below that threshold. The smallest comparison scale $x$ has $\log x\ge\alpha^{-3}\log B$, and previous log scales grow by $\alpha$. Summing the **geometric** errors yields $1-b(y)\ll(\log B)^{-c}$ uniformly. Start from the outer radius and split the ball **backwards** into complete annuli. Use a strict outer cutoff slightly above the ball radius, so no outer shell is lost. The bounded remainder has negligible weight. Taking $B$ large gives the same full-ball upper tail. For any $f$ tending to infinity in height, the exceptional starts with $f\le B$ are bounded, so failure has upper log density zero.

This also applies to an acceleration whose steps are genuine orbit segments, with hits transferred in the forward direction. If $f$ diverges in a single chosen embedding modulus, the set where $f\le B$ lies in a fixed slab for that embedding. For S's several archimedean places, such a slab has logarithmic density zero. In a dyadic shell of radius $Y$ the $O$-point count in that slab is $O_B(Y^{d-1})$ by thickening each lattice point by a disjoint small ball and bounding the volume in one bounded real direction. Thus the upper-tail conclusion in $R$ gives the **existence** of an iterate with single-place modulus below $f(z)$ by choosing $B$ and discarding the slab where $f\le B$ (adjust for a power normalization). Attainment of a single-place minimum over an infinite orbit is a separate question. This lemma makes neither the index errors nor the stronger rate in S (5.14)–(5.16) necessary.

## 3. Path (a) — a concrete conditional theorem

Here is a restricted integer theorem with an explicit mixing assumption. It illustrates the replacement at the level of T7 §5. Its proof avoids needing the sharp constant in Tao's Lemma 5.3. It does not assert this family is new. S [5] must be compared before extending it as a research project.

Let $p,q\ge2$ be coprime integers, $b_j\in\mathbb Z$ with $b_j\equiv-qj\bmod p$ for $1\le j<p$. Put
$$
 H_0(z)=z/p,\qquad H_j(z)=(qz+b_j)/p,\qquad
 \mu=p/(p-1),\quad \lambda=\mu\log p-\log q>0.
$$
These have exact selection. Positive drift parameter $\lambda$ is equivalent to MH1. No MH3 is used. Work on signed $D=\{z:p\nmid z\}$ and adjoin 0 as an absorbing success. From $z$ of label $j\ne0$ remove the largest power $p^a$ dividing $qz+b_j$ in one accelerated step. Send zero numerator to 0. This is one nonzero branch followed by $a-1$ zero branches. Here divisibility by powers makes sense also for composite $p$.

Use iid pairs $(j,a)$, each individual pair of mass $p^{-a}$, $1\le j<p$, $a\ge1$. These sum to one and have mean length $\mu$. Compose $w\mapsto(qw+b_j)/p^a$ in time order for $r$ pairs. Write the result $q^rp^{-s}w+F_r$ with $s=\sum a$. Put $\nu_r=\mathcal L(F_r\bmod q^r)$ using the inverse of $p$. Projection to $q^m$ retains only the last $m$ pairs and gives $\nu_m$. Let $U_m^r$ lift a law uniformly on its fibers.

**Sufficient hypothesis M.** Uniformly for $1\le m\le r$,
$$
 \|\nu_r-U_m^r\nu_m\|_1\le C m^{-\sigma},\qquad \sigma>0.7 .
$$
**Conclusion.** For every $f:\mathbb Z\to\mathbb R$ tending to infinity with $|z|$, the set $\{\min_{k\ge0}|H^kz|<f(z)\}$ has logarithmic density one in signed punctured intervals. Constants may depend on the fixed map and the mixing bound.

### Proof

1. **The actual pair law.** A uniform word conditioned to start nonzero has next nonzero label uniform and independent of the gap. The event of $r$ specified pairs fixes $s$ letters and requires the next nonzero. Its conditional probability is $p^{-s}$, by cancelling the initial and terminal nonzero factors. Word lifting follows from invertibility of $q$ modulo $p^k$ on every nonzero branch and numerator 1 as linear coefficient of the zero branch. On $N_y$ sampled from $D$ with $y=x^\alpha,x^{\alpha^2}$ use $t=\log x$, $n_0=\lfloor\eta t\rfloor$, $k=\lceil(\mu+1)n_0\rceil+2$. Choose $\eta>0$ so $k\log p,n_0\log q< t/8$ eventually. The sampling bound of §1 conditioned to $D$ costs $O(x^{-c})$ (conditioning event bounded away from zero). The probability of failing to see $n_0$ full gaps at that depth is exponentially small in $n_0$ by the finite exponential moment of $a$. A zero numerator before completion has an infinite terminal string of zeros, included in this error. Thus throughout this window we have TV error $O(x^{-c})$ with a failure symbol.
2. **Typical estimates.** For any prefix of length $l\le n_0$, require $|s_l-\mu l|\le t^{0.6}$. Failure probability is $O_A(t^{-A})$ for every $A$. Indeed $\log \mathbb E e^{v(a-\mu)}=O(v^2)$ near zero by summing the geometric series. Apply exponential Markov with $v=\pm c t^{-0.4}$, small $c$, and union over $l$. Uniformly $|F_l|\le C_H\sum_{i<l}q^i=O_H(q^{n_0})$. For a typical path,
$$
 \log |Z_l|=\log |N_y|-\lambda l+O(t^{0.6})
$$
where $Z_l$ is the accelerated state. The main term before taking logs has modulus at least $x^{7/8}$ for large $x$, by $s_l\le k$. Take $\alpha>1$ close enough that $\alpha^3-1<\eta\lambda/2$. Then $T_x\le n_0$ on the good event and $T_x=\lambda^{-1}\log(|N_y|/x)+O(t^{0.6})$ by using the hit and its predecessor. This proves summable nonhit error. Trim $t^{0.8}$ from both ends of $[\log(y/x)/\lambda,\log(y^\alpha/x)/\lambda]$ to form $I_y$. The logarithmic mass lost at the ends is $O(t^{-0.2})$ by elementary harmonic summation.
3. **Split.** Choose $m=\lfloor\kappa t\rfloor$, $0<2\kappa<(\alpha-1)/\lambda$. For any subset $S$ of the hit ball, whether or not $0\in S$, let $S'$ consist of $M\in D$ with $T_x(M)=m$, location in $S$, and $|\log(|M|/x)-\lambda m|\le t^{0.7}$. For $n\in I_y$ set $r=n-m\ge m$. On full typical paths a first hit at $n$ in $S$ implies $Z_r\in S'$. Conversely that shell and the log formula force each earlier state to have modulus at least $x\exp(\lambda m-O(t^{0.7}))>x$. Thus $Z_r\in S'$ implies the specified hit. Summing and retaining typicality only up to $r$ costs $O_A(t^{1-A})$ extra by the full failure estimate. Nonhit outputs can be ignored at the same cost.
4. **Inverse support.** For a typical tuple of $r$ pairs and $M\in S'$ the sole possible input is $w=p^s(M-F_r)/q^r$. It is integral exactly if $M\equiv F_r\bmod q^r$ since $p^s F_r$ is integral. In that case every backward step $(p^a M-b_j)/q$ is integral. To see this, reduce the congruence modulo $q$ for the last pair, then divide it out and repeat modulo $q^{r-1}$. Each predecessor is $j\bmod p$ and the output is nonzero modulo $p$, so the acceleration is exact. Moreover $\log|w|=\log x+\lambda n+O(t^{0.7})$ places it in the input annulus by the trimmed margins. Thus its weight before normalization is $(1+O(x^{-c}))q^r p^{-s}/|M|$. This step retains the whole lattice test.
5. **Common mass.** Define $c_r(z)=q^r\sum_{M\in S',\,M\equiv z\bmod q^r}|M|^{-1}$. Its supremum is $O(1+t^{0.7})$ by summing in progressions on the two signed shells. Indeed for lower and upper absolute endpoints $a,b$ the bound is $2(q^r/a+\log(b/a))$, with $q^r\le x^{1/8}$ and $a>x$. Step 4 turns each inner sum into the typical expectation of $c_r(F_r)$, up to the common relative error. Removing typicality costs $O_A(t^{0.7-A})$ per term. M replaces this by
$$
 Z(S)=q^m\sum_{M\in S'}\nu_m(M\bmod q^m)/|M|
$$
with error $O(t^{0.7-\sigma})$, uniformly in $S,n,y$. The number of indices is $(\alpha-1)\log y/\lambda+O(t^{0.8})$, and annular log weight on $D$ is $2(1-1/p)(\alpha-1)\log y+O(1/y)$. Hence the location probability is
$$
 (1+O(t^{-0.2}))\frac{Z(S)}{2(1-1/p)\lambda}+O(t^{-c'})
$$
for some $c'>0$. The common nonnegative main term is uniformly bounded by this identity and the probability bound 1. Subtract the two formulas and use twice the supremum over sets for unhalved TV.
6. Apply §2 on $D$ with the absorbing point of zero initial mass. The accelerated orbit lies on the original one. For initial $p^a z$, $z\in D$, first divide $a$ times. For each fixed $a$ the function $f(p^az)$ qualifies and weights scale by $p^{-a}$. The tail of all inputs divisible by $p^A$ has upper density $p^{-A}$. This proves the conclusion.

**Unconditional specialization using T7.** For $p=2,q=3$, any fixed odd $b=b_1$ gives $F_r=bF_r^{\rm Tao}$ exactly. If $s=v_3(b)$ and $m>s$, the discrepancy for $b$ equals Tao's at levels $m-s,r-s$ by projecting first, permuting by the unit and embedding via $3^s$. Uniform lifting commutes with this operation at those levels. For $m\le 2s+1$ use distance at most 2. Thus T7 Prop. 1.14 supplies M for every such $b$, including negative shifts and multiples of 3. This is a paper corollary using an external result. It asserts no convergence to a fixed cycle.

## 4. Path (b) — isolate the Fourier problem

For the scalar family above, T7 §6 admits the following paper reduction. Put $e(t)=\exp(2\pi i t)$. Assume

$$
 \tag{F}
 \forall A>0\quad \sup_{\xi\bmod q^n,\ q\nmid \xi}
 \left|\mathbb E e(-\xi F_n/q^n)\right|\ll_{A,H} n^{-A}
 \qquad(n\ge1),
$$

where $F_n$ in the phase means its **residue**. For composite $q$, use every frequency not factoring through level $n-1$, even nonunits. Then M holds with every fixed exponent. Conversely such all-power mixing implies F by testing one phase against the difference from the level $n-1$ lift. The restricted exponent needed in §3 gives only that exponent by this converse.

**Proof of sufficiency.** Reverse the iid list and work with
$$
 X_n=\sum_{i=1}^n q^{i-1} p^{-s_i} b_{j_i}\pmod{q^n},\qquad
 s_i=a_1+\cdots+a_i .
$$
Write $\tau=\log q/(\mu\log p)<1$. Fix $\tau<\theta<1$. It suffices first to handle $\theta n\le m\le n$. Given desired error $n^{-A}$, with failure $O(n^{-A-2})$ we have simultaneously for all $i\le n$
$$
 |s_i-\mu i|\le C(\sqrt{i\log n}+\log n),\qquad a_i\le C\log n.
$$
Indeed the moment bound of §3 step 2 with $v$ proportional to $\min(1,h/i)$ gives $2\exp(-c\min(h^2/i,h))$ for deviation $h$, and the individual tail is geometric. Choose $C$ large and then $K$ large depending on $C$ and the map.

Stop at the first $k$ with $s=s_k\ge n\log_p q-K\log n$. On this good event $k=\tau n+O(\sqrt{n\log n}+\log n)$ and $s$ overshoots by at most $C\log n$. Keep only these ranges, the stopping condition and the inequalities **through $k$** in each cell $(k,s)$. All are prefix events, disjoint and together lose at most the stated failure mass. Conditioning on a future typical tail here would spoil independence.

For each cell the integer
$$
 T=p^s X_k=\sum_{i=1}^k q^{i-1}p^{s-s_i}b_{j_i}
$$
uses the unreduced offset. Its absolute value is at most
$$
 C_H p^s\sum_{i\ge1}\exp(-\lambda i+C\log p(\sqrt{i\log n}+\log n))
 \ll_H p^s n^{D(C,H)} .
$$
Here absorb the square-root term into $\lambda i/2+O_{C,H}(\log n)$, so $D$ is independent of $K$. Choose $(K-C)\log p>D+1$, giving $|T|<q^n/2$ for large $n$. Thus congruence implies equality even for signed shifts. Modulo $p$, $T$ determines $q^{k-1}b_{j_k}$ and hence $j_k$ uniquely. Subtract this term. For $k>1$ the largest power of $p$ dividing the remainder is exactly $p^{a_k}$, since its next coefficient is nonzero modulo $p$. Divide, repeat and recover $a_1$ from $s$. This works without primality of $p$. Therefore each residue in the cell has subprobability at most $p^{-s}\le n^{K\log p}q^{-n}$.

Let $g$ be that prefix sublaw on $\mathbb Z/q^n$. The full cell law convolves $g$ with the independent $q^kp^{-s}X'_{n-k}$. The projection-lift operator removes all frequencies except multiples of $q^{n-m}$. For a discarded frequency $\xi=q^j\xi'$ with $j<n-m$ and $q\nmid\xi'$, the tail phase is at level $n-k-j\gg n$, with index $p^{-s}\xi'$ still not divisible by $q$. F bounds it by $O_B(n^{-B})$ for arbitrary $B$. With the unnormalized transform of masses, Plancherel gives $\sum|\widehat g|^2=q^n\sum g^2\le n^{K\log p}$. Cauchy–Schwarz followed by Plancherel bounds the cell's $\ell^1$ discrepancy by $O_B(n^{-B+K\log p/2})$. Sum over $O(n^2)$ cells, choose $B$ sufficiently large, and charge twice the exceptional mass. For smaller $m$, insert descending intermediate levels $\lceil\theta n\rceil$ repeatedly until the next step would pass $m$. Uniform lifts compose isometrically in $\ell^1$ and the inverse powers of the levels sum to $O_A(m^{-A})$ by geometric decrease above a fixed threshold. Bounded $m$ is trivial. This proves the reduction.

**What is still hard.** The argument did not prove F. In T7 §7 the phases from pairing successive geometric lengths, the deterministic separation of their near-resonant regions, the renewal law of visits, and the uniform maximal bound all use the arithmetic and drift of particular multipliers. Simply replacing 2 and 3 in those lemmas is unverified. For $p=2,q=3$, multiplication by $b$ lowers the conductor by at most the fixed $v_3(b)$, so F follows directly from T7 Prop. 1.17 too. For many maps there is no single auxiliary ideal, common multiplier, or fixed block depth yielding a projective law. A transform on the input selector tower gives no such decay. For a general finite quotient first define compatible offset laws, identify all new additive characters at each depth, and prove the cell or another smoothing estimate. Even scalar F without that step does not imply an $\ell^1$ bound by naive inversion, whose loss can be exponential.

## 5. Decisions and tests

* Prefer path (a) initially. The scalar proof is a fully specified conditional reduction on paper. It also shows why, on this route, decay is sufficient and why one should distinguish necessity for a method from necessity for the dynamical conclusion. Uniformly contracting maps already have bounded orbits by the deterministic affine bound. A claim of universal necessity would need a different argument.
* Path (b) should target one checked family only after comparison to prior work, especially S [5]. Do not count the shifted binary corollary as evidence of new decay. The scalar restriction excludes the Gaussian example by design, and the word test of §1 rejects it independently.
* A candidate stronger selector condition is $R_j J_\ell=L_\ell$ for every selecting rational prime together with a check of all higher-level preimages, in the notation of A05. Equality at level one alone need not identify the specific higher ideal filtration. Verify the actual branch bijections before adopting that language. Even exact input independence cannot by itself fix (7.129).
* As a stress test for an arbitrary number-field extension, bound the norm of the inverse action on a shell as well as the forward operator norm. S (7.64) gives one side only. A large condition number or changing contracting direction can defeat a proposed two-sided passage window. A sufficient transport interface is a uniform-in-target approximation on both scales by a common coarse mass with summable errors. It does not require the zero-mass conclusion of (7.150).
