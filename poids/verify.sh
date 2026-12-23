#!/bin/sh
# Check the archived data and the links between tables. No long numerical scan.
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 -c 'import sys; sys.exit("Python 3.9+ with assertions required") if sys.version_info < (3, 9) or not __debug__ else None'
python3 petites_longueurs.py
python3 controle_tables.py
(cd eight && python3 recheck8.py)
(cd reciprocite && python3 finish_eight.py)
python3 audit_ten/ternary.py
(cd ten && python3 ../audit_ten/check.py)
(cd ten_long28 && python3 finish28.py)
(cd ten_long50 && python3 finish50.py)
python3 - <<'PY'
from pathlib import Path
def lines(name):
    return [s for s in Path(name).read_text().splitlines() if s.strip()]
def count(name,expected):
    a=lines(name)
    assert len(a)==expected,(name,len(a),expected)
    return a
assert lines('ten/spec.log')[-1]=='All six passed.'
assert lines('ten/rect_out')[-1].startswith('rectangles 24 states 107942480 ')
assert len({r.split()[0] for r in count('ten/fail3',52)})==16
assert len({r.split()[0] for r in count('ten/remain',28)})<=10
for f,c in [('fail2',502),('fail4',1843),('left4',0),('rest32',0),('rest51',0),('rest52',0)]:
    count('ten/'+f,c)
for i,n,r in [(28,43740,2184),(30,24300,0),(32,32400,6),(50,32400,1548),(51,7560,24),(52,25380,72)]:
    count(f'ten/r9_{i}',r)
    log=lines(f'ten/n9_{i}.log')
    last=log[-1].split()
    assert int(log[0].split()[3])==n and int(last[1])==n-r and int(last[3])+int(last[5])==r
records=lines('audit_mix.log')
checks=[line.split() for line in records if line.startswith('checked ')]
boxes={int(i):int(c)*int(b) for i,c,b,*_ in (r.split() for r in lines('ten/rect.in'))}
assert len(checks)==24 and {int(i):int(n) for _,i,n in checks}==boxes
assert sum(int(l.split()[-1]) for l in records if l.startswith('rectangle segment '))==sum(boxes.values())
mix=iter(lines('ten/mix.in'))
p,q=map(int,next(mix).split())
for _ in range(p):next(mix)
data=[list(map(int,r.split())) for r in mix]
assert len(data)==q==5125
covered={tuple(r[:21]) for r in data if set(r[21:])&boxes.keys()}
deferred={tuple(map(int,s.split()[:21])) for s in lines('ten/remain')}
assert len(covered)==36 and len(deferred)==28 and deferred<covered
assert records[0].startswith(f'row traversal {q-len(covered)} rectangle links {len(covered)} states ')
print('Contrôles de cohérence réussis. Les longs calculs numériques se rejouent séparément.')
PY
