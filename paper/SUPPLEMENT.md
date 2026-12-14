---
title: "Verification and reproducibility supplement"
subtitle: "Subpower bounds for weighted sums of two powerful integers via sharp higher abc"
author: "Chey Loveday"
date: "14 December 2026 · working draft"
abstract: |
  This supplement records the exact mathematical scope, source identities, finite arithmetic replay and formal verification gates for the E943 deduction. Finite tests, ordinary mathematical review and Lean proof acceptance are distinct.
---

# Scope and source identity

The selected proof candidate is [364bec4976ec6477cff6da15b2201efe3b6983e1](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1). It uses Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679, and the OpenAI sharp higher abc dependency at 0a7d702ba75db81ba09de7600adeefcd637588c1. The source and dependency manifest, protected definitions and reference overlay are retained in the repository. The mathematical body of the companion manuscript comes from the same canonical ordinary proof used by the Lean crosswalk.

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

The script rejects the unreduced adverse example \(D=4,a_1=a_2=2\). It also reproduces the worked visual example \((-625,400,81,144)\). These checks were run in Python for the publication preparation, and the exact script and expected JSON are supplied. They do not prove an asymptotic bound, check the external higher-abc theorem, or constitute Lean verification.

# Formal correspondence

Three intended final declarations are protected: Erdos943.weighted, Erdos943.ordered_powerful_pairs and Erdos943.erdos_943. The reference separately transcribes statement and protected definition interfaces, while reusing documented supporting mathematics. The catalogue bridge proves the ordered natural-number formulation including zero endpoints. The specification and the canonical proof give the full correspondence and the exact reference selection.

# Verification and limitations

At the source baseline, the repository records three odProof RC1 offline previews and five adverse input tests. These are preparation controls. The focused dependency build is the first authorised native stage. Dependency compatibility, the complete deduction, statement comparison, transitive axiom policy, and six checker outcomes are not yet established by this packet. Preserve individual checker failures or resource limits separately.

The existing runbook and protected selection are authoritative. The imported theorem's independent verification report does not cover this deduction or the 4.35.0 port. Specialist human review and the final odManuscript inspection remain pending. No claim is made about E942, E365, the complete topology of any solution set, or priority over concurrent work.

# Reproduction

The repository's certificate README gives the local replay command and output comparison. Its manuscript build guide supplies the publication assembly and typesetting commands. The verification runbook supplies the separate native Lean route with its explicit resource boundary. Use the actual immutable release and its retained receipts for a final scientific citation; the present documents are working drafts.
