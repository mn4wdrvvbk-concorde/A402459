"""Cross-check both phase radii and all coverage claims with exact integers."""
from math import gcd,isqrt
from pathlib import Path
import dual,extra
from functools import lru_cache
import sys
assert __debug__
def digits(x,bad,k):
 for i in range(k):
  if x%3==bad:return False
  x//=3
 return True
@lru_cache(None)
def low(odd,c,i):
 assert i>=6
 j=6
 D=729
 vals={v for v in range(D) if digits(2*v+(c if odd else -c-1),2,j) and digits(v*v,2 if odd else 0,j) and (not odd or (v%3==0 and v%(9 if c<9 else 27)!=0))}
 roots={v:[x for x in range(D if odd else D//3) if (2*x*x-2*v*v+(1 if odd else -1))%D==0] for v in vals}
 assert all(all(x%3 if odd else x%9 and not x%3 for x in xs) and len(xs) in (0,2) for xs in roots.values())
 vals=[v for v in vals if roots[v]]
 for l in range(6,i):
  vals=[a for v in vals for a in (v,v+D,v+2*D) if (2*a+(c if odd else -c-1))//D%3!=2 and a*a//D%3!=(2 if odd else 0)]
  D*=3
 if odd:vals=[v for v in vals if v*v//D%3!=2]
 return 2*len(vals)
@lru_cache(None)
def top(odd,c,parity,m):
 fac=9*3**parity
 B=1
 pq=[(0,c),(1,c)]
 for j in range(m):
  B*=3
  def ok(p,q):
   d=4*B*q-fac*p*p
   if odd:return 500*d>=-1000*B-fac*p and 4*d<fac*(4*p+1)
   return d>-4*B and 500*d<fac*(501*p+126)-998*B
  pq=[(p,q) for a,b in pq for p in (3*a,3*a+1) for q in (3*b+1-int(odd),3*b+2-int(odd)) if ok(p,q)]
 return len(pq)
def audit(path,start,end,cs,odd):
 more=min(cs)>4
 params=extra.params if more else dual.params
 rows=Path(path).read_text().splitlines()
 expected=[(c,n) for n in range(start,end+1) for c in cs if params(odd,n,c)]
 assert len(rows)==len(expected), (len(rows),len(expected),start,end)
 counts=[0]*6
 high={}
 lows={}
 for st,(c0,n0) in zip(rows,expected):
  c,n,i,m,r,q,t,z,w,l,u,a,b,g,y=map(int,st.split())
  assert (c,n)==(c0,n0) and (i,m)==params(odd,n,c)
  assert i>=6 and i<=60 and m<=66 and r>=0 and n-m>=7 and (n+1)//2+1-m>=9
  assert r==(n+1)//2+1-m-i and q!=z
  for den,rad in ((q,t),(z,w)):
   factor=5 if odd else 1
   num=isqrt(2*den*den//factor)
   num=min([num,num+1],key=lambda v:abs(factor*v*v-2*den*den))
   assert gcd(num,den)==1 and den%3 and den>3**r+int(odd)
   assert abs(factor*num*num-2*den*den)*den < factor*num+(3 if odd else 1)*den
   assert rad==(1<<64)*(2 if more else 1)*(24 if odd else 96)*den//3**(i+m)+(1<<64)*(1 if odd else 3)*3**r//den+20
   assert rad<2**63
  assert l>0 and l<20_000_000 and 0<=y<=g<=b<=a<=l*u<2**63 and g==0
  assert high.setdefault((c,n%2,m),u)==u
  assert lows.setdefault((c,i),l)==l
  if i<=27:assert low(odd,c,i)==l
  if m<=26:assert top(odd,c,n%2,m)==u
  if i==7:assert u==0
  counts=[x+y for x,y in zip(counts,[l,u,a,b,g,y])]
 for c in cs:
  for par in (0,1):
   if not more and any(params(odd,n,c)==None for n in range(start+par-(start%2),end+1,2)):
    assert high[(c,par,35)]==0
 print(path,len(rows),counts)
if __name__=='__main__':
 for path,start,end,cs,odd in [('d0.log',81,450,[0],False),('dpos.log',81,440,[1,2,3,4],False),('d34.log',80,360,[3,4],True),('extra_odd.log',81,360,[7,9,12,13,15],True),('extra_even.log',81,440,[8,12],False)]:
  if '--partial' in sys.argv:
   import tempfile
   lines=Path(path).read_text().splitlines()
   end=int(lines[-1].split()[1])-1
   f=tempfile.NamedTemporaryFile(mode='w')
   f.write(chr(10).join(r for r in lines if int(r.split()[1])<=end))
   f.flush()
   path=f.name
  audit(path,start,end,cs,odd)
