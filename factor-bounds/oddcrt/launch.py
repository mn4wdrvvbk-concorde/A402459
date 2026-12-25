from pathlib import Path
from math import prod,log,ceil
from itertools import product
import sys,subprocess
data={L:f for L,*f in (list(map(int,s.split())) for s in Path('../intervals/data.txt').read_text().splitlines())}
def jobs(L,count):
 n=L//2
 assert L%2
 f=data[L][:count]
 assert len(f)==count and len(set(f))==count
 J=prod(f)
 assert (3**L-1)%(2*J)==0
 s=((n+1)//2+1-log(J,3))/2
 total=max(24,ceil(s+10))
 i=min(40,round(total*.42))
 m=max(10,total-i)
 assert m<=66
 grid=6 if i<=21 else 9 if i<=32 else 11
 for mask,sign in enumerate(product([1,-1],repeat=count)):
  W=sum(t*(J//p)*pow(J//p,-1,p) for t,p in zip(sign,f))%J
  for c in ([7,9,12,13,15] if n%2 else [3,4]):
   yield mask,grid,n,i,m,c,J,W
def run(L,count):
 filename=Path(str(L)+'.log')
 rows=filename.read_text().splitlines() if filename.exists() else []
 for j,(mask,grid,n,i,m,c,J,W) in enumerate(jobs(L,count)):
  if j<len(rows):
   assert list(map(int,rows[j].split()))[:6]==[count,mask,grid,c,n,i]
   continue
  for depth in range(m,67):
   r=subprocess.run(['./oddcrt'+str(grid),*map(str,[n,i,depth,c,J,W])],text=True,stdout=subprocess.PIPE)
   if r.returncode==42:continue
   r.check_returncode()
   row=list(map(int,r.stdout.split()))
   assert len(row)==15 and row[-2:]==[0,0]
   with filename.open('a') as out: print(count,mask,grid,*row,file=out,flush=True)
   break
  else:raise ValueError((L,count,mask))
 print(L,j+1,'complete',flush=True)
if __name__=='__main__':
 for arg in sys.argv[1:]:
  run(*map(int,arg.split(',')))
