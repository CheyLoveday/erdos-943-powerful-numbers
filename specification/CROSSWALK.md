# Mathematical specification and proof correspondence

**Verified source baseline** [aa956013c7c8d0284a98a9ed975f580e31aa9bd5](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/aa956013c7c8d0284a98a9ed975f580e31aa9bd5). This reader is additive; it does not change the proof selection or independently transcribed reference.

## Exact targets

| Target | Definition / quantifier | Lean declaration |
| --- | --- | --- |
| Weighted count | Ordered positive powerful pairs; positive natural weights. For each real $\varepsilon>0$, one eventual threshold precedes all weights. | [Erdos943.weighted](../E943/Theorems.lean) |
| Positive ordered count | Same count with weights 1 and 1; excludes zero; counts diagonal once. | [Erdos943.ordered_powerful_pairs](../E943/Theorems.lean) |
| Catalogue count | Ordered natural-coordinate convolution, allowing zero as powerful; explicit little-o exponent. | [Erdos943.erdos_943](../E943/Catalogue.lean) |

The catalogue target is retained verbatim in [catalogue-target.txt](../docs/catalogue-target.txt) from [the upstream source](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjectures/ErdosProblems/943.lean).

The count definitions and the rational higher-abc interface are among the ten protected definitions in [selection.json](../verification/selection.json). The [reference overlay](../verification/reference) supplies distinct statement/definition transcriptions and separate final deductions. It shares the documented supporting lemmas and imported theorem source; it is not an independently discovered second proof.

## Proof map

| Obligation | Ordinary source | Prepared Lean supplier |
| --- | --- | --- |
| Original pairs to primitive fractions; no loss in a gcd fibre | Proof §1, fixed common divisor | [Counting](../E943/Counting.lean), reduce_pair |
| Residual coefficients and radical saving | Proof §1, outside squares | [Arithmetic](../E943/Arithmetic.lean), peel, Good.saving |
| Rational specialisation of exact imported theorem | Proof §2.1 | [SharpInput](../E943/SharpInput.lean), [SharpDependency](../E943/SharpDependency.lean), fromOpenAI |
| Nonzero grid point outside the exceptional equation | Proof §2.3 | [Grid](../E943/Grid.lean), escape |
| Zero sum, primitive height, prime-support budget | Proof §§2.2, 2.4 | [Telescope](../E943/Telescope.lean), [Places](../E943/Places.lean) |
| Uniform bounded large pool | Proof §2.4 | [Pool](../E943/Pool.lean), large_pool |
| Fixed-coefficient slope injection and divisor-bit code | Proof §3 | [Quadratic](../E943/Quadratic.lean), quadratic_count, root_count |
| Gcd-fibre aggregation and elementary divisor estimates | Proof §4.1 | [Counting](../E943/Counting.lean), [Divisors](../E943/Divisors.lean) |
| Uniform eventual quantifier and exponent choice | Proof §4.1 | [Asymptotics](../E943/Asymptotics.lean), weighted_with_endpoints |
| Zero endpoints and explicit little-o witness | Proof §4.2 | [Catalogue](../E943/Catalogue.lean), sumRep_eq_card, catalogue_of_ordered_bound |

[Canonical ordinary proof](../docs/proof.md#lean-crosswalk) · [Verification runbook](../docs/verification.md)

## Adverse controls and non-claims

- Reversing the eventual-weight quantifiers could weaken the uniform weighted statement. Check the actual elaborated type, not a theorem title.
- Replacing powerful with squarefree or silently excluding the natural-number endpoint changes the target. Preserve protected definition bodies and boundary cases.
- A conditional proof accepting RationalSharp is not an unconditional solution. Check fromOpenAI and the transitive axioms of every final theorem.
- A reference comparison with shared support is not independent mathematical proof discovery.
- Six successful checker executions would concern the exact selected export and declarations. Offline previews are not checker successes.

The [verification record](../docs/verification.md) is the authority for observed native outcomes.

For expanded, independently checkable ordinary proof leaves see [Lamport-Plus L1–L8](../paper/LAMPORT_PLUS.md); for the source module reading order and verification boundaries see [Lean reading guide](../verification/READING.md).
