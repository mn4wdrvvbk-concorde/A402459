from mix import load
import sys
h=int(sys.argv[1])
t=load(f'h{h}.txt')
def key(i,v):return (i,*v[:2],*sorted(zip(t[i][2:],v[2:])))
r=load(f'rem{h}')
keys={key(a[0],a[h+3:2*h+5]) for a in r}
tgt=[a for a in load(f'f{h}_3') if key(a[0],a[1:h+3]) in keys or a[-6]==a[-2]==-1]
ids=sorted(set(j for a in tgt for j in a[-8::4]))
idx={j:i for i,j in enumerate(ids)}
f=open(f'p{h}_3.in')
p,q=map(int,next(f).split())
with open(f'proof{h}.in','w') as F:
 print(len(ids),len(tgt),file=F)
 for i in range(p):
  s=next(f)
  if i in idx:print(idx[i],*s.split()[1:],file=F)
 for a in tgt:print(*a[:-8],idx[a[-8]],idx[a[-4]],file=F)
print('targeted',len(tgt),len(ids))
