"""Finite exact interval checks for the two-digit carry theorem. Python >= 3.9."""
from fractions import Fraction as F
from math import isqrt
from itertools import product

def prefixes(lo,hi):
    # Does [lo,hi] intersect a length 30 interval for digits 1.[01]...?
    def rec(p,t):
        if F(2*p+1,2*t) < lo or F(p,t) > hi:
            return False
        return t==Q or rec(3*p,t*3) or rec(3*p+1,t*3)
    return rec(1,1)

Q=3**30
def lower(z):
    return F(isqrt(int(z*Q*Q)),Q)
def asymptotic():
    count=0
    for s,w in product([1,2],[1,2]):
        q=F(w,3**s)
        ranges=[(q,q+F(2,3**(s+16)))]
        for d,v in product(range(1,16),[1,2]):
            if (s,w,d,v)==(1,1,1,1): continue
            t=q+F(v,3**(d+s))
            ranges.append((t,t))
        for a,b in ranges:
            for k in range(2,17):
                err=F(1,3**max(16,81-2*k)) if k<16 else F(1,3**16)
                low=lower(4*a)-(b+err)/3**k
                high=lower(4*(b+err))+F(1,Q)
                if k<16:
                    high-=a/3**k
                count+=1
                if prefixes(low,high):
                    raise ArithmeticError((s,w,a,b,k,low,high))
    print('boxes',count)

def prefix_ok(c,j):
    P=3**j
    D=3**12
    # z=(p+f+epsilon)^2/(4P), f and beta=(b+1)/T have 0/1 prefixes.
    def rec(A,b,m):
        # z in [(A/m)^2/(4P), ((A+1/2)/m+1/D)^2/(4P)]
        # z = c+1-beta with b/m < beta < (b+1/2)/m + 1/D
        if A*A>=4*P*m*(c*m+m-b): return False
        if ((2*A+1)*D+2*m)**2 < 8*P*m*D*((2*c*m+2*m-2*b-1)*D-2*m): return False
        return m==D or any(rec(3*A+i,3*b+l,3*m) for i in [0,1] for l in [0,1])
    return any(rec(p,0,1) for p in range(max(P,isqrt(4*c*P)),isqrt(4*(c+1)*P)+1)
               if p*p//(4*P)==c and all(p//3**i%3!=2 for i in range(j+1)))
def small():
    C1,C2=[],[]
    for R,w in product(range(15),[1,2]):
        for extra in [0]+[v*3**r for r in range(R) for v in [1,2]]:
            c=w*3**R+extra
            if c%9 in [5,6,7]:continue
            if extra and c==4*3**(R-1): continue
            for j in (R+1,R+2):
                if prefix_ok(c,j):
                    (C2 if extra else C1).append((c,j))
    print('one',sorted(C1))
    print('two',sorted(C2))

if __name__=='__main__':
    asymptotic()
    small()
