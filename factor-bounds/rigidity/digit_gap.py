"""Independent replay of the small carry thresholds followed by a digit test.

Use the supplied data and the interval test in the sibling directory.
Run the separate PARI/GP check on that directory's prime list as well.
"""
from pathlib import Path
from math import isqrt,prod
from collections import Counter
import sys
if not __debug__:
    raise RuntimeError("Enable assertions")
sys.dont_write_bytecode=True
base=Path(__file__).resolve().parents[1]/'intervals'
sys.path.insert(0,str(base))
from check import test

rows=[list(map(int,line.split())) for line in (base/'data.txt').read_text().splitlines()]
expected=list(range(632,1801,2))+list(range(631,901,2))
assert [L for L,*f in rows]==expected
primes=set(map(int,(base/'primes.txt').read_text().split()))
assert all(p>=2 for p in primes)
counts=Counter()
covered=set()
for L,*f in rows:
    assert set(f)<=primes and ((3**L-1)//2)%prod(f)==0
    n=L//2
    T=3**n
    if L==823:
        k=5*3**30//4
        B=3**220
        lo,hi=(7*B-1)//2,4*B
        K=4*3**29-1
    else:
        r={1424:21,1528:14,1588:18}.get(L,40)
        k=3**r*(1 if (n+r)%2==0 else 2)
        B=3**((n+r+1)//2)
        lo,hi=(3*B-1)//2,3*B
        K=9*B*B//(4*T)
    ok,visits,trials=test(L,f,k)
    if not ok:
        assert L not in (823,1424,1528,1588)
        counts[0]+=1
        continue
    assert k<K
    # If k <= floor(u*u/T) < K then u is in the following inclusive range.
    left=isqrt(k*T-1)+1
    right=isqrt(K*T-1)
    # A=2u+c (odd) or A=2u-c-1 (even) must lie in the open forbidden gap.
    assert lo < 2*left-K and 2*right+K < hi <= T
    counts[K]+=1
    if K>=9*3**40//4:covered.add(L)
    if L in (823,1424,1528,1588):
        print(f"L={L} interval={k} digit={K} visits={visits} trials={trials}")
print(sorted(counts.items()))
assert sum(v for k,v in counts.items() if k>=3**40)>=676
assert sum(v for k,v in counts.items() if k>0)>=680
