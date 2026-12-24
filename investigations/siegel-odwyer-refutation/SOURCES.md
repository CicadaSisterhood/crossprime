# Primary source manifest

Prepared 2026-12-22. Updated 2026-12-23 for private review. PDFs are unmodified arXiv downloads, pinned to their version.

| File | Source | Version |
|---|---|---|
| tao-2019-v1.pdf | [Terence Tao, Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562v1) ([PDF](https://arxiv.org/pdf/1909.03562v1)) | v1, 2019-09-08 |
| tao-2026-v7.pdf | [Terence Tao, Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562v7) ([PDF](https://arxiv.org/pdf/1909.03562v7)) | v7, 2026-07-16; corrected revision |
| siegel-odwyer-2026-v1.pdf | [Maxwell Siegel and Rory O'Dwyer, Almost-Boundedness of Collatz-Type Maps on Number Rings via Archimedean Methods](https://arxiv.org/abs/2609.33018v1) ([PDF](https://arxiv.org/pdf/2609.33018v1)) | v1, 2026-09-26 |
| 2601.17030v5.pdf | [Maxwell C. Siegel, The Hydra Map and Numen Formalisms for Collatz-Type Problems](https://arxiv.org/pdf/2601.17030v5) | v5, manual cited here for comparison |

## Scope and access

All four local PDFs in the repository-root `resources/` were checked against the [hash list](SHA256SUMS) on 23 December. From the root run `sha256sum -c investigations/siegel-odwyer-refutation/SHA256SUMS`. Direct reading used local text extraction and visual checks of the formulas on S pp. 26, 57–58 and T7 pp. 27–28. Extraction can lose bars, subscripts and superscripts.

* **S** is Siegel–O'Dwyer v1, targeted throughout pp. 1–63, particularly §§3–7 and [18]. **T1** and **T7** are Tao v1 and v7. Compared their title pages, main statements, valuation, passage, mixing, decay and the changed renewal estimate. T7 §§4–6 examined for the transfer, §7 selectively for the dependencies and Lemma 7.9 correction. This is not a line-by-line certification of Tao. S cites the 2022 journal article [18]. That edition was not supplied or independently collated. The [crosswalk](PROOF_CROSSWALK.md) preserves this distinction. S [5], Gonçalves–Greenfeld–Madrid, is known here only through that bibliographic entry. No priority or coverage claim is based on it.
* Manual v5 Defs. 5.2–5.4 p. 10 checked directly, with (6.23), (7.34) and (7.45) as cross-reference points. The cross-prime results discussed in [intersections](RESEARCHBASE_INTERSECTIONS.md) are local readings and corrections with their own statuses.
* The original manifest marked the account as pending. The researcher supplied it as `siegel-on-the-refutation.md` and authorized this investigation. It was read locally, is ignored by Git and is deliberately neither copied nor hashed for circulation here. It gives a diagnosis and two directions, without a technical derivation or revised model. [INVESTIGATION.md](INVESTIGATION.md) and the researcher's authorization define the scope. No contact, upload, publication or baseline integration. Treat this directory's research as private working material.
* Repository baseline `9ce491347cd2a431be133fc0981efcc5bcf7792d`. Consulted `AGENTS.md`, root README rebuild section, `checks/task001.sh`, `references/{annotated-bibliography.md,crossprime.bib}` keys Arch and Tao, `docs/research/{claim-provenance,literature-review,solved-integer-hydra-benchmarks}.md`, the Phase I audit, relevant Lean and backlog files and the lattice investigation. [Exact links, sections and stable IDs](RESEARCHBASE_INTERSECTIONS.md) serve as the local source index. Three topical files in the external `research-notes/` link were used as read-only context, as identified there. No private notes or correspondence are needed to rerun the proofs.
* The reconstruction, auxiliary witnesses, conditional scalar argument, computational checks and reports were developed by the agent in this commission. Existing researchbase contributions retain their recorded provenance. The project bibliography already lists Arch and Tao v7. Propose dated status annotations and a separate T1 version record after review. Nothing here revises the original sources.
