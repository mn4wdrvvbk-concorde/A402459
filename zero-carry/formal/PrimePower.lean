import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! If the half-length is an odd prime power, both width-n blocks of the
square are divisible by four times the square of that prime. -/
namespace PrimePower
private theorem residue {p t l : ℕ} (hl : Nat.Prime l) (ho : Odd l) (hp : Nat.Prime p) (hodd : p%2=1)
    (hd : p ∣ 9^(l^t)-1) : Nat.ModEq (2*l) 1 p := by
  let _ : Fact p.Prime := ⟨hp⟩
  have hh : (9:ZMod p)^(l^t)=1 := by
    have H := (ZMod.natCast_eq_zero_iff _ _).mpr hd
    rw [Nat.cast_sub (show 1 ≤ 9^(l^t) by exact Nat.one_le_pow _ _ (by decide)),
        Nat.cast_pow, Nat.cast_ofNat, Nat.cast_one, sub_eq_zero] at H
    exact H
  have hn : (9:ZMod p)≠0 := by
    intro h
    rw [h,zero_pow (by exact pow_ne_zero t hl.ne_zero)] at hh
    exact zero_ne_one hh
  apply (Nat.modEq_iff_dvd' hp.one_lt.le).mpr
  apply (Nat.coprime_two_left.mpr ho).mul_dvd_of_dvd_of_dvd (by omega)
  by_contra he
  have cp : Nat.Coprime (p-1) l := by
    rw [Nat.coprime_comm, hl.coprime_iff_not_dvd]
    exact he
  have H := pow_gcd_eq_one.mpr ⟨ZMod.pow_card_sub_one_eq_one hn, hh⟩
  rw [(cp.pow_right t).gcd_eq_one,pow_one] at H
  have h8 : p ∣ 8 := by
    rw [← ZMod.natCast_eq_zero_iff]
    have heq : (8:ℕ) = 9-1 := by decide
    rw [heq,Nat.cast_sub (by decide),Nat.cast_ofNat,Nat.cast_one,H,sub_self]
  have h2 := hp.dvd_of_dvd_pow (show p ∣ 2^3 from h8)
  have := Nat.le_of_dvd (by decide : 0<2) h2
  have := hp.one_lt
  omega

private theorem oddPart {t m l : ℕ} (hl : Nat.Prime l) (ho : Odd l) (hm : m%2=1) (hd : m ∣ 9^(l^t)-1) : Nat.ModEq (2*l) 1 m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases h : m=1
    · subst m; exact Nat.ModEq.refl _
    have hp := Nat.minFac_prime h
    have hv := Nat.minFac_dvd m
    have eq := Nat.mul_div_cancel' hv
    have hm2 : m.minFac%2=1 ∧ m/m.minFac%2=1 := by
      have hh := congrArg (fun x : ℕ => x%2) eq
      change m.minFac*(m/m.minFac)%2=m%2 at hh
      rw [Nat.mul_mod, hm] at hh
      by_cases h1 : m.minFac%2=0
      · rw [h1] at hh; simp at hh
      by_cases h2 : m/m.minFac%2=0
      · rw [h2] at hh; simp at hh
      omega
    have h1 := residue hl ho hp hm2.1 (dvd_trans hv hd)
    have h2 := ih _ (Nat.div_lt_self (by omega) hp.one_lt) hm2.2
      (dvd_trans (Nat.div_dvd_of_dvd hv) hd)
    simpa only [one_mul,eq] using h1.mul h2

private theorem powers {l : ℕ} (hl : l.Prime) (ho : Odd l) (t : ℕ) :
    4*l ∣ 3^(l^t)-3 ∧ 9^(l^t)%16=9 := by
  let _ : Fact l.Prime := ⟨hl⟩
  have ha : (3:ZMod l)^(l^t)=3 := by
    induction t with
    | zero => simp
    | succ t ih => rw [pow_succ, pow_mul,ih,ZMod.pow_card]
  have hb : l ∣ 3^(l^t)-3 := by
    have H : 3 ≤ 3^(l^t) := Nat.le_self_pow (pow_ne_zero _ hl.ne_zero) _
    rw [← ZMod.natCast_eq_zero_iff, Nat.cast_sub H, Nat.cast_pow, Nat.cast_ofNat,ha,sub_self]
  obtain ⟨k,hk⟩ := ho.pow (n:=t)
  rw [hk] at hb ⊢
  have h4 : 3^(2*k+1)%4=3 := by
    rw [pow_succ,pow_mul,Nat.mul_mod,Nat.pow_mod]
    simp
  constructor
  · have hc : Nat.Coprime 4 l := (Nat.coprime_two_left.mpr ho).pow_left 2
    have hv : 4 ∣ 3^(2*k+1)-3 := by
      exact (Nat.modEq_iff_dvd' (Nat.le_self_pow (by omega) _)).mp (show Nat.ModEq 4 3 (3^(2*k+1)) from h4.symm)
    exact hc.mul_dvd_of_dvd_of_dvd hv hb
  · rw [pow_succ,pow_mul,Nat.mul_mod,Nat.pow_mod]
    simp

private theorem parity {d f : ℕ} (hh : d*f%8=4) (hp : d%2=f%2) : d%4=2 := by
  have even : d%2=0 := by
    by_contra ht'
    have h2 : d*f%2=0 := by omega
    rw [Nat.mul_mod, show d%2=1 by omega, show f%2=1 by omega] at h2
    contradiction
  by_contra hn
  obtain ⟨i,hi⟩ : 4 ∣ d := by omega
  obtain ⟨j,hj⟩ : 2 ∣ f := by omega
  rw [hi,hj,show 4*i*(2*j)=8*(i*j) by ring] at hh
  omega

set_option maxHeartbeats 800000 in
theorem blocks {T u x C E l t : ℕ} (hl : Nat.Prime l) (ho : Odd l) (ht : T=3^(l^t))
    (hu : u<T) (he : 2*x^2+4*u*T=T^2+2*u^2+1)
    (hc : 2*C+4*u=T+1) (hb : x^2=C*T+E) :
    2*l ∣ x ∧ 4*l^2 ∣ C ∧ 4*l^2 ∣ E := by
  obtain ⟨hT,h16⟩ := powers hl ho t
  have hs : T^2=9^(l^t) := by rw [ht,← pow_mul, mul_comm, pow_mul]; rfl
  rw [← hs] at h16
  have h3 : 3 ≤ T := ht.symm ▸ Nat.le_self_pow (pow_ne_zero _ hl.ne_zero) _
  rw [← ht] at hT
  obtain ⟨k,hk⟩ := hT
  have htk : T=3+4*l*k := by omega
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
  let f := y+x
  have h8 : d*f%8=4 := hh
  have hd4 := parity h8 (by unfold f; omega)
  have hf4 := parity (show f*d%8=4 by rw [mul_comm]; exact h8) (by unfold f; omega)
  have fac : 2*d*f+1=T^2 := hprod
  have left : ∀ a b : ℕ, a%4=2 → 2*a*b+1=T^2 → ∃ i, a=2+4*l*i := by
    intro a b ha hab
    have hv : a/2 ∣ 9^(l^t)-1 := by
      refine ⟨4*b,?_⟩
      rw [← hs,← hab,Nat.add_sub_cancel]
      have heq : 2*(a/2)=a := by omega
      calc
        _ = 2*(2*(a/2))*b := by rw [heq]
        _ = _ := by ring
    have hres := oddPart hl ho (by omega : a/2%2=1) hv
    obtain ⟨i,hi⟩ := (Nat.modEq_iff_dvd' (by omega : 1≤a/2)).mp hres
    refine ⟨i,?_⟩
    rw [show 4*l*i=2*(2*l*i) by ring]
    omega
  obtain ⟨i,hi⟩ := left d f hd4 fac
  obtain ⟨j,hj⟩ := left f d hf4 (by rw [mul_right_comm]; exact fac)
  have hsum : d+f=2*y := by unfold f; omega
  have hdiff : f=d+2*x := by unfold f; omega
  have hx : 2*l ∣ x := by
    have e : x+2*l*i=2*l*j := by linarith only [hi,hj,hdiff]
    exact (Nat.dvd_add_left (dvd_mul_right (2*l) i)).mp (e.symm ▸ dvd_mul_right _ _)
  have cc : C+4*l^2*(2*i*j)=4*l^2*k^2 := by
    rw [hi,hj,htk] at fac
    linarith only [fac,hi,hj,hsum,hy,hc,htk]
  have hC : 4*l^2 ∣ C :=
    (Nat.dvd_add_left (dvd_mul_right _ _)).mp (cc.symm ▸ dvd_mul_right _ _)
  have hx2 : 4*l^2 ∣ x^2 := by rw [show 4*l^2=(2*l)^2 by ring]; exact pow_dvd_pow_of_dvd hx 2
  rw [hb] at hx2
  exact ⟨hx,hC,(Nat.dvd_add_right (dvd_mul_of_dvd_left hC T)).mp hx2⟩
end PrimePower
#check PrimePower.blocks
#print axioms PrimePower.blocks

/-- The actual two square blocks in the positive-carry case are D and F.
Their residues are forced by the carry. -/
theorem PrimePower.positive {T u x a b c D F l t : ℕ} (hl : Nat.Prime l) (ho : Odd l)
    (ht : T=3^(l^t)) (hu : 10*u<T) (ha : a+c+1=2*u) (hb : u^2+b+1=T*(c+1))
    (he : 2*x^2+2*(b+T*a)+1=T^2) (hd : 2*(D+a)+1=T) (hf : 2*(F+b)+1=T) :
    2*l ∣ x ∧ Nat.ModEq (4*l^2) c D ∧ 4*l^2 ∣ F+c*T := by
  have eq : 2*x^2+4*u*T=T^2+2*u^2+1 := by
    linarith only [hb,he,congrArg (fun z : ℕ => T*z) ha]
  have hdc : c≤D := by omega
  have hc : 2*(D-c)+4*u=T+1 := by omega
  have hy : x^2=(D-c)*T+(F+c*T) := by
    have H : D-c+c=D := Nat.sub_add_cancel hdc
    linarith only [he,hf,congrArg (fun z : ℕ => T*z) hd,congrArg (fun z : ℕ => T*z) H]
  obtain ⟨h1,h2,h3⟩ := PrimePower.blocks hl ho ht (by omega) eq hc hy
  exact ⟨h1,(Nat.modEq_iff_dvd' hdc).mpr h2,h3⟩
#check PrimePower.positive
#print axioms PrimePower.positive
