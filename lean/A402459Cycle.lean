import A402459Orders

/-! A finite orbit certificate, valid for all common valuations. -/
namespace Ternary.Orders
open Ternary.Jacobi Ternary.Four
set_option maxHeartbeats 1500000

structure Poly where
  lead : ℤ
  bottom : ℤ
  middle : ℤ
  extra : ℤ

def Poly.value (p : Poly) (r : Row) : ℤ :=
  p.lead*3^r.e + p.bottom*3^r.a + p.middle*3^r.b + p.middle*3^r.c + p.extra

def Poly.good (p : Poly) (r : Row) := ∃ x : ℤ, x^2 = p.value r

def slope (n k t j : ℕ) := pair n ((k*j+2*t)%n)

def combine (p : Poly) (u v w y z : ℤ×ℤ) : ℤ×ℤ :=
  (p.lead*u.1+p.bottom*v.1+p.middle*w.1+p.middle*y.1+p.extra*z.1,
   p.lead*u.2+p.bottom*v.2+p.middle*w.2+p.middle*y.2+p.extra*z.2)

def project (p : Poly) (n k t : ℕ) (v : Row) : ℤ×ℤ :=
  combine p (slope n k t v.e) (slope n k t v.a)
    (slope n k t v.b) (slope n k t v.c) (slope n k t 0)

def matchLine (p : Poly) (n k : ℕ) (v : Row) (s : Choice) : Bool :=
  project p n k s.rotation v == (s.c*s.a,s.c*s.b)

def Fits (n d : ℕ) (v r : Row) : Prop :=
  (∃ i, r.e=d*i ∧ cap n ∣ i ∧ i%n=v.e) ∧
  (∃ i, r.a=d*i ∧ cap n ∣ i ∧ i%n=v.a) ∧
  (∃ i, r.b=d*i ∧ cap n ∣ i ∧ i%n=v.b) ∧
  (∃ i, r.c=d*i ∧ cap n ∣ i ∧ i%n=v.c)

