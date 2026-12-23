from itertools import combinations_with_replacement as cwr, product
from dirs import pair
import sys
def lifts(t,v):
    groups=[]
    for i,e in enumerate(t):
        if i<3 or (e,v[i])!=(t[i-1],v[i-1]):groups.append(1)
        else:groups[-1]+=1
    for blocks in product(*(cwr(range(2),r) for r in groups)):
        d=tuple(x+2*y for x,y in zip(v,sum(blocks,()))) if any(v) else sum(blocks,())
        if any(d):yield d
def reduce(f):
    r=len(f)//2
    a=f[0]-f[r]
    b=0 if r==1 else f[1]-f[3]
    for k in (2,9):
        while (a or b) and a%k==0 and b%k==0:a//=k;b//=k
    if r==1:return (abs(a),0)
    return max((a,b),(-b,a),(-a,-b),(b,-a))
def tables(H,n,idx=None):
    rows=[tuple(map(int,l.split())) for l in open(f'h{H}.txt')]
    if n==2:starts=[(j,(0,)*(H+2)) for j in range(len(rows))]
    else:starts=[(r[0],r[1:H+3]) for r in (tuple(map(int,line.split())) for line in open(f'f{H}_2'))]
    forms={};data=[]
    for i,v in starts:
        if idx is not None and i not in idx:continue
        for w in lifts(rows[i],v):
            ids=[forms.setdefault(reduce(f),len(forms)) for f in pair(rows[i],w,n)]
            data.append((i,*w,*ids))
    print(len(forms),len(data),H+3,n)
    for a,b in forms:print(a,b)
    for r in data:print(*r)
if __name__=='__main__':tables(*map(int,sys.argv[1:]))
