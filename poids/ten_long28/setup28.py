from pathlib import Path
import sys
sys.path.insert(0,'../reciprocite')
from audit_eight import root_any,expected_mod,rows,direct,jac
from collections import Counter
import math
raw=rows(Path('../ten/n9_28.in'))
(P,Q),raw=raw[0],raw[1:]
assert len(raw)==P+Q
def load():
    hold=rows(Path('../ten/r9_28'))
    actual={l[:11]:l[11:] for l in raw[P:]}
    assert len(hold)==len({l[:11] for l in hold})==2184
    assert all(len(l)==19 and l[0]==28 and sorted((l[11],l[15]))==sorted(actual[l[:11]]) and l[13]==l[17]==-2 for l in hold)
    return hold
def period(q):
    z=pow(3,3**61,q)
    L=math.isqrt(q)+1
    short={}
    w=z
    for i in range(L):
        if i and w==z:return i
        short[w]=i
        w=pow(w,3,q)
    B=3**L
    for i in range(1,L+2):
        if w in short:return i*L-short[w]
        w=pow(w,B,q)
    assert False
if __name__=='__main__':
    a=load()
    d={min(l[11],l[15],key=lambda i: raw[i][2]) for l in a}
    periods={}
    tasks=[]
    special=[]
    for j in sorted(d):
        i,n,M,*f=raw[j]
        assert i==j and n==len(f)==9 and expected_mod(f)==M
        q=M//24
        if q not in periods:periods[q]=period(q)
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
    for name,lst in [('q28.in',tasks),('s28.in',special)]:
        print(name,len(lst),sum(r[2]+55 for r in lst),flush=True)
        with open(name,'w') as F:
            print(len(lst),file=F)
            for row in sorted(lst,key=lambda r:r[2]):print(*row,file=F)
