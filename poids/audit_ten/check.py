"""Run from ten/ with python3 -B ../audit_ten/check.py. No long Jacobi scans."""
from math import gcd,prod
from collections import Counter
from itertools import groupby
def rows(f):
 for line in open(f):yield tuple(map(int,line.split()))
def table(f):
 it=rows(f);p,q=next(it)
 H=[next(it) for _ in range(p)]
 J=list(it);assert len(J)==q
 return H,J
def jac(a,m):
 s=1
 while m>1:
  a%=m
  if not a:return 0
  while not a%2:
   a//=2
   if m%8 in (3,5):s=-s
  if a%4==m%4==3:s=-s
  a,m=m,a
 return s
T=sorted(rows('ten.txt'))
assert T==sorted(rows('../ten_sieve/families.txt')) and len(T)==len(set(T))==70
def count(t,v):
 return 2*prod(1+len(list(g)) for _,g in groupby(zip(t[1:],v[1:])))
def coeff(t):
 s=max(0,-min(t));s+=s%2
 a=[2*3**(i+s) for i in t]
 return a,3**(1+t[0]+s),3**s
def odd(u):
 while u and u%2==0:u//=2
 return u
def norm2(x):
 m=odd(abs(x));s=1
 while m and not m%3:m//=3;s=-s
 return m,s
H,J=table('two.in')
assert len(J)==sum(count(t,[0]*10)-1 for t in T)
U={}
for row in J:
 i=row[0];v=row[1:11];t=T[i]
 assert any(v) and set(v)<={0,1} and list(zip(t[1:],v[1:]))==sorted(zip(t[1:],v[1:]))
 a,b,c=coeff(t);x=sum(z*(-1)**r for z,r in zip(a,v));y=x+b*(-1)**v[0]-c
 assert [H[k][:2] for k in row[11:]]==[norm2(x),norm2(y)]
 U[row[:11]]=row[11:]
assert len(U)==len(J)
F=list(rows('fail2'));S=[]
for r in F:
 assert sorted(U[r[:11]])==sorted([r[11],r[15]])
 if r[0]==69:
  pair=[H[k][:2] for k in U[r[:11]]];print('69',pair)
  S.append(pair[1])
assert sorted(S)==sorted([a[:2] for a in rows('spec.in')]+[(36767*2314199,1)])
print('order 2',len(J),len(F))
def canon(a,b):
 if a==b==0:return (0,0)
 for h in [2,9]:
  while a%h==b%h==0:a//=h;b//=h
 return max((a,b),(b,-a),(-a,-b),(-b,a))
K,L=table('norm4.in')
V={r[:11]:r[11:] for r in L}
P={r[:11] for r in F if r[0]!=69}
assert len(V)==len(L)==sum(count(T[r[0]],r[1:]) for r in P)
def check4(row,H):
 i=row[0];v=row[1:11];t=T[i]
 assert (i,*(u%2 for u in v)) in P and set(v)<={0,1,2,3}
 assert all(t[j]!=t[j-1] or (v[j-1]%2,v[j-1])<=(v[j]%2,v[j]) for j in range(2,10))
 a,b,c=coeff(t);x=sum(z*1j**r for z,r in zip(a,v));y=x+b*1j**v[0]-c
 assert max(a+[b,c])<2**45
 for z,k in zip([x,y],row[11:]):
  l,r=canon(int(z.real),int(z.imag))
  m,g,n,A,B,sp,sm=H[k]
  d=gcd(l,r)
  if not d:assert m==0;continue
  assert (A*d,B*d)==(l,r) and g==odd(d) and n==odd(A*A+B*B) and m==n*g
  assert (abs(A)+abs(B))*(n+1)<9*10**18 and m<10**18
def signs(H,Ys):
 for m,g,n,A,B,sp,sm in H:
  if not m:continue
  for Y in Ys:
   q=(Y**2+1)//2
   for h,s in [(B,sp),(-B,sm)]:
    assert jac(g*(A+h*Y),q)==s*jac(A+h*Y,n)*jac(2*(Y*Y+1),g),(m,g,n,A,B,sp,sm,Y,h)
