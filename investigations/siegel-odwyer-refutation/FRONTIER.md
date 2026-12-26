# Where to resume

**Private handoff, 26 December 2026.** S is Siegel–O'Dwyer arXiv:2609.33018v1. T is Tao arXiv:1909.03562v7. See [versions](SOURCES.md), [precise statements](PROOF_CROSSWALK.md), [full derivations](OBSTRUCTION.md) and [audit](DEPENDENCY_AUDIT.md).

## What must change first

On $O_K$ take a nonzero proper selector ideal $\Lambda$ of index $p$ and an affine branch $B_j(z)=r_j z+c_j$ for each coset with $r_j$ invertible rational-linear. Interpret Defs. 16,19 as exact selection, $B_j(z)\in O_K$ iff $[z]=j$ for integral $z$. Use the embedding maximum $R$ in (1.4) and weights $R^{-d}$ on punctured balls. Otherwise the printed preservation requirement contradicts integrality and the density includes an undefined weight.

**Under Remark 6's one-prime reading the substantive Thm. 5 is false.** In $O=\mathbb Z[i]$ take $\Lambda=3(1+i)O$, $P=(3)$, coordinates $(a,b)=(x-y,y)$ for $x+iy$, and reduce to $(u,v)=(a\bmod6,b\bmod3)$. Apply to $(a-u,b-v)$ the map
$$
 (A,B)\mapsto(8B/3,7A/6)\quad(u\text{ even}),\qquad
 (A,B)\mapsto(B/3,A/6)\quad(u\text{ odd}).
$$
Selection is exact, $I-r_0$ is invertible, every slope scales at $P$ by 3 and factors with $\mu=1/3$. With nine branches of each kind $17^2\rho^2\le17^2(4/18)^9<1$ for $\rho=\prod\|r_j\|$. The even-$a$ half-lattice is invariant. Its points of modulus at least 30 strictly grow forever. With $f(z)=|z|-30$ every set of successes has at most $4/5$ of the logarithmic weight of every punctured disk. [O §5](OBSTRUCTION.md) and [`GaussianField.refutation`](lean/GaussianRefutation.lean) give the proof and the full field specialization. The stronger all-factor premise fails for this witness by [`GaussianField.two_test`](lean/GaussianTwo.lean). This also precludes (3.28). Neither a new averaging law nor a Fourier bound alone repairs this class. **The prime-selector and strengthened all-factor targets remain unresolved in general.**

### Frontier by proof branch

| Last supported assertion | Failure | Sufficient next obligation |
|---|---|---|
| For fixed $\alpha>1$, $N_y$ logarithmic on $y\le R\le y^\alpha$ has residue error $\ll Q/(y\log y)$ for ideal index $Q=o(y)$, by [R §1](REPAIR_AND_STRUCTURE.md). | S (7.20) drops distinct congruent pairs. Uniform residues need not give uniform words for composite selectors. | Check each selected coset modulo $\Lambda^{k+1}$ maps bijectively to $O/\Lambda^k$ at all depths needed. Proven on paper for prime selectors with MH4 and for exact scalar branches. |
| Under these bijections $k$ digits are uniform for uniform input modulo $\Lambda^k$. | Def. 48, Lemma 50 (3.20) give length-one probability $1/p$ instead of $(p-1)/p$. For the three shifts $(0,5,1)$ added before division by 3, the exact gap is $1/3$ for every precision $\ge2$. See `Runs.gap` and `Runs.not_comparison`. | Retain uniform nonrepeating run labels and iid lengths $(p-1)p^{-m}$ for $m\ge1$, with $k\ge(p/(p-1)+\delta)n+1$. Error at most residue error plus exponential tail. Recompute the clock or use §3 of R. |
| Chronological words have affine linear part given by the ordered product and translation given by the sum of suffix products applied to shifts. | S Rem. 61 fails for shortened Collatz. At one run zero mass mod 3 is $1/2$ versus 0, `Binary.not_remark61`. Def. 53 (3.26) mixes clocks. Even a contracting example refutes (3.29) literally, O §4. | Define a single acceleration and prove realization, including terminal label, two-sided height bounds through the window and control of unfinished paths. |
| For a fixed affine word $Mw+X$ the endpoint $z$ determines $w=M^{-1}(z-X)$. | After (7.99) endpoint membership drops the change test. (7.117)–(7.124) discard inverse support. On the intended clock (7.111) and (7.129) diverge on a binary block family. `Binary.sum_gap` checks the relative loss. | Retain $w\in U_y$ and the actual domain. Derive the true inverse weights before taking an expectation. For the scalar theorem the missing indicator is a congruence modulo $q^r$. |
| Props. 77,79,80 survive for their artificial test with positive depth and allowed parameters. | (7.150) makes even the full target have vanishing mass under the intended clock. | Obtain a common main mass for both input annuli, uniformly on all target subsets, with errors $O((\log x)^{-c})$. This suffices for density. Recovering S's stronger power estimate would require power errors throughout. |
| T Prop. 1.14 gives all-power fine mixing for the classical gaps. R §2 proves passage-to-density with summable errors. | No general law or high-frequency estimate on arbitrary number rings has been established. | For any fixed $\alpha>1$, compare input scales $x^\alpha,x^{\alpha^2}$, control nonhits and locations in the same clock and telescope. The input and offset quotients play different roles. |

