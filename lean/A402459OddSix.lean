import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# OEIS A402459 — the odd-length, low-weight reduction

The canonical digits and the shift below use exactly the functions and types of the
LeftToSolve statement `statements/oeis-a402459.lean` (original formalization by
@rodolfoquint). The shift identity is also used in @jiyongparkphysics's R1.

This file proves the reduction to six exponents, not the exclusion of those
six-exponent systems by the separate Hilbert-symbol argument and computation.
No assumption of that argument is registered as an axiom.
-/

namespace Ternary.OddSix

/-- 0-based places occupied by a 1, in descending order. -/
def places : List ℕ → List ℕ
  | [] => []
  | a :: l => (places l).map Nat.succ ++ if a = 1 then [0] else []

def val : List ℕ → ℕ
  | [] => 0
  | a :: l => 3^a + val l

theorem val_append (l r : List ℕ) : val (l ++ r) = val l + val r := by
  induction l with
  | nil => simp [val]
  | cons a l ih => simp only [List.cons_append, val, ih, add_assoc]

theorem val_succ (l : List ℕ) : val (l.map Nat.succ) = 3 * val l := by
  induction l with
  | nil => simp [val]
  | cons a l ih => simp only [List.map_cons, val, ih, pow_succ']; ring

theorem places_count (ds : List ℕ) : (places ds).length = ds.count 1 := by
  induction ds with
  | nil => rfl
  | cons a ds ih =>
    by_cases h : a = 1 <;> simp [places, h, ih]

theorem places_strict (ds : List ℕ) : (places ds).Pairwise (· > ·) := by
  induction ds with
  | nil => simp [places]
  | cons a ds ih =>
    rw [places, List.pairwise_append]
    refine ⟨?_, ?_, ?_⟩
    · simpa only [List.pairwise_map, gt_iff_lt, Nat.succ_lt_succ_iff] using ih
    · split <;> simp
    · intro i hi j hj
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hi
      split at hj <;> simp at hj
      omega

theorem places_val (ds : List ℕ) (H : ∀ a ∈ ds, a ≤ 1) :
    val (places ds) = Nat.ofDigits 3 ds := by
  induction ds with
  | nil => rfl
  | cons a ds ih =>
    rw [places, val_append, val_succ, ih (fun j hj => H j (by simp [hj])), Nat.ofDigits_cons]
    have h := H a (by simp)
    rcases (show a = 0 ∨ a = 1 by omega) with rfl | rfl <;> simp [val, add_comm]

theorem clean_digits (m : ℕ) (hc : 2 ∉ Nat.digits 3 m) :
    ∀ a ∈ Nat.digits 3 m, a ≤ 1 := by
  intro a ha
  have b := Nat.digits_lt_base (by decide : 1 < 3) ha
  have c : a ≠ 2 := by rintro rfl; contradiction
  omega

/-- The first (largest) entry is exactly the length minus 1, not just an upper bound. -/
theorem places_top (m : ℕ) (hm : 0 < m) (hc : 2 ∉ Nat.digits 3 m) :
    ∃ e tail, (Nat.digits 3 m).length = e + 1 ∧ places (Nat.digits 3 m) = e :: tail := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    rw [Nat.digits_eq_cons_digits_div (by decide : 1 < 3) hm.ne'] at hc ⊢
    by_cases small : m / 3 = 0
    · have h1 : m % 3 = 1 := by
        have h2 : m % 3 ≠ 2 := fun w => hc (by simp [w])
        omega
      exact ⟨0, [], by simp [small], by simp [places, small, h1]⟩
    · obtain ⟨e, tail, E, T⟩ := ih (m/3) (Nat.div_lt_self hm (by decide))
        (by omega) (fun u => hc (List.mem_cons_of_mem _ u))
      rw [List.length_cons, E, places, T, List.map_cons, List.cons_append]
      exact ⟨e+1, _, rfl, rfl⟩

/-- The least occupied exponent of a positive square is even. -/
theorem places_bottom (x : ℕ) (pos : 0 < x) :
    ∃ a : ℕ, Even a ∧ (places (Nat.digits 3 (x^2))).getLast? = some a := by
  induction x using Nat.strong_induction_on with
  | h x ih =>
    by_cases zero : x % 3 = 0
    · let u := x/3
      have ux : x = 3*u := by omega
      have up : 0 < u := by omega
      obtain ⟨a, ev, endpos⟩ := ih u (Nat.div_lt_self pos (by decide)) up
      have z : x^2 = 3*(3*u^2) := by rw [ux]; ring
      have p := Nat.pow_pos up (n := 2)
      rw [z, Nat.digits_eq_cons_digits_div (by decide : 1 < 3) (by omega),
          Nat.mul_mod_right, Nat.mul_div_cancel_left _ (by decide : 0 < 3),
          Nat.digits_eq_cons_digits_div (by decide : 1 < 3) (by omega),
          Nat.mul_mod_right, Nat.mul_div_cancel_left _ (by decide : 0 < 3)]
      exact ⟨a+2, by rw [Nat.even_iff] at ev ⊢; omega, by
        simp only [places, show (0:ℕ) ≠ 1 by decide, if_false, List.append_nil,
          List.getLast?_map, endpos, Option.map_some]⟩
    · have c : x^2 % 3 = 1 := by
        rw [Nat.pow_mod]
        rcases (show x%3 = 1 ∨ x%3 = 2 by omega) with h1|h1 <;> rw [h1]
      rw [Nat.digits_eq_cons_digits_div (by decide : 1 < 3) (Nat.pow_pos pos).ne', places, c]
      exact ⟨0, by decide, List.getLast?_eq_some_iff.mpr ⟨_, by rw [if_pos rfl]⟩⟩

theorem val_parity (l : List ℕ) : val l % 2 = l.length % 2 := by
  induction l with
  | nil => decide
  | cons a l ih =>
    have p : 3^a % 2 = 1 := by rw [Nat.pow_mod]; norm_num
    rw [val, List.length_cons]
    omega

theorem shift_twice (ds : List ℕ) :
    2 * Nat.ofDigits 3 (ds.map (fun d => d + 1)) + 1 =
    2 * Nat.ofDigits 3 ds + 3^ds.length := by
  induction ds with
  | nil => decide
  | cons a ds ih =>
    simp only [List.map_cons, Nat.ofDigits_cons, List.length_cons, pow_succ]
    omega

theorem pow_even_mod16 (e : ℕ) (Ev : Even e) :
    3^e % 16 = (1 + 4*e) % 16 := by
  rw [Nat.even_iff] at Ev
  obtain ⟨k, rfl⟩ : ∃ k, e = 2*k := ⟨e/2, by omega⟩
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.mul_succ 2 k, pow_add]
    norm_num
    omega

theorem sq_mod8 (x : ℕ) : x^2%8 = 0 ∨ x^2%8 = 1 ∨ x^2%8 = 4 := by
  rw [Nat.pow_mod]
  have H : ∀ a ∈ List.range 8, a^2%8 = 0 ∨ a^2%8 = 1 ∨ a^2%8 = 4 := by decide
  exact H _ (List.mem_range.mpr (Nat.mod_lt x (by decide)))

/-- Also certifies the mod-8 seed used by the finite verifier. -/
theorem square_residues (x y e : ℕ) (Ev : Even e)
    (eq : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) :
    Even x ∧ Odd y ∧ x^2 % 8 = 2*e % 8 := by
  rw [pow_succ (3:ℕ) e] at eq
  have E := pow_even_mod16 e Ev
  rw [Nat.even_iff] at Ev
  have H := congrArg (· % 16) eq
  rw [Nat.add_mod, Nat.mul_mod, Nat.pow_mod y, Nat.add_mod (2*x^2), Nat.mul_mod 2 (x^2),
    Nat.pow_mod x, Nat.mul_mod (3^e), E, Nat.add_mod 1, Nat.mul_mod 4 e] at H
  have K : ∀ i ∈ List.range 16, ∀ j ∈ List.range 16, ∀ z ∈ List.range 16, z%2 = 0 →
      (2%16*(j^2%16)%16+1%16)%16 =
      (2%16*(i^2%16)%16+((1%16+4%16*z%16)%16*(3%16))%16)%16 →
      i%2=0 ∧ j%2=1 ∧ i^2%8=2*z%8 := by decide +kernel
  have P := K _ (List.mem_range.mpr (Nat.mod_lt x (by decide)))
    _ (List.mem_range.mpr (Nat.mod_lt y (by decide)))
    _ (List.mem_range.mpr (Nat.mod_lt e (by decide))) (by omega) H
  rw [Nat.even_iff, Nat.odd_iff]
  have XX : (x%16)^2%8=x^2%8 := by rw [Nat.pow_mod, Nat.mod_mod_of_dvd _ (by decide : 8 ∣ 16), ← Nat.pow_mod]
  omega

theorem no_two (x e a : ℕ) (h : Even e) (j : Even a) (eq : x^2 = 3^e + 3^a) : False := by
  have E := pow_even_mod16 e h
  have A := pow_even_mod16 a j
  have X := sq_mod8 x
  rw [Nat.even_iff] at h j
  omega

/-- The arithmetic system passed to the separate six-exponent check.
    The second coordinate is even by placing the old least exponent there.
    The five lower exponents need not be distinct. -/
structure Six (x y e a b c d f : ℕ) : Prop where
  large : 4 ≤ e
  topEven : Even e
  anotherEven : Even a
  lower : a < e ∧ b < e ∧ c < e ∧ d < e ∧ f < e
  first : x^2 = 3^e + 3^a + 3^b + 3^c + 3^d + 3^f
  second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)

def Excluded : Prop :=
  ∀ x y e a b c d f : ℕ, ¬ Six x y e a b c d f

theorem six_from_four (x y e i j a : ℕ)
    (ev : Even e) (hw : Even a) (ei : e > i) (ij : i > j) (ja : j > a)
    (first : x^2 = val [e,i,j,a]) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) :
    Six x y e a (i-1) (i-1) (i-1) j := by
  refine ⟨?_, ev, hw, by omega, ?_, second⟩
  · rw [Nat.even_iff] at ev
    omega
  · have T : (3:ℕ)^i = 3*3^(i-1) := by
      conv => lhs; rw [show i = (i-1)+1 by omega, pow_succ']
    simp only [val, T] at first
    omega

theorem six_from_six (x y e i j k l a : ℕ)
    (ev : Even e) (hw : Even a) (ei : e > i) (ij : i > j)
    (jk : j > k) (kl : k > l) (la : l > a)
    (first : x^2 = val [e,i,j,k,l,a]) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) :
    Six x y e a i j k l := by
  refine ⟨by omega, ev, hw, by omega, ?_, second⟩
  simp only [val] at first
  omega

