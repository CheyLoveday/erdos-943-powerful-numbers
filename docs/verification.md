# Verification record

## Selected proof

The candidate is the standalone Erdős #943 proof on `codex/lean-4.35.0`. It descends from the 4.36.0 source draft at `065f47bf3db1d0548bc55fde4b3d4d528c3cdb61`. The final interfaces are `Erdos943.weighted`, `Erdos943.ordered_powerful_pairs` and `Erdos943.erdos_943`. The catalogue theorem uses the statement from Formal Conjectures at `b7b272159faa4b783c84eabf44e115fc099cd33c`. See the mathematical scope and correspondence in the proof. [Proof crosswalk](proof.md#lean-crosswalk) · [Catalogue statement and source](sources.md#formal-conjectures-statement)

The toolchain is Lean 4.35.0 and Mathlib is `56a005855ea17e0b0958f73ec801ae140b0a1679`. The standalone lock has SHA-256 `2a4ac13bb98b4fc2e7eb14b3f55420a1f13aa3b16c05acc7cefd69f0684b756b`. Its eight inherited dependency entries match the Mathlib manifest, whose SHA-256 is `6fcb8417bf0d6056cebf3c9f9bacd4569f21f3b9c571c60649150b9118b55147`. All nine package entries agree with the recorded odProof Mathlib environment. The Lake configuration uses root namespaces and a package-wide `autoImplicit = false` for the RC1 intake. [Standalone lock](../lake-manifest.json) · [Mathlib lock](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) · [Lake 4.35.0 reference](https://lean-lang.org/doc/reference/4.35.0/Build-Tools-and-Distribution/Lake/) · [Environment preparation record](https://github.com/CheyLoveday/odproof/blob/1ac80121b26506520cf8ad4531fff13319819a7b/dev/mathlib-intake-20261117/README.md#trusted-preparation)

The Modal archive selector pins `environment.tar.zst` at SHA-256 `aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4`. The focused jobs loaded this archive from the selected workspace Volume. [Input selection](../verification/selection.json)

## Offline checks on 14 December 2026

| Check | Result |
| --- | --- |
| Source integrity | The 883 OpenAI modules and upstream licence match the original inventory and the reviewed 4.35.0 patch manifest. The candidate has 898 owned Lean modules. |
| Import paths | The original import graph resolves to the selected source trees. The port records two additional direct Mathlib imports in their owning modules. |
| Theorem statements | The source types agree with the focused witnesses and reference transcription. The catalogue type matches its retained source text. |
| Adverse input tests | The tests cover altered pins, omitted modules, modified witnesses, changed port bytes and conditional substitution. |
| RC1 previews | Dependency, deduction and strict selections packaged offline. The strict selection has 898 candidate and 897 reference modules. Each focused selection adds one scratch to the candidate inventory. |
| Lean build, elaborated statement matches and axiom readback | Pending for both source roles. |
| Six checker outcomes, protected comparison and cleanup | Pending hosted verification. |

The focused scratch uses independently written declarations to supply exact types. Its witness axioms live in the scratch, which odProof packages only for the corresponding focused selection. The strict project and separate reference both supply theorem bodies. The reference transcribes the counting definitions and final interfaces and gives separate proofs of the final deductions. OpenAI, the rational specialisation and the internal number-theory and counting lemmas are shared source, compiled in distinct project roles. The comparison tests interfaces and protected bodies against the reference. Human mathematical review of the complete argument is pending. [Reference sources](../verification/reference) · [Strict targets and protected definitions](../verification/selection.json)

## Focused deduction core

odProof 0.1.0rc1 built `E943.Asymptotics` on Lean 4.35.0 in focused revision `fe1187c093c3153fbef49f419c291948`. The output reported `PASS`, verified remote evidence and confirmed cleanup. The focused result SHA-256 is `a7e5f884e725af417c4ea50502880775c819b67bd9816291d43753516c7596c1`. The build uses the explicit `E943.RationalSharp` input and covers the general weighted deduction with its endpoint allowance. Final unconditional targets and their audits have their own selections.

## Local build

`lake --offline --no-cache build +E943:olean` built the full proof on Lean 4.35.0, including the OpenAI dependency, the rational specialisation and all three unconditional theorems. The rational specialisation proves equality of the radical sums pointwise.

The separate reference rebuilt all of its own modules against the same pinned dependencies. Both roles report only `propext`, `Classical.choice` and `Quot.sound` for all three final theorems. The candidate reports the same set for `sharp_higher_abc` and `E943.fromOpenAI`. The three final theorem types also matched the explicit local Lean witnesses.

## Hosted focused deduction

The complete focused run `f7a100198608063715871bcb6ef7d9f3` verified the unconditional Lean proof at commit `aa956013c7c8d0284a98a9ed975f580e31aa9bd5`. Both focused checks passed. They cover the build, exact types, three transitive axiom sets and all eight boundary examples. An offline `odproof inspect` authenticated the receipt against its expected request. The focused result SHA-256 is `909920bf0fff6fbe43b0d60381a5da51901e419a3941914921267e50b6bf2389`. The source archive SHA-256 is `d25a3059d72374e7ff89daea9832cb4bbeaa24738f0ffa7e5208c846d6e3a724`. Cleanup was confirmed.

## Strict source attempt

The strict source run `b75c9b1aecba518712a7bda0cb5f8033` authenticated a successful candidate build and then stopped in `candidate-export`. Lean 4.35.0 reported `Constant [anonymous] not found in environment`. No checker outcomes or independent source comparison were produced. The authenticated result SHA-256 is `1b953e0a8f369f2d9ca5de8cda6946536df385c0ccab113aba6e885a78fd3f91`. Strict VM cleanup was confirmed.

A local readback reproduced the root-name error. Four compiler-generated private initialisers for the `register_option` declarations in `OAI.NumberTheory.Transcendence.Arith.Scl.Rules` become `Name.anonymous` when the producer converts inventory names to strings and reparses them. The 4.35.0 exporter then looks up that name as a constant. The exporter works on the three final theorem closures. A source comparison requires a producer that preserves the original Lean names. [odProof RC1 inventory producer](https://github.com/CheyLoveday/odproof-public/blob/v0.1.0rc1/src/formal_code/lean/Inventory.lean) · [Lean 4.35.0 exporter](https://github.com/leanprover/lean4/blob/v4.35.0/src/LeanExport/Basic.lean)

## Focused dependency attempt

Same-VM revision `b681a6a918f9a88bbd237ddb056765c3` built `E943.SharpDependency` on Lean 4.35.0. Its readback accepted the type and standard axiom set of `E943.fromOpenAI`. The readback rejected the independent `sharp_higher_abc` witness on raw expression equality. Local inspection showed alpha-equivalent types. The first structural difference was a generated class-instance binder name carrying a different module scope. The local kernel type witness and direct axiom readback passed for both declarations. [odProof RC1 focused readback](https://github.com/CheyLoveday/odproof-public/blob/v0.1.0rc1/src/formal_code/lean/FocusedAxioms.lean)

## Six-checker replay of the frozen proof export

The proof export came from commit `aa956013c7c8d0284a98a9ed975f580e31aa9bd5` built on Lean 4.35.0. Its declaration inventory includes `Erdos943.erdos_943`, `Erdos943.ordered_powerful_pairs`, `Erdos943.weighted`. The uploaded export was 1,102,725,328 bytes and matched SHA-256 `7e0f35583f379d2bd0356c9d53ecc8e434d88e43f10746c1d538368cfb0e2e23`.

The authenticated replay `1bc6d4126aedc24199e0f38963a30d4f` completed with `EXPORT_VERIFIED`. Each checker passed (`leanchecker`, `leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche`, `con-ron`). The strict audit accepted the full exported axiom set. The result SHA-256 is `2e742b27df2ad530aee8c4ba8a9d9300987f6eda145ab2a7fd2d8f92d720213b` and the receipt SHA-256 is `2c0938913883999fa38a83d9e876c10ffddf855655f6dc2b8e1e2b5b495366bf`. VM cleanup was confirmed. The independent source comparison remains incomplete from the separate source run.

To make a theorem export after building the pinned project, run

```sh
lake env leanexport E943 -- Erdos943.erdos_943 Erdos943.ordered_powerful_pairs Erdos943.weighted > e943.ndjson
```

## Reproduce the previews

Use Python 3.12 with the released odProof 0.1.0rc1 wheel and its Modal 1.6.4 extra. The published wheel SHA-256 is `5b916a86a4f7390b9149ebb1f1ccd0d6f84f824858e8eb41f9ea547e0c642580`. [Public release](https://github.com/CheyLoveday/odproof-public/releases/tag/v0.1.0rc1) · [Modal SDK 1.6.4](https://pypi.org/project/modal/1.6.4/)

```sh
python3.12 -m venv "$ODPROOF_VENV"
. "$ODPROOF_VENV/bin/activate"
python -m pip install 'odproof[modal] @ https://github.com/CheyLoveday/odproof-public/releases/download/v0.1.0rc1/odproof-0.1.0rc1-py3-none-any.whl#sha256=5b916a86a4f7390b9149ebb1f1ccd0d6f84f824858e8eb41f9ea547e0c642580'
python -IB scripts/check_sources.py
python -B -m unittest discover -s tests -v
python -IB scripts/prepare_odproof.py "$NEW_ODPROOF_PACKET"
```

Set `ODPROOF_VENV` to an environment path and `NEW_ODPROOF_PACKET` to a new directory outside the checkout. The preparation script packages the committed `HEAD`, records its commit and tree, stages the reference as the candidate's sibling, and saves three named CLI commands, preview responses and diagnostic files. `inputs.json` binds the preview selection hashes and reference file-inventory hash. The default Modal names are inert placeholders. For later previews use the approved app, immutable image ID and existing Volume with `--modal-app`, `--modal-image` and `--modal-volume`. Reuse the same policy and ledger across packet revisions with `--campaign /path/to/campaign.json`. [Preparation script](../scripts/prepare_odproof.py) · [Public workflow](https://github.com/CheyLoveday/odproof-public/tree/v0.1.0rc1#install-and-preview)

## Hosted verification after authorisation

Confirm access to the selected Modal profile, Lean 4.35.0 Linux image and existing Volume v2. Check the prepared archive’s identity and the reviewed preview for that actual selection. Use the same CLI arguments from the emitted command with `--reviewed-preview STAGE.preview.json --progress-json` in place of `--check-only`. Save progress and keep `RESULT.expected.json` separately. Native candidate execution uses the prepared dependency cache and network isolation. RC1 records the time limit in seconds, memory in MiB and CPU in physical cores. [odProof operator instructions](https://github.com/CheyLoveday/odproof/blob/1ac80121b26506520cf8ad4531fff13319819a7b/docs/MODAL_EXECUTION.md) · [Sandbox API](https://modal.com/docs/sdk/py/latest/Sandbox) · [Volumes](https://modal.com/docs/guide/volumes)

| Stage | Acceptance | Lease | Modelled reservation |
| --- | --- | ---: | ---: |
| Dependency | Build `E943.SharpDependency`. Match the type and audit transitive axioms of `OAI.NumberTheory.Vojta.Unbounded.sharp_higher_abc` and `E943.fromOpenAI`. | 4 h | $10.651488 |
| Deduction | Build `E943`. Match all three final types, audit their transitive axioms and check all boundary examples. | 4 h | $10.651488 |
| Strict | Build and export the candidate and frozen reference. Require complete coverage, exact interfaces and protected bodies, all six checkers and the full exported-axiom audit. | 8 h | $19.802976 |

Use one `$50` campaign policy across all attempts. The prices use eight physical cores, 48 GiB and $1.50 per launch for other costs. The initial envelope totals $41.105952, leaving $8.894048. Each profile allows 24 GiB of retained native evidence. Before spending, reconcile actual rates, expected storage and transfer, along with committed and settled charges. Quotes describe reservations. Measure the first stages before consuming the strict reservation. [Campaign policy](../verification/campaign.json) · [Focused allocation](../verification/allocation-focused.json) · [Strict allocation](../verification/allocation-strict.json) · [Modal Sandbox pricing](https://modal.com/pricing#modal-sandbox-pricing)

Use the dependency result to decide if the full deduction is ready. For a small port, retain the original upstream file identities and record applied patches with pre- and post-change hashes. Before a substantial port or theorem change, report the first failing file, declaration and diagnostic with the exact pins and estimated scope. For eligible focused failures, RC1's `--keep-for-repair` holds the worker for the remainder of its original lease. Read the selected stage logs, then use `odproof recover RESULT --repair REVIEWED_CHECKOUT` for a source-only revision with the same inventory, locks, witnesses and selection. Leave time for rebuilding. Recover an interrupted submission by its original result identity and use `odproof recover RESULT --stop` to release a held worker when the repair window closes. [Focused repair contract](https://github.com/CheyLoveday/odproof/blob/1ac80121b26506520cf8ad4531fff13319819a7b/docs/MODAL_EXECUTION.md#run-focused-checks-and-repair-on-the-same-vm)

The strict run uses bundled Leanchecker, Leanchecker-paranoid, Lean4Lean, Nanoda, Con-Leche and Con-Ron. Preserve any bundled Nanoda diagnostic and record any permitted replacement as a new reviewed checker selection. Require six completed checker passes on the same candidate export and a strict audit under `propext`, `Classical.choice` and `Quot.sound`. Reacquire and inspect the receipt via `odproof inspect RESULT --request RESULT.expected.json`. Record the exact source, environment, export and evidence hashes, axiom sets, comparison outcome, cleanup and settlement. [Lean proof validation reference](https://lean-lang.org/doc/reference/4.35.0/ValidatingProofs/)

## Boundary examples

| $n$ | Positive ordered pairs | Catalogue ordered pairs |
| ---: | ---: | ---: |
| 0 | 0 | 1 |
| 1 | 0 | 2 |
| 2 | 1 | 1 |
| 5 | 2 | 2 |
| 8 | 1 | 3 |
| 9 | 2 | 4 |

The focused deduction checks these six inputs and the direct convolution count at 0 and 9 by kernel reduction. The general relationship is `E943.sumRep_eq_card`. [Boundary scratch](../check/Boundaries.lean) · [Catalogue bridge](../E943/Catalogue.lean)
