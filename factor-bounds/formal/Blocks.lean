import Descent
namespace Tower

def base (l t : ℕ) := 3^(l^t)

private theorem expand (a m k r : ℕ) :
    ∃ w : ℕ, (a+m*k)^(r+1) = a^(r+1)+(r+1)*a^r*m*k+m^2*w := by
  induction r with
  | zero => exact ⟨0, by ring⟩
  | succ r ih =>
    obtain ⟨w, hw⟩ := ih
    refine ⟨w*(a+m*k)+(r+1)*a^r*k^2,?_⟩
    rw [pow_succ (a+m*k), hw]
    ring

theorem lift_base {l j t : ℕ} (hl : Nat.Prime l) (ht : j≤t) :
    Nat.ModEq (l^(j+1)) (base l j) (base l t) := by
  induction j generalizing t with
  | zero =>
    let _ : Fact l.Prime := ⟨hl⟩
    have H : (3:ZMod l)^(l^t)=3 := by
      induction t with
      | zero => simp
      | succ t ih => rw [pow_succ l t,pow_mul,ZMod.pow_card]; exact ih (by omega)
    simp only [base,pow_zero,zero_add,pow_one]
    have h : 3 ≤ 3^(l^t) := Nat.le_self_pow (pow_ne_zero _ hl.ne_zero) _
    rw [Nat.modEq_iff_dvd' h, ← ZMod.natCast_eq_zero_iff, Nat.cast_sub h]
    simp only [Nat.cast_pow,Nat.cast_ofNat,H,sub_self]
  | succ j ih =>
    obtain _|t := t
    · omega
    have ht' : j≤t := by omega
    have h : base l j ≤ base l t :=
      Nat.pow_le_pow_right (by decide) (Nat.pow_le_pow_right hl.pos ht')
    obtain ⟨k,hk⟩ := (Nat.modEq_iff_dvd' h).mp (ih ht')
    have he : base l t=base l j+l^(j+1)*k := by omega
    obtain ⟨w,hw⟩ := expand (base l j) (l^(j+1)) k (l-1)
    rw [Nat.sub_add_cancel hl.one_le] at hw
    have e (i : ℕ) : base l (i+1)=(base l i)^l := by unfold base; rw [pow_succ l i,pow_mul]
    rw [e,e t,Nat.modEq_iff_dvd' (Nat.pow_le_pow_left h l),he,hw,Nat.add_assoc ((base l j)^l),Nat.add_sub_cancel_left]
    refine ⟨(base l j)^(l-1)*k+l^j*w,?_⟩
    ring

private theorem one {l t m : ℕ} (hl : Nat.Prime l) (ho : l%2=1) (hm : m ∣ D l t) :
    Nat.ModEq l 1 m := by
  obtain ⟨k,hk⟩ := hm
  obtain ⟨a,b,ab,_,_,ha,_⟩ := descend hl ho (Nat.zero_le t) hk.symm
  have ha1 : a=1 := Nat.eq_one_of_dvd_one (show a ∣ 1 from ⟨b,by simpa [D,N] using ab.symm⟩)
  subst a
  simpa using ha

def upper4 (T g h : ℕ) : ℤ := ((T:ℤ)-3)^2-8*((g:ℤ)-1)*((h:ℤ)-1)
def lower4 (T g h : ℕ) : ℤ := 4*((h:ℤ)-g)^2-upper4 T g h*T

private theorem product {l m a b g h c d : ℕ}
    (ha : Nat.ModEq m a g) (hb : Nat.ModEq m b h)
    (hx : Nat.ModEq l c a) (hy : Nat.ModEq l d h) :
    ((a:ℤ)-c)*((b:ℤ)-d) ≡ ((g:ℤ)-c)*((h:ℤ)-d) [ZMOD (m:ℤ)*l] := by
  obtain ⟨r,hr⟩ := ha.dvd
  obtain ⟨s,hs⟩ := hb.dvd
  obtain ⟨v,hv⟩ := hx.dvd
  obtain ⟨w,hw⟩ := hy.dvd
  apply Int.modEq_iff_dvd.mpr
  refine ⟨r*w+s*v,?_⟩
  linear_combination ((h:ℤ)-d)*hr+((a:ℤ)-c)*hs+(m:ℤ)*r*hw+(m:ℤ)*s*hv

theorem blocks {l j t g h : ℕ} (hl : Nat.Prime l) (ho : l%2=1)
    (ht : j≤t) (he : g*h=D l t) :
    ∃ a b : ℕ, a*b=D l j ∧ a ∣ g ∧ b ∣ h ∧
      upper4 (base l j) a b ≡ upper4 (base l t) g h [ZMOD (l:ℤ)^(j+2)] ∧
      lower4 (base l j) a b ≡ lower4 (base l t) g h [ZMOD (l:ℤ)^(j+2)] := by
  obtain ⟨a,b,ab,ag,bh,ha,hb⟩ := descend hl ho ht he
  have a1 := one hl ho (show a ∣ D l j from ⟨b,ab.symm⟩)
  have b1 := one hl ho (show b ∣ D l j from ⟨a,by rw [← ab,mul_comm]⟩)
  have g1 := one hl ho (show g ∣ D l t from ⟨h,he.symm⟩)
  have h1 := one hl ho (show h ∣ D l t from ⟨g,by rw [← he,mul_comm]⟩)
  have e (k : ℕ) : Nat.ModEq l 3 (base l k) := by
    simpa [base] using lift_base hl (Nat.zero_le k)
  have ed := lift_base hl ht
  have square := product ed ed (e j) (e t)
  have cross := product ha hb a1 h1
  have sa := product ha ha a1 g1
  have sb := product hb hb b1 h1
  simp only [Nat.cast_one,Nat.cast_ofNat,Nat.cast_pow,← pow_succ] at square cross sa sb
  have upper := square.sub (cross.mul_left 8)
  simp only [← mul_assoc,← pow_two] at upper
  refine ⟨a,b,ab,ag,bh,upper,?_⟩
  have sq : ((b:ℤ)-a)^2 ≡ ((h:ℤ)-g)^2 [ZMOD (l:ℤ)^(j+2)] := by
    convert (sa.add sb).sub (cross.mul_left 2) using 1 <;> ring
  have zero : (l:ℤ) ∣ upper4 (base l j) a b := by
    unfold upper4
    have d := (e j).dvd
    have f := a1.dvd
    push_cast at d f
    exact dvd_sub (dvd_pow d (by decide)) (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right f _) _)
  have shift : upper4 (base l j) a b * base l j ≡ upper4 (base l j) a b * base l t
      [ZMOD (l:ℤ)^(j+2)] := by
    rw [Int.modEq_iff_dvd,← mul_sub,pow_succ,mul_comm ((l:ℤ)^(j+1))]
    exact mul_dvd_mul zero (by simpa using ed.dvd)
  exact (sq.mul_left 4).sub (shift.trans (upper.mul_right _))

end Tower
#check Tower.blocks
#print axioms Tower.blocks
