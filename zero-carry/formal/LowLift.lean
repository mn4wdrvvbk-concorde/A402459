import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Data.Fintype.Basic

/-!
# OEIS A402459 — every H2 low branch lifts

The simultaneous low-digit and square congruence filters of R3.H2 do not
close at any finite depth. Each of the three allowed seeds survives through
all higher powers of three. No upper-digit conditions or global square
equality are asserted here.

The original six-digit necessary condition is in ZeroCarry.suffix at
https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/formal/H2Suffix.lean .
-/

namespace LowLift

/-- None of the low n trits equals bad. -/
def Avoid (bad n z : ℕ) : Prop := ∀ i : Fin n, z / 3^i.val % 3 ≠ bad

private theorem extend {bad j z c : ℕ}
    (h : Avoid bad j z) (hc : (z / 3^j + c) % 3 ≠ bad) :
    Avoid bad (j+1) (z + 3^j * c) := by
  intro i
  by_cases eq : i.val = j
  · rw [eq, Nat.add_mul_div_left _ _ (by positivity)]
    exact hc
  have hi : i.val < j := by omega
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show i.val+1 ≤ j from hi)
  rw [show (3:ℕ)^j = 3^(i.val + (1+k)) by congr 1; omega, pow_add, mul_assoc,
    Nat.add_mul_div_left _ _ (by positivity), Nat.add_mod,
    Nat.mod_eq_zero_of_dvd (show 3 ∣ 3^(1+k)*c by
      rw [pow_add, pow_one, mul_assoc]; exact dvd_mul_right _ _),
    add_zero, Nat.mod_mod]
  exact h ⟨i.val,hi⟩

private theorem nextU (a b u : ℕ) (hu : u % 3 ≠ 0) :
    ∃ t : ℕ, t < 3 ∧ (a + 2*t)%3 ≠ 2 ∧ (b + 2*u*t)%3 ≠ 0 := by
  by_cases h : a%3 ≠ 2 ∧ b%3 ≠ 0
  · exact ⟨0, by decide, by simpa using h⟩
  by_cases k : (a+2)%3 ≠ 2 ∧ (b+2*u)%3 ≠ 0
  · exact ⟨1, by decide, by simpa using k⟩
  exact ⟨2, by decide, by omega⟩

private theorem nextV (a b v : ℕ) (hv : v % 3 ≠ 0) :
    ∃ t : ℕ, t < 3 ∧ (a + 4*v*t)%3 = b%3 := by
  by_cases h : a%3 = b%3
  · exact ⟨0, by decide, by simpa using h⟩
  by_cases k : (a+4*v)%3 = b%3
  · exact ⟨1, by decide, by simpa using k⟩
  refine ⟨2, by decide, ?_⟩
  rcases (show v%3 = 1 ∨ v%3 = 2 by omega) with hv1|hv2 <;> omega

def Alive (j u v : ℕ) : Prop :=
  0 < u ∧ u < 3^j ∧ u%3 ≠ 0 ∧ v%3 ≠ 0 ∧
  Avoid 2 j (2*u-1) ∧ Avoid 0 j (u^2) ∧
  (18*v^2) % 3^j = (2*u^2+1) % 3^j

private theorem seeds : Alive 6 20 2 ∧ Alive 6 142 16 ∧ Alive 6 412 26 := by
  unfold Alive Avoid
  decide +kernel

private theorem keep {j m n t : ℕ} (hm : m ∣ n) :
    (j+n*t)%m = j%m := by
  obtain ⟨w, hw⟩ := hm
  rw [hw, mul_assoc, Nat.add_mul_mod_self_left]

private theorem liftV {j v R : ℕ} (hj : 6 ≤ j) (hv : v%3 ≠ 0)
    (hc : 18*v^2 % 3^j = R % 3^j) :
    ∃ w, w%3 ≠ 0 ∧ 18*w^2 % 3^(j+1) = R % 3^(j+1) ∧
      w % 3^(j-2) = v % 3^(j-2) := by
  let a := 3^(j-2)
  have he : 3^j = 9*a := by
    unfold a
    rw [← show (3:ℕ)^2 = 9 by decide, ← pow_add, Nat.add_sub_of_le (by omega)]
  have ha : 3 ∣ a := dvd_pow_self _ (by omega)
  obtain ⟨t,_,ht⟩ := nextV (18*v^2/3^j) (R/3^j) v hv
  refine ⟨v+a*t, ?_, ?_, Nat.add_mul_mod_self_left _ _ _⟩
  · rw [keep ha]; exact hv
  have eq : 18*(v+a*t)^2 = 18*v^2 + 3^j * (4*v*t + a*(2*t^2)) := by
    rw [he]; ring
  rw [eq, pow_succ 3 j, Nat.mod_mul, Nat.mod_mul (x:=R),
    Nat.add_mul_mod_self_left, hc, Nat.add_mul_div_left _ _ (by positivity),
    ← add_assoc, keep ha, ht]

