import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The two blocks in H2 have gcd a square or twice a square.
The theorem uses only the equality, size and the block identities. -/
namespace BlockGCD

private def Good (v : ℕ) : Prop := ∃ s : ℕ, v=s^2 ∨ v=2*s^2

private theorem combine (a b : ℕ) (ha : Good a) (hb : Good b) : Good (a*b) := by
  obtain ⟨x,hx|hx⟩ := ha <;> obtain ⟨y,hy|hy⟩ := hb <;> rw [hx,hy]
  · exact ⟨x*y, Or.inl (by ring)⟩
  · exact ⟨x*y, Or.inr (by ring)⟩
  · exact ⟨x*y, Or.inr (by ring)⟩
  · exact ⟨2*x*y, Or.inl (by ring)⟩

private theorem raise {p z k : ℕ} (hp : p.Prime) (hk : k%2=1)
    (h : p^k ∣ z^2) : p^(k+1) ∣ z^2 := by
  by_cases e : z=0
  · simp [e]
  rw [hp.pow_dvd_iff_le_factorization (pow_ne_zero 2 e), Nat.factorization_pow,
      Finsupp.smul_apply, smul_eq_mul] at h ⊢
  omega

private theorem obstruction {C x z p k W : ℕ}
    (eq : (4*x)^2=z^2+4*W*C) (hw : W=3*z+8+C ∨ W+8=3*z+C) (hp : p.Prime) (hne : p≠2)
    (hk : k%2=1) (hc : p^k ∣ C) (hx : p^k ∣ x^2) : p^(k+1) ∣ C := by
  have hh : p^k ∣ (4*x)^2 := by rw [mul_pow]; exact dvd_mul_of_dvd_right hx _
  have hz : p^k ∣ z^2 := (Nat.dvd_add_left (dvd_mul_of_dvd_right hc _)).mp (eq ▸ hh)
  have hpk : p ∣ p^k := dvd_pow_self p (by omega)
  have hpc := dvd_trans hpk hc
  have hpz := hp.dvd_of_dvd_pow (dvd_trans hpk hz)
  have nt : ¬p ∣ 2 := fun h => hne ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
  have co : Nat.Coprime p (4*W) := by
    apply hp.coprime_iff_not_dvd.mpr
    intro h
    rcases hp.dvd_mul.mp h with h4|hs
    · exact nt (hp.dvd_of_dvd_pow (show p ∣ 2^2 from h4))
    have h8 : p ∣ 8 := by
      rcases hw with e|e
      · rw [e] at hs
        exact (Nat.dvd_add_right (dvd_mul_of_dvd_right hpz 3)).mp
          ((Nat.dvd_add_left hpc).mp hs)
      · apply (Nat.dvd_add_right hs).mp
        rw [e]
        exact dvd_add (dvd_mul_of_dvd_right hpz 3) hpc
    exact nt (hp.dvd_of_dvd_pow (show p ∣ 2^3 from h8))
  apply (co.pow_left (k+1)).dvd_of_dvd_mul_left
  apply (Nat.dvd_add_right (raise hp hk hz)).mp
  rw [← eq]
  exact raise hp hk hh

