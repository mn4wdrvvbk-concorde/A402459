"""Small independent exhaustive cross-check. Run with both binaries in cwd."""
from math import isqrt
from subprocess import check_output
assert __debug__
def digits(x,k,ban):
    return all(x//3**j%3!=ban for j in range(k))
def test(prog,n,i,m):
    row=list(map(int,check_output(['./'+prog,str(n),str(i),str(m)]).split()))
    _,_,_,r,p,q,P,Q,a,b,*expected=row
    T,S,B,V=3**n,3**i,3**m,3**r
    D=S*V
    low=[(v,x) for v in range(1,729) if digits(2*v-1,6,2) and digits(v*v,6,0)
         for x in range(0,243,3) if (2*x*x-1-2*v*v)%729==0]
    assert set(v for v,x in low)=={20,142,412}
    for j in range(6,i):
        d=3**j
        low=[(v,x) for w,y in low for v in range(w,3*d,d)
             if (2*v-1)//d%3!=2 and v*v//d%3!=0 for x in range(y,d,d//3)
             if (2*x*x-1-2*v*v)%(3*d)==0]
    high=[(0,0)]
    F=9*3**(n%2)
    for j in range(1,m+1):
        H=3**j
        def ok(t,w):
            E=4*H*w-F*t*t
            return -4*H<E and (4*E<=F*(4*t+1)-8*H if prog=='long' else 500*E<F*(501*t+126)-998*H)
        high=[(t,w) for c,e in high for t in (3*c,3*c+1) for w in (3*e+1,3*e+2) if ok(t,w)]
    # Different precision, one rounding, all pairs, no binning.
    R=10**(3*n)
    A=isqrt(9*R*R//2)
    M=4*B*S*R
    pairs=mid=late=legal=solutions=0
    bot=[(v,x,4*B*(2*A*v+3*R*x)) for v,x in low]
    for t,w in high:
        C=A*(4*B*(T-t*D)-4*w-3)-A*V*B*S
        for v,x,off in bot:
            e=q*(C-off)+p*R*V*B*S
            k=(e+M//2)//M
            if (abs(e-k*M)<<40)>a*M:continue
            f=Q*(C-off)+P*R*V*B*S
            l=(f+M//2)//M
            if (abs(f-l*M)<<40)>b*M:continue
            pairs+=1
            K=(p*Q-P*q)*(Q*k-q*l)
            if (K+t)%2:continue
            u=v+S*((t*V+K)//2)
            if not (digits((2*u-1)//S,10,2) and digits(u*u//S,10,0)):continue
            mid+=1
            if not -2<=K<=V//2+1:continue
            late+=1
            if not (0<10*u<T and u*u<T and digits(2*u-1,n,2) and digits(u*u,n,0)):continue
            legal+=1
            Y=(T*T+1)//2-2*u*T+u*u
            solutions+=isqrt(Y)**2==Y
    values=[len(low),len(high),pairs,mid,late,legal,solutions]
    print(prog,n,i,m,*values,flush=True)
    assert values==expected,(values,expected)
for prog in ['direct','long']:
    for n in [192,193]:
        test(prog,n,23,28)
