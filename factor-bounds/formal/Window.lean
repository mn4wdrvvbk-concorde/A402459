import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.LinearCombination

namespace Window

def Near (a b w : ℕ) : Prop := a ≤ b+w ∧ b ≤ a+w

theorem even {T x y u U z : ℕ} (hu : y+u=T) (hb : u≤U)
    (hx : T ≤ 2*x) (eq : 2*y^2+1=2*x^2+T^2)
    (hz : 2*z^2 ≤ T^2) (hs : T^2 < 2*(z+1)^2) :
    Near (y-x) (T-z) (3*U+2) ∧ Near (y+x) (T+z) (3*U+2) := by
  have ha : x≤z+1 := by
    by_contra! h
    nlinarith [Nat.pow_le_pow_left (show y≤T by omega) 2,
      Nat.pow_le_pow_left (show z+2≤x by omega) 2]
  have hc : z≤x+2*u := by
    by_contra! h
    have low := Nat.pow_le_pow_left (show x+2*u≤z by omega) 2
    have H := Nat.mul_le_mul_right u hx
    rw [← hu] at eq hz H
    nlinarith
  unfold Near
  omega

theorem odd {T x y u U z : ℕ} (hu : T+u=x) (hb : u≤U)
    (eq : 2*y^2+1=2*x^2+3*T^2)
    (hz : 2*z^2 ≤ 5*T^2) (hs : 5*T^2 < 2*(z+1)^2) :
    Near (y-x) (z-T) (3*U+2) ∧ Near (y+x) (z+T) (3*U+2) := by
  have h : T≤z := by
    by_contra! h
    nlinarith [Nat.pow_le_pow_left (show z+1≤T by omega) 2]
  have ha : z≤y+1 := by
    by_contra! hh
    nlinarith [Nat.pow_le_pow_left (show T≤x by omega) 2,
      Nat.pow_le_pow_left (show y+2≤z by omega) 2]
  have hc : y≤z+1+u := by
    by_contra! hh
    rw [← hu] at eq
    nlinarith [Nat.pow_le_pow_left (show z+1+u≤y by omega) 2,
      Nat.mul_le_mul_right u h]
  unfold Near
  omega

theorem split {a b f g p : ℕ} (hp : Nat.Prime p) (ha : a ∣ f) (hb : b ∣ g)
    (h : a*b*p ∣ f*g) : a*p ∣ f ∨ b*p ∣ g := by
  obtain ⟨r,rfl⟩ := ha
  obtain ⟨s,rfl⟩ := hb
  by_cases hab : a*b=0
  · rcases Nat.mul_eq_zero.mp hab with h|h <;> simp [h]
  rw [mul_mul_mul_comm a r b s] at h
  have h' := (mul_dvd_mul_iff_left (by omega : a*b≠0)).mp h
  exact (hp.dvd_mul.mp h').imp (mul_dvd_mul_left a) (mul_dvd_mul_left b)
end Window
#print axioms Window.even
#print axioms Window.odd
#print axioms Window.split
