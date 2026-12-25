"""Generate certified integer log bounds for possible leading digits."""
from itertools import product
from math import isqrt, prod
from collections import Counter
from pathlib import Path
import sys

def lg(n):
    # floor(2^21 log_2 n) by repeated squaring with outward rounding
    k = n.bit_length()-1
    scale = 1 << 128
    a = (n*scale) >> k
    b = a+1
    for _ in range(21):
        a,b = a*a//scale,(b*b+scale-1)//scale
        k *= 2
        if a >= 2*scale:
            k += 1
            a,b = a//2,(b+1)//2
        else:
            assert b < 2*scale
    return k

def windows(power,k,scale,count):
    gap = (power-1)//2
    for bits in product([1,0],repeat=k-1):
        p = 1
        for bit in bits:
            p = 3*p+bit
        left = p*power//3**k
        right = (2*p+1)*power//(2*3**k)
        lower = (isqrt(right+gap)-isqrt(right)-1)//scale
        upper = (isqrt(left+gap)-isqrt(left)+scale)//scale
        yield max(0,lg(max(1,lower))-count), lg(upper)

def instance(length,primes):
    power=3**length
    gap=(power-1)//2
    assert prod(primes)==gap
    scale=2 if length%2==0 else 1
    counts=Counter(primes)
    if scale==2:
        counts[2]-=2
    parts=[[],[]]
    sizes=[1,1]
    weights=[0,0]
    for p,e in sorted(counts.items(),reverse=True):
        if not e: continue
        j=min((0,1),key=lambda j:(sizes[j],weights[j]))
        w=lg(p)
        weights[j]+=w*e
        sizes[j]*=e+1
        parts[j].append((p,w,e))
    assert max(weights)<2**32 and max(sizes)<=(2**27 if length==900 else 2**26)
    total=prod(sizes)
    k=1 if total<=2**25 else 3 if total<=2**36 else 5 if total<=2**40 else 6 if total<=2**46 else 8
    print(length,len(parts[0]),len(parts[1]),2**(k-1))
    for part in parts:
        for record in part:
            print(*record)
    for lo,hi in windows(power,k,scale,sum(counts.values())):
        print(lo,hi)

if __name__ == '__main__':
    assert __debug__
    mode=sys.argv[1] if len(sys.argv)>1 else 'base'
    assert mode in ('base','early','extra','720','810','later','900')
    data=Path(__file__).parent.parent/'intervals'/('earlier.txt' if mode=='early' else 'data.txt')
    for line in data.read_text().splitlines():
        length,*primes=map(int,line.split())
        gap=(3**length-1)//2
        if prod(primes)!=gap:
            assert length>730
            continue
        counts=Counter(primes)
        if length%2==0:
            counts[2]-=2
        batch='base' if prod(e+1 for e in counts.values())<=2**40 or length==1458 else 'extra'
        if length<631: batch='early'
        if length in (720,810,900): batch=str(length)
        if batch=='extra' and length not in (672,756,780,792,816,864,880):
            if prod(e+1 for e in counts.values())>2**49: continue
            batch='later'
        if batch==mode:
            instance(length,primes)
