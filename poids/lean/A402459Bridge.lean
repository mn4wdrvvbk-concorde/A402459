import A402459OddSix
import A402459Directions

/-!
# A402459 — the two remaining interfaces

Input 1, Sieve: after shifting the representatives, each candidate
belongs to one of the specified rows up to permutation of the tail.
Input 2, FamilyCoverage: a nonsquare test is available at each first
ternary deviation for each such row. The Jacobi-symbol computation is
not itself certified by this file.
-/
namespace Ternary.Bridge

open Ternary.OddSix Ternary.Directions

/-- Exponents are translated by 2s before taking their remainder. -/
def residue (s e : ℕ) := (e+2*s)%D

def Sieve (s n threshold : ℕ) (rows : List (List ℕ)) : Prop :=
  ∀ (x y e : ℕ) (l : List ℕ), l.length+1 = n →
    threshold < e → Even e → (∃ i ∈ l, Even i) → (∀ i ∈ l, i < e) →
    x^2 = val (e::l) → 2*y^2 + 1 = 2*x^2 + 3^(e+1) →
    ∃ l', l.Perm l' ∧ (e::l').map (residue s) ∈ rows

/-- R is read with the leading coordinate first. Multiplicities are retained. -/
def FamilyCoverage (s : ℕ) (rows : List (List ℕ)) : Prop :=
  ∀ (n : ℕ) (R : Fin (n+1) → ℕ), List.ofFn R ∈ rows →
    Covered s (List.ofFn (fun i : Fin (n+1) => i)) 0 R

theorem val_perm {l l' : List ℕ} (p : l.Perm l') : val l = val l' := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [val,ih]
  | swap a b t => simp only [val]; omega
  | trans _ _ h g => exact h.trans g

theorem total_val (l : List ℕ) :
    (l.map (fun i => (3:ℤ)^i)).sum = (val l : ℤ) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, val, ih]
    push_cast; rfl

theorem ordered_exclusion {s threshold x y e : ℕ} {l : List ℕ} {rows : List (List ℕ)}
    (cover : FamilyCoverage s rows)
    (top : ∀ a t, a::t ∈ rows → a ≤ threshold + 2*s)
    (input : (e::l).map (residue s) ∈ rows)
    (lead : threshold < e)
    (first : x^2 = val (e::l)) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) :
    False := by
  let E : Fin (l.length+1) → ℕ := fun i => (e::l)[i.val]
  let R : Fin (l.length+1) → ℕ := fun i => residue s (E i)
  have get : List.ofFn E = e::l := List.ofFn_getElem (xs := e::l)
  have re : List.ofFn R = (e::l).map (residue s) := by
    conv => rhs; rw [← get,List.map_ofFn]
    rfl
  have r : Roots (List.ofFn (fun i : Fin (l.length+1) => i)) 0 E x y := by
    constructor
    · unfold total
      rw [List.map_ofFn]
      change (List.ofFn ((fun z : ℕ => (3:ℤ)^z) ∘ E)).sum = _
      rw [← List.map_ofFn,get,total_val,← first]
      push_cast; rfl
    · exact second
  have M : Match s 0 E R := by
    refine ⟨fun i => Nat.mod_lt _ (by decide : 0 < D),fun _ => rfl,?_⟩
    have H := top (residue s e) (l.map (residue s)) input
    change residue s e < e + 2*s
    omega
  exact covered_excludes r M (cover _ _ (by rwa [re]))

theorem exclude {s threshold n x y e : ℕ} {l : List ℕ} {rows : List (List ℕ)}
    (sieve : Sieve s n threshold rows) (cover : FamilyCoverage s rows)
    (top : ∀ a t, a::t ∈ rows → a ≤ threshold + 2*s)
    (len : l.length+1 = n) (lead : threshold < e)
    (ev : Even e) (other : ∃ i ∈ l, Even i) (lt : ∀ i ∈ l, i < e)
    (first : x^2 = val (e::l)) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) :
    False := by
  obtain ⟨l',p,h⟩ := sieve x y e l len lead ev other lt first second
  rw [val_perm (p.cons e)] at first
  exact ordered_exclusion cover top h lead first second

