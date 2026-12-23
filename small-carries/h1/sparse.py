"""Finite exact interval checks for the two-digit carry theorem. Python >= 3.9."""
from fractions import Fraction as F
from math import isqrt
from itertools import product

def prefixes(lo,hi):
    # Does [lo,hi] intersect a length 50 interval for digits 1.[01]...?
    def rec(p,t):
        if F(2*p+1,2*t) < lo or F(p,t) > hi:
            return False
        return t==Q or rec(3*p,t*3) or rec(3*p+1,t*3)
    return rec(1,1)

Q=3**50
def lower(z):
    return F(isqrt(int(z*Q*Q)),Q)
def asymptotic():
    count=0
    for s,w in product([1,2],[1,2]):
        q=F(w,3**s)
        ranges=[(q,q+F(2,3**(s+26)))]
        for d,v in product(range(1,26),[1,2]):
            if (s,w,d,v)==(1,1,1,1): continue
            t=q+F(v,3**(d+s))
            ranges.append((t,t))
        for a,b in ranges:
            for k in range(1,27):
                err=F(1,2*3**26)
                low=lower(4*a)
                high=lower(4*(b+err))+F(1,Q)
                if k<26:
                    low+=a/3**k
                    high+=b/3**k
                else: high+=b/3**26
                count+=1
                if prefixes(low,high):
                    raise ArithmeticError((s,w,a,b,k))
    print('boxes',count)

asymptotic()

def legal(x):
    while x:
        if x%3==2:return False
        x//=3
    return True

def possible(c,j,k,depth=14):
    P=3**j; B=3**k; n=j+2*k
    if 16*c>=9*P or P>=5*c+3:return False
    z=isqrt(4*c*P)+c//B
    def rec(A,b,m,r):
        # A/m<=a/B<=(A+1/2)/m, b/m<=z-c<=(b+1/2)/m
        # subtract [l/B,c/B] from a/B, where l=c except final k.
        l=0 if k==j+depth+2 else c
        u=A*B-m*c
        v=(2*A+1)*B-2*m*l
        if u>0 and u*u>2*P*m*B*B*(2*b+1+2*m*c):return False
        if v<0 or v*v<16*P*m*B*B*(b+m*c):return False
        if m==B:
            if (A-c)%2 or A<c:return False
            root=(A-c)//2
            t=P*B*B
            h=root*root-c*t
            return root%2 and root%3 and 4*root<t and 0<=2*h<t and legal(h)
        return r==0 or any(rec(3*A+i,3*b+h,3*m,r-1) for i in [0,1] for h in [0,1])
    return any(rec(p,0,1,depth) for p in range(max(P,z-1),z+4) if legal(p))
def small():
    for R in range(26):
        rows=[]
        for w in [1,2]:
            for extra in [0]+[v*3**r for r in range(R) for v in [1,2]]:
                c=w*3**R+extra
                if R and c==4*3**(R-1): continue
                for j in (R+1,R+2):
                    for k in range(1,j+17):
                        if possible(c,j,k):
                            rows.append((c,j,k))
        print(R,sorted(set(t[0] for t in rows)),flush=True)
small()
