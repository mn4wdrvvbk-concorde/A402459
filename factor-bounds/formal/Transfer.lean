import Descent

namespace Tower

private theorem all_one {t m : ℕ} (hm : m ∣ D 3 t) :
    Nat.ModEq 3 1 m := by
  obtain ⟨k,hk⟩ := hm
  obtain ⟨a,b,ab,_,_,ha,_⟩ := descend Nat.prime_three (by decide) (Nat.zero_le t) hk.symm
  have ha1 : a=1 := Nat.eq_one_of_dvd_one (show a ∣ 1 from ⟨b,ab.symm⟩)
  subst a
  exact ha

private theorem gain {g h a b m : ℕ}
    (hg : Nat.ModEq m a g) (hh : Nat.ModEq m b h)
    (ha : Nat.ModEq 3 1 a) (hh1 : Nat.ModEq 3 1 h)
    (he : Nat.ModEq (m*3) (a*b) (g*h)) : Nat.ModEq (m*3) (a+b) (g+h) := by
  obtain ⟨r,hr⟩ := hg.dvd
  obtain ⟨s,hs⟩ := hh.dvd
  obtain ⟨v,hv⟩ := ha.dvd
  obtain ⟨w,hw⟩ := hh1.dvd
  obtain ⟨z,hz⟩ := he.dvd
  apply Nat.modEq_iff_dvd.mpr
  refine ⟨z-r*w-s*v,?_⟩
  push_cast at *
  linear_combination hz - (h-1:ℤ)*hr - (a-1:ℤ)*hs - (m:ℤ)*r*hw - (m:ℤ)*s*hv

private theorem bound {j t : ℕ} (hj : 1≤j) (ht : j≤t) : j+2 ≤ 3^t := by
  apply le_trans _ (Nat.pow_le_pow_right (by decide : 0<3) ht)
  induction j,hj using Nat.le_induction with
  | base => decide
  | succ k _ ih => rw [pow_succ]; omega

private theorem sameD {j t : ℕ} (hj : 1≤j) (ht : j≤t) :
    Nat.ModEq (3^(j+2)) (D 3 j) (D 3 t) := by
  have cp : (3^(j+2)).gcd 8=1 :=
    ((show Nat.Coprime 3 8 by decide).pow_left _).gcd_eq_one
  apply Nat.ModEq.cancel_left_of_coprime cp
  rw [eight,eight]
  have z (k : ℕ) (hk : j≤k) : Nat.ModEq (3^(j+2)) 0 (N 3 k) := by
    rw [Nat.modEq_iff_dvd' (Nat.zero_le _),Nat.sub_zero]
    unfold N
    rw [show (9:ℕ)=3^2 by decide, ← pow_mul]
    apply pow_dvd_pow
    have := bound hj hk
    omega
  exact ((z j le_rfl).symm.trans (z t ht)).sub
    (Nat.one_le_pow _ _ (by decide : 1≤9)) (Nat.one_le_pow _ _ (by decide : 1≤9))
    (Nat.ModEq.refl 1)

theorem transfer {j t g h u : ℕ} (hj : 1≤j) (ht : j≤t)
    (he : g*h=D 3 t) (hu : u+g+h=3^(3^t)) :
    ∃ a b : ℕ, a*b=D 3 j ∧ a ∣ g ∧ b ∣ h ∧
      Nat.ModEq (3^(j+1)) a g ∧ Nat.ModEq (3^(j+1)) b h ∧
      3^(j+2) ∣ u+a+b := by
  obtain ⟨a,b,ab,ag,bh,ha,hb⟩ := descend Nat.prime_three (by decide) ht he
  refine ⟨a,b,ab,ag,bh,ha,hb,?_⟩
  have a1 := all_one (show a ∣ D 3 j from ⟨b,ab.symm⟩)
  have h1 := all_one (show h ∣ D 3 t from ⟨g,by rw [← he,mul_comm]⟩)
  have eq := gain ha hb a1 h1 (by rw [ab,he,← pow_succ]; exact sameD hj ht)
  rw [← pow_succ] at eq
  have e := eq.add_left u
  rw [← add_assoc,← add_assoc,hu] at e
  exact (e.dvd_iff (dvd_refl _)).mpr (pow_dvd_pow 3 (bound hj ht))

end Tower
#check Tower.transfer
#print axioms Tower.transfer
