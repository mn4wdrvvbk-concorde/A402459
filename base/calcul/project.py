from math import isqrt
from fractions import Fraction as F
import sys
n=int(sys.argv[1])
d=int(sys.argv[2])
def project(s):
 a,b,*c=((int(i)+60)%120-60 for i in s.split())
 return (a,b,*sorted(c))
def square(t):
 return t>=0 and isqrt(t.numerator)**2==t.numerator and isqrt(t.denominator)**2==t.denominator
def good(t):
 a,b,*c=t
 x=(F(3)**a-F(3)**b)/2-sum(F(3)**i for i in c)
 y=x+(F(3)**a-1)/2
 return square(x) and square(y)
T=sorted({project(s) for s in open(f'r{n}_{d}.txt')})
print(d,len(T),sum(map(good,T)),sorted(set(t[0] for t in T)))
with open(f'h{n}.txt','w') as f:
 for t in T:print(*t,file=f)
