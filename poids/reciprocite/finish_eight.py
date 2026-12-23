"""Contrôle du retour de chaque cas et des exceptions transitoires."""
from pathlib import Path
import sys
from fast import jac

if not __debug__: raise RuntimeError("Assertions requises")
HERE=Path(__file__).resolve().parent
BASE=Path(sys.argv[1]) if len(sys.argv)>1 else HERE.parent/'eight'
LOG=Path(sys.argv[2]) if len(sys.argv)>2 else HERE
submitted={}
for i in range(3):
    for line in (BASE/f'big{i}.in').read_text().splitlines():
        ident,M,period,*f=map(int,line.split())
        assert ident not in submitted and len(f)==9
        submitted[ident]=(M//24,period,f)
assert len(submitted)==72
entries=(LOG/'quick.log').read_text().splitlines()
errors=(LOG/'exceptions.log').read_text().splitlines()
total=0
seen=set()
for line in entries[:-1]:
    idstr,mstr,pstr,kstr,status=line.split()
    ident,m,p,k=map(int,[idstr,mstr,pstr,kstr])
    assert status=="checked" and 1<=k<8000 and (2636478075000//3)%k==0
    assert ident not in seen and submitted[ident][:2]==(m,p)
    seen.add(ident)
    total+=p+61
assert seen==set(submitted)
assert entries[-1]==f"{len(seen)} checked polynomials and {total} states, {len(errors)} exceptions"
for line in errors:
    a,b,c,idstr,at,jstr,state,zstr=line.split()
    assert [a,b,c,at,state]==['No','witness','for','at','state'] and jstr.startswith('m=')
    ident,j,z=int(idstr),int(jstr[2:]),int(zstr)
    m,period,f=submitted[ident]
    # Cas transitoire uniquement : le retour en 61 n'utilise pas cet indice.
    assert 0<=j<6 and z==pow(3,3**j,m)
    found=False
    for k in range(1,8000,2):
        if (2636478075000//3)%k:continue
        X=pow(3,(k*3**j-1)//2,24*m)
        Y=3*X**2
        value=sum(f[(k*i)%9]*(-Y)**i for i in range(9))
        for sign in (-1,1):
            M=1+27*X**6+sign*9*X**3
            if jac(value,M)==-1:
                found=True
                print('Secours scindé',ident,'indice',j,'k',k,'X',X,'signe',sign,'numérateur réduit',value%M,'module',M)
                break
        if found:break
    assert found
print(len(seen),'cas longs vérifiés,',total,'états,',len(errors),'secours scindé(s).')
