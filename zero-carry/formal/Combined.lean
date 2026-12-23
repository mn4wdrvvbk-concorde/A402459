import H2Suffix
import PrimePower
import PowerThree
import Upper

/-! Restrictions for the exact hypotheses of the proposed R3.H2 reduction.
Here l is an odd prime, and the half length n is a positive power of l.
The imported H2Suffix.lean is from the prior small-carries contribution.
No unbounded exclusion of H2 is claimed. -/

namespace H2Prime

private theorem binomial (l k r : ℕ) :
    ∃ w : ℕ, (3+l*k)^(r+1) = 3^(r+1)+(r+1)*3^r*l*k+l^2*w := by
  induction r with
  | zero => exact ⟨0, by ring⟩
  | succ r ih =>
    obtain ⟨w, hw⟩ := ih
    refine ⟨w*(3+l*k)+(r+1)*3^r*k^2,?_⟩
    rw [pow_succ (3+l*k), hw]
    ring

private theorem tower {l t : ℕ} (hl : Nat.Prime l) (ho : Odd l) :
    Nat.ModEq (8*l^2) (3^l) (3^(l^(t+1))) := by
  let _ : Fact l.Prime := ⟨hl⟩
  have ha : (3:ZMod l)^(l^t)=3 := by
    induction t with
    | zero => simp
    | succ t ih => rw [pow_succ, pow_mul,ih,ZMod.pow_card]
  have H : 3 ≤ 3^(l^t) := Nat.le_self_pow (pow_ne_zero _ hl.ne_zero) _
  have hb : l ∣ 3^(l^t)-3 := by
    rw [← ZMod.natCast_eq_zero_iff, Nat.cast_sub H, Nat.cast_pow, Nat.cast_ofNat,ha,sub_self]
  obtain ⟨k,hk⟩ := hb
  obtain ⟨w,hw⟩ := binomial l k (l-1)
  rw [Nat.sub_add_cancel hl.one_le] at hw
  rw [pow_succ l t, pow_mul, show 3^(l^t)=3+l*k by omega]
  have H1 : 3^l ≤ (3+l*k)^l := by omega
  apply (Nat.modEq_iff_dvd' H1).mpr
  have co : Nat.Coprime 8 (l^2) := ((Nat.coprime_two_left.mpr ho).pow_left 3).pow_right 2
  apply co.mul_dvd_of_dvd_of_dvd
  · apply (Nat.modEq_iff_dvd' H1).mp
    rw [← show 3^(l^t)=3+l*k by omega, ← pow_mul, ← pow_succ]
    have e (a : ℕ) (h : Odd a) : 3^a%8=3 := by
      obtain ⟨i,hi⟩ := h
      rw [hi,pow_succ,pow_mul,Nat.mul_mod,Nat.pow_mod]
      simp
    exact (e l ho).trans (e _ ho.pow).symm
  · refine ⟨3^(l-1)*k+w,?_⟩
    rw [hw, Nat.add_assoc, Nat.add_sub_cancel_left]
    ring

theorem restrictions {n u x l t : ℕ} (hp : l.Prime) (ho : Odd l) (hnp : n=l^(t+1))
    (hn : 2 ≤ n) (hu : 0 < u) (ht : 10*u < 3^n) (hx : 3 ∣ x)
    (hs : u^2 < 3^n) (hl : 3^n ≤ 2*u^2+1)
    (ha : ∀ i : ℕ, (2*u-1) / 3^i % 3 ≤ 1)
    (hb : ∀ i : ℕ, (3^n-1-u^2) / 3^i % 3 ≤ 1)
    (eq : 2*x^2 + 4*u*3^n = (3^n)^2 + 2*u^2 + 1) :
    2*l ∣ x ∧ 4*l^2 ∣ x^2 / 3^n ∧ 4*l^2 ∣ x^2 % 3^n ∧
    Nat.ModEq (8*l^2) (4*u) (3^l+1) ∧
    (l=3 → (u%729=142 ∧ 81 ∣ x^2/3^n ∧ ¬243 ∣ x^2/3^n) ∨
            (u%729=412 ∧ 27 ∣ x^2/3^n ∧ ¬81 ∣ x^2/3^n)) := by
  obtain ⟨h6,hr,_,_,_⟩ := ZeroCarry.suffix hn hu ht hx hs hl ha hb eq
  let T := 3^n
  have ht0 : 0<T := by unfold T; omega
  have ht1 : T%2=1 := Nat.odd_iff.mp (show Odd (3:ℕ) by decide).pow
  let C := (T+1-4*u)/2
  let E := u^2-T/2
  have hc : 2*C+4*u=T+1 := by unfold C; change 10*u<T at ht; omega
  have hE : 2*E+T=2*u^2+1 := by unfold E; change T≤2*u^2+1 at hl; omega
  have he : x^2=C*T+E := by
    change 2*x^2+4*u*T=T^2+2*u^2+1 at eq
    linarith only [eq,hE,congrArg (fun z : ℕ => z*T) hc]
  have hlt : E<T := by change u^2<T at hs; omega
  have hd : x^2/T=C := by
    rw [he,add_comm,mul_comm C,Nat.add_mul_div_left _ _ ht0,Nat.div_eq_of_lt hlt,zero_add]
  have hm : x^2%T=E := by rw [he,add_comm,mul_comm C,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hlt]
  have hT : T=3^(l^(t+1)) := by unfold T; rw [hnp]
  obtain ⟨h1,h2,h3⟩ := PrimePower.blocks hp ho hT (by change 10*u<T at ht; omega) eq hc he
  change 2*l ∣ x ∧ 4*l^2 ∣ x^2/T ∧ 4*l^2 ∣ x^2%T ∧ _
  rw [hd,hm]
  refine ⟨h1,h2,h3,?_,?_⟩
  · have H : Nat.ModEq (8*l^2) (4*u) (T+1) := by
      rw [← hc]
      obtain ⟨j,hj⟩ := h2
      rw [hj, show 2*(4*l^2*j)=8*l^2*j by ring,add_comm]
      exact (Nat.add_mul_mod_self_left _ _ _).symm
    rw [hT] at H
    exact H.trans ((tower (t:=t) hp ho).symm.add_right 1)
  · intro h
    subst l
    have H := PowerThree.exclude hT (by change 10*u<T at ht; omega) hx eq
    have h729 : 729 ∣ T := pow_dvd_pow 3 h6
    exact (Upper.parts h729 hc hr).resolve_left (fun h => H.2 h.1)
end H2Prime
#check H2Prime.restrictions
#print axioms H2Prime.restrictions
