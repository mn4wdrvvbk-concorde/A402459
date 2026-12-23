import A402459Tables

/-!
For four 1's in an odd-length candidate, the actual positions, including
the bottom and top positions, satisfy one of four congruence patterns.
No external calculation is assumed.
-/
namespace Ternary.Four
open Ternary.OddSix

abbrev D : ℕ := 698544000

def Pattern (e a b c : ℕ) : Prop :=
  (e%D=0 ∧ a%D=D-2 ∧ b%D=D-1 ∧ c%D=D-1) ∨
  (e%D=2 ∧ a%D=2 ∧ b%D=2 ∧ c%D=2) ∨
  (e%D=D-4 ∧ a%D=D-2 ∧ b%D=D-1 ∧ c%D=D-1) ∨
  (e%D=D-2 ∧ a%D=D-2 ∧ b%D=D-2 ∧ c%D=D-2)

theorem pattern {x y e a b c : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y) :
    Pattern e a b c := by
  have H := finalSieve h
  simp only [finalRows,Row.reduce,List.mem_cons,List.not_mem_nil,or_false,Row.mk.injEq] at H
  exact H

theorem gaps {e a b c : ℕ} (p : Pattern e a b c)
    (ac : a < c) (cb : c < b) (be : b < e) :
    D ≤ b-c ∧ D+2 ≤ e-a ∧ 2*D ≤ e := by
  unfold D
  unfold Pattern D at p
  rcases p with p|p|p|p <;> omega

/-- The extra lifts before projection imply a stronger absolute bound. -/
theorem long {x y e a b c : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y)
    (ac : a < c) (cb : c < b) (be : b < e) : 4191264002 ≤ e := by
  have H := sieve2794176000 h
  simp only [table2794176000,Row.reduce,List.mem_cons,List.not_mem_nil,or_false,Row.mk.injEq] at H
  rcases H with H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H|H <;> omega

theorem shape (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length)
    (count : (Nat.digits 3 m).count 1 = 4) :
    ∃ e a b c, places (Nat.digits 3 m) = [e,b,c,a] ∧
      (Nat.digits 3 m).length = e+1 ∧
      a < c ∧ c < b ∧ b < e ∧ Pattern e a b c ∧ 4191264002 ≤ e := by
  obtain ⟨x,first⟩ := firstSq
  obtain ⟨y,second⟩ := secondSq
  obtain ⟨e,tail,len,top⟩ := places_top m positive digits
  have E : Even e := by
    rw [Nat.odd_iff, len] at oddLength
    rw [Nat.even_iff]; omega
  have P := places_strict (Nat.digits 3 m)
  have V := places_val _ (clean_digits m digits)
  have C := places_count (Nat.digits 3 m)
  have B := places_bottom x (by
    by_contra! h
    rw [show x = 0 by omega] at first
    omega)
  have S := shift_twice (Nat.digits 3 m)
  rw [top,count,List.length_cons] at C
  obtain ⟨b,c,a,rfl⟩ := list3 (l:=tail) (by omega)
  rw [top] at P
  rw [pow_two, ← first, top] at B
  rw [top,Nat.ofDigits_digits,first,← pow_two] at V
  rw [second,Nat.ofDigits_digits,len,first,← pow_two,← pow_two] at S
  obtain ⟨w,W,R⟩ := B
  simp at R
  subst w
  simp at P
  refine ⟨e,a,b,c,top,len,by omega,by omega,by omega,?_⟩
  have h : Candidate ⟨e,a,b,c⟩ x y := by
    refine ⟨E,W,?_,S⟩
    simp only [Row.total,← V,val]
    omega
  exact ⟨pattern h, long h (by omega) (by omega) (by omega)⟩

theorem lower_length (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length)
    (count : (Nat.digits 3 m).count 1 = 4) :
    4191264003 ≤ (Nat.digits 3 m).length := by
  obtain ⟨e,a,b,c,_,len,_,_,_,_,bound⟩ := shape m positive firstSq digits secondSq oddLength count
  rw [len]
  exact Nat.succ_le_succ bound

theorem at_least_six (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length)
    (short : (Nat.digits 3 m).length < 4191264003) :
    6 ≤ (Nat.digits 3 m).count 1 := by
  obtain ⟨_,_,p,r⟩ := restrictions m positive firstSq digits secondSq oddLength
  rw [Nat.even_iff] at p
  by_contra! h
  exact (Nat.not_le.mpr short) (lower_length m positive firstSq digits secondSq oddLength (by omega))

#print axioms at_least_six
#print axioms shape
#print axioms lower_length
end Ternary.Four
