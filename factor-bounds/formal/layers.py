"""Finite witness check. No assumption that the supplied divisors are prime."""
from itertools import product
from math import prod
assert __debug__
def D(j):return (9**(3**j)-1)//8
def layer(j):
 z=9**(3**(j-1))
 return z*z+z+1
def check(j):
 d=3**j
 w=[0,13,37,109,1297,70957,2917][j]
 assert layer(j)%w==0 and w%(3*d)==1+d
 assert layer(j)%(3*d)==1 and (layer(j)//w)%(3*d)==1+2*d
 return (1,w,layer(j)//w)
choices=[check(i) for i in range(1,7)]
for j in range(1,7):
 M=3**(j+1)
 residues=set()
 images=set()
 for divs in product(*choices[:j]):
  a=prod(divs)
  b,r=divmod(D(j),a)
  assert r==0
  residues.add(a%M)
  if (a-b)%9:images.add((-a-b)%(3*M))
 assert residues==set(range(1,M,3))
 assert images==set(range(7,3*M,27))
 print(j,3**j,len(residues),len(images))
