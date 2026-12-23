from p2 import *
from functools import lru_cache
from itertools import permutations
def get(path):return [tuple(map(int,l.split()[:11])) for l in open(path)]
@lru_cache(None)
def perms(s):return sorted(set(permutations(s)))
def shuffles(t,w,v):
    groups=[]
    for j in range(len(t)):
        if j<2 or t[j]!=t[j-1]:groups.append([v[j]])
        else:groups[-1].append(v[j])
    for u in product(*(perms(tuple(g)) for g in groups)):
        us=sum(u,())
        if all((t[j],w[j])!=(t[j-1],w[j-1]) or us[j]>=us[j-1] for j in range(2,len(t))):
            yield us
def mix(u=2):
    B=get('fail2' if u==2 else 'fail4')
    C=get('fail3')
    for i,*w in B:
        t=T[i]
        for j,*s in C:
            if j!=i:continue
            for v in shuffles(t,w,s):yield i,tuple(w),v
def fg(t,w,v):
    d=max(0,-min(t));d+=d%2
    f=[0]*3
    for i,a,b in zip(t,w,v):f[b]+=2*3**(i+d)*(-1)**a
    g=f.copy();g[v[0]]+=3**(1+t[0]+d)*(-1)**w[0];g[0]-=3**d
    return tuple(f),tuple(g)
def norm(h):
    a,b,c=h; a-=c;b-=c
    return a*a-a*b+b*b
def fold12(h):
    a=list(h)
    for i in range(11,3,-1):
        a[i-2]+=a[i];a[i-4]-=a[i]
    return tuple(a[:4])
def norm12(h):
    a,b,c,d=h
    s=a*a-c*c+2*b*d+d*d
    t=2*a*c+c*c-b*b-2*b*d
    return s*s+s*t+t*t
def f12(t,w,v):
    d=max(0,-min(t));d+=d%2
    f=[0]*12
    R=[(9*a+4*b)%12 for a,b in zip(w,v)]
    for i,r in zip(t,R):f[r]+=2*3**(i+d)
    g=f.copy();g[R[0]]+=3**(1+t[0]+d);g[0]-=3**d
    return fold12(f),fold12(g)
def canonical6(h):
    x=tuple(i-min(h) for i in h)
    for p in (2,9):
        while any(x) and all(j%p==0 for j in x):x=tuple(j//p for j in x)
    return min(x[i:]+x[:i] for i in range(3))
def canonical12(h):
    for p in (2,9):
        while any(h) and all(j%p==0 for j in h):h=tuple(j//p for j in h)
    r=tuple(h)+(0,)*8
    return min(fold12(r[i:]+r[:i]) for i in range(12))
def modn(h):
    b=norm(h) if len(h)==3 else norm12(h)
    if not b:return 0
    for p in 2,3:
        while b%p==0:b//=p
    return 24*b
def gen():
    idx={};R=[]
    for i,w,v in mix(4):
        if i in (28,30,32,50,51,52):continue
        F=[canonical6(x) for x in fg(T[i],w,v)]
        G=[canonical12(x) for x in f12(T[i],w,v)]
        ids=[]
        for h in F+G:
            if h not in idx:idx[h]=len(idx)
            ids.append(idx[h])
        R.append((i,*w,*v,*ids))
    print(len(idx),len(R))
    for h in idx:print(len(h),modn(h),*h)
    for row in R:print(*row)
if __name__=='__main__':gen()
