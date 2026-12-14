# Publication edition and release contract

Preparation only. No public visibility change, licence grant, DOI registration or upstream submission has been performed. The Lean 4.35.0 verification branch remains a separate frozen source.

## Ownership and rights

Confirm author name, affiliation/contact and AI assistance disclosure. The proposed licences follow the earlier A343099 and E365 publication model: CC-BY-4.0 for the original manuscript/figures and Apache-2.0 for newly authored Lean/code, subject to the author's explicit decision. Retain the OpenAI [upstream licence](../vendor/openai/LICENSE), the [Formal Conjectures licence](../docs/LICENSE-FormalConjectures.txt) and all applicable attribution, notices and modification records. Do not overwrite or relicense vendored files. Create the actual root licence and component scope map only after rights selection. Do not claim a DOI or an approved licence from the draft metadata.

## Edition freeze

Use the [full task register](../docs/publication/TASKS.md) and [owner readiness checklist](READINESS.md). The [Lamport-Plus companion](../paper/LAMPORT_PLUS.md), [reader guide](../paper/EXPLAINED.md) and [Lean reading guide](../verification/READING.md) belong to the intended reader payload.

Adopt the publication strengths of A343099 (separate paper, target, replay and assurance), E365 Paper III (source and evidence binding, immutable edition), and E364 Shifted Squares (ordinary proof / formal scope / computation separation). Keep the existing root Lake package and protected reference intact.

Before tagging a verified edition:

1. Finish the authorised verification sequence in [the runbook](../docs/verification.md), retain each actual result and its exact source, environment, export and axiom identities. Do not transfer a historical success to a changed selection.
2. Freeze the final candidate tree. Reconcile documentation-only changes with the original proof receipt by checking the exact selected Lean and dependency bytes; regenerate the relevant source-bound previews/manifest where needed. Never relabel a receipt with another commit.
3. Assemble and render the current [paper and supplement](../paper/BUILD.md), inspect the PDF and SVG, complete ODskills mathematical review, source correspondence and odManuscript inspection against the final edition. Clearly identify any remaining unreviewed layers.
4. Verify the finite control source and expected output, all reader links, author metadata, third-party notices and intended archive contents. Keep private logs, credentials, internal worktree paths, workspace IDs and unrelated research out of the public distribution.
5. Produce the final citation, component licence texts, edition record (main and supplement source/PDF byte sizes and SHA-256 digests), provenance record and SHA256SUMS for the actual release payload. Exclude the checksum file itself from its own checksum inventory; retain the proof source commit separately from the publication commit. Include only public-safe evidence.
6. Obtain the author's release decision. A preprint with formal verification explicitly pending is possible only as a separate authorised edition and must not use a verified-proof claim. A formal-assurance release requires the selected verification gates.

Use [the edition template](edition.template.json) to prepare the final source/PDF record; null fields deliberately prevent it from being a completed edition record. The aligned [draft render record](../paper/RENDER_RECORD.md) supplies the observed typesetting identities; the final public PDFs still require a release-bound refresh. The source of the paper is canonical; the generated reader must match it. Do not silently substitute the earlier manuscript/PDF that used a different small-coefficient proof.

## GitHub and Zenodo

Select the public-ready branch and change the default branch only after the intended tree and history are reviewed. Keep the superseded 4.36.0 branch historical. Promote [zenodo.template.json](zenodo.template.json) to a final .zenodo.json only when version, rights, creator metadata and release description are settled. The draft [CITATION.cff](../CITATION.cff) must agree with the final metadata. Use one immutable GitHub tag and enable the repository in [Zenodo GitHub integration](https://help.zenodo.org/docs/vcs/archive-software/vcs-upload/) before publishing the authorised release.

Read back the actual version DOI, archive contents, title, authors, version and licences. Link the DOI from ongoing metadata without moving the frozen release tag. The concept DOI and version DOI are not interchangeable. An automatic integration DOI is assigned after processing the release. Preserve a new immutable edition for changed paper files. Do not present an unissued DOI as reserved.

## Palomar and Formal Conjectures

Use the same frozen proof, not a 4.33.1 backport or a second substantive development. Check the current [Palomar submission service](https://submit.palomar-registry.org/) and [Formal Conjectures proof policy](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/PROOFS.md) before submission. Where required, add a thin Challenge/Solution/Comparator adapter and a schema-valid formalisation record from the existing reference/selection. The [Palomar metadata draft](formalization.template.yaml) and [thin adapter templates](palomar/README.md) are preparation only and are not submittable. The templates preserve the existing substantive Lean proof and its module inventory. The trusted challenge must not import the solution or an admitted theorem used by it. The original catalogue type and protected definitions must match, and actual checker results must be bound to the submitted source.

Only after a real Palomar entry/report exists, prepare the minimal catalogue contribution linking that exact entry. Preserve the existing seven-eighteenths variant; do not identify a GitHub issue by the catalogue number. Follow the receiving project's current contribution and AI-disclosure policies; the author reviews and writes the public submission. GitHub/Zenodo publication need not wait for the catalogue PR to merge. Record upstream acceptance only when observed.

For arXiv, keep category endorsement distinct from proof review and co-authorship. The GitHub/Zenodo publication is independent of endorsement. Any submission or correspondence is a separate author action.

[Waves and stop conditions](../docs/publication/WAVES.md).