theorem one_power {m n d k z : ℕ} (sup : Supported n)
    (K : k ∣ cap n) (I : k^2%n=1)
    (hm : ((conic n).D:ℤ)*m = (conic n).num z)
    (hz : z=3^(d*k)) (t : ℕ)
    {e j : ℕ} (he : ∃ i, e=d*i ∧ cap n ∣ i ∧ i%n=j) :
    (3:ℤ)^e*(z:ℤ)^(2*t) ≡ atZ (slope n k t j) z [ZMOD (m:ℤ)] := by
  obtain ⟨i,rfl,ci,rfl⟩ := he
  obtain ⟨u,rfl⟩ := dvd_trans K ci
  have hn : 1<n := by unfold Supported at sup;omega
  have E : k*(k*u%n) ≡ u [MOD n] := by
    calc
      _ ≡ k*(k*u) [MOD n] := (Nat.ModEq.refl k).mul (by simp [Nat.ModEq])
      _ = k^2*u := by ring
      _ ≡ 1*u [MOD n] := Nat.ModEq.mul (by rw [Nat.ModEq,I,Nat.mod_eq_of_lt hn]) (Nat.ModEq.refl u)
      _ = u := one_mul _
  have E' : (k*(k*u%n)+2*t)%n=(u+2*t)%n := E.add (Nat.ModEq.refl _)
  have Z : ((z:ℤ)) = (3:ℤ)^(d*k) := by rw [hz];push_cast;rfl
  unfold slope
  rw [E',← mul_assoc d k u,pow_mul (3:ℤ),← Z,← pow_add]
  exact power sup hm _

theorem poly_power {m n d k z : ℕ} (sup : Supported n) (K : k ∣ cap n) (I : k^2%n=1)
    (hm : ((conic n).D:ℤ)*m = (conic n).num z)
    (hz : z=3^(d*k)) {v r : Row} (fits : Fits n d v r)
    {p : Poly} {s : Choice} (matchP : matchLine p n k v s) (h : p.good r) :
    ∃ x : ℤ, x^2 ≡ s.c*s.f z [ZMOD (m:ℤ)] := by
  obtain ⟨he,ha,hb,hc⟩ := fits
  obtain ⟨x,hx⟩ := h
  have H := @one_power m n d k z sup K I hm hz s.rotation
  have E := (Int.ModEq.refl p.lead).mul (H he)
  have A := (Int.ModEq.refl p.bottom).mul (H ha)
  have B := (Int.ModEq.refl p.middle).mul (H hb)
  have C := (Int.ModEq.refl p.middle).mul (H hc)
  have U := (Int.ModEq.refl p.extra).mul (H (e:=0) (j:=0)
    ⟨0,by simp,dvd_zero _,by simp⟩)
  have G := (((E.add A).add B).add C).add U
  have L := beq_iff_eq.mp matchP
  refine ⟨x*(z:ℤ)^s.rotation,?_⟩
  apply Int.ModEq.trans _ (Int.ModEq.trans G _)
  · unfold Int.ModEq; apply congrArg (fun t : ℤ => t%(m:ℤ))
    rw [mul_pow,hx]
    unfold Poly.value
    rw [show 2*s.rotation=s.rotation*2 by omega,pow_mul]
    ring
  · unfold Int.ModEq; apply congrArg (fun t : ℤ => t%(m:ℤ))
    refine Eq.trans (b:=atZ (project p n k s.rotation v) z) ?_ ?_
    · simp only [project,combine,atZ]
      ring
    · rw [L]
      simp only [atZ, Choice.f]
      ring

structure Cert where
  W : ℕ
  plus : Choice
  minus : Choice
  states : List (ℕ × ℕ)

def Cert.contains (c : Cert) (x : ℕ) := c.states.any (fun e => e.1==x)
def Cert.select (c : Cert) (n k : ℕ) := if k%n=1 then c.plus else c.minus

def Cert.checkOne (c : Cert) (p : Poly) (n : ℕ) (v : Row) (u k : ℕ) : Bool :=
  let s := c.select n k
  decide (0<k) && (cap n % k == 0) && (k^2%n == 1) &&
  matchLine p n k v s && s.check (conic n) c.W (u^k%c.W)

def Cert.check (c : Cert) (p : Poly) (n : ℕ) (v : Row) : Bool :=
  c.contains (3^(seed n)%c.W) &&
  c.states.all fun e =>
    (n==3 || c.contains (e.1^2%c.W)) &&
    ((n != 3 && n != 6) || c.contains (e.1^3%c.W)) &&
    c.checkOne p n v e.1 e.2

theorem Cert.contains_ok {c : Cert} {x : ℕ} (h : c.contains x) :
    ∃ k, (x,k) ∈ c.states := by
  obtain ⟨⟨a,k⟩,m,s⟩ := List.any_eq_true.mp h
  have eq : a=x := beq_iff_eq.mp s
  exact ⟨k,eq ▸ m⟩

theorem Cert.covers {c : Cert} {n d : ℕ} {p : Poly} {v : Row}
    (h : c.check p n v) (a : Admissible n d) :
    ∃ k, c.checkOne p n v (3^d%c.W) k := by
  rw [check,Bool.and_eq_true,List.all_eq_true] at h
  have G : c.contains (3^d%c.W) := by
    induction a with
    | base => exact h.1
    | @two d ne a ih =>
      obtain ⟨k,m⟩ := contains_ok ih
      have g := h.2 _ m
      simp only [Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at g
      rw [pow_mul,Nat.pow_mod]
      exact g.1.1.resolve_left ne
    | @three d e a ih =>
      obtain ⟨k,m⟩ := contains_ok ih
      have g := h.2 _ m
      simp only [Bool.and_eq_true,Bool.or_eq_true,bne_iff_ne] at g
      rw [pow_mul,Nat.pow_mod]
      exact g.1.2.resolve_left (by omega)
  obtain ⟨k,m⟩ := contains_ok G
  exact ⟨k,((Bool.and_eq_true _ _).mp (h.2 _ m)).2⟩

theorem Cert.excludes {c : Cert} {n d : ℕ} {p : Poly} {v r : Row}
    (sup : Supported n) (h : c.check p n v) (a : Admissible n d)
    (fit : Fits n d v r) (g : p.good r) : False := by
  obtain ⟨k,w⟩ := covers h a
  simp only [checkOne,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at w
  obtain ⟨⟨⟨⟨kp,div⟩,I⟩,P⟩,ok⟩ := w
  let z : ℕ := 3^(d*k)
  have dz : 1000 ≤ z := by
    apply le_trans (show 1000≤(3:ℕ)^7 by decide)
    exact Nat.pow_le_pow_right (by decide) ((large sup a).trans (Nat.le_mul_of_pos_right _ kp))
  obtain ⟨dp,m,hm⟩ := modulus sup (show Odd z from (by decide : Odd (3:ℕ)).pow) (by omega)
  apply Choice.exclude ok dp hm dz
  · unfold Nat.ModEq z
    rw [pow_mul, Nat.mod_mod,Nat.pow_mod (3^d)]
  exact poly_power sup (Nat.dvd_of_mod_eq_zero div) I hm rfl fit P g

#print axioms Cert.excludes
end Ternary.Orders
