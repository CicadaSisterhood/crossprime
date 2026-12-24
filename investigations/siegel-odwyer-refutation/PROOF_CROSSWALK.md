# Claims and proof crosswalk

[S, T1 and T7](SOURCES.md) denote the local PDFs. Pages are printed pages. S [18] on p. 63 cites Tao in *Forum of Mathematics, Pi* 10 (2022), without an arXiv version. Neither supplied preprint is identified as that edition. S's references to Prop. 5.2, Lemma 5.3 and (5.18) match T7 numbering, unlike T1. S Prop. 2's “1.1.7” means 1.17 by its formula and p. 21. T7 is the comparison text. No journal-to-v7 identity is assumed.

## Exact targets

**T7 Def. 1.2 pp. 2–3, Thms. 1.3, 1.6 pp. 3–4.** On positive integers $C(n)=n/2$ for even $n$ and $3n+1$ otherwise. For every $f:\mathbb N_{>0}\to\mathbb R$ tending to $+\infty$ at infinity, the set of $n$ with $\min_{k\ge0} C^k(n)<f(n)$ has logarithmic density one. For $A$ this density is
$$
 \lim_{X\to\infty}\frac{\sum_{1\le n\le X,\ n\in A}1/n}{\sum_{1\le n\le X}1/n}.
$$
Likewise on positive odd integers, restricting both sums and the domain of $f$, for $\mathrm{Syr}(n)=(3n+1)2^{-\nu_2(3n+1)}$. The odd minimum after stripping initial powers of two equals the original minimum. Fixed valuation $a$ has full-space density $2^{-a-1}$ by the odd harmonic sum (the paragraph following Thm. 1.6 prints $2^{-a}$). T1 has the same theorem statements. No monotonicity, universal set independent of $f$, natural-density conclusion or fixed bound is asserted.

**S Def. 4 (1.4), Thm. 5 (1.7)–(1.12) pp. 3–4, Defs. 12, 14, 16, 19 pp. 6–8.** For every number field $K$ of degree $d\ge1$, $O=O_K$, nonzero proper ideal $\Lambda$ of index $p\ge2$ (not necessarily prime), the $p$ branches are $B_j(z)=r_jz+c_j$ with $r_j\in GL_{\mathbb Q}(K)$ and $c_j\in K$, one per coset, zero first. $H(z)=B_{[z]}(z)$ maps $O$ into $O$. Proper means $I-r_0$ invertible, integral means for **all** $j\in O/\Lambda$ and $z\in O$, $B_j(z)\in O$ iff $[z]=j$. Centering is not required. Write $R(z)=\max_{\sigma:K\hookrightarrow\mathbb C}|\sigma z|$, $\|r\|$ the supremum of $R(rz)/R(z)$ on nonzero inputs, and $\rho=\prod_j\|r_j\|$. Require

1. MH1, $\rho<1$.
2. MH2, some one prime ideal $P\mid\Lambda$ has $\sup_{z\ne0}|r_jz|_P/|z|_P>1$ for every $j$.
3. MH3, $(p-1)^2\rho^d<1$ (implies MH1).
4. MH4, for each $j$ some $\mu_j\in K^\times$ with $v_\Lambda(\mu_j)\le-1$ and $\Lambda$-adic isometry $u_j$ with $r_j=\mu_j u_j$. Remark 6 renames $P$ as $\Lambda$ even in the composite case. With normalized $v_P$ this implies MH2.

For an arbitrary archimedean absolute value $|\cdot|_\infty$, for every $f:O\to\mathbb R$ with $f(z)\to+\infty$ as $|z|_\infty\to\infty$, there exists $S\subset O$ with $d_{\log}(S)=1$ such that for every $z\in S$
$$
 f(z)>\min_{k\ge0}|H^k(z)|_\infty .
