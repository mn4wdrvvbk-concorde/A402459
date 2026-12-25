"""Audit the archived run and exhaust a smaller family by a direct loop."""
from collections import Counter
from decimal import Decimal,localcontext
from math import prod
from pathlib import Path
from windows import lg,windows
assert __debug__
folder=Path(__file__).parent
records=[list(map(int,l.split())) for l in (folder/'results.txt').read_text().splitlines()]
expected={}
for line in (folder.parent/'intervals'/'data.txt').read_text().splitlines():
    length,*primes=map(int,line.split())
    gap=(3**length-1)//2
    if prod(primes)!=gap:
        continue
    c=Counter(primes)
    if length%2==0:
        c[2]-=2
    size=prod(e+1 for e in c.values())
    if size<=2**40 or length==1458:
        expected[length]=size,c

assert len(records)==len(expected)==539
assert [r[0] for r in records]==list(expected)
assert sum(r[0]%2 for r in records)==108
assert [sum(r[i] for r in records) for i in [1,3,4,5]]==[20470745540076,946478873,2504735,0]
def clean(x):
    while x:
        x,d=divmod(x,3)
        if d==2:return False
    return True

direct=0
for length,size,num,visits,suffix,hits in records:
    n,c=expected[length]
    assert n==size and hits==0 and 0<=suffix<=visits
    if size>2**11 and length!=658:
        continue
    direct+=1
    assert num==1
    scale=1 if length%2 else 2
    power=3**length
    N=(power-1)//(2*scale*scale)
    lo,hi=next(windows(power,1,scale,sum(c.values())))
    divisors=[(1,0)]
    with localcontext() as ctx:
        ctx.prec=80
        for p,e in c.items():
            w=int((Decimal(p).ln()/Decimal(2).ln())*2**21)
            assert w==lg(p)
            divisors=[(d*p**i,z+i*w) for d,z in divisors for i in range(e+1)]
    a=b=0
    for g,w in divisors:
        h=N//g
        if g<h:
            x=(h-g)*scale//2
            s=x*x
            if power//3<=s<=power//2:
                assert lo<=w<=hi
                assert not clean(s)
        if lo<=w<=hi:
            a+=1
            s=((h-g)*scale//2)**2
            b+=clean(s%3**20)
    assert (a,b)==(visits,suffix)
print('Rows checked',len(records),'direct divisor replays',direct)