theorem list3 {l : List ℕ} (h : l.length = 3) : ∃ i j a, l = [i,j,a] := by
  cases l with | nil => simp at h | cons i l =>
    cases l with | nil => simp at h | cons j l =>
      cases l with | nil => simp at h | cons a l =>
        cases l with | nil => exact ⟨i,j,a,rfl⟩ | cons => simp at h

theorem list5 {l : List ℕ} (h : l.length = 5) : ∃ i j k r a, l = [i,j,k,r,a] := by
  cases l with | nil => simp at h | cons i l =>
    cases l with | nil => simp at h | cons j l =>
      obtain ⟨k,r,a,rfl⟩ := list3 (l := l) (by simpa using h)
      exact ⟨i,j,k,r,a,rfl⟩

theorem short_list (x y e : ℕ) (tail : List ℕ)
    (ev : Even e) (decr : (e :: tail).Pairwise (· > ·))
    (endEven : ∃ a : ℕ, Even a ∧ (e :: tail).getLast? = some a)
    (first : x^2 = val (e :: tail)) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1))
    (short : (e :: tail).length < 8) :
    ∃ a b c d f : ℕ, Six x y e a b c d f := by
  obtain ⟨w, hw, last⟩ := endEven
  have P := (square_residues _ _ _ ev second).1
  have F := val_parity (e :: tail)
  rw [← first, Nat.pow_mod, Nat.even_iff.mp P] at F
  rw [List.length_cons] at F short
  rcases (show tail.length = 1 ∨ tail.length = 3 ∨ tail.length = 5 by omega) with one|three|five
  · cases tail with
    | nil => contradiction
    | cons i tail =>
      have t : tail = [] := List.eq_nil_of_length_eq_zero (by simpa using one)
      subst tail
      have l : i = w := by simpa using last
      subst i
      exact (no_two x e w ev hw (by simpa [val] using first)).elim
  · obtain ⟨i,j,a,rfl⟩ := list3 three
    have l : a = w := by simpa using last
    subst w
    simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at decr
    exact ⟨_,_,_,_,_,six_from_four _ _ _ _ _ _ ev hw decr.1.1 decr.2.1.1 decr.2.2.1.1 first second⟩
  · obtain ⟨i,j,k,r,a,rfl⟩ := list5 five
    have l : a = w := by simpa using last
    subst w
    simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at decr
    exact ⟨_,_,_,_,_,six_from_six _ _ _ _ _ _ _ _ ev hw decr.1.1 decr.2.1.1
      decr.2.2.1.1 decr.2.2.2.1.1 decr.2.2.2.2.1.1 first second⟩

