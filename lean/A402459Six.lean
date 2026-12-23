import A402459Last
import A402459Extra
import A402459Shape

/-!
For odd lengths, exclusion of exactly four digits equal to one, starting
from the actual ternary digits and the digitwise increment.
-/
namespace Ternary.Orders
open Ternary.Four Ternary.OddSix
open Ternary.Quartic (allDiv)
set_option maxHeartbeats 600000
set_option maxRecDepth 8192

theorem offsets (r : Row) (p : 0<r.e) (d : allDiv r D) :
    ∃ a : Factors, r=a.r := by
  let v := divide D r
  have E : r=scale D v := by
    rcases r with ⟨e,a,b,c⟩
    simp only [scale,v,divide,Nat.mul_div_cancel' d.1,Nat.mul_div_cancel' d.2.1,
      Nat.mul_div_cancel' d.2.2.1,Nat.mul_div_cancel' d.2.2.2]
  have vp : 0<v.e := by
    have H : r.e = D*v.e := congrArg Row.e E
    by_contra! h
    rw [show v.e=0 by omega,mul_zero] at H
    omega
  obtain ⟨a,F⟩ := decompose v vp
  exact ⟨a,E.trans F⟩

theorem plusDiv {d x n : ℕ} (h : x%d=d-n) (hn : n≤d) : d ∣ x+n := by
  refine ⟨x/d+1,?_⟩
  have := Nat.mod_add_div x d
  rw [mul_add,mul_one];omega

theorem minusDiv {d x n : ℕ} (h : x%d=n) : d ∣ x-n := by
  refine ⟨x/d,?_⟩
  have := Nat.mod_add_div x d
  omega

theorem eqs {e a b c x y : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y) :
    (x:ℤ)^2 = 3^e + 3^a + 3^b + 3^c ∧ 2*(y:ℤ)^2+1=2*(x:ℤ)^2+3^(e+1) := by
  have X := h.X
  simp only [Row.total] at X
  constructor
  · exact_mod_cast X
  · exact_mod_cast h.Y

theorem shadowA {e a b c x y : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y) :
    familyA.good ⟨e,a+2,b+1,c+1⟩ := by
  obtain ⟨X,Y⟩ := eqs h
  refine ⟨⟨6*x,?_⟩,⟨6*y,?_⟩⟩ <;>
    simp only [familyA,Poly.value,pow_add] at * <;> linarith

theorem shadowB {e a b c x y : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y)
    (E : 2≤e) (A : 2≤a) (B : 2≤b) (C : 2≤c) :
    familyB.good ⟨e-2,a-2,b-2,c-2⟩ := by
  obtain ⟨X,Y⟩ := eqs h
  have P (u : ℕ) (g : 2≤u) : (3:ℤ)^u=3^(u-2)*9 := by
    conv_lhs => rhs;rw [← Nat.sub_add_cancel g]
    rw [pow_add];rfl
  rw [P e E,P a A,P b B,P c C] at X
  rw [pow_succ (3:ℤ) e,P e E] at Y
  refine ⟨⟨2*x,?_⟩,⟨2*y,?_⟩⟩ <;>
    simp only [familyB,Poly.value] <;> linarith

theorem shadowC {e a b c x y : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y) :
    familyC.good ⟨e+4,a+2,b+1,c+1⟩ := by
  obtain ⟨X,Y⟩ := eqs h
  refine ⟨⟨18*x,?_⟩,⟨18*y,?_⟩⟩ <;>
    simp only [familyC,Poly.value,pow_add] at * <;> linarith

theorem shadowD {e a b c x y : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y) :
    familyD.good ⟨e+2,a+2,b+2,c+2⟩ := by
  obtain ⟨X,Y⟩ := eqs h
  refine ⟨⟨6*x,?_⟩,⟨6*y,?_⟩⟩ <;>
    simp only [familyD,Poly.value,pow_add] at * <;> linarith

