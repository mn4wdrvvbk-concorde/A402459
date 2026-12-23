"""Generate the ternary directions for eight summands. Standard Python 3.9+."""
from itertools import product,combinations_with_replacement as cwr
from pathlib import Path
from functools import lru_cache
import sys
if not __debug__:raise RuntimeError('Assertions required')
T=sorted(tuple(map(int,line.split())) for line in Path('../eight_sieve/families.txt').read_text().splitlines())
assert len(T)==len(set(T))==18 and all(len(t)==8 and -6<=min(t) and t[0]<=4 and tuple(sorted(t[1:]))==t[1:] for t in T)
def norm(f):
    # Norm F(zeta) computed through the cubic extension.
    if len(f)==9:
        # F(X)=a(X^3)+X b(X^3)+X² c(X^3), with X³=omega.
        def mul(x,y):
            a,b=x;c,d=y
            return a*c-b*d,a*d+b*c-b*d
        def cube(x):return mul(x,mul(x,x))
        a,b,c=[(x-z,y-z) for x,y,z in (f[::3],f[1::3],f[2::3])]
        f=tuple(map(sum,zip(cube(a),mul((0,1),cube(b)),mul((-1,-1),cube(c)),mul((0,-3),mul(a,mul(b,c))))))+(0,)
    a,b,c=f
    return (a-c)**2-(a-c)*(b-c)+(b-c)**2

@lru_cache(None)
def modulus(f):
    n=norm(f)
    if n==0:return 0
    for p in (2,3):
        while n%p==0:n//=p
    return 24*n

def dirs(t,p=3,v=None):
 if v is None:v=(0,)*len(t)
 groups=[]
 for j in range(len(t)):
    if j<2 or (t[j],v[j])!=(t[j-1],v[j-1]):groups.append(1)
    else:groups[-1]+=1
 for ls in product(*(cwr(range(p),size) for size in groups)):
    u=sum(ls,())
    if not any(u) and not any(v):continue
    yield tuple(a+3*b for a,b in zip(v,u)) if any(v) else u
def pair(t,w,n=3):
    f=[0]*n
    for e,i in zip(t,w):f[i]+=4*3**(e+6)
    g=f.copy()
    g[w[0]]+=2*3**(7+t[0])
    g[0]-=1458
    return tuple(f),tuple(g)
def canonical(f):
    r=len(f)//3
    # rotations correspond to multiplication by an odd order root
    # Subtract common residue on each coset of 3 or 9.
    m=[min(f[i::r]) for i in range(r)]
    a=tuple(j-m[i%r] for i,j in enumerate(f))
    # dividing a square when modulus may have common factors can invalidate
    # exclusion. Only use powers of 2 and 3, always units.
    for p in (4,9):
        while any(a) and all(j%p==0 for j in a):a=tuple(j//p for j in a)
    return min(a[j:]+a[:j] for j in range(len(f)))
def candidates(inc=None,idx=None):
    if inc is None:
        for i,t in enumerate(T):
            if idx is not None and i not in idx:continue
            for w in dirs(t):
                yield (i,*w),pair(t,w)
    else:
        for a in inc:
            i,*v=a
            if idx is not None and i not in idx:continue
            for w in dirs(T[i],3,tuple(v)):
                yield (i,*w),pair(T[i],w,9)
def prepare(inc=None,idx=None):
    polys={}
    todo=[]
    for a,(f,g) in candidates(inc,idx):
        t=[]
        for h in (f,g):
            h=canonical(h)
            if h not in polys:polys[h]=len(polys)
            t.append(polys[h])
        todo.append((a,*t))
    return polys,todo
def emit(polys,todo,fname):
    with open(fname,'w') as F:
        print(len(polys),len(todo),file=F)
        for f,i in polys.items():print(i,len(f),modulus(f),*f,file=F)
        for a,i,j in todo:print(*a,i,j,file=F)

if __name__=='__main__':
    n=int(sys.argv[1]);assert n in (3,9)
    inc=None if n==3 else [tuple(map(int,l.split()[:9])) for l in open('fail3') if l.strip()]
    if n==9:assert len(inc)==len(set(inc))==19
    polys,todo=prepare(inc)
    assert (len(polys),len(todo))==((32878,31122) if n==3 else (21195,24984))
    emit(polys,todo,f'phase{n}.in')
    print(n,len(polys),len(todo))
