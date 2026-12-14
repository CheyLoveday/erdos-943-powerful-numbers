# Sources and attribution

## Sharp higher abc

OpenAI’s theorem `OAI.NumberTheory.Vojta.Unbounded.sharp_higher_abc` supplies the height inequality in the proof. [OpenAI solution module](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean) · [Challenge statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/SharpHigherABC.lean)

The source snapshot comes from `openai/math` commit `0a7d702ba75db81ba09de7600adeefcd637588c1`, which pins Lean 4.34.1. The repository vendors the 883 Lean modules reached by following the solution module’s source imports. The source inventory records the original Git blobs and hashes. The 4.35.0 compatibility manifest records each edited file and both hashes, together with the additional direct Mathlib imports. The module paths and the OpenAI theorem statement are preserved. [Compatibility manifest](../vendor/openai/lean435-port.json) [Vendored source inventory](../vendor/openai/source-manifest.json) · [OpenAI licence](../vendor/openai/LICENSE) · [Upstream toolchain](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/lean-toolchain)

The vendored library shares this repository’s Lake package and uses the upstream `autoImplicit = false` option at package level for RC1 intake. The upstream project’s Lake configuration and compatibility patches are outside the traced module imports. See the verification record for the status of this repository’s 4.35.0 build. [Verification record](verification.md) Sutherland’s published checks cover the OpenAI theorem in its original project and include verification of exported terms. [Published SharpHigherABC verification](https://math.mit.edu/~drew/abc/#SharpHigherABC)

## Formal Conjectures statement

The source of the catalogue target is `google-deepmind/formal-conjectures` commit `b7b272159faa4b783c84eabf44e115fc099cd33c`. The [retained target signature](catalogue-target.txt) and the [ported declaration](../E943/Catalogue.lean) use its ordered natural-number convolution and existential little-o formulation. The original catalogue project pins Lean 4.33.1. [Original statement](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjectures/ErdosProblems/943.lean) · [Catalogue toolchain](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/lean-toolchain)

| Source at the catalogue pin | SHA-256 | Adaptation |
| --- | --- | --- |
| [943.lean](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjectures/ErdosProblems/943.lean) | `49dbf42163bc135d3fe91e8862ccaf04de8096438821e25a2bcb59c6cc93f239` | Preserve the theorem type and provide a standalone proof body. |
| [Full.lean](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjecturesForMathlib/Data/Nat/Full.lean) | `b91b72a3ebd38b686a0b695acd87799fa40053fc447a161e20a12de7f3b43e3f` | Keep `Full`, `Powerful` and the decidability instance. |
| [Indicator.lean](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjecturesForMathlib/Algebra/Group/Indicator.lean) | `f675aa653ef59073ac26946b612c91fb91463c5175434f24cc342c044face2be` | Keep `indicatorOne` with its arguments explicit. |
| [Convolution.lean](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjecturesForMathlib/Combinatorics/Additive/Convolution.lean) | `c8faa99c2645b3a2abede7fb2bc354ffeb5b878c60a760e6b555cf79ba66fc65` | Keep `sumConv` and express `sumRep` by applying it directly. |

The cited definitions and statement are credited to the Formal Conjectures authors. [Apache-2.0 licence from that checkout](LICENSE-FormalConjectures.txt)

## Concurrent work

JustARandomGuy’s 13 December 2026 preprint gives a Vojta-based approach to the unweighted problem. Slide4Carla posted a separate formal submission of the unweighted statement. This weighted deduction is presented with its own argument and source provenance. [Vojta and Erdős Problem 943](https://hexagonmath.org/2612.01710v1) · [Conjectures.io submission](https://conjectures.io/results/628acbc0-1ba1-4044-abba-85c2ed2918dc)
