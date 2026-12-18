# Post-Milestone I research gate

18 December 2026 · [Commission](../prompts/consolidation-and-literature-review.prompt.md) · [Claim ledger](../docs/research/claim-provenance.md) · [Critical review](../docs/research/literature-review.md) · [Communiqué dossier](#communiqué-dossier) · [Decision checklist](#gate-checklist)

**For researcher review.** Milestone I is complete for the two formal readings of the converse. The author’s intended equality remains unresolved. The same place above 3 contracts every nonempty word of the Lean witness. Yet a nonintegral formal predecessor maps to a global algebraic integer with no positive return. The norm hypothesis at the selecting prime controls maximum stretch, leaving room for exactly this behavior. No build failure or source-access issue invalidates the named formal result. Research remains frozen.

The strongest attribution change concerns Siegel’s [earlier wrong-value proofs](../docs/research/literature-review.md#the-antecedent-cited-at-the-decisive-step). They anticipate much of the scalar recovery argument under other hypotheses. The thesis also considers multidimensional correspondence in a restricted class. The [polynomial review](../docs/research/literature-review.md#benchmark-evidence) identifies the exact shortened map and a close coefficient proof in Snapp–Tracy (2008), with zero and tail qualifications. Priority for the proof technique remains unknown. Standard random iteration already covers much positive law theory. Neither a.s. convergence nor injective coding certifies rational arithmetic histories.

## Baseline and evidence

Initial `git status -sb` showed `main...origin/main [ahead 1]` with no modified or untracked files. `git rev-parse HEAD` gave `0a40e63a47aa3c28ba9ac8f70e2cc192f6a9f391`. No commit, move, change to Lean, dependency, provisioning, PDF or external note. No publication or contact. The stages below distinguish the freeze from the later source comparisons.

Read the checkout instructions, root guide, task commissions, [001 study](Task001.md), [inventory](Task001-inventory.md), [001](Task001-results.md), [002](Task002.md), [003](Task003-results.md), [004](Task004-results.md), [006a–009](Task006a-009-results.md) and [reconciliation](post-task009-reconciliation-results.md), modules and audits. The last report’s §§3–10 supplied checks to repeat. Its §§11–14 give advice and unresolved choices, superseded where the researcher has decided. The six backlog files, marked-lattice investigation, prompt, recollection, source manifest, preliminary polynomial notes and accessible relevant mathematical material under the read-only `research-notes/` link informed the coverage. Notes include informal definitions, proof attempts and seminar corrections. They confer no independent verification. The linked Hölder note was missing, so N02 uses a direct estimate. “Conditions A/B” has no usable definition here. The original talk behind the lattice recollection was unavailable.

### File manifest

Stage A, **11 edits and one new ledger**, frozen in [the checksum manifest](consolidation-stage-a.sha256). All paths are relative to the base checkout.

| File | Intervention and reason |
|---|---|
| [AGENTS.md](../AGENTS.md) | Correct the obsolete errata filename only. The live authority is the seminar review. |
| [README.md](../README.md) | Replace pre-integration statements, scope Milestone I, distinguish FFACC and show the gate. |
| [docs/research/claim-provenance.md](../docs/research/claim-provenance.md) | New claim-level ledger, including proof, status, limitations and provenance. |
| [docs/research/correspondence-after-task009.md](../docs/research/correspondence-after-task009.md) | Place, width, inverse-image, selector and global recovery qualifications. |
| [docs/research/hydra-formalism-review.md](../docs/research/hydra-formalism-review.md) | Update E01–13 and R01–02 with their actual scopes, withdraw W01, separate W02–04 and distinguish the harmonic conventions. |
| [docs/research/roadmap.md](../docs/research/roadmap.md) | Two permeable superstreams, milestones and freeze. Strategic reconciliation deferred. |
| [docs/research/task-queue.md](../docs/research/task-queue.md) | Historical IDs, splits, mergers, closures, tentative alternatives and unassigned obligations. |
| [docs/research/solved-integer-hydra-benchmarks.md](../docs/research/solved-integer-hydra-benchmarks.md) | Record the two paper controls separately from the candidates. |
| [investigations/backlog/elementary-arithmetic-of-hydra-families.md](../investigations/backlog/elementary-arithmetic-of-hydra-families.md) | Repair active navigation. |
| [investigations/backlog/intrinsic-state-spaces.md](../investigations/backlog/intrinsic-state-spaces.md) | Repair active navigation. |
| [investigations/backlog/periodic-word-measures.md](../investigations/backlog/periodic-word-measures.md) | Add a dated correction notice outside the original argument. |
| [investigations/backlog/state-measure-duality.md](../investigations/backlog/state-measure-duality.md) | Repair active navigation. |

The other **six new files** are `agent_work_product/consolidation-stage-a.sha256`, [references/annotated-bibliography.md](../references/annotated-bibliography.md), [references/crossprime.bib](../references/crossprime.bib), [references/literature-search-log.md](../references/literature-search-log.md), [docs/research/literature-review.md](../docs/research/literature-review.md) and this report, `agent_work_product/consolidation-and-literature-review-results.md`. Detailed source notes are in the linked review. The existing [polynomial source note](../references/function-field-collatz.md) and [lattice bibliography](../investigations/JerShuLattice/README.md#bibliography-and-access-record) remain identifiable. No parallel errata ledger was created.

Stage B only appended the historical concordance and F05 verification addendum to the frozen ledger. The [source comparison](../docs/research/literature-review.md#reading-siegel) records the [14] DOI correction, the limits of the older arguments and the separate irrational-input withdrawal. G01 corrects the false claim $T_3(-1)=0$ in the preserved lattice record. In fact it is $-1$. Noninjectivity follows independently from surjectivity of the even branch and existence of odd inputs. No change to the frozen mathematical or planning decisions was needed.

### Reproduce the checkpoint

From the repository root, before the append, all 12 entries passed `sha256sum -c agent_work_product/consolidation-stage-a.sha256`. The original ledger was 34,071 bytes. After the append use this verified check to recover the original content for hashing. An unqualified check of the complete current ledger against the old hash would fail by design.

```bash
python3 - <<'PY'
from pathlib import Path
import hashlib
for line in Path("agent_work_product/consolidation-stage-a.sha256").read_text().splitlines():
    digest, path = line.split("  ", 1)
    data = Path(path).read_bytes()
    if path == "docs/research/claim-provenance.md":
        data = data.split(b"\n## Literature concordance\n", 1)[0]
    assert hashlib.sha256(data).hexdigest() == digest, path
print("Stage A OK")
PY
```

## Verification

The external package layout and revisions agree with [README](../README.md#rebuild-and-audit). There is no standalone Lake provisioning here. These are the checks run in this review, with logs under temporary storage. Only their digests and results are retained in this report.

```bash
lean --version
for i in "$HOME"/Research/Lean-v4.29.0/.lake/packages/*; do echo "$i"; git -C "$i" rev-parse HEAD; done
sha256sum -c investigations/JerShuLattice/SHA256SUMS
mkdir -p /tmp/crossgate
for i in resources/*.pdf; do pdftotext -layout "$i" "/tmp/crossgate/$(basename "$i").txt"; done
export LEAN_ENV_ROOT="$HOME/Research/Lean-v4.29.0"
for t in 009 003 002 001; do bash "checks/task$t.sh" > "/tmp/crossgate/$t.log" 2>&1; echo "$t $?"; done
diff -u checks/Task002-output.txt /tmp/crossgate/002.log
for i in /tmp/crossgate/*.log; do echo "$i"; grep 'depends on axioms' "$i" | cut -d: -f2- | sort | uniq -c; done
sha256sum /tmp/crossgate/*.log
rg -i 'sorry|admit|^axiom|unsafe' Crossprime* checks
```

Lean release 4.29.0, x86_64 Linux. Actual revisions follow.

```text
lean               98dc76e3c0a9b856c9b98726b713fb04fab16740
mathlib            8a178386ffc0f5fef0b77738bb5449d50efeea95
aesop              7152850e7b216a0d409701617721b6e469d34bf6
batteries          756e3321fd3b02a85ffda19fef789916223e578c
Cli                7802da01beb530bf051ab657443f9cd9bc3e1a29
importGraph        48d5698bc464786347c1b0d859b18f938420f060
LeanSearchClient   c5d5b8fe6e5158def25cd28eb94e4141ad97c843
plausible          83e90935a17ca19ebe4b7893c7f7066e266f50d3
proofwidgets       3c52dee17f0cd89c1ec14de78920d1bdaa3d26b3
Qq                 707efb56d0696634e9e965523a1bbe9ac6ce141d
```

| Script | Exit | Axiom reports | SHA-256 of output |
|---|---:|---:|---|
| [001](../checks/task001.sh) | 0 | 9 | `17a1e3e0d932f9dcd610549423999045fb010eff179b7065ef0c70b8f68a57b1` |
| [002](../checks/task002.sh) | 0 | 6 | `cf5b1cd5c06d0658cead718d6414fd2df87a43ac520357f873c6f39c15a69f90` |
| [003](../checks/task003.sh) | 0 | 18 | `fca3f99dd63e81df46a896ed644cb7554abd0f8cc7efc004385fffe62d67b55b` |
| [009](../checks/task009.sh) | 0 | 68 | `2467b1e13a5800a91a7f4a6af851e40d13f31e45da797710c10c34f84483ec48` |

The fresh temporary builds use warnings as errors and the existing Lean audit files. [009](../checks/Task009.lean) includes the earlier integrated dependencies. [003](../checks/Task003.lean) includes the polynomial classification. Of 101 printed dependency lists, 99 contain exactly `propext`, `Classical.choice` and `Quot.sound`. `Crossprime.Converse.order` and `padding` omit choice. No unexpected axiom, no textual matches in the final scan, no difference from the tracked 002 output. This audit establishes the statements with their explicit hypotheses. It cannot decide source interpretation.

All seven [local hashes](../investigations/JerShuLattice/SHA256SUMS) passed. The pinned v5 SHA-256 is `b041192f050966ceafb03a5f9a846d90357fbc8d05416f46e3e6d5caa76a28e5`. The PDFs are local resources and should be identified by hash, independently of Git. Extraction emitted font warnings. Layout and glyphs in particular in the old quintic text are unreliable. No claim rests on that extraction.

### Finite reproduction

The Stage A rational checks gave C06’s first successor $(-108,-51)$, W03’s intermediate $(-6,-9/2)$ and actual successor $(20,17)$, and W04’s intermediate $(3,3/2)$ and actual successor $(-2,-2)$. The all-time arguments use the cone or invariant proofs in [C06 and W03–04](../docs/research/claim-provenance.md#controls). The Stage A direct counts and Stage B repeat including both Fourier sums match [J §3](../investigations/JerShuLattice/README.md#3-a-local-test-of-the-value-distribution-formula). The following combined command passed. Division by three further powers of $\pi$ inserts the inverse different. The second calculation uses floating-point phases and absolute tolerance $10^{-9}$ in count units. The exact width-one trace argument in F05 is independent.

```bash
python3 - <<'PY'
from fractions import Fraction as Q
from itertools import product
from collections import Counter
from cmath import exp, pi
def B(y,j,c):
    a,b=y
    return 6*b+j*c[0],Q(3,2)*a+3*b+j*c[1]
w,x,c=(-9,Q(-3,2)),(-9,-18),(0,Q(33,2))
assert B(w,1,c)==w and B(w,0,c)==x and B(x,1,c)==(-108,-51)
p,t=(-1,-1),(26,Q(43,2))
assert B(B(p,0,t),1,t)==p and B(p,1,t)==(20,17)
def odd(y):
    a,b=y
    return Q(3*a-7,2),6*b-8
assert odd((3,Q(3,2)))==(1,1) and odd((1,1))==(-2,-2)
for n in range(1,4):
    A,D=2**((n+1)//2),2**(n//2)
    reps=list(product(range(A),range(D)))
    counts=Counter()
    for word in product(range(7),repeat=n):
        a=b=0
        for j in reversed(word):
            a,b=Q(6*b-2*(a-j),7)+(j==1),Q(3*(a-j)-2*b,7)
        def red(y,m):
            return y.numerator*pow(y.denominator,-1,m)%m
        counts[red(a,A),red(b,D)]+=1
    def phase(u,v,extra):
        a,b=u
        c,d=v
        x,y=a*c+2*b*d,a*d+b*c
        for _ in range(n+extra):
            x,y=y,Q(x,2)
        return exp(2j*pi*float(2*x))
    for e in (0,3):
        for a,b in reps:
            s=sum(counts[c,d]*phase(u,(a-c,b-d),e)
                  for u in reps for c,d in reps)/len(reps)
            assert abs(s-(counts[a,b] if e else 7**n))<1e-9
    print(n,[counts[v] for v in reps])
PY
```

```text
1 [6, 1]
2 [26, 16, 1, 6]
3 [106, 56, 1, 16, 76, 56, 6, 26]
```

## Review and navigation limits

The [search log](../references/literature-search-log.md) and [72-key index](../references/annotated-bibliography.md) distinguish primary passages, excerpts, indirect evidence and versions. All nine families, six parked documents, J and seminar-only briefs have [comparisons](../docs/research/literature-review.md#investigation-matrix). The review is **partial historically**. Full retrieval of Hicks et al., Terras, Bernstein and parts of the Matthews chain, comparison of the two printed spectral papers to the revised preprints and identification of the motivating talk remain unresolved. The direct primary text for ST, BL, the thesis and the revised preprints supports the comparisons with those versions. No priority determination or comprehensive proof audit of the literature. The bounded follow-up options in the log address these gaps before any publication-sensitive attribution.

A local Markdown target and heading scan of 528 inline links in 37 checkout files found **29 historical link failures** in two files. The path guide below preserves the originals. It covers the repeated links too. The scan checks inline destinations and heading fragments, with URL decoding. It does not check every external URL, free-text filename or reference inside notes. The bibliography passed a structural check for unique matching Markdown and BibTeX keys, required fields, paired math delimiters and balanced braces. No BibTeX engine was installed. No rendered bibliography claim.

- [006a–009](Task006a-009-results.md) line 5 needs [the moved prompt](../prompts/Task006a-009.prompt.md).
- [Reconciliation](post-task009-reconciliation-results.md) lines 40–48, 82, 117–118, 127, 194, 367, 550, 1006, 1049 and 1245 contain 28 destinations relative to the former root. Prefix `../` for README, `docs/research/`, `references/`, `investigations/JerShuLattice/`, `checks/` and `Crossprime/`. Drop the leading `agent_work_product/` for sibling reports. Exceptions are the same [prompt](../prompts/Task006a-009.prompt.md) at line 45 and [intrinsic states](../investigations/backlog/intrinsic-state-spaces.md), [state–measure](../investigations/backlog/state-measure-duality.md) and [periodic words](../investigations/backlog/periodic-word-measures.md) at line 46.
- The missing `siegel-v5-errata.md` path now points to [hydra-formalism-review.md](../docs/research/hydra-formalism-review.md) in active guidance. Preserved commissions continue to identify their own historical paths. The 499 other local destinations resolved, including all active links tested. `git diff --check` passed.

## Communiqué dossier

**Scope for a separate writing commission.** Five main-text pages excluding bibliography. Keep the argument self-contained for a reader of [v5](https://arxiv.org/pdf/2601.17030v5) and ask for clarification of the interpretation. The following is supporting material. No letter, PDF, external message or private seminar has been produced.

### Page 1 · Statement and conventions

[C01–04, S01, E03](../docs/research/claim-provenance.md#milestone-i). Cite Definitions 5.1–4, (3.10), (6.21), Th. 6.1 pp. 19–20. Write $K=\mathbb Q(t)$, $t^2=2$, $O=\mathbb Z[t]$, $P=(t)$. Use $(a,b)=a+bt$ and label $a\bmod2$. Take invertible rational-linear parts, global translations, $I-r_0$ invertible, $B_0(0)=0$, and for $y\in O$ require $B_jy\in O$ **iff** its label is $j$. Assemble $H$ by these labels. Use bounded upper norms excluding the zero ratio. Read (i) as contraction somewhere for each canonical positive integer spelling, (ii) as simultaneous upper expansion at a prime dividing the selector. Low digit first means outermost first.

Write $W(L)$ for contraction at $L$ of some canonical positive word and $V_L(a,x)$ for all-width zero-seeded convergence to the embedding of $x\in O$. For rational $a\in\mathbb Z_2$, including zero, set $T(x)\equiv\exists k>0,\ H^k(x)=x$. Exhibit

$$
\big[\forall L,\ W(L)\Rightarrow V_L(a,x)\Rightarrow T(x)\big]
\ \Longleftrightarrow\
\big[(\exists L,\ W(L)\land V_L(a,x))\Rightarrow T(x)\big].
$$

Both universal claims over systems and inputs are refuted in [Conclusion.lean](../Crossprime/Converse/Conclusion.lean). The sketch excludes naturals and mentions some $\ell_n$ with $n\ge0$ where (i) starts at 1. The witness works with a positive index and a non-natural input. No all-completions condition tested.

### Page 2 · Verified witness

[C05–06](../docs/research/claim-provenance.md#milestone-i). Give the entire system, so the reader can check parity and slopes without Lean.

$$
R(a,b)=(6b,3a/2+3b),\qquad B_j(y)=Ry+(0,33j/2).
$$

Here $\det R=-9$, $\det(I-R)=-11$. The second coordinate detects parity. The norm at $P$ is $\max(|a|_2,|b|_2/\sqrt2)$, giving operator norm $\sqrt2$ with a neutral direction. At the inert prime above 3 the maximum norm gives $\|R^k\|\le3^{-k}$ for every $k>0$. Put

$$
w=(-9,-3/2),\quad x=(-9,-18),\quad B_1 w=w,\quad B_0w=x.
$$

The code $-2=01^\infty$ in low-first notation has empty canonical spellings at widths zero and one. For $N\ge1$, $X_N=x-R^Nw$ including width one. The limit is global in the stated sense. The selected label at $x$ is 1 and $H(x)=(-108,-51)$. Both branches preserve $a\le-9,\ b\le-18$ and force next $a\le-108$, excluding every positive return. Use `concrete`, `full_limit` and `Orbit.no_return`. A wrong first edge alone would leave alternative cycles open.

### Page 3 · What breaks and how earlier work differs

[A01–06, L01–03](../docs/research/claim-provenance.md#recovery). From (6.63)–(6.64) a repeated tail can give $B_vw=w$. That is a composition of branch formulas. For C06 the prefixed endpoint is integral, the tail is exterior at $P$, and its edge to $x$ is unavailable to the arithmetic map. Operator upper expansion permits neutral and contracting directions. Exact integrality controls the inverse image only after intersecting with $O$.

Compare [Part I, Cor. 2 and Lemmas 6–7](https://arxiv.org/pdf/2007.15936v4) and [thesis Ch. 5](https://arxiv.org/pdf/2412.02902v1) Def. 5.19 and Prop. 5.14. For odd scalar multipliers divided by two, an exterior input stays exterior. The older multidimensional hypotheses are also restrictive. C05 does not invalidate either precedent. Keep the separate Prop. 3.1 result to one sentence if space is tight.

### Page 4 · Paper controls

[W01–04](../docs/research/claim-provenance.md#controls). Label these as paper arguments, distinct from the rebuilt witness.

- **Forward W02.** $B_0(a,b)=(a/2,-b)$ and $B_1(a,b)=(3(a-1)/2,3b)$. Both upper norms at $P$ are 2. At 3 each canonical positive word contracts because it contains a one. The genuine all-zero cycle $(0,\pm1)$ is invisible. All seeded values are rational. Even where the rational axis may be dense, removing the rational prefix of any convergent rational code along whole blocks gives a rational fixed point since $3^s/2^k\ne1$ for $k>0$. Thus its value cannot be $\pm t$. Requiring every nonempty word to contract changes this test. Never reuse the withdrawn $3b/2$ branch.
- **Pure W03.** Keep $R$, change only the odd translation to $(26,43/2)$. Now $B_1 B_0(-1,-1)=(-1,-1)$ via $(-6,-9/2)$. Low-first $(10)^\infty$ represents $-1/3$. Contraction at 3 handles both remainders. The selected successor $(20,17)$ stays in the positive cone thereafter. Purity, common linear part and common contraction together do not repair the converse.
- Keep W04 in reserve as a separate unequal-linear-part check. Omit the harmonic audit and the backlog from the communiqué.

### Page 5 · Possible repairs and questions

Use A02–06 as **conditional paper arguments**. For a visible genuine block of width $k$ bound the error at $dk+r$ by controlling $M_v^d(B_{v|r}s-x)$ for all $0\le r<k$. For a represented prefix and tail require compatible inverse-prefix continuity to extract $w=B_u^{-1}x$ globally. For arithmetic recovery a sufficient local certificate is $B_j^{-1}L=b_j+J$ in the full ambient space at selecting places, combined to recover the unique label. Under the correct inclusion this amounts to $r_jJ=L$ on full local lattices. Scalar valuation descent is a separate route. On consistent finite edges the prefix stays on the formal cycle, forward integrality closes the cycle, and unique labels force repetition from the start with period dividing the block width. Necessity of the ambient test is unsupported. B01 provides independent comparison data only.

**Questions and likely objections**

1. Does equality in a single witnessing completion express the intended value, or is an additional common global comparison required? The example supplies a global endpoint at one common contracting place.
2. Was (ii) meant to require preservation of exterior states, similarity or a lower expansion bound? The displayed upper norm does not give these. Does the earlier wrong-value hypothesis carry over separately?
3. Does (i) include a positive-width zero word, and are natural inputs intended? W02 depends on the first choice. Neither excluding naturals nor demanding a common place for every nonempty word removes C06.
4. Is a periodic endpoint the whole goal, or must the given address be the cycle itinerary? A formal fixed point, a periodic endpoint and purity of the particular code have different proof obligations.

## Gate checklist

- **Complete** — baseline and checkpoint, exact formal scope, active corrections, claim and investigation concordances, four rebuilds and axiom audit, source database, comparisons and preparatory dossier.
- **Partial** — historical and journal coverage as above. No claim of priority, proof audit of all sources or rendered bibliography. The 29 inherited historical links are documented in place of rewriting history.
- **Blocked on human decisions** — acceptance or bounded remediation of this evidence base, interpretation of the unindexed theorem and eventual release of the freeze. No technical blocker to reviewing the existing formal result.
- **Not authorized** — new mathematical work, Tasks 010a–011a, advancement of 012, backlog experiments, strategic reprioritization, final communiqué, seminar execution, contact, commit or push.

After researcher review and acceptance, separately commission the five-page LaTeX communiqué, rendered PDF inspection, private preparation and adversarial seminars with revisions. Only the researcher can accept the gate. After reopening, evaluate **every** parked investigation independently, including competitors outside correspondence. Then perform strategic reconciliation preserving this baseline and historical IDs, reconsider the proposed tranche and early 012 diagnostic, and obtain explicit approval of the next mathematical commission.
