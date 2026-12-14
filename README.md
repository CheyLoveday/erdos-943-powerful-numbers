# Erdős 943 and sums of powerful numbers

For every $\varepsilon>0$, the number of ordered pairs of positive powerful integers summing to $n$ is at most $n^\varepsilon$ for all sufficiently large $n$. The deduction also gives a bound uniform in two positive integer weights. It uses OpenAI’s sharp higher abc theorem.

**Verification status · Lean 4.36.0 source prepared. Elaboration and axiom checks are pending.**

## Start here

- [Read the proof](docs/proof.md) for the argument and its mathematical dependencies.
- [Open the Lean theorems](E943/Theorems.lean) for the positive-pair bound and the weighted result. The [catalogue bridge](E943/Catalogue.lean) derives the exact ported Formal Conjectures statement.
- [Review the build and verification record](docs/verification.md) for pinned inputs, expected checks and their status.
- [Read the source and attribution notes](docs/sources.md) for the vendored OpenAI modules, the catalogue definitions and concurrent work.

The project has one Lean toolchain and one Lake manifest. Its default target `E943` imports the catalogue bridge and the two representation bounds. The dependency can also be checked on its own through `E943.SharpDependency`.
