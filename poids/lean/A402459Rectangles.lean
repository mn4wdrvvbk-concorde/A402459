import Mathlib.Tactic.Ring

/-!
# A402459 — the shifted return used by the order 6 and 12 checks

The entries of a rectangle are indexed (horizontal, vertical).
A vertical return may shift the horizontal coordinate by W places.
The statements cover the entire infinite quadrant.
-/

namespace Ternary.Rectangles

variable {α : Type} (s : ℕ → ℕ → α) (right up : α → α)
    (R : ∀ i j, s (i+1) j = right (s i j))
    (U : ∀ i j, s i (j+1) = up (s i j))

include R U in
theorem closure (good : α → Prop) (start : good (s 0 0))
    (h : ∀ x, good x → good (right x)) (v : ∀ x, good x → good (up x)) :
    ∀ i j, good (s i j) := by
  intro i j
  induction j with
  | zero =>
      induction i with
      | zero => exact start
      | succ i ih => rw [R]; exact h _ ih
  | succ j ih => rw [U]; exact v _ ih

include R U in
theorem propagate {a b c d : ℕ} (same : s a b = s c d) (i j : ℕ) :
    s (a+i) (b+j) = s (c+i) (d+j) := by
  induction j with
  | zero =>
      induction i with
      | zero => simpa
      | succ i ih => rw [Nat.add_succ, Nat.add_succ, R, R, ih]
  | succ j ih => rw [Nat.add_succ, Nat.add_succ, U, U, ih]

include R U in
theorem shifted_return {C B W : ℕ} (c : 0 < C) (b : 0 < B)
    (across : s C 0 = s 0 0) (back : s 0 B = s W 0)
    (good : α → Prop) (on_box : ∀ i j, i < C → j < B → good (s i j)) :
    ∀ i j, good (s i j) := by
  intro i j
  induction j using Nat.strong_induction_on generalizing i with
  | h j ih =>
      by_cases jb : j < B
      · induction i using Nat.strong_induction_on with
        | h i hx =>
            by_cases ic : i < C
            · exact on_box i j ic jb
            · have e := propagate s right up R U across (i-C) j
              rw [Nat.add_sub_of_le (by omega : C ≤ i), zero_add, zero_add] at e
              rw [e]
              exact hx (i-C) (by omega)
      · have e := propagate s right up R U back i (j-B)
        rw [Nat.add_sub_of_le (by omega : B ≤ j), zero_add, zero_add] at e
        rw [e]
        exact ih (j-B) (by omega) (W+i)

/-! The second checker visits one row at a time. A row is complete at the
first collision with a previously visited state, and the final row starts
at a previously visited state. Widths can differ and the return need not
be to the first row or the first column. -/

include R U in
theorem rows {height : ℕ} (width : ℕ → ℕ)
    (ends : ∀ j, j < height → ∃ k t, (t < j ∨ (t = j ∧ k < width j)) ∧
        s (width j) j = s k t)
    (last : ∃ k t, t < height ∧ s 0 height = s k t)
    (good : α → Prop) (cells : ∀ i j, j < height → i < width j → good (s i j)) :
    ∀ i j, good (s i j) := by
  intro i j
  induction j using Nat.strong_induction_on generalizing i with
  | h j prev =>
    by_cases hj : j < height
    · obtain ⟨k,t,ht,e⟩ := ends j hj
      induction i using Nat.strong_induction_on with
      | h i earlier =>
        by_cases hi : i < width j
        · exact cells i j hj hi
        · have step := propagate s right up R U e (i-width j) 0
          rw [Nat.add_sub_of_le (by omega : width j ≤ i), add_zero, add_zero] at step
          rw [step]
          rcases ht with lt | ⟨rfl,lt⟩
          · exact prev t lt _
          · exact earlier _ (by omega)
    · obtain ⟨k,t,ht,e⟩ := last
      have step := propagate s right up R U e i (j-height)
      rw [zero_add, Nat.add_sub_of_le (by omega : height ≤ j)] at step
      rw [step]
      exact prev _ (by omega) _

#print axioms rows

abbrev State := ℕ × ℕ × ℕ

def tag (N i j : ℕ) : State :=
  (3^(2^(11+i)*3^(6+j))%N,(11+i)%2,(6+j)%2)

def east (N : ℕ) (x : State) : State :=
  (x.1^2%N,(x.2.1+1)%2,x.2.2)

def north (N : ℕ) (x : State) : State :=
  (x.1^3%N,x.2.1,(x.2.2+1)%2)

theorem east_step (N i j : ℕ) : tag N (i+1) j = east N (tag N i j) := by
  unfold tag east
  dsimp only
  rw [← Nat.add_assoc, pow_succ (2:ℕ) (11+i),
      show 2^(11+i)*2*3^(6+j)=2^(11+i)*3^(6+j)*2 by ring,
      pow_mul 3 (2^(11+i)*3^(6+j)) 2, ← Nat.pow_mod, Nat.mod_add_mod]

theorem north_step (N i j : ℕ) : tag N i (j+1) = north N (tag N i j) := by
  unfold tag north
  dsimp only
  rw [← Nat.add_assoc, pow_succ (3:ℕ) (6+j),
      show 2^(11+i)*(3^(6+j)*3)=2^(11+i)*3^(6+j)*3 by ring,
      pow_mul 3 (2^(11+i)*3^(6+j)) 3, ← Nat.pow_mod, Nat.mod_add_mod]

theorem cover_rectangle {N C B W : ℕ} (c : 0 < C) (b : 0 < B)
    (h : tag N C 0 = tag N 0 0) (v : tag N 0 B = tag N W 0)
    (good : State → Prop) (on_box : ∀ i j, i < C → j < B → good (tag N i j)) :
    ∀ i j, good (tag N i j) :=
  shifted_return _ _ _ (east_step N) (north_step N) c b h v good on_box

#print axioms closure
#print axioms cover_rectangle
end Ternary.Rectangles
