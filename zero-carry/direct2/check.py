"""Small exact test of the divisor reconstruction on general odd T."""
from math import gcd,isqrt
assert __debug__
def last(u,P):
    # Current complete quotient is (c + h sqrt(2)) / D.
    c,h,D=2*u,-1,P
    l,k,r,s=0,1,1,0
    while True:
        t=isqrt(2*h*h)
        digit=(c+(t if h>0 else -t-1))//D
        g,f=l+digit*r,k+digit*s
        if 4*f*f>P*u:return r,s
        l,k,r,s=r,s,g,f
        c-=digit*D
        c,h,D=D*c,-D*h,c*c-2*h*h
        e=gcd(c,h,D)*(1 if D>0 else -1)
        c,h,D=c//e,h//e,D//e
def test(u,T,x):
    y=T-u
    d=y-x
    U,V=(T-1)//2,(T+1)//2
    a,b=gcd(d,U),gcd(d,V)
    p,q=V//b,U//a
    L,N=p-a,q-b
    P,Q=a*a-2*L*L,b*b-2*N*N
    C=U-(2*u-1)
    assert a*b==d and P*Q==4*u*u-2 and C==L*(b+2*N) and C-1==N*(a+2*L)
    assert 4*L*L<P*u<4*p*p and P>0 and Q>0
    v,w=last(u,P)
    assert (v,w)==(N,L)
    A=2*u*w-P*v
    B=(2*u*A-2*w)//P
    assert (A,B,2*B*(A+w)-1)==(a,b,T)
count=0
for u in range(5,401):
    for T in range(max(10*u+1,u*u+1+(u%2)),2*u*u+2,2):
        Y=(T*T+1)//2-2*u*T+u*u
        x=isqrt(Y)
        if x*x==Y:
            test(u,T,x)
            count+=1
print(count,'general odd-T examples reconstructed through u=400')
