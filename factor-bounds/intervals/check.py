"""Small carries at odd and even lengths. Exact integer intervals."""
from math import isqrt, prod
from pathlib import Path
if not __debug__: raise RuntimeError("Enable Python assertions")
def test(L,F,k):
 T=3**(L//2)
 M=(3**L-1)//2
 assert M%prod(F)==0
 odd=L%2
 U=isqrt(k*T-1)
 z=isqrt((5 if odd else 1)*T*T//2)
 centers=(z-T,z+T) if odd else (T-z,T+z)
 w=3*U+2
 stack=[(0,1,1)]
 visits=trials=0
 while stack:
  j,a,b=stack.pop()
  visits+=1
  d=max(a,b)
  center=centers[int(b>a)]
  lo=(center-w+d-1)//d
  hi=(center+w)//d
  if hi-lo<(5000 if L==1528 else 10):
   for m in range(max(1,lo),hi+1):
    trials+=1
    v=m*d
    if M%v:continue
    s,t=sorted((v,M//v))
    if (t-s)%2:continue
    x=(t-s)//2
    y=(s+t)//2
    u=x-T if odd else T-y
    assert u<0 or u>U or x*x<3**(L-1) or x*x>=3**L,(L,x,y,u)
  elif j==len(F) or visits>200000:
   return False,visits,trials
  else:
   stack.extend([(j+1,a*F[j],b),(j+1,a,b*F[j])])
 return True,visits,trials

if __name__=='__main__':
 for line in Path('data.txt').read_text().splitlines():
  L,*F=map(int,line.split())
  for k in [3**40,3**30,3**21,3**18,3**16,3**14,81,20,1]:
   ok,v,t=test(L,F,k)
   if ok:break
  print(L,k if ok else 0,v,t)
