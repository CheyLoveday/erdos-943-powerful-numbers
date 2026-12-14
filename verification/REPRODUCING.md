# Reproduce the proof and read the receipts

## Exact source

The hosted focused check and frozen-export replay bind to the Lean source at [aa956013](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/aa956013c7c8d0284a98a9ed975f580e31aa9bd5). The [source binding](source-binding.json) compares that source with the [first release](https://github.com/CheyLoveday/erdos-943-powerful-numbers/releases/tag/v1.0.0-preprint). Lean 4.35.0 and the nine Lake dependencies are pinned in the project.

From the checkout root, with the pinned dependencies available:

~~~sh
python3 -IB scripts/check_sources.py
lake build +E943:olean
lake env lean check/FinalAxioms.lean
~~~

[Finite arithmetic replay](../certificates/README.md) specifies the bounded cases. [The hosted runbook](../docs/verification.md) specifies focused witness checking and strict source comparison.

## Public evidence

- [Frozen-export replay receipt](receipt.json) records the six checker outcomes. [Checker results and stream hashes](checkers/results.json) bind individual logs to the receipt. Empty streams are valid for the bundled Nanoda run.
- [Focused deduction receipt](receipts/focused-deduction.json) records the verified theorem types, axiom sets and boundary scratch result. [Raw axiom stdout](axioms.ndjson) and its [indexed view](axioms.json) preserve the hosted readback.
- [Elaborated statements](statements.json) come from Lean's local pretty-printer after importing the compiled final module. [The crosswalk](../specification/CROSSWALK.md) explains the quantifiers, weights and zero endpoints.
- [Strict source receipt](receipts/strict-source-incomplete.json) records the RC1 exporter failure. The isolated hosted source comparison remains incomplete. A targeted local diagnostic using the repaired comparison code matched all three elaborated theorem types and the types and bodies of all ten protected definitions. The comparison retained binder annotations and underlying names while ignoring compiler-generated scopes on binder names.
- [Export manifest](export-manifest.json) binds the original 1.10 GB NDJSON and its compressed release asset. Verify both SHA-256 values after downloading the asset and decompressing it with zstd. Use the expanded release’s asset list to confirm availability. [GitHub releases](https://github.com/CheyLoveday/erdos-943-powerful-numbers/releases)

To regenerate the theorem export from the selected build:

~~~sh
lake env leanexport E943 -- Erdos943.erdos_943 Erdos943.ordered_powerful_pairs Erdos943.weighted > e943.ndjson
~~~

The manifest identifies the checked export bytes. Record the output SHA-256 from a new run. To replay a frozen export, use odProof 0.1.0rc1 on a prepared Linux worker with the required checker binaries, a delegated cgroup and a reviewed allocation. Use the verify command with the export SHA-256 and the worker's allocation. The export-only invocation gives proof replay and an exported-axiom audit. A source comparison uses the separately selected candidate and reference projects.

## Dependency port

The original vendored snapshot is in the first 4.35.0 packet at 364bec4. Its module manifest retains the OpenAI Git blobs and source hashes. The port manifest records thirteen patched modules and two added direct Mathlib imports. The reviewed delta can be generated and applied using Git:

~~~sh
git diff --binary 364bec4 aa956013 -- vendor/openai/OAI > lean435.patch
git worktree add --detach /path/to/new-vendor-check 364bec4
git -C /path/to/new-vendor-check apply --check /absolute/path/to/lean435.patch
git -C /path/to/new-vendor-check apply /absolute/path/to/lean435.patch
~~~

Compare the resulting file digests with [the port manifest](../vendor/openai/lean435-port.json). [OpenAI provenance and licences](../docs/sources.md)
