"""Independent table checks. Python 3.9 or later, without -O."""
from fractions import Fraction
from math import comb,isqrt,prod
from collections import Counter
from pathlib import Path
assert __debug__
rows=[tuple(map(int,l.split())) for l in Path(__file__).with_name('families.txt').read_text().splitlines()]
def square(a):
    return a>=0 and all(isqrt(k)**2==k for k in (a.numerator,a.denominator))
assert len(rows)==len(set(rows))==70
for t in rows:
    assert len(t)==10 and sorted(t[1:])==list(t[1:])
    assert min(t)>=-18 and max(t)<=23
    x2=sum(Fraction(3)**e for e in t)
    y2=x2+(Fraction(3)**(t[0]+1)-1)/2
    assert square(x2) and square(y2)
for p in (2,3,5,7,11):
    print(p,sum(p*prod(comb(c+p-1,c) for c in Counter(a[1:]).values()) for a in rows))
