from pathlib import Path
from math import prod
from itertools import product
import sys,subprocess
if not __debug__: raise RuntimeError("Enable assertions")
data={int(s.split()[0]):list(map(int,s.split()[1:])) for s in Path('../intervals/data.txt').read_text().splitlines()}
def setup(n,limit):
 f=sorted(set(data[2*n])-{2},reverse=True)[:limit]
 J=prod(f)
 assert J>1 and (3**(2*n)-1)%(2*J)==0
 for signs in product([-1,1],repeat=len(f)):
  w=sum(e*(J//p)*pow(J//p,-1,p) for e,p in zip(signs,f))%J
  assert all((w-e)%p==0 for e,p in zip(signs,f))
  yield J,w
def run(n,limit,i,m,b,out):
 for j,(J,w) in enumerate(setup(n,limit)):
  for k in range(m,m+15):
   p=subprocess.run([f'./hybrid{b}',str(n),str(i),str(k),str(J),str(w)],stdout=subprocess.PIPE,text=True)
   if p.returncode==42:continue
   p.check_returncode()
   row=list(map(int,p.stdout.split()))
   assert len(row)==17 and row[-2:]==[0,0]
   print(j,limit,*row,file=out,flush=True)
   break
  else:raise RuntimeError('No valid radius')
if __name__=='__main__':
 n,lim,i,m,b=map(int,sys.argv[1:])
 with open(str(n)+'.log','w') as stream:run(n,lim,i,m,b,stream)
