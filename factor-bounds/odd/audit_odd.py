"""Audit parameters, bounds, counts, and coverage against session 8."""
import sys
from pathlib import Path
from math import gcd,isqrt
from radius import denoms
assert __debug__
base=Path(__file__).resolve().parent
old=base.parents[1]/'small-carries/center'
sys.path.insert(0,str(old))
from residue import check
check()
trees={}
for source in ['d34.log','extra_odd.log']:
    for row in (old/source).read_text().splitlines():
        c,n,i,m,r,q,t,z,w,l,u,a,b,g,y=map(int,row.split())
        key=c,n%2,i,m
        assert trees.setdefault(key,(l,u))==(l,u)
for name in ['small_odd.cpp','dual_odd.cpp']:
    assert (base/name).read_bytes()==(old/name).read_bytes()
for length in map(int,sys.argv[1:] or (731,733,739,751)):
    rows=(base/f'{length}.log').read_text().splitlines()
    cs=[3,4] if length==733 else [7,9,12,13,15]
    assert len(rows)==len(cs)
    counts=[0]*4
    for st,carry in zip(rows,cs):
        c,n,i,m,r,q,t,z,w,l,u,a,b,g,y=map(int,st.split())
        K={731:48,733:24,739:1,751:1}[length]
        assert c==carry and 2*n+1==length
        assert i==40 and m==(64 if length==739 else 66)
        assert r==(n+1)//2+1-i-m and r+i>=80
        assert [(t,q),(w,z)]==denoms(n,i,m,K)
        assert q!=z
        for den,rad in ((q,t),(z,w)):
            num=isqrt(2*den*den//5)
            num=min([num,num+1],key=lambda v:abs(5*v*v-2*den*den))
            assert gcd(num,den)==1 and den%3 and 3**r+1<den<3**(i+m)
            assert abs(5*num*num-2*den*den)*den<5*num+3*den
            assert rad==(1<<64)*K*den//3**(i+m)+(1<<64)*3**r//den+20
            assert rad<(2**52 if K==1 else 2**63)
        assert (l,u)==trees[c,n%2,i,m]
        assert 0<l<20_000_000 and 0<=y<=g<=b<=a<=l*u<2**63 and g==0
        counts=[x+y for x,y in zip(counts,[a,b,g,y])]
    print('L',length,'rows',len(rows),'matches, recovered, legal, solutions',counts)
