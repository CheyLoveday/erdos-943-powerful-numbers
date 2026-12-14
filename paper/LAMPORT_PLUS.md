# Lamport-Plus proof companion: Erdős Problem 943

**Scope.** This is a reconstruction of the existing ordinary proof in [docs/proof.md](../docs/proof.md), not a different proof programme. It follows the residual-coefficient and modular-slope route implemented in the Lean 4.35.0 source. The [frozen proof revision](https://github.com/CheyLoveday/erdos-943-powerful-numbers/commit/364bec4976ec6477cff6da15b2201efe3b6983e1) is the source baseline. Native verification of that candidate is pending.

**Governing idea.** Count by primitive denominator. A numerator with a small residual product belongs to a quadratic fibre with few integral points. A numerator with a large residual product has a radical saving. If sufficiently many such numerators occupy one denominator, telescope independent choices into one zero-sum tuple whose height increases faster than the prime-support cost. Polynomial interpolation permits application of sharp higher abc outside its exceptional set. This bounds the large pool by a constant depending on the chosen loss. Sum both sectors over the divisors of the original target.

## The exact theorem and imported premise

**T (weighted bound).** Let $R_{u,v}(n)$ be the number of ordered pairs $(P,Q)$ of positive powerful integers satisfying $uP+vQ=n$. Here powerful means that every prime divisor has exponent at least two; $1$ is allowed. For every real $\varepsilon>0$ there is $N_\varepsilon$ such that for every integer $n\ge N_\varepsilon$ and every pair of positive integer weights $u,v$,

$$R_{u,v}(n)\le n^\varepsilon.$$

One threshold precedes all weights. No coprimality of the original summands is assumed. The unweighted count and the natural-number catalogue theorem are explicit corollaries.

**Imported premise H (rational sharp higher abc).** For every integer $k\ge2$ and real $\eta>0$ there exist a nonzero homogeneous polynomial $F\in\mathbb Q[Y_0,\ldots,Y_{k-1}]$ and $C\in\mathbb R$ such that every rational tuple $T=(T_0,\ldots,T_k)$ of nonzero coordinates with sum zero and $F(T_0,\ldots,T_{k-1})\ne0$ satisfies

$$h(T)\le(1+\eta)r(T)+C.$$

Here $h$ is logarithmic projective height and $r$ counts a rational prime once, with weight $\log p$, when its coordinate valuations differ. This is obtained from the [pinned sharp higher abc theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean) by taking both fields to be $\mathbb Q$, ratio-field degree bound $1$ and base-cost exponent $1$. All field-only terms then enter the constant. The rational height and radical have degree normalisation one. The Lean specialisation is [fromOpenAI](../E943/SharpDependency.lean); the exact rational interface is [RationalSharp](../E943/SharpInput.lean). Neither the external proof nor its 4.35.0 port is reverified by this explanation.

## Top-level dependency map

~~~mermaid
flowchart TD
    A["L1 · Original representation ↔ realised primitive numerator in a gcd fibre"] --> B["L2 · Outside squares and residual product"]
    B --> C["L3 · Small coefficient fibre"]
    B --> D["L4 · Primitive telescope"]
    D --> E["L5 · Polynomial escape"]
    B --> F["L6 · Large pool obstruction"]
    D --> F
    E --> F
    H["Imported premise H"] --> F
    C --> G["L7 · Sum and absorb divisor count"]
    F --> G
    G --> I["T · Weighted eventual bound"]
    I --> J["L8 · Exact catalogue conclusion"]
~~~

Each local lemma below has its own scope; only L6 invokes H. The final closure is conditional on the cited mathematical theorem H, not on a conjectural count of arithmetic configurations. Formal closure requires the actual compiled proof of H and its use.

## L1. Partition by a genuine common divisor

**TAKE** $n,u,v\in\mathbb Z_{>0}$ and an original representation. **CHOOSE**

$$g=\gcd(uP,vQ),\quad D=n/g,\quad a=uP/g,\quad b=vQ/g.$$

⟨1⟩1. We have $g\mid n$ because $g$ divides both summands. Hence $D$ is a positive integer.

⟨1⟩2. Positivity gives $0<a<D$, $b=D-a>0$ and $D\ge2$. Dividing by the exact gcd gives $\gcd(a,b)=1$; the identities $\gcd(a,D)=\gcd(a,b)=\gcd(b,D)$ establish primitivity for both sides.

⟨1⟩3. For fixed $n,u,v$, the map $(P,Q)\mapsto(g,a)$ is injective: $uP=ga$, $vQ=g(D-a)$, and division by positive weights is unique. We count only the realised numerators initially. Enlarging to a set satisfying the necessary arithmetic guards gives an upper bound; it does not assert every such numerator reconstructs powerful original summands.

⟨1⟩4. If the original population is empty the desired bound is trivial. Otherwise $u,v\le n$, since $P,Q\ge1$. Put $S=nuv$. Then $D\mid n\mid S$ and $1\le S\le n^3$.

**QED L1.** There are at most $\tau(n)$ gcd groups, with an injective numerator representation in each. See [Counting.lean](../E943/Counting.lean): reduce_pair, common_dvd, pair_count. The key definitions are in [Statement.lean](../E943/Statement.lean).

## L2. Extract squares outside the fixed support

**ASSUME** the data of L1, and define

$$x_S(h)=\prod_{\substack{p\mid h\\ p\nmid S}}p,\qquad x=x_S(a),\quad y=x_S(b).$$

⟨1⟩1. If $p\mid a$ and $p\nmid S$, then $p\nmid g,u$. The equation $uP=ga$ gives $v_p(P)=v_p(a)>0$. Since $P$ is powerful, $v_p(a)\ge2$. Distinct primes are coprime, so $x^2\mid a$. The same reasoning gives $y^2\mid b$. No assertion is made about valuations at primes dividing $S$.

⟨1⟩2. Choose $c=a/x^2$, $d=b/y^2$ in the positive integers. Thus

$$a=cx^2,\quad b=dy^2,\quad cx^2+dy^2=D,\quad (xy)^2cd=ab.$$

Since $a,b$ are each coprime to $D$, all four factors $c,d,x,y$ are units modulo $D$.

⟨1⟩3. **TAKE** a fixed $\delta>0$ and $M=\lfloor n^\delta\rfloor$. Split the realised set into disjoint small and large sectors:
- $cd\le M$;
- $cd>M$.

For the large sector integrality implies $cd>n^\delta$. Because $ab\le D^2$, we obtain

$$(xy)^2n^\delta< (xy)^2cd=ab\le D^2,\qquad
\log(xy)\le\log D-\frac{\delta}{2}\log n. \tag{L2}$$

**QED L2.** Small coefficients can be counted; large coefficients force a product-of-new-primes saving. See [Arithmetic.lean](../E943/Arithmetic.lean): peel, Good.factor, Good.saving.

## L3. Count the small sector without algebraic number fields

**ASSUME** $D\ge2$ and a finite set of primitive numerators $a$ from L2 with one fixed coefficient pair $(c,d)$.

⟨1⟩1. Define the slope $z(a)=xy^{-1}\pmod D$, taking the representative $0\le z<D$. The inverse exists by L2. Reducing the equation modulo $D$ gives $cz^2+d\equiv0$. If the set is nonempty, choose one reference slope $\zeta$. As $c$ is a unit, every slope satisfies $z^2\equiv\zeta^2\pmod D$ and $\zeta$ is a unit.

⟨1⟩2. **Claim:** the slope map is injective on the fixed coefficient fibre.

  ⟨2⟩1. Equal slopes for two numerators $a,a'$ give $x y'\equiv x' y\pmod D$.

  ⟨2⟩2. From $cx^2=a<D$ and $dy'^2=D-a'<D$, positivity of $c,d$ implies $x^2,y'^2<D$. Hence $0<xy'<D$, and likewise $0<x'y<D$.

  ⟨2⟩3. Congruent integers in that interval are equal. Squaring and multiplying by $cd$ gives $a(D-a')=a'(D-a)$, hence $Da=Da'$ and $a=a'$.

  ⟨2⟩4. **QED** by the positivity and fixed-coefficient conditions.

⟨1⟩3. **Claim:** for any unit $\zeta$ modulo $D$, there are at most $2\tau(D)$ residues $z$ with $z^2\equiv\zeta^2\pmod D$.

  ⟨2⟩1. Encode such a residue by

  $$\left(h(z),e(z)\right)=\left(\gcd(D,z+\zeta),\,\lfloor2z/D\rfloor\right).$$

  The first coordinate is a positive divisor of $D$, and the second is 0 or 1.

  ⟨2⟩2. If $h(z)=h(w)=h$, the congruence $(z+\zeta)(z-\zeta)\equiv0\pmod D$ and $\gcd((z+\zeta)/h,D/h)=1$ give $D/h\mid z-\zeta$. The same holds for $w$. Also $h\mid z+\zeta,w+\zeta$.

  ⟨2⟩3. Both products $(w+\zeta)(z-\zeta)$ and $(z+\zeta)(w-\zeta)$ are divisible by $D$. Their difference is $2\zeta(z-w)$. Cancel the unit $\zeta$, not the possibly nonunit $2$, to obtain $2z\equiv2w\pmod D$.

  ⟨2⟩4. If the second coordinate also agrees, $2z$ and $2w$ have equal quotients and equal remainders on division by $D$, so $z=w$.

  ⟨2⟩5. **QED** by injection into the divisor set times a two-element set. The argument includes even $D$.

⟨1⟩4. The small sector has at most $M^2$ choices for $(c,d)$, since each positive coefficient is at most $M$. By ⟨1⟩2–3 each contributes at most $2\tau(D)$ numerators. Thus the small sector contributes at most $2M^2\tau(D)$.

**QED L3.** See [Quadratic.lean](../E943/Quadratic.lean): quadratic_count, root_count; [Counting.lean](../E943/Counting.lean): small_count. The bound is intentionally coarse; a sharper divisor sum over $cd\le M$ is unnecessary for subpower growth.

## L4. Combine m primitive splits into one witness

**TAKE** $m\ge1$ and any ordered choices $a_1,\ldots,a_m$ from one primitive denominator pool, allowing repetition. Define

$$q_i=D^{m-i}\prod_{j=1}^i a_j\quad(0\le i\le m),\qquad
T=(-q_0,q_0-q_1,\ldots,q_{m-1}-q_m,q_m).$$

The empty product is 1.

⟨1⟩1. Since $0<a_i<D$, the ratio $q_i/q_{i-1}=a_i/D$ is between zero and one. Consequently every middle entry is positive, the first is negative and the last positive. Their sum telescopes to zero.

⟨1⟩2. Expanding each difference yields

$$T_0=-D^m,\quad
T_i=D^{m-i}(D-a_i)\prod_{j<i}a_j,\quad
T_{m+1}=\prod_{j=1}^m a_j.$$

The first absolute coordinate is $D^m$. Since $\gcd(D,a_i)=1$ for every $i$, it is coprime to the last coordinate. Therefore the entire integer tuple is primitive. Its positive coordinates sum to $D^m$, so the maximum absolute coordinate is exactly $D^m$. Thus $h(T)=m\log D$.

⟨1⟩3. Every prime dividing an entry divides $D$ or one of the $a_i(D-a_i)$. A covering integer is

$$B=S\prod_{i=1}^m x_S(a_i)x_S(D-a_i),$$

because $D\mid S$, and every prime outside $S$ in a numerator or its complement is included in the corresponding $x_S$. Every prime contributing to $r(T)$ must divide an entry (the tuple is integral); counting each such prime once gives $r(T)\le\log B$.

⟨1⟩4. If all $a_i$ come from the large sector, L2 gives

$$r(T)\le 3\log n+m(\log D-\delta\log n/2).\tag{L4}$$

The $S$ charge appears once, not once per split. Any further overlap of outside primes can only reduce the radical.

**QED L4.** See [Telescope.lean](../E943/Telescope.lean): chain_sum, chain_nonzero, chain_coordinates, chain_height, chain_support; [Places.lean](../E943/Places.lean): radical_le_log, coordinate_le_height.

## L5. Escape the exceptional polynomial

**ASSUME** a nonzero homogeneous polynomial $F$ in $m+1$ rational variables. Define the polynomial map

$$\Phi(s_1,\ldots,s_m)=(-1,(1-s_1),(1-s_2)s_1,\ldots,(1-s_m)\prod_{j<m}s_j).$$

⟨1⟩1. **Claim:** $G=F\circ\Phi\ne0$ as a polynomial.

  ⟨2⟩1. For a vector $w=(w_0,\ldots,w_m)$ put $r_i=-w_0-\sum_{j=1}^i w_j$ for $0\le i\le m$. Each $r_i$ is a nonzero linear polynomial; $r_0=-w_0$.

  ⟨2⟩2. The product $F(w)\prod_{i=0}^m r_i$ is nonzero in the integral domain $\mathbb Q[w_0,\ldots,w_m]$. A nonzero polynomial over the infinite field $\mathbb Q$ has a nonzero evaluation: induct on the number of variables, choose the remaining coordinates to make a nonzero coefficient polynomial nonzero, and then choose a first coordinate outside the finite root set.

  ⟨2⟩3. At this evaluation all $r_i\ne0$. Let $s_i=r_i/r_{i-1}$. Then $\prod_{j<i}s_j=r_{i-1}/r_0$ and $r_{i-1}-r_i=w_i$. Thus $r_0\Phi(s)=w$ in every coordinate, including coordinate zero.

  ⟨2⟩4. Homogeneity of degree $d_F$ gives $F(w)=r_0^{d_F} F(\Phi(s))\ne0$. Hence $G$ is not the zero polynomial.

⟨1⟩2. **Claim:** if a finite set $A\subset\mathbb Q$ has more than $L=\deg G$ elements, some point of $A^m$ has $G\ne0$.

  ⟨2⟩1. For $m=1$, use the degree bound on the number of roots.

  ⟨2⟩2. For $m>1$, if $G$ vanishes on the grid, fix all but the first coordinate in $A$. The resulting polynomial in the first coordinate has degree at most $L$ and more than $L$ roots. Every coefficient vanishes at those fixed choices. Apply induction to the coefficient polynomials, whose degrees are at most $L$, to conclude that all are identically zero. Contradiction.

⟨1⟩3. For a denominator $D>0$, distinct integer numerators give distinct fractions $a/D$. Take $A$ to be the fractions in the large pool. If the pool exceeds $L$, choose an ordered $m$-tuple of fractions from $A$ with $F(\Phi(s))\ne0$. Repetitions are permitted; they are part of the Cartesian product, not an error in the counting argument.

⟨1⟩4. By L4 the first $m+1$ entries of $T$ are $D^m\Phi(s)$. Homogeneity gives nonzero evaluation of $F$ there as well.

**QED L5.** The point used in ⟨1⟩1 is only an algebraic witness of nonzero pullback and need not be an arithmetic split. The point used in ⟨1⟩3 is from the actual arithmetic pool. Keeping these two witnesses distinct is essential. See [Grid.lean](../E943/Grid.lean): pull_ne_zero, escape.

## L6. A uniform constant bounds every large pool

**TAKE** $\delta>0$. First choose an integer $m>12/\delta$ and $\eta=\delta/8$. Now use H with $k=m+1$ to choose $F,C$, and choose $L=\deg(F\circ\Phi)$ from L5. All these choices depend on $\delta$ and the imported theorem only.

⟨1⟩1. **ASSUME** an admissible pool at some $n,D,S$ contains more than $L$ large numerators. L4 and L5 supply an eligible tuple with

$$m\log D\le h(T)\le (1+\eta)r(T)+C
\le (1+\eta)(3\log n+m\log D-m\delta\log n/2)+C.$$

⟨1⟩2. Rearrange:

$$ (1+\eta)(m\delta/2-3)\log n-\eta m\log D\le C.$$

Since $D\le n$, we have

$$ \beta\log n\le C,\qquad
\beta=(1+\eta)(m\delta/2-3)-\eta m.$$

⟨1⟩3. The margin is strictly positive. In fact

$$\beta=(3m\delta/8-3)+\eta(m\delta/2-3)>0$$

by $m\delta>12$. Hence for sufficiently large $n$, e.g. $\log n>\max(0,C/\beta)$, the assumed pool size is impossible.

⟨1⟩4. The denominator, weights and actual pool did not occur in the choice of constants. Thus there exist $L$ and a threshold depending only on $\delta$ such that every eligible denominator group has at most $L$ large numerators above that threshold.

**QED L6.** See [Pool.lean](../E943/Pool.lean): large_pool. The key quantifier order is fixed loss, fixed tuple order, fixed exceptional polynomial, then arbitrarily large height. No estimate uniform in tuple order is needed.

## L7. Recover the full weighted count

⟨1⟩1. For any nonempty weighted family, L1 partitions it into at most $\tau(n)$ groups. L3 and L6 cover every realised numerator, disjointly. Since $D\mid n$ implies $\tau(D)\le\tau(n)$,

$$R_{u,v}(n)\le \tau(n)(L+2M^2\tau(n))$$

for all sufficiently large $n$, with a threshold independent of positive weights. Empty weighted families satisfy the same inequality trivially.

⟨1⟩2. **Elementary divisor lemma:** for every $\delta>0$ there exists $K\ge1$ such that $\tau(n)\le K n^\delta$ for all positive integers $n$.

  ⟨2⟩1. Write $n=\prod_p p^{e_p}$. Then $\tau(n)=\prod_p(e_p+1)$.

  ⟨2⟩2. If $p^\delta\ge2$, then $e+1\le2^e\le p^{\delta e}$ for all integers $e\ge0$.

  ⟨2⟩3. For each of the finitely many remaining primes $p$, the sequence $(e+1)p^{-\delta e}$ is bounded (its successive ratio tends to $p^{-\delta}<1$). The product of these finitely many bounds gives $K$, independently of $n$.

⟨1⟩3. Given the desired $\varepsilon>0$, choose $\delta=\varepsilon/5$, put $t=n^\delta$, so $t\ge1$. Use $M\le t$ and $\tau(n)\le Kt$:

$$R_{u,v}(n)+2\le KLt+2K^2t^4+2
\le (KL+2K^2+2)t^4.$$

Eventually $t$ is at least the fixed positive coefficient on the right, and therefore $R_{u,v}(n)+2\le t^5=n^\varepsilon$. This proves T, including a two-endpoint allowance. The constant and threshold depend on $\varepsilon$ but not on $u,v$.

**QED T.** See [Counting.lean](../E943/Counting.lean): pair_count; [Divisors.lean](../E943/Divisors.lean): divisor_bound; [Asymptotics.lean](../E943/Asymptotics.lean): weighted_with_endpoints; [Theorems.lean](../E943/Theorems.lean): weighted and ordered_powerful_pairs.

## L8. Recover the literal Formal Conjectures statement

⟨1⟩1. Take $u=v=1$. Let $A(n)=R_{1,1}(n)$ and let $B(n)$ be the catalogue's convolution over all natural numbers, which includes $0$ as powerful. Positive pairs are counted identically. For $n>0$ there are at most two extra pairs, $(0,n)$ and $(n,0)$; for $n=0$ they coincide. Thus $B(n)\le A(n)+2$. In particular the eventual estimate from L7 applies to $B$; alternatively use the positive count at $\varepsilon/2$ and $n^{\varepsilon/2}\ge2$.

⟨1⟩2. Define a real sequence $o(n)=\log(\max(1,B(n)))/\log n$ for $n\ge2$, and define $o(0)=o(1)=0$. Then $o(n)\ge0$ for $n\ge2$, and $B(n)\le n^{o(n)}$ there by the logarithm/exponential identities. For each $\varepsilon>0$ the bound at $\varepsilon/2$ eventually gives $0\le o(n)\le\varepsilon/2$. Therefore $o(n)\to0$.

⟨1⟩3. This is precisely the existential little-o statement in the [frozen catalogue target](../docs/catalogue-target.txt). It is an upper bound, not a pointwise asymptotic equality and not a uniform constant representation bound.

**QED L8.** See [Catalogue.lean](../E943/Catalogue.lean): sumRep_eq_card, sumRep_le_orderedPairs_add_two, catalogue_of_ordered_bound, Erdos943.erdos_943; [Asymptotics.lean](../E943/Asymptotics.lean): exponent.

## Evidence boundary

The ordinary deduction above is complete using H. The imported theorem is not a new result of this work. The exact Lean source implements these same mathematical obligations with some finer internal lemmas; a source-text crosswalk is not an elaborated type match. The [formal verification record](../docs/verification.md) remains authoritative for native outcomes. The hosted focused check confirmed the final types and their axioms. The frozen theorem export passed all six checkers. Independent source comparison remains incomplete. See [crosswalk](../specification/CROSSWALK.md) and [reader reconstruction exercises](READER_CHECK.md).
