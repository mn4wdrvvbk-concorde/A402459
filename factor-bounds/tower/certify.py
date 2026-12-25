"""Generate or verify PARI/GP primality proofs for the 43 listed integers."""
import ast, os, subprocess, sys
from pathlib import Path
from public import F

def gp(program):
    return subprocess.run([os.environ.get("GP","gp"),"-qf","-s","64000000"],
                          text=True,input=program+"\n",check=True,stdout=subprocess.PIPE).stdout

path=Path(__file__).with_name("certificates.txt")
if sys.argv[1:]==["--generate"]:
    output=gp(f"L={F}; for(i=1,#L,print(primecert(L[i])))")
else:
    output=path.read_text()
certs=[ast.literal_eval(s) for s in output.splitlines()]
assert [c if isinstance(c,int) else c[0][0] for c in certs]==F
assert gp(f"C={certs}; for(i=1,#C,print(primecertisvalid(C[i])))").split()==['1']*len(F)
assert gp(f"L={F}; for(i=1,#L,print(isprime(L[i])))").split()==['1']*len(F)
print(len(F),"certificates and primality tests passed")
if sys.argv[1:]==["--generate"]:
    path.write_text(output)
