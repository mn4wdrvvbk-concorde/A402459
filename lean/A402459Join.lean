import A402459Valuations
import A402459Split
import A402459FilterA
import A402459FilterC

/-! Join the local restrictions using the same four exponents. -/
namespace Ternary.Orders
open Ternary.Four
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem on_reduce {n : ℕ} (p : 0<n) (g : Row) {f : Row → Bool}
    (h : all4 n f) : f (g.reduce n) := by
  exact allN_ok (allN_ok (allN_ok (allN_ok h _ (Nat.mod_lt g.e p))
    _ (Nat.mod_lt g.a p)) _ (Nat.mod_lt g.b p)) _ (Nat.mod_lt g.c p)

def stable (n : ℕ) (f : Row → Bool) := all4 n fun v =>
  !(f ((scale (n-1) v).reduce n)) || f v

theorem normalize {n k : ℕ} {f : Row → Bool} (p : 1<n) (g : Row)
    (s : stable n f) (h : k%n=1 ∨ k%n=n-1)
    (e : f ((scale k g).reduce n)) : f (g.reduce n) := by
  rw [scale_mod] at e
  rcases h with h|h <;> rw [h] at e
  · simpa [scale,Row.reduce] using e
  have H := on_reduce (by omega : 0<n) g s
  simpa [e] using H

theorem sign3 (a : Factors) : a.l%3=1 ∨ a.l%3=3-1 := by
  have := a.cm.factors.2.2.1
  omega

theorem sign4 (a : Factors) : a.m%4=1 ∨ a.m%4=4-1 := by
  have := a.cm.factors.2.2.2
  omega

theorem excludeC (a : Factors) (g : familyC.good a.r) : False := by
  have H := filtered (by unfold Supported;omega) validC3 a.cm.orders.2.1 a.fit3 g a.primitive3
  exact List.not_mem_nil H

theorem excludeB (a : Factors) (g : familyB.good a.r) : False := by
  obtain ⟨O2,O3,_,O6⟩ := a.cm.orders
  have b2 := filtered (by unfold Supported;omega) validB2 O2 a.fit2 g a.nz2
  obtain ⟨b3,E⟩ := remainB O3 a.fit3 g a.primitive3
  have H := normalize (f:=fun v => outB3.contains v && v.e == 0) (by decide : 1<3) a.g
    (by decide +kernel) (sign3 a) (by
      simp only [List.contains_iff_mem,Bool.and_eq_true,beq_iff_eq]
      exact ⟨b3,E⟩)
  simp only [Bool.and_eq_true,List.contains_iff_mem,beq_iff_eq] at H
  have b6 := filtered (by unfold Supported;omega) validB6 O6 a.fit6 g (by
    simp only [prior,Factors.v6,reduce_reduce _ 2 6 (by decide),reduce_reduce _ 3 6 (by decide),
      Bool.and_eq_true,List.contains_iff_mem]
    exact ⟨b2,H.1⟩)
  have non : outB6.all (fun v => v.e%3 != 0) := by decide +kernel
  have N := List.all_eq_true.mp non _ b6
  simp only [Factors.v6,Row.reduce,bne_iff_ne] at N
  simp only [Row.reduce] at H
  omega

theorem excludeD' (a : Factors) (g : familyD.good a.r) : False :=
  excludeD a.cm.orders.2.1 a.fit3 g a.primitive3

theorem remainA (a : Factors) (g : familyA.good a.r) :
    a.g.reduce 6 ∈ outA6 ∧ a.g.reduce 4 ∈ outA4 := by
  obtain ⟨O2,O3,O4,O6⟩ := a.cm.orders
  have b2 := filtered (by unfold Supported;omega) validA2 O2 a.fit2 g a.nz2
  have b3 := filtered (by unfold Supported;omega) validA3 O3 a.fit3 g a.primitive3
  have H := normalize (f:=fun v => outA3.contains v) (by decide : 1<3) a.g
    (by decide +kernel) (sign3 a) (List.contains_iff_mem.mpr b3)
  have b6 := filtered (by unfold Supported;omega) validA6 O6 a.fit6 g (by
    simp only [prior,Factors.v6,reduce_reduce _ 2 6 (by decide),reduce_reduce _ 3 6 (by decide),
      Bool.and_eq_true,List.contains_iff_mem]
    exact ⟨b2,List.contains_iff_mem.mp H⟩)
  have odd : odd4 a.v4 := by
    have H2 : odd4 a.v6 := List.all_eq_true.mp
      (show outA6.all odd4 by decide) _ b6
    have m := a.cm.factors.2.2.2
    simp only [odd4,Factors.v6,Row.reduce,Bool.and_eq_true,beq_iff_eq] at H2
    simp only [odd4,Factors.v4,Row.reduce,scale,Bool.and_eq_true,beq_iff_eq]
    rw [Nat.mod_mod_of_dvd _ (by decide : 2∣4),Nat.mod_mod_of_dvd _ (by decide : 2∣4),
      Nat.mod_mod_of_dvd _ (by decide : 2∣4), Nat.mod_mod_of_dvd _ (by decide : 2∣4)]
    rw [Nat.mul_mod a.m,Nat.mul_mod a.m a.g.a,Nat.mul_mod a.m a.g.b,Nat.mul_mod a.m a.g.c,m]
    omega
  have b4 := filtered (by unfold Supported;omega) validA4 O4 a.fit4 g odd
  have G := normalize (f:=fun v => outA4.contains v) (by decide : 1<4) a.g
    (by decide +kernel) (sign4 a) (List.contains_iff_mem.mpr b4)
  exact ⟨b6,List.contains_iff_mem.mp G⟩

#print axioms excludeB
#print axioms excludeC
#print axioms excludeD'
#print axioms remainA
end Ternary.Orders
