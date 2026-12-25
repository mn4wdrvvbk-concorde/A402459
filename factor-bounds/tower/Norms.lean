import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace TowerNorms

theorem coupled (c c' d d' Z D F : ℤ)
    (hc : 2*c*c'=Z-1) (hd : 4*d*d'=Z+1) :
    2*(2*(F^2*c*d + D^2*c'*d' - Z*D*F)^2 - (D*F)^2) =
    -((F*c)^2-4*(F*c)*(D*d')+2*(D*d')^2) *
       ((2*F*d)^2 - 2*(D*c' - 2*F*d)^2) := by
  have hz : Z=c*c'+2*d*d' := by linarith
  have hw : 2*d*d'-c*c'=1 := by linarith
  rw [hz]
  calc
    _ = 2*(2*(F^2*c*d + D^2*c'*d' - (c*c'+2*d*d')*D*F)^2 -
          ((2*d*d'-c*c')*(D*F))^2) := by rw [hw,one_mul]
    _ = _ := by ring

theorem residues (u G b v R S : ℤ)
    (hv : 4*G*v+b ≡ 0 [ZMOD 81])
    (hs : 2*S=b^2-2*(v-b)^2)
    (hr : R*S=2*u^2-1)
    (cases :
       (u ≡ 142 [ZMOD 81] ∧ G ≡ 196 [ZMOD 81] ∧ b ≡ 14 [ZMOD 81]) ∨
       (u ≡ 142 [ZMOD 81] ∧ G ≡ 196 [ZMOD 81] ∧ b ≡ 41 [ZMOD 81]) ∨
       (u ≡ 412 [ZMOD 81] ∧ G ≡ 241 [ZMOD 81] ∧ b ≡ 23 [ZMOD 81])) :
    (R%81=55 ∧ S%81=16) ∨ (R%81=28 ∧ S%81=43) ∨ (R%81=55 ∧ S%81=43) := by
  rcases cases with ⟨hu,hg,hb⟩|⟨hu,hg,hb⟩|⟨hu,hg,hb⟩
  all_goals
    have H := ((((hg.mul_left 4).mul_right v).add hb).symm.trans hv)
    unfold Int.ModEq at H
  · have V : v ≡ 13 [ZMOD 81] := by unfold Int.ModEq; omega
    have A := (hb.pow 2).sub (((V.sub hb).pow 2).mul_left 2)
    rw [← hs] at A
    have B : S ≡ 16 [ZMOD 81] := by unfold Int.ModEq at A ⊢; omega
    have C := B.mul_left R
    rw [hr] at C
    have E := C.symm.trans (((hu.pow 2).mul_left 2).sub_right 1)
    unfold Int.ModEq at B E
    omega
  · have V : v ≡ 67 [ZMOD 81] := by unfold Int.ModEq; omega
    have A := (hb.pow 2).sub (((V.sub hb).pow 2).mul_left 2)
    rw [← hs] at A
    have B : S ≡ 43 [ZMOD 81] := by unfold Int.ModEq at A ⊢; omega
    have C := B.mul_left R
    rw [hr] at C
    have E := C.symm.trans (((hu.pow 2).mul_left 2).sub_right 1)
    unfold Int.ModEq at B E
    omega
  · have V : v ≡ 13 [ZMOD 81] := by unfold Int.ModEq; omega
    have A := (hb.pow 2).sub (((V.sub hb).pow 2).mul_left 2)
    rw [← hs] at A
    have B : S ≡ 43 [ZMOD 81] := by unfold Int.ModEq at A ⊢; omega
    have C := B.mul_left R
    rw [hr] at C
    have E := C.symm.trans (((hu.pow 2).mul_left 2).sub_right 1)
    unfold Int.ModEq at B E
    omega
theorem nontrivial {R S : ℤ} (hr : 0 < R) (hs : 0 < S)
    (hr8 : R%8=1) (hs8 : S%8=1)
    (h : (R%81=55 ∧ S%81=16) ∨ (R%81=28 ∧ S%81=43) ∨
         (R%81=55 ∧ S%81=43)) :
    217 ≤ R ∧ 97 ≤ S ∧ (S%81=43 → 529 ≤ S) := by
  rcases h with A|B|C <;> omega
end TowerNorms
#print axioms TowerNorms.coupled
#print axioms TowerNorms.residues
#print axioms TowerNorms.nontrivial
