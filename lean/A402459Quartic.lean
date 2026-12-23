import A402459Jacobi

/-! Two Euclidean steps for the last order-12 obstruction. -/
namespace Ternary.Quartic
open Ternary.Jacobi
open scoped NumberTheorySymbols
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

abbrev W : ℕ := 238936111232
abbrev norm : ℤ := 1029613

inductive Mode where
  | one | five | eleven | seven
  deriving DecidableEq

structure Data where
  a : ℤ
  b : ℤ
  p : ℤ
  q : ℤ
  r : ℤ
  c : ℤ
  d : ℤ
  w : ℕ
  g : ℤ
  eta : ℤ
  l2 : ℤ
  l1 : ℤ
  l0 : ℤ
  j1 : ℤ
  j0 : ℤ

def Mode.info : Mode → Data
  | .one => ⟨12,-49,37,9,-49,-38189,10521,4,-2,-74,50653,-12321,19425,389277,1507682⟩
  | .five => ⟨-12,-37,49,9,-37,-49445,5877,16,-2,-98,117649,-21609,-24843,287973,2475698⟩
  | .eleven => ⟨12,37,49,-9,-37,49445,5877,2,2,98,117649,21609,-24843,287973,-2475698⟩
  | .seven => ⟨-12,49,37,-9,-49,38189,10521,2,2,74,50653,12321,19425,389277,-1507682⟩

def M (z : ℤ) := z^4-z^2+1
def Data.A (s : Data) (z : ℤ) := s.p*z^2+s.q*z+s.r
def Data.C (s : Data) (z : ℤ) := s.c+s.d*z
def Data.h (s : Data) := s.eta*s.w

theorem rem1 (u : Mode) (z : ℤ) {m a c : ℕ}
    (hm : (m:ℤ)=M z) (ha : (a:ℤ)=u.info.A z)
    (hc : (u.info.w:ℤ)*c=u.info.C z) :
    (u.info.p^2)^2*m ≡ u.info.h*c [ZMOD (a:ℤ)] := by
  rw [Int.modEq_iff_dvd]
  refine ⟨-(u.info.l2*z^2+u.info.l1*z+u.info.l0),?_⟩
  rw [hm,ha,Data.h,mul_assoc u.info.eta,hc]
  cases u <;> norm_num [M,Data.A,Data.C,Mode.info] <;> ring

theorem rem2 (u : Mode) (z : ℤ) {a c : ℕ}
    (ha : (a:ℤ)=u.info.A z) (hc : (u.info.w:ℤ)*c=u.info.C z) :
    u.info.d^2*a ≡ u.info.p^3*norm [ZMOD (c:ℤ)] := by
  rw [Int.modEq_iff_dvd]
  refine ⟨-((u.info.w:ℤ)*(u.info.j1*z+u.info.j0)),?_⟩
  rw [ha,mul_neg,← mul_assoc,mul_comm (c:ℤ),hc]
  cases u <;> norm_num [norm,Data.A,Data.C,Mode.info] <;> ring

theorem cube (p : ℤ) {c : ℕ} (co : Odd c) :
    J(p^3*norm | c) = J(p*norm | c) := by
  have H := Nat.odd_iff.mp co
  have : NeZero c := ⟨by omega⟩
  rw [jacobiSym.mul_left,jacobiSym.mul_left,jacobiSym.pow_left]
  by_cases h : Int.gcd p c=1
  · rw [pow_succ,jacobiSym.sq_one h,one_mul]
  · rw [jacobiSym.eq_zero_iff_not_coprime.mpr h];norm_num

def Data.test (s : Data) (z : ℤ) : Bool :=
  let m := (M z%positiveMod s.g).toNat
  let a := (s.A z%positiveMod s.h).toNat
  let c := (s.C z%(↑(s.w*positiveMod (s.p*norm):ℕ):ℤ)).toNat/s.w
  s.C z % s.w == 0 && m%2 == 1 && a%2 == 1 && c%2 == 1 &&
  decide (value s.g m * flip a m * value s.h a * flip c a * value (s.p*norm) c < 0)

theorem Data.period (u : Mode) :
    0 < u.info.w ∧ positiveMod u.info.g ∣ W ∧ positiveMod u.info.h ∣ W ∧
    u.info.w * positiveMod (u.info.p*norm) ∣ W := by
  cases u <;> decide +kernel

theorem Data.positive (u : Mode) {z : ℤ} (hz : 1000 ≤ z) :
    0 ≤ M z ∧ 0 ≤ u.info.A z ∧ 0 ≤ u.info.C z := by
  have zz : z ≤ z^2 := by nlinarith
  refine ⟨?_,?_⟩
  · unfold M
    nlinarith [sq_nonneg (z^2-1)]
  cases u <;> norm_num [Mode.info,Data.A,Data.C] <;> constructor <;> nlinarith

