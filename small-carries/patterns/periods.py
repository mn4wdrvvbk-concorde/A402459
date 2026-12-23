"""Read numerical Lucas certificates in two public Lean files and verify them."""
from ast import literal_eval
from pathlib import Path
from math import prod
import sys
def catalogue(base):
    for stem in ('R1.H1','R1.H2.R1.H1'):
        s=(base/('oeis-a402459.'+stem+'.lean')).read_text()
        rows=literal_eval('['+s.split('def certificates : Array Certificate := #[')[1].split('\n\n')[0])
        primes=[]
        for p,a,refs in rows:
            assert all(0<=j<len(primes) for j in refs)
            if p!=2:
                factors=[primes[j] for j in refs]
                assert p>=3 and prod(factors)==p-1 and pow(a,p-1,p)==1
                assert all(pow(a,(p-1)//q,p)!=1 for q in set(factors))
            primes.append(p)
        yield from primes

def candidates(base):
    primes=sorted(set(catalogue(base)))
    for p in range(1,161):
        rem=(3**p-1)*(4 if p%2 else 2)
        D=1
        for t in primes:
            count=0
            while rem%t==0:
                rem//=t
                count+=1
            D*=t**(count//2)
        assert rem==1,(p,rem)
        yield p,D
if __name__=='__main__':
    assert __debug__
    for p,D in candidates(Path(sys.argv[1])):
        print(p,D)
