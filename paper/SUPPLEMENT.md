---
title: "Supplementary material"
subtitle: "Subpower bounds for weighted sums of two powerful integers via sharp higher abc"
author: |-
  Chey Loveday\
  Overdog.ai Ltd, Colchester, England
date: "14 December 2026 · expanded preprint edition"
abstract: |
  This supplement records the exact mathematical scope, source identities, finite arithmetic replay and formal verification gates for the E943 deduction. Finite tests, ordinary mathematical review and Lean proof acceptance are distinct.
---

# Scope and source identity

The verified Lean source is [aa956013c7c8d0284a98a9ed975f580e31aa9bd5](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/aa956013c7c8d0284a98a9ed975f580e31aa9bd5). It uses Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679, and the OpenAI sharp higher abc dependency at 0a7d702ba75db81ba09de7600adeefcd637588c1. The source and dependency manifest, protected definitions and reference overlay are retained in the repository. The mathematical body of the companion manuscript comes from the same canonical ordinary proof used by the Lean crosswalk.

# Exact finite arithmetic controls

The standard-library replay in the certificates directory independently enumerates positive powerful integers through 500 and weighted representations with both weights from 1 to 4, restricted to sums at most 500. It checks the gcd reduction, original outside-prime square divisibility, residual factorisation, modular slope and injectivity within the exact fixed-coefficient fibre.

A separate unit-root check covers all moduli from 2 through 128 and all unit reference residues. Two-split telescope checks cover every pair of reduced numerators, with repetition, for denominators 2 through 40. They check the zero-sum equation, primitivity, exact height, prime-support containment and rational chart inverse.

| Bounded replay population | Observed count |
| --- | ---: |
| Positive powerful integers | 37 |
| Weighted ordered representations | 6,837 |
| Fixed-coefficient fibres | 6,519 |
| Unit-root cases | 5,021 |
| Two-split telescope cases | 8,873 |

The script rejects the unreduced adverse example $D=4,a_1=a_2=2$. It also reproduces the worked visual example $(-625,400,81,144)$. These checks were run in Python for the publication preparation, and the exact script and expected JSON are supplied. They do not prove an asymptotic bound, check the external higher-abc theorem, or constitute Lean verification.

# Formal correspondence

The final declarations are

- the uniform weighted bound, `Erdos943.weighted`
- the positive ordered-pair bound, `Erdos943.ordered_powerful_pairs`
- the catalogue statement, `Erdos943.erdos_943`

The reference separately transcribes their statements and the protected definitions. The two roles share the supporting mathematics. The catalogue bridge proves the ordered natural-number formulation including zero endpoints. The specification and the canonical proof give the full correspondence and the exact reference selection.

# Verification and limitations

The hosted focused result `f7a100198608063715871bcb6ef7d9f3` confirms the exact types and axiom sets of all three final declarations. The kernel also checked six paired boundary counts and two direct convolution counts. The permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

The pinned theorem export (1,102,725,328 bytes, SHA-256 `7e0f35583f379d2bd0356c9d53ecc8e434d88e43f10746c1d538368cfb0e2e23`) passed Leanchecker, Leanchecker-paranoid, Lean4Lean, Nanoda, Con-Leche, Con-Ron and the strict exported-axiom audit. The separate strict source run remains incomplete after an exporter error. The protected comparison covers three selected theorems and ten selected definitions. Specialist human review remains outstanding.

# Reproduction

Reproduce the bounded arithmetic with the certificate script and its expected JSON. The tagged source, authenticated receipts, theorem interfaces, export manifest, commands and checksums are indexed in the [repository](https://github.com/CheyLoveday/erdos-943-powerful-numbers). The first release is [v1.0.0-preprint](https://github.com/CheyLoveday/erdos-943-powerful-numbers/releases/tag/v1.0.0-preprint).
