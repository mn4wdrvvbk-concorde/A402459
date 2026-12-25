from launch import data,prod,product,subprocess,Path
def cases():
 f=[p for p in data[899] if pow(3,29,p)==1 or pow(3,31,p)==1]
 J=prod(f)
 assert J==(3**29-1)*(3**31-1)//4 and len(set(f))==len(f)==6
 assert all(899%p for p in f) and all(29%p and 31%p for p in (2,3,5))
 assert all(p%29 and p%31 for p in f)
 for j,sign in enumerate(product([1,-1],repeat=6)):
  a=prod(p for p,t in zip(f,sign) if t==1)
  b=J//a
  W=1798*sum(t*pow(1798*(J//p),-1,p)*(J//p) for p,t in zip(f,sign))% (1798*J)
  X=(b-a)//2%899
  X+=899*((2-X)*pow(899,-1,4)%4)
  Y=J*((a+b)//2*pow(J,-1,899)%899)
  if not Y%2:Y+=899*J
  assert X%4==2 and Y%2==1 and (2*X-b+a)%899==(2*Y-b-a)%899==0
  assert W%1798==0 and (W-1)%a==(W+1)%b==Y%J==0
  for c in (7,9,12,13,15):
   yield j,c,J,W,X,Y
if __name__=='__main__':
 path=Path('899.log')
 rows=path.read_text().splitlines() if path.exists() else []
 for j,(mask,c,J,W,X,Y) in enumerate(cases()):
  if j<len(rows):
   assert list(map(int,rows[j].split()))[:2]==[mask,c]
   continue
  for m in range(50,67):
   r=subprocess.run(['./case899',*map(str,[449,34,m,c,J,W,X,Y])],text=True,stdout=subprocess.PIPE)
   if r.returncode==42:continue
   r.check_returncode()
   row=list(map(int,r.stdout.split()))
   assert len(row)==15 and row[-2:]==[0,0]
   with path.open('a') as out: print(mask,*row,file=out,flush=True)
   break
  else:raise ValueError((mask,c))
 print('899',j+1,'complete')
