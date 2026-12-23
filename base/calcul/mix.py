from dirs import pair,norm
from itertools import product,permutations
from functools import lru_cache
import sys
def load(s):
 return [tuple(map(int,l.split())) for l in open(s)]
@lru_cache(None)
def perms(s):return sorted(set(permutations(s)))
def shuffles(t,w,v):
    groups=[]
    for j in range(len(t)):
        if j<3 or t[j]!=t[j-1]:groups.append([v[j]])
        else:groups[-1].append(v[j])
    for u in product(*(perms(tuple(g)) for g in groups)):
        r=sum(u,())
        if all((t[j],w[j])!=(t[j-1],w[j-1]) or r[j]>=r[j-1] for j in range(3,len(t))):yield r
def fold(f):
    r=list(f)
    for i in range(11,3,-1):
        r[i-2]+=r[i]
        r[i-4]-=r[i]
    return tuple(r[:4])
def strip(a):
    for p in (2,9):
      while any(a) and all(j%p==0 for j in a):a=tuple(j//p for j in a)
    return a
def canonical6(f):
    a=tuple((-1)**i*(f[i]-f[i+3]) for i in range(3))
    a=strip(tuple(i-min(a) for i in a))
    return min(a[j:]+a[:j] for j in range(3))
def canonical12(f):
    a=strip(fold(f))+(0,)*8
    return min(fold(a[j:]+a[:j]) for j in range(12))
def M(f):
    if len(f)==3:m=norm(f)
    else:
        a,b,c,d=f
        s=a*a-c*c+2*b*d+d*d
        t=2*a*c+c*c-b*b-2*b*d
        m=s*s+s*t+t*t
    for p in (2,3):
        while m and m%p==0:m//=p
    return 24*m
def binrows(h):
    rows=load(f'f{h}_4')
    more=load(f'rest{h}_4')
    return sorted([a for a in rows if a[-6]==a[-2]==-1]+more)
def gen(h):
    T=load(f'h{h}.txt')
    B=binrows(h)
    V=load(f'f{h}_3')
    idx={};out=[]
    for r in B:
        i=r[0];w=r[1:h+3]
        for s in V:
            if s[0]!=i:continue
            for v in shuffles(T[i],w,s[1:h+3]):
                b=tuple((9*x+4*y)%12 for x,y in zip(w,v))
                p=[canonical6(f) for f in pair(T[i],tuple(x%6 for x in b),6)]
                p.extend(canonical12(f) for f in pair(T[i],b,12))
                ids=[idx.setdefault(f,len(idx)) for f in p]
                out.append((i,*w,*v,*ids))
    print(len(idx),len(out),2*h+5)
    for f in idx:print(len(f),M(f),*f)
    for l in out:print(*l)
if __name__=='__main__':gen(int(sys.argv[1]))
