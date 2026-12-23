import subprocess
def param(n):
 h=(n+1)//2
 i=62
 return i,(h+1+17)//2-i
if __name__=="__main__":
 for n in range(483,519):
  i,m=param(n)
  row=subprocess.check_output(['./long',str(n),str(i),str(m)],text=True).strip()
  print(row,flush=True)
  assert len(row.split())==17 and row.split()[-1]=='0'
