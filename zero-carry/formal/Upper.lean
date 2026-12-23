import Mathlib.Data.Nat.Basic

/-! Exact 3-parts of the upper width-n block C in R3.H2, given the six-digit
suffix list. The hypothesis on C is 2*C = T+1-4*u written without subtraction. -/
namespace Upper

theorem parts {T u C : ℕ} (ht : 729 ∣ T) (hc : 2*C+4*u=T+1)
    (hu : u%729=20 ∨ u%729=142 ∨ u%729=412) :
    (u%729=20 ∧ ¬3 ∣ C) ∨ (u%729=142 ∧ 81 ∣ C ∧ ¬243 ∣ C) ∨
    (u%729=412 ∧ 27 ∣ C ∧ ¬81 ∣ C) := by
  rcases hu with h|h|h
  · left; omega
  · right; left; omega
  · right; right; omega

theorem restricted {T u C : ℕ} (ht : 729 ∣ T) (hc : 2*C+4*u=T+1)
    (hu : u%729=20 ∨ u%729=142 ∨ u%729=412) (hd : 3 ∣ C) :
    (u%729=142 ∨ u%729=412) ∧ 27 ∣ C ∧ ¬243 ∣ C := by
  rcases parts ht hc hu with h|h|h <;> omega
end Upper

#check Upper.parts
#check Upper.restricted
#print axioms Upper.parts
#print axioms Upper.restricted
