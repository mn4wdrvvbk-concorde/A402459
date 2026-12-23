"""Simultaneous, incomplete H2 tests. Uses integers only. Python >= 3.9."""
from math import isqrt, gcd
from functools import lru_cache

def word(v,n,allowed):
    for _ in range(n):
        if v%3 not in allowed:return False
        v//=3
    return True

@lru_cache(None)
def interval(e,m):
    # F(A) and beta in units 1 / (16*9^j)
    p,q=((4,1) if e==0 else (3,2))
    t=3
    for j in range(1,m+1):
        def ends(p,q):
            return max(3**e*4*p*p,8*t*(2*q+1)),min(3**e*(2*p+1)**2,16*t*(q+1))
        a,b=ends(p,q)
        assert b-a>=t
        if j==m:return a,b,p,q,t
        t*=3
        def size(h):
            a,b=ends(*h)
            return b-a
        p,q=max(((3*p+i,3*q+k) for i in [0,1] for k in [1,2]),key=size)

def lift(v,i):
    x=next(x for x in range(243) if (2*x*x-2*v*v-1)%729==0)
    d=729
    for j in range(6,i):
        v=next(a for a in (v,v+d,v+2*d) if (2*a-1)//d%3!=2 and a*a//d%3!=0)
        x=next(b for b in (x,x+d//3,x+2*d//3) if (2*b*b-2*v*v-1)%(3*d)==0)
        d*=3
    return v,x

def crt(r,s,d,M):return r+d*((s-r)*pow(d,-1,M)%M)

def make(n,i,m,M,seed):
    assert i>=6 and m>=1 and M>=1 and gcd(M,3)==1
    h=(n+1)//2; H=3**h; T=3**n
    a,b,p,q,t=interval(n%2,m)
    # central half of the overlap
    lo=isqrt((3*a+b)*T//(64*t*t))+1
    hi=isqrt((a+3*b)*T//(64*t*t))
    v,x=lift(seed,i)
    d=3**i; S=d*M; r=(T*T-1)//8
    v=crt(v,T-1-r,d,M)
    x=crt(x,r-1,d,M)
    first=v+((lo-v+S-1)//S)*S
    N=(hi-first)//S+1
    assert N>=2
    # Froot(u) = sqrt((T^2+1)/2 - 2Tu + u^2).
    def rad(u):return (T*T+1)//2-2*T*u+u*u
    a0,b0,a1,b1=1,1,3,2
    while b1<=N and b1*b1<=isqrt(T):
        a0,b0,a1,b1=a1,b1,2*a1+a0,2*b1+b0
    # approximate the fractional part of (root(first)-x)/S by j*a0/b0
    k=(isqrt(rad(first)*b0*b0)-x*b0)//S-16
    j=k*pow(a0,-1,b0)%b0
    u=first+S*j
    X=x+S*((k-a0*j)//b0)
    assert lo<=u<=hi and 10*u<T and u*u<T<=2*u*u+1
    assert X>0 and X%3==0 and X%9 and u%729==seed
    E=X*X-rad(u)
    assert (2*E)%S==0
    A=2*u-1; B=T-1-u*u
    assert A//(H//t)==p and u*u//(T//t)==q
    assert word(A,i,[0,1]) and word(B,i,[0,1])
    assert word(p,m+1,[0,1]) and word(q,m,[1,2])
    assert E<0 and abs(E)*b0 <= 64*S*X
    return u,X,E,b0,S

if __name__=="__main__":
    for n in (512,513,2048,2049):
        for v in (20,142,412):
            u,x,E,b0,S=make(n,n//8-6,n//8,2**5*5*7*11,v)
            assert E
            k=0
            while 3**(k+1)*abs(E)<x:k+=1
            print(n,v,k,'trits of absolute root accuracy certified')
