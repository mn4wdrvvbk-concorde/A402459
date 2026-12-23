from sys import argv
from projection import project,valid
n,d=map(int,argv[1:])
assert n%d==0
T=sorted({project(tuple(map(int,l.split())),d) for l in open('t%d.txt'%n)})
for ok in (True,False):
 U=[t for t in T if valid(t)==ok]
 print(d,ok,len(U))
 with open(('families' if ok else 'reject')+str(d)+'.txt','w') as f:
  for t in U:print(*t,file=f)
