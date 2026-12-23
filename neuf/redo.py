from math import gcd
import sys
src=open('four.in');p,q,r,n=map(int,next(src).split())
forms=[tuple(map(int,next(src).split())) for _ in range(p)]
a=[list(map(int,l.split())) for l in open('f9_4') if int(l.split()[0]) in set(map(int,sys.argv[1:])) and -2 in (int(l.split()[14]),int(l.split()[18]))]
ids=sorted(set(x[j] for x in a for j in (12,16)))
idx={j:i for i,j in enumerate(ids)}
print(len(ids),len(a))
for i in ids:
 u,v=forms[i];g=gcd(u,v)
 s=(u*u+v*v)//g if g else 0
 while s and s%2==0:s//=2
 print(u,v,s)
for t in a:print(*t[:12],idx[t[12]],idx[t[16]])
