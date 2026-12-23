from gen4 import *
f=open('four.in');p,q=map(int,next(f).split())
forms=[tuple(map(int,next(f).split())) for _ in range(p)]
rows=[l.strip() for l in f if not l.startswith("69 ")]
used={int(h) for l in rows for h in l.split()[-2:]}
print(p,len(rows))
for j,(a,b,m) in enumerate(forms):
 if not m or j not in used:print(0,0,0,0,0,0,0);continue
 g=gcd(a,b);A=a//g;B=b//g
 n=A*A+B*B
 if n%2==0:n//=2
 assert n%2==1
 def eps(t):
    if (A+t)%2:return 1 if (A+t)%8 in (1,7) else -1
    return -1 if n%8==5 and (A+t)%4==2 else 1
 print(m,m//n,n,A,B,eps(B),eps(-B))
for l in rows:print(l)
