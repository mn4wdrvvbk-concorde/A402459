import Mathlib

/-!
# OEIS A402459 — the no-carry case at the low end

Companion lemma for hypothesis H2 of the proposed reduction
https://github.com/lefttosolve2/open-math-agents/pull/344065 .
The hypotheses of `ZeroCarry.suffix` are those of H2 together with the equality
one wants to refute. This file proves a necessary condition at arbitrary length.
The finite tests run entirely in the Lean kernel.
-/

namespace ZeroCarry

private def smallDigits (r : ℕ) : Prop :=
  r % 3 ≤ 1 ∧ r / 3 % 3 ≤ 1 ∧ r / 9 % 3 ≤ 1 ∧
  r / 27 % 3 ≤ 1 ∧ r / 81 % 3 ≤ 1 ∧ r / 243 % 3 ≤ 1

private instance decSmall (r : ℕ) : Decidable (smallDigits r) := by
  unfold smallDigits
  infer_instance

private theorem readSix (z : ℕ) (d : ∀ i : ℕ, z / 3^i % 3 ≤ 1) :
    smallDigits (z % 729) := by
  have a := d 0
  have b := d 1
  have c := d 2
  have e := d 3
  have f := d 4
  have g := d 5
  norm_num at a b c e f g
  unfold smallDigits
  omega

-- For x divisible by 3, the value of 2x² modulo 81 has four possibilities.
-- The two digit filters and this last test leave exactly three suffixes.
set_option maxRecDepth 4096 in
set_option maxHeartbeats 1200000 in
private theorem six :
    ∀ v : Fin 729,
      smallDigits ((2*v.val+728)%729) →
      smallDigits (728 - v.val^2%729) →
      (2*v.val^2+1)%81 = 0 ∨ (2*v.val^2+1)%81 = 18 ∨
      (2*v.val^2+1)%81 = 72 ∨ (2*v.val^2+1)%81 = 45 →
      (v.val = 20 ∨ v.val = 142 ∨ v.val = 412) ∧ (2*v.val^2+1)%81 ≠ 0 := by
  decide +kernel

private theorem squares :
    ∀ v : Fin 81, v.val % 3 = 0 →
      (2*v.val^2)%81 = 0 ∨ (2*v.val^2)%81 = 18 ∨
      (2*v.val^2)%81 = 72 ∨ (2*v.val^2)%81 = 45 := by
  decide +kernel


private theorem short :
    ∀ n : Fin 6, ∀ u : Fin 16, 2 ≤ n.val → 0 < u.val →
      10*u.val < 3^n.val → u.val^2 < 3^n.val → 3^n.val ≤ 2*u.val^2+1 →
      smallDigits ((2*u.val-1)%729) →
      smallDigits ((3^n.val-1-u.val^2)%729) →
      n.val = 4 ∧ u.val = 7 := by
  decide +kernel

/-- Under the hypotheses of H2, a hypothetical equality forces at least six
    digits in the lower block. -/
theorem six_le {n u x : ℕ} (hn : 2 ≤ n) (hu : 0 < u)
    (ht : 10*u < 3^n) (hs : u^2 < 3^n) (hl : 3^n ≤ 2*u^2+1)
    (ha : ∀ i : ℕ, (2*u-1) / 3^i % 3 ≤ 1)
    (hb : ∀ i : ℕ, (3^n-1-u^2) / 3^i % 3 ≤ 1)
    (eq : 2*x^2 + 4*u*3^n = (3^n)^2 + 2*u^2 + 1) : 6 ≤ n := by
  by_contra! h
  have ht' : 3^n ≤ 3^5 := Nat.pow_le_pow_right (by decide) (by omega)
  have ul : u < 16 := by
    by_contra! bad
    have := Nat.pow_le_pow_left bad 2
    norm_num at this ht'
    omega
  obtain ⟨hn4,hu7⟩ := short ⟨n,h⟩ ⟨u,ul⟩ hn hu ht hs hl (readSix _ ha) (readSix _ hb)
  change n = 4 at hn4
  change u = 7 at hu7
  rw [hn4,hu7] at eq
  norm_num at eq
  rcases le_or_gt x 46 with lo|hi
  · have := Nat.pow_le_pow_left lo 2
    norm_num at this
    omega
  · have := Nat.pow_le_pow_left (show 47 ≤ x by omega) 2
    norm_num at this
    omega

/-- Six low digits of the two test words leave only three possible suffixes
    of the root displacement. This form needs no upper bound on the length. -/
