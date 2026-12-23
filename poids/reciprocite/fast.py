"""Contrôle d'un raccourci de réciprocité cyclotomique, sans utiliser de décomposition en facteurs premiers."""
from math import gcd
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
def trim(x,m):
    x=[j%m for j in x]
    while x and not x[-1]: x.pop()
    return x
def root(f,m):
    n=len(f);r=n//3
    a=[int(j%r==0) for j in range(2*r+1)]
    b=trim(f,m)
    while b:
        if gcd(b[-1],m)!=1:return None
        b=trim([j*pow(b[-1],-1,m) for j in b],m)
        while len(a)>=len(b):
            k=len(a)-len(b)
            a=trim([v-(a[-1]*b[j-k] if j>=k else 0) for j,v in enumerate(a)],m)
        a,b=b,a
    if len(a)!=2:return None
    t=(-a[0])%m
    assert (t**(2*r)+t**r+1)%m==0
    assert sum(v*t**j for j,v in enumerate(f))%m==0
    return t

def direct(f,k,u):
    n=len(f)
    h=u**(n//3)
    return jac(sum(f[(k*j)%n]*u**j for j in range(n)),h*h+h+1)
