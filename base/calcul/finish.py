"""Select the mixed directions whose projections still need attention."""
from mix import load
import sys
h=int(sys.argv[1])
t=load(f'h{h}.txt')
def key(i,v):return (i,*v[:2],*sorted(zip(t[i][2:],v[2:])))
bad={key(a[0],a[1:h+3]) for a in load(f'proof{h}.left')}
with open(f'mix{h}.in') as s,open('lastmix.in','w') as f:
    p,q,r=map(int,next(s).split())
    polys=[next(s) for _ in range(p)]
    def keep(row):
        v=tuple(map(int,row.split()))
        return key(v[0],v[h+3:2*h+5]) in bad
    target=[s0 for s0 in s if keep(s0)]
    print(p,len(target),r,file=f)
    f.writelines(polys+target)
