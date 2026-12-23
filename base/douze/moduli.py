"""Generate candidate divisors for Jacobi tests. Primality is never used."""
from functools import lru_cache
from math import prod
from sys import argv
def divisors(n):return [d for d in range(1,n+1) if n%d==0]
@lru_cache(None)
def cycl(n):return (3**n-1)//prod(cycl(i) for i in divisors(n)[:-1])
def qs(n):
 m=cycl(n)
 for p in divisors(n):
  while p>1 and not m%p:m//=p
 for i in range(1,20_000_000//n+1):
  p=n*i+1
  if p%2 and not m%p:
   yield p
   while not m%p:m//=p
  if p*p>m:break
 if m>1:yield m
d=240
for u in map(int,argv[1:]):
 assert u%d==0
 q=sorted({q for i in divisors(u) if d%i for q in qs(i) if q.bit_length()<=1024})
 assert all(pow(3,u,k)==1 for k in q)
 print(d,u,*q,flush=True)
 d=u
