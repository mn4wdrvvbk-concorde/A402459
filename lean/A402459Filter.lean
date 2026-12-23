import A402459Cycle

namespace Ternary.Orders
open Ternary.Jacobi Ternary.Four

structure Family where
  x : Poly
  y : Poly

def Family.good (f : Family) (r : Row) := f.x.good r ∧ f.y.good r

structure Entry where
  vec : Row
  second : Bool
  cert : Cert

def Entry.valid (f : Family) (n : ℕ) (e : Entry) :=
  e.cert.check (if e.second then f.y else f.x) n e.vec

def all4 (n : ℕ) (p : Row → Bool) : Bool :=
  allN (fun e => allN (fun a => allN (fun b => allN (fun c => p ⟨e,a,b,c⟩) n) n) n) n

theorem Fits.small {n d : ℕ} (p : 0<n) {v r : Row} (fit : Fits n d v r) :
    v.e<n ∧ v.a<n ∧ v.b<n ∧ v.c<n := by
  obtain ⟨⟨e,_,_,E⟩,⟨a,_,_,A⟩,⟨b,_,_,B⟩,⟨c,_,_,C⟩⟩ := fit
  rw [← E,← A,← B,← C]
  exact ⟨Nat.mod_lt _ p,Nat.mod_lt _ p,Nat.mod_lt _ p,Nat.mod_lt _ p⟩

def complete (f : Family) (n : ℕ) (input : Row → Bool)
    (out : List Row) (table : List Entry) : Bool :=
  table.all (Entry.valid f n) && all4 n fun v =>
    !(input v) || out.contains v || table.any (fun e => e.vec==v)

theorem filtered {f : Family} {n d : ℕ} {input : Row → Bool}
    {out : List Row} {table : List Entry} (sup : Supported n)
    (ok : complete f n input out table) {v r : Row} (a : Admissible n d)
    (fit : Fits n d v r) (g : f.good r) (i : input v) : v ∈ out := by
  rw [complete,Bool.and_eq_true,List.all_eq_true] at ok
  have pos : 0<n := by unfold Supported at sup;omega
  obtain ⟨E,A,B,C⟩ := fit.small pos
  have H := allN_ok (allN_ok (allN_ok (allN_ok ok.2 v.e E) v.a A) v.b B) v.c C
  simp only [i,Bool.not_true,Bool.false_or,Bool.or_eq_true,List.contains_iff_mem,
      List.any_eq_true,beq_iff_eq] at H
  rcases H with H|⟨e,m,q⟩
  · exact H
  have W := ok.1 _ m
  unfold Entry.valid at W
  rw [q] at W
  exact (Cert.excludes sup W a fit (by split;exact g.2;exact g.1)).elim

def nz (v : Row) := v != ⟨0,0,0,0⟩

def odd4 (v : Row) :=
  v.e%2==1 && v.a%2==1 && v.b%2==1 && v.c%2==1

def prior (s t : List Row) (v : Row) :=
  s.contains (v.reduce 2) && t.contains (v.reduce 3)

#print axioms filtered
end Ternary.Orders
