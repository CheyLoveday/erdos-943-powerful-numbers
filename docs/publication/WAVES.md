# E943 publication and verification waves

**Goal:** a single citable E943 paper/Lean artifact, with a precise independent target, real native verification, reader-friendly documentation, reproducible edition and downstream registration. Retain the existing Lean 4.35.0 architecture. Do not backport to 4.33.1 or revive 4.36.0.

**Input:** candidate [364bec4976ec6477cff6da15b2201efe3b6983e1](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1). Three RC1 offline previews and five adverse input tests are repository-reported passed. Native Lean verification is pending. The separate publication branch adds documentation and finite controls, not proof-source edits. Original preview artifacts must remain attached to their actual source revision.

The [full task register](TASKS.md) gives bounded actions, owned outputs and acceptance conditions for each wave. [Controller issue #1](https://github.com/CheyLoveday/erdos-943-powerful-numbers/issues/1) tracks the actual evidence; [readiness checklist](../../publication/READINESS.md) separates preparation from a completed release.

## Dependency order

~~~mermaid
flowchart TD
    V0["V0 · frozen source and offline previews (reported)"] --> V1["V1 · dependency build"]
    V1 --> V2["V2 · complete deduction"]
    V2 --> V3["V3 · strict protected comparison and six checks"]
    V0 --> P1["P1 · publication reader and aligned manuscript"]
    P1 --> P2["P2 · typeset, review, finite replay, crosswalk"]
    P1 --> P3["P3 · metadata, rights, public-safe evidence"]
    V3 --> R1["R1 · seal verified edition"]
    P2 --> R1
    P3 --> R1
    R1 --> R2["R2 · author-approved GitHub release"]
    R2 --> R3["R3 · Zenodo archive readback and DOI"]
    R2 --> U1["U1 · Palomar registration"]
    U1 --> U2["U2 · minimal Formal Conjectures PR"]
~~~

Publication writing and metadata preparation can proceed alongside V1–V3. Integrate the reader branch only after preserving the frozen proof selection. The verified release depends on both lanes, not on completion of unrelated research.

## Wave register

| Wave / task | Dependencies | Owned output | Acceptance and stop |
| --- | --- | --- | --- |
| W0 / V0 source binding | supplied candidate | existing verification/selection and preview inputs | Baseline identified; preserve historical previews. No native claim. |
| W1 / V1 focused dependency | V0; authorised actual environment | dependency receipt for sharp_higher_abc and fromOpenAI | Exact type and permitted transitive axioms, successful targeted native build. At first substantial port blocker stop and report file, declaration, error and estimated scope; no full port. |
| W1 / P1 publication preparation | V0 | visual README, SVG, canonical assembled manuscript, supplement, crosswalk, draft citation, finite controls, this register | Reader paths and mathematical guards preserved. Draft prepared on separate branch; no formal status promotion. |
| W2 / V2 deduction | V1 PASS | complete E943 build; three final theorem types and boundary examples | Actual source-bound native type matches and axiom outputs; reject conditional replacement, sorryAx and unapproved custom axioms. Stop on first material failure. |
| W2 / P2 edition review | P1; begin immediately; incorporate V2/V3 results before freeze | main/supplement PDFs, source-bound review records, finite output, link and diagram checks | Reassemble from canonical source; inspect both PDFs; check exact mathematical correspondence; actual odManuscript receipt or explicit author-approved limitation if unavailable; distinguish model-assisted and specialist review. No stale or unrelated PDF. |
| W2 / P3 metadata and public scope | P1; author rights/metadata choices | actual licence scope, notices, citation, edition/provenance template, sanitised evidence | No private workspace information or access credentials; no false DOI or proof status. Do not grant rights on the author's behalf. |
| W3 / V3 strict verification | V2 PASS; reviewed strict preview and remaining budget | six per-checker outputs, protected comparison, exported axiom audit, cleanup/settlement | Complete comparison for three theorem types and ten definitions; six completed passes on the same export; only standard permitted axioms. Report timeouts/failures separately, never promote incomplete evidence. |
| W4 / R1 seal edition | V3 PASS + P2 + P3 | immutable selected source and reader payload, manifest, hashes | All claims mapped to real evidence. If documentation is integrated after a verified run, bind unchanged selected source bytes and original receipts honestly; re-run affected selections where required. Human release decision pending. |
| W5 / R2 release | R1 and explicit author approval | default branch, GitHub tag and release | Verify public-safe tree/history, licence and tag commit. Activate Zenodo integration before the actual release. No automatic publication. |
| W5 / R3 archive | R2 | actual version DOI and archive record | Read back exact archive, metadata and source identities. Do not mutate frozen tag. |
| W5 / U1 registry | R2, V3, current registry requirements | Palomar entry and actual report | Thin adapter only if required; independent challenge, exact selected target, checked proof, approved axiom policy. No duplicate proof project. |
| W6 / U2 catalogue | U1; current upstream policy | minimal catalogue change and author-approved PR | Preserve existing variants; use real Palomar URL; verify statement fidelity and CLA/policy requirements. Record actual acceptance separately. |

## Budget and stopping conditions

The existing [verification runbook](../verification.md) and [campaign policy](../../verification/campaign.json) govern execution. No new spend is authorised by this plan.

| Native stage | Modelled reservation |
| --- | ---: |
| Dependency | $10.651488 |
| Deduction | $10.651488 |
| Strict | $19.802976 |
| Total | $41.105952 |
| Remaining nominal headroom | $8.894048 |

Ceiling: $50. Reconcile actual prices, storage/transfer, settled and reserved charges before each stage. The first authorised next stage is V1 only, using the existing reviewed preparation procedure. No parallel speculative builds, automatic retry, new provider allocation, or substantial port. Retain failures and recover/stop exact worker identity under the existing policy. A preview is not a reservation actually incurred.

## Reader design decisions

- A343099: separate specification, human proof, exact replay and verification.
- E365 Paper III: immutable edition, proof correspondence, reproducible source and receipts.
- E364 Shifted Squares: distinguish theorem, ordinary argument, formal proof and finite computation.
- RH-public: use a reader-facing proof map and explanatory visual, without reproducing the deep nested manuscript tree.
- Keep one mathematical source body in [docs/proof.md](../proof.md), one generated [manuscript](../../paper/MANUSCRIPT.md), one supplement and one authoritative [native verification record](../verification.md). No separate theorem registry.

## What is actually prepared

The [human-readable explanation](../../paper/EXPLAINED.md), [complete Lamport-Plus proof](../../paper/LAMPORT_PLUS.md), [reader reconstruction exercises](../../paper/READER_CHECK.md) and [Lean source reading guide](../../verification/READING.md) supplement the original canonical proof and the existing verification selection.

[Visual README](../../README.md), [visual abstract](../../paper/VISUAL_ABSTRACT.md), [paper build](../../paper/BUILD.md), [correspondence](../../specification/CROSSWALK.md), [finite replay](../../certificates/README.md), and [release contract](../../publication/RELEASE.md) are prepared on the publication branch. Aligned draft PDFs have been rendered and inspected, and the [draft render record](../../paper/RENDER_RECORD.md) and [preparation review](../../paper/REVIEW.md) record their exact scope. Final release-bound PDFs, native odManuscript inspection, real licence decisions, final manifests, hosted Lean receipts, release/DOI and registry actions remain open. No old evidence has been promoted. The existing proof branch, source inputs and budget remain unchanged.

**Next ready mathematical action:** V1, focused dependency build, as already authorised in the owner's report. **Next ready publication action:** P2/P3 preparation in parallel; the final verified edition cannot be sealed until V3 and the reader/rights gates pass.