/-- The arithmetic data are extracted from exactly the candidate in the
    LeftToSolve statement. Both roots and the leading exponent are preserved. -/
theorem to_six (m x y : ℕ) (positive : 0 < m)
    (first : m = x*x) (digits : 2 ∉ Nat.digits 3 m)
    (second : Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1)) = y*y)
    (oddLength : Odd (Nat.digits 3 m).length)
    (short : (Nat.digits 3 m).count 1 < 8) :
    ∃ e a b c d f : ℕ, (Nat.digits 3 m).length = e+1 ∧ Six x y e a b c d f := by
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
  rw [← C, top] at short
  rw [top] at P
  rw [pow_two, ← first, top] at B
  rw [top, Nat.ofDigits_digits, first, ← pow_two] at V
  rw [second, Nat.ofDigits_digits, len, first, ← pow_two, ← pow_two] at S
  obtain ⟨a,b,c,d,f,g⟩ := short_list x y e tail E P B V.symm S short
  exact ⟨e,a,b,c,d,f,len,g⟩

/-- The sole remaining input to the weight-eight result is the separately
    investigated arithmetic exclusion. It appears explicitly as a hypothesis. -/
theorem weight_eight (excluded : Excluded) (m : ℕ) (positive : 0 < m)
    (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    8 ≤ (Nat.digits 3 m).count 1 := by
  by_contra! short
  obtain ⟨x,hx⟩ := first
  obtain ⟨y,hy⟩ := second
  obtain ⟨e,a,b,c,d,f,_,s⟩ := to_six m x y positive hx digits hy oddLength short
  exact excluded _ _ _ _ _ _ _ _ s

#print axioms to_six
#print axioms weight_eight

/-- The arithmetic system with eight summands. Only the leading term is distinguished.
    One of the seven other exponents is even and is placed first in that group. -/
structure Eight (x y e a b c d f g j : ℕ) : Prop where
  large : 4 < e
  topEven : Even e
  anotherEven : Even a
  lower : a < e ∧ b < e ∧ c < e ∧ d < e ∧ f < e ∧ g < e ∧ j < e
  first : x^2 = 3^e + 3^a + 3^b + 3^c + 3^d + 3^f + 3^g + 3^j
  second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)