/-- Every surviving low pair extends by at least one further trit. -/
theorem step {j u v : ℕ} (hj : 6 ≤ j) (h : Alive j u v) :
    ∃ w z, Alive (j+1) w z ∧ w % 3^j = u ∧ z % 3^(j-2) = v % 3^(j-2) := by
  obtain ⟨hu,lu,h3,hv,hA,hB,hc⟩ := h
  obtain ⟨t,lt,ht,hs⟩ := nextU ((2*u-1)/3^j) (u^2/3^j) u h3
  let w := u+3^j*t
  have he : w^2 = u^2 + 3^j*(2*u*t + 3^j*t^2) := by unfold w; ring
  have hr : 2*w^2+1 = (2*u^2+1) + 3^j*(2*(2*u*t+3^j*t^2)) := by rw [he]; ring
  obtain ⟨z,hz,hc',hv'⟩ := liftV (R:=2*w^2+1) hj hv (by
    rw [hr, Nat.add_mul_mod_self_left]; exact hc)
  refine ⟨w,z, ?_, ?_, hv'⟩
  · have hd : 3 ∣ 3^j := dvd_pow_self _ (by omega)
    refine ⟨by unfold w; omega, ?_, ?_, hz, ?_, ?_, hc'⟩
    · have hlt := Nat.mul_le_mul_left (3^j) (show t ≤ 2 by omega)
      unfold w
      rw [pow_succ]
      omega
    · unfold w
      rw [keep hd]; exact h3
    · have ha : 2*w-1 = 2*u-1 + 3^j*(2*t) := by
        unfold w
        rw [mul_add, Nat.sub_add_comm (by omega : 1 ≤ 2*u)]
        ring
      rw [ha]
      exact extend hA ht
    · rw [he]
      apply extend hB
      rw [← add_assoc, keep hd]
      exact hs
  · unfold w
    rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt lu]

private theorem grow {j a u v : ℕ} (hj : 6 ≤ j) (h : Alive 6 u v) (ha : u = a) :
    ∃ w z, Alive j w z ∧ w % 729 = a := by
  induction j, hj using Nat.le_induction with
  | base =>
    have lu : u < 729 := h.2.1
    exact ⟨u,v,h, (Nat.mod_eq_of_lt lu).trans ha⟩
  | succ j hj ih =>
    obtain ⟨w,z,ok,hm⟩ := ih
    obtain ⟨w',z',ok',hw',_⟩ := step hj ok
    have d : 729 ∣ 3^j := pow_dvd_pow 3 hj
    exact ⟨w',z',ok', by rw [← Nat.mod_mod_of_dvd w' d, hw', hm]⟩

/-- All three displacement suffixes survive at every higher precision. -/
theorem all_lift {j a : ℕ} (hj : 6 ≤ j) (ha : a=20 ∨ a=142 ∨ a=412) :
    ∃ u x : ℕ, 0 < u ∧ u < 3^j ∧ u % 729 = a ∧ 3 ∣ x ∧ ¬ 9 ∣ x ∧
      (∀ i : ℕ, i < j → (2*u-1) / 3^i % 3 ≤ 1) ∧
      (∀ i : ℕ, i < j → u^2 / 3^i % 3 ≠ 0) ∧
      2*x^2 % 3^j = (2*u^2+1) % 3^j := by
  have K : ∃ w z, Alive j w z ∧ w%729 = a := by
    rcases ha with h|h|h
    · exact grow hj seeds.1 h.symm
    · exact grow hj seeds.2.1 h.symm
    · exact grow hj seeds.2.2 h.symm
  obtain ⟨u,v,⟨hu,lu,_,hv,hA,hB,hc⟩,hm⟩ := K
  refine ⟨u,3*v,hu,lu,hm,dvd_mul_right _ _,by omega,?_,?_,?_⟩
  · intro i hi
    have ht : (2*u-1)/3^i%3 ≠ 2 := hA ⟨i,hi⟩
    omega
  · exact fun i hi => hB ⟨i,hi⟩
  · rw [show 2*(3*v)^2=18*v^2 by ring]
    exact hc

end LowLift

#check LowLift.step
#check LowLift.all_lift
#print axioms LowLift.step
#print axioms LowLift.all_lift
