"""Recompute the sign assignments, arithmetic and tree counts wherever practical."""
from launch import jobs,data,Path
import sys
from math import gcd,isqrt,prod
assert __debug__
sys.path.insert(0,str(Path('../../small-carries/center').resolve()))
from residue import check,top
from audit import low
scale=1<<64
def checkphase(row,grid,J,W=0,X=1,periodic=False):
 c,n,i,m,r,q,t,z,w,l,u,a,b,g,y=row
 h=(n+1)//2
 assert r==h+1-m-i and h+1-m>=80 and 300<=n<=500
 assert 6<=i<=42 and 10<=m<=68 and r>=0
 V=3**r
 assert q!=z
 pr=4*n+256
 R=1<<pr
 rt=isqrt(2*R*R//5)
 if periodic:
  num=X*(rt+W*R)
 else:
  num=rt+(J-W)*R
 den=R*J
 for d,rad in ((q,t),(z,w)):
  p=(num*d+den//2)//den
  assert d*X>V+1 and d<3**(i+m)*J and gcd(p,d)==1
  assert 0<rad<scale>>(grid+1)
  expected=scale*d//((20 if periodic else 1)*3**(m+i)*J)+scale*V*(abs(num*d-p*den)+d*X)//(den*X)+20
  assert rad==expected,(n,rad,expected)
 assert 0<=y<=g<=b<=a<=l*u<2**63 and g==0
 assert 0<l<20_000_000 and u>=0
 key=c,n%2,i
 assert lows.setdefault(key,l)==l
 assert highs.setdefault((c,n%2,m),u)==u
 if i<=21:assert low(True,c,i)==l
 if m<=25:assert top(True,c,n%2,m)==u

def audit(L):
 rows=[list(map(int,s.split())) for s in Path(str(L)+'.log').read_text().splitlines()]
 if L==857:
  assert len(rows)==2 and all(857%p for p in range(2,30))
  for c,row in zip([3,4],rows):
   assert row[:4]==[c,428,41,68]
   checkphase(row,11,1714,0,3428,True)
 elif L==899:
  from run899 import cases
  tasks=list(cases())
  assert len(rows)==len(tasks)
  for line,(mask,c,J,W,X,Y) in zip(rows,tasks):
   assert line[:4]==[mask,c,449,34] and line[4]>=50
   assert gcd(((3**899-1)//2)//J,J)==1 and gcd(J,899)==1
   assert all(p in primes for p in data[899] if J%p==0)
   checkphase(line[1:],10,1798*J,1798*J-W,3596,True)
 else:
  count=rows[0][0]
  factors=data[L][:count]
  assert all(p in primes for p in factors)
  tasks=list(jobs(L,count))
  assert len(rows)==len(tasks)
  for line,(mask,grid,n,i,m,c,J,W) in zip(rows,tasks):
   for j,p in enumerate(factors):
    assert (W-(-1)**((mask>>(count-j-1))&1))%p==0
   assert line[:6]==[count,mask,grid,c,n,i] and line[6]>=m
   checkphase(line[3:],grid,J,W)
 print(L,len(rows),*[sum(r[-k] for r in rows) for k in (4,3,2,1)])
if __name__=='__main__':
 check()
 primes=set(map(int,Path('../intervals/primes.txt').read_text().split()))
 assert int(Path('../intervals/primes.log').read_text().split()[-1])==len(primes)
 lows={}
 highs={}
 for f in ('d34.log','extra_odd.log'):
  for line in (Path(sys.path[0])/f).read_text().splitlines():
   c,n,i,m,r,q,t,z,w,l,u,*rest=map(int,line.split())
   lows[c,n%2,i]=l
   highs[c,n%2,m]=u
 holes=[L for L,k,*_ in (map(int,line.split()) for line in Path('../intervals/check.log').read_text().splitlines()) if L%2 and L>=769 and k<20]
 for L in (map(int,sys.argv[1:]) if len(sys.argv)>1 else holes):audit(L)
 if len(sys.argv)==1:
  combined={int(p.stem) for parent in (Path('.'),Path('../odd')) for p in parent.glob('[0-9][0-9][0-9].log') if 723<=int(p.stem)<=899 and int(p.stem)%2}
  intervals={L for L,k,*_ in (map(int,s.split()) for s in Path('../intervals/check.log').read_text().splitlines()) if k>=20 and L%2 and 723<=L<=899}
  assert combined|intervals==set(range(723,900,2)) and not combined&intervals
  print('Odd coverage 723 through 899, trees',len(combined),'intervals',len(intervals),'total',len(combined|intervals))
