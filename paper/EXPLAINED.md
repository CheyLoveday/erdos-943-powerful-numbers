# Why Erdős 943 reduces to one higher-abc witness

## The question in ordinary language

A positive integer is powerful when every prime appearing in its factorisation appears at least twice. For example $36=2^2 3^2$ and $64=2^6$ are powerful, whereas $12=2^2 3$ is not. The integer $1$ counts as powerful.

Let $R(n)$ be the number of ordered ways of writing $n=P+Q$ with both summands powerful. The problem asks whether $R(n)$ grows more slowly than every positive power of $n$. This does not mean the count is constant or necessarily logarithmic. The assertion is: fix any positive $\varepsilon$, however small, then eventually $R(n)\le n^\varepsilon$.

The proof also works for $uP+vQ=n$ uniformly in positive integer weights. Its contribution is a counting argument using the cited sharp higher abc theorem, not a new proof of abc itself. Lean 4.35.0 compiled the three final theorems. The pinned export passed all six checkers and the strict axiom audit.

![The worked telescope and the two exhaustive counting sectors](../assets/visual-abstract.svg)

## 1. Why counting by a denominator is useful

The original pairs need not be coprime. Divide the weighted summands by their exact greatest common divisor $g$:

$$uP/g=a,\quad vQ/g=b,\quad D=n/g,\quad a+b=D.$$

Now $\gcd(a,D)=\gcd(b,D)=1$. Within a fixed $g$, the first numerator $a$ identifies the original ordered pair, because $uP=ga$ and $vQ=g(D-a)$. There are at most as many such denominator groups as divisors of $n$.

For $100$, the ordered representations $(36,64)$ and $(64,36)$ give $g=4,D=25$ and the reduced numerators $9,16$. This example illustrates the transformation; it is not a claim that the two representations are the whole population.

**Crucial warning:** dividing by a gcd does not preserve powerfulness. For instance $8+4=12$ reduces to $2+1=3$. The proof instead preserves prime-square divisibility away from the fixed primes of $S=nuv$.

## 2. Two exhaustive sectors, one count

For a fixed reduced pair, let $x$ be the product of primes dividing $a$ but not $S$, and similarly let $y$ come from $b$. Such a prime is not removed or inserted by the weight and gcd, so its original exponent remains at least two. Consequently

$$a=cx^2,\quad b=dy^2,\quad (xy)^2cd=ab\le D^2.$$

The residual coefficients $c,d$ are arbitrary positive integers, not necessarily squarefree. They carry the multiplicities beyond the stripped squares and the primes of the fixed support. Choose a small fixed $\delta>0$ and split at $cd=\lfloor n^\delta\rfloor$.

Small $cd$ means few coefficient pairs. Large $cd$ means $xy$ must be small relative to $D$: this is a saving in the product of the new primes. These alternatives cover all original pairs, so we do not need a third exceptional class.

## 3. Small coefficients: one slope identifies one point

For fixed $c,d$, the equation $cx^2+dy^2=D$ looks like a quadratic curve. The primitive condition lets us take a modular slope $z=xy^{-1}\bmod D$. Every slope satisfies the same quadratic equation $cz^2+d\equiv0$.

Why is a residue enough to identify a solution? If two slopes agree then $xy'$ and $x'y$ are congruent modulo $D$. Both products are smaller than $D$, since each factor is less than $\sqrt D$. They must be equal as integers. The fixed coefficients then force the two numerators to agree.

To count possible slopes, take a unit reference root $\zeta$. Record a divisor $\gcd(D,z+\zeta)$ and the bit $\lfloor 2z/D\rfloor$. The differences of squares determine $2z$ modulo $D$ once the divisor is fixed. The bit gives the quotient of $2z$ on division by $D$, so together these determine $z$. The count is at most $2\tau(D)$ for every coefficient pair, including even moduli. The proof never cancels a nonunit 2.

Thus the entire small sector contributes at most $2\lfloor n^\delta\rfloor^2\tau(D)$ per denominator.

## 4. Large coefficients: amplify height without repeatedly paying for fixed primes

Write each split as a fraction $s_i=a_i/D$ between 0 and 1. Beginning with $1$, successively retain fractions $s_1,s_2,\ldots,s_m$ of what remains. The removed pieces have sizes

