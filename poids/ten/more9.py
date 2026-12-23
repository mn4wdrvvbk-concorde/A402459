from pathlib import Path
import sys
n=sys.argv[1]
a=Path(f'n9_{n}.in').read_text().splitlines()
U=list(map(lambda l:tuple(map(int,l.split())),open('r9_'+n)))
ix=sorted({i for r in U for i in [r[11],r[15]]}); ids={k:j for j,k in enumerate(ix)}
with open(f'more9_{n}.in','w') as F:
 print(len(ix),len(U),file=F)
 for j in ix:print(ids[j],*a[j+1].split()[1:],file=F)
 for r in U:print(*r[:11],ids[r[11]],ids[r[15]],file=F)
