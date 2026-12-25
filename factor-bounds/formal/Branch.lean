import Transfer

namespace Tower
theorem branch {j t T u x : ℕ} (hj : 1≤j) (ht : j≤t) (hT : T=3^(3^t))
    (hu : 0<u) (hs : u<T) (he : 2*x^2+4*u*T=T^2+2*u^2+1) :
    ∃ a b : ℕ, a*b=D 3 j ∧ 2*a ∣ T-u-x ∧ 2*b ∣ T-u+x ∧
      Nat.ModEq (3^(j+1)) (2*a) (T-u-x) ∧ Nat.ModEq (3^(j+1)) (2*b) (T-u+x) ∧
      3^(j+2) ∣ u+a+b := by
  let y := T-u
  have hy : y+u=T := by unfold y; omega
  have hsq : 2*y^2+1=2*x^2+T^2 := by rw [← hy] at he ⊢; nlinarith
  have hxy : x<y := by
    by_contra! h
    nlinarith [Nat.mul_le_mul h h]
  let d := y-x
  have hd : d+x=y := by unfold d; omega
  have hprod : 2*d*(y+x)+1=T^2 := by rw [← hd] at hsq ⊢; nlinarith
  have hN : T^2=N 3 t := by rw [hT,← pow_mul,mul_comm,pow_mul]; rfl
  have h8 : 8*D 3 t=2*d*(y+x) := by rw [eight,← hN,← hprod,Nat.add_sub_cancel]
  have hh : d*(y+x)%2=0 := by rw [mul_assoc] at h8; omega
  have even : d%2=0 := by
    by_contra hn
    rw [Nat.mul_mod, show d%2=1 by omega, show (y+x)%2=1 by omega] at hh
    contradiction
  obtain ⟨g,hg⟩ : 2 ∣ d := by omega
  obtain ⟨h,hf⟩ : 2 ∣ y+x := by omega
  have hD : g*h=D 3 t := by rw [hg,hf] at h8; linarith only [h8]
  obtain ⟨a,b,ab,ag,bh,A,B,e⟩ := transfer hj ht hD (by omega : u+g+h=3^(3^t))
  change ∃ a b, a*b=D 3 j ∧ 2*a ∣ d ∧ 2*b ∣ y+x ∧ Nat.ModEq (3^(j+1)) (2*a) d ∧ Nat.ModEq (3^(j+1)) (2*b) (y+x) ∧ _
  rw [hg,hf]
  exact ⟨a,b,ab,mul_dvd_mul_left _ ag,mul_dvd_mul_left _ bh,A.mul_left _,B.mul_left _,e⟩
end Tower
#check Tower.branch
#print axioms Tower.branch
