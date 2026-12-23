"""A402459. Exact finite check for the outer gap theorem, ordinary Python 3."""
from math import gcd
import sys
if not __debug__:
    raise SystemExit('Run without -O. These checks require assertions.')
D = int(sys.argv[1]) if len(sys.argv)>1 else 14
assert D >= 5
E = 2*D+1
P = [3**j for j in range(10*D+50)]
Q = (P[D+1]+1)//4

def legal(n):
    while n:
        n, a = divmod(n,3)
        if a==2: return False
    return True

def shapes():
    for e in range(1,E+1):
        for sig in (1,-1):
            def visit(r,q,u,v):
                # v = floor((u^2-1)/3^(e+r)), r low digits after the gap legal
                for b in range(3):
                    if b==0 and r==0: continue
                    w = v + 2*b*u + b*b*P[e+r]
                    if w%3==2: continue
                    a = q+b*P[r]
                    if a>Q: break
                    U = u+b*P[e+r]
                    if r<D: yield from visit(r+1,a,U,w//3)
                    if b==0 or a%2: continue
                    J = max(e,r+1)
                    while 4*U>=P[e+J]: J+=1
                    V = w//3
                    if not legal(V%P[J-r-1]): continue
                    V //= P[J-r-1]
                    while V:
                        R = 2*U+V
                        if R<P[e+J] and R<P[e+D+1] and legal(R):
                            yield (e,J-e,a,sig)
                        if V%3==2: break
                        J+=1
                        V//=3
            yield from visit(0,0,sig,0)

# For m=2p the indicator set is exactly all 2y^2 mod m.
filters=[]
for p in (13,5,11,7,1093,41,757,61,73,547,4561,17,193,19,37,1181,6481,29,16493,31,271,71,43,2269,181,1621,97,577,769,14401,2857,421,6301,113,19489,241,127,883,2521,337,673,1009,211,1051,24151,4801,13921,281,18481,13441,4201,12097,631,2017,7561,3361):
    m=2*p
    xs=[1]
    while 3*xs[-1]%m!=1: xs.append(3*xs[-1]%m)
    t=len(xs)
    assert 5040%t==0
    filters.append((m,t,xs,{2*i*i%m for i in range(m)}))

def sieve(e,H,q,sig):
    rows=[(0,0)]
    n=1
    for M in (12,48,240,720,5040):
        rows=[(x,z) for a,b in rows for x in range(a,M,n) for z in range(b,M,n)
              if e==E or x==e%M]
        for m,t,xs,ss in filters:
            if M%t or n%t==0: continue
            def good(x,z):
                R=xs[(2*x+H)%t]
                F=(R+q*xs[x%t]+sig)**2
                return ((2*F+3*R**2)*xs[2*z%t]-1)%m in ss
            rows=[(x,z) for x,z in rows if good(x,z)]
            if not rows: return []
        n=M
    return rows

def jac(a,n):
    assert n>0 and n%2==1
    a %= n
    j=1
    while a:
        while a%2==0:
            a//=2
            if n%8 in (3,5): j=-j
        if a%4==n%4==3: j=-j
        a,n=n%a,a
    return j if n==1 else 0

def cycle(base,modulus,check):
    z=pow(3,base**2,modulus)
    seen=set()
    while z not in seen:
        seen.add(z)
        assert check(z), (base,modulus,z)
        z=pow(z,base,modulus)
    return len(seen)

def binary(a,b):
    for X,Z in ((-1,1),(1,-1),(-1,-1)):
        if a==-2:
            # e=-2, H=4, q=164. Multiply F by 9^2.
            num=Z*9**max(0,b-2)*(243+2*(18+164*X)**2)-9**max(0,2-b)
        else:
            assert (a,b)==(1,-2)
            num=Z*(3**7+2*(28+6*X)**2)-81
        assert num and num%2==0
        k=abs(num)//2
        while k%2==0: k//=2
        C=[c for c in range(1,316) if 315%c==0]
        cycle(2,2*k,lambda z:any(jac((pow(z,c,2*k)+1)//2,k)==-1 for c in C))

def cubic(b):
    # e=0, H=1, q=2. At Z^2+Z+1=0, denominator cleared.
    for i in range(3):
        for j in range(3):
            if i==j==0: continue
            data=[]
            modulus=8
            for u in (1,2):
                L=[-9**(-b),0,0]
                for r,coeff in enumerate((2,8,20,24,45)):
                    L[u*(r*i+j)%3]+=coeff
                A,B=L[0]-L[2],L[1]-L[2]
                g=gcd(A,B)
                A,B=A//g,B//g
                if (A+B)%2==0: A,B=-B,A-B
                if B<0 or (B==0 and A<0): g,A,B=-g,-A,-B
                K=A*A-A*B+B*B
                assert K%2 and (A+B)%2 and B>=0 and A+B*3**9>0
                data.append((g,A,B,K))
                modulus*=abs(g)*K
            def bad(z,c):
                g,A,B,K=data[c%3-1]
                Z=pow(z,c,modulus)
                M=(Z*Z+Z+1)%(8*abs(g))
                V=(A+B*Z)%(8*K)
                sign=(-1)**((((M-1)//2+(K-1)//2)*((V-1)//2))%2)
                return sign*jac(2*g,M)*jac(V,K)==-1
            cycle(3,modulus,lambda z:any(bad(z,c) for c in range(1,281) if 280%c==0))

def fast_shapes():
    from pathlib import Path
    from tempfile import TemporaryDirectory
    import subprocess
    here=Path(__file__).resolve().parent
    with TemporaryDirectory(dir=here) as work:
        exe=Path(work)/'shapes'
        subprocess.run(['c++','-std=c++17','-O3',str(here/'shapes.cpp'),'-o',str(exe)],check=True)
        lines=subprocess.check_output([str(exe),str(D)],text=True).splitlines()
    return [tuple(map(int,line.split())) for line in lines]

if sys.argv[2:]==['--fast']:
    assert D <= 26
    words=fast_shapes()
elif sys.argv[2:]==['--compare']:
    assert D <= 26
    words=list(shapes())
    assert sorted(fast_shapes())==sorted(words)
else:
    assert not sys.argv[2:]
    words=list(shapes())
assert len(set(words))==len(words)>0
for e,H,q,sig in words:
    assert 1<=e<=E and H>=0 and 0<q<=Q and q%2==0 and q%3 and sig in (1,-1)
    T=P[2*e+H]
    u=q*P[e]+sig
    assert 4*u<T<=u*u
    f=(T+u)**2
    assert legal(f) and T*T<f<2*T*T
    assert f-T*T<T*P[e+D+1]

families={(H,q,sig) for e,H,q,sig in words if e==E}
print('D, shapes, families',D,len(words),len(families),flush=True)
left=[]
for e,H,q,sig in words:
    if e<E and (H,q,sig) in families: continue
    for x,s in sieve(e,H,q,sig): left.append((e,H,q,sig,x,s))
print('Residual classes',len(left),left,flush=True)
tests=set()
for e,H,q,sig,x,s in left:
    assert e==E and sig==1
    if (H,q)==(4,164):
        b=3 if (s-3)%2520==0 else -3
        assert (x+2)%5040==0 and (s-b)%2520==0
        tests.add((2,-2,b))
    elif (H,q)==(1,2) and x==1:
        assert (s+2)%2520==0
        tests.add((2,1,-2))
    else:
        assert (H,q)==(1,2)
        b=0 if s%1260==0 else -2
        assert x%2520==0 and (s-b)%1260==0
        tests.add((3,0,b))
for base,a,b in sorted(tests):
    if base==2: binary(a,b)
    else: cubic(b)
print('All ruled out. N-e-g >=',D+1)
