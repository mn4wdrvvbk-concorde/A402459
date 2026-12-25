"""Aggregate coverage from checked logs. A missing row never counts as success."""
from pathlib import Path
from math import prod
from collections import Counter
if not __debug__:raise RuntimeError('Enable assertions')
def rows(p):
 return [list(map(int,s.split())) for s in Path(p).read_text().splitlines() if s.strip()]
source={L:F for name in ('earlier','data') for L,*F in rows('intervals/'+name+'.txt')}
full={1}
for name in ['early','results','extra','720','810','later']:
 path=Path(f'tower/{name}.txt')
 if not path.exists():continue
 for L,count,windows,visits,passed,hits in rows(path):
  F=source[L]
  assert prod(F)==(3**L-1)//2
  c=Counter(F)
  if L%2==0:c[2]-=2
  assert L not in full and all(v>=0 for v in c.values())
  assert count==prod(v+1 for v in c.values()) and windows>0 and visits>=passed>=hits==0
  full.add(L)
small={L for L,k,*rest in rows('intervals/check.log') if k}
big={L for L,k,*rest in rows('intervals/check.log') if k>=3**40}
big.update(L for L,_,_,_,hits in rows('intervals/more.log') if hits==0)
hybrid=set()
for name in ['jobs','boost']:
 for n,f,i,m,*b in rows('hybrid/'+name+'.txt'):
  path=Path(f'hybrid/{n}.log')
  if not path.exists():continue
  r=rows(path)
  if len(r)!=2**f:continue
  assert all(s[:4]==[j,f,n,i] and s[-2:]==[0,0] for j,s in enumerate(r))
  hybrid.add(2*n)
def summary(title,S,start=1,maxL=1800,step=1):
 t=range(start,maxL+1,step)
 gaps=[L for L in t if L not in S]
 print(title,sum(L in S for L in t),'through',(gaps[0]-step if gaps else t[-1]),'first gaps',gaps[:6])
summary('all carries',full)
summary('even, large carry bound',full|big,2,1800,2)
summary('even, H2',full|small|hybrid,2,1800,2)
from rigidity.digit_gap import covered
assert len(full)==1218 and set(range(1,731))<=full and 731 not in full
assert set(range(2,1801,2))-(full|small|hybrid)=={1678}
more={L for L,_,_,_,hits in rows('intervals/more.log') if hits==0}
assert set(range(2,1537,2))<=full|covered|more
odd={L for L,k,*_ in rows('intervals/check.log') if k>=20 and L%2}
odd.update(int(f.stem) for d in ['odd','oddcrt'] for f in Path(d).glob('[0-9][0-9][0-9].log'))
assert set(range(1,900,2))<=full|odd
even={L for L,k,*_ in rows('intervals/check.log') if k>=62 and not L%2}
for n,lim,*_ in rows('evencrt/jobs.txt'):
 assert 2*n in hybrid
 for c in [1,8,12]:
  data=rows(f'evencrt/{n}-{c}.log')
  assert len(data)==2**lim
  assert all(row[:4]==[j,lim,c,n] and row[-2:]==[0,0] for j,row in enumerate(data))
 even.add(2*n)
assert set(range(2,1677,2))<=full|even
print('Verified ledger: 730 consecutive and',len(full)-730,'additional unrestricted lengths')
print('Odd c <= 19 through 899, even c < 62 through 1676')
print('Even c <',9*3**40//4,'through 1536')
print('H2 through 1800 except 1678')
print('Additional unrestricted lengths:',*sorted(L for L in full if L>730))
