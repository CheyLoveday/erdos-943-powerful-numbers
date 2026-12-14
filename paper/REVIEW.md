# Source-anchored publication preparation review

**Reviewed material.** The substantive proof baseline is [364bec4](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1). The reader expansion is [ddaddf4](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/ddaddf49bfec6a1fb336f2dfcd6b8a301e9d84f8); the renderer/registration preparation is [56f186a](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/56f186a53a0fccfc3dc98db4e7e8713474db4050). Review is model-assisted author-side review, not independent specialist peer review or a new native formal verification.

## Pass 1 — Contribution, interpretation and scope

| Claim | Review finding |
| --- | --- |
| Weighted eventual bound | The manuscript and the exact theorem in [Theorems.lean](../E943/Theorems.lean) put one threshold before all positive weights. The stronger-looking weighted formulation is not presented as an asymptotically stronger open problem, because unweighted subpower growth implies it by the injection into representations of the scaled target. |
| Main catalogue conclusion | [Catalogue.lean](../E943/Catalogue.lean) explicitly transfers the positive count to the natural-number count, with at most two zero endpoints. The little-o exponent is an upper bound, not an equality or a uniform constant. |
| Mathematical input and originality | [Sources](../docs/sources.md) gives the pinned higher-abc theorem and contemporaneous work. The manuscript attributes the imported theorem and makes no priority or uniqueness claim. |
| Formal status | The native proof remains pending. Offline previews and historical external verification are not asserted as proof of the new deduction. |
| Other conjectures | E942, E365, E364 and growing-order extrapolations remain outside the manuscript theorem. |

**Result:** no identified mismatch in the intended written claim at this review scope. Specialist review of the deduction and final author-approved disclosure remain pending.

## Pass 2 — Mathematical reasoning and adverse cases

Reconstructed the complete argument in [LAMPORT_PLUS.md](LAMPORT_PLUS.md), with one local justification for each of the eight mathematical steps. The following are the load-bearing obligations and their review dispositions.

| Step | Necessary guard / adverse case | Disposition |
| --- | --- | --- |
| L1–L2 | A gcd-reduced summand need not be powerful; weights can contribute primes. | The proof preserves divisibility only outside S=nuv; the map into each gcd fibre is injective. |
| L3 | Doubling is not injective at even modulus. | The divisor-and-bit code retains the quotient of 2z; the unit reference slope is cancelled, not 2. |
| L4 | An unreduced denominator can remove the claimed projective height. | First/last coordinates are coprime under the exact primitive-fraction guard; all coordinates are nonzero and the telescoping sum is exact. |
| L5 | A nonzero exceptional polynomial need not be nonzero on any one proposed witness or on the diagonal grid. | The rational inverse up to scale proves the pullback is nonzero; repeated univariate root counting then supplies an actual eligible tuple from the full Cartesian pool. |
| L6 | Constants depending on the target would invalidate uniformity. | Fix the loss, tuple order, imported polynomial and constant, and pullback degree before the target, denominator and weights. The displayed positive margin is strictly positive. |
| L7 | Gcd groups and residual coefficient pairs must cover the original ordered population. | The disjoint split covers every realised numerator, and the divisor bound absorbs the aggregation and constant losses. |
| L8 | The catalogue admits natural-number zero endpoints. | Add at most two pairs and explicitly construct the little-o exponent. |

**Result:** no mathematical defect was identified in the reconstructed deduction from the stated rational sharp higher-abc input. This is a scoped ordinary argument review; it does not re-prove the imported theorem or certify the uncompiled Lean source. The [Lean reading guide](../verification/READING.md) separates these obligations from the actual native acceptance gates.

## Pass 3 — Reproducibility and reporting

- The manuscript is assembled from a single canonical ordinary proof. The aligned route is residual-coefficient and modular-slope counting, not the earlier norm-count manuscript.
- Replayed the existing finite arithmetic checker; its exact output matched the frozen JSON. Scope is finite only.
- The [render record](RENDER_RECORD.md) records exact source and output identities, tool versions, the initial typesetting defect, its correction, and inspection of all seven final pages. The two aligned PDF drafts are supplied separately; the source branch contains the renderer.
- Static navigation readback: checked 18 selected Markdown documents, 215 local path references and the selected lean-crosswalk heading anchor against the observed repository tree; no missing paths, negative nonexistent-file control rejected. The 23 external URL occurrences were not fetched. This is a scoped path audit, not a full native Markdown link-checker run.
- The [crosswalk](../specification/CROSSWALK.md) and native [verification runbook](../docs/verification.md) describe the actual candidate, protected definitions and shared support. No independent proof discovery is attributed to the reference.
- The [Palomar adapter](../publication/palomar/README.md) is a draft thin wrapper, not a compiled or accepted submission.
- Final native odManuscript inspection, mathematical specialist review, release-bound PDF/edition freeze, author rights, metadata, native Lean receipts and archival registration remain outstanding.

**Result:** reader/source preparation is suitable for the next private review stage. It is not approval for public release or a declaration that all formal obligations have been discharged.

## Owner decisions before release

1. Confirm the final author/contact/affiliation, original-work licence and AI-assistance disclosure; preserve upstream licences and notices.
2. Finish the authorised native verification stages or explicitly choose a pending-formal-verification preprint edition.
3. Bind the actual final proof source, rendered documents, selected evidence and version; obtain the author's release decision.
4. Register only the actual checked artifact and use the real resulting DOI/registry URL.

The [readiness checklist](../publication/READINESS.md) is the owner-facing gate; the [task register](../docs/publication/TASKS.md) gives the dependency order.
