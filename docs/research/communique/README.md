# Crossprime research communiqué

[Review draft](crossprime-communique.pdf) · [LaTeX](crossprime-communique.tex) · [Technical audit](../../../agent_work_product/phase-i-claim-audit-and-communique-results.md)

Five main pages. The sixth contains references, formal proof locations and a verification note. The [researcher guide](researcher-preparation.md) is private preparation material. Keep it separate from any later circulation decision. The draft awaits review.

## Build

From the repository root with Tectonic 0.17.0 on PATH, run

```bash
tectonic --untrusted docs/research/communique/crossprime-communique.tex
```

The output is `docs/research/communique/crossprime-communique.pdf`. Tectonic uses its XeTeX-based engine and handles reruns. Its first run needs access to the TeX bundle. With a populated cache add `--only-cached`. The article uses geometry, amsmath, amssymb, xcolor, hyperref and standard Latin Modern and Computer Modern fonts. No project toolchain changes are needed.

The source contains a hand-typeset `thebibliography` subset keyed to [crossprime.bib](../../../references/crossprime.bib) and the [source index](../../../references/annotated-bibliography.md). It preserves the cited revisions and passage locators without local-resource notes. No external bibliography pass or assets.

For inspection use `--keep-logs` and a temporary output directory. Check the last pass for layout, missing characters and citation warnings. Poppler commands from this folder include

```bash
pdfinfo crossprime-communique.pdf
pdfinfo -url crossprime-communique.pdf
pdffonts crossprime-communique.pdf
pdftotext -layout crossprime-communique.pdf -
pdftoppm -png -r 135 crossprime-communique.pdf /tmp/crossprime-review
```

Check equations visually. PDF text extraction can lose mathematical symbols. The source determines the formulas.
