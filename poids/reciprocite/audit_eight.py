"""Contrôle des transitions de direction, des résultants et des 72 cas longs.
N'utilise pas les scripts du calcul principal. Python 3.9+.
"""
import itertools as it
import sys
from pathlib import Path
from math import gcd
from fast import root, jac, direct

if not __debug__: raise RuntimeError('Assertions Python requises')
HERE=Path(__file__).resolve().parent
BASE=Path(sys.argv[1]) if len(sys.argv)>1 else HERE.parent/'eight'
FAMS=Path(sys.argv[2]) if len(sys.argv)>2 else HERE.parent/'eight_sieve'/'families.txt'
def rows(path):
    return [tuple(map(int,l.split())) for l in path.read_text().splitlines() if l.strip()]
T=sorted(rows(FAMS))
D=120*(5*7*11)**4
assert len(T)==len(set(T))==18 and all(len(t)==8 and max(map(abs,t))<=7 and min(t)>=-6 and t[0]<=4 and tuple(sorted(t[1:]))==t[1:] for t in T)
assert D==2636478075000
assert all(D%(3*k)==0 and (k%2==0 or D%(6*k)==0) and gcd(k,3)==1 for k in range(1,8000) if (D//3)%k==0)
assert [k for k in range(1,8000) if (D//3)%k==0]==[k for k in range(1,8000) if (8*5**5*7**4*11**3)%k==0]

def reduced(f):
    r=len(f)//3
    return tuple(f[i]-f[2*r+i%r] for i in range(2*r))
def shifts(f):
    return [reduced(f[j:]+f[:j]) for j in range(len(f))]
def determinant(f):
    n=len(f); d=2*(n//3)
    # Matrice des multiplications par F(Z), transposée.
    a=[list(reduced(f[-i:]+f[:-i])) for i in range(d)]
    previous=1
    for j in range(d-1):
        p=next((k for k in range(j,d) if a[k][j]),None)
        if p is None:return 0
        a[j],a[p]=a[p],a[j]
        for k in range(j+1,d):
            for l in range(j+1,d):
                q,b=divmod(a[k][l]*a[j][j]-a[k][j]*a[j][l],previous)
                assert b==0
                a[k][l]=q
        previous=a[j][j]
    return abs(a[-1][-1])
def expected_mod(f):
    m=determinant(f)
    if not m:return 0
    for p in (2,3):
        while m%p==0:m//=p
    return 24*m
def canoncheck(raw,f):
    # Le représentant brut doit être un décalage d'un multiple carré 2^2i 3^2j
    # du représentant utilisé dans le calcul, dans Z[Z]/Φ_n.
    r=reduced(raw)
    if not any(r):return not any(reduced(f))
    for p in (4,9):
        while all(v%p==0 for v in r):r=tuple(v//p for v in r)
    return r in shifts(f)
def expected(t,v,n):
    x=[0]*n
    for j in range(8):x[v[j]]+=54**2 * 3**t[j] if t[j]>=0 else 54**2//3**(-t[j])
    # R_L=(3^L-1)/2, 54² divisible par 2 et 3^6.
    y=x.copy()
    y[0]-=54**2//2
    z=t[0]+1
    y[v[0]]+=54**2//2 *3**z if z>=0 else (54**2//2)//3**(-z)
    return (x,y)
def tags(i,base,n):
    # On compare des multisets de couples (t_i, v_i), en conservant
    # la première position. Cela englobe les permutations licites.
    return (i,base[0],tuple(sorted(zip(T[i][1:],base[1:]))))
def expected_rows(n,bad):
    S=set()
    for i,*v in bad:
        for u in it.product(range(3),repeat=8):
            w=tuple(c+(n//3)*j for c,j in zip(v,u))
            if any(j%3 for j in w):S.add(tags(i,w,n))
    return S
def checkphase(n,bad):
    data=rows(BASE/f'phase{n}.in')
    (P,Q),data=data[0],data[1:]
    assert len(data)==P+Q
    for j,(num,size,modulus,*f) in enumerate(data[:P]):
        assert num==j and len(f)==size==n and expected_mod(f)==modulus
    poly=[tuple(line[3:]) for line in data[:P]]
    needed=expected_rows(n,bad)
    assert len(needed)==Q
    raw={}
    for line in data[P:]:
        assert len(line)==11
        i,*v=line[:9]
        assert all(0<=j<n for j in v)
        needed.remove(tags(i,v,n))
        raw[line[:9]]=set(line[9:])
        for r,j in zip(expected(T[i],v,n),line[9:]):
            assert 0<=j<P and canoncheck(r,poly[j])
    assert not needed
    fail=rows(BASE/f'fail{n}')
    for line in fail:
        assert len(line)==17
        assert set(line[9::4])==raw[line[:9]]
    missed=[l[:9] for l in fail]
    assert len(missed)==len(set(missed))
    print('Ordre',n,'familles de polynômes',P,'directions',Q,'dont reportées',len(missed),flush=True)
    return missed,poly,raw
def root_any(f,m):
    n=len(f)
    for i in range(1,n):
        if gcd(i,n)>1:continue
        z=root([f[(i*j)%n] for j in range(n)],m)
        if z is None:continue
        w=pow(z,pow(i,-1,n),m)
        assert (w**6+w**3+1)%m==0
        assert sum(v*w**j for j,v in enumerate(f))%m==0
        return w
    raise ValueError(f'no root {m} {f}')
def quick(poly,raw,miss):
    todo={}
    for idx in range(3):
        for j,M,per,*f in rows(BASE/f'big{idx}.in'):
            assert j not in todo and tuple(f)==poly[j] and expected_mod(f)==M and 0<per<10**9
            m=M//24
            assert 1<m<2**60 and gcd(m,6)==1
            root0=root_any(f,m)
            val=[]
            for k in range(18):
                if k%3==0:val.append(0);continue
                ref=3 if k%2 else 9
                u=m*((ref*pow(m,-1,24))%24)
                assert u%m==0 and u%24==ref
                s=direct(f,k,u)
                assert abs(s)==1
                val.append(s)
                for j0 in (0,1,7,17,60,99):
                    Y=pow(3,k*3**j0,M)
                    assert s*jac(1-Y*pow(root0,-k,m),m)==direct(f,k,Y)
            todo[j]=(m,per,pow(root0,-1,m),*val)
    assert all(raw[line].intersection(todo) for line in miss)
    assert all(any(j in raw[line] for line in miss) for j in todo)
    print('Polynômes longs',len(todo),'états',sum(row[1]+61 for row in todo.values()),flush=True)
    with (HERE/'quick.in').open('w') as F:
        print(len(todo),file=F)
        for j,row in sorted(todo.items(),key=lambda z:z[1][1]):
            print(j,*row,file=F)
if __name__=='__main__':
    bad,_,_=checkphase(3,[(i,)+(0,)*8 for i in range(18)])
    miss,poly,raw=checkphase(9,bad)
    quick(poly,raw,miss)
