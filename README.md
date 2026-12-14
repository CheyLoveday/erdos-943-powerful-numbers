# Erdős 943 · Sums of powerful numbers

**Chey Loveday · research preprint preparation**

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

**Status:** Ordinary deduction written; manuscript and formalisation are candidates under review. Lean 4.35.0 source prepared. Three odProof RC1 offline previews and five adverse input tests are reported passed at the [frozen proof baseline](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1). Native compilation, transitive axiom audit, protected comparison and checker replay remain pending at that baseline. This publication branch does not change it.

![Visual abstract: reduce powerful-number pairs to a primitive denominator fibre, amplify a large pool into one sharp higher-abc witness, and count the complementary small-coefficient sector by modular slopes.](assets/visual-abstract.svg)

[Accessible mathematical explanation](paper/VISUAL_ABSTRACT.md) · [SVG source](assets/visual-abstract.svg)

## Start here

| Reader | Route |
| --- | --- |
| Mathematics | [Draft manuscript](paper/MANUSCRIPT.md) · [complete Lamport-Plus proof](paper/LAMPORT_PLUS.md) · [canonical proof](docs/proof.md) |
| Understand the mechanism | [Human-readable explanation](paper/EXPLAINED.md) · [worked visual abstract](paper/VISUAL_ABSTRACT.md) · [reconstruction exercises](paper/READER_CHECK.md) |
| Lean formalisation | [Lean reading guide](verification/READING.md) · [weighted and unweighted theorems](E943/Theorems.lean) · [catalogue bridge](E943/Catalogue.lean) · [exact crosswalk](specification/CROSSWALK.md) |
| Reproducibility | [Supplement](paper/SUPPLEMENT.md) · [finite replay](certificates/README.md) · [manuscript build](paper/BUILD.md) · [observed draft render](paper/RENDER_RECORD.md) |
| Formal assurance | [Verification runbook](docs/verification.md) · [protected selection](verification/selection.json) |
| Attribution and provenance | [Sources](docs/sources.md) · [draft citation](CITATION.cff) · [release and rights contract](publication/RELEASE.md) · [preparation review](paper/REVIEW.md) · [Palomar adapter preparation](publication/palomar/README.md) |
| Maintainer | [Dependency-ordered waves](docs/publication/WAVES.md) · [full task register](docs/publication/TASKS.md) · [readiness checklist](publication/READINESS.md) |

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

## Assurance boundary

| Evidence | Status at the source baseline |
| --- | --- |
| Ordinary written argument from pinned sharp higher abc | Prepared; not a claim of independent specialist acceptance |
| Source integrity and selection controls | Repository-reported offline checks |
| Independent reference interfaces and protected definitions | Prepared; shared supporting lemmas explicitly recorded |
| Lean dependency and rational specialisation | Native verification pending |
| All three final theorem types and transitive axioms | Native verification pending |
| Six checker outcomes and protected comparison | Pending |
| Public paper edition, DOI, Palomar entry, upstream catalogue update | Not yet released or submitted |

The earlier numerical exponent improvements, further E942/E365 applications and any research extensions are outside this release's claim. Concurrent E943 work is credited in [Sources](docs/sources.md). No priority claim is made.

This repository keeps one Lean 4.35.0 development, one Lake manifest and a staged reference. The 4.36.0 draft is historical. The publication branch leaves the verification inputs intact.

## Citation and release

Use the [draft citation](CITATION.cff) for the current preparation only. A citable publication edition will bind the manuscript, exact Lean source and receipts to an immutable tag and an actual version DOI. No DOI or successful checker result is asserted before readback.
