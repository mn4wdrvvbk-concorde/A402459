import A402459Filter

/-! Separate the common powers of 2 and of 3 once, so that tests
of mixed orders apply to the same tuple of differences. -/
namespace Ternary.Orders
open Ternary.Four
set_option maxHeartbeats 300000
set_option maxRecDepth 8192

def scale (d : ℕ) (v : Row) : Row := ⟨d*v.e,d*v.a,d*v.b,d*v.c⟩
def divide (d : ℕ) (v : Row) : Row := ⟨v.e/d,v.a/d,v.b/d,v.c/d⟩

theorem scales (d k : ℕ) (v : Row) : scale d (scale k v) = scale (d*k) v := by
  simp [scale,mul_assoc]

inductive Common : ℕ → ℕ → Prop
  | start : Common 128 81
  | two {l m} : Common l m → Common (l*2) m
  | three {l m} : Common l m → Common l (m*3)

structure Factors where
  l : ℕ
  m : ℕ
  t : Row
  cm : Common l m
  nz2 : nz ((scale 67375 t).reduce 2)
  nz3 : nz ((scale 67375 t).reduce 3)

def Factors.g (a : Factors) := scale 67375 a.t
def Factors.r (a : Factors) := scale (a.l*a.m) a.g
def Factors.v2 (a : Factors) := a.g.reduce 2
def Factors.v3 (a : Factors) := (scale a.l a.g).reduce 3
def Factors.v4 (a : Factors) := (scale a.m a.g).reduce 4
def Factors.v6 (a : Factors) := a.g.reduce 6
def Factors.v12 (a : Factors) := a.g.reduce 12

theorem scale_mod (s n : ℕ) (v : Row) :
    (scale s v).reduce n = (scale (s%n) (v.reduce n)).reduce n := by
  simp only [scale,Row.reduce]
  rw [← Nat.mul_mod,← Nat.mul_mod,← Nat.mul_mod,← Nat.mul_mod]

theorem divided {n : ℕ} (hn : n=2 ∨ n=3) {v : Row}
    (h : ¬ nz ((scale 67375 v).reduce n)) :
    v = scale n (divide n v) := by
  have q : 67375%n=1 := by rcases hn with rfl|rfl <;> decide
  rw [scale_mod,q] at h
  rcases v with ⟨e,a,b,c⟩
  rcases hn with rfl|rfl <;>
    simp [nz,Row.reduce,scale,divide] at h ⊢ <;> omega

theorem decompose (v : Row) (e : 0 < v.e) : ∃ a : Factors, scale 698544000 v = a.r := by
  induction h : v.e using Nat.strong_induction_on generalizing v with
  | h d ih =>
    by_cases h2 : nz ((scale 67375 v).reduce 2)
    · by_cases h3 : nz ((scale 67375 v).reduce 3)
      · exact ⟨⟨128,81,v,Common.start,h2,h3⟩,by simp [Factors.r,Factors.g,scales]⟩
      · have u := divided (Or.inr rfl) h3
        have E : v.e=3*(divide 3 v).e := congrArg Row.e u
        obtain ⟨a,A⟩ := ih (divide 3 v).e (by omega) (divide 3 v) (by omega) rfl
        refine ⟨⟨a.l,a.m*3,a.t,a.cm.three,a.nz2,a.nz3⟩,?_⟩
        calc
          _ = scale 3 (scale 698544000 (divide 3 v)) := by
            conv_lhs => rhs;rw [u]
            rw [scales,scales]
          _ = _ := by
            rw [A]
            change scale 3 (scale (a.l*a.m) a.g) = scale (a.l*(a.m*3)) a.g
            rw [scales];congr 1;ring
    · have u := divided (Or.inl rfl) h2
      have E : v.e=2*(divide 2 v).e := congrArg Row.e u
      obtain ⟨a,A⟩ := ih (divide 2 v).e (by omega) (divide 2 v) (by omega) rfl
      refine ⟨⟨a.l*2,a.m,a.t,a.cm.two,a.nz2,a.nz3⟩,?_⟩
      calc
        _ = scale 2 (scale 698544000 (divide 2 v)) := by
          conv_lhs => rhs;rw [u]
          rw [scales,scales]
        _ = _ := by
          rw [A]
          change scale 2 (scale (a.l*a.m) a.g) = scale (a.l*2*a.m) a.g
          rw [scales];congr 1;ring

