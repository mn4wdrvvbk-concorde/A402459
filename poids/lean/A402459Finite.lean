import A402459Mixed

/-!
# Finite residue sieve, independent of the order selected in the cyclic tests

This file separates the computational **finite** input from the actual
unbounded statements about x, y and the exponents. A statement about
residues modulo M suffices. The small prime and Jacobi tests in the external
code are ways to prune those finite sets, not axioms added to this file.
-/
namespace Ternary.Finite

open Ternary.Directions Ternary.OddSix

/-- The residue permutation can be pulled back to a permutation of the exponents,
    even in the presence of collisions modulo M. -/
theorem lift_perm (f : ℕ → ℕ) {l r : List ℕ} (p : l.Perm r) :
    ∀ x : List ℕ, x.map f = l → ∃ y : List ℕ, x.Perm y ∧ y.map f = r := by
  induction p with
  | nil =>
    intro x h
    exact ⟨x,.refl _,h⟩
  | cons u p ih =>
    intro x h
    cases x with
    | nil => contradiction
    | cons a t =>
      simp only [List.map_cons,List.cons.injEq] at h
      obtain ⟨r,k,g⟩ := ih t h.2
      exact ⟨a::r,k.cons a,by rw [List.map_cons,h.1,g]⟩
  | swap a b l =>
    intro x h
    cases x with
    | nil => contradiction
    | cons u t =>
      cases t with
      | nil => simp at h
      | cons v t =>
        simp only [List.map_cons,List.cons.injEq] at h
        exact ⟨v::u::t,.swap _ _ _,by simp only [List.map_cons,h.1,h.2.1,h.2.2]⟩
  | trans p q hp hq =>
    intro x h
    obtain ⟨v,X,g⟩ := hp x h
    obtain ⟨w,V,k⟩ := hq v g
    exact ⟨w,X.trans V,k⟩

theorem pow_res (M q : ℕ) (g : 3^M%q = 1%q) (e : ℕ) :
    3^e%q = 3^(e%M)%q := by
  have E : (3:ℤ)^M%(q:ℤ)=1%(q:ℤ) := by exact_mod_cast g
  exact_mod_cast cyclic_exp E e

theorem val_res (M q : ℕ) (g : 3^M%q=1%q) (l : List ℕ) :
    val l%q = val (l.map (·%M))%q := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.map_cons,val]
    rw [Nat.add_mod,pow_res M q g i,ih,← Nat.add_mod]

/-- At each modulus two square residues must survive. No primality needed. -/
def Survives (q e : ℕ) (l : List ℕ) : Prop :=
  ∃ x y : ℕ, x < q ∧ y < q ∧
    x^2%q = val (e::l)%q ∧
    (2*y^2+1)%q = (2*val (e::l)+3^(e+1))%q

theorem survive (M q e x y : ℕ) (l : List ℕ)
    (F : x^2 = val (e::l)) (S : 2*y^2+1 = 2*x^2+3^(e+1))
    (p : 0 < q) (H : 3^M%q = 1%q) :
    Survives q (e%M) (l.map (·%M)) := by
  have V := val_res M q H (e::l)
  rw [List.map_cons,← F] at V
  refine ⟨x%q,y%q,Nat.mod_lt _ p,Nat.mod_lt _ p,?_,?_⟩
  · rw [← Nat.pow_mod]; exact V
  · have R := congrArg (·%q) S
    rw [Nat.add_mod, Nat.mul_mod, Nat.pow_mod y,
      Nat.add_mod (2*x^2), Nat.mul_mod 2 (x^2), V,
      pow_succ (3:ℕ) e, Nat.mul_mod (3^e), pow_res M q H e] at R
    rw [Nat.add_mod,Nat.mul_mod,Nat.add_mod (2*val _),Nat.mul_mod 2 (val _),
      pow_succ (3:ℕ) (e%M), Nat.mul_mod (3^(e%M))]
    exact R

/-- Bounded statement only. Every surviving ordered tuple of residues belongs,
    up to permutation of the tail, to the table of projected residues. -/
