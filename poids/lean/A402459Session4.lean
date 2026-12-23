import A402459Finite
import A402459Rectangles

/-!
# A402459 — exact scope of the two conditional reductions

The two arguments named residues and directions are the external obligations.
They are explicit hypotheses of each theorem, not new axioms.
-/

namespace Ternary.Session4
open Ternary.Bridge Ternary.Mixed Ternary.Directions

theorem weight_ge_ten
    (residues : Ternary.Finite.Pass 8 (24*D) D 6 rows8)
    (directions : FamilyCoverage 3 rows8)
    (m : ℕ) (positive : 0 < m) (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    10 ≤ (Nat.digits 3 m).count 1 :=
  at_least_ten (Ternary.Finite.sieve residues) directions m positive first digits second oddLength

theorem weight_ge_twelve
    (residues : Ternary.Finite.Pass 10 (36*period) period 18 rows10)
    (directions : Coverage10)
    (m : ℕ) (positive : 0 < m) (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    12 ≤ (Nat.digits 3 m).count 1 :=
  at_least_twelve (Ternary.Finite.sieve10 residues) directions m positive first digits second oddLength

#print axioms weight_ge_ten
#print axioms weight_ge_twelve
end Ternary.Session4
