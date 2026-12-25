"""Arithmetic data for n = 3^t through t = 6.

The Cunningham Project tables 3- and 3+ supply the listed factors.
The last factors at levels 5 and 6 are recovered by exact division.
The product checks and certify.py make the computation independent
of the table's primality labels.
"""
from math import prod
assert __debug__
A={1:[13],2:[757],3:[109,433,8209],4:[3889,1190701,12557612956332313],
   5:[70957,6627097,21835473162448454819220238921],
   6:[17497,58321,1069604540569,22042143919397906169295955942862036796712960201837095878188469841]}
B={1:[7],2:[19,37],3:[19441,19927],4:[163,208657,224209,1297,5879415781],
   5:[487,59779,2051893,859270843,8638915776957163,572023,5062663,1319934691,116004991998176173],
   6:[2917,10021812319,74789972644573,128802173701412100299505707658931451317,1459]}
for j in range(1,7):
 n=3**j; z=3**(n//3)
 if j>=5:A[j].append((z*z+z+1)//prod(A[j]))
 if j==6:
  h=3**((n//3+1)//2)
  B[j].extend([(z+1-h)//prod(B[j][:-1]),(z+1+h)//B[j][-1]])
 assert prod(A[j])==z*z+z+1 and prod(B[j])==z*z-z+1
F=sorted(sum(A.values(),[])+sum(B.values(),[]),reverse=True)
T=3**729
assert len(set(F))==len(F)==43
assert prod(F)==(T*T-1)//8
if __name__=='__main__':
 for i,p in enumerate(F):
  print(i,len(str(p)),len(str(prod(F[:i+1]))),p if i<5 else '')
