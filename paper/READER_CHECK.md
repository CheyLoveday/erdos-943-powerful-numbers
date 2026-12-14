# Reader reconstruction and transfer exercises

This is a proposed assessment, not an observed human or independent-model evaluation. Use [EXPLAINED.md](EXPLAINED.md) and the [Lamport-Plus companion](LAMPORT_PLUS.md). Attempt the exercises before opening the answers.

## Questions

1. **Source reconstruction.** For $12=8+4$, determine $g,D,a,b$. Explain why treating the reduced pair as powerful is invalid, and why the outside-support lemma is still valid. In a weighted representation, must $g$ divide each of the original unweighted summands?
2. **Height.** For $D=25,a_1=9,a_2=16$, compute all four entries of the telescope and its gcd, height and radical. Explain what fails for $D=4,a_1=a_2=2$ if the reduced-fraction condition is removed.
3. **A nonunit 2.** Take $D=8$, reference $\zeta=1$, and list the roots of $z^2\equiv1\pmod8$ with $0\le z<8$. Calculate their divisor-bit codes. Why is it not enough to conclude $z=w$ from $2z\equiv2w\pmod D$?
4. **Escape.** Explain why showing a polynomial is nonzero somewhere is insufficient by itself to find an eligible arithmetic tuple. Reconstruct the inverse chart, then show how the Cartesian grid supplies the required arithmetic witness. Give an example of a nonzero polynomial vanishing on the diagonal grid.
5. **Quantifiers.** For $\delta=1/10$ choose $m=121$ and $\eta=1/80$. Compute the positive margin $\beta$ exactly. Explain why this proves an eventual bound on the large pool, not an explicit cutoff without $C$ and the degree of the exceptional pullback.
6. **Catalogue.** Explain why adding natural-number zero endpoints does not change subpower growth. Give an explicit sequence $o(n)$ that satisfies the exact eventual little-o formulation.
7. **Transfer exercise (same mechanism, changed source).** Suppose $n,D,S$ are positive integers with $D\mid n\mid S$ and $S\le n^K$ for a fixed positive real $K$, and every reduced numerator in a pool satisfies $\operatorname{rad}_{S^c}(a(D-a))\le D n^{-\rho}$ for a fixed $\rho>0$, where $\operatorname{rad}_{S^c}$ denotes the product of prime divisors not dividing $S$. Using premise H, derive a uniform bound on the pool size for all sufficiently large $n$. Name the choices that must precede $n$.

<details>
<summary>Answers and assessment notes</summary>

**1.** $g=4,D=3,a=2,b=1$. The reduced 2 has a prime exponent one. The outside-support claim concerns only primes not dividing $S=nuv$; here 2 divides $S=12$. With weights, the gcd divides weighted summands, not necessarily original ones: $u=4,v=4,P=1,Q=4$ gives $g=4\nmid P$.

**2.** The tuple is $(-625,400,81,144)$; the first and last absolute coordinates have gcd 1, so $h=\log625$ and $r=\log30$. The unreduced example gives $(-16,8,4,4)$ with gcd 4; its primitive height is $\log4$, not $2\log4$.

**3.** Roots are $1,3,5,7$. Codes are respectively $(2,0),(4,0),(2,1),(8,1)$. The residues 1 and 5 show that doubling is not injective modulo 8, but the quotient bit distinguishes them.

**4.** The generic algebraic point only proves that the pullback is nonzero. Put $r_i=-w_0-\sum_{j\le i}w_j$ (sum over positive indices), $s_i=r_i/r_{i-1}$, so $r_0\Phi(s)=w$ where no remainder vanishes. Then repeated univariate root counting applies to the actual set of fractions in each coordinate. The polynomial $X_1-X_2$ vanishes on every diagonal point while remaining nonzero.

**5.** Here $m\delta/2-3=61/20$, $\eta m=121/80$, so $\beta=(81/80)(61/20)-121/80=2521/1600>0$. Only after $n$ passes a threshold with $\beta\log n>C$ can the contradiction rule out an overcrowded pool. The pool-size cutoff is the pullback's degree, which is not numerically provided.

**6.** There are at most two extra endpoint pairs, and a bound at $\varepsilon/2$ absorbs them for sufficiently large $n$. Define $o(n)=\log\max(1,B(n))/\log n$ for $n\ge2$, and 0 otherwise. Its nonnegativity and all-positive-exponent estimates imply $o\to0$.

**7.** Choose $m$ with $m\rho>2K$, and $\eta=\rho/4$. The same primitive telescope and grid argument give $h\ge m\log D$ and $r\le K\log n+m(\log D-\rho\log n)$. The excess inequality has coefficient $(1+\eta)(m\rho-K)-\eta m>0$. Choose the exceptional $F,C$ and the pullback degree $L$ at this fixed order and loss. Any pool with more than $L$ elements contradicts the inequality above a threshold determined by those constants. All choices precede $n,D,S$ and the pool. This lemma is a transfer exercise under the displayed guards; it does not settle another Erdős conjecture without proving those guards on its actual population.

</details>

## Assessment rubric

A successful reconstruction must preserve the original source witness, primitivity, nonunit guards, grid choice, fixed-support budget and quantifier order. Answers based only on "abc forces scarcity" do not recover the proof. A successful transfer must state the fixed $K,\rho$ and show positive margin before taking the limit.

No reader responses have been collected in this edition.
