"""Audit the archived projections and minimum, independently of longueur12.py."""
from collections import Counter
from pathlib import Path
from fractions import Fraction as F
from math import isqrt
import sys
if not __debug__: raise RuntimeError("Enable Python assertions")
def rows(fn):
    res=[tuple(map(int,s.split())) for s in Path(fn).read_text().splitlines()]
    assert all(len(r)==12 for r in res)
    return res
def canonical(row, d):
    a=[(t+d//2-1)%d-d//2+1 for t in row]
    return a[0],*sorted(a[1:])
def sq(x):
    return x>=0 and all(isqrt(a)**2==a for a in [x.numerator,x.denominator])
def main(e):
    R=rows('t34560.txt')
    assert len(R)==len(set(R))==2051
    T=rows('families720.txt')
    A=rows('reject720.txt')
    assert len(T)==262 and len(A)==4 and T==rows('suite/families.txt')
    assert {canonical(t,720) for t in R}==set(A+T)
    assert len({canonical(t,120) for t in A+T})<=266
    assert len({canonical(t,120) for t in T})==262
    assert T==sorted(T)
    for t in T+A:
        X=sum(F(3)**j for j in t)
        Y=X+(F(3)**(t[0]+1)-1)/2
        assert (sq(X) and sq(Y))==(t in T)
    assert all(max(map(abs,t))<60 and canonical(t,120)==t and t[0]%2==0 for t in T)
    print("2051 rows -> 266 classes -> 262 rational square pairs with distinct images modulo 120.")
    D=2**e*3**25*5**5*7**3
    # Discard even the minimum-parity condition. Count all positions in [2,E0).
    candidates=[]
    for i,t in enumerate(T):
        for j in range(3):
            E0=t[0]+j*D
            if 2<=E0<=2*D and all((E0-1-r)//D-(1-r)//D>=c for r,c in Counter(t[1:]).items()):
                candidates.append((E0,i))
    assert candidates==[(2*D,132)],candidates
    # Verify a placement attaining the minimum with parity, without asserting squareness.
    exps=[2*D,2,4,D-6,D-5,D-3,D-1,D+2,D+4,2*D-5,2*D-3,2*D-1]
    assert len(set(exps))==12 and max(exps)==exps[0] and min(exps)==2
    assert canonical(exps,D)==T[132]
    print('v2 >=',e,'| D =',D,'| L >=',2*D+1,'| L > 10^'+str(len(str(2*D))-1))
if __name__=='__main__':main(int(sys.argv[1]))
