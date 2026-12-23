from itertools import combinations_with_replacement as cwr,product
from math import gcd,lcm,comb,prod
from collections import Counter
import sys
T=sorted(tuple(map(int,s.split())) for s in open('ten.txt'))
def dirs(t,p=2,v=None):
 if v is None:v=(0,)*len(t)
 groups=[]
 for j in range(len(t)):
    if j<2 or (t[j],v[j])!=(t[j-1],v[j-1]):groups.append(1)
    else:groups[-1]+=1
 for ls in product(*(cwr(range(p),size) for size in groups)):
    u=sum(ls,())
    if not any(u) and not any(v):continue
    yield tuple(a+2*b for a,b in zip(v,u)) if any(v) else u
def pair(t,w,n=2):
    m=abs(min(0,min(t)));m+=m%2
    f=[0]*n
    for v,z in zip(t,w):f[z]+=2*3**(v+m)
    g=f.copy()
    g[w[0]]+=3**(1+t[0]+m);g[0]-=3**m
    r=n//2
    return tuple(tuple(h[i]-h[i+r] for i in range(r)) for h in (f,g))
def pr(n):
 if not n:return 0,1
 s=abs(n);sg=1
 while s%2==0:s//=2
 while s%3==0:s//=3;sg=-sg
 return s,sg
def emit2():
 H={};J=[]
 for i,t in enumerate(T):
    for w in dirs(t):
        ab=[]
        for (f,) in pair(t,w):
            k=pr(f)
            if k not in H:H[k]=len(H)
            ab.append(H[k])
        J.append((i,*w,*ab))
 print(len(H),len(J))
 for u,s in H:print(u,s)
 for row in J:print(*row)
if __name__=='__main__':emit2()
