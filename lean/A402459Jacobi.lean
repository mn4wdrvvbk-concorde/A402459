import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A bounded, kernel-reducible evaluator for nonzero Jacobi symbols. -/
namespace Ternary.Jacobi
open scoped NumberTheorySymbols

def flip (m n : ℕ) : ℤ := if m%4=3 ∧ n%4=3 then -1 else 1

def two (n : ℕ) : ℤ := if n%8=3 ∨ n%8=5 then -1 else 1

theorem reciprocal {m n : ℕ} (hm : Odd m) (hn : Odd n) :
    J((m:ℤ) | n) = flip m n * J((n:ℤ) | m) := by
  have Hm := Nat.odd_iff.mp hm
  have Hn := Nat.odd_iff.mp hn
  unfold flip
  split
  · next e =>
    rw [jacobiSym.quadratic_reciprocity_three_mod_four e.1 e.2]
    ring
  · rcases (show m%4=1 ∨ n%4=1 by omega) with a|a
    · rw [jacobiSym.quadratic_reciprocity_one_mod_four a hn,one_mul]
    · rw [jacobiSym.quadratic_reciprocity_one_mod_four' hm a,one_mul]

theorem two_sym {n : ℕ} (hn : Odd n) : J(2 | n) = two n := by
  rw [jacobiSym.mod_right _ hn,show 4*(2:ℤ).natAbs = 8 by decide]
  have H := Nat.odd_iff.mp hn
  unfold two
  rcases (show n%8=1 ∨ n%8=3 ∨ n%8=5 ∨ n%8=7 by omega) with h|h|h|h <;>
    rw [h] <;> norm_num

def eval : ℕ → ℕ → ℕ → ℤ
  | 0, _, _ => 0
  | fuel+1, a, n =>
    if n = 1 then 1 else
    let r := a%n
    if r%2=0 then two n * eval fuel (r/2) n
    else flip r n * eval fuel n r

theorem eval_ok (fuel a n : ℕ) (hn : Odd n) (h : eval fuel a n ≠ 0) :
    J((a:ℤ) | n) = eval fuel a n := by
  induction fuel generalizing a n with
  | zero => exact (h rfl).elim
  | succ fuel ih =>
    rw [eval] at h ⊢
    by_cases one : n=1
    · subst n
      simp
    rw [if_neg one] at h ⊢
    dsimp at h ⊢
    rw [jacobiSym.mod_left,← Int.natCast_mod]
    by_cases e : a%n%2=0
    · rw [if_pos e] at h ⊢
      have A : ((a%n:ℕ):ℤ) = 2*↑(a%n/2:ℕ) := by omega
      rw [A,jacobiSym.mul_left,two_sym hn,ih _ _ hn (right_ne_zero_of_mul h)]
    · rw [if_neg e] at h ⊢
      have ho : Odd (a%n) := by rw [Nat.odd_iff];omega
      rw [reciprocal ho hn,ih _ _ ho (right_ne_zero_of_mul h)]

def value (a : ℤ) (n : ℕ) : ℤ := eval 64 (a%n).toNat n

theorem value_ok (a : ℤ) (n : ℕ) (hn : Odd n) (h : value a n ≠ 0) :
    J(a | n) = value a n := by
  have hp := Nat.odd_iff.mp hn
  have ha := Int.emod_nonneg a (show (n:ℤ)≠0 by omega)
  rw [jacobiSym.mod_left,← Int.toNat_of_nonneg ha]
  exact eval_ok _ _ _ hn h

/-- A pseudo-remainder step. A vanishing multiplier causes no problem
because only nonnegativity is carried forward. -/
theorem step {c f g r b : ℤ} {m q : ℕ} (hm : Odd m) (hq : Odd q)
    (H : 0 ≤ c * J(f | m))
    (hf : f ≡ g*q [ZMOD (m:ℤ)]) (hr : b^2 * m ≡ r [ZMOD (q:ℤ)]) :
    0 ≤ c * J(g | m) * flip q m * J(r | q) := by
  rw [jacobiSym.mod_left' (b:=m) hf,jacobiSym.mul_left,reciprocal hq hm] at H
  rw [← jacobiSym.mod_left' (b:=q) hr,jacobiSym.mul_left,jacobiSym.pow_left]
  have G := mul_nonneg H (sq_nonneg (jacobiSym b q))
  ring_nf at G ⊢
  exact G

theorem square {x f : ℤ} {m : ℕ} (h : x^2 ≡ f [ZMOD (m:ℤ)]) :
    0 ≤ 1 * J(f | m) := by
  rw [← jacobiSym.mod_left' (b:=m) h,jacobiSym.pow_left,one_mul]
  exact sq_nonneg _

#print axioms step
end Ternary.Jacobi

namespace Ternary.Jacobi
open scoped NumberTheorySymbols

def positiveMod (a : ℤ) := 4*a.natAbs

def test (g r : ℤ) (m q : ℕ) : Bool :=
  m%2 == 1 && q%2 == 1 && decide (value g m * flip q m * value r q < 0)

theorem reduce_denom {g : ℤ} {m : ℕ} (hm : Odd m) :
    J(g | m) = J(g | m % positiveMod g) := jacobiSym.mod_right g hm

theorem bad {g r : ℤ} {m q : ℕ}
    (h : test g r (m % positiveMod g) (q % positiveMod r)) :
    Odd m ∧ Odd q ∧ J(g | m) * flip q m * J(r | q) < 0 := by
  simp only [test,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  have Hm : 4 ∣ positiveMod g := dvd_mul_right _ _
  have Hq : 4 ∣ positiveMod r := dvd_mul_right _ _
  have mo : Odd m := by
    rw [Nat.odd_iff, ← Nat.mod_mod_of_dvd _ (dvd_trans (by decide : 2∣4) Hm)]
    exact h.1.1
  have qo : Odd q := by
    rw [Nat.odd_iff, ← Nat.mod_mod_of_dvd _ (dvd_trans (by decide : 2∣4) Hq)]
    exact h.1.2
  have mm : Odd (m%positiveMod g) := Nat.odd_iff.mpr h.1.1
  have qq : Odd (q%positiveMod r) := Nat.odd_iff.mpr h.1.2
  have y := ne_of_lt h.2
  have a := left_ne_zero_of_mul (left_ne_zero_of_mul y)
  have b := right_ne_zero_of_mul y
  have c : flip (q%positiveMod r) (m%positiveMod g) = flip q m := by
    unfold flip
    rw [Nat.mod_mod_of_dvd _ Hm,Nat.mod_mod_of_dvd _ Hq]
  refine ⟨mo,qo,?_⟩
  rw [reduce_denom mo,reduce_denom (g:=r) qo,value_ok _ _ mm a,value_ok _ _ qq b,← c]
  exact h.2

theorem residue {m d n : ℕ} {a b : ℤ} (dpos : 0<d)
    (e : (d:ℤ)*m = a)
    (h : a ≡ b [ZMOD (↑(d*n:ℕ):ℤ)]) :
    m%n = ((b%(↑(d*n:ℕ):ℤ)).toNat/d) := by
  rw [← h, ← e, ← Int.natCast_mul, ← Int.natCast_mod,Int.toNat_natCast,
      Nat.mul_mod_mul_left, Nat.mul_div_cancel_left _ dpos]

end Ternary.Jacobi
