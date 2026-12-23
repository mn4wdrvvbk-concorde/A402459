import A402459FilterB
import A402459FilterD

/-! The split cubic modulus for the remaining equal-position patterns. -/
namespace Ternary.Orders
open Ternary.Jacobi Ternary.Four
set_option maxHeartbeats 1800000

def half (d : ℕ) := (d-1)/2
abbrev splitW := 695856
def splitStates : List ℕ := [517185,202611]
def splitConic : Conic := ⟨3,3,1⟩

theorem half_ok {d : ℕ} (a : Admissible 3 d) :
    d=2*half d + 1 ∧ 3^(half d)%splitW ∈ splitStates := by
  induction a with
  | base => decide
  | two h _ _ => exact (h rfl).elim
  | @three d _ _ ih =>
    obtain ⟨e,m⟩ := ih
    have H : half (d*3)=1+half d*3 := by unfold half at e ⊢;omega
    refine ⟨by omega,?_⟩
    rw [H,pow_add,pow_mul,Nat.mul_mod,Nat.pow_mod (3^(half d))]
    simp only [splitStates,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with h|h <;> rw [h] <;> decide

def splitChoices : List Choice :=
  [⟨4,3,4,1,0⟩,⟨4,9,4,1,1⟩,⟨4,9,4,1,0⟩,⟨4,3,4,1,1⟩,
   ⟨1,6,4,1,0⟩,⟨5,6,-4,1,0⟩,⟨44,135,2,1,0⟩,⟨-44,3,-2,1,1⟩]

def splitCheck (p : Poly) (v : Row) (u : ℕ) : Bool :=
  [1,5].any fun k => splitChoices.any fun s =>
    let t := project p 3 (2*k) s.rotation v
    ((t.1-2*t.2,(-3)*t.2) == (s.c*s.a,s.c*s.b)) &&
      s.check splitConic splitW ((u^k*3^(half k))%splitW)

theorem splitD : outD3.all (fun v => splitStates.all (splitCheck familyD.x v)) := by
  decide +kernel

theorem splitB :
    outB3.all (fun v => v.e==0 || splitStates.all (splitCheck familyB.y v)) := by
  decide +kernel

def splitM (w : ℕ) := 3*w^2+3*w+1

theorem split_rem (w z : ℕ) (hz : z=(3*w^2)^2) :
    (z:ℤ) ≡ -2-3*w [ZMOD (splitM w:ℤ)] ∧
    (splitM w:ℤ) ∣ (z:ℤ)^2+z+1 := by
  rw [Int.modEq_iff_dvd]
  constructor
  · refine ⟨-3*(w:ℤ)^2+3*w-2,?_⟩
    unfold splitM
    rw [hz];push_cast;ring
  · refine ⟨(3*(w:ℤ)^2-3*w+1)*((3*(w:ℤ)^2)^2+3*w^2+1),?_⟩
    unfold splitM
    rw [hz];push_cast;ring

theorem split_large {d : ℕ} (a : Admissible 3 d) : 81 ≤ d := by
  induction a with
  | base => decide
  | two h _ _ => exact (h rfl).elim
  | three _ _ ih => omega

theorem split_block {p : Poly} {v r : Row} {d : ℕ}
    (a : Admissible 3 d) (fit : Fits 3 d v r) (g : p.good r)
    (check : splitStates.all (splitCheck p v)) : False := by
  obtain ⟨ed,ms⟩ := half_ok a
  obtain ⟨k,km,ok⟩ := List.any_eq_true.mp (List.all_eq_true.mp check _ ms)
  obtain ⟨s,_,pass⟩ := List.any_eq_true.mp ok
  simp only [Bool.and_eq_true,beq_iff_eq] at pass
  have K : 2*k ∣ cap 3 ∧ (2*k)^2%3=1 ∧ k=2*half k+1 ∧ 0<k := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at km
    rcases km with rfl|rfl <;> decide
  let w := 3^(half d*k+half k)
  let z := 3^(d*(2*k))
  let m := z^2+z+1
  let t := project p 3 (2*k) s.rotation v
  let s' : Choice := ⟨t.1,t.2,1,1,s.rotation⟩
  have hm : ((conic 3).D:ℤ)*m = (conic 3).num z := by simp [m,conic,Conic.num]
  have line : matchLine p 3 (2*k) v s' := by simp [matchLine,s',t]
  obtain ⟨x,hx⟩ := poly_power (by unfold Supported;omega) K.1 K.2.1 hm rfl fit line g
  have hz : z=(3*w^2)^2 := by
    unfold z w
    rw [← pow_mul,← pow_succ',← pow_mul]
    congr 1
    nlinarith [congrArg (· * k) ed]
  obtain ⟨rem,div⟩ := split_rem w z hz
  have D : (splitM w:ℤ) ∣ m := by unfold m;push_cast;exact div
  have W : 1000 ≤ w := by
    have A : 7 ≤ half d := by
      have L := split_large a
      omega
    apply le_trans (show 1000≤(3:ℕ)^7 by decide)
    exact Nat.pow_le_pow_right (by decide)
      (A.trans ((Nat.le_mul_of_pos_right _ K.2.2.2).trans (Nat.le_add_right _ _)))
  have wc : w ≡ ((3^(half d)%splitW)^k*3^(half k))%splitW [MOD splitW] := by
    unfold w Nat.ModEq
    rw [pow_add,pow_mul,Nat.mod_mod,Nat.mul_mod,Nat.pow_mod (3^(half d)),← Nat.mul_mod]
  have eq : ((splitConic.D:ℤ)*splitM w) = splitConic.num w := by
    simp [splitM,splitConic,Conic.num]
  apply Choice.exclude pass.2 (by decide) eq W wc
  refine ⟨x,(hx.of_dvd D).trans ?_⟩
  change 1*(t.1+t.2*(z:ℤ)) ≡ _ [ZMOD _]
  rw [one_mul]
  apply Int.ModEq.trans ((Int.ModEq.refl t.1).add ((Int.ModEq.refl t.2).mul rem))
  have L : t.1-2*t.2=s.c*s.a := congrArg Prod.fst pass.1
  have R : -3*t.2=s.c*s.b := congrArg Prod.snd pass.1
  rw [Choice.f,mul_add,← L,← mul_assoc s.c,← R]
  unfold Int.ModEq
  congr 1
  ring

theorem excludeD {v r : Row} {d : ℕ}
    (a : Admissible 3 d) (fit : Fits 3 d v r) (g : familyD.good r) (i : nz v) : False := by
  have H := filtered (by unfold Supported;omega) validD3 a fit g i
  exact split_block a fit g.1 (List.all_eq_true.mp splitD _ H)

theorem remainB {v r : Row} {d : ℕ}
    (a : Admissible 3 d) (fit : Fits 3 d v r) (g : familyB.good r) (i : nz v) :
    v ∈ outB3 ∧ v.e=0 := by
  have H := filtered (by unfold Supported;omega) validB3 a fit g i
  refine ⟨H,?_⟩
  rcases Bool.or_eq_true _ _ |>.mp (List.all_eq_true.mp splitB _ H) with h|h
  · exact beq_iff_eq.mp h
  · exact (split_block a fit g.2 h).elim

#print axioms excludeD
#print axioms remainB
end Ternary.Orders
