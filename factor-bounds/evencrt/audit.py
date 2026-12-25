"""Recompute all log certificates independently of the C++ phase arithmetic."""
from pathlib import Path
from math import isqrt,prod
from functools import lru_cache
import sys
if not __debug__: raise RuntimeError("Enable assertions")
data={L:f for L,*f in (list(map(int,s.split())) for s in Path('../intervals/data.txt').read_text().splitlines())}
primes=set(map(int,Path('../intervals/primes.txt').read_text().split()))
jobs=[tuple(map(int,l.split())) for l in Path('jobs.txt').read_text().splitlines()]
expected={769,797,803,809,823,829}
assert len(jobs)==len(expected) and {n for n,*_ in jobs}==expected
def digits(x,a,ban):
    return all(x//3**j%3!=ban for j in range(a))
def seeds(c):
    roots={}
    for x in range(729):roots.setdefault(2*x*x%729,set()).add(x%243)
    return {(v,x) for v in range(729) if digits(2*v-c-1,6,2) and digits(v*v,6,0)
             for x in roots.get((2*v*v+1)%729,())}
@lru_cache(None)
def low(c,i):
    if i==6:return seeds(c)
    d=3**(i-1)
    return {(v,x) for x1,x2 in low(c,i-1)
            for v in range(x1,3*d,d)
            if ((2*v-c-1)//d)%3!=2 and (v*v//d)%3!=0
            for x in range(x2,d,d//3) if (2*x*x-2*v*v-1)%(3*d)==0}
@lru_cache(None)
def high(c,m):
    if not m:return [(p,c) for p in (0,1,3,4,9)]
    B=3**m
    out=[]
    for p,q in high(c,m-1):
        for P in (3*p,3*p+1):
            for Q in (3*q+1,3*q+2):
                E=4*B*Q-27*P**2
                if -4*B<E and 4*E<=27*(4*P+1)-8*B:out.append((P,Q))
    return out
survive=[c for c in range(548) if high(c,16) and seeds(c)]
assert survive==[0,1,8,12,62,65,66,67,75,80,81,82,108,110,116,126,127,129,135,136],survive
print('Low six and high sixteen',survive)
for c,vs in ((1,[142,412]),(8,[20]),(12,[20,142,412])):
    roots=seeds(c)
    assert roots=={(v,x) for v in vs for x in range(243) if (2*x*x-2*v*v-1)%729==0}
    assert all(x%9 in (3,6) and 2*v>c+1 for v,x in roots)
for c in survive[4:]:
    assert all(2*v>=c+1 and x%3==0 for v,x in seeds(c))
seen={}
treechecked=set()
unit=1<<40
alltotals=[0]*5
def check(n,limit,i0,m0,grid,c):
    prime=all(n%p for p in range(2,isqrt(n)+1))
    factors=sorted(set(data[2*n])-{2},reverse=True)[:limit]
    J0=prod(factors)
    T=3**n
    assert (T*T-1)%(2*J0)==0 and len(factors)==limit and set(factors)<=primes
    assert all(p>2 for p in factors)
    J=J0*(2*n if prime else 1)
    G=4*n*n if prime else 1
    R=1<<(4*n+256)
    alpha=isqrt(9*R*R//2)
    lines=Path(f'{n}-{c}.log').read_text().splitlines()
    assert len(lines)==2**limit
    totals=[0]*5
    for j,line in enumerate(lines):
        idx,lim,c1,n1,i,m,r,p,q,P,Q,a,b,L,H,*counts=map(int,line.split())
        assert (idx,lim,c1,n1)==(j,limit,c,n)
        it,mt={(797,8):(58,50),(877,8):(65,66)}.get((n,c),(i0,m0))
        assert i==it and mt<=m<mt+15 and 10<=i<=65 and 10<=m<=78
        assert n%2==1 and n>=131 and n<=900
        h=(n+1)//2
        assert r==h+1-i-m and r>=10 and n//2-m>=15 and h+1-2*m>=10
        assert 100*3**i<2**127 and 10000*3**m<2**191 and 2*3**m<2**128
        assert (max(m,i)+1)*unit*118098<2**64
        assert abs(p*Q-q*P)==1
        assert 0<L<=9500000 and 0<H and L*H<2**63
        assert seen.setdefault(('L',c,i),L)==L and seen.setdefault(('H',c,m),H)==H
        if i<=32 and ('L',c,i) not in treechecked:
            assert len(low(c,i))==L
            treechecked.add(('L',c,i))
            low.cache_clear()
        if m<=29 and ('H',c,m) not in treechecked:
            assert len(high(c,m))==H
            treechecked.add(('H',c,m))
            high.cache_clear()
        # Independently solve the sign congruences, adjoining one prime at a time.
        w,d=0,4*n if prime else 1
        for bit,f in enumerate(reversed(factors)):
            sign=1 if (idx>>bit)&1 else -1
            w+=d*((sign-w)*pow(d,-1,f)%f)
            d*=f
        if prime:assert w%(4*n)==0
        lam=(3*w//2 if prime else 3*w*pow(2,-1,J))%J-J
        for x,y,z in [(p,q,a),(P,Q,b)]:
            assert 0<y<3**(i+m)*J
            err=abs(x*R*J-y*G*(alpha-lam*R))+y*G
            assert z==unit*54*y//(100*3**(i+m)*J)+unit*err*(3**r+8)//(4*R*J*G)+500
            assert 500<=z<unit//4
        assert len(counts)==5 and counts==sorted(counts,reverse=True) and counts[-2:]==[0,0]
        assert counts[0]<=L*H
        totals=[x+y for x,y in zip(totals,counts)]
    print(2*n,c,len(lines),*totals,flush=True)
    for k,t in enumerate(totals):alltotals[k]+=t
if __name__=='__main__':
    for job in jobs:
        if len(sys.argv)>1 and '--base' not in sys.argv and job[0] not in map(int,sys.argv[1:]):continue
        for c in (1,8,12):check(*job,c)
    print('base totals',*alltotals)