theorem Common.orders {l m : ℕ} (h : Common l m) :
    Admissible 2 l ∧ Admissible 3 m ∧ Admissible 4 l ∧ Admissible 6 (l*m) := by
  induction h with
  | start => exact ⟨.base,.base,.base,.base⟩
  | @two l m _ ih =>
    rw [show l*2*m=l*m*2 by ring]
    exact ⟨.two (by decide) ih.1,ih.2.1,.two (by decide) ih.2.2.1,.two (by decide) ih.2.2.2⟩
  | @three l m _ ih =>
    rw [← mul_assoc]
    exact ⟨ih.1,.three (by decide) ih.2.1,ih.2.2.1,.three (by decide) ih.2.2.2⟩

theorem Common.factors {l m : ℕ} (h : Common l m) :
    128 ∣ l ∧ 81 ∣ m ∧ l%3≠0 ∧ m%2=1 := by
  induction h with
  | start => decide
  | two _ ih => omega
  | three _ ih => omega

theorem fit_composite (n d s : ℕ) (t : Row) (h : cap n ∣ s) :
    Fits n d ((scale s t).reduce n) (scale d (scale s t)) := by
  exact ⟨⟨_,rfl,dvd_mul_of_dvd_left h t.e,rfl⟩,
         ⟨_,rfl,dvd_mul_of_dvd_left h t.a,rfl⟩,
         ⟨_,rfl,dvd_mul_of_dvd_left h t.b,rfl⟩,
         ⟨_,rfl,dvd_mul_of_dvd_left h t.c,rfl⟩⟩

theorem reduce_reduce (v : Row) (a b : ℕ) (d : a ∣ b) :
    (v.reduce b).reduce a = v.reduce a := by
  simp [Row.reduce,Nat.mod_mod_of_dvd _ d]

theorem Factors.fit2 (a : Factors) : Fits 2 a.l a.v2 a.r := by
  have P : cap 2 ∣ a.m*67375 := Nat.mul_dvd_mul a.cm.factors.2.1 (dvd_refl 67375)
  have F := fit_composite 2 a.l _ a.t P
  rw [← scales] at F
  change Fits 2 a.l ((scale a.m a.g).reduce 2) (scale a.l (scale a.m a.g)) at F
  rw [scale_mod,a.cm.factors.2.2.2,scales] at F
  simpa [Factors.v2,Factors.r,scale,Row.reduce,Nat.mod_mod] using F

theorem Factors.fit3 (a : Factors) : Fits 3 a.m a.v3 a.r := by
  have P : cap 3 ∣ a.l*67375 := Nat.mul_dvd_mul a.cm.factors.1 (dvd_refl 67375)
  have F := fit_composite 3 a.m _ a.t P
  rw [← scales,scales a.m,mul_comm a.m a.l] at F
  exact F

theorem Factors.fit4 (a : Factors) : Fits 4 a.l a.v4 a.r := by
  have P : cap 4 ∣ a.m*67375 := Nat.mul_dvd_mul a.cm.factors.2.1 (dvd_refl 67375)
  have F := fit_composite 4 a.l _ a.t P
  rw [← scales,scales a.l] at F
  exact F

theorem Factors.fit6 (a : Factors) : Fits 6 (a.l*a.m) a.v6 a.r :=
  fit_composite 6 (a.l*a.m) 67375 a.t (by decide)

theorem Factors.primitive3 (a : Factors) : nz a.v3 := by
  have H := a.nz3
  change nz (a.g.reduce 3) at H
  unfold v3
  rw [scale_mod]
  have C := a.cm.factors.2.2.1
  rcases (show a.l%3=1 ∨ a.l%3=2 by omega) with w|w <;> rw [w] <;>
    simp [nz,Row.reduce,scale] at H ⊢ <;> omega

#print axioms decompose
end Ternary.Orders
