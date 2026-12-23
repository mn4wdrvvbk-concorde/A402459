import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Ordinary Jacobi-symbol obstructions at the cubic cyclotomic polynomial. -/
namespace Ternary.Cubic
open scoped NumberTheorySymbols

def M (z : ℕ) := z^2 + z + 1

theorem M_mod {z : ℕ} (a : z%24=3 ∨ z%24=9) :
    M z % 24 = 13 ∨ M z % 24 = 19 := by
  unfold M
  rw [Nat.add_mod, Nat.add_mod (z^2), Nat.pow_mod]
  rcases a with h|h <;> rw [h] <;> decide

theorem M_mod_odd {z : ℕ} (a : z%24=3) : M z % 24 = 13 := by
  unfold M
  rw [Nat.add_mod, Nat.add_mod (z^2), Nat.pow_mod, a]

theorem M_mod_even {z : ℕ} (a : z%24=9) : M z % 24 = 19 := by
  unfold M
  rw [Nat.add_mod, Nat.add_mod (z^2), Nat.pow_mod, a]

theorem J_two {z : ℕ} (a : z%24=3 ∨ z%24=9) : J(2 | M z) = -1 := by
  have B := M_mod a
  rw [jacobiSym.mod_right _ (show Odd (M z) by rw [Nat.odd_iff]; omega),
      show 4*(2:ℤ).natAbs = 8 by decide]
  rcases (show M z % 8 = 5 ∨ M z % 8 = 3 by omega) with h|h <;> rw [h] <;> norm_num

theorem J_minus {z : ℕ} {a : ℕ} (h : M z % 4 = a) (b : a=1 ∨ a=3) :
    J(-1 | M z) = if a=1 then 1 else -1 := by
  rw [jacobiSym.mod_right _ (show Odd (M z) by rw [Nat.odd_iff]; omega),
      show 4*(-1:ℤ).natAbs = 4 by decide, h]
  rcases b with rfl|rfl <;> norm_num

theorem J_three {z : ℕ} (a : z%24=9) : J(3 | M z) = -1 := by
  have B := M_mod_even a
  rw [jacobiSym.mod_right _ (show Odd (M z) by rw [Nat.odd_iff]; omega),
      show 4*(3:ℤ).natAbs = 12 by decide,show M z % 12 = 7 by omega]
  norm_num

theorem M_jac {z : ℕ} : J((M z:ℤ) | z+2) = J(3 | z+2) := by
  apply jacobiSym.mod_left'
  change (M z:ℤ) ≡ 3 [ZMOD (↑(z+2:ℕ):ℤ)]
  rw [Int.modEq_iff_dvd]
  refine ⟨1-(z:ℤ),?_⟩
  unfold M
  push_cast
  ring

theorem J_z {z : ℕ} (a : z%24=3 ∨ z%24=9) : J((z:ℤ)+2 | M z) = -1 := by
  have B := M_mod a
  have C : Odd (z+2) := by rw [Nat.odd_iff]; omega
  rw [show (z:ℤ)+2=((z+2:ℕ):ℤ) by push_cast; rfl]
  rcases a with h|h
  · have D := M_mod_odd h
    rw [jacobiSym.quadratic_reciprocity_one_mod_four (show (z+2)%4=1 by omega) (show Odd (M z) by rw [Nat.odd_iff];omega)
       ,M_jac, jacobiSym.mod_right _ C,
       show 4*(3:ℤ).natAbs = 12 by decide,show (z+2)%12 = 5 by omega]
    norm_num
  · have D := M_mod_even h
    rw [jacobiSym.quadratic_reciprocity_three_mod_four
        (show (z+2)%4=3 by omega) (show M z % 4=3 by omega), M_jac,
        jacobiSym.mod_right _ C, show 4*(3:ℤ).natAbs = 12 by decide,show (z+2)%12 = 11 by omega]
    norm_num

