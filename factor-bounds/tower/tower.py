"""Small modular and distance checks for Tower.md."""
from itertools import product
from math import isqrt,prod
from public import A,B,F,T

assert __debug__
P=[p for j in range(2,5) for p in A[j]+B[j]]
W={p:next(k for k in range(27) if (10**k-p)%243==0) for p in P}
assert len({10**k%243 for k in range(27)})==27 and 10**27%243==1
assert set(A[1]+B[1])=={7,13}
assert all((p-1)%243==0 for p in F if p not in P+[7,13])
print("Weights",W)
for seed,target,expected in [(142,3,117),(412,14,53)]:
    choices=[(g,e) for g in range(7,243,9) for e in range(27)
             if (pow(8*g,-1,729)-g)%729==seed and (7*10**e-g)%243==0]
    assert choices==[(196 if seed==142 else 241,target)]
    good=[]
    variables=[p for p in P if W[p]]
    for flags in product((0,1),repeat=len(variables)):
        selected={p for p,b in zip(variables,flags) if b}
        g=7*prod(selected)
        assert ((pow(8*g,-1,729)-g)%729==seed)==(sum(W[p] for p in selected)%27==target)
        if sum(W[p] for p in selected)%27!=target: continue
        if seed==142: assert (19 in selected)==(37 in selected)
        else: assert 19 in selected and 37 not in selected
        good.append(selected)
    assert len(good)==expected
    r=next(k for k in range(1,8*729,8) if (k-2*seed**2+1)%729==0)
    print("Seed",seed,"choices",choices,"assignments",len(good),
          "least positive K",r,"largest negative K",r-8*729)
def distance(x,p):
    return min(x%p,(-x)%p)
z=isqrt(T*T//2)
for k,exp in [(3,369),(4,409),(10,550)]:
    distances=[]
    for flags in product((0,1),repeat=k):
        p=prod(p for p,b in zip(F,flags) if b)
        q=prod(p for p,b in zip(F,flags) if not b)
        distances.append(max(distance((T-z)//2,p),distance((T+z)//2,q)))
    D=min(distances)
    assert 2*3**exp+1<D<=2*3**(exp+1)+1
    print(k,"largest factors imply u > 3^"+str(exp))

# Factor residues and simultaneous bounds for K.
for seed,G,K0,branches,lower in [
    (142,196,961,[(7,16,55),(7*19*37,43,28)],(146761,51527)),
    (412,241,2689,[(7*19,43,55)],(2364649,411383))]:
    allowed=set()
    for b0,s,r in branches:
        b=2*b0
        v=(-b*pow(4*G,-1,81))%81
        assert (b*b//2-(v-b)**2)%81==s
        assert (2*seed**2-1-s*r)%81==0
        allowed.update((s,r))
    for sign,limit in zip((1,-1),lower):
        for k in range((sign*K0)%5832,limit+1,5832):
            divisors={e for d in range(1,isqrt(k)+1) if k%d==0 for e in (d,k//d)}
            if any(d%8 not in (1,7) for d in divisors):continue
            if any(d%8==1 and d%81 in allowed for d in divisors):
                assert k==limit
                print("Seed",seed,"first locally admissible K",sign*k)
                break
        else: raise AssertionError
