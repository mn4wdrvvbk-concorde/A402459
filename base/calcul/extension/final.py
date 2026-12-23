"""Count admissible interior positions without generating any digit string."""
from collections import Counter
import sys
if not __debug__: raise RuntimeError("Enable Python assertions")
def main(e):
    D=2**e*3**210*5**8*7**4
    roots=[list(map(int,l.split())) for l in open('roots.txt')]
    assert len(roots)==42 and e>=310 and 2*D+3<=10**15334
    for a,b,*r in roots:
        assert 3<=a<=15 and a%2==1 and b%2==0 and abs(b)<=15
        s=b+(D if b<2 else 0)
        for L in (a,a+D):
            if L<17:continue
            assert any((L-2-t)//D - (s-t)//D < n for t,n in Counter(r).items())
    print('v2 >=',e,'| D =',D,'| L >=',2*D+3,'| L > 10^'+str(len(str(2*D))-1))
if __name__=='__main__':main(int(sys.argv[1]))
