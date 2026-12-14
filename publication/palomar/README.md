# Palomar registration adapter — preparation only

The selected substantive proof is the standalone E943 project. Its Lean 4.35.0 source and the protected comparison are still pending native verification. Keep one substantive proof development.

The inspected [PalomarTemplate at 2891de4](https://github.com/PalomarRegistry/PalomarTemplate/tree/2891de4c48955af824969a263d31b25e7a9a1406) calls for independent Challenge and Solution modules and the module system throughout the submitted source tree. The substantive E943 project currently includes legacy-style Lean files. A separate thin wrapper using the substantive repository as an exact pinned Git dependency avoids an automatic module-system conversion of the proof. Actual compatibility and current Palomar policy must be checked before using it. Do not create a new public repository or begin a broad port simply because this template exists.

## Prepared sources

- [Challenge.lean.in](Challenge.lean.in): copied statement-only definitions from the separately transcribed frozen reference at 364bec4976ec6477cff6da15b2201efe3b6983e1. It imports Mathlib only, and the three advertised statements are intentionally admitted in the trusted challenge.
- [Solution.lean.in](Solution.lean.in): three aliases of the original Erdos943 theorems; it imports the substantive E943 proof, never Challenge.
- [comparator.template.json](comparator.template.json): matches the three alias types, protects the same ten definitions as the selected odProof comparison, allows only propext, Quot.sound and Classical.choice.
- [lakefile.template.toml](lakefile.template.toml), [lean-toolchain.template](lean-toolchain.template): one 4.35.0 environment and a deliberately unset verified substantive revision.

The .in extensions keep these draft sources out of the selected native E943 module inventory. No native build or comparator check of these templates has run. The solution module's ability to import the substantive legacy-style project, module visibility and comparator definition matches are explicit future checks, not assumed facts.

## Activation gate

After the existing V1–V3 proof receipts pass and the author approves registration, read the current [Palomar policy](https://github.com/PalomarRegistry/PalomarPolicy/blob/main/CONTRIBUTING.md). If a thin wrapper is required, create a minimal separate wrapper checkout from these templates, remove the template suffixes, replace the Git pin with the actual public proof's full SHA, and pin the resulting Lake dependency manifest. Confirm that the Mathlib revision equals the substantive proof's actual pin. Do not place the wrapper's Challenge inside the substantive project's default build.

Audit the three challenge types and ten definitions against the frozen catalogue and selected reference. The alias names are E943Submission.weighted, E943Submission.ordered_powerful_pairs and E943Submission.erdos_943; their substantive suppliers are the corresponding Erdos943 declarations. The metadata must identify both the exact wrapper and substantive source revision, with the current schema's thin-wrapper role. Keep deliberate challenge sorry declarations out of proof-status counts and never import them in the solution.

Use the receiving project's current verified comparator command and sandbox requirements; for a supported 4.35 toolchain the planned command is:

~~~sh
lake build
lake comparator --config=comparator.json --paranoid
~~~

Require actual type and protected-definition matching, axiom policy, and recorded individual checker outcomes. If module-system imports fail, retain the first exact diagnostic and stop for an explicit bounded repair decision. The substantive proof must not be changed merely to satisfy the wrapper.

Finalise the [draft formalisation metadata](../formalization.template.yaml) against the current schema, obtain the author's rights and submission approval, and bind the actual accepted registry result to the corresponding immutable public proof. Only then link the real entry in Formal Conjectures. The ordinary publication can proceed independently of registry acceptance.