theorem adj {n : ℕ} {a : ℤ} (h : n%positiveMod a%2=1)
    (u : value a (n%positiveMod a) ≠ 0) :
    Odd n ∧ n%positiveMod a%4=n%4 ∧ J(a | n) = value a (n%positiveMod a) := by
  have D : 4 ∣ positiveMod a := dvd_mul_right _ _
  have o : Odd n := by
    rw [Nat.odd_iff,← Nat.mod_mod_of_dvd _ (dvd_trans (by decide : 2∣4) D)]
    exact h
  exact ⟨o,Nat.mod_mod_of_dvd _ D,(reduce_denom o).trans (value_ok _ _ (Nat.odd_iff.mpr h) u)⟩

theorem bad (u : Mode) {z y : ℕ} (hz : 1000 ≤ z)
    (cong : z ≡ y [MOD W]) (h : u.info.test y)
    (witness : ∃ x : ℤ, x^2 ≡ u.info.g*u.info.A z [ZMOD M z]) : False := by
  obtain ⟨mp,ap,cp⟩ := Data.positive u (show 1000≤(z:ℤ) by omega)
  obtain ⟨wp,mg,ah,cn⟩ := Data.period u
  let m := (M z).toNat
  let a := (u.info.A z).toNat
  have hm : (m:ℤ)=M z := Int.toNat_of_nonneg mp
  have ha : (a:ℤ)=u.info.A z := Int.toNat_of_nonneg ap
  have Z : (z:ℤ) ≡ (y:ℤ) [ZMOD (W:ℤ)] := by
    unfold Int.ModEq;rw [← Int.natCast_mod,← Int.natCast_mod,cong]
  have Mc : M z ≡ M y [ZMOD (W:ℤ)] :=
    ((Z.pow 4).sub (Z.pow 2)).add (Int.ModEq.refl 1)
  have Ac : u.info.A z ≡ u.info.A y [ZMOD (W:ℤ)] :=
    (((Int.ModEq.refl _).mul (Z.pow 2)).add ((Int.ModEq.refl _).mul Z)).add (Int.ModEq.refl _)
  have Cc : u.info.C z ≡ u.info.C y [ZMOD (W:ℤ)] :=
    (Int.ModEq.refl _).add ((Int.ModEq.refl _).mul Z)
  have Cw : u.info.C z ≡ u.info.C y [ZMOD (u.info.w:ℤ)] :=
    Cc.of_dvd (by exact_mod_cast dvd_trans (dvd_mul_right _ _) cn)
  simp only [Data.test,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨cw,mo⟩,ao⟩,co⟩,neg⟩ := h
  obtain ⟨c0,eq⟩ := Int.dvd_of_emod_eq_zero (Eq.trans Cw cw)
  have pos : 0 ≤ c0 := by
    by_contra! h
    linarith [mul_neg_of_pos_of_neg (show (0:ℤ) < u.info.w by omega) h]
  let c := c0.toNat
  have hc : (u.info.w:ℤ)*c=u.info.C z := by rw [eq,show (c:ℤ)=c0 from Int.toNat_of_nonneg pos]
  have cm := residue (n:=positiveMod (u.info.p*norm)) wp hc
    (Cc.of_dvd (by exact_mod_cast cn))
  have mm : m%positiveMod u.info.g=(M y%positiveMod u.info.g).toNat := by
    have H := residue (n:=positiveMod u.info.g) (by decide : 0<1)
      (show ((1:ℕ):ℤ)*m=M z by simpa using hm)
      (Mc.of_dvd (by exact_mod_cast (show 1*positiveMod u.info.g ∣ W by simpa using mg)))
    simpa using H
  have am : a%positiveMod u.info.h=(u.info.A y%positiveMod u.info.h).toNat := by
    have H := residue (n:=positiveMod u.info.h) (by decide : 0<1)
      (show ((1:ℕ):ℤ)*a=u.info.A z by simpa using ha)
      (Ac.of_dvd (by exact_mod_cast (show 1*positiveMod u.info.h ∣ W by simpa using ah)))
    simpa using H
  rw [← mm] at mo neg
  rw [← am] at ao neg
  rw [← cm] at co neg
  have L := ne_of_lt neg
  have R := left_ne_zero_of_mul (left_ne_zero_of_mul L)
  obtain ⟨om,m4,Jm⟩ := adj mo (left_ne_zero_of_mul (left_ne_zero_of_mul R))
  obtain ⟨oa,a4,Ja⟩ := adj ao (right_ne_zero_of_mul R)
  obtain ⟨oc,c4,Jc⟩ := adj co (right_ne_zero_of_mul L)
  obtain ⟨x,hx⟩ := witness
  rw [← hm,← ha] at hx
  have S := step om oa (square hx) (Int.ModEq.refl _) (rem1 u z hm ha hc)
  have T := step oa oc S (Int.ModEq.refl _) (rem2 u z ha hc)
  rw [one_mul,cube _ oc,Jm,Ja,Jc] at T
  unfold Ternary.Jacobi.flip at neg T
  rw [m4,a4,c4] at neg
  exact not_lt_of_ge T neg

#print axioms bad
end Ternary.Quartic
