import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Tower
open Finset
def N (l t : ℕ) := 9^(l^t)
def layer (l t : ℕ) := ∑ i ∈ range l, (N l t)^i
def D (l t : ℕ) := (N l t - 1)/8

theorem advance (l t : ℕ) : N l (t+1) = N l t ^ l := by
  unfold N
  rw [pow_succ l t,pow_mul]

theorem layer_eq (l t : ℕ) : N l (t+1)-1=(N l t-1)*layer l t := by
  rw [advance,layer,mul_comm,geom_sum_mul_of_one_le (show 1≤N l t from Nat.one_le_pow _ _ (by decide : 1≤9))]

theorem base_one (l t : ℕ) : N l t % 8 = 1 := by
  unfold N
  rw [Nat.pow_mod]; simp

theorem eight (l t : ℕ) : 8*D l t=N l t-1 := by
  unfold D
  apply Nat.mul_div_cancel'
  have := base_one l t
  omega

theorem nextD (l t : ℕ) : D l (t+1)=D l t*layer l t := by
  apply Nat.mul_left_cancel (by decide : 0<8)
  rw [eight,← mul_assoc,eight,layer_eq]

private theorem prime_step {l p t : ℕ} (hl : l.Prime) (ho : l%2=1) (hp : p.Prime)
    (hd : p ∣ layer l t) : Nat.ModEq (l^(t+1)) 1 p := by
  let _ : Fact p.Prime := ⟨hp⟩
  have H := (ZMod.natCast_eq_zero_iff _ _).mpr hd
  have hn : (N l t : ZMod p) ≠ 1 := by
    intro he
    unfold layer at H
    rw [Nat.cast_sum] at H
    simp only [Nat.cast_pow,he,one_pow,sum_const,card_range,nsmul_eq_mul,mul_one] at H
    have ep := (Nat.prime_dvd_prime_iff_eq hp hl).mp ((ZMod.natCast_eq_zero_iff _ _).mp H)
    subst p
    have hw : (9:ZMod l)^(l^t)=9 := by
      clear hd H he; induction t with
      | zero => simp
      | succ t ih => rw [pow_succ l t, pow_mul,ZMod.pow_card]; exact ih
    unfold N at he
    rw [Nat.cast_pow,Nat.cast_ofNat,hw] at he
    have h8 : l ∣ 8 := by
      rw [← ZMod.natCast_eq_zero_iff,show (8:ℕ)=9-1 by decide,Nat.cast_sub (by decide),Nat.cast_ofNat,Nat.cast_one,he,sub_self]
    have h2 := hl.dvd_of_dvd_pow (show l ∣ 2^3 from h8)
    exact absurd ((Nat.prime_dvd_prime_iff_eq hl Nat.prime_two).mp h2) (by omega)
  have he : (9:ZMod p)^(l^(t+1))=1 := by
    have hv : p ∣ N l (t+1)-1 := by rw [layer_eq]; exact dvd_mul_of_dvd_right hd _
    have h := (ZMod.natCast_eq_zero_iff _ _).mpr hv
    have hpos : 1≤N l (t+1) := Nat.one_le_pow _ _ (by decide : 1≤9)
    rw [Nat.cast_sub hpos,Nat.cast_one,sub_eq_zero] at h
    simpa [N] using h
  have hw : (9:ZMod p)≠0 := by
    intro hc
    rw [hc,zero_pow (pow_ne_zero _ hl.ne_zero)] at he
    exact zero_ne_one he
  obtain ⟨k,hk,horder⟩ := (Nat.dvd_prime_pow hl).mp (orderOf_dvd_iff_pow_eq_one.mpr he)
  have ht : t<k := by
    by_contra! h
    have e : orderOf (9:ZMod p) ∣ l^t := by rw [horder]; exact pow_dvd_pow l h
    apply hn
    simpa [N] using orderOf_dvd_iff_pow_eq_one.mp e
  have hf := orderOf_dvd_iff_pow_eq_one.mpr (ZMod.pow_card_sub_one_eq_one hw)
  rw [horder,show k=t+1 by omega] at hf
  exact (Nat.modEq_iff_dvd' hp.one_lt.le).mpr hf

theorem divisor {l t m : ℕ} (hl : l.Prime) (ho : l%2=1)
    (hd : m ∣ layer l t) (hm : 0<m) : Nat.ModEq (l^(t+1)) 1 m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases h : m=1
    · subst m; exact Nat.ModEq.refl _
    have hp := Nat.minFac_prime h
    have hv := Nat.minFac_dvd m
    have eq := Nat.mul_div_cancel' hv
    have h1 := prime_step hl ho hp (dvd_trans hv hd)
    have h2 := ih _ (Nat.div_lt_self hm hp.one_lt)
      (dvd_trans (Nat.div_dvd_of_dvd hv) hd) (Nat.div_pos (Nat.le_of_dvd hm hv) hp.pos)
    simpa only [one_mul,eq] using h1.mul h2

theorem positive (l t : ℕ) (hl : l.Prime) : 0<D l t := by
  have h : 9 ≤ N l t := Nat.le_self_pow (pow_ne_zero _ hl.ne_zero) _
  have := eight l t
  omega

theorem descend {l j t g h : ℕ} (hl : l.Prime) (ho : l%2=1) (hj : j≤t)
    (he : g*h=D l t) :
    ∃ a b : ℕ, a*b=D l j ∧ a ∣ g ∧ b ∣ h ∧
      Nat.ModEq (l^(j+1)) a g ∧ Nat.ModEq (l^(j+1)) b h := by
  induction t, hj using Nat.le_induction generalizing g h with
  | base => exact ⟨g,h,he,dvd_refl _,dvd_refl _,Nat.ModEq.refl _,Nat.ModEq.refl _⟩
  | succ t hj ih =>
    have pos : 0<g*h := by rw [he]; exact positive _ _ hl
    have hpos := Nat.pos_of_mul_pos_left pos
    have gpos := Nat.pos_of_mul_pos_right pos
    rw [nextD] at he
    obtain ⟨a,r,⟨b,hb⟩,⟨s,hs⟩,ar⟩ := Nat.dvd_mul.mp (show g ∣ D l t*layer l t from ⟨h,he.symm⟩)
    have bs : b*s=h := by
      apply Nat.mul_left_cancel gpos
      rw [he,hb,hs,← ar]
      ring
    obtain ⟨u,v,uv,ua,vb,hu,hv⟩ := ih hb.symm
    rw [← ar] at gpos
    rw [← bs] at hpos
    have hr := divisor hl ho (show r ∣ layer l t from ⟨s,hs⟩) (Nat.pos_of_mul_pos_left gpos)
    have hs' := divisor hl ho (show s ∣ layer l t from ⟨r,by rw [hs,mul_comm]⟩) (Nat.pos_of_mul_pos_left hpos)
    have dp : l^(j+1) ∣ l^(t+1) := pow_dvd_pow _ (by omega)
    rw [← ar,← bs]
    refine ⟨u,v,uv,dvd_mul_of_dvd_left ua _,dvd_mul_of_dvd_left vb _,?_,?_⟩
    · simpa only [mul_one] using hu.mul (hr.of_dvd dp)
    · simpa only [mul_one] using hv.mul (hs'.of_dvd dp)

end Tower
#check Tower.descend
#print axioms Tower.descend
