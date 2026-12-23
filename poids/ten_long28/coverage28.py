"""Contrôle structurel des relèvements 3 vers 9, famille 28."""
from setup28 import raw,rows,Path,P,Q,expected_mod
from audit_eight import canoncheck
from itertools import product
t=(-2,-5,-5,-5,-4,-4,-3,-3,-2,-2)
def key(v):
    return v[0],tuple(sorted(zip(t[1:],v[1:])))
pending=set()
for l in rows(Path('../ten/fail3')):
    if l[0]!=28:continue
    for extra in product(range(3),repeat=10):
        pending.add(key(tuple(i+3*j for i,j in zip(l[1:11],extra))))
assert len(pending)==Q==43740
for j,(i,n,M,*f) in enumerate(raw[:P]):
    assert i==j and n==len(f)==9 and expected_mod(f)==M
for line in raw[P:]:
    assert len(line)==13 and line[0]==28
    v=line[1:11]
    pending.remove(key(v))
    x=[0]*9
    for e,k in zip(t,v):x[k]+=4*3**(6+e)
    y=x.copy()
    y[0]-=2*3**6
    y[v[0]]+=2*3**(7+t[0])
    for i,f in zip(line[11:],(x,y)):
        assert 0<=i<P and canoncheck(f,raw[i][3:])
assert not pending
print(P,'normes et',Q,'directions de la famille 28 contrôlées.')
