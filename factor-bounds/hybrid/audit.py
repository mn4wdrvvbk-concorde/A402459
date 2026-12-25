from launch import *
from prime import lift
from math import isqrt, gcd
from collections import Counter
if not __debug__: raise RuntimeError("Enable assertions")
sizes={}
heights={}
def check(n,lim,i,m,b=None):
 boosted=b is None
 path=Path(f'{n}.log')
 if not path.exists():return False
 rows=path.read_text().splitlines()
 expected=list(setup(n,lim))
 assert 0<len(rows)<=len(expected)
 counts=Counter()
 tot=[0]*5
 R=1<<(4*n+256);alpha=isqrt(18*R*R)//2
 for j,((J,w),s) in enumerate(zip(expected,rows)):
  idx,f,N,I,d,r,p,q,P,Q,a,c,L,H,*data=map(int,s.split())
  assert (idx,f,N,I)==(j,lim,n,i)
  assert i>=10 and i<=65 and m<=d<=80 and r==(n+1)//2+1-i-d and r>=10
  assert n//2-d>=15 and (n+1)//2+1-2*d>=10
  assert 100*3**i<2**127 and 3000*3**d<2**191 and 3**d<2**128
  assert (max(d,i)+1)*2**40*118098<2**64
  assert abs(p*Q-q*P)==1 and 0<q<=Q
  assert sizes.setdefault(i,L)==L and heights.setdefault((n%2,d),H)==H
  assert 0<L<10**8 and H>0 and H*L<2**63
  G=1
  if boosted:
   assert all(n%z for z in range(2,isqrt(n)+1))
   v=lift(n,J,w)
   assert v%J==w and v%(4*n)==0 and gcd(4*n,J)==1
   J*=2*n;G=4*n*n
   lam=(3*v//2)%J-J
  else:lam=(3*w*pow(2,-1,J))%J-J
  scale=2**40
  for u,v,rad in [(p,q,a),(P,Q,c)]:
   err=abs(u*R*J-v*G*(alpha-lam*R))+v*G
   assert rad==scale*54*v//(100*3**(i+d)*J)+scale*err*(3**r+8)//(4*R*J*G)+500
   assert 500<=rad<scale//4
   assert v<3**(i+d)*J
  assert len(data)==5 and data==sorted(data,reverse=True) and data[-2:]==[0,0]
  counts[d]+=1
  tot=[x+y for x,y in zip(tot,data)]
 print(2*n,len(rows),len(expected),sorted(counts.items()),*tot)
 return len(rows)==len(expected)
if __name__=='__main__':
 status=[]
 for path in ('jobs.txt','boost.txt'):
  for s in Path(path).read_text().splitlines():
   status.append(check(*map(int,s.split())))
 if '--partial' not in sys.argv:assert all(status) and len(status)==13
