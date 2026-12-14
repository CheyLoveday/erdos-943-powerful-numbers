# Finite arithmetic controls

This small standalone replay exercises the actual residual-coefficient and slope-count route in the current manuscript. It is separate from the previous norm-count draft audit and the existing odProof source/selection controls.

From the repository root, run Python 3.8 or later:

~~~sh
python3 -B certificates/replay.py > /tmp/e943-finite-results.json
diff -u certificates/expected-results.json /tmp/e943-finite-results.json
~~~

No dependencies beyond the standard library, network access, native compilation or cloud expenditure are needed.

The observed result contains 6,837 weighted ordered pairs, 6,519 fixed-coefficient fibres, 5,021 unit-root cases and 8,873 two-split telescope cases; the unreduced fraction is rejected. The ranges and exact outcomes are in [expected-results.json](expected-results.json). The source replay completed locally during preparation on 14 December 2026. Preserve these byte identities:

| File | SHA-256 |
| --- | --- |
| replay.py | 5ee400c6159946ab55833070aa11b744da8c8c56dd613894fe3c987ce56ac077 |
| expected-results.json | 012c2d86ebc8d87d087271d71de1d99faf56aa3fd177f8fa625d43006175b396 |

The script checks finite arithmetic assertions, not a polynomial exceptional-locus theorem, higher abc itself, or a universal bound. It is not a substitute for the ordinary argument or the pending native checks. [Proof](../docs/proof.md) · [Supplement](../paper/SUPPLEMENT.md).
