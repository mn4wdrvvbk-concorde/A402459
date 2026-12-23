import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic.Ring

/-!
# A first-order obstruction from a simple prime divisor

Signed coefficients are allowed. The index list need not be duplicate-free.
Only the Euclidean divisibility property of the prime is used, stated
explicitly so this file has no dependency on a primality library.
-/
namespace Ternary.SimplePrime

def Euclid (q : ℤ) : Prop := ∀ a b : ℤ, q ∣ a*b → q ∣ a ∨ q ∣ b

def total {ι : Type} (I : List ι) (f : ι → ℤ) := (I.map f).sum

theorem linear_term (B : ℤ) (k : ℕ) :
    ∃ z : ℤ, B^k = 1 + (B-1)*(k:ℤ) + (B-1)^2*z := by
  induction k with
  | zero => exact ⟨0,by simp⟩
  | succ k ih =>
    obtain ⟨z,h⟩ := ih
    refine ⟨(k:ℤ)+B*z,?_⟩
    rw [pow_succ,h,Int.natCast_succ]
    ring

theorem expansion {ι : Type} (I : List ι) (c : ι → ℤ) (k : ι → ℕ) (B : ℤ) :
    ∃ z : ℤ, total I (fun i => c i * B^(k i)) =
      total I c + (B-1) * total I (fun i => c i * (k i:ℤ)) + (B-1)^2*z := by
  induction I with
  | nil => exact ⟨0,by simp [total]⟩
  | cons i I ih =>
    obtain ⟨z,h⟩ := ih
    obtain ⟨w,r⟩ := linear_term B (k i)
    refine ⟨z + c i * w,?_⟩
    simp only [total,List.map_cons,List.sum_cons] at h ⊢
    rw [h,r]
    ring

/-- If q occurs once in B-1 and the multiplier A is prime to q, both
    x and the signed first moment must vanish modulo q. -/
theorem obstruction {ι : Type} (I : List ι) (c : ι → ℤ) (k : ι → ℕ)
    (q B A x : ℤ) (nz : q ≠ 0) (prime : Euclid q) (unit : ¬ q ∣ A)
    (div : q ∣ B-1) (simple : ¬ q^2 ∣ B-1) (zero : total I c = 0)
    (eq : total I (fun i => c i * B^(k i)) = A*x^2) :
    q ∣ x ∧ q ∣ total I (fun i => c i * (k i:ℤ)) := by
  obtain ⟨u,hu⟩ := div
  have good : ¬ q ∣ u := by
    rintro ⟨v,hv⟩
    exact simple ⟨v, by rw [hu,hv]; ring⟩
  obtain ⟨z,h⟩ := expansion I c k B
  rw [eq,zero,hu] at h
  let S := total I (fun i => c i * (k i:ℤ))
  have p : q ∣ A*x^2 := ⟨u*S + q*u^2*z, by rw [h]; unfold S; ring⟩
  have p2 := (prime _ _ p).resolve_left unit
  rw [pow_two] at p2
  have px : q ∣ x := (prime _ _ p2).elim id id
  refine ⟨px,?_⟩
  obtain ⟨w,hw⟩ := px
  have d : q^2 ∣ q * (u*S) := by
    refine ⟨A*w^2-u^2*z,?_⟩
    calc
      _ = (0 + q*u*S + (q*u)^2*z) - (q*u)^2*z := by ring
      _ = _ := by unfold S; rw [← h,hw]; ring
  rw [pow_two] at d
  exact (prime _ _ (Int.dvd_of_mul_dvd_mul_left nz d)).resolve_left good

theorem euclid_pow {q a : ℤ} (prime : Euclid q) (ha : ¬ q ∣ a) (n : ℕ)
    (one : ¬ q ∣ 1) : ¬ q ∣ a^n := by
  induction n with
  | zero => rwa [pow_zero]
  | succ n ih =>
    rw [pow_succ]
    exact fun h => ih ((prime _ _ h).resolve_right ha)

/-- Specialization to the square normalization 2·3^8 of A402459. -/
theorem obstruction_ternary {ι : Type} (I : List ι) (c : ι → ℤ) (k : ι → ℕ)
    (D : ℕ) (q x : ℤ) (large : 5 ≤ q) (prime : Euclid q)
    (div : q ∣ 3^D-1) (simple : ¬ q^2 ∣ 3^D-1) (zero : total I c = 0)
    (eq : total I (fun i => c i * (3^D)^(k i)) = 2*3^8*x^2) :
    q ∣ x ∧ q ∣ total I (fun i => c i * (k i:ℤ)) := by
  have small (a : ℤ) (lo : 0 < a) (hi : a < 5) : ¬ q ∣ a :=
    fun h => (not_le_of_gt (hi.trans_le large)) (Int.le_of_dvd lo h)
  have unit : ¬ q ∣ 2*3^8 := by
    intro h
    exact euclid_pow prime (small 3 (by decide) (by decide)) 8
      (small 1 (by decide) (by decide)) ((prime _ _ h).resolve_left (small 2 (by decide) (by decide)))
  exact obstruction I c k q (3^D) (2*3^8) x (by omega) prime unit div simple zero eq

#print axioms obstruction
#print axioms obstruction_ternary
end Ternary.SimplePrime