for r in L:check4(r,K)
signs(K,[9,81,729])
F4=list(rows('fail4'));G={r[0] for r in F4 if r[13]!=-2 and r[17]!=-2}
for r in F4:assert sorted(V[r[:11]])==sorted([r[11],r[15]])
M,N=table('more4.in')
assert sorted(r[:11] for r in N)==sorted(r[:11] for r in F4 if r[0] not in G)
for r in N:assert sorted(M[k] for k in r[11:])==sorted(K[k] for k in V[r[:11]])
signs(M,[3**(2*i) for i in range(1,33)])
assert not list(rows('left4'))
print('order 4',len(L),len(F4),len(N),len(M))
from functools import lru_cache
X=2**72
def cycl(n):return X**2-X+1 if n==6 else X**4-X**2+1
def digits(x,n):
 x=(x+cycl(n)//2)%cycl(n)-cycl(n)//2
 a=[]
 for _ in range(2 if n==6 else 4):
  b=(x+X//2)%X-X//2
  a.append(b);x=(x-b)//X
 assert x==0
 return a
def det(M):
 if len(M)==1:return M[0][0]
 return sum((-1)**i*a*det([r[:i]+r[i+1:] for r in M[1:]]) for i,a in enumerate(M[0]))
@lru_cache(None)
def encoding(h):
 l,m,*a=h
 assert l in [3,4] and max(map(abs,a))<2**60
 n=6 if l==3 else 12
 f=sum(c*(-X if n==6 else X)**i for i,c in enumerate(a))
 N=det([digits(f*X**i,n) for i in range(2 if n==6 else 4)])
 N=odd(N)
 while N and N%3==0:N//=3
 assert m==24*N,(h,N)
 return {f*X**i%cycl(n) for i in range(n)}
@lru_cache(None)
def assign(u,v,last):
 if not v:return 1
 return sum(assign(u[1:],v[:j]+v[j+1:],z if len(u)>1 and u[0]==u[1] else -1)
       for j,z in enumerate(v) if z>=last and (not j or z!=v[j-1]))
C={r[:11] for r in rows('fail3')}
assert all(r[0] in G for r in C)
skip={28,30,32,50,51,52}
groups=lambda t:[(0,)]+[tuple(g) for _,g in groupby(range(1,10),lambda j:t[j])]
expected=0
for r in F4:
 for h in C:
  if r[0]==h[0] and r[0] not in skip:
   expected+=prod(assign(tuple(sorted(r[j+1] for j in g)),tuple(h[j+1] for j in g),-1) for g in groups(T[r[0]]))
H,J=table('mix.in')
D={r[:21]:r[21:] for r in J}
assert len(D)==len(J)==expected
W={r[:11] for r in F4}
seen=set()
for r in J:
 i=r[0];t=T[i];w=r[1:11];v=r[11:21]
 assert i not in skip and r[:11] in W
 assert (i,*(a for g in groups(t) for a in sorted(v[j] for j in g))) in C
 key=(i,w[0],v[0],tuple(sorted(zip(t[1:],w[1:],v[1:]))))
 assert key not in seen;seen.add(key)
 a,b,c=coeff(t)
 for n,ids in [(6,r[21:23]),(12,r[23:])]:
  roots=[X**next(j for j in range(n) if (j-u)%(n//3)==0 and (j-z)%3==0) for u,z in zip(w,v)]
  x=sum(h*z for h,z in zip(a,roots));y=x+b*roots[0]-c
  for f,k in zip([x,y],ids):
   v0=digits(f,n)
   for p in (2,9):
    while any(v0) and all(j%p==0 for j in v0):v0=[j//p for j in v0]
   assert sum(z*X**j for j,z in enumerate(v0))%cycl(n) in encoding(H[k])
print('mixed',len(J),len(H))
rect={}
for i,c,b,w,*h in rows('rect.in'):
 assert tuple(h)==H[i] and h[0]==4 and 0<=w<c and b>0 and not (b%2 or c%2 or w%2)
 m=h[1];z=pow(3,2048*729,m)
 assert pow(z,1<<c,m)==z and pow(z,3**b,m)==pow(z,1<<w,m)
 rect[i]=b*c
for r in rows('remain'):
 assert sorted(D[r[:21]])==sorted(r[21::3]) and set(r[21::3])&rect.keys()
log=[line.split() for line in open('rect_out')]
assert rect=={int(i):int(n) for _,i,n in log[:-1]}
print('rectangles',len(rect),sum(rect.values()),len(list(rows('remain'))))
