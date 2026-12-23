"""Odd exceptional carry, direct finite check. Run with Python >= 3.9."""
assert __debug__
def legal(v):
 if v<0:return False
 while v:
  v,b=divmod(v,3)
  if b==2:return False
 return True
def finite(r,k,i):
 R=3**r; B=3**k; M=B//3**i; Z=3*R*B
 cap=9*M*M//(32*Z)
 F=3*M-8*R-1
 U=[0];t=1
 while t<=cap and U:
  T=3*t; inv=pow(16,-1,T)
  U=[x for u in U for x in (u,u+t) if (F-2*x)%3 and (F-2*x)**2*inv%T<2*t]
  t=T
 for v in U:
  if v>cap or (F-2*v)%4:continue
  d=(F-2*v)//4
  l,b=divmod(d*d,Z)
  if d>0 and d%2 and legal(b) and legal(l-2*v-8*R-1):
   t=3**(r+2+2*k)
   A=2*(t+2*Z+d)**2+3*t*t
   print('mod5',r,k,i,v,d,A%5,flush=True)
   assert A%5==0
 return len(U)
for q in range(5,33):
 for i in range(1,(q-4)//2+1):
  last=max(5,(q-3*i)//2)
  print(q,i,last,sum(finite(r,2*r+q,i) for r in range(last+1)),flush=True)
