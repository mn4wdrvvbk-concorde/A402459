import A402459OddSix

/-!
A kernel-checked reduction for odd-length ternary squares with four 1's.
The supplied residue bitsets need only include all values that can occur.
Each of these inclusions is checked in Lean, and so is every residue lift.
-/
namespace Ternary.Four

open Ternary.OddSix
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

structure Row where
  e : ℕ
  a : ℕ
  b : ℕ
  c : ℕ
  deriving BEq, ReflBEq, LawfulBEq

def Row.reduce (r : Row) (d : ℕ) : Row := ⟨r.e%d,r.a%d,r.b%d,r.c%d⟩
def Row.total (r : Row) := 3^r.e + 3^r.a + 3^r.b + 3^r.c
structure Candidate (r : Row) (x y : ℕ) : Prop where
  E : Even r.e
  A : Even r.a
  X : x^2 = r.total
  Y : 2*y^2+1 = 2*x^2 + 3^(r.e+1)

structure Mask where
  t : ℕ
  q : ℕ
  left : ℕ
  right : ℕ

def allN (p : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => p n && allN p n

theorem allN_ok {p : ℕ → Bool} {n : ℕ} (h : allN p n) (i : ℕ) (hi : i<n) : p i := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [allN,Bool.and_eq_true] at h
    by_cases g : i=n
    · exact g.symm ▸ h.1
    exact ih h.2 (by omega)

def bit (a i : ℕ) := ((a >>> i) % 2 == 1)

def Mask.valid (d : ℕ) (m : Mask) : Bool :=
  (0 < m.q) && (3^d%m.q == 1) &&
   allN (fun i => bit m.left (i^2%m.q) && bit m.right ((2*i^2+1)%m.q)) m.q

def Mask.accept (r : Row) (m : Mask) : Bool :=
  bit m.left (r.total%m.q) && bit m.right ((2*r.total + 3^(r.e+1))%m.q)

theorem power {d q : ℕ} (h : 3^d%q=1) (a : ℕ) : 3^a%q = 3^(a%d)%q := by
  calc
    _ = 3^(a%d + d*(a/d))%q := by rw [Nat.mod_add_div]
    _ = _ := by
      rw [pow_add,pow_mul,Nat.mul_mod,Nat.pow_mod (3^d),h,one_pow,
        ← Nat.mul_mod,Nat.mul_one]

theorem accept_actual {r : Row} {x y d : ℕ} (h : Candidate r x y)
    (m : Mask) (ok : m.valid d) : m.accept (r.reduce d) := by
  simp only [Mask.valid,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  have pos := ok.1.1
  have cert (i : ℕ) := (Bool.and_eq_true _ _).mp (allN_ok ok.2 (i%m.q) (Nat.mod_lt _ pos))
  have X := (cert x).1
  have Y := (cert y).2
  rw [← Nat.pow_mod,h.X] at X
  have S : (2*(y%m.q)^2+1)%m.q = (2*r.total+3^(r.e+1))%m.q := by
    conv => rhs; rw [← h.X,← h.Y]
    rw [Nat.add_mod,Nat.mul_mod,← Nat.pow_mod,← Nat.mul_mod,← Nat.add_mod]
  rw [S] at Y
  have T : r.total%m.q = (r.reduce d).total%m.q := by
    simp only [Row.total,Row.reduce]
    rw [Nat.add_mod,Nat.add_mod (3^r.e+_),Nat.add_mod (3^r.e),power ok.1.2 r.e,
      power ok.1.2 r.a,power ok.1.2 r.b,power ok.1.2 r.c,
      ← Nat.add_mod (3^(r.e%d)),← Nat.add_mod (3^(r.e%d)+_),← Nat.add_mod]
  rw [T] at X
  rw [Nat.add_mod,Nat.mul_mod,T,pow_succ (3:ℕ),Nat.mul_mod (3^r.e),power ok.1.2,
    ← Nat.mul_mod,← Nat.mul_mod,← Nat.add_mod,← pow_succ] at Y
  exact (Bool.and_eq_true _ _).mpr ⟨X,Y⟩

def Row.parity (r : Row) : Bool :=
  r.e%2 == 0 && r.a%2 == 0 && r.total%8 == 2*r.e%8

theorem parity_actual {r : Row} {x y : ℕ} (h : Candidate r x y)
    {d : ℕ} (hd : 4 ∣ d) : (r.reduce d).parity := by
  have two : 2 ∣ d := dvd_trans (by decide : 2∣4) hd
  have eight : 3^d%8=1 := by
    obtain ⟨i,rfl⟩ := two
    rw [pow_mul,Nat.pow_mod,show 3^2%8=1 by decide,one_pow]; rfl
  have X := (square_residues x y r.e h.E h.Y).2.2
  rw [h.X,Row.total,Nat.add_mod,Nat.add_mod (3^r.e+_),Nat.add_mod (3^r.e),
      power eight r.e,power eight r.a,power eight r.b,power eight r.c,
      ← Nat.add_mod (3^(r.e%d)),← Nat.add_mod (3^(r.e%d)+_),← Nat.add_mod] at X
  have H := Nat.mod_mod_of_dvd r.e hd
  simp only [Row.parity, Row.reduce,Row.total,Bool.and_eq_true,beq_iff_eq,
    Nat.mod_mod_of_dvd _ two,Nat.even_iff.mp h.E,Nat.even_iff.mp h.A]
  have E : 2*r.e%8=2*(r.e%d)%8 := by
    change 2*r.e%(2*4)=2*(r.e%d)%(2*4)
    rw [Nat.mul_mod_mul_left,Nat.mul_mod_mul_left,H]
  rw [E] at X
  exact ⟨⟨trivial,trivial⟩,X⟩

theorem reduce_reduce (r : Row) {t d : ℕ} (ht : t ∣ d) :
    (r.reduce d).reduce t = r.reduce t := by
  simp only [Row.reduce,Nat.mod_mod_of_dvd _ ht]

def Mask.cert (d : ℕ) (m : Mask) := decide (m.t ∣ d) && m.valid m.t
def Mask.run (r : Row) (m : Mask) := m.accept (r.reduce m.t)

def pass (ms : List Mask) (r : Row) : Bool := (r.reduce 4).parity && ms.all (Mask.run r)

theorem pass_actual {r : Row} {x y : ℕ} (h : Candidate r x y)
    {d : ℕ} (hd : 4 ∣ d) (ms : List Mask) (ok : ms.all (Mask.cert d)) :
    pass ms (r.reduce d) := by
  rw [pass,Bool.and_eq_true]
  rw [reduce_reduce r hd]
  refine ⟨parity_actual h (dvd_refl _),List.all_eq_true.mpr ?_⟩
  intro m hm
  have H := List.all_eq_true.mp ok m hm
  rw [Mask.cert,Bool.and_eq_true,decide_eq_true_eq] at H
  rw [Mask.run,reduce_reduce r H.1]
  exact accept_actual h m H.2

def check (d f : ℕ) (ms : List Mask) (target : List Row) (r : Row) : Bool :=
  allN (fun i => allN (fun j => allN (fun k => allN (fun l =>
    let u : Row := ⟨r.e+d*i,r.a+d*j,r.b+d*k,r.c+d*l⟩
    !(pass ms u) || target.contains u) f) f) f) f

theorem liftMod {d f : ℕ} (D : 0<d) (F : 0<f) (e : ℕ) :
    ∃ i, i<f ∧ e%d+d*i=e%(d*f) := by
  have p := Nat.mod_lt e (Nat.mul_pos D F)
  refine ⟨(e%(d*f))/d, (Nat.div_lt_iff_lt_mul D).mpr (by rwa [Nat.mul_comm f d]), ?_⟩
  have eq := Nat.mod_add_div (e%(d*f)) d
  rwa [Nat.mod_mod_of_dvd _ (dvd_mul_right d f)] at eq

theorem step {r : Row} {x y : ℕ} (h : Candidate r x y)
    {d f : ℕ} {prev target : List Row} (ms : List Mask)
    (D : 0<d) (F : 0<f) (hd : 4 ∣ d*f)
    (ok : ms.all (Mask.cert (d*f)))
    (checked : prev.all (check d f ms target))
    (p : r.reduce d ∈ prev) : r.reduce (d*f) ∈ target := by
  have test := List.all_eq_true.mp checked (r.reduce d) p
  unfold check at test
  obtain ⟨i,hi,ei⟩ := liftMod D F r.e
  obtain ⟨j,hj,aj⟩ := liftMod D F r.a
  obtain ⟨k,hk,bk⟩ := liftMod D F r.b
  obtain ⟨l,hl,cl⟩ := liftMod D F r.c
  have H := allN_ok (allN_ok (allN_ok (allN_ok test i hi) j hj) k hk) l hl
  simp only [Row.reduce,ei,aj,bk,cl] at H
  change (!pass ms (r.reduce (d*f)) || target.contains (r.reduce (d*f))) = true at H
  simpa only [pass_actual h hd ms ok, Bool.not_true, Bool.false_or,List.contains_iff_mem] using H

def table1 : List Row := [⟨0,0,0,0⟩]
theorem start (r : Row) : r.reduce 1 ∈ table1 := by simp [Row.reduce,table1]; omega
end Ternary.Four