theorem J_four {z : ℕ} (a : z%24=9) (c : z%7=1) : J(4-(z:ℤ) | M z) = 1 := by
  have B := M_mod_even a
  have h : Odd (z-4) := by rw [Nat.odd_iff];omega
  have E : J((M z:ℤ) | z-4) = J(21 | z-4) := by
    apply jacobiSym.mod_left'
    change (M z:ℤ) ≡ 21 [ZMOD (↑(z-4:ℕ):ℤ)]
    rw [Int.modEq_iff_dvd]
    refine ⟨-((z:ℤ)+5),?_⟩
    rw [Int.natCast_sub (show 4 ≤ z by omega)]
    unfold M
    push_cast
    ring
  have G : J(3 | z-4) = -1 := by
    rw [jacobiSym.mod_right _ h,show 4*(3:ℤ).natAbs = 12 by decide,show (z-4)%12=5 by omega]
    norm_num
  have H : J(7 | z-4) = 1 := by
    rw [jacobiSym.mod_right _ h,show 4*(7:ℤ).natAbs = 28 by decide,show (z-4)%28=25 by omega]
    norm_num
  have R := J_minus (show M z % 4=3 by omega) (Or.inr rfl)
  rw [show 4-(z:ℤ)= -1*↑(z-4:ℕ) by omega,jacobiSym.mul_left,R,
      jacobiSym.quadratic_reciprocity_one_mod_four (show (z-4)%4=1 by omega)
        (show Odd (M z) by rw [Nat.odd_iff];omega),E,
      show (21:ℤ)=3*7 by decide,jacobiSym.mul_left,G,H]
  norm_num

theorem contra {z : ℕ} (a : z%24=3 ∨ z%24=9) (x v : ℤ)
    (test : (2*x^2:ℤ) ≡ v [ZMOD (M z:ℤ)]) (hv : J(v | M z) = 1) : False := by
  have J := jacobiSym.mod_left' (b:=M z) test
  rw [jacobiSym.mul_left, J_two a, jacobiSym.pow_left, hv] at J
  nlinarith [sq_nonneg (jacobiSym x (M z))]

theorem power (z n : ℕ) :
    (z:ℤ)^n ≡ (z:ℤ)^(n%3) [ZMOD (M z:ℤ)] := by
  have H : (z:ℤ)^3 ≡ 1 [ZMOD (M z:ℤ)] := by
    rw [Int.modEq_iff_dvd]
    refine ⟨1-(z:ℤ),?_⟩
    unfold M
    push_cast
    ring
  calc
    _ = (z:ℤ)^(n%3+3*(n/3)) := by rw [Nat.mod_add_div]
    _ = (z:ℤ)^(n%3)*((z:ℤ)^3)^(n/3) := by rw [pow_add,pow_mul]
    _ ≡ (z:ℤ)^(n%3)*(1:ℤ)^(n/3) [ZMOD (M z:ℤ)] := Int.ModEq.mul (Int.ModEq.refl _) (H.pow _)
    _ = _ := by rw [one_pow,mul_one]

def Test (z u v x : ℕ) :=
  (2*(x:ℤ)^2) ≡ 3*(z:ℤ)^u-1-2*(z:ℤ)^v [ZMOD (M z:ℤ)]

