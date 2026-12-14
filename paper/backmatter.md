# Verification, scope and acknowledgements

The ordinary argument uses the sharp higher abc theorem as a cited mathematical input. The final unconditional Lean declarations are intended to discharge this input through the vendored proof, not through an assumption of higher abc. The selected standalone proof source is commit [364bec4976ec6477cff6da15b2201efe3b6983e1](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1), with Lean and Mathlib 4.35.0. Its offline previews are not a kernel check. The dependency build, final declarations, protected comparison and six checker outcomes remain pending at this source baseline.

The separate verification and reproducibility supplement specifies the selected evidence and its limits. This is a working manuscript edition, not a refereed publication. The author is responsible for the mathematical claims. The work has involved AI assistance in mathematical development, proof engineering and manuscript preparation; the final author-approved disclosure and contributions statement remain to be confirmed before release.

We credit the OpenAI theorem development, Lean and Mathlib contributors and checker implementers, the Formal Conjectures authors for the catalogue definitions, and the published external verification report. The theorem input and its application are distinct contributions.

# References

1. Erdős Problems. [Problem 943](https://www.erdosproblems.com/943).
2. OpenAI, [SharpHigherABC solution module](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean), commit 0a7d702ba75db81ba09de7600adeefcd637588c1; see also the [challenge statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/SharpHigherABC.lean).
3. Andrew Sutherland, [independent verification report: SharpHigherABC](https://math.mit.edu/~drew/abc/#SharpHigherABC). The report concerns the imported theorem, not this new deduction.
4. JustARandomGuy, [Vojta and Erdős Problem 943](https://hexagonmath.org/2612.01710v1), 13 December 2026, v1.
5. Slide4Carla, [separate reported formal submission](https://conjectures.io/results/628acbc0-1ba1-4044-abba-85c2ed2918dc). Its proof is not used here.
6. Google DeepMind / Formal Conjectures contributors, [Erdős 943 catalogue statement](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjectures/ErdosProblems/943.lean), pinned revision b7b272159faa4b783c84eabf44e115fc099cd33c.
