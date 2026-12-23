import A402459Quartic
import A402459FilterA

namespace Ternary.Quartic
open Ternary.Orders Ternary.Four
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

def atom (j : ℕ) : ℤ×ℤ :=
  if j=1 then (1,0) else
  if j=3 then (0,1) else
  if j=5 then (-1,1) else
  if j=7 then (-1,0) else
  if j=9 then (0,-1) else (1,-1)

def val (z : ℤ) (p : ℤ×ℤ) := p.1*z+p.2*z^3

theorem small (z : ℤ) {j : ℕ} (hj : j<12) (odd : j%2=1) :
    z^j ≡ val z (atom j) [ZMOD M z] := by
  rw [Int.modEq_iff_dvd]
  rcases (show j=1 ∨ j=3 ∨ j=5 ∨ j=7 ∨ j=9 ∨ j=11 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num [val,atom]
  · exact ⟨-z,by unfold M;ring⟩
  · exact ⟨-z*(z^2+1),by unfold M;ring⟩
  · exact ⟨-z^3*(z^2+1),by unfold M;ring⟩
  · exact ⟨z-z^5*(z^2+1),by unfold M;ring⟩

theorem powers (z : ℤ) (j : ℕ) (odd : j%12%2=1) :
    z^j ≡ val z (atom (j%12)) [ZMOD M z] := by
  have H : z^12 ≡ 1 [ZMOD M z] := by
    rw [Int.modEq_iff_dvd]
    exact ⟨(1-z^6)*(z^2+1),by unfold M;ring⟩
  calc
    _ = z^(j%12+12*(j/12)) := by rw [Nat.mod_add_div]
    _ = z^(j%12)*(z^12)^(j/12) := by rw [pow_add,pow_mul]
    _ ≡ z^(j%12)*(1:ℤ)^(j/12) [ZMOD M z] := (Int.ModEq.refl _).mul (H.pow _)
    _ = z^(j%12) := by rw [one_pow,mul_one]
    _ ≡ _ [ZMOD M z] := small z (by omega) odd

theorem coord {d k i z : ℕ} (hz : z=3^(d*k))
    (dk : k∣i) (I : k^2%12=1) (od : (k*(i%12))%12%2=1) :
    (3:ℤ)^(d*i) ≡ val z (atom ((k*(i%12))%12)) [ZMOD M z] := by
  obtain ⟨u,rfl⟩ := dk
  have E : k*(k*u%12) ≡ u [MOD 12] := by
    calc
      _ ≡ k*(k*u) [MOD 12] := (Nat.ModEq.refl k).mul (by simp [Nat.ModEq])
      _ = k^2*u := by ring
      _ ≡ 1*u [MOD 12] := Nat.ModEq.mul (by rw [Nat.ModEq,I]) (Nat.ModEq.refl u)
      _ = u := one_mul _
  have Z : ((z:ℤ)) = (3:ℤ)^(d*k) := by rw [hz];push_cast;rfl
  rw [E] at od ⊢
  rw [← mul_assoc,pow_mul,← Z]
  exact powers _ _ od

def proj (v : Row) (k : ℕ) : ℤ × ℤ :=
  combine ⟨45,2,6,0⟩ (atom (k*v.e%12)) (atom (k*v.a%12))
    (atom (k*v.b%12)) (atom (k*v.c%12)) (0,0)

def choose (p : ℤ×ℤ) : Mode :=
  if p.1=12 then (if p.2= -49 then .one else .eleven)
  else if p.2=49 then .seven else .five

def legal (v : Row) (k : ℕ) :=
  decide (0<k) && (875875%k == 0) && (k^2%12 == 1) &&
  ((k*v.e)%12%2 == 1) && ((k*v.a)%12%2 == 1) &&
  ((k*v.b)%12%2 == 1) && ((k*v.c)%12%2 == 1) &&
  let info := (choose (proj v k)).info
  proj v k == (info.a,info.b)

def allDiv (v : Row) (k : ℕ) := k∣v.e ∧ k∣v.a ∧ k∣v.b ∧ k∣v.c

theorem trans (g : Row) (d k z : ℕ)
    (div : allDiv g 875875) (even : Even d)
    (hz : z=3^(d*k)) (ok : legal (g.reduce 12) k)
    (y : familyA.y.good ⟨d*g.e,d*g.a,d*g.b,d*g.c⟩) :
    let s := (choose (proj (g.reduce 12) k)).info
    ∃ x : ℤ, x^2 ≡ s.g*s.A z [ZMOD M z] := by
  simp only [legal,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨⟨⟨⟨kp,kd⟩,I⟩,E⟩,A⟩,B⟩,C⟩,eq⟩ := ok
  have dv := Nat.dvd_of_mod_eq_zero kd
  have H := (Int.ModEq.refl (90:ℤ)).mul (coord hz (dvd_trans dv div.1) I E)
  have J := (Int.ModEq.refl (4:ℤ)).mul (coord hz (dvd_trans dv div.2.1) I A)
  have L := (Int.ModEq.refl (12:ℤ)).mul (coord hz (dvd_trans dv div.2.2.1) I B)
  have R := (Int.ModEq.refl (12:ℤ)).mul (coord hz (dvd_trans dv div.2.2.2) I C)
  have G := (((H.add J).add L).add R).add (Int.ModEq.refl (-18))
  obtain ⟨x,hx⟩ := y
  let v := g.reduce 12
  let u := choose (proj v k)
  have V : x^2 ≡ 2*val z (proj v k)-18 [ZMOD M z] := by
    rw [hx]
    apply Int.ModEq.trans G
    unfold Int.ModEq
    apply congrArg (fun t : ℤ => t%M z)
    simp only [proj,combine,val,v,Row.reduce];ring
  have E' : proj v k=(u.info.a,u.info.b) := eq
  rw [E'] at V
  obtain ⟨e,he⟩ := even
  have Z : (z:ℤ)=((3:ℤ)^(e*k))^2 := by
    rw [hz,he,add_mul,pow_add,pow_two]
    push_cast;ring
  refine ⟨x*(3:ℤ)^(e*k),?_⟩
  rw [mul_pow,← Z]
  apply Int.ModEq.trans (V.mul (Int.ModEq.refl _))
  change _ ≡ u.info.g*u.info.A z [ZMOD M z]
  rw [Int.modEq_iff_dvd]
  refine ⟨-2*u.info.b,?_⟩
  cases u <;> norm_num [M,Data.A,Mode.info,val] <;> ring

#print axioms trans
end Ternary.Quartic
