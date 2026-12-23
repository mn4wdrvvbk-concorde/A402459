"""Small independent checks on the two ends of the certificate."""
if not __debug__:
    raise SystemExit("Run without -O.")
import sys
sys.argv[1:]=['5','--compare']
from check import D,E,words,tests,jac

def tern(n):
    w=[]
    while n:
        n,d=divmod(n,3)
        w.append(d)
    return w

# Direct expansion, no digit pruning and deliberately loose bounds.
direct=[]
for e in range(1,E+1):
    for H in range(2*D+2):
        N=2*e+H
        for sign in (-1,1):
            for q in range(2,3**D+1,2):
                U=q*3**e+sign
                if not 4*U<3**N<=U**2: continue
                f=(3**N+U)**2
                digits=tern(f)
                if 2 in digits: continue
                ones=[i for i,d in enumerate(digits) if d==1]
                if ones[1]==e and ones[-1]==2*N and ones[-2]-N-e<=D:
                    direct.append((e,H,q,sign))
assert sorted(words)==sorted(direct)
print('Direct enumeration agrees on',len(words),'shapes.')

# Direct tests on actual cyclotomic moduli. Test all directions at two
# valuations and selected multipliers; verify -1 for at least one multiplier.
for ell, representatives in [(2,[(-2,3),(-2,-3),(1,-2)]),(3,[(0,0),(0,-2)])]:
    for a,b in representatives:
        H,q=(4,164) if a==-2 else (1,2)
        for i in range(ell):
            for j in range(ell):
                if i==j==0: continue
                for n in (2,3):
                    m=315 if ell==2 else 280
                    for c in range(1,m+1):
                        if m%c: continue
                        z=3**(c*ell**n)
                        M=(z+1)//2 if ell==2 else z*z+z+1
                        # Shift exponents by multiples of the product of all admissible
                        # multipliers. m/c is a unit mod ell, so rescale the shifts to
                        # direction (i,j) before evaluating the original equation.
                        shift=m*(ell**n)*(m%ell)
                        exp=a+i*shift
                        twice_s=2*b+j*shift
                        T=pow(3,2*exp+H,M)
                        r=T+q*pow(3,exp,M)+1
                        B=(pow(3,twice_s,M)*(2*r*r+3*T*T)-1)*pow(2,-1,M)
                        if jac(B,M)==-1: break
                    else: raise AssertionError((ell,a,b,i,j,n))
print('Direct Jacobi tests agree at valuations 2 and 3.')
