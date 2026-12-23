"""Cross-check the lower enumeration, direct cases and interval certificates."""
from pathlib import Path
from math import isqrt
from collections import Counter
import sys

def ok(z, banned):
    while z:
        z, r = divmod(z, 3)
        if r == banned:
            return False
    return True

def read(name):
    return [s.split() for s in (Path(sys.argv[1])/name).read_text().splitlines()]

assert __debug__
base = read('base54.log')
counts = {int(w[1]):int(w[3]) for w in base if w[0]=='level'}
assert set(counts)==set(range(1,55))
direct = {int(w[4]) for w in base if w[0]=='candidate'}
assert direct == {1,2,5,7,20,43,140,412,3785,3787}
for u in sorted(direct):
    T=3
    while T<=u*u:
        T*=3
    if 10*u >= T:
        continue
    z = (T*T+1)//2-2*u*T+u*u
    assert isqrt(z)**2 < z
    print('Non-square', u, z, isqrt(z))

# Low prefixes without a truncated quotient, enumerated independently.
residues = [0]
p = 1
for d in range(1,41):
    residues = [v for u in residues for v in (u,u+p,u+2*p)
                if (2*v-1)//p%3 != 2 and v*v//p%3 != 0]
    p*=3
    assert len(residues)==counts[d]
    if d == 6:
        assert set(residues)=={20,43,140,142,412,529}
        roots = {v for v in residues if any((2*x*x-2*v*v-1)%729==0 for x in range(243))}
        assert roots=={20,142,412}
    if d == 40:
        low_count=Counter((2*v-1)//p for v in residues if v%729 in roots)
        assert low_count=={0:7302,1:7161}
    if d <= 20:
        assert {v for v in residues if 2*v-1<p and ok(v*v,0)}=={
            int(w[4]) for w in base if w[0]=='candidate' and int(w[2])==d}

# Cross-check the top tree via independent integer arithmetic.
covered=set(range(2,107))
prefix={}
for i,m0,m1 in [(29,26,45),(40,35,50),(56,35,46),(66,37,58)]:
    data=read(f'phase{i}.log')
    for r in range(2):
        assert data[r][:5]==['low',str(i),'parity',str(r),'count']
        if i==40:
            assert int(data[r][5])==low_count[r]
    assert len(data)==2+2*m1
    for e in range(2):
        for m in range(1,m1+1):
            w=data[1+e*m1+m]
            assert w[:5]==['prefix',str(m),'parity',str(e),'count']
            number=int(w[5])
            assert number>0 and prefix.setdefault((e,m),number)==number
            if m>=m0:
                n=2*(m+i-1)-e
                assert w[6:]==['n',str(n),'hits','0']
                covered.add(n)
for e in range(2):
    H=9*3**e
    pairs=[(0,0)]
    for m in range(1,38):
        d=3**m
        pairs=[(P,Q) for p,q in pairs for P in (3*p,3*p+1) for Q in (3*q+1,3*q+2)
               if P and H*P*P<4*d*(Q+1) and 4*d*Q<=H*(P*P+P+1)-2*d+d//1000]
        assert len(pairs)==prefix[e,m]
assert covered==set(range(2,247))
print('Checked the H2 range 2 <= n <= 246, corresponding to L <= 492.')
