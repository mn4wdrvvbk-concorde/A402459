from pathlib import Path
from math import prod
from collections import Counter
from more import rows
if not __debug__: raise RuntimeError("Enable assertions")
prime=set(map(int,Path('primes.txt').read_text().split()))
assert len(prime)==5439
log=Path('primes.log').read_text().split()
assert list(map(int,log))==list(range(25,len(prime),25))+[len(prime)]
actual={}
for name,expected in [('earlier.txt',list(range(2,631))),('data.txt',list(range(632,1801,2))+list(range(631,901,2)))]:
 data=[list(map(int,s.split())) for s in Path(name).read_text().splitlines()]
 assert [r[0] for r in data]==expected
 for L,*F in data:
  assert set(F)<=prime and (3**L-1)%(2*prod(F))==0
  if L<=630:assert 2*prod(F)==3**L-1
  if L in (1424,1528,1588):
   expectedrows=list(rows(L,F,3**40))
   actual[L]=(len(expectedrows),sum(row[-1] for row in expectedrows))
logged=[list(map(int,row.split())) for row in Path('more.log').read_text().splitlines()]
assert [r[0] for r in logged]==list(actual)
for L,vis,total,suff,hits in logged:
 assert (vis,total)==actual[L] and total>=suff>=hits==0
print('Progression totals checked',actual)
from math import isqrt
for L in actual:
 n=L//2
 T=3**n
 assert n%2==0
 B=3**((n+40)//2)
 K=9*B*B//(4*T)
 assert B*B==3**40*T
 assert (3*B-1)//2<2*B-K and 2*isqrt(K*T-1)<3*B<=T
print('Three gap extensions checked to',K,'exclusive')
