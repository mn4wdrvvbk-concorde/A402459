from subprocess import check_output
import sys
def params(odd,n,c):
 h=(n+1)//2
 if n%2 and odd or not odd and c and (c==3 or n%2!=int(c==1)):
  if n>87:return
  return (7,min(h-8,35))
 total=max((h+1)//2+9,round(.566*h+4))
 if odd:
  i=min(40,round(.405*total))
  m=min(66,total-i)
 else:
  bias={0:0 if n%2 else 7,1:5,2:-6,4:4}[c]
  i=min(60,round((total-bias)/2))
  m=min(66,total-i)
 return i,m
def run(k,n,c):
 args=params(k=='odd',n,c)
 if not args:return
 cmd=['./dual_'+k,str(n),*map(str,args),str(c)]
 r=check_output(cmd,text=True).strip()
 print(r,flush=True)
 a=list(map(int,r.split()))
 assert len(a)==15 and a[-1]==0
 if args[0]==7:assert a[10]==0
if __name__=='__main__':
 k=sys.argv[1]
 for n in range(int(sys.argv[2]),int(sys.argv[3])+1):
  for c in map(int,sys.argv[4:]):run(k,n,c)