$$
Def. 38 (2.40)–(2.42) p. 13 uses weights $R(z)^{-d}$ in $0\le R(z)\le X$, divided by the weight of that ball and passed to the limit. This density is independent of the chosen single archimedean place. The wording “any” does not explicitly order a simultaneous choice across places. The Gaussian example already fails for the usual complex modulus at either embedding.

**Literal issues.** Def. 16 p. 7 says every branch preserves *every* integral input. With Def. 19(I) this is impossible, as one may take a wrong label. The conjunction makes Thm. 5 vacuous even before the singular zero weight. The substantive reading uses preservation on the selected coset, supported by Ex. (2.19) and Siegel v5 Def. 5.3 p. 10. Delete 0 or assign it any fixed finite weight. (1.4) controls over the loose real-coordinate description. For multiple infinite places $R$ and a single modulus are different and a minimum at a single place need not follow from discreteness of the full lattice. A hit below $f$ needs only an iterate. No replacement of “min” by “inf” is needed for our witnesses. An all-factor MH4 would be a new requirement. S [17] cites the manual without pinning v5.

## Dependency correspondence

| Obligation | T7 | T1 comparison | S and change required |
|---|---|---|---|
| Affine acceleration | pp. 4–5 (1.1)–(1.7), Lem. 2.1 p. 14. An odd endpoint enforces the valuation block. | pp. 4–5, Lem. 2.1 §2 | Def. 23 p. 9 is outermost first, (3.13) p. 17 chronological, (4.14)–(4.16) pp. 25–26 compose chronologically. Preserve order and certify completion. |
| Short symbolic comparison | Prop. 1.9 p. 6 (1.11)–(1.12), §4 pp. 18–20 Lem. 4.1. Odd uniformity modulo $2^{n'}$, $n'\ge(2+c_0)n$, error $O(2^{-n'})$ gives geometric vector error $O(2^{-c_1 n})$. | p. 6 (1.11) incorrectly uses all residues for an odd variable. p. 18 repeats the issue. Use T7's odd classes. | Prop. 43 p. 16 quotes the corrected comparison. Defs. 45,48, Lem. 50 pp. 17–20, Prop. 68 and (6.1)–(6.32) pp. 33–40 change to *all maximal runs*. Need full word lift plus correct law. |
| Input sampling and passage time | Lem. 2.2 p. 15, §5 pp. 20–21 (5.1)–(5.5), Prop. 1.11 pp. 8–9 (1.19). | Lem. 2.2 p. 13, (1.18), (5.1)–(5.3) | S Lem. 41 pp. 13–14, Assumption 1, Lem. 57, Prop. 65 pp. 22–31, Prop. 69 and (7.31)–(7.53) pp. 40–46. Need joint counts and an adequate residue depth. |
| First passage comparison | $\alpha=1.001$, odd log samples $N_y$ on $[y,y^\alpha]$, $y=x^\alpha,x^{\alpha^2}$. Nonhit $O(x^{-c})$, location distance $O((\log x)^{-c})$ in (1.19)–(1.20). | Prop. 1.11 p. 8 (1.18)–(1.19), $\alpha$ sufficiently close to 1 | S Defs. 51,53 and Lem. 54 pp. 20–21 use whole annuli, threshold $R$, sentinel 1. (3.29) asks for **power** $O(x^{-(\alpha-1)c})$. (3.26) uses a different clock. Lem. 54 states MH1–3, Rem. 55 and proofs use MH4 too. |
| Window, split and exact inversion | Prop. 5.2 pp. 22–25 (5.8)–(5.19). Typical paths, split $n-m_0$, shell and exact $M=F_{n-m_0}\bmod3^{n-m_0}$. | §5 pp. 19–21, (5.10)–(5.14), congruence (5.13) | S Def. 62, Prop. 64 pp. 26–27, Lem. 70 and Claims 72–73 pp. 47–52. (7.99) requires an exact event identity. Ex. 74 and Prop. 75 pp. 53–57 replace the congruence by real proximity, losing support. |
| Offset law | (1.21)–(1.25), Lem. 1.12, Rem. 1.13 pp. 9–11. $F_n$ on iid gaps modulo $3^n$ is projectively consistent. | (1.20)–(1.21) pp. 8–9, Lem. 1.12 | Def. 60, Rem. 61 p. 26, (7.103)–(7.109) pp. 53–54. The Haar projection and a random finite run truncation are different. |
| Test against a common coarse law | (5.20)–(5.23), Lem. 5.3 pp. 26–28 bound the test, then Prop. 1.14 p. 11 removes fine dependence. | (5.15)–(5.17), Lem. 5.1 pp. 22–23 | S (7.101), Def. 76, Props. 77–80 pp. 53, 57–61. (7.129) needs correct reweighting. (7.150) bounds individual masses, losing normalization. |
| High frequencies | T7 Prop. 1.17 p. 12 (1.28) feeds §6 pp. 28–33 via stopping, Plancherel, Lem. 6.2 and Cor. 6.3. §7 pp. 33–56 proves decay via Prop. 7.1, Lem. 7.2, Prop. 7.3, Lemmas 7.4, 7.6–7.7, Prop. 7.8 and Lemmas 7.9–7.10. | Prop. 1.17 p. 11 unnumbered display, §§6–7 pp. 23–48 | S Prop. 2 p. 2 states the classical estimate. There is no generalized proof. Prop. 69 uses transforms on the **input** quotient, a different problem. |
| Descent across scales | §3 pp. 16–18 Thm. 3.1 gives a full-log-ball tail $O((\log N_0)^{-c})$. | §3 pp. 15–16 without the same numbered formulation | S Thm. 67 pp. 31–33 uses $N_x$ on an annulus and $n\ge1$. The printed telescoping bound needs correction. See [replacement](REPAIR_AND_STRUCTURE.md). |

### The correction relevant to a future proof of decay

T1 Lem. 7.6 p. 42 (7.48) exponentiates the negative count of white visits through $t_{\min(r,R)}$ plus $\epsilon\min(r,R)$ without a cutoff. T7 Lem. 7.9 p. 50 (7.57) bounds
$$
 \mathbb E\,1_{R\le r}\exp\left(-\sum_{p=1}^{t_{\min(r,R)}}1_W((j',l')+v_{[1,p]})+\epsilon R\right)\le e^\epsilon
$$
for iid Hold steps, positive integer $R$, $(j',l')\in\mathbb N_{>0}\times\mathbb Z$ and the sufficiently small fixed $\epsilon$. Keep the cutoff. T7 uses it near the end of §7.4. No proof here imports the earlier unconditional exponential moment. This comparison is confined to the supplied editions and the affected proof path.
### A separate summation point in T7

While comparing S Prop. 79 to T7 Lemma 5.3, I checked the last displays on printed pp. 27–28 visually. The final majorant summed as written over positive $a_i$ is $\sum 2^{-\sum a_i/2}=(1+\sqrt2)^{m_0}$. Finiteness for fixed $m_0$ alone does not give the required uniform constant. There is a short repair from the preceding bounds. Write $s=\sum a_i$. Retain $2^{-s}a_{m_0}$ in both ranges, whose sum is exactly 2. In the large range $2^s>x^{1/2}$, sum the extra $3^n2^{-s}$ by bounding it by $3^n x^{-1/4}2^{-s/2}$. Its sum is at most
$$
 x^{(\log 3)/(10\log 2)-1/4+10^{-5}\log(1+\sqrt2)}=o(1)
$$
by T7 (1.18), (5.1)–(5.2) and $n\le n_0$. The preceding bounds also follow directly from (5.24)–(5.25) and the indicated large-range lower bound on $M$, using the actual penultimate multiplier $3^{m_0-1}$. Thus the uniform estimate survives this issue. [R §3](REPAIR_AND_STRUCTURE.md) offers a separate route allowing a polylogarithmic loss. Neither this observation nor any of the S witnesses refutes Tao's theorem.
