"""Integrity checks for the binary tower inputs and logs. Not a replay."""
from pathlib import Path
import re
def run(directory,e,m,n):
    root=Path(directory)
    for target in map(int,(root/'levels.txt').read_text().split()):
        assert target>e
        qrows=(root/f'q{target}.txt').read_text().splitlines()
        output=(root/f'q{target}.log').read_text().splitlines()
        assert len(qrows)+1==len(output)
        assert output[-1]==f'proved through 2 ^ {target}'
        for q,line in zip(qrows,output):
            i,*qs=map(int,q.split())
            assert i==e and len(qs)>0
            d=m<<i
            for t in qs:assert t>=5 and t%2 and pow(3,2*d,t)==1
            g=re.fullmatch(r'2 \^ (\d+) q (\d+) checked (\d+) unchanged (\d+) extra (\d+)',line)
            deg,k,c,a,r=map(int,g.groups())
            assert deg==e+1 and k==len(qs) and c>0 and a==(n if e<target else 0)
            e+=1
        assert e>=target and r==0
        e=target
    print(n,'representatives, binary moduli and final empty list checked up to',e)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    run('base/calcul/extension',310,3**210*5**8*7**4,42)
    run('base/douze/extension',32,3**25*5**5*7**3,262)
