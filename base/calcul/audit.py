"""Audit indépendant des tables de zéros intérieurs de A402459.

Lancer dans le répertoire des tables : python3 -B audit.py [H=7].
Vérifie exhaustivité, polynômes à équivalence sûre près, modules et
rattachement des résidus. Ne certifie ni le crible antérieur (hH.txt),
ni les Jacobi et les journaux de rejet, qui doivent être rejoués.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, product
from math import gcd, comb, prod
import sys
import os

if not __debug__:
    raise RuntimeError("Les assertions Python doivent être activées")
H = int((sys.argv[1] if len(sys.argv)>1 else os.getenv('H','7')).split('=')[-1])
N = H+2

def rows(path):
    with open(path) as f:
        for line in f:
            if line.strip():
                yield tuple(map(int,line.split()))

T = list(rows(f'h{H}.txt'))
assert T and len(set(T))==len(T)
assert all(len(t)==N and t[0]%2 and t[1]%2==0 and
           t[2:]==tuple(sorted(t[2:])) and all(-60<=e<60 for e in t) for t in T)
assert len({tuple(e%120 for e in t) for t in T})==len(T)
groups = []
for t in T:
    starts=[0,1,2]+[j for j in range(3,N) if t[j]!=t[j-1]]+[N]
    groups.append(list(zip(starts,starts[1:])))
# Seuls les trous de même exposant signé sont interchangeables.
def key(i,v):
    assert 0<=i<len(T) and len(v)==N
    return (i,)+tuple(x for a,b in groups[i] for x in sorted(v[a:b]))

def population(i,v,p):
    # Un multiensemble de p couleurs pour chaque classe de coordonnées égales.
    return prod(comb(n+p-1,p-1) for a,b in groups[i]
                for n in Counter(v[a:b]).values())

# Calcul dans Z[Z]/Phi_n. Coefficients croissants, terme dominant omis.
phi={2:(1,), 3:(1,1), 4:(1,0), 6:(1,-1), 12:(1,0,-1,0)}
def shift(n,u):
    a=phi[n]
    return tuple(x-y*u[-1] for x,y in zip((0,)+u[:-1],a))

def orbit(n,u):
    for _ in range(n):
        yield u
        u=shift(n,u)

basis={n:tuple(orbit(n,(1,)+(0,)*(len(a)-1))) for n,a in phi.items()}

def det(A):
    if len(A)==1:return A[0][0]
    if len(A)==2:return A[0][0]*A[1][1]-A[0][1]*A[1][0]
    return sum((-1)**j*x*det([row[:j]+row[j+1:] for row in A[1:]])
               for j,x in enumerate(A[0]) if x)

def mod24(n,u):
    # Déterminant de la multiplication, sans la formule cubique ou quartique.
    A=list(orbit(n,u))[:len(u)]
    m=abs(det(A))
    if m:
        for p in (2,3):
            while m%p==0:m//=p
    return 24*m

def odd(a):
    assert a>0
    return a//(a & -a)

def decode(n,row,j):
    if n in (2,4):
        a,b=row
        assert abs(a)<10**9 and abs(b)<10**9 and (n==4 or b==0)
        u=(a,) if n==2 else (a,b)
        g=gcd(a,b)
        m=odd(g)*odd((a*a+b*b)//(g*g)) if g else 0
        assert m<10**18
    else:
        if n==3:
            label,d,m,*f=row
            assert label==j and d==len(f)==3
        else:
            d,m,*f=row
            assert len(f)==d and d in (3,4)
            n=6 if d==3 else 12
        assert max(map(abs,f))<2**55
        if n==3:u=(f[0]-f[2],f[1]-f[2])
        elif n==6:
            # La table est en omega = -Z, et Z²=Z-1.
            u=(f[0]-f[2],f[2]-f[1])
        else:u=tuple(f)
        assert mod24(n,u)==m,(n,u,m)
        if m>=10**18:m=0   # marqué non traité par le lecteur C++
    return n,u,m

def stripped(n,u):
    # 3² et 2² sont toujours des carrés unités. Hors ordre 3,
    # les dénominateurs sont 1 modulo 8, donc J(2,M)=1.
    if any(u):
        for p in ((4,9) if n==3 else (2,9)):
            while all(x%p==0 for x in u):
                u=tuple(x//p for x in u)
    return u

# Un même carré 4*3^h pour toutes les familles. Les différences de
# normalisation avec les générateurs sont des puissances paires de 3.
h=max(0,-min(map(min,T)))
h+=h%2
terms=[]
for t in T:
    terms.append(tuple(c*3**(e+h) for c,e in zip((2,-2)+(-4,)*H,t)))

def pair(i,v,n):
    x=[0]*len(phi[n])
    for c,e in zip(terms[i],v):
        for j,k in enumerate(basis[n][e%n]):x[j]+=c*k
    y=x.copy()
    for j,k in enumerate(basis[n][v[0]%n]):y[j]+=terms[i][0]*k
    y[0]-=2*3**h
    return tuple(x),tuple(y)

def checkpoly(tab,k,n,x):
    assert 0<=k<len(tab)
    order,u,m=tab[k]
    assert n==order
    # Une rotation multiplie par une puissance de Z. J(Z,M)=1 :
    # ordre impair, ou Z carré, ou Z=-1 avec M=1 mod 4,
    # ou Z²=-1 avec M=1 mod 8 (ordre 4).
    assert stripped(n,x) in orbit(n,stripped(n,u)),(n,k,x,u)

def report(path,length,mixed):
    output={}
    width=12 if mixed else 8
    for l in rows(path):
        assert len(l)==length+width
        tag=l[:length]
        assert tag not in output
        output[tag]=l[length:]
    return output

def checkreport(tab,ids,r,mixed):
    step=3 if mixed else 4
    assert sorted(ids)==sorted(r[::step])
    for j in range(0,len(r),step):
        k,m,status=r[j:j+3]
        assert tab[k][2]==m
        if mixed:
            assert status in (-1,0)
        else:
            miss=r[j+3]
            assert ((status==-2 and miss==0) or
                    (status==-1 and m>0 and miss>=(6 if tab[k][0]==3 else 11)))

def single(n,path,res,starts=None,recheck=None):
    data=rows(path)
    P,Q,*extra=next(data)
    assert extra==([] if n==3 else [N+1,n])
    tab=[decode(n,next(data),j) for j in range(P)]
    failures=report(res,N+1,False)
    seen=set()
    counts=Counter()
    for _ in range(Q):
        line=next(data)
        assert len(line)==N+3
        tag=line[:-2]
        i,v=tag[0],tag[1:]
        assert all(0<=a<n for a in v) and any(a%(2 if n==4 else n) for a in v)
        label=key(i,v)
        assert label not in seen
        seen.add(label)
        parent=key(i,tuple(a%2 for a in v)) if n==4 else (i,)
        counts[parent]+=1
        ids=line[-2:]
        xy=pair(i,v,n)
        if recheck is not None:
            # Les reports sont écrits après tri des deux identifiants
            # par le vérificateur. Le second passage peut les intervertir.
            assert all(0<=k<len(tab) for k in ids)
            if stripped(n,xy[0]) not in orbit(n,stripped(n,tab[ids[0]][1])):
                xy=xy[::-1]
        for k,x in zip(ids,xy):checkpoly(tab,k,n,x)
        if tag in failures:checkreport(tab,ids,failures[tag],False)
    assert next(data,None) is None
    if recheck is not None:
        assert seen==recheck
    elif n==4:
        assert counts=={p:population(p[0],p[1:],2) for p in starts}
    else:
        assert counts=={(i,):population(i,(0,)*N,n)-1 for i in range(len(T))}
    result={key(r[0],r[1:]):v for r,v in failures.items()}
    assert len(result)==len(failures) and result.keys()<=seen
    print(path,P,'formes,',Q,'directions,',len(result),'reports',flush=True)
    return result

@lru_cache(None)
def align(a,b):
    # Contingences possibles de deux multisets. Remplir les groupes de
    # valeurs binaires égales en ordre ternaire croissant dans chaque groupe.
    c=Counter(b)
    ans=[]
    def visit(j,out):
        if j==len(a):
            ans.append(tuple(zip(a,out)))
            return
        for z in range(3):
            if c[z]==0 or (j and a[j-1]==a[j] and z<out[-1]):continue
            c[z]-=1
            visit(j+1,out+(z,))
            c[z]+=1
    visit(0,())
    return ans

def allpairs(B,V):
    out=set()
    for b in B:
        i=b[0]
        for v in V:
            if v[0]!=i:continue
            opts=[align(b[a+1:d+1],v[a+1:d+1]) for a,d in groups[i]]
            for blocks in product(*opts):out.add((i,)+sum(blocks,()))
    return out

def projection(r):
    return key(r[0],tuple(v for w,v in r[1:]))

def mixed(path,res,expected):
    data=rows(path)
    P,Q,length=next(data)
    assert length==1+2*N
    tab=[decode(12,next(data),j) for j in range(P)]
    reports=report(res,length,True)
    seen=set()
    left=set()
    for _ in range(Q):
        line=next(data)
        assert len(line)==length+4
        tag,ids=line[:length],line[length:]
        i,w,v=tag[0],tag[1:N+1],tag[N+1:]
        assert all(0<=a<4 for a in w) and all(0<=a<3 for a in v)
        label=key(i,tuple(zip(w,v)))
        assert label in expected and label not in seen
        seen.add(label)
        # Reconstituer les exposants par recherche exhaustive modulo 12.
        e=tuple(next(t for t in range(12) if t%4==a and t%3==b)
                for a,b in zip(w,v))
        for n,start in ((6,0),(12,2)):
            for k,x in zip(ids[start:start+2],pair(i,e,n)):
                checkpoly(tab,k,n,x)
        if tag in reports:
            checkreport(tab,ids,reports[tag],True)
            left.add(label)
    assert next(data,None) is None and len(left)==len(reports)
    assert seen==expected,(len(seen),len(expected),len(expected-seen))
    print(path,P,'formes,',Q,'alignements,',len(left),'reports',flush=True)
    return left

def failed(r):
    return r[2]==r[6]==-1

print('Familles',len(T),'trous',H,flush=True)
U=single(2,f'p{H}_2.in',f'f{H}_2')
if H==9:
    assert len(T)==114 and len(U)==1044 and len({k[0] for k in U})==102
    print('Contrôle structurel terminé pour l’ordre 2.')
    sys.exit(0)
assert H==7 and len(T)==40
W=single(4,f'p{H}_4.in',f'f{H}_4',starts=U)
B={k for k,r in W.items() if failed(r)}
R=single(4,f'more{H}_4.in',f'rest{H}_4',recheck=W.keys()-B)
B.update(R)
V=single(3,f'p{H}_3.in',f'f{H}_3')
A=allpairs(B,V)
rem=mixed(f'mix{H}.in',f'rem{H}',A)
needed={projection(a) for a in rem}
targets=needed | {k for k,r in V.items() if failed(r)}
bad=single(3,f'proof{H}.in',f'proof{H}.left',recheck=targets)
last={a for a in A if projection(a) in bad}
assert {a for a in rem if projection(a) in bad}<=last
print('Alignements encore nécessaires',len(rem & last),flush=True)
assert not mixed('lastmix.in','lastmix.left',last)
print('Contrôle structurel terminé, sous réserve des rejets numériques.')
