from pathlib import Path
import sys
if not __debug__: raise RuntimeError('Assertions required')
def rows(name):
    return [tuple(map(int,l.split())) for l in Path(name).read_text().splitlines() if l.strip()]
def schedule():
    assert rows('ten.txt')==rows('../ten_sieve/families.txt')
    assert len(set(rows('ten.txt')))==70
    data=rows('p2.in')
    (p,q),rest=data[0],data[1:]
    hints=rows('hints2.txt')
    assert (p,q)==(9395,20574) and len(rest)==p+q and len(hints)==p
    with open('two.in','w') as F:
        print(p,q,file=F)
        for (u,s),(h,) in zip(rest[:p],hints):
            assert 0<=h<100000000 and s in (-1,1)
            print(u,s,h,file=F)
        for a in rest[p:]:print(*a,file=F)
def special():
    data=rows('two.in')
    (p,q),rest=data[0],data[1:]
    link={a[:11]:set(a[11:]) for a in rest[p:]}
    hold=rows('fail2')
    assert all(link[a[:11]]=={a[11],a[15]} for a in hold)
    clocks={82307131547:6111576,84374437037:4158220,81934178063:9941796,
            84282497743:3067272,5267656109:1555232}
    skipped=[a for a in hold if a[0]==69]
    assert len(hold)==502 and len(skipped)==6
    seen=set()
    with open('spec.in','w') as F:
        for a in skipped:
            u,s,h=rest[a[15]]
            assert u==a[16] and s==1 and u not in seen
            seen.add(u)
            if u!=85086154633:print(u,s,clocks[u],file=F)
    assert seen==set(clocks)|{85086154633}
if __name__=='__main__':{'two':schedule,'special':special}[sys.argv[1]]()
