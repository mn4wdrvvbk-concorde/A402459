"""Small exact checks for the nine-interior-zero case, after the sieves.
Also checks the elementary length bound used to take first deviations.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import isqrt, prod, lcm

if not __debug__:raise RuntimeError('Assertions required')
def rows(name):
    with open(name) as stream:
        return [tuple(map(int,s.split())) for s in stream]

def small_lengths():
    # A square x^2 with at most 15 digits must have x < 3^8.
    count=0
    for x in range(1,3**8):
        v=x*x
        L=0
        while v and v%3!=2:
            L+=1
            v//=3
        if v or L%2==0 or L>15: continue
        count+=1
        Y=x*x+(3**L-1)//2
        assert isqrt(Y)**2!=Y
    print('Odd length at most 15 excluded,',count,'possible first squares checked.')

def fits(t,d,z):
    a,b,*c=t
    s=b if b>=2 else b+d
    assert 2<=s<d+2
    L=a+z*d
    if L<17:return False
    return all((L-2-j)//d-(s-j)//d>=n for j,n in Counter(c).items())

D0=2**11*3**6*5**5*7**4
D=lcm(D0*2**6,D0*3**5,D0*5**3)
assert D==21776893286400000000
def classes():
    T=rows('h9.txt')
    assert len(T)==len(set(T))==114
    A={r[0] for r in rows('f9_2')}
    assert len(A)==102
    stats=Counter()
    for i,t in enumerate(T):
        a,b,*c=t
        assert 1<=a<=15 and b%2==0 and a%2==1 and max(map(abs,t))<=15
        if i not in A:continue
        X=(F(3)**a-F(3)**b)/2-sum(F(3)**j for j in c)
        Y=X+(F(3)**a-1)/2
        stats[a,X,Y]+=1
        if X==0:
            assert -8<=min(t) and a-min(t)<=9
        assert not fits(t,D,0) and not fits(t,D,1)
    assert stats=={(1,0,1):30,(5,0,121):30,(3,F(4,9),F(121,9)):40,
                   (5,F(400,81),F(10201,81)):2}
    positive=[t for i,t in enumerate(T) if i in A and
              (F(3)**t[0]-F(3)**t[1])/2>sum(F(3)**j for j in t[2:])]
    assert len(positive)==42 and positive==rows('roots.txt')
    D1=2**310*3**210*5**8*7**4
    assert D1%D==0 and 2*D1>10**202
    assert all(not fits(t,D1,0) and not fits(t,D1,1) for t in positive)
    for t,n in sorted(stats.items()):print('L0, X0, Y0 =',*t,'count',n)
    print('D =',D,'lower bound',2*D+1)

def simple_primes():
    # A unit of exact order q-1 proves q prime. Every prime factor of
    # q-1 is known here. No factorisation library or probable-prime test.
    base=(2,3,5,7)
    for v in product(range(1,18),range(12),range(9),range(5)):
        q=1+prod(p**e for p,e in zip(base,v))
        if q<5 or pow(3,q-1,q)!=1:continue
        factors=[p for p,e in zip(base,v) if e]
        for a in range(2,min(q,60)):
            if pow(a,q-1,q)==1 and all(pow(a,(q-1)//p,q)!=1 for p in factors):
                assert D%(q-1)==0 and pow(3,D,q)==1
                if pow(3,D,q*q)!=1:yield q
                break

def bound():
    Q=list(simple_primes())
    assert len(set(Q))==len(Q)==1703
    P=prod(Q)
    assert 10**15334*3**9<D*P<10**15335*3**9
    print(len(Q),'distinct certified primes, L > 10^15334 if X0=0.')
if __name__=='__main__':
    small_lengths()
    classes()
    bound()
