"""Generate one scalar CRT representative per sign pattern and replay each job."""
from pathlib import Path
from math import prod,isqrt
from itertools import product
import sys,subprocess,os
if not __debug__: raise RuntimeError("Enable assertions")
data={L:f for L,*f in (list(map(int,s.split())) for s in Path('../intervals/data.txt').read_text().splitlines())}
jobs=[tuple(map(int,l.split())) for l in Path('jobs.txt').read_text().splitlines()]
def params(n,i,m,c):
 if n==797 and c==8:return 58,50
 if n==877 and c==8:return 65,66
 if n==797 and c>=62:
  i={62:51,65:51,66:50,67:54,75:54,80:55,81:52,82:54,
     108:47,110:53,116:53,126:47,127:47,129:47,135:47,136:47}[c]
  return i,107-i
 return i,m
def signs(n,limit):
 f=sorted(set(data[2*n])-{2},reverse=True)[:limit]
 J=prod(f)
 assert len(f)==limit and J>1 and (3**(2*n)-1)%(2*J)==0
 prime=all(n%p for p in range(2,isqrt(n)+1))
 for sig in product([-1,1],repeat=limit):
  w=sum(e*(J//p)*pow(J//p,-1,p) for e,p in zip(sig,f))%J
  if prime:w+=J*(-w*pow(J,-1,4*n)%(4*n))
  assert all((w-e)%p==0 for e,p in zip(sig,f))
  yield J,w
def run(n,limit,i0,m0,b,carry):
 i,m=params(n,i0,m0,carry)
 path=Path(os.environ.get('EVEN_OUT','.'))/f'{n}-{carry}.log'
 if path.exists():raise FileExistsError(path)
 with path.open('w') as stream:
  for j,(J,w) in enumerate(signs(n,limit)):
   for k in range(m,min(m+15,79)):
    exe='even' if carry<62 else 'extra'
    p=subprocess.run([f'./{exe}{b}',str(n),str(i),str(k),str(J),str(w),str(carry)],stdout=subprocess.PIPE,text=True)
    if p.returncode==42:continue
    p.check_returncode()
    row=list(map(int,p.stdout.split()))
    assert len(row)==17 and row[-2:]==[0,0]
    print(j,limit,carry,*row,file=stream,flush=True)
    break
   else:raise RuntimeError('No valid radius')
 print(n,carry,'complete',flush=True)
if __name__=='__main__':
 for args in jobs:
  if len(sys.argv)>1 and args[0] not in map(int,sys.argv[1:]):continue
  for c in (1,8,12):run(*args,c)
