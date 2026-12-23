"""Small cross-checks for the numerical premises in A402459Session4.lean."""
from pathlib import Path
from math import gcd,isqrt,lcm
from fractions import Fraction
import ast,os
if not __debug__:raise RuntimeError('Assertions required')
os.chdir(Path(__file__).resolve().parent)
def inputs(f):
    return [tuple(map(int,l.split())) for l in Path(f).read_text().splitlines() if l.strip()]
def square(a):
    return all(x>=0 and isqrt(x)**2==x for x in (a.numerator,a.denominator))
D8=120*385**4
D10=2**11*3**6*5**5*7**4
assert D8==2636478075000 and D10==11202105600000
assert [k for k in range(1,8000) if not (D8//3)%k]==[k for k in range(1,8000) if not (D8//33)%k]
for s,n,h,d,name,periods,files in [
    ('eight_sieve',8,6,24*D8,'Bridge',[4,12,24,48,240,720,1440,2880],['lifts.in']),
    ('ten_sieve',10,18,36*D10,'Mixed',[4,12,24,48,240,720,1440,2880,5760,11520,23040],['extra.in','lift57.in'])]:
    root=Path(s)
    T=sorted(inputs(root/'families.txt'))
    assert len(T)==len(set(T))==(18 if n==8 else 70)
    code=Path(f'lean/A402459{name}.lean').read_text()
    txt=code.split(f'def rows{n} : List (List ℕ) :=',1)[1].split(']]',1)[0]+']]'
    assert sorted(tuple(x-h for x in row) for row in ast.literal_eval(txt.strip()))==T
    for t in T:
        assert len(t)==n and -h<=min(t) and t[0]<15 and tuple(sorted(t[1:]))==t[1:]
        X=sum(Fraction(3)**e for e in t)
        assert square(X) and square(X+(Fraction(3)**(t[0]+1)-1)/2)
    assert max(x for t in T for x in t)-min(x for t in T for x in t)<120
    assert len({(t[0]%120,tuple(sorted(i%120 for i in t[1:]))) for t in T})==len(T)
    for f in files:
        for period,p,*mods in inputs(root/f):
            periods.append(period*p)
            assert all(q%2 and 1<q<=10**8 and pow(3,period*p,q)==1 for q in mods)
    assert d%lcm(*periods)==0
    print(n,len(T),'distinct signed rows. Verified shifts, rational squares, periods and modulus bounds.')
for b,p,*mods in inputs('eight_sieve/extra.in'):
    assert all(1<q<=10**8 and q%2 and pow(3,b*p,q)==1 for q in mods)
assert 1020600%3**6==0
print('Auxiliary three-adic period at eight terms verified separately.')

# Match every concrete rectangle to a certificate used by cover_record.
from collections import Counter
proof=Path('lean/A402459Returns.lean').read_text()
certs=ast.literal_eval(proof.split('def records : List Record := ',1)[1].split(']',1)[0]+']')
boxes=Counter((n,c,b,w) for _,c,b,w,kind,n,*rest in inputs('ten/rect.in'))
assert len(boxes)==len(certs)==6 and set(boxes.values())=={4}
assert set(boxes)=={row[:4] for row in certs}
for n,c,b,w,m in certs:
    z=pow(3,2**11*3**6,n)
    assert 0<=w<c and b>0 and not (b%2 or c%2 or w%2)
    assert pow(z,m+1,n)==z
    assert pow(2,c,m)==1 and pow(2,w,m)==pow(3,b,m)>0
assert sum(count*c*b for (_,c,b,_),count in boxes.items())==107942480
print('All 24 rectangles match the six boundary certificates in Lean.')