theorem test {x e j : ℕ} (H : 2*x^2 + 1 + 2*3^j = 3^(e+1))
    (d u v : ℕ) (E : e=d*u) (F : j=d*v) : Test (3^d) (u%3) (v%3) x := by
  have A : 2*(x:ℤ)^2 + 1 + 2*(3:ℤ)^j = (3:ℤ)^(e+1) := by exact_mod_cast H
  rw [E,F,pow_succ' (3:ℤ) (d*u),pow_mul,pow_mul] at A
  let z : ℕ := 3^d
  have B : (2*(x:ℤ)^2) = 3*(z:ℤ)^u-1-2*(z:ℤ)^v := by
    unfold z
    push_cast
    linarith
  unfold Test
  rw [B]
  exact ((Int.ModEq.mul (Int.ModEq.refl (3:ℤ)) (power z u)).sub (Int.ModEq.refl _)).sub
    (Int.ModEq.mul (Int.ModEq.refl (2:ℤ)) (power z v))

theorem exclude_01 {z x : ℕ} (h : z%24=3) (A : Test z 0 1 x) : False := by
  have G := Or.inl (b:=z%24=9) h
  have K := M_mod_odd h
  apply contra G ((x:ℤ)*z) ((-1)*2*((z:ℤ)+2))
  · rw [mul_pow,← mul_assoc]
    refine (Int.ModEq.mul A (Int.ModEq.refl _)).trans ?_
    rw [Int.modEq_iff_dvd]
    refine ⟨2*(z:ℤ)-4,?_⟩
    unfold M
    push_cast
    ring
  · rw [jacobiSym.mul_left,jacobiSym.mul_left,J_z G,J_two G,
        J_minus (show M z % 4=1 by omega) (Or.inl rfl)]
    norm_num

theorem exclude_02 {z x : ℕ} (h : z%24=3) (A : Test z 0 2 x) : False := by
  have G := Or.inl (b:=z%24=9) h
  apply contra G x (2*((z:ℤ)+2))
  · refine (show Int.ModEq _ _ _ from A).trans ?_
    rw [Int.modEq_iff_dvd]
    refine ⟨2,?_⟩
    unfold M
    push_cast
    ring
  · rw [jacobiSym.mul_left,J_z G,J_two G]
    norm_num

theorem exclude_10 {z x : ℕ} (h : z%24=9) (A : Test z 1 0 x) : False := by
  have G := Or.inr (a:=z%24=3) h
  apply contra G ((x:ℤ)*z) (3*((z:ℤ)+2))
  · rw [mul_pow,← mul_assoc]
    refine (Int.ModEq.mul A (Int.ModEq.refl _)).trans ?_
    rw [Int.modEq_iff_dvd]
    refine ⟨3*(2-(z:ℤ)),?_⟩
    unfold M
    push_cast
    ring
  · rw [jacobiSym.mul_left,J_z G,J_three h]
    norm_num

theorem exclude_22 {z x : ℕ} (h : z%24=9) (A : Test z 2 2 x) : False := by
  have G := Or.inr (a:=z%24=3) h
  have K := M_mod_even h
  apply contra G x ((-1)*((z:ℤ)+2))
  · refine (show Int.ModEq _ _ _ from A).trans ?_
    rw [Int.modEq_iff_dvd]
    refine ⟨-1,?_⟩
    unfold M
    push_cast
    ring
  · rw [jacobiSym.mul_left,J_z G,J_minus (show M z % 4=3 by omega) (Or.inr rfl)]
    norm_num

theorem exclude_12 {z x : ℕ} (h : z%24=9) (c : z%7=1) (A : Test z 1 2 x) : False := by
  apply contra (Or.inr h) ((x:ℤ)*z) _ _ (J_four h c)
  rw [mul_pow,← mul_assoc]
  refine (Int.ModEq.mul A (Int.ModEq.refl _)).trans ?_
  rw [Int.modEq_iff_dvd]
  refine ⟨2*(z:ℤ)^2-5*z+4,?_⟩
  unfold M
  push_cast
  ring


theorem extract (e j : ℕ) (h : 0 < e) :
    ∃ b u v : ℕ, Odd b ∧ e=b*u ∧ j=b*v ∧ (u%3≠0 ∨ v%3≠0) := by
  induction e using Nat.strong_induction_on generalizing j with
  | h e ih =>
    by_cases H : e%3≠0 ∨ j%3≠0
    · exact ⟨1,e,j,by decide,(one_mul _).symm,(one_mul _).symm,H⟩
    obtain ⟨b,u,v,ob,he,hj,r⟩ := ih (e/3) (by omega) (j/3) (by omega)
    rw [Nat.odd_iff] at ob
    exact ⟨3*b,u,v,by rw [Nat.odd_iff];omega,by rw [mul_assoc];omega,by rw [mul_assoc];omega,r⟩

theorem pow_odd (d : ℕ) (od : Odd d) : 3^d%24=3 := by
  obtain ⟨k,rfl⟩ := od
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 2*(k+1)+1=(2*k+1)+2 by omega,pow_add,Nat.mul_mod,ih];decide

