# Erdős 943 and sums of powerful numbers

For every $\varepsilon>0$, the number of ordered pairs of positive powerful integers summing to $n$ is at most $n^\varepsilon$ for all sufficiently large $n$. The deduction also gives a bound uniform in two positive integer weights. It uses OpenAI’s sharp higher abc theorem.

**Verification status · Lean 4.35.0 and odProof focused verification passed for all three unconditional theorems. All six odProof checkers and the strict axiom audit passed on their pinned proof export. The independent source comparison remains incomplete.**

## Start here

- Read the argument and its mathematical dependencies. [Proof](docs/proof.md)
- Find the weighted theorem and positive ordered-pair bound alongside the exact ported Formal Conjectures conclusion. [Lean theorems](E943/Theorems.lean) · [Catalogue bridge](E943/Catalogue.lean)
- Reproduce the offline previews and see what each verified stage will cover. [Verification record and runbook](docs/verification.md)
- Trace the vendored OpenAI theorem, catalogue definitions and concurrent work. [Sources and attribution](docs/sources.md)

The project pins Lean and Mathlib 4.35.0. The default target `E943` imports the catalogue bridge and both representation bounds. The dependency can be built on its own through `E943.SharpDependency`.
