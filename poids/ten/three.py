import sys
sys.path.insert(0,'../eight')
from directions import *
from p2 import T as TT
# for remaining families all signed coordinates >=-7
def pair3(t,w,n=3):
    q=max(-min(t),0);q+=q%2
    f=[0]*n
    for e,i in zip(t,w):f[i]+=4*3**(e+q)
    g=f.copy()
    g[w[0]]+=2*3**(1+t[0]+q)
    g[0]-=2*3**q
    return tuple(f),tuple(g)
def cases(S):
 for i in sorted(S):
    t=TT[i]
    for w in dirs(t):
        yield (i,*w),pair3(t,w)
def prepare3(cases):
    H={};J=[]
    for a,P in cases:
        b=[]
        for f in P:
            g=canonical(f)
            if g not in H:H[g]=len(H)
            b.append(H[g])
        J.append((a,*b))
    return H,J
def familyset():
    U=[list(map(int,l.split())) for l in open('fail4')]
    return {a[0] for a in U if -2 not in a}
if __name__=='__main__':
    H,J=prepare3(cases(familyset()))
    emit(H,J,'three.in')
