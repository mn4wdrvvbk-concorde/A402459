"""Check which projections consist solely of genuine rational square pairs."""
from fractions import Fraction
from math import isqrt
from sys import argv
def square(t):
 return t>=0 and all(isqrt(x)**2==x for x in (t.numerator,t.denominator))
def valid(t):
 a=sum(Fraction(3)**e for e in t)
 return square(a) and square(a+(Fraction(3)**(t[0]+1)-1)/2)
def project(t,d):
 a=[(e+d//2-1)%d-d//2+1 for e in t]
 return (a[0],*sorted(a[1:]))
if __name__=='__main__':
 n=int(argv[1])
 rows=[tuple(map(int,l.split())) for l in open('t%d.txt'%n)]
 assert len(rows)==len(set(rows)) and all(len(r)==12 for r in rows)
 for d in sorted({60,120,240,360,720,1080,2160,n//8,n//4,n//3,n//2,n}):
  if n%d:continue
  T=sorted({project(r,d) for r in rows})
  ok=sum(valid(r) for r in T)
  print('projection',d,'rows',len(T),'rational',ok,flush=True)
  if ok==len(T):
   with open('families%d.txt'%d,'w') as f:
    for row in T:print(*row,file=f)