theorem pow_even (d : ℕ) (od : Odd d) :
    3^(2*d)%24=9 ∧ 3^(4*d)%24=9 := by
  rw [Nat.mul_comm 2 d,Nat.mul_comm 4 d,pow_mul,pow_mul,
      Nat.pow_mod (3^d) 2,Nat.pow_mod (3^d) 4,pow_odd _ od];decide

theorem pow7 (d : ℕ) (h : 3 ∣ d) : 3^(2*d)%7=1 ∧ 3^(4*d)%7=1 := by
  obtain ⟨k,rfl⟩ := h
  have E : 3^(6*k)%7=1 := by
    rw [pow_mul,Nat.pow_mod,show 3^6%7=1 by decide,one_pow];decide
  rw [show 2*(3*k)=6*k by omega,show 4*(3*k)=6*k*2 by omega,
      pow_mul 3 (6*k),Nat.pow_mod (3^(6*k)) 2,E];decide

/-- There is no square equal to R(e+1)−3^j when 12 divides both e and j
and e is positive. Only ordinary Jacobi symbols on integers are used. -/
theorem descent (x e j : ℕ) (H : 2*x^2 + 1 + 2*3^j = 3^(e+1))
    (p : 0<e) (de : 12 ∣ e) (dj : 12 ∣ j) : False := by
  obtain ⟨l,rfl⟩ := de
  obtain ⟨m,rfl⟩ := dj
  obtain ⟨b,u,v,ob,rfl,rfl,r⟩ := extract l m (by omega)
  let d := 3*b
  have od : Odd d := by rw [Nat.odd_iff] at ob ⊢; unfold d;omega
  have h := pow_odd d od
  obtain ⟨g2,g4⟩ := pow_even d od
  obtain ⟨c2,c4⟩ := pow7 d (dvd_mul_right _ _)
  have A := test H d (4*u) (4*v) (by unfold d; ring) (by unfold d;ring)
  have B := test H (2*d) (2*u) (2*v) (by unfold d;ring) (by unfold d;ring)
  have C := test H (4*d) u v (by unfold d;ring) (by unfold d;ring)
  rcases (show u%3=0 ∨ u%3=1 ∨ u%3=2 by omega) with u0|u1|u2
  · rw [show (4*u)%3=0 by omega] at A
    rcases (show (4*v)%3=1 ∨ (4*v)%3=2 by omega) with e|e
    · rw [e] at A
      exact exclude_01 h A
    · rw [e] at A
      exact exclude_02 h A
  · rw [u1] at C
    rcases (show v%3=0 ∨ v%3=1 ∨ v%3=2 by omega) with v0|v1|v2
    · rw [v0] at C
      exact exclude_10 g4 C
    · rw [show (2*u)%3=2 by omega, show (2*v)%3=2 by omega] at B
      exact exclude_22 g2 B
    · rw [v2] at C
      exact exclude_12 g4 c4 C
  · rw [show (2*u)%3=1 by omega] at B
    rcases (show v%3=0 ∨ v%3=1 ∨ v%3=2 by omega) with v0|v1|v2
    · rw [show (2*v)%3=0 by omega] at B
      exact exclude_10 g2 B
    · rw [show (2*v)%3=2 by omega] at B
      exact exclude_12 g2 c2 B
    · rw [u2,v2] at C
      exact exclude_22 g4 C
#print axioms descent
end Ternary.Cubic
