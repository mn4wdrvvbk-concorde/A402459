"""Finite checks for the exceptional H3 family. Use Python 3.9 or later."""
from itertools import product

def states():
    alive={}
    for p,a in product([1,3,9,11,-7,-5],range(-7,2,2)):
        S={(0,0,0)}
        b={1:1,3:3,9:9,11:7}.get(p,0)
        first=None
        for j in range(1,11):
            t=3**j
            S={(x,y,z) for m,n,l in S for x in (3*m,3*m+1)
               for y in (3*n,3*n+1) for z in (3*l,3*l+1)
               if -16<=16*(2*x-y)-p*t<=8 and -8<=4*(4*z-x)+a*t<=2}
            if j<6:continue
            R={(16*(2*x-y)-p*t,4*(4*z-x)+a*t,20*x-b*t) for x,y,z in S}
            if j<10:
                for d in (3,9):
                    R2 = {(3*i+16*(2*x-y),3*v+4*(4*z-x),3*w+20*x)
                           for i,v,w in (R if d==3 else R2)
                           for x,y,z in product((0,1), repeat=3)
                           if -16000-501*d<=1000*(3*i+16*(2*x-y))<=8000
                           and -8000-64*d<=1000*(3*v+4*(4*z-x))<=2000}
                if any(w < -21 or w+10>21 for i,v,w in R2):
                    raise ArithmeticError("extra digits")
            if j==6:
                first=R
                if R:alive[p,a]=b
            if j==10 and first!=R:raise ArithmeticError("cycle")
            if any(w < -21 or w+10>21 for _,_,w in R):raise ArithmeticError("deviation")
    print("cycles",alive)
    from bisect import bisect_right
    codes=[0]
    for _ in range(14):
        codes=[3*x+d for x in codes for d in [1,2]]
    gap=min(1600*codes[bisect_right(codes,a*3**14//1600)]-a*3**14
            for a in range(1,1600,2))
    if gap*729<=3**14:raise ArithmeticError("gap")
    print("minimum numerator",gap)
    gap3=min(1600*codes[bisect_right(codes,a*3**14//1600)]-a*3**14
             for a in range(3,1600,10))
    if gap3*300<=3**14:raise ArithmeticError("modulo 5 gap")
    print("minimum numerator for odd a congruent to 3 mod 5",gap3)

def forbidden(a):
    for j in range(1,13):
        d,a=divmod(3*a,1600)
        if d==0:return j
    raise ArithmeticError("admissible rational")

def clean(v):
    if v<0:return False
    while v:
        v,x=divmod(v,3)
        if x==2:return False
    return True

def finite(h,r,m,K):
    R=3**r; M=3**(r+h); B=R*M; Z=3*R*B
    cap=16*R+3*M//8+4
    H=3*B+8*R+1
    bound=21*3**K+10
    check=m>=K+6
    U=[0];L=1
    while L<=cap and U:
        t=3*L; inv=pow(16,-1,t)
        U=[x for v in U for x in (v,v+L) if (H-2*x)**2*inv%t>=L]
        if check and t<=3**m:
            U=[x for x in U if min((20*x-10)%t,(10-20*x)%t)<=bound]
        L=t
    for V in U:
        if V>cap or (H-2*V)%4:continue
        delta=(H-2*V)//4
        if delta<=0 or 4*delta>=3*B:continue
        l,z=divmod(delta*delta,Z)
        G=2*V-8*R-l-2
        if clean(G) and clean(Z-1-z):
            raise ArithmeticError((h,r,V,delta))
    return len(U)

def main():
    states()
    print("maximum first zero",max(map(forbidden,range(1,1600,2))))
    for h in range(-11,16):
        J=max(0,-h-1)
        K=abs(h)+5 if h<3 else h+1
        rs=range(max(0,1-h,(83-2*h)//5),2*K+18+J)
        print(h,len(rs),sum(finite(h,r,r-J,K) for r in rs),flush=True)

if __name__=="__main__":
    main()
