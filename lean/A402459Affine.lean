import A402459Jacobi

/-! Quadratic denominator, affine numerator. Arithmetic certificates
are checked modulo a bounded period, with no bound on the exponent. -/
namespace Ternary.Jacobi
open scoped NumberTheorySymbols
set_option maxHeartbeats 1500000

structure Conic where
  A : ℤ
  B : ℤ
  D : ℕ

def Conic.num (p : Conic) (z : ℤ) := p.A*z^2+p.B*z+1

structure Choice where
  a : ℤ
  b : ℤ
  c : ℤ
  w : ℕ
  rotation : ℕ

def Choice.f (s : Choice) (z : ℤ) := s.a+s.b*z
def Choice.g (s : Choice) := s.c*s.w
def Choice.N (s : Choice) (p : Conic) : ℤ :=
  if s.b=0 then 1 else (p.D:ℤ)*(p.A*s.a^2-p.B*s.a*s.b+s.b^2)

def Choice.check (s : Choice) (p : Conic) (W z : ℕ) : Bool :=
  let M := p.D * positiveMod s.g
  let Q := s.w * positiveMod (s.N p)
  decide (0 < s.w) && decide (0 ≤ s.b) && decide (0 < s.f 1000) &&
  decide (s.b≠0 ∨ (s.a=1 ∧ s.w=1)) &&
  W%M == 0 && W%Q == 0 && s.f z % s.w == 0 &&
  test s.g (s.N p) ((p.num z % M).toNat/p.D) ((s.f z % Q).toNat/s.w)

theorem conic_congr {p : Conic} {x y m : ℤ} (h : x ≡ y [ZMOD m]) :
    p.num x ≡ p.num y [ZMOD m] :=
  (((Int.ModEq.refl p.A).mul (h.pow 2)).add ((Int.ModEq.refl p.B).mul h)).add (Int.ModEq.refl 1)

theorem line_congr {s : Choice} {x y m : ℤ} (h : x ≡ y [ZMOD m]) :
    s.f x ≡ s.f y [ZMOD m] :=
  (Int.ModEq.refl s.a).add ((Int.ModEq.refl s.b).mul h)

theorem Choice.rem {s : Choice} {p : Conic} {m q z : ℕ}
    (b : s.b≠0 ∨ (s.a=1 ∧ s.w=1))
    (hm : (p.D:ℤ)*m = p.num z) (hq : (s.w:ℤ)*q = s.f z) :
    ((p.D:ℤ)*s.b)^2 * m ≡ s.N p [ZMOD (q:ℤ)] := by
  by_cases hb : s.b=0
  · have u := b.resolve_left (not_not.mpr hb)
    simp [f,hb,u] at hq
    rw [hq]
    simp [Int.ModEq]
  rw [Int.modEq_iff_dvd]
  unfold N
  rw [if_neg hb]
  refine ⟨-(s.w:ℤ)*p.D*(p.A*s.b*z-p.A*s.a+p.B*s.b),?_⟩
  have E : (p.D:ℤ)*m = p.A*(z:ℤ)^2+p.B*z+1 := hm
  have F : (s.w:ℤ)*q = s.a+s.b*z := hq
  calc
    _ = (p.D:ℤ)*(p.A*s.a^2-p.B*s.a*s.b+s.b^2) -
          (p.D:ℤ)*s.b^2*((p.D:ℤ)*m) := by ring
    _ = -((s.w:ℤ)*q)*p.D*(p.A*s.b*z-p.A*s.a+p.B*s.b) := by rw [E,F];ring
    _ = _ := by ring

theorem Choice.exclude {s : Choice} {p : Conic} {W u m z : ℕ}
    (ok : s.check p W u)
    (dp : 0 < p.D) (hm : (p.D:ℤ)*m = p.num z)
    (large : 1000 ≤ z) (cong : z ≡ u [MOD W])
    (witness : ∃ x : ℤ, x^2 ≡ s.c*s.f z [ZMOD (m:ℤ)]) : False := by
  simp only [check,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨⟨⟨⟨wp,bp⟩,hp⟩,b⟩,M⟩,Q⟩,fw⟩,t⟩ := ok
  have Z : (z:ℤ) ≡ (u:ℤ) [ZMOD (W:ℤ)] := by
    unfold Int.ModEq; rw [← Int.natCast_mod,← Int.natCast_mod,cong]
  have C : s.f z ≡ s.f u [ZMOD (↑(s.w * positiveMod (s.N p) : ℕ):ℤ)] :=
    line_congr (Z.of_dvd (by exact_mod_cast Nat.dvd_of_mod_eq_zero Q))
  have Cw : s.f z ≡ s.f u [ZMOD (s.w:ℤ)] :=
    C.of_dvd (by exact_mod_cast dvd_mul_right s.w (positiveMod (s.N p)))
  have fw' : s.f z % s.w = 0 := Eq.trans Cw fw
  obtain ⟨q0,eq⟩ := Int.dvd_of_emod_eq_zero fw'
  have hp' : 0 < s.f z := by
    unfold f at hp ⊢
    linarith [mul_nonneg bp (show 0 ≤ (z:ℤ)-1000 by omega)]
  have qp : 0 ≤ q0 := by
    by_contra! h
    linarith [mul_nonpos_of_nonneg_of_nonpos (Int.natCast_nonneg s.w) h.le]
  let q := q0.toNat
  have hq : (s.w:ℤ)*q = s.f z := by rw [eq,show (q:ℤ)=q0 from Int.toNat_of_nonneg qp]
  have qm := residue wp hq C
  have mm := residue (n:=positiveMod s.g) dp hm
    (conic_congr (p:=p) (Z.of_dvd (by exact_mod_cast Nat.dvd_of_mod_eq_zero M)))
  rw [← mm,← qm] at t
  obtain ⟨mo,qo,neg⟩ := bad t
  obtain ⟨x,hx⟩ := witness
  have R := step mo qo (square hx) (g:=s.g) (by unfold g;rw [← hq,mul_assoc]) (s.rem b hm hq)
  rw [one_mul] at R
  exact not_lt_of_ge R neg

#print axioms Choice.exclude
end Ternary.Jacobi
