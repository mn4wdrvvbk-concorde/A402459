from pathlib import Path
import sys
sys.path.insert(0,'../reciprocite')
from audit_eight import root_any,expected_mod,rows,direct,jac
from collections import Counter
import math
raw=rows(Path('../ten/n9_50.in'))
(P,Q),raw=raw[0],raw[1:]
assert len(raw)==P+Q
def load():
    hold=rows(Path('../ten/r9_50'))
    actual={l[:11]:l[11:] for l in raw[P:]}
    assert len(hold)==len({l[:11] for l in hold})==1548
    assert all(len(l)==19 and l[0]==50 and sorted((l[11],l[15]))==sorted(actual[l[:11]]) and -2 in (l[13],l[17]) for l in hold)
    return hold
def choose(l):
    return min((l[i] for i in (11,15) if l[i+2]==-2),key=lambda j:raw[j][2])
if __name__=='__main__':
    a=load()
    d={choose(l) for l in a}
    if sys.argv[1:]==['modules']:
        for q in sorted({raw[i][2]//24 for i in d}): print(q)
        sys.exit(0)
    periods=dict(rows(Path('periods.log')))
    tasks=[]
    special=[]
    for j in sorted(d):
        i,n,M,*f=raw[j]
        assert i==j and n==len(f)==9 and expected_mod(f)==M
        q=M//24
        assert q in periods
        try:w=root_any(f,q)
        except ValueError:
            special.append((i,M,periods[q],*f))
            continue
        signs=[]
        for k in range(18):
            if k%3==0:signs.append(0);continue
            u=q*(((3 if k%2 else 9)*pow(q,-1,24))%24)
            s=direct(f,k,u)
            assert abs(s)==1
            signs.append(s)
            for x in (6,17,99):
                Y=pow(3,k*3**x,M)
                assert direct(f,k,Y)==s*jac(1-Y*pow(w,-k,q),q)
        tasks.append((i,q,periods[q],pow(w,-1,q),*signs))
    for name,lst in [('q50.in',tasks),('s50.in',special)]:
        print(name,len(lst),sum(r[2]+55 for r in lst),flush=True)
        with open(name,'w') as F:
            print(len(lst),file=F)
            for row in sorted(lst,key=lambda r:r[2]):print(*row,file=F)
