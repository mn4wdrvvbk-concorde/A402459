"""Cross-check the ternary tables by their combinatorial sizes and integer determinants."""
from pathlib import Path
from collections import Counter
import math,sys,ast,os
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'reciprocite'))
from audit_eight import canoncheck,expected_mod
if not __debug__:raise RuntimeError('Assertions required')
def rows(name):
    with open(name) as f:
        for l in f:
            if l.strip():yield tuple(map(int,l.split()))
def lean_tables():
    for s,k,file,offset in [('eight',8,'Bridge',6),('ten',10,'Mixed',18)]:
        src=(root/'lean'/f'A402459{file}.lean').read_text()
        literal=src.split(f'def rows{k} : List (List ℕ) :=',1)[1].split(']]',1)[0]+']]'
        values=ast.literal_eval(literal.strip())
        assert sorted(tuple(x-offset for x in t) for t in values)==sorted(rows(root/(s+'_sieve')/'families.txt'))
        print(f'Lean and numerical tables match for {k} terms.')
def key(i,v):
    return i,v[0],tuple(sorted(zip(T[i][1:],v[1:])))
def count(i,v):
    return 3*math.prod(math.comb(n+2,2) for n in Counter(zip(T[i][1:],v[1:])).values())
def check(n,source,reports,parents):
    data=rows(source)
    p,q=next(data)
    polys=[]
    for j in range(p):
        id,size,M,*f=next(data)
        assert j==id and n==size==len(f) and expected_mod(f)==M
        polys.append(tuple(f))
    need=sum(count(i,v)-(n==3) for i,v in parents)
    assert q==need
    valid={key(i,v) for i,v in parents}
    assert len(valid)==len(parents)
    found=set()
    original={}
    for line in data:
        i=line[0];v=line[1:11]
        assert len(line)==13 and all(0<=a<n for a in v) and any(a%3 for a in v)
        assert key(i,tuple(a%(n//3) for a in v)) in valid
        t=T[i];found.add(key(i,v))
        X=[0]*n
        h=max(0,-min(t));h+=h%2
        for e,j in zip(t,v):X[j]+=4*3**(e+h)
        Y=X.copy();Y[0]-=2*3**h;Y[v[0]]+=6*3**(t[0]+h)
        for coeff,j in zip((X,Y),line[11:]):
            assert 0<=j<p and canoncheck(coeff,polys[j])
        original[line[:11]]=set(line[11:])
    assert len(original)==len(found)==q
    pending=list(rows(reports))
    assert len({r[:11] for r in pending})==len(pending)
    for r in pending:
        assert len(r)==19 and {r[11],r[15]}==original[r[:11]]
    print(source,p,'norms',q,'directions',len(pending),'deferred',flush=True)
    return pending
def check_short_residual(i):
    path=f'n9_{i}.in'
    it=rows(path);p,q=next(it);polys=[next(it) for _ in range(p)]
    data=rows(f'more9_{i}.in');m,n=next(data)
    choices=[next(data) for _ in range(m)]
    actual=list(data);expected=list(rows(f'r9_{i}'))
    assert len(actual)==len(expected)==n and not list(rows(f'rest{i}'))
    for now,old in zip(actual,expected):
        assert now[:11]==old[:11] and [choices[j][1:] for j in now[11:]]==[polys[j][1:] for j in (old[11],old[15])]
if __name__=='__main__':
    os.chdir(sys.argv[1] if len(sys.argv)>1 else root/'ten')
    lean_tables()
    T=sorted(rows('ten.txt'))
    assert T==sorted(rows(root/'ten_sieve'/'families.txt'))
    S={a[0] for a in rows('fail4') if a[13]==a[17]==-1}
    assert len(S)==32
    F=check(3,'three.in','fail3',[(i,(0,)*10) for i in S])
    for i in [28,30,32,50,51,52]:
        rest=check(9,f'n9_{i}.in',f'r9_{i}',[(i,v[1:11]) for v in F if v[0]==i])
        if i==30:assert not rest
        if i in (32,51,52):check_short_residual(i)
