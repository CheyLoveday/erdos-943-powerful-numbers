# Release readiness: owner checklist

This is an author-side release checklist, not a completed verification report. The mathematical body, explanatory material and source are prepared. The native Lean record at the selected source baseline still reports pending compilation and checker replay.

| Gate | Required evidence | Status |
| --- | --- | --- |
| Exact mathematical claim | [Canonical proof](../docs/proof.md), [Lamport-Plus proof](../paper/LAMPORT_PLUS.md), [crosswalk](../specification/CROSSWALK.md) | Prepared |
| Reader material | [Visual abstract](../paper/VISUAL_ABSTRACT.md), [human explanation](../paper/EXPLAINED.md), [reader questions](../paper/READER_CHECK.md) | Prepared; reader assessment not run |
| Main/supplement edition | Exact current source, rendered PDFs, actual build/visual receipts | Draft render and visual checks recorded; final freeze pending |
| Source-scope controls | [Finite replay](../certificates/README.md), source checks, generated manuscript match | Historical and preparation evidence; final release recheck pending |
| Native dependency and final proof | [Verification runbook](../docs/verification.md), actual focused receipts | Pending |
| Strict assurance | Actual protected comparison, export-wide permitted axioms, all six checker outcomes | Pending |
| Mathematical review | [Source-anchored preparation review](../paper/REVIEW.md), corrected findings, actual review scope and independence | Preparation review recorded; author/specialist review pending |
| Document inspection | Native odManuscript result on the actual main/supplement edition, or explicitly accepted limitation | Pending |
| Rights and author metadata | Approved original-work licence and preserved third-party rights, contact/affiliation, AI disclosure | Pending |
| Public payload | Clean public files/history, immutable edition/provenance record and SHA-256 inventory | Pending |
| Publication | Author release decision, real GitHub tag, actual Zenodo version DOI and archive readback | Pending |
| Registry and catalogue | [Prepared adapter](palomar/README.md); actual Palomar result, current upstream policy and accepted correspondence | Pending |

The next native stage is the focused dependency build only. The publication branch is not a second proof project. The [task register](../docs/publication/TASKS.md) and [wave register](../docs/publication/WAVES.md) define prerequisites. The [release contract](RELEASE.md) defines the sealing and public-release boundary.

## Adverse release controls

The final release review must reject: a PDF derived from the obsolete small-fibre argument; a changed Lean input with a historical receipt; an admitted higher-abc premise labelled unconditional; a failed/timeout checker counted as a pass; a draft citation containing an invented DOI; and a private workspace identifier or unrelated private source in a public archive. These are required discrimination cases, not tests already run.