private theorem shape {C x z W : ℕ} (eq : (4*x)^2=z^2+4*W*C) (hw : W=3*z+8+C ∨ W+8=3*z+C) :
    Good (Nat.gcd C (x^2)) := by
  let G := Nat.gcd C (x^2)
  change Good G
  by_cases h : G=0
  · exact ⟨0,Or.inl h⟩
  have prod := Nat.prod_factorization_pow_eq_self h
  unfold Finsupp.prod at prod
  rw [← prod]
  refine Finset.prod_induction _ Good combine ⟨1,Or.inl (by decide)⟩ ?_
  intro p hmem
  rw [Nat.support_factorization] at hmem
  have hp := Nat.prime_of_mem_primeFactors hmem
  let k := G.factorization p
  change Good (p^k)
  by_cases ev : k%2=0
  · refine ⟨p^(k/2),Or.inl ?_⟩
    rw [← pow_mul,show k/2*2=k by omega]
  have hk : k%2=1 := by omega
  by_cases h2 : p=2
  · refine ⟨p^(k/2),Or.inr ?_⟩
    rw [← pow_mul,h2,← pow_succ',show k/2*2+1=k by omega]
  have hd : p^k ∣ G := (hp.pow_dvd_iff_le_factorization h).mpr le_rfl
  have hc := dvd_trans hd (Nat.gcd_dvd_left C (x^2))
  have hx := dvd_trans hd (Nat.gcd_dvd_right C (x^2))
  have up : p^(k+1) ∣ G := Nat.dvd_gcd (obstruction eq hw hp h2 hk hc hx) (raise hp hk hx)
  exact False.elim (Nat.not_succ_le_self k ((hp.pow_dvd_iff_le_factorization h).mp up))

theorem blocks {T u x C E : ℕ} (ht : 3≤T)
    (he : 2*x^2+4*u*T=T^2+2*u^2+1) (hc : 2*C+4*u=T+1) (hb : x^2=C*T+E) :
    ∃ s : ℕ, C.gcd E=s^2 ∨ C.gcd E=2*s^2 := by
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le ht
  have eq : (4*x)^2=z^2+4*(3*z+8+C)*C := by
    rw [hz] at he hc
    nlinarith only [he,hc,congrArg (fun w : ℕ => w^2) hc,
      congrArg (fun w : ℕ => w*z) hc,congrArg (fun w : ℕ => w*u) hc,
      congrArg (fun w : ℕ => w*C) hc]
  have result := shape eq (Or.inl rfl)
  rw [hb, add_comm, Nat.gcd_add_mul_left_right] at result
  exact result

theorem neighbor {T u x C E : ℕ} (hpos : 1≤C)
    (he : 2*x^2+4*u*T=T^2+2*u^2+1) (hc : 2*C+4*u=T+1) (hb : x^2=C*T+E) :
    ∃ s : ℕ, (C-1).gcd (E+T)=s^2 ∨ (C-1).gcd (E+T)=2*s^2 := by
  let L := C-1
  have hL : C=L+1 := by unfold L; omega
  have eq : (4*x)^2=(T+3)^2+4*(3*T+1+L)*L := by
    rw [hL] at hc
    nlinarith only [he,hc,congrArg (fun w : ℕ => w^2) hc,
      congrArg (fun w : ℕ => w*T) hc,congrArg (fun w : ℕ => w*u) hc,
      congrArg (fun w : ℕ => w*L) hc]
  have result := shape eq (Or.inr (by ring))
  have hre : x^2=E+T+L*T := by rw [hb,hL]; ring
  rw [hre, Nat.gcd_add_mul_left_right] at result
  exact result
end BlockGCD
#check BlockGCD.neighbor
#print axioms BlockGCD.neighbor
#check BlockGCD.blocks
#print axioms BlockGCD.blocks

/-- Direct corollary at the actual base-three cut of R3.H2, every length.
No digit condition and no divisibility of x are required. -/
theorem BlockGCD.cut {n u x : ℕ} (hu : 0<u) (ht : 10*u<3^n)
    (hs : u^2<3^n) (hl : 3^n≤2*u^2+1)
    (eq : 2*x^2+4*u*3^n=(3^n)^2+2*u^2+1) :
    let C := x^2/3^n
    let E := x^2%3^n
    (∃ s : ℕ, C.gcd E=s^2 ∨ C.gcd E=2*s^2) ∧
    (∃ r : ℕ, (C-1).gcd (E+3^n)=r^2 ∨ (C-1).gcd (E+3^n)=2*r^2) := by
  let T := 3^n
  have ht0 : 0<T := by unfold T; omega
  have ht1 : T%2=1 := Nat.odd_iff.mp (show Odd (3:ℕ) by decide).pow
  let C := (T+1-4*u)/2
  let E := u^2-T/2
  change 10*u<T at ht
  have hc : 2*C+4*u=T+1 := by unfold C; omega
  have hE : 2*E+T=2*u^2+1 := by unfold E; change T≤2*u^2+1 at hl; omega
  have he : x^2=C*T+E := by
    change 2*x^2+4*u*T=T^2+2*u^2+1 at eq
    linarith only [eq,hE,congrArg (fun z : ℕ => z*T) hc]
  have hlt : E<T := by change u^2<T at hs; omega
  have hd : x^2/T=C := by
    rw [he,add_comm,mul_comm C,Nat.add_mul_div_left _ _ ht0,Nat.div_eq_of_lt hlt,zero_add]
  have hm : x^2%T=E := by rw [he,add_comm,mul_comm C,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hlt]
  dsimp only
  rw [show x^2/3^n=C from hd, show x^2%3^n=E from hm]
  exact ⟨BlockGCD.blocks (by omega) eq hc he,BlockGCD.neighbor (by omega) eq hc he⟩
#check BlockGCD.cut
#print axioms BlockGCD.cut