def Pass (n M d offset : ℕ) (rows : List (List ℕ)) : Prop :=
  ∀ (e : ℕ) (l : List ℕ), l.length+1 = n →
    e < M → (∀ i ∈ l, i < M) → Even e → (∃ i ∈ l, Even i) →
    val (e::l)%8 = 2*e%8 →
    (∀ q : ℕ, 0 < q → q ≤ 100000000 → 3^M%q = 1%q → Survives q e l) →
    ∃ l', l.Perm l' ∧ (e::l').map (fun i => (i+offset)%d) ∈ rows

theorem project {n M d offset : ℕ} {rows : List (List ℕ)}
    (p : 0 < M) (dM : d ∣ M) (eight : 8 ∣ M)
    (cert : Pass n M d offset rows)
    (x y e : ℕ) (l : List ℕ) (len : l.length+1=n)
    (Ev : Even e) (another : ∃ i ∈ l, Even i)
    (F : x^2 = val (e::l)) (S : 2*y^2+1 = 2*x^2+3^(e+1)) :
    ∃ l', l.Perm l' ∧ (e::l').map (fun i => (i+offset)%d) ∈ rows := by
  have two : 2 ∣ M := dvd_trans (by decide : 2 ∣ 8) eight
  have evenMod : ∀ i : ℕ, Even i → Even (i%M) := by
    intro i hi
    rwa [Nat.even_iff, Nat.mod_mod_of_dvd _ two, ← Nat.even_iff]
  have p8 : 3^M%8 = 1%8 := by
    obtain ⟨t,ht⟩ := two
    rw [ht,pow_mul,Nat.pow_mod,show 3^2%8=1 by decide,one_pow]
  have C : val (e%M :: l.map (·%M))%8 = 2*(e%M)%8 := by
    have H := val_res M 8 p8 (e::l)
    rw [List.map_cons,← F] at H
    rw [← H,(square_residues x y e Ev S).2.2,Nat.mul_mod 2 (e%M),
        Nat.mod_mod_of_dvd _ eight, ← Nat.mul_mod]
  obtain ⟨a,ha,ae⟩ := another
  obtain ⟨r,perm,h⟩ := cert (e%M) (l.map (·%M))
    (by rwa [List.length_map]) (Nat.mod_lt _ p)
    (by
      intro i hi
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hi
      exact Nat.mod_lt _ p)
    (evenMod e Ev) ⟨a%M,List.mem_map.mpr ⟨a,ha,rfl⟩,evenMod a ae⟩ C
    (fun q pos _ g => survive M q e x y l F S pos g)
  obtain ⟨l',lp,eq⟩ := lift_perm (·%M) perm l rfl
  refine ⟨l',lp,?_⟩
  have hfun : (fun i : ℕ => (i+offset)%d) ∘ (·%M) = (fun i => (i+offset)%d) := by
    funext i
    simp only [Function.comp_apply]
    rw [Nat.add_mod, Nat.mod_mod_of_dvd _ dM, ← Nat.add_mod]
  rw [← eq] at h
  change ((e::l').map (·%M)).map (fun i => (i+offset)%d) ∈ rows at h
  rw [List.map_map,hfun] at h
  exact h

open Ternary.Bridge Ternary.Mixed

theorem sieve {s n t : ℕ} {rows : List (List ℕ)}
    (cert : Pass n (24*D) D (2*s) rows) : Sieve s n t rows := by
  intro x y e l len _ ev other _ f g
  exact project (by decide) (by decide) (by decide) cert x y e l len ev other f g

theorem sieve10 (cert : Pass 10 (36*period) period 18 rows10) : Sieve10 := by
  intro x y e l len _ ev other _ f g
  exact project (by decide) (by decide) (by decide) cert x y e l len ev other f g


/-- Deterministic state sequences: after one repeat, all future values
    already occurred. The starting index need not be zero. -/
theorem compressed {α : Type} (state : ℕ → α)
    (step : ∀ i j, state i = state j → state (i+1) = state (j+1))
    {start a b : ℕ} (sa : start ≤ a) (ab : a < b) (rep : state a = state b) :
    ∀ m : ℕ, start ≤ m → ∃ j, start ≤ j ∧ j < b ∧ state j = state m := by
  have add : ∀ t, state (a+t) = state (b+t) := by
    intro t
    induction t with
    | zero => exact rep
    | succ t ih => exact step _ _ ih
  intro m
  induction m using Nat.strong_induction_on with
  | h m ih =>
    intro sm
    by_cases h : m < b
    · exact ⟨m,sm,h,rfl⟩
    obtain ⟨j,sj,jb,jm⟩ := ih (a+(m-b)) (by omega) (by omega)
    exact ⟨j,sj,jb,jm.trans (by simpa only [show b+(m-b)=m by omega] using add (m-b))⟩

def state3 (B : ℤ) (m : ℕ) : ℤ × ℕ := (z m%B, 3^m%4)

def state2 (B : ℤ) (l : ℕ) : ℤ × ℕ := ((3:ℤ)^(2^l)%B, 2^l%9)

theorem step3 (B : ℤ) (i j : ℕ) (h : state3 B i = state3 B j) :
    state3 B (i+1) = state3 B (j+1) := by
  simp only [state3,Prod.mk.injEq] at h ⊢
  constructor
  · exact mul_congr (a:=3) rfl (pow_congr h.1 3)
  · rw [pow_succ,pow_succ,Nat.mul_mod,h.2,← Nat.mul_mod]

theorem step2 (B : ℤ) (i j : ℕ) (h : state2 B i = state2 B j) :
    state2 B (i+1) = state2 B (j+1) := by
  simp only [state2,Prod.mk.injEq] at h ⊢
  constructor
  · rw [pow_succ 2,pow_succ 2,pow_mul,pow_mul]; exact pow_congr h.1 2
  · rw [pow_succ,pow_succ,Nat.mul_mod,h.2,← Nat.mul_mod]

/-- The two independent cycles suffice even for the mixed base. -/
theorem mixed_mod {B : ℤ} {l l' m m' : ℕ}
    (h : state2 B l = state2 B l') (g : state3 B m = state3 B m') (k : ℕ) :
    (3:ℤ)^(k*(2^l*3^m))%B = (3:ℤ)^(k*(2^l'*3^m'))%B := by
  simp only [state2,state3,Prod.mk.injEq] at h g
  have G : (3:ℤ)^(3^m)%B = (3:ℤ)^(3^m')%B := by
    have H := base_z m 1
    have H' := base_z m' 1
    simp only [testBase,one_mul,pow_one] at H H'
    rw [H,H']
    exact mul_congr (a:=3) rfl (pow_congr g.1 2)
  rw [Nat.mul_comm k,Nat.mul_comm k,pow_mul _ _ k,pow_mul _ _ k]
  apply pow_congr
  trans (3:ℤ)^(2^l'*3^m)%B
  · rw [pow_mul,pow_mul]
    exact pow_congr h.1 _
  · rw [Nat.mul_comm (2^l'),Nat.mul_comm (2^l'),pow_mul,pow_mul]
    exact pow_congr G _

/-- The arithmetic transfer law remains an explicit hypothesis. -/
theorem one_cycle (B : ℤ) (C : ℤ × ℕ → Prop) (reject : ℕ → Prop)
    {a b : ℕ} (s : 1 ≤ a) (t : a < b) (R : state3 B a = state3 B b)
    (ok : ∀ m : ℕ, 1 ≤ m → m < b → C (state3 B m))
    (tr : ∀ m : ℕ, 1 ≤ m → C (state3 B m) → reject m) :
    ∀ m : ℕ, 1 ≤ m → reject m := by
  intro m u
  obtain ⟨j,sj,jb,jm⟩ := compressed (state3 B) (step3 B) s t R m u
  apply tr m u
  rw [← jm]
  exact ok j sj jb

theorem two_cycles (B : ℤ) (C : ℤ × ℕ → ℤ × ℕ → Prop) (reject : ℕ → ℕ → Prop)
    {a b c d : ℕ}
    (s : 11 ≤ a) (t : a < b) (R : state2 B a = state2 B b)
    (u : 6 ≤ c) (v : c < d) (T : state3 B c = state3 B d)
    (ok : ∀ l m : ℕ, 11 ≤ l → l < b → 6 ≤ m → m < d → C (state2 B l) (state3 B m))
    (tr : ∀ l m : ℕ, 11 ≤ l → 6 ≤ m → C (state2 B l) (state3 B m) → reject l m) :
    ∀ l m : ℕ, 11 ≤ l → 6 ≤ m → reject l m := by
  intro l m hl hm
  obtain ⟨i,si,ib,il⟩ := compressed (state2 B) (step2 B) s t R l hl
  obtain ⟨j,sj,jd,jm⟩ := compressed (state3 B) (step3 B) u v T m hm
  apply tr l m hl hm
  rw [← il,← jm]
  exact ok i j si ib sj jd

#print axioms sieve
#print axioms sieve10
#print axioms one_cycle
#print axioms two_cycles
#print axioms mixed_mod
end Ternary.Finite
