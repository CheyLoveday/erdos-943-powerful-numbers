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

**Theorem.** For every real $\varepsilon>0$ there is $N_\varepsilon$ such that for every integer $n\ge N_\varepsilon$ and all positive integer weights $u,v$,
$$
\#\{(P,Q)\in\mathbb N_{>0}^2 : P,Q\text{ powerful},\ uP+vQ=n\}
\le n^\varepsilon .
$$
A positive integer is powerful when $p^2$ divides it for every prime $p$ dividing it. In particular, $1$ is powerful. Taking $u=v=1$ gives the positive ordered-pair form of Erdős 943.

The argument groups representations by their common divisor. In each group, a fraction with a large residual factor has a small product of distinct primes outside a fixed set. A telescope combines many such fractions into one tuple with large height and a small radical. Sharp higher abc bounds the size of that group of fractions. The remaining fractions are counted by elementary congruences.

## ⟨1⟩1 Reduce to primitive fractions

**⟨2⟩1. Fix the common divisor.** Given a representation, let
$$
g=\gcd(uP,vQ),\qquad D=n/g,\qquad a=uP/g,\qquad b=vQ/g=D-a.
$$
Then $g\mid n$, $0<a<D$, and $\gcd(a,b)=\gcd(a,D)=\gcd(b,D)=1$. For fixed $n,u,v$, the pair $(g,a)$ determines $P,Q$ through $uP=ga$, $vQ=g(D-a)$, since both weights are positive.

**⟨2⟩2. Extract squares away from the fixed primes.** Put $S=nuv$. When a representation exists, $u,v\le n$ and $0<S\le n^3$. For a positive integer $h$, let $x_S(h)$ be the product of primes that divide $h$ and do not divide $S$. For $p\mid a$ with $p\nmid S$, the identity $uP=ga$ gives $v_p(P)=v_p(a)$, since $g,u\mid S$. Thus $p^2\mid a$. The same argument applies to $b$. Distinct primes are coprime, so we can write
$$
a=c x^2,\qquad b=d y^2,\qquad x=x_S(a),\quad y=x_S(b),\quad c,d\ge1.
$$
In Lean the coefficients are the quotients by the indicated squares.

**⟨2⟩3. Split by the product of coefficients.** Fix $\delta>0$ and let $M=\lfloor n^\delta\rfloor$. Call $a$ large in this step when $cd>M$. Then $cd>n^\delta$ because $cd$ is an integer. The identity $(xy)^2cd=ab\le D^2$ yields
$$
\log(xy)\le \log D-\tfrac{\delta}{2}\log n. \tag{1}
$$

## ⟨1⟩2 Bound the number of large coefficients

**⟨2⟩1. Use the rational height inequality.** For each $k\ge 2$ and $\eta>0$, OpenAI’s sharp higher abc theorem gives a nonzero homogeneous polynomial $F$ in $k$ variables over $\mathbb Q$ and an additive constant $C$. An eligible tuple $T$ of $k+1$ nonzero rational coordinates with sum zero satisfies
$$
h(T)\le (1+\eta)r(T)+C. \tag{2}
$$
Eligibility requires $F$ to be nonzero on the first $k$ coordinates. For the rational specialisation the ratio field has degree at most one. The field terms are fixed and can be absorbed into $C$. Here $h$ is the logarithmic projective height and $r$ is the logarithmic radical, which counts a prime once if its valuations among the coordinates differ. For an integer tuple with gcd one, $h(T)=\log\max_j|T_j|$. Every prime contributing to $r(T)$ divides a coordinate. Consequently $r(T)\le\log R$ whenever every prime in the coordinates divides a positive integer $R$. [OpenAI’s sharp higher abc theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean)

**⟨2⟩2. Construct the tuple.** Choose an integer $m>12/\delta$, take $k=m+1$ and put $\eta=\delta/8$. Let $a_1,\ldots,a_m$ be choices from one pool of large numerators for a fixed $D$. Choices can repeat. Define
$$
T_0=-D^m,\qquad T_i=D^{m-i}(D-a_i)\prod_{j<i}a_j\quad(1\le i\le m),
\qquad T_{m+1}=\prod_{j=1}^m a_j.
$$
Each middle term is a difference of two successive terms of the sequence
$D^{m-i}\prod_{j\le i}a_j$ for $0\le i\le m$. Their sum plus $T_{m+1}$ equals $D^m$. All coordinates are nonzero. The first and last coordinates are coprime in absolute value, so $h(T)\ge m\log D$.

**⟨2⟩3. Avoid the exceptional polynomial.** For $s_i=a_i/D$, the first $m+1$ coordinates of $T$, divided by $D^m$, are
$$
\Phi(s)=\left(-1,\; (1-s_i)\prod_{j<i}s_j\ \bigg|\ 1\le i\le m\right).
$$
The polynomial $G=F\circ\Phi$ is nonzero. To see this, for an arbitrary vector $w=(w_0,\ldots,w_m)$ put
$r_i=-w_0-\sum_{j=1}^i w_j$ for $0\le i\le m$. Each $r_i$ is a nonzero linear polynomial in $w$. Therefore $F(w)\prod_{i=0}^m r_i$ is a nonzero polynomial. Over $\mathbb Q$ it has a point where it is nonzero. At that point set $s_i=r_i/r_{i-1}$. The products of the $s_i$ telescope and $r_0\Phi(s)=w$. Homogeneity then gives $F(\Phi(s))\ne0$.

