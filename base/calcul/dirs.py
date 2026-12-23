"""Generate the ternary directions for the interior zero positions. Standard Python 3.9+."""
from itertools import product,combinations_with_replacement as cwr
from pathlib import Path
from functools import lru_cache
import sys
if not __debug__:raise RuntimeError('Assertions required')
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
    if j<3 or (t[j],v[j])!=(t[j-1],v[j-1]):groups.append(1)
    else:groups[-1]+=1
 for ls in product(*(cwr(range(p),size) for size in groups)):
    u=sum(ls,())
    if not any(u) and not any(v):continue
    yield tuple(a+3*b for a,b in zip(v,u)) if any(v) else u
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
def emit(polys,todo,fname):
    with open(fname,'w') as F:
        print(len(polys),len(todo),file=F)
        for f,i in polys.items():print(i,len(f),modulus(f),*f,file=F)
        for a,i,j in todo:print(*a,i,j,file=F)

def pair(t,w,n):
    h=max(-min(t),0);h+=h%2
    a=[0]*n
    for j,(e,v) in enumerate(zip(t,w)):
        a[v]+=(2 if j==0 else -2 if j==1 else -4)*3**(e+h)
    b=a.copy();b[w[0]]+=2*3**(t[0]+h);b[0]-=2*3**h
    return tuple(a),tuple(b)
def cases(H,n,idx=None):
    T=[tuple(map(int,s.split())) for s in open(f'h{H}.txt')]
    if n==3:q=[(j,(0,)*(H+2)) for j in range(len(T))]
    else:q=[(u[0],u[1:H+3]) for u in (tuple(map(int,s.split())) for s in open(f'f{H}_3'))]
    for j,v in q:
        if idx is not None and j not in idx:continue
        for w in dirs(T[j],3,v):
            yield (j,*w),pair(T[j],w,n)
def generate(H,n,path,idx=None):
    polys={};todo=[]
    for a,P in cases(H,n,idx):
        r=[]
        for f in P:
            g=canonical(f)
            r.append(polys.setdefault(g,len(polys)))
        todo.append((a,*r))
    print(path,len(polys),len(todo))
    emit(polys,todo,path)
if __name__=='__main__':
    H,n=map(int,sys.argv[1:3])
    generate(H,n,f'p{H}_{n}.in')
