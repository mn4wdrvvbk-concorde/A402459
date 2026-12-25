from pathlib import Path
import subprocess,os
if not __debug__: raise RuntimeError("Enable Python assertions")
P=list(map(int,Path('primes.txt').read_text().split()))
assert sorted(set(p for s in Path('data.txt').read_text().splitlines() for p in list(map(int,s.split()))[1:]))==P
for j in range(0,len(P),25):
 Q=P[j:j+25]
 program=f'L={Q}; for(i=1,#L,print(isprime(L[i])))\n'
 out=subprocess.run([os.environ.get('GP','gp'),'-qf','-s','256000000'],input=program,text=True,capture_output=True,check=True)
 assert out.stdout.split()==['1']*len(Q),(Q,out.stdout,out.stderr)
 print(j+len(Q),flush=True)