def EightExcluded : Prop :=
  ∀ x y e a b c d f g j : ℕ, ¬ Eight x y e a b c d f g j

theorem three_divides_square (x y e : ℕ)
    (eq : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) : x^2 % 3 = 0 := by
  have P (z : ℕ) : z^2 % 3 = 0 ∨ z^2 % 3 = 1 := by
    rw [Nat.pow_mod]
    rcases (show z%3=0 ∨ z%3=1 ∨ z%3=2 by omega) with w|w|w <;> rw [w] <;> decide
  rw [pow_succ' (3:ℕ) e] at eq
  have X := P x
  have Y := P y
  omega

theorem positive_bottom (m a : ℕ) (H : 0 < m) (M : m % 3 = 0)
    (last : (places (Nat.digits 3 m)).getLast? = some a) : 0 < a := by
  rw [Nat.digits_eq_cons_digits_div (by decide : 1 < 3) H.ne', M, places,
    if_neg (by decide : (0:ℕ) ≠ 1), List.append_nil, List.getLast?_map] at last
  cases h : (places (Nat.digits 3 (m/3))).getLast? with
  | none => rw [h] at last; contradiction
  | some z => rw [h] at last; simp at last; omega

theorem list7 {l : List ℕ} (h : l.length = 7) : ∃ i j k r u v a, l = [i,j,k,r,u,v,a] := by
  cases l with | nil => simp at h | cons i l =>
    cases l with | nil => simp at h | cons j l =>
      obtain ⟨k,r,u,v,a,rfl⟩ := list5 (l := l) (by simpa using h)
      exact ⟨i,j,k,r,u,v,a,rfl⟩

/-- Split any positive non-leading summand other than the marked even one.
    This is permitted even if the summand came from a previous split. -/
theorem six_to_eight {x y e a b c d f : ℕ} (S : Six x y e a b c d f)
    (E : 4 < e) (B : 0 < b) :
    Eight x y e a (b-1) (b-1) (b-1) c d f := by
  have L := S.lower
  refine ⟨E,S.topEven,S.anotherEven,by omega,?_,S.second⟩
  have T : (3:ℕ)^b = 3*3^(b-1) := by
    conv => lhs; rw [show b = (b-1)+1 by omega, pow_succ']
  have F := S.first
  omega

theorem short_list_eight (x y e : ℕ) (tail : List ℕ)
    (ev : Even e) (decr : (e :: tail).Pairwise (· > ·))
    (endEven : ∃ a : ℕ, Even a ∧ 0 < a ∧ (e :: tail).getLast? = some a)
    (first : x^2 = val (e :: tail)) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1))
    (short : (e :: tail).length < 10) :
    ∃ a b c d f g j : ℕ, Eight x y e a b c d f g j := by
  obtain ⟨w, hw, W, last⟩ := endEven
  have W2 : 2 ≤ w := by rw [Nat.even_iff] at hw; omega
  have P := (square_residues _ _ _ ev second).1
  have F := val_parity (e :: tail)
  rw [← first, Nat.pow_mod, Nat.even_iff.mp P] at F
  rw [List.length_cons] at F short
  rcases (show tail.length = 1 ∨ tail.length = 3 ∨ tail.length = 5 ∨ tail.length = 7 by omega)
    with one|three|five|seven
  · cases tail with
    | nil => contradiction
    | cons i tail =>
      have t : tail = [] := List.eq_nil_of_length_eq_zero (by simpa using one)
      subst tail
      have l : i = w := by simpa using last
      subst i
      exact (no_two x e w ev hw (by simpa [val] using first)).elim
  · obtain ⟨i,j,a,rfl⟩ := list3 three
    have l : a = w := by simpa using last
    subst w
    simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at decr
    have G := six_from_four _ _ _ _ _ _ ev hw decr.1.1 decr.2.1.1 decr.2.2.1.1 first second
    exact ⟨_,_,_,_,_,_,_,six_to_eight G (by omega) (by omega)⟩
  · obtain ⟨i,j,k,r,a,rfl⟩ := list5 five
    have l : a = w := by simpa using last
    subst w
    simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at decr
    have G := six_from_six _ _ _ _ _ _ _ _ ev hw decr.1.1 decr.2.1.1
      decr.2.2.1.1 decr.2.2.2.1.1 decr.2.2.2.2.1.1 first second
    exact ⟨_,_,_,_,_,_,_,six_to_eight G (by omega) (by omega)⟩
  · obtain ⟨i,j,k,r,u,v,a,rfl⟩ := list7 seven
    have l : a = w := by simpa using last
    subst w
    simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at decr
    refine ⟨a,i,j,k,r,u,v,?_,ev,hw,?_,?_,second⟩
    · omega
    · omega
    · simp only [val] at first; omega

