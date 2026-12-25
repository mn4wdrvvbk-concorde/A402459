from launch import *
from io import StringIO
f=StringIO()
run(769,6,38,40,6,f)
rows=[list(map(int,s.split())) for s in f.getvalue().splitlines()]
assert len(rows)==64 and all(r[-2:]==[0,0] for r in rows)
print(len(rows),[sum(r[j] for r in rows) for j in range(12,19)])
