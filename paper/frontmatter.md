---
title: "Subpower bounds for weighted sums of two powerful integers via sharp higher abc"
author: "Chey Loveday"
date: "14 December 2026 · working draft"
abstract: |
  For positive integers \(u,v\), let \(R_{u,v}(n)\) count ordered representations \(uP+vQ=n\) by positive powerful integers. Using the rational specialisation of the sharp higher abc theorem, we derive \(R_{u,v}(n)\le n^\varepsilon\) for every fixed \(\varepsilon>0\) and all sufficiently large \(n\), uniformly in \(u,v\). The proof partitions the representations by their common divisor and separates small residual coefficients from large ones. The first sector is controlled by a modular-slope injection. For the second, a telescoping map converts a large pool of primitive fractions into a single high-height tuple with a shared radical budget. A Cartesian-grid argument escapes the exceptional polynomial. The unweighted case gives the bound requested in Erdős Problem 943. The Lean 4.35.0 formalisation is prepared; end-to-end verification is pending at the selected source baseline.
---

<!-- Generated manuscript reader: frontmatter.md + canonical docs/proof.md + backmatter.md. Edit those sources, not MANUSCRIPT.md directly. -->

# Introduction and contribution

A powerful integer is a positive integer in which each prime divisor occurs with exponent at least two. The additive representation function for this sparse multiplicative set is the subject of [Erdős Problem 943](https://www.erdosproblems.com/943). The target is subpower growth, not a uniform constant bound.

The mathematical input is the sharp higher abc theorem in the pinned OpenAI development (reference [2]). The contribution here is a deduction: a common-denominator construction amplifies the height-to-radical deficit of a large pool, while interpolation ensures that at least one of the constructed tuples is outside the exceptional equation. The elementary complementary count is included explicitly.

The weighted formulation is useful for retaining uniformity through gcd reduction. It is not a claim of a stronger asymptotic scale: if the unweighted bound is known, multiplying \(uP+vQ=n\) by \((uv)^2\) gives two powerful summands at a target at most \(n^5\) whenever the positive representation family is nonempty.

Contemporaneous work includes a Vojta-based approach to the unweighted problem and a separate reported Lean submission (references [4] and [5]). The present paper records its own proof and provenance; no claim of priority or uniqueness is made.

The following proof body is the same mathematical source used by the standalone Lean project's correspondence record. It uses residual coefficients and a primitive modular-slope count, rather than the earlier squarefree-kernel and norm-count draft.
