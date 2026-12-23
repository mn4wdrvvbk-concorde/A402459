"""Assignment at orders 3, 6, 9 and 18 for n a power of three."""
from math import isqrt
from itertools import product
assert __debug__
assert (3**9-1)//2==13*757 and (3**9+1)//4==7*19*37
assert all(all(p%d for d in range(2,isqrt(p)+1)) for p in (13,757,7,19,37))
assert 757%27==1
print('13|a 7|b 19|b 37|b x%9 lambda%27 (q-b/2)%27 suffix')
for i,j,k,l in product(range(2),repeat=4):
    a=13**i
    q=13**(1-i)
    B=7**j*19**k*37**l
    p=7**(1-j)*19**(1-k)*37**(1-l)
    x=(p*q-a*B)%9
    assert (x==0)==(i==j)
    if x==0:continue
    L=(p-a)%27
    H=(q-B)%27
    assert sorted([L%3,H%3])==[0,0]
    assert (0 in (L,H))==(k==l)
    assert (L%9==0)==(i==0)
    print(i,j,k,l,x,L,H,142 if k==l else 412)