theorem suffix_of_six_le {n u x : ℕ} (hn : 6 ≤ n) (hu : 0 < u)
    (hx : 3 ∣ x) (hs : u^2 < 3^n)
    (ha : ∀ i : ℕ, (2*u-1) / 3^i % 3 ≤ 1)
    (hb : ∀ i : ℕ, (3^n-1-u^2) / 3^i % 3 ≤ 1)
    (eq : 2*x^2 + 4*u*3^n = (3^n)^2 + 2*u^2 + 1) :
    (u%729 = 20 ∨ u%729 = 142 ∨ u%729 = 412) ∧ ¬ 9 ∣ x := by
  have dt : 729 ∣ 3^n := pow_dvd_pow 3 hn
  have dt' : 81 ∣ 3^n := dvd_trans (by decide : 81 ∣ 729) dt
  have dm := Nat.dvd_iff_mod_eq_zero.mp dt
  have f := readSix _ ha
  have g := readSix _ hb
  have fa : (2*u-1)%729 = (2*(u%729)+728)%729 := by omega
  have gb : (3^n-1-u^2)%729 = 728 - (u%729)^2%729 := by
    rw [← Nat.pow_mod u 2 729]
    omega
  rw [fa] at f
  rw [gb] at g
  have lm := Nat.dvd_iff_mod_eq_zero.mp (dvd_mul_of_dvd_right dt' (4*u))
  have rm := Nat.dvd_iff_mod_eq_zero.mp (dvd_trans dt' (dvd_pow_self _ (by decide : 2 ≠ 0)))
  have mo : (2*(u%729)^2+1)%81 = (2*x^2)%81 := by
    have mv := ((((Nat.mod_modEq u 729).pow 2).mul_left 2).add_right 1).of_dvd
      (by decide : 81 ∣ 729)
    change (2*(u%729)^2+1)%81 = (2*u^2+1)%81 at mv
    rw [mv]
    omega
  have hx3 : x%81%3 = 0 := by
    rw [Nat.mod_mod_of_dvd _ (by decide : 3 ∣ 81)]
    exact Nat.dvd_iff_mod_eq_zero.mp hx
  have xm : (2*(x%81)^2)%81 = (2*x^2)%81 := ((Nat.mod_modEq x 81).pow 2).mul_left 2
  have sq := squares ⟨x%81,Nat.mod_lt _ (by decide)⟩ hx3
  dsimp only at sq
  rw [xm, ← mo] at sq
  obtain ⟨res,nonzero⟩ := six ⟨u%729,Nat.mod_lt _ (by decide)⟩ f g sq
  refine ⟨res, fun h9 => nonzero ?_⟩
  change (2*(u%729)^2+1)%81 = 0
  rw [mo]
  exact Nat.dvd_iff_mod_eq_zero.mp (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd h9 2) 2)

/-- The H2 exclusion in A402459 would follow from the three displacement
    suffixes at lengths n ≥ 6, with the original root divisible by 3 exactly once. -/
theorem suffix {n u x : ℕ} (hn : 2 ≤ n) (hu : 0 < u)
    (ht : 10*u < 3^n) (hx : 3 ∣ x) (hs : u^2 < 3^n) (hl : 3^n ≤ 2*u^2+1)
    (ha : ∀ i : ℕ, (2*u-1) / 3^i % 3 ≤ 1)
    (hb : ∀ i : ℕ, (3^n-1-u^2) / 3^i % 3 ≤ 1)
    (eq : 2*x^2 + 4*u*3^n = (3^n)^2 + 2*u^2 + 1) :
    6 ≤ n ∧ (u%729 = 20 ∨ u%729 = 142 ∨ u%729 = 412) ∧ 3 ∣ x ∧ ¬ 9 ∣ x ∧
      padicValNat 3 x = 1 := by
  have hn6 := six_le hn hu ht hs hl ha hb eq
  obtain ⟨r,h9⟩ := suffix_of_six_le hn6 hu hx hs ha hb eq
  refine ⟨hn6,r,hx,h9,?_⟩
  have xn : x ≠ 0 := by
    intro hz
    subst x
    exact h9 (dvd_zero _)
  have he (k : ℕ) := padicValNat_dvd_iff_le_of_ne_one
    (n := k) (by decide : (3 : ℕ) ≠ 1) xn
  have low : 1 ≤ padicValNat 3 x := (he 1).mp hx
  have high : ¬ 2 ≤ padicValNat 3 x := fun h => h9 ((he 2).mpr h)
  omega

end ZeroCarry
#check ZeroCarry.suffix
#print axioms ZeroCarry.suffix
