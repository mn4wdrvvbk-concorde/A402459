import subprocess,sys
def param(n):
 h=(n+1)//2
 total=min(129, (h+1+18)//2)
 i=min(62,total-62 if n%2 else total-65)
 m=min(67,total-i)
 i=total-m
 return i,m
if __name__=="__main__":
 for n in range(int(sys.argv[1]),int(sys.argv[2])+1):
  i,m=param(n)
  row=subprocess.check_output(['./direct',str(n),str(i),str(m)],text=True).strip()
  print(row,flush=True)
  assert len(row.split())==17 and row.split()[-1]=='0'
