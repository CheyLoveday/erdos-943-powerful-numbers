# Erdős 943 · Sums of powerful numbers

**Chey Loveday · research preprint**

For positive powerful integers $P,Q$, put

$$
R_{u,v}(n)=\#\{(P,Q):uP+vQ=n\},\qquad u,v\in\mathbb N_{>0}.
$$

The written argument establishes, using OpenAI's sharp higher abc theorem,

$$
\forall\varepsilon>0\quad \exists N_\varepsilon\quad
\forall n\ge N_\varepsilon\quad\forall u,v\ge1:\quad R_{u,v}(n)\le n^\varepsilon.
$$

The case $u=v=1$, with at most two zero-endpoint contributions, yields the exact eventual little-o formulation of [Erdős Problem 943](https://www.erdosproblems.com/943).

The Lean 4.35.0 proof compiles. The hosted focused check passed for the three unconditional theorem interfaces and their transitive axioms. All six odProof checkers and the strict axiom audit passed on the pinned theorem export. The isolated source comparison remains incomplete after an RC1 exporter failure. A targeted local comparison passed for all three theorem types and ten protected definitions. [Verification evidence](verification/REPRODUCING.md)

![Visual abstract: reduce powerful-number pairs to a primitive denominator fibre, amplify a large pool into one sharp higher-abc witness, and count the complementary small-coefficient sector by modular slopes.](assets/visual-abstract.svg)

[Accessible mathematical explanation](paper/VISUAL_ABSTRACT.md) · [SVG source](assets/visual-abstract.svg)

**Cite the expanded edition.** [Zenodo version DOI 10.5281/zenodo.25213524](https://doi.org/10.5281/zenodo.25213524) · [GitHub prerelease](https://github.com/CheyLoveday/erdos-943-powerful-numbers/releases/tag/v1.1.0-preprint)

## Start here

| Reader | Route |
| --- | --- |
| Mathematics | [Article PDF](paper/E943.pdf) · [ordinary proof source](docs/proof.md) · [Lamport-Plus proof](paper/LAMPORT_PLUS.md) |
| Understand the construction | [Reader guide](paper/EXPLAINED.md) · [worked visual example](paper/VISUAL_ABSTRACT.md) · [seven reconstruction exercises](paper/READER_CHECK.md) |
| Reproduce the result | [Supplement PDF](paper/E943-supplement.pdf) · [evidence and replay](verification/REPRODUCING.md) · [finite arithmetic controls](certificates/README.md) |
| Lean formalisation | [Lean reading guide](verification/READING.md) · [theorems](E943/Theorems.lean) · [catalogue bridge](E943/Catalogue.lean) · [exact crosswalk](specification/CROSSWALK.md) |
| Cite and build | [Citation metadata](CITATION.cff) · [source attribution](docs/sources.md) · [manuscript sources and build](paper/BUILD.md) |

## Proof architecture

~~~mermaid
flowchart TD
    A["Weighted powerful-number representations"] --> B["Partition by g = gcd(uP,vQ); D = n/g"]
    B --> C["Primitive split a + b = D; a = cx², b = dy²"]
    C --> S["Small residual cd ≤ floor(n^δ)"]
    C --> L["Large residual cd > floor(n^δ)"]
    S --> Q["Modular-slope injection; divisor and bit encoding"]
    L --> T["Primitive telescope; fixed-prime budget"]
    T --> G["Cartesian-grid escape from exceptional polynomial"]
    I["Imported sharp higher abc"] --> H["Bounded large pool"]
    G --> H
    Q --> F["Sum over divisors g of n"]
    H --> F
    F --> W["Uniform weighted subpower bound"]
    W --> E["Unweighted catalogue bridge; include endpoints"]
~~~

The telescope does not need growing order: for each fixed exponent loss, choose the order and exceptional-polynomial degree bound before taking the limit in $n$. The weighted statement is a convenient uniform formulation, not logically stronger in asymptotic scale than the unweighted result (the latter implies it by multiplying the equation by $(uv)^2$).

## Editions

The original [preprint release](https://github.com/CheyLoveday/erdos-943-powerful-numbers/releases/tag/v1.0.0-preprint) is preserved at `7042f07`. The expanded reader edition uses its mathematical proof and Lean package. [Edition history](CHANGELOG.md) · [Source binding](verification/source-binding.json) · [Archival and registry status](publication/READINESS.md)
