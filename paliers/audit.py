"""Independent counts and direct low-level modular checks, no bitsets."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb, prod, isqrt
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable Python assertions")
kind, e, top = map(int, sys.argv[1:4])
assert kind in (9,12) and 32<=e<=20000 and 2<=top<=12
nine = kind == 9
if hasattr(sys,"set_int_max_str_digits") and 0<sys.get_int_max_str_digits()<8000:
    sys.set_int_max_str_digits(8000)
d = 2**e * (3**210*5**8*7**4 if nine else 3**25*5**5*7**3)
table = Path('roots.txt' if nine else 'families720.txt')
rows = [tuple(map(int, line.split())) for line in table.read_text().splitlines()]
assert len(rows) == len(set(rows)) == (42 if nine else 262)
for t in rows:
    assert len(t)==(11 if nine else 12) and max(map(abs,t)) < 60
    assert (t[0] in (3,5) and t[1]%2==0) if nine else (t[0]%2==0)
qs = [q for q in range(5,513) if all(q%p for p in range(2,isqrt(q)+1)) and pow(3,d,q)!=1]
assert qs[0]==23
sq = {q:{a*a%q for a in range(q)} for q in qs}
report = Path(sys.argv[4]).read_text().splitlines()
assert len(report)==top+3
assert report[0].split() == f'case {kind} exponent {e} maximum {top} moduli'.split()+list(map(str,qs))

@lru_cache(maxsize=None)
def power(pos,q):
    return pow(3,pos,q)

def first(r,lower):
    return lower + (r-lower)%d

def groups(j):
    for t in rows:
        L=t[0]+j*d+(not nine)
        if L<(17 if nine else 1):
            continue
        minima = range(first(t[1],2), L-1, d) if nine else (1,)
        for low in minima:
            g = [(range(first(v,low+1),L-1,d),k) for v,k in Counter(t[2:] if nine else t[1:]).items()]
            if all(len(places)>=k for places,k in g):
                yield L, low, g

def test(L, low, value, q):
    # Work with 4X and 4Y independently of the C++ divisions by 2.
    if nine:
        x = 2*(power(L,q)-power(low,q))-4*value
    else:
        x = 4*(power(L-1,q)+value)
    return x%q in sq[q] and (x+2*(power(L,q)-1))%q in sq[q]

def distribution(g):
    # Coefficient of z^k in the product of (1+z*T^(3^pos)) modulo T^23-1.
    counts = [1]+[0]*22
    for places,k in g:
        poly = [counts]+[[0]*23 for _ in range(k)]
        for pos in places:
            m=power(pos,23)
            for i in range(k,0,-1):
                prev=poly[i-1]
                for r in range(23):
                    poly[i][r]+=prev[r-m]
        counts=poly[k]
    return counts

grand = 0
for j in range(top+1):
    cases=total=one=eight=0
    for L,low,g in groups(j):
        cases+=1
        n=prod(comb(len(a),k) for a,k in g)
        total+=n
        c=distribution(g)
        assert sum(c)==n
        one+=sum(v for r,v in enumerate(c) if test(L,low,r,23))
        if j<=3:
            for blocks in product(*(combinations(a,k) for a,k in g)):
                positions=sum(blocks,())
                for h,q in enumerate(qs):
                    value=sum(power(pos,q) for pos in positions)
                    if not test(L,low,value,q):
                        break
                    if h==7:
                        eight+=1
                else:
                    raise AssertionError((j,L,low,positions))
    grand+=total
    line=report[j+1].split()
    if j>3:
        eight=int(line[9])
    assert 0<=eight<=one<=total
    assert line == f'j {j} feasible {cases} placements {total} after1 {one} after8 {eight} remaining 0'.split()
bound=(top+1)*d+min(t[0] for t in rows)+(not nine)
if nine:
    assert bound<=10**15334
assert report[-1]=='L >= '+str(bound)
print(f'case {kind} at rank {e}, {grand} placements, counts mod 23 verified through j={top}, full direct check through j=3')
print(f'L >= {bound} > 10^{len(str(bound))-1}')
