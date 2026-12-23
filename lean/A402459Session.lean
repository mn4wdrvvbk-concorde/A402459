import A402459Six
import A402459OneHole

namespace Ternary
open Ternary.OddSix

/-- At least six ones and at least three interior zeros, with the
original canonical digits and no upper bound on the odd length. -/
theorem six_and_three (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    6 ≤ (Nat.digits 3 m).count 1 ∧
    ∃ s, (places (Nat.digits 3 m)).getLast? = some s ∧ Even s ∧ 2 ≤ s ∧
      s + (Nat.digits 3 m).count 1 + 3 ≤ (Nat.digits 3 m).length :=
  ⟨Orders.at_least_six m positive firstSq digits secondSq oddLength,
   OneHole.three_holes m positive firstSq digits secondSq oddLength⟩

#print axioms six_and_three
end Ternary