/-- The four signed representative rows, translated by +4. -/
def rows6 : List (List ℕ) :=
  [[4,2,2,2,2,3], [6,5,5,5,6,6], [2,1,1,1,2,2], [0,2,2,2,2,3]]

/-- The eighteen signed representative rows, translated by +6. -/
def rows8 : List (List ℕ) :=
  [[6, 2, 3, 3, 5, 5, 8, 8],
   [6, 2, 2, 2, 3, 3, 5, 5],
   [6, 3, 3, 3, 4, 4, 4, 5],
   [6, 4, 4, 4, 4, 4, 4, 4],
   [8, 6, 6, 6, 7, 7, 8, 8],
   [8, 2, 3, 4, 4, 6, 6, 7],
   [8, 7, 7, 7, 7, 7, 7, 8],
   [10, 4, 5, 7, 7, 8, 8, 11],
   [10, 8, 9, 10, 11, 11, 12, 13],
   [0, 2, 3, 4, 4, 6, 6, 7],
   [2, 3, 4, 4, 5, 5, 6, 7],
   [2, 0, 1, 2, 3, 3, 4, 5],
   [2, 2, 2, 2, 3, 3, 5, 5],
   [2, 3, 3, 3, 4, 4, 4, 5],
   [2, 4, 4, 4, 4, 4, 4, 4],
   [4, 2, 3, 3, 4, 4, 6, 6],
   [4, 2, 2, 2, 3, 3, 4, 4],
   [4, 3, 3, 3, 3, 3, 3, 4]]

theorem row_bound (rows : List (List ℕ)) (k : ℕ)
    (t : rows.all (fun r => r.headD 0 ≤ k)) :
    ∀ a l, a::l ∈ rows → a ≤ k := by
  intro a l h
  have H := List.all_eq_true.mp t (a::l) h
  simpa using H

theorem excluded6 (sieve : Sieve 2 6 3 rows6) (cover : FamilyCoverage 2 rows6) :
    Excluded := by
  intro x y e a b c d f S
  apply exclude (x:=x) (y:=y) (e:=e) (l:=[a,b,c,d,f]) sieve cover
    (row_bound _ _ (by decide)) rfl S.large S.topEven ⟨a,by simp,S.anotherEven⟩
  · have L := S.lower
    simp; exact L
  · simp only [val, S.first]; omega
  · exact S.second

theorem excluded8 (sieve : Sieve 3 8 4 rows8) (cover : FamilyCoverage 3 rows8) :
    EightExcluded := by
  intro x y e a b c d f g j S
  apply exclude (x:=x) (y:=y) (e:=e) (l:=[a,b,c,d,f,g,j]) sieve cover
    (row_bound _ _ (by decide)) rfl S.large S.topEven ⟨a,by simp,S.anotherEven⟩
  · have L := S.lower
    simp; exact L
  · simp only [val, S.first]; omega
  · exact S.second

theorem at_least_eight (sieve : Sieve 2 6 3 rows6) (cover : FamilyCoverage 2 rows6)
    (m : ℕ) (positive : 0 < m) (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    8 ≤ (Nat.digits 3 m).count 1 :=
  weight_eight (excluded6 sieve cover) m positive first digits second oddLength

theorem at_least_ten (sieve : Sieve 3 8 4 rows8) (cover : FamilyCoverage 3 rows8)
    (m : ℕ) (positive : 0 < m) (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    10 ≤ (Nat.digits 3 m).count 1 :=
  weight_ten (excluded8 sieve cover) m positive first digits second oddLength

#print axioms at_least_eight
#print axioms at_least_ten
end Ternary.Bridge