/-- The arithmetic data are extracted from exactly the candidate in the
    LeftToSolve statement. Both roots and the leading exponent are preserved. -/
theorem to_eight (m x y : ℕ) (positive : 0 < m)
    (first : m = x*x) (digits : 2 ∉ Nat.digits 3 m)
    (second : Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1)) = y*y)
    (oddLength : Odd (Nat.digits 3 m).length)
    (short : (Nat.digits 3 m).count 1 < 10) :
    ∃ e a b c d f g j : ℕ, (Nat.digits 3 m).length = e+1 ∧ Eight x y e a b c d f g j := by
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
  rw [← C, top] at short
  rw [top] at P
  rw [pow_two, ← first, top] at B
  rw [top, Nat.ofDigits_digits, first, ← pow_two] at V
  rw [second, Nat.ofDigits_digits, len, first, ← pow_two, ← pow_two] at S
  have D := three_divides_square _ _ _ S
  rw [pow_two, ← first] at D
  obtain ⟨w,W,R⟩ := B
  have H := positive_bottom m w positive D (by rwa [top])
  obtain ⟨a,b,c,d,f,g,j,G⟩ := short_list_eight x y e tail E P ⟨w,W,H,R⟩ V.symm S short
  exact ⟨e,a,b,c,d,f,g,j,len,G⟩

