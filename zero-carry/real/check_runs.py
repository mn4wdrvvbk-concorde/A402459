"""Enumerate the two digit tests alone, ignoring the other square."""
assert __debug__
def trits(x):
    while x:
        yield x%3
        x//=3
def test(u,b):
    n=len(b)
    h=(n+1)//2
    A=list(trits(2*u-1))
    A+=[0]*(h+1-len(A))
    assert len(A)==h+1
    w=sum(A)
    m=(w+1)//2
    z=len(A)-w
    t=sum(x!=y for x,y in zip(A,A[1:]))
    exps=[0]+[j for j,x in enumerate(A) if x]
    s=len(set(exps))
    r=1+sum(y>x+1 for x,y in zip(exps,exps[1:]))
    J=0
    while 3**J<w+3:J+=1
    L=sum(y-x for x,y in zip(exps[::2],exps[1::2]))
    assert n<=m**3+2*m*m and n<=(2*z+2)**2+9 and 4*w<=5*(t+3)**2+18
    assert 2*L<=1+(r+1)*s+J*r*(r+1)//2
    assert n<=2*m*m+m+(r+1)*L and n<=5*(t+3)**4
    print(n,u,w,z,t,L)
print('n u ones zeros changes paired_length')
low=[0]
d=1
for h in range(1,43):
    low=[u for v in low for u in (v,v+d,v+2*d) if u*u//d%3 and (2*u-1)//d%3!=2]
    d*=3
    for u in low:
        if u*u<d*d//9:continue
        b=list(trits(u*u))
        if 0 not in b:test(u,b)