## What is available now

* Under word bijections and MH1, log-almost every start reaches $R(z)^\theta$ or smaller for some fixed $\theta<1$ by the small-moment argument R §1. This does not authorize restarting the distribution.
* **Conditional result on paper.** On signed integers take coprime $p,q\ge2$, $H_0(z)=z/p$, $H_j(z)=(qz+b_j)/p$, $b_j\equiv-qj\bmod p$ for $0<j<p$, and $\log q< p\log p/(p-1)$. Accelerate between nonmultiples of $p$, sending a zero numerator to zero. For iid pairs $(j,a)$ of individual mass $p^{-a}$, $a\ge1$, let $\nu_r$ be the offset law modulo $q^r$ after $r$ maps $(qw+b_j)/p^a$. Projection to level $m\le r$ gives $\nu_m$. If the unhalved TV error from its uniform lift back to level $r$ is $\ll m^{-\sigma}$ uniformly for some $\sigma>0.7$, then for every real threshold tending to infinity in absolute input size, log-almost every signed start has a strict hit. R §3 proves this. R §4 derives such mixing from $\sup_{q\nmid\xi}|\widehat\nu_n(\xi)|\ll_A n^{-A}$ for every $A>0$ via stopped prefix separation. These are sufficient hypotheses. Necessity is proved only between all-power fine mixing and all-power decay for these compatible laws.
* **Corollary relative to Tao.** For $p=2,q=3$ and every odd $b_1$ the law is multiplication of Tao's by $b_1$, losing only $v_3(b_1)$ levels. This proves the restricted conclusion on paper using T Prop. 1.14. No claim about the classical conjecture or novelty.

## Disposition of the 23 December priorities

1. **Completed.** The [Gaussian bridge](lean/README.md#number-field-bridge-26-december-2026) verifies the field, ring of integers, ideal quotient, prime, operator norms, actual dynamics and real-radius logarithmic obstruction together. The zero-branch image is exactly $8\mathbb Z\times7\mathbb Z$ in the auxiliary coordinates. This isolates the factor over 2.
2. **Audited on paper.** [Scalar audit §§1–3](SCALAR_AUDIT.md) checks R §§2–4. GGM's positive-input theorem covers both halves for $p=3,q=4,b=(-1,1)$. Its positivity condition fails on the reflected half for $p=2,q=3,b=3$, which the Tao projection still covers. An in-strip renewal count is essential.
3. **No further Fourier family selected.** For $p<q$, [the signed phase argument](SCALAR_AUDIT.md#4-passing-from-the-existing-renewal-estimates-to-arbitrary-signed-offsets) reduces all of R's class to two existing estimates at the same bases. For $q<p$ the bound is deterministic. Outside the class, first establish the word, inverse and compatible-law requirements above.

## Recommended next task

Independently rebuild and audit the pinned Nashida r5 public bundle's `Family.black_structure` and `Family.renewal_white` in an isolated environment. Check the signed reduction to F against their actual types, including the $p=5,q=6$ nonunit test. Stop at a verified implication or the first genuine mismatch. Do not change the baseline pins. The comparison is explicit in [the scalar audit](SCALAR_AUDIT.md), which distinguishes the external statements from what was compiled here.

## Verification and private briefing

Run `bash investigations/siegel-odwyer-refutation/verify.sh` from the repository root. It checks hashes, the exact finite tests, graph agreement and the Lean transcript. For Lean alone run `bash investigations/siegel-odwyer-refutation/lean/check.sh`. [Build record and limits](lean/README.md). The analytic shell and asymptotic proofs, signed character argument and identification of full-law statements with the tested marginals remain mathematical arguments outside the local Lean build. Neither an author's revised manuscript nor the cited journal edition was available here.

For a private discussion, the independent evidence is the ternary first-change test, the binary depth-one comparison and the loss of arithmetic support and total mass. The Gaussian finding is separate. What survives is finite affine composition, input sampling, correct word laws under explicit hypotheses and a conditional scalar transfer. Useful questions are which stopping rule and quotient define the revised offsets, whether (3.26) was meant in run time, and whether MH4 was intended at one factor or with a requirement across all selector components. The account does not determine the exact unpublished route. No correspondence has been prepared or sent.
