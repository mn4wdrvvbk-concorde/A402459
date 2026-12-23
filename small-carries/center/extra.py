from subprocess import check_output
import sys
def params(odd,n,c):
 if not n%2:return
 h=(n+1)//2
 total=max((h+1)//2+10,round(.566*h+4))
 if odd:
  i=min(40,round(.405*total))
  m=min(66,total-i)
 else:
  i=min(60,round((total+(6 if c==8 else -4))/2))
  m=min(66,total-i)
 return i,m
if __name__=="__main__":
 odd=sys.argv[1]=='odd'
 for n in range(int(sys.argv[2]),int(sys.argv[3])+1):
  for c in ([7,9,12,13,15] if odd else [8,12]):
   args=params(odd,n,c)
   if args:
    result=check_output(['./small_'+sys.argv[1],str(n),*map(str,args),str(c)],text=True).strip()
    print(result,flush=True)
    assert len(result.split())==15 and result.split()[-1]=='0'