$$(1-s_1),\quad (1-s_2)s_1,\quad \ldots,\quad (1-s_m)\prod_{j<m}s_j.$$

The final remainder is $\prod_i s_i$. Their total is exactly 1. Multiply by $D^m$ and move the 1 to the negative side. This produces the zero-sum tuple in the visual abstract.

For the two splits at denominator 25,

$$(-625,400,81,144)$$

is primitive, because $\gcd(625,144)=1$. The sum of the three positive entries is 625, and the maximum absolute entry is 625. Its logarithmic height is $\log625$. All primes in its coordinates are $2,3,5$. In a primitive tuple their logarithms form its logarithmic radical, $\log30$. The example is illustrative, not an assertion that the sharp higher abc inequality is violated at this size.

In the general construction the height is $m\log D$. The radical budget is at most

$$3\log n + m(\log D-\delta\log n/2).$$

Why does this matter? The fixed support $S$ is charged just once, whereas every large-coefficient split contributes a saving of $\delta\log n/2$. Repeated use of the same primes never creates extra radical cost beyond the product bound.

## 5. Why we cannot simply choose an arbitrary tuple

Sharp higher abc is not a blanket height inequality for every higher-order zero-sum tuple. It has a nonzero homogeneous exceptional polynomial $F$. A tuple with $F=0$ cannot be used.

The telescope is unusually convenient: from its initial normalised coordinates one recovers each fraction as the ratio of successive remainders. Algebraically, this says the chart is invertible up to scale on a nonempty open set. Homogeneity ensures the pullback of $F$ is not identically zero.

Now assume the denominator group has more than the degree of that pullback many large numerators. Independent choices of the fractions fill a full Cartesian grid. A nonzero polynomial of degree at most $L$ cannot vanish at all grid points with more than $L$ choices per coordinate. There must be a permitted tuple.

The word independent here concerns the Cartesian choices, not statistical independence of primes or arithmetic events. Repetitions are legal and important. Testing only one diagonal of the grid would not suffice.

## 6. The contradiction and what it buys

For fixed $\delta$, choose an integer $m>12/\delta$ and the loss $\eta=\delta/8$. Use the imported theorem to get its polynomial and constant at this order. If the large pool exceeds the pullback degree, the eligible tuple forces

$$[(1+\eta)(m\delta/2-3)-\eta m]\log n\le C.$$

The coefficient of $\log n$ is positive. For large $n$, this is impossible. So each denominator has only a bounded number $L(\delta)$ of large numerators. It is not necessary to know how large $L(\delta)$ is.

Sum the small and large bounds over the divisors of $n$:

$$R_{u,v}(n)\le\tau(n)(L+2\lfloor n^\delta\rfloor^2\tau(n)).$$

The elementary divisor estimate says $\tau(n)$ grows more slowly than every power of $n$. Choose $\delta=\varepsilon/5$ and absorb the fixed constants using the remaining positive exponent. This gives the required eventual bound uniformly in positive weights.

## 7. What this establishes, and what it does not

The ordinary argument derives the full subpower upper bound from the exact cited sharp higher abc theorem. The catalogue's zero endpoints change the count by at most two and are explicitly accounted for. The Lean source intends to prove all three final statements and to discharge the imported premise internally through the vendored theorem.

The proof does not provide effective numerical thresholds from an unspecified exceptional polynomial and constant. It does not show bounded representation multiplicity. It does not establish a finite power of the logarithm for E942 or E365, nor does it exclude all powerful triples in E364. Growing-order transfer would need further information.

The proof input, the new deduction, the formal source, the finite controls, and native checker acceptance are separate contributions and evidence layers. See the [complete Lamport-Plus proof](LAMPORT_PLUS.md), the [exact Lean crosswalk](../specification/CROSSWALK.md), and the [formal verification status](../docs/verification.md).

## Reading routes

- Start with the [visual abstract and worked example](VISUAL_ABSTRACT.md).
- Reconstruct the ordinary proof using [Lamport-Plus](LAMPORT_PLUS.md).
- Try the [reader exercises](READER_CHECK.md) before consulting the answers.
- Read the [paper](MANUSCRIPT.md) and [supplement](SUPPLEMENT.md) for the publication version.