/-- The sole remaining input to the weight-ten result is the separately
    investigated arithmetic exclusion. It appears explicitly as a hypothesis. -/
theorem weight_ten (excluded : EightExcluded) (m : ℕ) (positive : 0 < m)
    (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    10 ≤ (Nat.digits 3 m).count 1 := by
  by_contra! short
  obtain ⟨x,hx⟩ := first
  obtain ⟨y,hy⟩ := second
  obtain ⟨e,a,b,c,d,f,g,j,_,s⟩ := to_eight m x y positive hx digits hy oddLength short
  exact excluded _ _ _ _ _ _ _ _ _ _ s

#print axioms to_eight
#print axioms weight_ten


/-- For odd lengths through 15, every possible factor d=y−x fails
    already by size, integrality or parity. No digit filter is needed. -/
def rejects (h d : ℕ) : Bool :=
  let q := 3^(2*h)
  let r := (3*q-1)/2
  let z := r/d
  let w := ((z-d)/2)^2
  r%d != 0 || (z-d)%2 != 0 || w < q || 3*q ≤ w

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem finite_certificate :
    (List.range 8).all fun h => (List.range (3^h)).all fun i => rejects h (i+1) := by
  decide +kernel

theorem leading_large (x y e : ℕ) (ev : Even e)
    (lo : 3^e ≤ x^2) (hi : x^2 < 3^(e+1))
    (eq : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) : 14 < e := by
  by_contra! hsmall
  obtain ⟨h,hh⟩ : ∃ h, e = 2*h := ⟨e/2, by rw [Nat.even_iff] at ev; omega⟩
  subst e
  have B : h < 8 := by omega
  have O := Nat.one_le_pow (2*h) 3 (by decide)
  rw [pow_succ' (3:ℕ) (2*h)] at hi eq
  have XY : x < y := by
    by_contra! F
    have H := Nat.pow_le_pow_left F 2
    omega
  let d := y-x
  let z := y+x
  have Z : z = d + 2*x := by dsimp [d,z]; omega
  have pos : 0 < d := by omega
  have R : 2*(d*z)+1 = 3*3^(2*h) := by
    have Y : y = d+x := by omega
    rw [Y] at eq
    rw [Z]; linarith only [eq]
  have low : 3^h ≤ x := by
    by_contra! r
    have S := Nat.pow_lt_pow_left r (by decide : 2 ≠ 0)
    rw [Nat.mul_comm 2 h, pow_mul] at lo
    omega
  have upper : d ≤ 3^h := by
    by_contra! g
    have G := Nat.mul_le_mul g.le (show 3*(3^h) ≤ z by omega)
    rw [Nat.mul_comm 2 h, pow_mul] at R
    nlinarith
  have CH := List.all_eq_true.mp (List.all_eq_true.mp finite_certificate h (List.mem_range.mpr B))
    (d-1) (List.mem_range.mpr (by omega))
  have W : (3*3^(2*h)-1)/2 = d*z := by omega
  unfold rejects at CH
  simp only [show d-1+1=d by omega, W, Nat.mul_mod_right, Nat.mul_div_cancel_left _ pos,
    show z-d=2*x by omega, Nat.mul_mod_right, Nat.mul_div_cancel_left _ (by decide : 0<2),
    Bool.or_eq_true, decide_eq_true_eq] at CH
  simp [not_lt.mpr lo,not_le.mpr hi] at CH

theorem split_positive (e : ℕ) (u : List ℕ)
    (lt : ∀ i ∈ u, i < e) (pos : u.length < val u) :
    ∃ v : List ℕ, v.length = u.length + 2 ∧ val v = val u ∧ ∀ i ∈ v, i < e := by
  induction u with
  | nil => simp [val] at pos
  | cons i l ih =>
    have below : i < e := lt i (by simp)
    have rest : ∀ j ∈ l, j < e := fun j hj => lt j (by simp [hj])
    cases i with
    | zero =>
      simp only [List.length_cons, val, pow_zero] at pos
      obtain ⟨v,V,H,M⟩ := ih rest (by omega)
      exact ⟨0::v, by simp [V], by simp [val,H], by simpa [below] using M⟩
    | succ i =>
      refine ⟨i::i::i::l, rfl, ?_, ?_⟩
      · simp only [val, pow_succ']; omega
      · simp only [List.mem_cons, forall_eq_or_imp]
        exact ⟨by omega,by omega,by omega,rest⟩

theorem grow (e n : ℕ) (u : List ℕ) (lt : ∀ i ∈ u, i < e)
    (room : u.length + 2*n ≤ val u) :
    ∃ v : List ℕ, v.length = u.length + 2*n ∧ val v = val u ∧ ∀ i ∈ v, i < e := by
  induction n generalizing u with
  | zero => exact ⟨u,by omega,rfl,lt⟩
  | succ n ih =>
    obtain ⟨w,W,G,L⟩ := split_positive e u lt (by omega)
    obtain ⟨v,V,H,M⟩ := ih w L (by omega)
    exact ⟨v, by omega,H.trans G,M⟩

/-- At odd length a candidate has even weight at least four. After retaining
    the leading and the least occupied exponent, the remaining summands may be
    split as needed. This statement handles 4,6,8,10,...,28 summands. -/
theorem pad (x y e n : ℕ) (tail : List ℕ)
    (ev : Even e) (decr : (e :: tail).Pairwise (· > ·))
    (endEven : ∃ a : ℕ, Even a ∧ 0 < a ∧ (e :: tail).getLast? = some a)
    (first : x^2 = val (e :: tail)) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1))
    (short : (e :: tail).length ≤ n) (en : Even n) (cap : n ≤ 28) :
    ∃ v : List ℕ, v.length + 1 = n ∧ (∃ i ∈ v, Even i) ∧ (∀ i ∈ v, i < e) ∧
        x^2 = val (e::v) := by
  obtain ⟨w, hw, W, last⟩ := endEven
  have W2 : 2 ≤ w := by rw [Nat.even_iff] at hw; omega
  have P := (square_residues _ _ _ ev second).1
  have F := val_parity (e :: tail)
  rw [← first, Nat.pow_mod, Nat.even_iff.mp P] at F
  cases tail with
  | nil => simp at F
  | cons j l =>
    rw [List.getLast?_cons_cons] at last
    obtain ⟨u,U⟩ := List.getLast?_eq_some_iff.mp last
    rw [U] at decr first short F
    have H := List.pairwise_cons.mp decr
    have K := List.pairwise_append.mp H.2
    have below : ∀ i ∈ u, i < e := fun i hi => H.1 i (by simp [hi])
    have bw : w < e := H.1 w (by simp)
    have room : 27 ≤ val u := by
      cases u with
      | nil => exact (no_two x e w ev hw (by simpa [val] using first)).elim
      | cons i rest =>
        have I := K.2.2 i (by simp) w (by simp)
        have R : 3^3 ≤ (3:ℕ)^i := Nat.pow_le_pow_right (by decide) (by omega)
        rw [val]; omega
    rw [Nat.even_iff] at en
    simp only [List.length_cons,List.length_append,List.length_nil] at short F
    obtain ⟨k,B⟩ : ∃ k, n = u.length+2+2*k := ⟨(n-(u.length+2))/2,by omega⟩
    obtain ⟨v,V,G,L⟩ := grow e k u below (by omega)
    refine ⟨w::v,by rw [List.length_cons]; omega,⟨w,by simp,hw⟩,?_,?_⟩
    · simpa [bw] using L
    · rw [first,val,val_append,val,val,val,val,G]; omega

/-- Exact reduction with the strengthened threshold on the leading exponent.
    For example n=10 gives the input for a ten-term sieve. -/
theorem to_n (m x y n : ℕ) (positive : 0 < m)
    (first : m = x*x) (digits : 2 ∉ Nat.digits 3 m)
    (second : Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1)) = y*y)
    (oddLength : Odd (Nat.digits 3 m).length)
    (short : (Nat.digits 3 m).count 1 < n+2) (en : Even n) (cap : n ≤ 28) :
    ∃ (e : ℕ) (l : List ℕ), (Nat.digits 3 m).length = e+1 ∧ l.length+1 = n ∧
      14 < e ∧ Even e ∧ (∃ i ∈ l, Even i) ∧ (∀ i ∈ l, i < e) ∧
      x^2 = val (e::l) ∧ 2*y^2+1 = 2*x^2+3^(e+1) := by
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
  rw [← C, top] at short
  rw [top] at P
  rw [pow_two, ← first, top] at B
  rw [top, Nat.ofDigits_digits, first, ← pow_two] at V
  rw [second, Nat.ofDigits_digits, len, first, ← pow_two, ← pow_two] at S
  have D3 := three_divides_square _ _ _ S
  rw [pow_two, ← first] at D3
  obtain ⟨w,W,R⟩ := B
  have H := positive_bottom m w positive D3 (by rwa [top])
  have X := (square_residues _ _ _ E S).1
  have F := val_parity (e :: tail)
  rw [V,Nat.pow_mod,Nat.even_iff.mp X] at F
  have short' : (e :: tail).length ≤ n := by rw [Nat.even_iff] at en; omega
  obtain ⟨v,L,T,U,G⟩ := pad x y e n tail E P ⟨w,W,H,R⟩ V.symm S short' en cap
  have hi := Nat.lt_base_pow_length_digits (m:=m) (by decide : 1 < 3)
  rw [len, first, ← pow_two] at hi
  have low : 3^e ≤ x^2 := by rw [← V,val]; omega
  exact ⟨e,v,len,L,leading_large _ _ _ E low hi S,E,T,U,G,S⟩

