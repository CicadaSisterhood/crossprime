# What fails, and under which reading

**Private investigation.** References S and T mean [Siegel–O'Dwyer v1 and Tao v7](SOURCES.md). These deductions were developed here. The supplied account identifies a discrepancy in the probabilistic model and the role of Fourier decay. It gives no revised formula, witness or lemma number. Sections 1–4 independently reconstruct mechanisms matching that description. Section 5 is a separate counterexample to a substantive reading of the main theorem. None is attributed to the authors as their private derivation.

Read S Def. 16 using the selected-coset condition of Siegel v5 Def. 5.3, (2.41) on punctured balls, and (3.15) as maximal chronological runs, per Ex. 44. [The crosswalk](PROOF_CROSSWALK.md) records the literal conflicts. We explicitly distinguish two definitions of location. Write $D$ for unhalved total variation as in S (2.44).

## 1. The first run

For a word of **independent uniform** labels in an alphabet of size $p$, specify the first $n\ge1$ maximal runs $(m_i,j_i)$ with $m_i\ge1$, adjacent $j_i$ different and $s=\sum m_i$. The cylinder fixes $s$ letters and excludes one value for the next letter. Its mass is
$$
 P_{\rm true}=(p-1)p^{-s-1}.
$$
There are $p(p-1)^{n-1}$ allowed label lists. Thus the labels have S's uniform path law, independent of iid lengths of mass $(p-1)p^{-m}$ and mean $p/(p-1)$. Equivalently each successive comparison changes label with probability $(p-1)/p$, conditional on every past. S Defs. 39, 48 instead prescribe mean $p$, so that (3.18) gives
$$
 P_{\rm S}=\frac{p-1}{p}\frac{(1-1/p)^s}{(p-1)^{2n}},\qquad
 P_{\rm S}/P_{\rm true}=(p-1)^{s-2n}.
$$
The calculation of (3.18) from that definition is correct. Its use as the limiting law in Lemma 50 is false. The first-length-one probabilities are $(p-1)/p$ and $1/p$. Equality for this statistic forces $p=2$. Even imposing uniformity of every finite word does not rescue the comparison for $p>2$. Mere uniformity of each individual label would be weaker still.

### Exact realization, including the final change

Use $K=\mathbb Q,\ \Lambda=(3)$ and $H_j(z)=(z+c_j)/3$ with numerator shifts $(0,5,1)$. All slopes are $1/3$, nonzero with $1-r_0=2/3$. The shifts give exact integrality precisely for $z\equiv j\bmod3$. MH1 has $\rho=1/27$, MH3 has $4/27$, MH2 and MH4 use $P=(3)$, $\mu=1/3$, $u=I$, valuation $-1$, ratio 3. This is centered. Every positive integer above 2 strictly decreases to the positive cycle $1\leftrightarrow2$. Every finite run vector exists on this sample.

For **every** $k\ge2$ choose $N$ uniform on $1,\ldots,3^k$. These are all residues once, hence (3.19) with error zero for arbitrarily large $k=n'$, even beyond any fixed multiple of $n$. For $z=1,\ldots,9$, the indicators $[H(z)\bmod3\ne z\bmod3]$ are
$$
 (1,1,1,1,0,1,0,1,0)
$$
as may be checked by direct reduction. They repeat because $H(z+9)=H(z)+3$. Thus probability $6/9$ versus $1/3$ at every $n\ge1$. Projection to this event gives $D\ge1/3$ (indeed $2/3$ using its complement). No choice of positive exponent works. The same test holds asymptotically on S's signed annuli since their residues modulo 9 tend to uniform by summing progressions. If later runs terminate on some inputs, the first *change test* remains defined. A value for a missing entire run vector must retain that test to represent the stipulated process. The exact positive sample already avoids the issue. For a signed version with no unfinished runs anywhere, replace only $c_0$ by 3. The three single-branch fixed points become $3/2,5/2,1/2$, all nonintegral, so no integer orbit can eventually stay on a single contracting branch. The slopes and exactness are unchanged. Each prescribed pair of labels still fixes one residue modulo 9, by the same affine inverses. Thus the first-change discrepancy persists on signed logarithmic annuli for this variant too.

In S §6 the argument immediately after (6.31) fixes one coset for **completed runs**. Fixing the next label would do that in this example. Without it there are $p-1$ cosets modulo $3^{s+1}$ (invert each branch by $w\mapsto3w-c_j$). Earlier (6.14) counts neither the full paths nor their multiplicities, and (6.22)–(6.23) collapse repeated images under the count map. On p. 40 the short-word sum is bounded using terminal-scale weights despite the presence of larger weights for shorter lists. A triangle bound by the sum of the two short masses cannot yield decay when each mass tends to one. The event above avoids reliance on any of those estimates.

## 2. Binary control and lost information

For $T_3$ in S (2.19) all four MH hold, with $\rho=3/4$, multipliers $1/2,3/2$ of 2-valuation $-1$, and identity isometries. Exact selection is parity and $1-r_0=1/2$. Under uniform binary digits, the run law is now correct. The **stopping rule** still differs.

* Tao starts at an odd integer and advances to the next odd integer. A block is one 1 followed by $a-1$ zeros in shortened time. Consecutive ones are allowed across blocks. The offset at one block is $2^{-a}$, never zero modulo 3.
* S (4.14)–(4.17) apply a full run of one label to 0. With probability $1/2$ it is the even label, giving 0. Every nonempty odd run ends in $2\bmod 3$ since $(3z+1)/2=2\bmod 3$ on dyadics. Hence after even the natural projection to $\mathbb Z/3$, Remark 61 fails. This also distinguishes the models without regarding their different codomains as a technicality.
* Example 74 (7.104) has a different interpretation that works. In an infinite iid binary string read **outermost first**, the positions of successive ones (counting from 1) are sums of independent geometric gaps. The $j$th one contributes $3^{j-1}2^{-a_{[1,j]}}$ to the numen. After $n$ ones all later terms vanish modulo $3^n$. This proves the projected Haar identity by T (1.22)–(1.25). It does not identify a truncation after $n$ runs.

S p. 52 after (7.99) also loses the condition that the last run is complete. Even with the evident repairs of the set, letter and index names, $H_W(N)=z\in O$ need not imply that $W$ describes whole runs. For $W=(1e_1)$, $3\mapsto5\mapsto8$ begins with **two** odd letters. This example refutes the deterministic sufficiency test alone. It is not presented as a large-$x$ counterexample to the whole asymptotic Lemma 70. Require the actual prefix domain and a change at its end. In S (4.19) even repeated adjacent labels have not expressly been excluded.

### What the inverse point costs

For a fixed chronological affine word $B_V(w)=M_Vw+X_V$, let $Z_y=\sum_{w\in U_y}\|w\|^{-d}$, $w=M_V^{-1}(z-X_V)$. The exact contribution to the joint endpoint and completed-path event is zero unless $w\in U_y$ **and** $w$ realizes that path with its terminal change. Otherwise it is $\|w\|^{-d}/Z_y$. For the purely affine event omit only the path test. The sign in (7.117) is reversed, harmless for the bare symmetric annulus weight.

For Tao, $w=2^s(M-F_r)/3^r$ and the congruence (5.18) is essential. Already $3w+1=2(3k)$ has no integer solution. A large real cutoff alone can include these targets. More generally $T_3$ with $h$ odd steps in $s$ steps has $M_V=3^h/2^s$. Its weight, **on support**, is $3^h2^{-s}|z-X_V|^{-1}/Z_y$. One needs both $z\equiv X_V\bmod3^h$ and the terminal rule. S (7.115)–(7.120) get at best a one-sided majorant by dropping support. The displayed $\le x$ also differs from $\le x^{c_\alpha}$. Neither bound supplies the relative equality (7.111). S (7.123) prints a positive instead of negative exponent on $\|z\|$ and an upper bound on $\|z\|$ alone cannot justify division by it. With a lower shell bound one can compare $\|z-X_V\|$ and $\|z\|$ by the triangle inequality. This would still leave the lattice indicator.

## 3. A quantitative failure of the replacement for T (5.22)

Here and only in this test of the intended proof use $\mathrm{Pass}_x=\mathrm{Syr}_H^{T_x}$ on finite hits as required by S pp. 51–52. On nonhits use 1. S (3.26) prints $H^{T_x}$, discussed separately below. For $T_3$ take $S=U_x$ of (7.54). Positive inputs alone suffice, irrespective of extensions on undefined negative paths.

Set $t=\log x$, $u=t^{0.6}$, $m=m_x$, $r=L-m$, and $\bar\rho=\prod_j\max(\|r_j\|,\|r_j\|^{-1})$ as in (4.3). Let $B$ be the LHS of (7.129), a nonnegative sum over $V\in A^{(r)}$ with terms
$$
 w_V=\bar\rho^{u/2}(3/4)^r
 \sum_{z\in S':\,|z-X_V|\le x^{c_\alpha}} |z|^{-1}.
$$
The expectation on the right is **exactly** the same sum multiplied termwise by
$$
 \frac{\omega_x(L)P_{\rm S}(V)}{\bar\rho^{u/2}(3/4)^r}
 = [\text{adjacent labels differ}]\, 2^{2+u-s}.
$$
Here (7.126) contributes $2\cdot 2^{2+u}$ and (3.18) contributes $2^{-1-s}$ on valid tuples. By (4.19), $s\ge 2r-u$. For $r\gg t$, the factor is at most $1/2$ eventually. Thus the absolute error is **at least $B/2$**. A small individual coefficient in (7.138) proves no small aggregate error.

### Explicit lower bound on the very sum in (7.129)

The following paper argument rules out a vanishing $B$ for the intended clock. Keep any fixed allowed parameters satisfying S Assumption 1 and (4.22), and write $h=\log(4/3)$, $\gamma=(\alpha-1)h/\log A_1$. These conditions are feasible, for example $\alpha=1.001$, $A_0=A_1=e^4$, $C_0$ sufficiently close to 2 from below. Choose arbitrarily large $x$ with $m$ even, possible by (4.5). Use $y=x^{\alpha^2}$ and take $L$ at most 16 below the upper end of $I_y$ with $r=16b$. The width is linear in $t$. Since $\log A_1>h$ and $\alpha^3-1>3(\alpha-1)$, $r>2m$ eventually. Also $m\log3<t$ with fixed proportional slack. Indeed (4.7) gives $\alpha\log A_0>\log 3$, and (4.22) gives $(\alpha^3-1)\log A_0<h$, so $(\alpha-1)\log3<h$. Thus $3^m=o(x)$.

1. Put $Z=x(4/3)^m$. Restrict to positive $z\in[0.8Z,0.9Z]$ whose shortened itinerary begins $(1100)^{m/2}1$. This fixes a single residue modulo $2^{2m+1}$ by binary lifting (on either parity class adding $2^k$ changes its image by an odd multiple of $2^{k-1}$). Each pair of runs maps $w$ to $(9w+5)/16$. After $m/2$ pairs the value is in $[0.8x,0.9x+5/7]$. At the preceding pair endpoint it is at least $0.8(16/9)x-O(1)>x$, and earlier endpoints are larger. Odd runs increase. The final 1 certifies completion. Thus $T_x(z)=m$, the hit belongs to $S$, and (7.56) holds. There are $\gg Z/4^m$ such integers since $Z/4^m=x/3^m\to\infty$, giving weight $\gg4^{-m}$.
2. Take $b$ blocks of 16 alternating runs each, starting odd. In each block the eight positive odd-run lengths sum to 16, and so do the eight even-run lengths. There are $\binom{15}{7}^{2b}$ lists. Counts reset to their target at each block boundary and each prefix deviation is at most 16, eventually within $u/2$. Each block's multiplier is $(3/4)^{16}$ and its offset ranges over a fixed finite set. A geometric sum bounds all $|X_V|$ independently of $b$. Now $Z\asymp x^{1+\gamma}$ and $c_\alpha=\alpha^3-(\alpha-1)+\gamma>1+\gamma$. Every pair from steps 1 and 2 passes the archimedean cutoff.
3. Consequently
$$
 B\gg (3/4)^{16b}\binom{15}{7}^{2b}4^{-m}
 \ge \left(\binom{15}{7}^{2}(3/4)^{16}/4^8\right)^b\to\infty .
$$
The base exceeds 6. Thus (7.129) fails even with the binary law and even if $A$ is restricted to alternating labels. The same single $L$ in (7.111) divided by $O(\log y)$ still diverges, refuting Proposition 75 under this convention as well. No cancellation is available. This proof uses allowed **formal** tuples in the actual sum, whose failure to match integral preimages is precisely at issue.

Finally (7.150) says each probability is small for arbitrary $S$. For the genuine hitting location and $S=U_x$, all positive inputs return a value in $S$ or the sentinel 1, so the probability is at least $1/2$ on signed annuli. This contradicts any decaying upper bound. This tests the claimed **individual** bound. Equal laws of total mass one can have distance zero.
## 4. The printed clock has its own problem

In Defs. 51–53 (pp. 20–21), $T_x$ counts runs but (3.26) applies just that many **single steps**. Consequently the image need not lie in the target. For example, at $x=2$, $T_3$ started at 8 finishes its first run at 1 but (3.26) gives 4. Section 3's counterexample to (7.129) uses the intended convention only.

There is also a direct paper counterexample to Lemma 54 (3.29) with the **printed** clock. On $\mathbb Z$ take $B_0(z)=(2-z)/2$, $B_1(z)=(1-z)/2$. These are exactly integral on their respective parities, $1-r_0=3/2$, $\rho=1/4$, $P=(2)$, $\mu=-1/2$, $u=I$, so all four MH hold. Centering is not required. Each constant run is finite since the individual fixed points $2/3,1/3$ are nonintegral and each branch contracts. Also
$$
 \big||H^k(z)|-2^{-k}|z|\big|\le 2
$$
by iteration, so for large $x$ the first single-step hit occurs at $k=\log_2(|z|/x)+O(1)$. Once inside, the orbit stays inside. The number of the run containing that hitting step is $T_x$.

Fix **any** $1<\alpha<2$, either annulus, $t=\log x$. With probability $1-o(1)$ the number of changes among the first $k$ labels is $k/2+O(t^{2/3})$. Here is a uniform justification even when $k$ depends on $z$. Split into dyadic shells $2^j\le |z|<2^{j+1}$, truncating end shells. Through $l_j=j-\lfloor\log_2 x\rfloor+5$ labels one has exactly one residue class per word by odd-numerator lifting. This depth is positive and covers $k$ for large $x$. In either complete signed half-shell these residues occur equally often. Under uniform digits the change bits are independent fair bits (initial bit and change bits determine the string). The exponential Markov bound for centered fair bits follows from $\cosh(u/2)\le e^{u^2/8}$ and gives at most $2e^{-2t^{4/3}/l_j}$ for deviation $t^{2/3}$ at any given prefix. Union over $O(t)$ prefixes. The logarithmic weight of exceptional integers per shell is bounded by a constant times this union bound even after truncation, by counting in the full shell and multiplying by $2^{-j}$. Sum over $O(t)$ shells and divide by $\asymp t$. This proves the assertion.

Hence
$$
 \log|H^{T_x}(N_y)|=(\log|N_y|+\log x)/2+O(t^{2/3})
$$
off an exceptional set of probability $o(1)$. Testing the ball of radius $x^{(1+\alpha^2)/2}$ separates the two output laws with probabilities tending to 1 and 0. Indeed only a strip of logarithmic width $O(t^{2/3})$ at the shared input endpoint is ambiguous, of probability $O(t^{-1/3})$. Thus even convergence in TV fails for (3.26). This example has trivially bounded trajectories. It distinguishes a defective intermediate claim from a failure of almost-boundedness.

## 5. A counterexample to the main conclusion for composite selectors

**Scope.** Read Def. 16 by selected cosets, puncture (2.41) at zero, and use Remark 6 to interpret MH4 at the **same one** prime divisor as MH2. These are the precise choices. For an all-factor hypothesis or a prime-only theorem this is no counterexample. We use (1.4) with the usual complex modulus.

### Coordinates and admissibility

Let $K=\mathbb Q(i)$, $O=\mathbb Z[i]$, $\Lambda=3(1+i)O$, $P=3O$. To check the ring identification, the trace and norm of an integral $x+iy$ are $2x$ and $x^2+y^2$, hence $2y$ is also an integer since its rational square is an integer. The sum of the squares of $2x,2y$ is divisible by four, forcing both even. The converse follows from the monic quadratic. Both embeddings have the same modulus. Use Cartesian coordinates $(x,y)$ and auxiliary integral coordinates $(a,b)=(x-y,y)$ relative to $(1,1+i)$. Then $\Lambda$ is $6\mathbb Z\times3\mathbb Z$ in the latter coordinates since $3(1+i)(s+it)=(3s-3t,3s+3t)$ in the former. Thus $p=18$. The labels $j=(u,v)$ are $a\bmod6,b\bmod3$ with least nonnegative residues and lifts $t_j=(u+v,v)$. The zero label is $(0,0)$.

Write $B_j(z)=R_j(z-t_j)$ in Cartesian coordinates with
$$
 E=\tfrac16\begin{pmatrix}7&9\\7&-7\end{pmatrix}
 \quad(u\ \mathrm{even}),\qquad
 C=\tfrac16\begin{pmatrix}1&1\\1&-1\end{pmatrix}
 \quad(u\ \mathrm{odd}).
$$
Equivalently the linear maps send $(a,b)$ to $(8b/3,7a/6)$ and $(b/3,a/6)$. Both are invertible and $E^2=(28/9)I$, so $I-E$ is invertible. Also $B_0(0)=0$. In either formula integral output for integral input requires and suffices that $3\mid b-v$ and $6\mid a-u$. Thus the branches are exact. In particular the maps are $\mathbb Q$-linear in their linear parts, as S permits.

* **MH2, MH4.** The polynomial $X^2+1$ has no root modulo 3, so $(3)$ is prime and divides $\Lambda$. On nonzero pairs the valuation at $P$ is $\min(v_3(x),v_3(y))$, first by coordinate divisibility on integers, then by clearing denominators. The unimodular change to $(a,b)$ preserves the maximum 3-adic norm. Both $3E$ and $3C$ exchange coordinates with 3-adic unit factors. Thus each $R_j=(1/3)U_j$ with $U_j$ an isometry, valuation of $1/3$ equal to $-1$, and ratio exactly 3 in this normalization. Every equivalent positive power also gives expansion.
* **MH1, MH3.** $\|C\|^2=1/18$. The expanded form $36|Ez|^2$ is $98x^2+28xy+130y^2$, between $84|z|^2$ and $144|z|^2$ by $2|xy|\le x^2+y^2$. Thus $\|E\|^2\le4$. Nine labels of each kind give $\rho_H^2\le(4/18)^9$ and $17^2(4/18)^9<1$. Here $d=2$. Even the coordinate sup convention would give row norms $8/3,1/3$, which would **not** give this same bound. We use the explicit modulus equation (1.4) throughout.

### The invariant set and the logarithmic obstruction

Let $D=(1+i)O$, exactly the even-$a$ inputs. For $z\in D$, the next first coordinate in the auxiliary basis is $8(b-v)/3$, a multiple of 8. Thus $H(D)\subset D$. In particular the probability of an even label followed by an odd one is zero, against $1/4$ for two uniform independent labels. This is an earlier obstruction than the run-length error. Even perfectly uniform input residues do not fix it.

For $z\in D$ with $|z|\ge30$, $|t_j|^2\le53$, and
$$
 |H(z)|\ge\sqrt{84/36}\,(|z|-\sqrt{53})>|z|.
$$
The squared norm is integral and increases by at least one at every step. There cannot be an infinite constant run here. If two consecutive points are followed forever by the same branch, their difference has 3-adic norm multiplied by 3 at each step but stays integral. They must coincide, contradicting strict growth. Thus every run exists along these escaping trajectories, and the annular inputs in this set have infinite passage time. This refutes (3.28) even with arbitrary conventions elsewhere. On large annuli $D$ has mass tending to $1/2$. For example its nonzero counting function at radius $R$ is that of $O$ at $R/\sqrt2$ by multiplication by $1+i$, hence the claim by partial summation.

Take $f(z)=|z|-30$. This tends to infinity as required. Every success has $|z|>30$ and belongs to the complement of $D$. For any subset $S$ of successes in any punctured disk, move each point one unit toward zero in the first nonzero Cartesian coordinate. The image lies in $D$ in the same disk, remains nonzero and has no smaller weight $|z|^{-2}$. Recording the unit direction makes this map injective. Thus
$$
 W(S)\le4W(\text{disk}\setminus S),\quad W(S)/W(\text{disk})\le4/5
$$
on every nonempty disk. No density-one subset can work. The sharper asymptotic upper bound $1/2$ follows from the lattice count. The finite argument suffices and avoids asymptotic assumptions in Lean. This refutes the conclusion itself **under the readings specified above**, independently of every step in §§3–7.

## 6. Proof boundaries

See [Lean mapping and reproduction](lean/README.md) and [actual transcript](lean/output.txt). The projection obstruction, depth-one laws, finite binary coefficient bound, Gaussian coordinate certificates and no-density theorem are checked. On 26 December the [field bridge](lean/README.md#number-field-bridge-26-december-2026) completed the translation to the ring of integers. `GaussianField.refutation` includes the operator suprema with the undefined ratios at zero omitted, the common prime and the real-radius density. `GaussianField.image_zero`, `misses_one` and `two_test` test the second factor. Paper reductions still include the count of completed cylinders, the large-$x$ block construction and the separate clock analysis. No Lean theorem here purports to parse a PDF, uniquely recover an unpublished model, or negate all readings of Theorem 5.
