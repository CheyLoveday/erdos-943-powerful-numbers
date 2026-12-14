# Verification, scope and acknowledgements

The rational specialisation `E943.fromOpenAI` invokes OpenAI’s theorem. Lean 4.35.0 compiled the weighted theorem, its unweighted specialisation and the exact ported catalogue theorem at [aa956013](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/aa956013c7c8d0284a98a9ed975f580e31aa9bd5). The hosted focused run confirmed the three theorem types and found only `propext`, `Classical.choice` and `Quot.sound`. Six checkers and the strict axiom audit passed on their pinned export. The separate comparison of the candidate and reference sources remains incomplete because the RC1 exporter mishandled four generated initialiser names.

The verification supplement records the ordered natural-number endpoint convention, the finite controls, the exact source identities and the replay evidence. This is a research preprint. Chey Loveday is responsible for the mathematical claims. AI assistance contributed to mathematical development, proof engineering and manuscript preparation.

We credit the OpenAI theorem development, Lean and Mathlib contributors and checker implementers, the Formal Conjectures authors for the catalogue definitions, and the published external verification report. The theorem input and its application are distinct contributions.

# References

1. Erdős Problems. [Problem 943](https://www.erdosproblems.com/943).
2. OpenAI, [SharpHigherABC solution module](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean), commit 0a7d702ba75db81ba09de7600adeefcd637588c1; see also the [challenge statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/SharpHigherABC.lean).
3. Andrew Sutherland, [independent verification report: SharpHigherABC](https://math.mit.edu/~drew/abc/#SharpHigherABC). The report concerns the imported theorem, not this new deduction.
4. JustARandomGuy, [Vojta and Erdős Problem 943](https://hexagonmath.org/2612.01710v1), 13 December 2026, v1.
5. Slide4Carla, [separate reported formal submission](https://conjectures.io/results/628acbc0-1ba1-4044-abba-85c2ed2918dc). Its proof is not used here.
6. Google DeepMind / Formal Conjectures contributors, [Erdős 943 catalogue statement](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjectures/ErdosProblems/943.lean), pinned revision b7b272159faa4b783c84eabf44e115fc099cd33c.
7. Przemek Chojecki, [Erdős Problem 943 on sums of two squarefull numbers](https://www.ulam.ai/research/erdos943.pdf), 18 March 2026, Theorem 1.2.
8. [Sums of two powerful numbers: a seven-eighteenths bound](https://delphi.science/r/palomar/PALOMAR-2026-12-11-000064), Palomar entry PALOMAR-2026-12-11-000064.
9. Roy van Rijn, [Erdős Problem 943 and the Asymptotics of Square-Full Triples](https://hexagonmath.org/pdf/2612.02061v1), 14 December 2026, Theorem 1.1.
