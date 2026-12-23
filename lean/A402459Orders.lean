import A402459Affine
import A402459Four

/-! Supported cyclotomic moduli. -/
namespace Ternary.Orders
open Ternary.Jacobi Ternary.Four
set_option maxHeartbeats 1500000

def Supported (n : ℕ) := n=2 ∨ n=3 ∨ n=4 ∨ n=6

def conic : ℕ → Conic
  | 2 => ⟨0,1,2⟩
  | 3 => ⟨1,1,1⟩
  | 4 => ⟨1,0,2⟩
  | _ => ⟨1,-1,1⟩

def seed : ℕ → ℕ
  | 3 => 81
  | 6 => 10368
  | _ => 128

def cap : ℕ → ℕ
  | 3 => 8624000
  | 6 => 67375
  | _ => 5457375

inductive Admissible (n : ℕ) : ℕ → Prop
  | base : Admissible n (seed n)
  | two {d} : n≠3 → Admissible n d → Admissible n (d*2)
  | three {d} : (n=3 ∨ n=6) → Admissible n d → Admissible n (d*3)

theorem large {n d : ℕ} (sup : Supported n) (h : Admissible n d) : 7 ≤ d := by
  induction h with
  | base => rcases sup with rfl|rfl|rfl|rfl <;> decide
  | two _ _ ih => omega
  | three _ _ ih => omega

theorem modulus {n z : ℕ} (sup : Supported n) (h : Odd z) (hz : 1 ≤ z) :
    0 < (conic n).D ∧ ∃ m : ℕ, ((conic n).D:ℤ)*m = (conic n).num z := by
  have zo := Nat.odd_iff.mp h
  have zo2 := Nat.odd_iff.mp (show Odd (z^2) from h.pow)
  rcases sup with rfl|rfl|rfl|rfl
  · exact ⟨by decide,(z+1)/2,by simp [conic,Conic.num];omega⟩
  · exact ⟨by decide,z^2+z+1,by simp [conic,Conic.num]⟩
  · exact ⟨by decide,(z^2+1)/2,by simp [conic,Conic.num];rw [← Int.natCast_pow];omega⟩
  · have z2 : z≤z^2 := by nlinarith
    exact ⟨by decide,z^2-z+1,by simp [conic,Conic.num,Int.natCast_sub z2, sub_eq_add_neg]⟩

def pair (n j : ℕ) : ℤ × ℤ :=
  if j=0 then (1,0) else
  if n=2 then (-1,0) else
  if j=1 then (0,1) else
  if n=3 then (-1,-1) else
  if n=4 then (if j=2 then (-1,0) else (0,-1)) else
  if j=2 then (-1,1) else
  if j=3 then (-1,0) else
  if j=4 then (0,-1) else (1,-1)

def atZ (u : ℤ × ℤ) (z : ℤ) := u.1+u.2*z

theorem order {m n z : ℕ} (sup : Supported n)
    (hm : ((conic n).D:ℤ)*m = (conic n).num z) :
    (z:ℤ)^n ≡ 1 [ZMOD (m:ℤ)] := by
  rw [Int.modEq_iff_dvd]
  rcases sup with rfl|rfl|rfl|rfl <;> norm_num [conic,Conic.num] at hm
  · refine ⟨2*(1-(z:ℤ)),?_⟩
    linear_combination ((z:ℤ)-1)*hm
  · refine ⟨1-(z:ℤ),?_⟩
    rw [hm];ring
  · refine ⟨2*(1-(z:ℤ)^2),?_⟩
    linear_combination ((z:ℤ)^2-1)*hm
  · refine ⟨(1-(z:ℤ)^3)*(1+(z:ℤ)),?_⟩
    rw [hm];ring

theorem small_power {m n z j : ℕ} (sup : Supported n)
    (hm : ((conic n).D:ℤ)*m = (conic n).num z) (hj : j<n) :
    (z:ℤ)^j ≡ atZ (pair n j) z [ZMOD (m:ℤ)] := by
  rw [Int.modEq_iff_dvd]
  rcases sup with rfl|rfl|rfl|rfl <;> norm_num [conic,Conic.num] at hm
  · rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;> norm_num [atZ,pair]
    exact ⟨-2,by omega⟩
  · rcases (show j=0 ∨ j=1 ∨ j=2 by omega) with rfl|rfl|rfl <;> norm_num [atZ,pair]
    exact ⟨-1,by rw [hm];ring⟩
  · rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 by omega) with rfl|rfl|rfl|rfl <;> norm_num [atZ,pair]
    · exact ⟨-2,by nlinarith⟩
    · exact ⟨-2*(z:ℤ),by linear_combination (z:ℤ)*hm⟩
  · rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 by omega) with
      rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num [atZ,pair]
    · exact ⟨-1,by rw [hm];ring⟩
    · exact ⟨-1-(z:ℤ),by rw [hm];ring⟩
    · exact ⟨-(z:ℤ)-(z:ℤ)^2,by rw [hm];ring⟩
    · exact ⟨1-(z:ℤ)^2-(z:ℤ)^3,by rw [hm];ring⟩

theorem power {m n z : ℕ} (sup : Supported n)
    (hm : ((conic n).D:ℤ)*m = (conic n).num z) (j : ℕ) :
    (z:ℤ)^j ≡ atZ (pair n (j%n)) z [ZMOD (m:ℤ)] := by
  have H := order sup hm
  have pos : 0<n := by unfold Supported at sup;omega
  calc
    _ = (z:ℤ)^(j%n+n*(j/n)) := by rw [Nat.mod_add_div]
    _ = (z:ℤ)^(j%n)*((z:ℤ)^n)^(j/n) := by rw [pow_add,pow_mul]
    _ ≡ (z:ℤ)^(j%n)*(1:ℤ)^(j/n) [ZMOD (m:ℤ)] := Int.ModEq.mul (Int.ModEq.refl _) (H.pow _)
    _ = (z:ℤ)^(j%n) := by rw [one_pow,mul_one]
    _ ≡ _ [ZMOD (m:ℤ)] := small_power sup hm (Nat.mod_lt _ pos)

end Ternary.Orders
