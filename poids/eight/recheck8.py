"""Verification that the long runs cover exactly the deferred directions."""
from pathlib import Path
if not __debug__:raise RuntimeError('Assertions must be enabled')
def lines(name):return [tuple(map(int,l.split())) for l in Path(name).read_text().splitlines() if l.strip()]
def verify(log):
    used=set()
    for n,total,deferred in [(3,31122,19),(9,24984,126)]:
        (p,q),*r=lines('phase%d.in'%n)
        assert q==total and len(r)==p+q
        assert all(row[0]==i and row[1]==n for i,row in enumerate(r[:p]))
        links={tuple(a[:-2]):set(a[-2:]) for a in r[p:]}
        assert len(links)==q
        failures=lines('fail%d'%n)
        assert len(failures)==deferred and len({l[:9] for l in failures})==deferred
        for f in failures:assert links[f[:9]]==set(f[9::4])
    count=0;states=0
    for part in range(3):
        data=lines('big%d.in'%part)
        results=Path(log[part]).read_text().splitlines()
        assert len(data)==len(results)
        for (i,b,h,*coeff),out in zip(data,results):
            assert i not in used
            assert list(r[i])==[i,9,b,*coeff] and 0<h<10**9
            a=out.split()
            assert len(a)==7 and [i,b,h]==list(map(int,a[:3])) and a[3]=='max_k' and a[-2:]==['failures','0']
            used.add(i);states+=h+60-6
    assert len(used)==72
    for f in failures:
        assert links[f[:9]] & used
        count+=1
    assert all(any(i in links[f[:9]] for f in failures) for i in used)
    print(f'31122 cubic directions, 19 refinements, 24984 ninth-order directions, {count} deferred. All covered by {len(used)} long runs ({states} tests at m >= 6).')
if __name__=='__main__':verify(['long%d.log'%i for i in range(3)])
