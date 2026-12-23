from three import *
f=open('norm4.in');p,q=map(int,next(f).split());A=[next(f).strip() for _ in range(p)]
s=familyset()
U=[list(map(int,l.split())) for l in open('fail4') if int(l.split()[0]) not in s]
ids=sorted(set(a[h] for a in U for h in (11,15)));g={b:i for i,b in enumerate(ids)}
print(len(U),len(ids))
with open('more4.in','w') as F:
 print(len(ids),len(U),file=F)
 for i in ids:print(A[i],file=F)
 for u in U:print(*u[:11],g[u[11]],g[u[15]],file=F)
