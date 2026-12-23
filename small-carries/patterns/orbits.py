"""Both sign choices and all integral translates for each denominator."""
from pathlib import Path
from math import gcd
from functools import lru_cache
def avoids(a,b,f):
    initial=z=a%b
    while True:
        t,z=divmod(3*z,b)
        if t==f:return False
        if z==initial:return True

@lru_cache(None)
def check(D):
    count=0
    for s in (-1,1):
        for k in range(D):
            if not avoids(s*2*k,D,2):continue
            for j in range(D//gcd(2*k,D)):
                z=s*(k+j*D)**2
                count+=1
                if avoids(z,D*D,0) or (k!=0 and avoids(z,D*D,2)):
                    raise ArithmeticError((s,k,j,D))
    return count

data=Path('periods.log').read_text().splitlines()
assert __debug__ and len(data)==160
for i,line in enumerate(data,1):
    p,D=map(int,line.split())
    assert p==i
    print(p,D,check(D))
