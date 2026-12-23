import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.GCD.Basic

/-! Algebraic part of the auxiliary divisor test in A402459 R3.H2.
The continued fraction cutoff and the asymptotic claims are not used here. -/
namespace AuxiliaryFactor

private theorem split {U d f : ℕ} (hd : 0 < d) (hp : f % 2 = d % 2)
    (he : d*f = 2*U*(U+1)) :
    ∃ a b p q : ℕ, a*b=d ∧ a*q=U ∧ b*p=U+1 ∧ f=2*p*q := by
  have hh : f%2=0 := by
    have hz : d*f%2=0 := by rw [he, mul_assoc]; omega
    rw [Nat.mul_mod, hp] at hz
    by_cases h : d%2=0
    · omega
    have h1 : d%2=1 := by omega
    rw [h1] at hz
    contradiction
  obtain ⟨r, hr⟩ : ∃ r, f=2*r := ⟨f/2, by omega⟩
  have hdiv : d ∣ U*(U+1) := by
    refine ⟨r, ?_⟩
    rw [hr] at he
    nlinarith
  obtain ⟨a,b,⟨q,hq⟩,⟨p,hp'⟩,hab⟩ := Nat.dvd_mul.mp hdiv
  refine ⟨a,b,p,q,hab,hq.symm,hp'.symm,Nat.mul_left_cancel hd ?_⟩
  rw [he, hp', hq, ← hab]
  ring

theorem identities {a b l v U u : ℤ}
    (h1 : a*(b+v)=U) (h2 : b*(a+l)=U+1)
    (h3 : a*b+2*(a+l)*(b+v)=2*(2*U+1-u)) :
    l*b-v*a=1 ∧ a*b-2*l*v=2*u ∧
    U+1-2*u=l*(b+2*v) ∧ U-2*u=v*(a+2*l) ∧
    (a^2-2*l^2)*(b^2-2*v^2)=4*u^2-2 ∧
    (a^2-2*l^2)*b=2*u*a-2*l ∧ (a^2-2*l^2)*v=2*u*l-a := by
  have hd : l*b-v*a=1 := by linear_combination h2 - h1
  have hu : a*b-2*l*v=2*u := by linear_combination 2*h1+2*h2-h3
  refine ⟨hd,hu,?_,?_,?_,?_,?_⟩
  · linear_combination hu - h2
  · linear_combination hu - h1
  · linear_combination (a*b-2*l*v+2*u)*hu - 2*(l*b-v*a+1)*hd
  · linear_combination a*hu - 2*l*hd
  · linear_combination l*hu - a*hd

theorem factor {T u x : ℕ} (ht : 1 < T) (ho : T%2=1) (hu : u<T)
    (he : 2*x^2+4*u*T=T^2+2*u^2+1) :
    ∃ a b l v : ℤ, 0<a ∧ 0<b ∧
      a*b=(T:ℤ)-u-x ∧ l*b-v*a=1 ∧ a*b-2*l*v=2*(u:ℤ) ∧
      ((T/2:ℕ):ℤ)+1-2*u=l*(b+2*v) ∧ ((T/2:ℕ):ℤ)-2*u=v*(a+2*l) ∧
      (a^2-2*l^2)*(b^2-2*v^2)=4*(u:ℤ)^2-2 ∧
      (a^2-2*l^2)*b=2*(u:ℤ)*a-2*l ∧ (a^2-2*l^2)*v=2*(u:ℤ)*l-a := by
  let y := T-u
  let U := T/2
  have hy : y+u=T := by unfold y; omega
  have hT : T=2*U+1 := by unfold U; omega
  have hsq : y^2=x^2+2*U*(U+1) := by
    have e : 2*y^2+1=2*x^2+T^2 := by rw [← hy] at he ⊢; nlinarith
    rw [hT] at e
    nlinarith
  have hxy : x<y := by
    by_contra! h
    have hU : 0<U := by omega
    nlinarith [Nat.mul_le_mul h h]
  let d := y-x
  have hd : d+x=y := by unfold d; omega
  have hd0 : 0<d := by omega
  have hprod : d*(y+x)=2*U*(U+1) := by rw [← hd] at hsq ⊢; nlinarith
  obtain ⟨a,b,p,q,h1,h2,h3,h4⟩ := split hd0 (by omega : (y+x)%2=d%2) hprod
  have ha : 0<a := Nat.pos_of_mul_pos_right (h1.symm ▸ hd0 : 0<a*b)
  have hb : 0<b := Nat.pos_of_mul_pos_left (h1.symm ▸ hd0 : 0<a*b)
  have e1 : (a:ℤ)*b=d := by exact_mod_cast h1
  have e2 : (a:ℤ)*q=U := by exact_mod_cast h2
  have e3 : (b:ℤ)*p=(U:ℤ)+1 := by exact_mod_cast h3
  have e4 : (y:ℤ)+x=2*(p:ℤ)*q := by exact_mod_cast h4
  refine ⟨a,b,(p:ℤ)-a,(q:ℤ)-b,by omega,by omega,by omega,?_⟩
  apply identities
  · rw [add_sub_cancel]; exact e2
  · rw [add_sub_cancel]; exact e3
  · rw [add_sub_cancel, add_sub_cancel, e1, ← e4]
    omega

end AuxiliaryFactor
#check AuxiliaryFactor.factor
#print axioms AuxiliaryFactor.factor
