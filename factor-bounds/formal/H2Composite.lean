import Composite
import H2Suffix
namespace Tower
set_option maxHeartbeats 1500000

theorem h2_composite {t n u x : ℕ} (htop : 3≤t) (hnp : n=3^t)
    (hn : 2 ≤ n) (hu : 0 < u) (ht : 10*u < 3^n)
    (hx : 3 ∣ x) (hs : u^2 < 3^n) (hl : 3^n ≤ 2*u^2+1)
    (ha : ∀ i : ℕ, (2*u-1) / 3^i % 3 ≤ 1) (hb : ∀ i : ℕ, (3^n-1-u^2) / 3^i % 3 ≤ 1)
    (he : 2*x^2+4*u*3^n=(3^n)^2+2*u^2+1) :
    1<2*u^2-1 ∧ ¬ Nat.Prime (2*u^2-1) := by
  obtain ⟨_,hr,_,_,_⟩ := ZeroCarry.suffix hn hu ht hx hs hl ha hb he
  let T:=3^n
  have hT : T=3^(3^t) := by rw [← hnp]
  have hs : u<T := by omega
  change 2*x^2+4*u*T=T^2+2*u^2+1 at he
  let y := T-u
  have hy : y+u=T := by unfold y; omega
  have hsq : 2*y^2+1=2*x^2+T^2 := by rw [← hy] at he ⊢; nlinarith
  have hxy : x<y := by
    by_contra! h
    nlinarith [Nat.mul_le_mul h h]
  let d := y-x
  have hd : d+x=y := by unfold d; omega
  have hprod : 2*d*(y+x)+1=T^2 := by rw [← hd] at hsq ⊢; nlinarith
  have hN : T^2=N 3 t := by rw [hT,← pow_mul,mul_comm,pow_mul]; rfl
  have h8 : 8*D 3 t=2*d*(y+x) := by rw [eight,← hN,← hprod,Nat.add_sub_cancel]
  have hh : d*(y+x)%2=0 := by rw [mul_assoc] at h8; omega
  have even : d%2=0 := by
    by_contra hn
    rw [Nat.mul_mod, show d%2=1 by omega, show (y+x)%2=1 by omega] at hh
    contradiction
  obtain ⟨g,hg⟩ : 2 ∣ d := by omega
  obtain ⟨h,hf⟩ : 2 ∣ y+x := by omega
  have hD : g*h=D 3 t := by rw [hg,hf] at h8; linarith only [h8]
  exact ⟨by have : 2≤u := by omega
            have hh2 : 4 ≤ u^2 := by nlinarith
            omega, composite htop hT hu hr (by omega : u+g+h=T) hD⟩
end Tower
#check Tower.h2_composite
#print axioms Tower.h2_composite
