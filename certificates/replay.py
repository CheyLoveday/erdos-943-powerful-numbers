"""Finite arithmetic controls for E943's residual-coefficient proof (stdlib only)."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import gcd, prod, isqrt
import json


def require(condition, label):
    if not condition:
        raise AssertionError(label)


def factors(n):
    require(n > 0, 'positive factorisation input')
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = 1
    return f


def powerful(n):
    return all(e >= 2 for e in factors(n).values())


def tau(n):
    return prod(e + 1 for e in factors(n).values())


def outside(n, s):
    return prod(p for p in factors(n) if s % p)


def split(n, u, v, p, q):
    g = gcd(u*p, v*q)
    D, a, b = n//g, u*p//g, v*q//g
    s = n*u*v
    x, y = outside(a, s), outside(b, s)
    require(D >= 2 and a+b == D and gcd(a, D) == 1, 'primitive split')
    require(s <= n**3 and s % D == 0, 'fixed-prime budget')
    require(a % (x*x) == b % (y*y) == 0, 'outside square divisibility')
    c, d = a//(x*x), b//(y*y)
    require(c*d*x*x*y*y == a*b, 'residual identity')
    return g, D, a, c, d, x, y


def chain(D, nums):
    m = len(nums)
    require(all(0 < a < D and gcd(a,D) == 1 for a in nums), 'reduced fractions')
    out = (-D**m,) + tuple(D**(m-i-1)*(D-a)*prod(nums[:i]) for i,a in enumerate(nums)) + (prod(nums),)
    require(sum(out) == 0 and all(out), 'telescope')
    require(gcd(abs(out[0]),out[-1]) == 1 and max(map(abs,out)) == D**m, 'primitive height')
    cover = D*prod(a*(D-a) for a in nums)
    require(all(cover % p == 0 for t in out for p in factors(abs(t))), 'prime support')
    ys = [Fraction(t,D**m) for t in out[1:-1]]
    rem = Fraction(1)
    for a,y in zip(nums,ys):
        require((rem-y)/rem == Fraction(a,D), 'chart inverse')
        rem -= y
    return out


def run():
    limit = 500
    ps = [i for i in range(1,limit+1) if powerful(i)]
    fibres = defaultdict(dict)
    pairs = 0
    for u,v in product(range(1,5),repeat=2):
        for p,q in product(ps,repeat=2):
            n = u*p+v*q
            if n > limit:
                continue
            g,D,a,c,d,x,y = split(n,u,v,p,q)
            z = x*pow(y,-1,D)%D
            require(gcd(c,D) == gcd(z,D) == 1 and (c*z*z+d)%D == 0, 'unit slope')
            f = fibres[n,u,v,g,D,c,d]
            require(z not in f or f[z] == a, 'slope injectivity')
            f[z] = a
            pairs += 1
    for key,f in fibres.items():
        D = key[4]
        ref = next(iter(f))
        require(all((z*z-ref*ref)%D == 0 for z in f), 'common root equation')
        codes = {(gcd(D,z+ref),2*z//D) for z in f}
        require(len(codes) == len(f) <= 2*tau(D), 'slope divisor-bit encoding')
    root_cases = 0
    for D in range(2,129):
        for ref in range(1,D):
            if gcd(ref,D) != 1:
                continue
            zs = [z for z in range(D) if (z*z-ref*ref)%D == 0]
            require(len({(gcd(D,z+ref),2*z//D) for z in zs}) == len(zs) <= 2*tau(D), 'all unit-root controls')
            root_cases += 1
    chain_cases = 0
    for D in range(2,41):
        pool = [a for a in range(1,D) if gcd(a,D) == 1]
        for nums in product(pool,repeat=2):
            chain(D,nums)
            chain_cases += 1
    example = chain(25,(9,16))
    require(example == (-625,400,81,144), 'visual abstract example')
    try:
        chain(4,(2,2))
    except AssertionError:
        unreduced_rejected = True
    else:
        unreduced_rejected = False
    require(unreduced_rejected, 'adverse unreduced fraction')
    return dict(limit=limit, weights=[1,4], powerful_count=len(ps), weighted_pairs=pairs,
                fixed_coefficient_fibres=len(fibres), unit_root_cases=root_cases,
                two_split_cases=chain_cases, visual_example=example,
                unreduced_rejected=unreduced_rejected,
                scope='finite arithmetic controls only; no higher-abc or Lean verification')


if __name__ == '__main__':
    print(json.dumps(run(),indent=2,sort_keys=True))
