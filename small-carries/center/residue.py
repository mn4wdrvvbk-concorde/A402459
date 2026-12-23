"""Small carries missed by the depth-16 leading or depth-6 trailing tests."""
from audit import top,digits
def valid(odd,c):
 xs={2*x*x%729 for x in range(729)}
 for v in range(729):
  if odd and (not v%3==0 or v%(9 if c<9 else 27)==0):continue
  if (2*v*v+(-1 if odd else 1))%729 not in xs:continue
  if not digits(2*v+(c if odd else -c-1),2,6):continue
  if not digits(v*v,2 if odd else 0,6):continue
  return True
 return False
def check():
 for odd in [False,True]:
  both=[]
  for par in (0,1):
   vals=[c for c in range(3 if odd else 0,20) if valid(odd,c) and top(odd,c,par,16)]
   both.append(vals)
  print('odd' if odd else 'even',both)
  assert both==([[3,4],[7,9,12,13,15]] if odd else [[0,2,4],[0,1,8,12]])
if __name__=='__main__':check()
