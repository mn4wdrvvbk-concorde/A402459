"""Generate exact progressions to test for three even lengths."""
from math import prod,isqrt
from pathlib import Path
if not __debug__: raise RuntimeError("Enable Python assertions")
def rows(L,F,K):
 T=3**(L//2);M=(T*T-1)//2
 assert M%prod(F)==0
 y=T-isqrt(K*T-1)
 x=isqrt(y*y-M)
 z=isqrt(T*T-M)
 assert y>x>0
 s=(T-z-1,y-x)
 t=(y+x,T+z)
 stack=[(0,1,1)]
 while stack:
  j,a,b=stack.pop()
  def interval(pair,d):
   lo,hi=pair
   if d%2:d*=2
   m=(lo+d-1)//d
   return (hi//d-m+1,d*m,d)
  count,start,step=min(interval(s,a),interval(t,b))
  if count<=2 or j==len(F):
   assert count>=0 and 0<start and 0<step and count<2**32
   if count:yield L,start,step,count
  else:
   stack.extend([(j+1,a*F[j],b),(j+1,a,b*F[j])])
if __name__=='__main__':
 for line in Path('data.txt').read_text().splitlines():
  L,*F=map(int,line.split())
  if L in (1424,1528,1588):
   for r in rows(L,F,3**40):print(*r)
