"""Audit logged parameters, phase errors and coverage. Not a substitute for exhaustive replay."""
from math import isqrt
from pathlib import Path
import run, more
assert __debug__ and 180*3**75<2**127 and 55*3**76<2**127
def audit(rows):
    counts=[0]*5
    low,high={},{}
    assert 0<len(rows)<=68
    for N,row in enumerate(rows,451):
        n,i,m,r,p,q,P,Q,a,b,L,H,*data=map(int,row.split())
        assert n==N and (i,m)==(run if n<=482 else more).param(n)
        assert i<=62 and m<=76 and r==(n+1)//2+1-i-m and r>=10
        assert p*Q-q*P in (-1,1) and 0<q<Q<3**(i+m)
        R=1<<(4*n+256)
        x=isqrt(18*R*R)//2
        scale=2**40
        for num,den,radius in [(p,q,a),(P,Q,b)]:
            err=abs(num*R-den*x)+den
            assert radius==scale*54*den//(100*3**(i+m))+scale*err*(3**r+8)//(4*R)+500
            assert 500<=radius<scale//4
        assert (m+1)*scale*2*59049 < 2**64
        assert low.setdefault(i,L)==L and high.setdefault((n%2,m,n>482),H)==H
        assert L<10**8 and L*H<2**63 and L and H
        assert len(data)==5 and data==sorted(data,reverse=True) and data[-2:]==[0,0]
        counts=[x+y for x,y in zip(counts,data)]
    print('Exponents 451 through',N,'rows',len(rows))
    print('Phase pairs, low tests passed, recovered, legal, solutions:',*counts)
if __name__=='__main__':audit(Path('search.log').read_text().splitlines())
