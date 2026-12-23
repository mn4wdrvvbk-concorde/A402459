import A402459Order12

namespace Ternary.Quartic
open Ternary.Orders Ternary.Four

inductive Tree where
  | leaf
  | node (u : ℕ) (ks : Row) (left right : Tree)

/-- Only sound hits are needed. No balancing or ordering invariant is assumed. -/
def Tree.get : Tree → ℕ → Option Row
  | .leaf, _ => none
  | .node u ks left right, x =>
    if u=x then some ks else if x<u then left.get x else right.get x

def Tree.all (t : Tree) (f : ℕ → Row → Bool) : Bool :=
  match t with
  | .leaf => true
  | .node u ks left right => f u ks && left.all f && right.all f

theorem Tree.get_ok {t : Tree} {f : ℕ → Row → Bool} {u : ℕ} {ks : Row}
    (h : t.all f) (g : t.get u = some ks) : f u ks := by
  induction t with
  | leaf => simp [get] at g
  | node x v l r il ir =>
    rw [all,Bool.and_eq_true,Bool.and_eq_true] at h
    rw [get] at g
    split at g
    · next e =>
      have := Option.some.inj g
      subst x;subst v
      exact h.1.1
    split at g
    · exact il h.1.2 g
    · exact ir h.2 g

def closed (t : Tree) :=
  (t.get (3^(seed 6)%W)).isSome && t.all (fun u _ =>
    (t.get (u^2%W)).isSome && (t.get (u^3%W)).isSome)

def success (t : Tree) (v : Row) (select : Row → ℕ) :=
  t.all fun u ks =>
    let k := select ks
    legal v k && (choose (proj v k)).info.test (↑(u^k%W:ℕ):ℤ)

theorem covered {t : Tree} (c : closed t) {d : ℕ} (a : Admissible 6 d) :
    ∃ ks, t.get (3^d%W)=some ks := by
  rw [closed,Bool.and_eq_true] at c
  induction a with
  | base => exact Option.isSome_iff_exists.mp c.1
  | @two d _ _ ih =>
    obtain ⟨ks,g⟩ := ih
    rw [pow_mul,Nat.pow_mod]
    exact Option.isSome_iff_exists.mp (((Bool.and_eq_true _ _).mp (Tree.get_ok c.2 g)).1)
  | @three d _ _ ih =>
    obtain ⟨ks,g⟩ := ih
    rw [pow_mul,Nat.pow_mod]
    exact Option.isSome_iff_exists.mp (((Bool.and_eq_true _ _).mp (Tree.get_ok c.2 g)).2)

theorem contradiction {t : Tree} {d : ℕ} {select : Row → ℕ} {g v : Row}
    (c : closed t) (s : success t v select)
    (a : Admissible 6 d) (div : allDiv g 875875) (even : Even d)
    (eq : g.reduce 12=v)
    (y : familyA.y.good ⟨d*g.e,d*g.a,d*g.b,d*g.c⟩) : False := by
  subst v
  obtain ⟨ks,hit⟩ := covered c a
  unfold success at s
  have H := Tree.get_ok s hit
  dsimp only at H
  rw [Bool.and_eq_true] at H
  have kp : 0 < select ks := by
    have := H.1
    simp only [legal,Bool.and_eq_true,decide_eq_true_eq] at this
    exact this.1.1.1.1.1.1.1
  have L : 1000 ≤ (3:ℕ)^(d*select ks) := by
    apply le_trans (show 1000≤(3:ℕ)^7 by decide)
    exact Nat.pow_le_pow_right (by decide)
      ((large (by unfold Supported;omega) a).trans (Nat.le_mul_of_pos_right _ kp))
  apply bad _ L _ H.2
  · exact trans _ _ _ _ div even rfl H.1 y
  · unfold Nat.ModEq
    rw [pow_mul,Nat.mod_mod,Nat.pow_mod (3^d)]

#print axioms contradiction
end Ternary.Quartic
