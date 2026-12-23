import sys
from pathlib import Path
h,n=int(sys.argv[1]),int(sys.argv[2])
def rows(f):
 for line in open(f):yield tuple(map(int,line.split()))
u=rows(f'p{h}_{n}.in');m,q,*opts=next(u)
data=[next(u) for _ in range(m)]
r=[a for a in rows(f'f{h}_{n}') if -2 in (a[-6],a[-2])]
ids=sorted(set(a[j] for j in [-8,-4] for a in r));idx={a:i for i,a in enumerate(ids)}
print(len(ids),len(r),*opts)
for i in ids:
 if n in [3,9]:print(idx[i],*data[i][1:])
 else:print(*data[i])
for a in r:print(*a[:-8],idx[a[-8]],idx[a[-4]])
