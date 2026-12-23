"""Tests de non-régression. La preuve se trouve dans A402459_Ordre4.md."""
from math import gcd
from random import Random

def jac(a,n):
    assert n>0 and n%2==1
    v=1;a%=n
    while a:
        t=(a&-a).bit_length()-1
        if t%2 and n%8 in (3,5): v=-v
        a>>=t
        if a%4==n%4==3:v=-v
        n,a=a,n%a
    return v if n==1 else 0

def odd(t):
    assert t>0
    return t//(t&-t)

def test(a,b,Y):
    assert Y%8==1 and Y>1
    M=(Y*Y+1)//2
    g=gcd(a,b)
    if not g:return 0
    A,B=a//g,b//g
    g0,n=odd(g),odd(A*A+B*B)
    if (A+B)%2: eps=jac(2,abs(A+B))
    else: eps= -1 if n%8==5 and (A+B)%4==2 else 1
    return jac(M,g0)*eps*jac(A+B*Y,n)

if __name__=='__main__':
    count=0
    z=Random(402459)
    for Y in range(9,201,8):
        for a in range(-72,73):
            for b in range(-72,73):
                assert test(a,b,Y)==jac(a+b*Y,(Y*Y+1)//2),(a,b,Y)
                count+=1
    for _ in range(5000):
        Y=8*z.getrandbits(256)+1
        a=z.getrandbits(120)*z.choice((-1,1))
        b=z.getrandbits(120)*z.choice((-1,1))
        assert test(a,b,Y)==jac(a+b*Y,(Y*Y+1)//2)
        count+=1
    print(count,'tests réussis')
