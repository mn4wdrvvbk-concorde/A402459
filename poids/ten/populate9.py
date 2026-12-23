from three import *
def case9(U,idx=None):
 for a in U:
    i,*w=a[:11]
    if idx is not None and i not in idx:continue
    for v in dirs(TT[i],3,tuple(w)):
        yield (i,*v),pair3(TT[i],v,9)
if __name__=='__main__':
    U=[list(map(int,l.split())) for l in open('fail3')]
    for i in [28,30,32,50,51,52]:
        H,J=prepare3(case9(U,[i]))
        print("order 9",i,len(H),len(J),flush=True)
        emit(H,J,'n9_%s.in'%i)
