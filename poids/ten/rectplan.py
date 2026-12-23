from pathlib import Path
lines=Path('mix.in').read_text().splitlines()
R={int(r[0]):list(map(int,r[1:])) for r in map(str.split,open('rectangles.txt'))}
selected={}
for l in open('remain'):
    u=list(map(int,l.split()))
    opts=[]
    for j in (21,24,27,30):
        i,m,status=u[j:j+3]
        if status==0 and R[m][-1]>0:opts.append((R[m][-1],i,m))
    _,i,m=min(opts)
    sz,b,*coeff=map(int,lines[1+i].split())
    assert b==m and sz==4
    selected[i]=(i,*R[m][:3],sz,b,*coeff)
with open('rect.in','w') as F:
 for a in sorted(selected.values(),key=lambda z:z[1]*z[2]):print(*a,file=F)
print(len(selected),sum(x[1]*x[2] for x in selected.values()))