#print axioms leading_large
#print axioms to_n

/-- Unconditional restrictions, requiring no external sieve or transfer. -/
theorem restrictions (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    17 ≤ (Nat.digits 3 m).length ∧ 36 ∣ m ∧
    Even ((Nat.digits 3 m).count 1) ∧ 4 ≤ (Nat.digits 3 m).count 1 := by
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
  rw [top] at C
  rw [top] at P
  rw [pow_two, ← first, top] at B
  rw [top, Nat.ofDigits_digits, first, ← pow_two] at V
  rw [second, Nat.ofDigits_digits, len, first, ← pow_two, ← pow_two] at S
  have D3 := three_divides_square _ _ _ S
  rw [pow_two, ← first] at D3
  obtain ⟨w,W,R⟩ := B
  have H := positive_bottom m w positive D3 (by rwa [top])
  have X := (square_residues _ _ _ E S).1
  have F := val_parity (e :: tail)
  rw [V,Nat.pow_mod,Nat.even_iff.mp X] at F
  have hi := Nat.lt_base_pow_length_digits (m:=m) (by decide : 1 < 3)
  rw [len, first, ← pow_two] at hi
  have low : 3^e ≤ x^2 := by rw [← V,val]; omega
  have big := leading_large _ _ _ E low hi S
  refine ⟨by rw [Nat.even_iff] at E; omega,?_,?_,?_⟩
  · have div : 6 ∣ x := by
      rw [first,← pow_two,Nat.pow_mod] at D3
      rw [Nat.even_iff] at X
      have hh : x%3=0 := by
        rcases (show x%3=0 ∨ x%3=1 ∨ x%3=2 by omega) with z|z|z
        · exact z
        · rw [z] at D3; contradiction
        · rw [z] at D3; contradiction
      omega
    rw [first]
    exact Nat.mul_dvd_mul div div
  · rw [Nat.even_iff]; omega
  · by_contra! h
    obtain ⟨a,l,_,le,_,ae,ex,_,sq,_⟩ :=
      to_n m x y 2 positive first digits second oddLength h (by decide) (by decide)
    obtain ⟨b,hb⟩ := List.length_eq_one_iff.mp (by omega : l.length=1)
    rw [hb] at ex sq
    simp only [List.mem_singleton,exists_eq_left] at ex
    simp only [val,Nat.add_zero] at sq
    exact no_two x a b ae ex sq

#print axioms restrictions
end Ternary.OddSix
