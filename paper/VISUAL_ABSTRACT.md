# Visual abstract and worked arithmetic example

[Return to README](../README.md) · [Canonical proof](../docs/proof.md)

![A worked two-split telescope and the two exhaustive counting sectors.](../assets/visual-abstract.svg)

## Example: the denominator fibre at 25

The ordered pairs \((36,64)\) and \((64,36)\) are both powerful-number representations of \(100\). Their gcd is \(4\). Dividing gives the two primitive splits \(9+16=25\) and \(16+9=25\). Choose \(a_1=9,a_2=16,D=25\).

The two-split telescope is
\[
(-D^2,D(D-a_1),(D-a_2)a_1,a_1a_2)
=(-625,400,81,144).
\]

Its sum is zero, its maximum absolute coordinate is \(625\), and \(\gcd(625,144)=1\). Its radical is \(2\cdot3\cdot5=30\). The figure uses proportional lengths for the positive coordinates and for the absolute negative coordinate. This is an illustration of the identity, not an application proving a contradiction at this small denominator. No statement about exceptional-polynomial nonvanishing is made for this example.

## What changes in the general proof

Write \(S=nuv\), \(g=\gcd(uP,vQ)\), \(D=n/g\), and \(a=uP/g\). With the squares of the primes outside \(S\) removed, the two sides become \(a=cx^2\), \(D-a=dy^2\). For \(M=\lfloor n^\delta\rfloor\) the cases \(cd\le M\) and \(cd>M\) are disjoint and exhaustive.

In the small sector there are at most \(M^2\) coefficient pairs. Fixing them gives at most \(2\tau(D)\) numerators by the modular-slope and divisor-bit injection.

In the large sector the fixed-order telescope gains height \(m\log D\) and its logarithmic radical is bounded by \(3\log n + m(\log D-\delta\log n/2)\). The full Cartesian grid, including repeated choices, supplies an eligible tuple outside the exceptional equation of sharp higher abc. Choosing \(m\delta>12\), \(\eta=\delta/8\) gives a positive margin. For each fixed \(\delta>0\), the large sector is therefore eventually bounded by a constant \(L(\delta)\) independent of the denominator and weights.

Sum both bounds over the divisors \(g\) of \(n\), then use the elementary subpower bound for \(\tau(n)\) and choose \(\delta=\varepsilon/5\). The ordered positive-pair bound transfers to the natural-number catalogue by adding at most two endpoints and constructing the explicit little-o exponent.

The graphic is a reader aid. The canonical mathematical argument and its guards are in [the proof](../docs/proof.md); the [finite replay](../certificates/README.md) checks the worked example and additional bounded cases. Neither replaces the higher-abc theorem or the pending Lean verification.
