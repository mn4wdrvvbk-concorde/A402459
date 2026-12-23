"""Recount typed directions and alignments without enumerating all ternary lifts."""
import sys
sys.path.insert(0,"../base/calcul")
from collections import Counter
from math import comb,prod
from itertools import product, permutations
from pathlib import Path
from functools import lru_cache
def rows(fn):return [tuple(map(int,s.split())) for s in open(fn)]
def summary(f):
    a={}
    for s in open(f):
        l=s.split();i=int(l[0]);assert i not in a
        assert l[1:6:2]==['total','left','failed']
        a[i]=tuple(map(int,l[2:7:2]))
    return a
T=rows('../base/calcul/h9.txt')
U=rows('../base/calcul/roots.txt')
P={i for i,t in enumerate(T) if t in U}
A=summary('preview.log')
assert set(A)==P==set(map(int,open('pos').read().split())) and len(P)==42
def count(t,p):
    return p*p*prod(comb(c+p-1,p-1) for c in Counter(t[2:]).values())-1
assert all(count(T[i],3)==A[i][0] for i in P)
assert sum(a[0] for a in A.values())==1085529
def check_second(ids,log,file):
    B=summary(log)
    assert set(B)==set(map(int,open(ids).read().split()))<=P
    C=rows(file)
    assert len({r[:12] for r in C})==len(C)
    assert all(B[i][0]==A[i][1] and B[i][1]==sum(r[0]==i for r in C) for i in B)
    for i,*r in C:
        v=r[:11]
        assert i in B and any(v) and 0<=min(v)<=max(v)<3
        assert all(v[j-1]<=v[j] for j in range(3,11) if T[i][j]==T[i][j-1])
    return set(B),C
S,V=check_second('chosen','second.log','residue')
assert len(S)==32 and len(V)==16
hard={r[0] for r in V}
assert len(hard)==9
import binary
D=[r for r in rows('../base/calcul/f9_2') if r[0] in hard]
W=rows('f9_4')
assert len(W)==128 and len({r[:12] for r in W})==128
def canonical(i,w):
    return i,*w[:2],*sorted(zip(T[i][2:],w[2:]))
lifts={canonical(r[0],w) for r in D for w in binary.lifts(T[r[0]],r[1:12])}
assert len(lifts)==62456
assert all(canonical(r[0],r[1:12]) in lifts for r in W)
# Independent count by contingency tables at each repeated signed representative.
@lru_cache(None)
def tables(a,b):
    if not a:return int(not any(b))
    return sum(tables(a[1:],tuple(t-r for t,r in zip(b,c)))
               for c in product(*(range(k+1) for k in b)) if sum(c)==a[0])
def mult(t,w,r):
    return tuple(sorted(Counter(w[j+1] for j in range(2,11) if t[j]==r).values()))
def number(w,v):
    t=T[w[0]]
    return prod(tables(mult(t,w,r),mult(t,v,r)) for r in set(t[2:]))
total=sum(number(w,v) for w in W for v in V if w[0]==v[0])
assert total==1078 and Path("mix9.left").stat().st_size==0
assert open("mix9.log").read().splitlines()[-1].startswith('pairs 1078 passed 1078 open 0 ')
print("Recount: 42 families, 1085529 ternary directions, 32 selected, 16 reports, 62456 order-4 directions, 1078 alignments.")
if Path('further.log').exists():
    B,C=check_second('further','further.log','further.left')
    assert S.isdisjoint(B)
    S.update(B-{c[0] for c in C})
if Path('last4.log').exists():
    R=rows('last4.left')
    J=set(map(int,open('last').read().split()))
    assert J<=P
    D=[r for r in rows('../base/calcul/f9_2') if r[0] in J]
    lifts={canonical(r[0],w) for r in D for w in binary.lifts(T[r[0]],r[1:12])}
    assert len(lifts)==16640 and all(canonical(r[0],r[1:12]) in lifts for r in R)
    assert 'directions 16640' in open('last4.log').read() and 'passed ' in open('last4.log').read()
    S.update(J-{r[0] for r in R})
    for i,c in [(30,124),(31,32),(79,4)]:
        reports=[r for r in R if r[0]==i]
        skipped=[r for r in reports if -2 in (r[14],r[18])]
        assert len(skipped)==c
        assert f'passed {c} failed 0 skipped 0' in Path(f'run{i}.log').read_text()
        assert Path(f'result{i}').stat().st_size==0
        leftovers={tuple(r[1:12]) for r in reports if r not in skipped}
        assert leftovers==({(0,)+(a,)*7+(0,)*3 for a in (1,3)} if i!=79 else set())
    S.add(79)
print("Unconditional exclusions among the 42:",len(S),"remaining",sorted(P-S))
assert 3**32264-24>10**15334
for k in (30,31):
    if Path(f'r{k}.log').exists():
        assert summary(f'r{k}.log')=={k:(count(T[k],3),0,0)}
        assert Path(f'r{k}').stat().st_size==0
        S.add(k)
print("Exclusions among the 42 for L <= 10^15334:",len(S),"remaining",sorted(P-S))
if Path("r1.log").exists():
    done=set()
    nstates=0
    for tag in [0,1,30,31]:
        fname=f'r{tag}.log'
        stats=summary(fname)
        group={tag} if tag>=30 else set(map(int,open(f'case{tag}').read().split()))
        assert set(stats)==group and group.isdisjoint(done)
        for i,(cnt,rem,fail) in stats.items():
            assert cnt==count(T[i],3)
            assert rem==fail==sum(r[0]==i for r in V)
        ln=Path(fname).read_text().splitlines()[-1].split()
        nstates+=int(ln[ln.index('states')+1])
        done.update(group)
    assert done==P
    assert 3**32264-24>10**15334
    print("Finite scan through m=32263:",len(done),"families,",nstates,"states. All 16 reports covered by the same mixed test.")
