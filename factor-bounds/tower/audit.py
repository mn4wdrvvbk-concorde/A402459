"""Audit each recorded length, factor product, divisor count and ledger coverage."""
from collections import Counter
from math import prod
from pathlib import Path
import sys
assert __debug__
folder=Path(__file__).parent
inputs=folder.parent/'intervals'
primes=set(map(int,(inputs/'primes.txt').read_text().split()))
data={}
for file in ['earlier.txt','data.txt']:
    for row in (inputs/file).read_text().splitlines():
        l,*p=map(int,row.split())
        assert l not in data and set(p)<=primes
        data[l]=p
records={}
logs={'early':'early','base':'results','extra':'extra','720':'720','810':'810','later':'later'}
for batch in sys.argv[1:] or logs:
    path=folder/(logs[batch]+'.txt')
    entries=[]
    for row in path.read_text().splitlines():
        l,total,num,visits,suffix,hits=map(int,row.split())
        assert l not in records and prod(data[l])==(3**l-1)//2
        counts=Counter(data[l])
        if l%2==0:
            counts[2]-=2
        assert min(counts.values())>=0
        assert total==prod(e+1 for e in counts.values())
        assert num in (1,4,16,32,128)
        assert 0<=hits==0 and 0<=suffix<=visits<=total*num
        records[l]=(total,num,visits,suffix,hits)
        entries.append(l)
    assert len(entries)=={'early':629,'base':539,'extra':7,'720':1,'810':1,'later':40}[batch]
    print(batch,len(entries),sum(records[l][2] for l in entries),'visits')
if not sys.argv[1:] or {'early','base','extra','720'}<=set(sys.argv[1:]):
    assert set(range(2,731))<=records.keys()
    assert [sum(col) for col in zip(*(records[l] for l in range(2,731)))]==[
        2697908185891970,1408,102876707462,262776802,0]
    print('All lengths from 2 through 730 present')
if not sys.argv[1:]:
    assert 731 not in records
    assert {l for l,p in data.items() if l<900 and 2*prod(p)==3**l-1}-records.keys()=={840}
    assert len(records)==1217
print('Recorded lengths',len(records),'even',sum(l%2==0 for l in records))
print('Totals for assignments, intervals, visits, suffix survivors and hits')
print([sum(col) for col in zip(*records.values())])