theorem eliminate {e a b c x y : ℕ} (h : Candidate ⟨e,a,b,c⟩ x y)
    (p : 2<e) : False := by
  rcases pattern h with A|B|C|D'
  · let r : Row := ⟨e,a+2,b+1,c+1⟩
    have extra := extended h (by
      simp only [extraIn,List.mem_singleton,Row.reduce,Row.mk.injEq]
      exact A)
    simp only [extraOut,List.mem_singleton,Row.reduce,Row.mk.injEq] at extra
    have d : allDiv r D :=
      ⟨Nat.dvd_of_mod_eq_zero A.1,plusDiv A.2.1 (by decide),plusDiv A.2.2.1 (by decide),
       plusDiv A.2.2.2 (by decide)⟩
    have f : allDiv r 9081072000 :=
      ⟨Nat.dvd_of_mod_eq_zero extra.1,plusDiv (n:=2) extra.2.1 (by decide),
       plusDiv (n:=1) extra.2.2.1 (by decide),plusDiv (n:=1) extra.2.2.2 (by decide)⟩
    have d13 : allDiv r 13 :=
      ⟨dvd_trans (by decide) f.1,dvd_trans (by decide) f.2.1,
       dvd_trans (by decide) f.2.2.1,dvd_trans (by decide) f.2.2.2⟩
    obtain ⟨t,E⟩ := offsets r (show 0<e by omega) d
    apply excludeA t
    · rw [← E];exact shadowA h
    · rw [← E];exact d13
  · have d : allDiv ⟨e-2,a-2,b-2,c-2⟩ D :=
      ⟨minusDiv B.1,minusDiv B.2.1,minusDiv B.2.2.1,minusDiv B.2.2.2⟩
    obtain ⟨t,E⟩ := offsets _ (show 0<e-2 by omega) d
    apply excludeB t
    rw [← E]
    have low {x : ℕ} (H : x%D=2) : 2≤x := H ▸ Nat.mod_le x D
    exact shadowB h (low B.1) (low B.2.1) (low B.2.2.1) (low B.2.2.2)
  · have d : allDiv ⟨e+4,a+2,b+1,c+1⟩ D :=
      ⟨plusDiv C.1 (by decide),plusDiv C.2.1 (by decide),plusDiv C.2.2.1 (by decide),
       plusDiv C.2.2.2 (by decide)⟩
    obtain ⟨t,E⟩ := offsets _ (show 0<e+4 by omega) d
    apply excludeC t
    rw [← E];exact shadowC h
  · have d : allDiv ⟨e+2,a+2,b+2,c+2⟩ D :=
      ⟨plusDiv D'.1 (by decide),plusDiv D'.2.1 (by decide),plusDiv D'.2.2.1 (by decide),
       plusDiv D'.2.2.2 (by decide)⟩
    obtain ⟨t,E⟩ := offsets _ (show 0<e+2 by omega) d
    apply excludeD' t
    rw [← E];exact shadowD h

theorem at_least_six (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    6 ≤ (Nat.digits 3 m).count 1 := by
  obtain ⟨_,_,p,r⟩ := restrictions m positive firstSq digits secondSq oddLength
  rw [Nat.even_iff] at p
  by_contra! h
  have count : (Nat.digits 3 m).count 1=4 := by omega
  obtain ⟨e,a,b,c,top,len,_,_,_,_,bound⟩ :=
    shape m positive firstSq digits secondSq oddLength count
  obtain ⟨x,first⟩ := firstSq
  obtain ⟨y,second⟩ := secondSq
  have E : Even e := by
    rw [Nat.odd_iff, len] at oddLength
    rw [Nat.even_iff];omega
  have V := places_val _ (clean_digits m digits)
  have B := places_bottom x (by
    by_contra! h
    rw [show x = 0 by omega] at first
    omega)
  have S := shift_twice (Nat.digits 3 m)
  rw [pow_two, ← first, top] at B
  rw [top,Nat.ofDigits_digits,first,← pow_two] at V
  rw [second,Nat.ofDigits_digits,len,first,← pow_two,← pow_two] at S
  obtain ⟨w,W,R⟩ := B
  simp at R
  subst w
  apply eliminate (e:=e) (a:=a) (b:=b) (c:=c) (x:=x) (y:=y) _ (by omega)
  refine ⟨E,W,?_,S⟩
  simp only [Row.total,← V,Ternary.OddSix.val]
  omega

#print axioms eliminate
#print axioms at_least_six
end Ternary.Orders
