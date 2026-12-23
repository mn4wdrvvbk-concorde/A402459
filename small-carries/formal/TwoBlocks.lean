import Mathlib

/-!
# OEIS A402459 — the two low blocks in the exceptional odd family

Let δ be prime to three. If the first 2r ternary digits of 2δ+4·3^r
and δ² belong to {0,1}, then 4δ modulo 3^(2r) can take only three
values. Only r ≥ 3 is needed. This is a local restriction, not a proof of H1.
The initial modulo-nine argument follows the rigidity proof in
https://github.com/lefttosolve2/open-math-agents/pull/344065 .
-/

namespace TwoBlocks

def Legal (n z : ℕ) : Prop := ∀ j : ℕ, j < n → z / 3^j % 3 ≤ 1

private theorem restrict {r n z : ℕ} (h : Legal n z) (le : r ≤ n) :
    Legal r z := fun j hj => h j (lt_of_lt_of_le hj le)

private theorem discard {r z a : ℕ} (h : Legal r (z + 3^r * a)) :
    Legal r z := by
  intro i hi
  obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show i + 1 ≤ r from hi)
  have := h i hi
  rw [show r = i + (1+j) by omega, pow_add, mul_assoc,
    Nat.add_mul_div_left _ _ (by positivity), Nat.add_mod,
    Nat.mod_eq_zero_of_dvd (show 3 ∣ 3^(1+j)*a by
      rw [pow_add, pow_one, mul_assoc]; exact dvd_mul_right _ _),
    add_zero, Nat.mod_mod] at this
  exact this

private theorem top {r a b : ℕ} (h : Legal (2*r) (b + 3^r * a)) (hb : b < 3^r) :
    Legal r a := by
  intro i hi
  have t := h (r+i) (by omega)
  rw [pow_add, ← Nat.div_div_eq_div_mul, Nat.add_mul_div_left _ _ (by positivity),
    Nat.div_eq_of_lt hb, zero_add] at t
  exact t

private theorem start {u : ℕ} (hu : u % 3 ≠ 0) (hd : Legal 2 (2*u))
    (hs : Legal 2 (u^2)) : u % 9 = 2 := by
  have h0 := hd 0 (by decide)
  have h1 := hd 1 (by decide)
  have h2 := hs 1 (by decide)
  simp only [pow_zero, pow_one, Nat.div_one] at h0 h1 h2
  have seed : ∀ r ∈ List.range 9, r % 3 ≠ 0 → 2*r%3 ≤ 1 → 2*r/3%3 ≤ 1 →
      r^2%9/3 ≤ 1 → r = 2 := by decide +kernel
  have sn : u^2%9/3 ≤ 1 := by
    rw [show (9:ℕ) = 3*3 by decide, Nat.mod_mul_right_div_self]
    exact h2
  rw [Nat.pow_mod] at sn
  have t : 2*(u%9)/3%3 ≤ 1 := by
    rw [← Nat.mod_mul_right_div_self, show 3*3 = 9 by decide,
      show 2*(u%9)%9 = 2*u%9 by rw [Nat.mul_mod 2 u],
      show (9:ℕ) = 3*3 by decide, Nat.mod_mul_right_div_self]
    exact h1
  exact seed (u%9) (List.mem_range.mpr (by omega)) (by omega) (by omega) t sn

theorem first {r u : ℕ} (hr : 2 ≤ r) (hu : u % 3 ≠ 0)
    (hd : Legal r (2*u)) (hs : Legal r (u^2)) : u % 3^r = 2 := by
  induction r, hr using Nat.le_induction with
  | base => exact start hu hd hs
  | succ j hj ih =>
    have step := ih (restrict hd (by omega)) (restrict hs (by omega))
    let b := u / 3^j
    have e : u = 2 + 3^j * b := by
      unfold b
      exact (by rw [← step, Nat.mod_add_div])
    have lt : 4 < 3^j := lt_of_lt_of_le (by decide : 4 < 3^2)
      (Nat.pow_le_pow_right (by decide) hj)
    have d := hd j (by omega)
    have s := hs j (by omega)
    rw [show 2*u = 4 + 3^j * (2*b) by rw [e]; ring,
      Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt lt, zero_add] at d
    rw [show u^2 = 4 + 3^j * (4*b + 3^j * b^2) by rw [e]; ring,
      Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt lt, zero_add,
      Nat.add_mod, Nat.mod_eq_zero_of_dvd (show 3 ∣ 3^j * b^2 from
        dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _), add_zero, Nat.mod_mod] at s
    rw [show (4*b)%3 = b%3 by rw [Nat.mul_mod]; norm_num] at s
    rw [show (2*b)%3 = (2*(b%3))%3 by
      rw [Nat.mul_mod, Nat.mod_eq_of_lt (by decide : 2<3)]] at d
    have eq : b = 3 * (b/3) := by omega
    rw [show u = 2 + 3^(j+1) * (b/3) by rw [pow_succ, mul_assoc, ← eq]; exact e,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by rw [pow_succ]; omega)]

