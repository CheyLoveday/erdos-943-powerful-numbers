# Lean proof reading and verification boundary

Start with the three theorem declarations in [Theorems.lean](../E943/Theorems.lean) and [Catalogue.lean](../E943/Catalogue.lean). The source baseline is [364bec4](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1), Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679. The publication branch leaves its Lean and verification inputs unchanged.

| Reading order | File | Mathematical job |
| --- | --- | --- |
| 1 | [Statement](../E943/Statement.lean) | The exact positive weighted and ordered unweighted finite populations. |
| 2 | [SharpInput](../E943/SharpInput.lean), [SharpDependency](../E943/SharpDependency.lean) | State the rational sharp higher-abc input and discharge it using the vendored theorem. |
| 3 | [Arithmetic](../E943/Arithmetic.lean) | Recover square divisibility away from primes of the fixed integer S; exact residual factorisation and logarithmic saving. |
| 4 | [Quadratic](../E943/Quadratic.lean) | Unit modular slopes; injection into a divisor and a bit. |
| 5 | [Grid](../E943/Grid.lean) | Polynomial chart, rational inverse up to scaling, nonzero pullback, finite grid escape. |
| 6 | [Places](../E943/Places.lean), [Telescope](../E943/Telescope.lean) | Rational-prime support and primitive height; zero-sum chain and scaled chart. |
| 7 | [Pool](../E943/Pool.lean) | Bound large primitive numerator pools using the imported rational input. |
| 8 | [Counting](../E943/Counting.lean), [Divisors](../E943/Divisors.lean) | Cover both sectors, inject and aggregate over gcds, establish the elementary divisor bound. |
| 9 | [Asymptotics](../E943/Asymptotics.lean) | Absorb constants and powers; construct little-o exponent. |
| 10 | [Theorems](../E943/Theorems.lean), [Catalogue](../E943/Catalogue.lean) | Discharge the dependency in the public statements; recover the catalogue convolution and zero endpoints. |

The numbered [Lamport-Plus companion](../paper/LAMPORT_PLUS.md) gives complete ordinary justifications for these mathematical steps. The [exact correspondence table](../specification/CROSSWALK.md) records the relevant declaration names.

## The statements being checked

- Erdos943.weighted: for every real positive loss, eventually in natural n, for all positive natural weights, the cardinality of E943.pairs n u v is bounded by the stated power. The eventual threshold comes before the weights.
- Erdos943.ordered_powerful_pairs: specialise weights to 1 and retain ordered positive pairs.
- Erdos943.erdos_943: exact ported catalogue statement with a real little-o exponent and natural convolution. The target text is [retained here](../docs/catalogue-target.txt).

The [strict selection](selection.json) protects all three theorem interfaces and ten definition bodies, including Nat.Full, Nat.Powerful, the positive and catalogue counts, convolution, rational radical and RationalSharp. The [reference overlay](reference) supplies separately transcribed definitions and final deductions while sharing the supporting mathematical source and imported theorem. It is not a second independently discovered proof.

The conditional supplier E943.weighted_with_endpoints takes RationalSharp. For the final unconditional claim, E943.fromOpenAI must supply it with an acceptable actual axiom list. A proof of the conditional supplier alone is insufficient.

## Native verification sequence and evidence

Use the [existing runbook](../docs/verification.md), not a new build tree. Focused dependency, focused deduction, strict protected comparison are separate stages. The three historical offline previews are not native checks. No extra Lean file has been introduced into the selected candidate/reference inventories by the publication companion.

| Gate | Exact desired evidence | Current source-baseline state |
| --- | --- | --- |
| Frozen toolchain and input | Actual source, lock and environment digests | Prepared; actual hosted environment pending |
| Imported theorem | Elaboration and transitive axiom audit for sharp_higher_abc and fromOpenAI | NOT_RUN in observed source record |
| Final deduction | Complete native build, elaborated types and axioms of three final statements, boundary scratch | NOT_RUN |
| Strict comparison | Reference type/definition matches, exact selected export and checker/axiom results | NOT_RUN |
| Public scientific edition | Final PDFs, source/edition hashes, attribution, rights and human release decision | Pending |

Allowed transitive axioms are a subset of propext, Classical.choice and Quot.sound; any sorryAx or additional unapproved axiom fails the gate. Preserve every separate checker outcome. A green build can still contain admissions, and a matching theorem name does not prove semantic correspondence.

If the dependency build blocks on substantive porting, keep the 4.35.0 pin and the exact first failure. Do not silently replace the theorem input, broaden the campaign or change the mathematical target. If a repair changes any selected byte, preserve old receipts and rebind the affected preview. The [publication tasks](../docs/publication/TASKS.md) specify the downstream gates.

## Scope of this document

This is a source-based reading and planned-assurance guide. The native verification record remains [docs/verification.md](../docs/verification.md). No new kernel, axioms, Comparator, hosted odProof or Palomar results are asserted here.