Let $L=\deg G$. If the pool contains more than $L$ numerators, its fractions $a/D$ form a grid with more than $L$ choices in each coordinate. A polynomial of degree at most $L$ in each variable that vanishes on the whole grid is zero, by repeated one-variable interpolation. Hence some grid choice has $G(s)\ne 0$. Homogeneity gives $F(T_0,\ldots,T_m)\ne0$.

**⟨2⟩4. Compare the height and radical.** All primes dividing the tuple lie in $S$ or divide some $a_i(D-a_i)$. A covering integer is $R=S\prod_{i=1}^m x_S(a_i)x_S(D-a_i)$, since $D\mid S$. Using (1) gives
$$
r(T)\le\log R\le 3\log n+m\left(\log D-\tfrac{\delta}{2}\log n\right).
$$
Combine this estimate with (2) and $h(T)\ge m\log D$. Since $D\le n$, a pool with more than $L$ elements forces
$$
\left((1+\eta)(m\delta/2-3)-\eta m\right)\log n\le C .
$$
The coefficient is positive because $m\delta>12$ and $\eta=\delta/8$. For sufficiently large $n$ this is impossible. The constants $m,F,L,C$ were chosen from $\delta$ before $n,D,S$ or the pool. Thus each group has at most $L$ large numerators at a threshold uniform in the weights and common divisor.

## ⟨1⟩3 Count the small coefficients

**⟨2⟩1. Assign a slope to each numerator.** There are at most $M^2$ pairs $(c,d)$ with $cd\le M$ since both coefficients lie in $[1,M]$. Fix one such pair. The identity $cx^2+dy^2=D$ and primitivity imply that $c,x,y$ are units modulo $D$. The slope $z=xy^{-1}\bmod D$, represented in $[0,D)$, satisfies $cz^2+d\equiv0\pmod D$. In a nonempty group, take one slope $\zeta$ as a reference. Since $c$ is a unit, all slopes satisfy $z^2\equiv\zeta^2\pmod D$.

**⟨2⟩2. Distinct numerators have distinct slopes.** If the slopes of numerators $a,a'$ agree, the cross products $x(a)y(a')$ and $x(a')y(a)$ are congruent modulo $D$. Each is less than $D$ because the squares of all four factors are less than $D$. Thus the cross products are equal as integers. Squaring and multiplying by $cd$ gives $a(D-a')=a'(D-a)$, hence $a=a'$.

**⟨2⟩3. Count the roots using one divisor and one bit.** Map each root $z\in[0,D)$ to
$$
\left(\gcd(D,z+\zeta),\;\left\lfloor 2z/D\right\rfloor\right).
$$
Suppose roots $z,w$ give the same divisor $h$. Then $D/h$ divides both $z-\zeta$ and $w-\zeta$, by cancelling the common factor from their differences of squares. Also $h$ divides both $z+\zeta$ and $w+\zeta$. It follows that
$(w+\zeta)(z-\zeta)$ and $(z+\zeta)(w-\zeta)$ are divisible by $D$.
Subtracting gives $2\zeta(z-w)\equiv0\pmod D$. Since $\zeta$ is a unit, $2z$ and $2w$ have the same remainder modulo $D$. If their recorded quotients agree, then $2z=2w$, so $z=w$. The second component has two possible values. Thus there are at most $2\tau(D)$ slopes, where $\tau$ is the divisor count. This argument also applies to an even modulus.

## ⟨1⟩4 Sum and recover the catalogue quantifiers

**⟨2⟩1. Sum over common divisors.** Since $D\mid n$, we have $\tau(D)\le\tau(n)$. For all sufficiently large $n$, steps ⟨1⟩2 and ⟨1⟩3 give at most
$$
\tau(n)\bigl(L+2M^2\tau(n)\bigr)
$$
weighted representations. For every $\delta>0$ there is a constant $K\ge1$ with $\tau(n)\le K n^\delta$. Indeed, for large primes $p$, each factor $e+1$ of $\tau(n)$ is at most $2^e\le p^{\delta e}$. For each of the finitely many smaller primes, $(e+1)p^{-\delta e}$ is bounded uniformly in $e$. Multiplying those finitely many bounds gives $K$.

Given $\varepsilon>0$, choose $\delta=\varepsilon/5$ and put $t=n^\delta$. The bound for the weighted count, with two terms to spare, is at most $(K(L+2K)+2)t^4$ when $t\ge1$. Eventually this is at most $t^5=n^\varepsilon$. The threshold remains independent of $u$ and $v$.

**⟨2⟩2. Recover the exact catalogue formulation from the positive count.** The catalogue counts ordered pairs over all naturals, and its definition of powerful admits zero. At each $n$ there are at most two extra pairs, $(0,n)$ and $(n,0)$. Thus if $A(n)$ is the positive count and $T(n)$ is the catalogue count, $T(n)\le A(n)+2$. For any $\varepsilon>0$ use the positive-pair bound at $\varepsilon/2$. For all sufficiently large $n$, $t_0=n^{\varepsilon/2}\ge2$ and $T(n)\le t_0+2\le t_0^2=n^\varepsilon$. Put
$$
o(n)=\frac{\log\max(1,T(n))}{\log n}\quad(n\ge2).
$$
Then $T(n)\le n^{o(n)}$ for $n\ge2$, and the bounds for every positive exponent show $o(n)\to0$. This gives the existential little-o statement in the pinned catalogue. [Formal Conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/b7b272159faa4b783c84eabf44e115fc099cd33c/FormalConjectures/ErdosProblems/943.lean)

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
