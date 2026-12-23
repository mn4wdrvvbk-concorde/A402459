import A402459Join
import A402459Twelve

/-! The final pattern. -/
namespace Ternary.Orders
open Ternary.Four Ternary.Quartic
set_option maxHeartbeats 300000
set_option maxRecDepth 8192

theorem Common.thirteen {l m : ℕ} (h : Common l m) : ¬ 13 ∣ l*m := by
  induction h with
  | start => decide
  | @two l m _ ih =>
    rw [show l*2*m=l*m*2 by ring]
    omega
  | @three l m _ ih =>
    rw [← mul_assoc]
    omega

theorem additional {d x : ℕ} (not13 : ¬ 13∣d) (h : 13 ∣ d*(67375*x)) :
    875875 ∣ 67375*x := by
  have P : Nat.Prime 13 := by decide
  have a := (P.dvd_mul.mp h).resolve_left not13
  have b := (P.dvd_mul.mp a).resolve_left (by decide)
  exact Nat.mul_dvd_mul (dvd_refl 67375) b

theorem fullDiv (a : Factors) (div : allDiv a.r 13) : allDiv a.g 875875 :=
  ⟨additional a.cm.thirteen div.1,additional a.cm.thirteen div.2.1,
   additional a.cm.thirteen div.2.2.1,additional a.cm.thirteen div.2.2.2⟩

def same (v : Row) (e a b c : ℕ) :=
  v=⟨e,a,b,c⟩ ∨ v=⟨e,a,c,b⟩

theorem excludes {e u b c : ℕ} {sel : Row → ℕ}
    (s : success states ⟨e,u,b,c⟩ sel) (a : Factors)
    (div : allDiv a.g 875875) (good : familyA.good a.r)
    (H : same a.v12 e u b c) : False := by
  have E : Even (a.l*a.m) := by
    have := a.cm.factors.1
    exact Even.mul_right (show Even a.l by rw [Nat.even_iff];omega) _
  have K := a.cm.orders.2.2.2
  rcases H with h|h
  · exact Quartic.contradiction orbit_closed s K div E h good.2
  · let r : Row := ⟨a.g.e,a.g.a,a.g.c,a.g.b⟩
    have dr : allDiv r 875875 := ⟨div.1,div.2.1,div.2.2.2,div.2.2.1⟩
    have er : r.reduce 12 = ⟨e,u,b,c⟩ := by
      simp only [Factors.v12,Row.reduce,Row.mk.injEq] at h
      exact Row.mk.injEq _ _ _ _ _ _ _ _ |>.mpr ⟨h.1,h.2.1,h.2.2.2,h.2.2.1⟩
    apply Quartic.contradiction orbit_closed s K dr E er
    obtain ⟨y,hy⟩ := good.2
    exact ⟨y,by rw [hy]; simp only [Poly.value,Factors.r,scale,r];ring⟩

def lastVecs : List Row :=
  [⟨9,3,1,11⟩,⟨9,3,11,1⟩,⟨9,3,5,7⟩,⟨9,3,7,5⟩,
   ⟨3,9,1,11⟩,⟨3,9,11,1⟩,⟨3,9,5,7⟩,⟨3,9,7,5⟩]

def test12 (v : Row) : Bool :=
  !(outA6.contains (v.reduce 6) && outA4.contains (v.reduce 4)) || lastVecs.contains v

set_option maxHeartbeats 10000000 in
theorem join12 : all4 12 test12 := by decide +kernel

theorem excludeA (a : Factors) (g : familyA.good a.r) (d : allDiv a.r 13) : False := by
  have div := fullDiv a d
  have H := remainA a g
  have V : same a.v12 9 3 1 11 ∨ same a.v12 9 3 5 7 ∨
      same a.v12 3 9 1 11 ∨ same a.v12 3 9 5 7 := by
    have G := on_reduce (by decide : 0<12) a.g join12
    simp only [test12,reduce_reduce _ 6 12 (by decide),reduce_reduce _ 4 12 (by decide),
      List.contains_iff_mem,Bool.or_eq_true] at G
    have target : a.g.reduce 12 ∈ lastVecs := G.resolve_left (by simp [H.1,H.2])
    simpa only [lastVecs,List.mem_cons,List.not_mem_nil,or_false,or_assoc,same,Factors.v12] using target
  rcases V with h|h|h|h
  · exact excludes covers_e a div g h
  · exact excludes covers_a a div g h
  · exact excludes covers_b a div g h
  · exact excludes covers_c a div g h

#print axioms excludeA
end Ternary.Orders
