"""Contrôle du rattachement à chacune des 2184 lignes résiduelles."""
from setup28 import load,rows,Path,raw
if not __debug__: raise RuntimeError("Assertions requises")
d={min(l[11],l[15],key=lambda i: raw[i][2]) for l in load()}
seen=set()
total=0
for mode in ('q','s'):
    inp=rows(Path(mode+'28.in'))
    results=Path(mode+'28.log').read_text().splitlines()
    if mode=='q':
        assert Path('q28.err').read_text()==''
        last=results.pop()
    assert len(results)==len(inp)-1==inp[0][0]
    count=0
    for line,task in zip(results,inp[1:]):
        if mode=='q':
            i,q,p,k,ok=line.split()
            assert ok=='checked' and int(q)*24==raw[int(i)][2]
        else:
            i,q,p,a,k,b,c=line.split()
            assert (a,b,c)==('max_k','failures','0') and int(q)==raw[int(i)][2]
            assert task[3:]==raw[int(i)][3:]
        assert tuple(map(int,(i,q,p)))==task[:3] and 0<int(k)<8000 and (2048*3125*2401)%int(k)==0
        assert int(i) not in seen
        seen.add(int(i))
        count+=int(p)+55
    if mode=='q':assert last==f"{len(results)} checked polynomials and {count} states, 0 exceptions"
    print(mode,len(results),count)
    total+=count
assert len(seen)==438 and seen==d
print('Famille 28, ordre 9, m >= 6,',len(d),'polynômes,',total,'états, 2184 directions couvertes.')
