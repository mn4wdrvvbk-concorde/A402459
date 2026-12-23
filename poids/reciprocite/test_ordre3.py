from fast import jac
from math import gcd

def reduced(t,M,N):
    w,sign=t,1
    if t%4==0:return jac(t,N)
    if t%2==0:
        w=t//2
        sign=jac(2,M)*jac(2,N)
    if ((M+N-2)//2)%2 and ((w-1)//2)%2:sign=-sign
    return sign*jac(t,N)

def test(A,B,U,r):
    g=gcd(A,B)
    M=U*U+U+1 if r==0 else 1+3*U*U+r*3*U
    V=U if r==0 else -3*U*U
    truth=jac(A+B*V,M)
    if not g:return truth==jac(0,M)
    a,b=A//g,B//g
    N=a*a-a*b+b*b
    if not r:t=a+b*U
    else:
        t=a+b+r*3*b*U
        if (a+b)%3:
            N*=3
        else:
            t//=3
            N//=3
            g*=3
    return truth==jac(g,M)*reduced(t,M,N)

if __name__=='__main__':
    count=0
    for A in range(-48,49):
        for B in range(-48,49):
            for U in range(1,32,2):
                for r in (-1,0,1):
                    assert test(A,B,U,r),(A,B,U,r)
                    count+=1
    print(count,'tests réussis')
