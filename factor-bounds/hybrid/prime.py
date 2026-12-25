from launch import *
def lift(n,J,w):
 d=4*n
 assert (3**(2*n)-1)//2%J==0 and pow(J,-1,d)
 return w+J*(-w*pow(J,-1,d)%d)
def boosted(n,limit,i,m,filename):
 path=Path(filename)
 lines=path.read_text().splitlines() if path.exists() else []
 for j,(J,w) in enumerate(setup(n,limit)):
  if j<len(lines):
   assert list(map(int,lines[j].split()))[:4]==[j,limit,n,i]
   continue
  for k in range(m,81):
   w1=lift(n,J,w)
   p=subprocess.run(['./boost11',str(n),str(i),str(k),str(J),str(w1)],stdout=subprocess.PIPE,text=True)
   if p.returncode==42:continue
   p.check_returncode()
   row=list(map(int,p.stdout.split()))
   assert len(row)==17 and row[-2:]==[0,0]
   with path.open('a') as out: print(j,limit,*row,file=out,flush=True)
   break
  else:raise RuntimeError('No valid radius')
if __name__=='__main__':
 n,lim,i,m=map(int,sys.argv[1:])
 boosted(n,lim,i,m,str(n)+'.log')