private theorem small {a : ℕ} (hp : Legal 3 (2*a+4)) (hq : Legal 3 (4*a)) :
    (2*a+4)%27 = 4 ∨ (2*a+4)%27 = 9 ∨ (2*a+4)%27 = 10 := by
  have eq := Nat.mod_add_div a 27
  have ep : 2*a+4 = 2*(a%27)+4 + 3^3*(2*(a/27)) := by norm_num; omega
  have eq' : 4*a = 4*(a%27) + 3^3*(4*(a/27)) := by norm_num; omega
  rw [ep] at hp
  rw [eq'] at hq
  have p := discard hp
  have q := discard hq
  have seed : ∀ a ∈ List.range 27, (2*a+4)%3 ≤ 1 → (2*a+4)/3%3 ≤ 1 →
      (2*a+4)/9%3 ≤ 1 → 4*a%3 ≤ 1 → 4*a/3%3 ≤ 1 → 4*a/9%3 ≤ 1 →
      (2*a+4)%27 = 4 ∨ (2*a+4)%27 = 9 ∨ (2*a+4)%27 = 10 := by decide +kernel
  have h := seed (a%27) (List.mem_range.mpr (by omega))
    (by simpa only [pow_zero,Nat.div_one] using p 0 (by decide)) (p 1 (by decide)) (p 2 (by decide))
    (by simpa only [pow_zero,Nat.div_one] using q 0 (by decide)) (q 1 (by decide)) (q 2 (by decide))
  rw [ep, show (3:ℕ)^3 = 27 by decide, Nat.add_mul_mod_self_left]
  exact h

theorem second {r a : ℕ} (hr : 3 ≤ r) (hp : Legal r (2*a+4)) (hq : Legal r (4*a)) :
    ∃ b t : ℕ, (b=0 ∨ b=10 ∨ b=12) ∧
      2*a+4 = (b+8)/2 + 3^r*t ∧ 4*a = b + 3^r*(2*t) := by
  induction r, hr using Nat.le_induction with
  | base =>
    rcases small hp hq with h|h|h
    · exact ⟨0,(2*a+4)/27,by decide,by norm_num; omega,by norm_num; omega⟩
    · exact ⟨10,(2*a+4)/27,by decide,by norm_num; omega,by norm_num; omega⟩
    · exact ⟨12,(2*a+4)/27,by decide,by norm_num; omega,by norm_num; omega⟩
  | succ j hj ih =>
    obtain ⟨b,t,hb,p,q⟩ := ih (restrict hp (by omega)) (restrict hq (by omega))
    have lt : 27 ≤ 3^j := Nat.pow_le_pow_right (by decide : 0 < (3:ℕ)) hj
    have d := hp j (by omega)
    have s := hq j (by omega)
    rw [p, Nat.add_mul_div_left _ _ (by omega),
      Nat.div_eq_of_lt (by omega : (b+8)/2 < 3^j), zero_add] at d
    rw [q, Nat.add_mul_div_left _ _ (by omega),
      Nat.div_eq_of_lt (by omega : b < 3^j), zero_add] at s
    rw [show (2*t)%3 = (2*(t%3))%3 by
      rw [Nat.mul_mod, Nat.mod_eq_of_lt (by decide : 2<3)]] at s
    have e : t = 3 * (t/3) := by omega
    refine ⟨b,t/3,hb,?_,?_⟩
    · rw [pow_succ, mul_assoc, ← e]; exact p
    · rw [show 3^(j+1) * (2*(t/3)) = 3^j * (2*t) by
        calc
          _ = 3^j * (2*(3*(t/3))) := by rw [pow_succ]; ring
          _ = _ := by rw [← e]]
      exact q

/-- Two-block necessary condition for the odd exceptional carry family. -/
theorem two_blocks {r δ : ℕ} (hr : 3 ≤ r) (hu : δ % 3 ≠ 0)
    (hd : Legal (2*r) (2*δ + 4*3^r)) (hs : Legal (2*r) (δ^2)) :
    δ % 3^r = 2 ∧ ∃ b : ℕ, (b=0 ∨ b=10 ∨ b=12) ∧
      (4*δ) % (3^r)^2 = 8 + b*3^r := by
  rw [mul_comm 4 (3^r)] at hd
  have h := first (show 2 ≤ r by omega) hu
    (discard (restrict hd (by omega))) (restrict hs (by omega))
  refine ⟨h,?_⟩
  let a := δ / 3^r
  have e : δ = 2 + 3^r*a := by
    unfold a
    rw [← h, Nat.mod_add_div]
  have lt : 27 ≤ 3^r := Nat.pow_le_pow_right (by decide : 0 < (3:ℕ)) hr
  rw [show 2*δ + 3^r*4 = 4 + 3^r*(2*a+4) by rw [e]; ring] at hd
  rw [show δ^2 = 4 + 3^r*(4*a+3^r*a^2) by rw [e]; ring] at hs
  obtain ⟨b,t,hb,_,hq⟩ := second hr (top hd (by omega)) (discard (top hs (by omega)))
  refine ⟨b,hb,?_⟩
  have u : 4*δ = 8 + b*3^r + (3^r)^2*(2*t) := by
    calc
      _ = 8 + 3^r*(4*a) := by rw [e]; ring
      _ = _ := by rw [hq]; ring
  have bound : 8 + b*3^r < (3^r)^2 := by
    have h1 := Nat.mul_le_mul_right (3^r) (show b ≤ 12 by omega)
    have h2 := Nat.mul_le_mul_right (3^r) lt
    rw [pow_two]
    omega
  rw [u, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt bound]

end TwoBlocks

#check TwoBlocks.two_blocks
#print axioms TwoBlocks.two_blocks
