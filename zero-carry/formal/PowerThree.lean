import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! When n is a power of three, the residue 20 cannot occur in R3.H2.
Only the equality, size and divisibility by three of the root are used. -/
namespace PowerThree

private theorem residue {p t : ℕ} (hp : Nat.Prime p) (hodd : p%2=1)
    (hd : p ∣ 9^(3^t)-1) : p%3=1 := by
  let _ : Fact p.Prime := ⟨hp⟩
  have hh : (9:ZMod p)^(3^t)=1 := by
    have H := (ZMod.natCast_eq_zero_iff _ _).mpr hd
    rw [Nat.cast_sub (show 1 ≤ 9^(3^t) by exact Nat.one_le_pow _ _ (by decide)),
        Nat.cast_pow, Nat.cast_ofNat, Nat.cast_one, sub_eq_zero] at H
    exact H
  have hn : (9:ZMod p)≠0 := by
    intro h
    rw [h,zero_pow (by exact pow_ne_zero t (by decide))] at hh
    exact zero_ne_one hh
  by_contra he
  have hl := hp.one_lt
  have cp : Nat.Coprime (p-1) 3 := by
    rw [Nat.coprime_comm, Nat.prime_three.coprime_iff_not_dvd]
    omega
  have H := pow_gcd_eq_one.mpr ⟨ZMod.pow_card_sub_one_eq_one hn, hh⟩
  rw [(cp.pow_right t).gcd_eq_one,pow_one] at H
  have h8 : p ∣ 8 := by
    rw [← ZMod.natCast_eq_zero_iff]
    have heq : (8:ℕ) = 9-1 := by decide
    rw [heq,Nat.cast_sub (by decide),Nat.cast_ofNat,Nat.cast_one,H,sub_self]
  have h2 := hp.dvd_of_dvd_pow (show p ∣ 2^3 from h8)
  have := Nat.le_of_dvd (by decide : 0<2) h2
  omega

private theorem oddPart {t m : ℕ} (hm : m%2=1) (hd : m ∣ 9^(3^t)-1) : m%3=1 := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases h : m=1
    · simp [h]
    have hp := Nat.minFac_prime h
    have hv := Nat.minFac_dvd m
    have eq := Nat.mul_div_cancel' hv
    have ho : m.minFac%2=1 ∧ m/m.minFac%2=1 := by
      have hh := congrArg (fun x : ℕ => x%2) eq
      change m.minFac*(m/m.minFac)%2=m%2 at hh
      rw [Nat.mul_mod, hm] at hh
      by_cases h1 : m.minFac%2=0
      · rw [h1] at hh; simp at hh
      by_cases h2 : m/m.minFac%2=0
      · rw [h2] at hh; simp at hh
      omega
    have h1 := residue hp ho.1 (dvd_trans hv hd)
    have h2 := ih _ (Nat.div_lt_self (by omega) hp.one_lt) ho.2
      (dvd_trans (Nat.div_dvd_of_dvd hv) hd)
    calc
      m%3 = (m.minFac*(m/m.minFac))%3 := congrArg (fun n : ℕ => n%3) eq.symm
      _ = 1 := by rw [Nat.mul_mod, h1,h2]

private theorem mod16 (t : ℕ) : 9^(3^t)%16=9 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [pow_succ 3, pow_mul, Nat.pow_mod, ih]

theorem exclude {T u x t : ℕ} (ht : T=3^(3^t)) (hu : u<T) (hx : 3 ∣ x)
    (he : 2*x^2+4*u*T=T^2+2*u^2+1) : u%3=1 ∧ u%729≠20 := by
  have h3 : 3 ∣ T := ht.symm ▸ dvd_pow_self 3 (pow_ne_zero t (by decide))
  have hs : T^2=9^(3^t) := by rw [ht,← pow_mul, mul_comm, pow_mul]; rfl
  have h16 : T^2%16=9 := hs.symm ▸ mod16 t
  have ht1 : 1<T := by omega
  let y := T-u
  have hy : y+u=T := by unfold y; omega
  have hsq : 2*y^2+1=2*x^2+T^2 := by rw [← hy] at he ⊢; nlinarith
  have hxy : x<y := by
    by_contra! h
    nlinarith [Nat.mul_le_mul h h]
  let d := y-x
  have hd : d+x=y := by unfold d; omega
  have hprod : 2*d*(y+x)+1=T^2 := by rw [← hd] at hsq ⊢; nlinarith
  have hh : d*(y+x)%8=4 := by rw [mul_assoc] at hprod; omega
  have hmod : d%4=2 := by
    have even : d%2=0 := by
      by_contra ht'
      have h2 : d*(y+x)%2=0 := by omega
      rw [Nat.mul_mod, show d%2=1 by omega, show (y+x)%2=1 by omega] at h2
      contradiction
    by_contra hn
    obtain ⟨i,hi⟩ : 4 ∣ d := by omega
    obtain ⟨j,hj⟩ : 2 ∣ y+x := by omega
    rw [hi,hj,show 4*i*(2*j)=8*(i*j) by ring] at hh
    omega
  have hv : d/2 ∣ 9^(3^t)-1 := by
    refine ⟨4*(y+x),?_⟩
    rw [← hs,← hprod,Nat.add_sub_cancel]
    have heq : 2*(d/2)=d := by omega
    nlinarith [congrArg (fun z : ℕ => z*(y+x)) heq]
  have hres := oddPart (by omega : d/2%2=1) hv
  omega
end PowerThree
#check PowerThree.exclude
#print axioms PowerThree.exclude

/-- Side consequence for the positive-carry case R3.H3. -/
theorem PowerThree.carry {T u x a b c t : ℕ} (ht : T=3^(3^t)) (h9 : 9 ∣ T)
    (hu : 10*u<T) (hx : 3 ∣ x) (ha : a+c+1=2*u) (hb : u^2+b+1=T*(c+1))
    (hd : ∀ i : ℕ, a / 3^i % 3 ≤ 1) (he : 2*x^2+2*(b+T*a)+1=T^2) :
    u%9=7 ∧ (c%9=0 ∨ c%9=1 ∨ c%9=3 ∨ c%9=4) := by
  have eq : 2*x^2+4*u*T=T^2+2*u^2+1 := by
    linarith only [hb,he,congrArg (fun z : ℕ => T*z) ha]
  have h3 := (PowerThree.exclude ht (by omega) hx eq).1
  obtain ⟨r,hr⟩ := h9
  obtain ⟨s,hs⟩ := hx
  have hu9 : u^2%9=4 := by
    rw [hr,hs] at eq
    have ee : 2*u^2+1=9*(2*s^2+4*u*r)-9*(9*r^2) := by
      have hh : 2*u^2+1+9*(9*r^2)=9*(2*s^2+4*u*r) := by linarith only [eq]
      omega
    omega
  rw [Nat.pow_mod] at hu9
  have hh : u%9=7 := by
    have h : u%9=1 ∨ u%9=4 ∨ u%9=7 := by omega
    rcases h with h|h|h
    · rw [h] at hu9; contradiction
    · rw [h] at hu9; contradiction
    · exact h
  have h0 := hd 0
  have h1 := hd 1
  simp only [pow_zero,Nat.div_one,pow_one] at h0 h1
  omega
#check PowerThree.carry
#print axioms PowerThree.carry
