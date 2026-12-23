from itertools import product
from pathlib import Path
import sys
if hasattr(sys, 'set_int_max_str_digits'): sys.set_int_max_str_digits(0)
Ds=[(4,[5]),(12,[7,13,73]),(60,[11,31,61,271,1181,4561]),(120,[41,241]),(240,[17,97,193,577,769,4801]),(120,[]),(840,[29,43,71,211,281,337,421,547]),(2520,[19,37,127,181,631]),(12600,[101,151,601,701,1201,1801,2551]),(37800,[109,379,433,541,4591]),(113400,[163,811,1297,2593,3889,4051,8101]),(793800,[197,491,1471,2647,3529,4019]),(8731800,[23,67,89,331,463,617,661,991,1321]),(43659000,[251,751,2251,3001,7001,8501,21001]),
(87318000,[17,97,113,193]),(174636000,[353,2113,4001,7841,14561]),
(349272000,[449,1153,1601,2689]),(698544000,[641,1409,9857,10753,15361]),
(1397088000,[257,14081,23041]),(2794176000,[12289,17921,18433])]
prev=1
X=[(0,0,0,0)]
out=['''import A402459Four

/-! Generated tables; checked by kernel reduction alone. -/
namespace Ternary.Four
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
''']
def fmt(l):return '⟨'+','.join(map(str,l))+'⟩'
def ls(arr):return '[\n  '+',\n  '.join(map(fmt,arr))+']'
for d,qs in Ds:
 if d==120 and prev==240:
  X=sorted(set(tuple(x%120 for x in u) for u in X))
  out.append(f"""
def base120 : List Row := {ls(X)}

theorem project120 {{r : Row}} {{x y : ℕ}} (h : Candidate r x y) :
    r.reduce 120 ∈ base120 := by
  have P : table240.all (fun a => base120.contains (a.reduce 120)) = true := by decide +kernel
  have H := List.all_eq_true.mp P (r.reduce 240) (sieve240 h)
  simpa only [List.contains_iff_mem, Row.reduce,
    Nat.mod_mod_of_dvd _ (by decide : 120 ∣ 240)] using H
""")
  prev=120
  continue
 X=[tuple(a+prev*b for a,b in zip(u,v)) for u in X for v in product(range(d//prev),repeat=4)]
 X=[u for u in X if u[0]%2==0 and u[1]%2==0 and sum(pow(3,a,8) for a in u)%8==2*u[0]%8]
 masks=[]
 for q in qs:
  assert pow(3,d,q)==1
  S=set(x*x%q for x in range(q))
  t=next(i for i in range(1,q) if pow(3,i,q)==1)
  masks.append((t,q,sum(1<<j for j in S),sum(1<<((2*j+1)%q) for j in S)))
  A={a:pow(3,a,q) for a in set(b for u in X for b in u)}
  X=[u for u in X if (x:=sum(A[a] for a in u)%q) in S and (x+(3*A[u[0]]-1)*((q+1)//2))%q in S]
 print(d,len(X))
 st='start r' if prev==1 else f'sieve{prev} h'
 old='base120' if d==840 else 'table'+str(prev)
 if d==840:st='project120 h'
 out.append(f'''
def masks{d} : List Mask := {ls(masks)}

def table{d} : List Row := {ls(X)}

theorem valid{d} : (masks{d}.all (Mask.cert {d})) = true := by decide +kernel
theorem check{d} : ({old}.all (check {prev} {d//prev} masks{d} table{d})) = true := by decide +kernel

theorem sieve{d} {{r : Row}} {{x y : ℕ}} (h : Candidate r x y) :
    r.reduce {d} ∈ table{d} :=
  step h masks{d} (d:={prev}) (f:={d//prev}) (by decide) (by decide) (by decide)
    valid{d} check{d} ({st})
''')
 prev=d

end=698544000
trim=sorted(set(tuple(x%end for x in t) for t in X))
assert len(trim)==4
out.append(f"""
def finalRows : List Row := {ls(trim)}

theorem finalSieve {{r : Row}} {{x y : ℕ}} (h : Candidate r x y) :
    r.reduce {end} ∈ finalRows := by
  have P : table{prev}.all (fun a => finalRows.contains (a.reduce {end})) = true := by decide +kernel
  have H := List.all_eq_true.mp P (r.reduce {prev}) (sieve{prev} h)
  simpa only [List.contains_iff_mem, Row.reduce,
    Nat.mod_mod_of_dvd _ (by decide : {end} ∣ {prev})] using H

end Ternary.Four""")
Path('A402459Tables.lean').write_text('\n'.join(out)+'\n')
