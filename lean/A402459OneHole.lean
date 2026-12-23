import A402459Cubic
import A402459OddSix

/-!
An odd-length square with ternary digits in {0,1} cannot have exactly
one interior zero if the digitwise increment is a second square.
-/
namespace Ternary.OneHole
open Ternary.OddSix
set_option maxHeartbeats 1500000
set_option maxRecDepth 4096

abbrev Allowed (e j q : ℕ) := ∃ i : Fin q, (2*i.val^2 + 1 + 2*3^j)%q=3^(e+1)%q

theorem finite : ∀ a b : Fin 12, a.val%2=0 →
    Allowed a b 5 → Allowed a b 16 → Allowed a b 13 → Allowed a b 73 →
    (1+2*3^b.val)%5 ≠ (2*3^(a.val+1))%5 → a.val=0 ∧ b.val=0 := by
  decide +kernel

theorem power {q : ℕ} (h : 3^12%q=1) (a : ℕ) :
    3^a ≡ 3^(a%12) [MOD q] := by
  unfold Nat.ModEq
  calc
    _ = 3^(a%12+12*(a/12))%q := by rw [Nat.mod_add_div]
    _ = _ := by
      rw [pow_add,pow_mul,Nat.mul_mod,Nat.pow_mod (3^12),h,one_pow,
        ← Nat.mul_mod,Nat.mul_one]

theorem pass {q : ℕ} (hq : 0<q) (h : 3^12%q=1) (x e j : ℕ)
    (H : 2*x^2+1+2*3^j=3^(e+1)) : Allowed (e%12) (j%12) q := by
  refine ⟨⟨x%q,Nat.mod_lt _ hq⟩,?_⟩
  have P : x%q ≡ x [MOD q] := by simp [Nat.ModEq]
  change 2*(x%q)^2+1+2*3^(j%12) ≡ 3^(e%12+1) [MOD q]
  calc
    _ ≡ 2*x^2+1+2*3^j [MOD q] :=
      (((Nat.ModEq.refl 2).mul (P.pow 2)).add (Nat.ModEq.refl 1)).add
        ((Nat.ModEq.refl 2).mul (power h j).symm)
    _ = 3^(e+1) := H
    _ ≡ _ [MOD q] := by rw [pow_succ 3 e,pow_succ 3 (e%12)]; exact (power h e).mul (Nat.ModEq.refl 3)

theorem nonzero (x y e j s : ℕ) (H : 2*x^2+1+2*3^j=3^(e+1))
    (K : 2*y^2+1 = 3^s*(2*x^2+3^(e+1))) :
    (1+2*3^(j%12))%5 ≠ (2*3^(e%12+1))%5 := by
  intro E
  have P : 1+2*3^j ≡ 2*3^(e+1) [MOD 5] := by
    calc
      _ ≡ 1+2*3^(j%12) [MOD 5] :=
        (Nat.ModEq.refl 1).add ((Nat.ModEq.refl 2).mul (power (by decide) j))
      _ ≡ 2*3^(e%12+1) [MOD 5] := E
      _ ≡ _ [MOD 5] := by
        rw [pow_succ 3 e,pow_succ 3 (e%12)]
        exact (Nat.ModEq.refl 2).mul ((power (by decide) e).symm.mul (Nat.ModEq.refl 3))
  have V : (2*x^2+3^(e+1))%5=0 := by unfold Nat.ModEq at P;omega
  have W : (2*y^2+1)%5≠0 := by
    rw [Nat.add_mod,Nat.mul_mod,Nat.pow_mod]
    rcases (show y%5=0 ∨ y%5=1 ∨ y%5=2 ∨ y%5=3 ∨ y%5=4 by omega) with h|h|h|h|h <;> rw [h] <;> decide
  apply W
  rw [K,Nat.mul_mod,V,mul_zero,Nat.zero_mod]

/-- The arithmetic statement after removing the s trailing zeros. -/
theorem stripped (x y e j s : ℕ) (p : 0<e) (Ev : Even e)
    (H : 2*x^2+1+2*3^j=3^(e+1))
    (K : 2*y^2+1 = 3^s*(2*x^2+3^(e+1))) : False := by
  have A : e%12%2=0 := by rw [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 12),Nat.even_iff.mp Ev]
  obtain ⟨de,dj⟩ := finite ⟨e%12,by omega⟩ ⟨j%12,by omega⟩ A
    (pass (by decide) (by decide) x e j H) (pass (by decide) (by decide) x e j H)
    (pass (by decide) (by decide) x e j H) (pass (by decide) (by decide) x e j H)
    (nonzero x y e j s H K)
  exact Ternary.Cubic.descent x e j H p (Nat.dvd_of_mod_eq_zero de) (Nat.dvd_of_mod_eq_zero dj)


theorem covered (l : List ℕ) {s n : ℕ} (p : l.Pairwise (· > ·))
    (low : ∀ i ∈ l, s ≤ i) (high : ∀ i ∈ l, i<n) (sn : s ≤ n) :
    s + l.length ≤ n ∧
    (s + l.length = n → 2*val l + 3^s = 3^n) ∧
    (s + l.length + 1 = n →
      ∃ j, s ≤ j ∧ j<n ∧ 2*val l + 3^s + 2*3^j = 3^n) := by
  induction l generalizing n with
  | nil =>
    simp only [List.length_nil,val,Nat.add_zero,mul_zero,zero_add]
    refine ⟨sn,by rintro rfl; rfl,?_⟩
    rintro rfl
    exact ⟨s,le_rfl,by omega,by rw [pow_succ];ring⟩
  | cons i l ih =>
    rw [List.pairwise_cons] at p
    have H := high i (by simp)
    have L := low i (by simp)
    obtain ⟨b,f,m⟩ := ih p.2 (fun t ht => low t (List.mem_cons_of_mem _ ht)) p.1 L
    rw [List.length_cons,val]
    refine ⟨by omega,?_,?_⟩
    · intro r
      have g := f (by omega)
      rw [show n=i+1 by omega,pow_succ]
      omega
    · intro r
      by_cases W : i+1=n
      · obtain ⟨j,l,u,w⟩ := m (by omega)
        refine ⟨j,l,by omega,?_⟩
        rw [← W,pow_succ];omega
      · have g := f (by omega)
        refine ⟨i+1,by omega,by omega,?_⟩
        rw [show n=i+1+1 by omega,pow_succ (3:ℕ) (i+1),pow_succ]
        omega

theorem divisible (l : List ℕ) {s : ℕ} (low : ∀ i ∈ l, s ≤ i) : 3^s ∣ val l := by
  induction l with
  | nil => exact dvd_zero _
  | cons i l ih =>
    exact dvd_add (Nat.pow_dvd_pow _ (low i (by simp)))
      (ih fun t ht => low t (List.mem_cons_of_mem _ ht))

theorem remove (x y s n j : ℕ) (sn : s+1<n) (sj : s≤j) (es : Even s)
    (od : Odd n) (div : 3^s ∣ x^2)
    (H : 2*x^2 + 3^s + 2*3^j = 3^n)
    (K : 2*y^2 + 1 = 2*x^2 + 3^n) : False := by
  obtain ⟨b,hb⟩ := es
  have B : 3^s=(3^b)^2 := by rw [hb,pow_add,pow_two]
  rw [B] at div
  obtain ⟨u,rfl⟩ := (Nat.pow_dvd_pow_iff (by decide : 2≠0)).mp div
  let e := n-s-1
  let i := j-s
  have EN : n=s+(e+1) := by unfold e;omega
  have IJ : j=s+i := by unfold i;omega
  have E : Even e := by rw [Nat.odd_iff] at od;rw [Nat.even_iff];omega
  rw [mul_pow,← B,EN,pow_add,IJ,pow_add] at H
  rw [mul_pow,← B,EN,pow_add] at K
  apply stripped u y e i s (by omega) E
  · apply Nat.eq_of_mul_eq_mul_left (show 0<3^s by positivity)
    linarith
  · linarith

/-- The gap between the total length and the sum of trailing zeros
and digits equal to one is the number of interior zeros. -/
theorem three_holes (m : ℕ) (positive : 0 < m) (firstSq : IsSquare m)
    (digits : 2 ∉ Nat.digits 3 m)
    (secondSq : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    ∃ s, (places (Nat.digits 3 m)).getLast? = some s ∧ Even s ∧ 2 ≤ s ∧
      s + (Nat.digits 3 m).count 1 + 3 ≤ (Nat.digits 3 m).length := by
  obtain ⟨_,_,p,r⟩ := restrictions m positive firstSq digits secondSq oddLength
  obtain ⟨x,first⟩ := firstSq
  obtain ⟨y,second⟩ := secondSq
  obtain ⟨e,tail,len,top⟩ := places_top m positive digits
  have P := places_strict (Nat.digits 3 m)
  have V := places_val _ (clean_digits m digits)
  have C := places_count (Nat.digits 3 m)
  have B := places_bottom x (by
    by_contra! h
    rw [show x = 0 by omega] at first
    omega)
  have S := shift_twice (Nat.digits 3 m)
  rw [pow_two, ← first] at B
  rw [Nat.ofDigits_digits] at V
  have V' : val (places (Nat.digits 3 m)) = x^2 := V.trans (first.trans (pow_two x).symm)
  rw [second,Nat.ofDigits_digits,← pow_two] at S
  have S' : 2*y^2 + 1 = 2*x^2 + 3^(Nat.digits 3 m).length := by
    conv_rhs => lhs; rhs; rw [pow_two,← first]
    exact S
  obtain ⟨s,Es,R⟩ := B
  have D3 := three_divides_square x y e (by rwa [len] at S')
  rw [pow_two,← first] at D3
  have s0 := positive_bottom m s positive D3 R
  have low : ∀ i ∈ places (Nat.digits 3 m), s ≤ i := by
    obtain ⟨l,H⟩ := List.getLast?_eq_some_iff.mp R
    rw [H] at P ⊢
    rw [List.pairwise_append] at P
    intro i hi
    rcases List.mem_append.mp hi with a|a
    · exact Nat.le_of_lt (P.2.2 i a s (by simp))
    · simp [List.mem_singleton.mp a]
  have high : ∀ i ∈ places (Nat.digits 3 m), i < (Nat.digits 3 m).length := by
    rw [top] at P ⊢
    rw [List.pairwise_cons] at P
    intro i hi
    rcases List.mem_cons.mp hi with t|t
    · omega
    have := P.1 i t
    omega
  have sn : s ≤ (Nat.digits 3 m).length := by
    have := low e (by rw [top];simp)
    omega
  obtain ⟨b,_,h⟩ := covered _ P low high sn
  have d := divisible _ low
  rw [V'] at d
  rw [C,V'] at h
  rw [C] at b
  refine ⟨s,R,Es,?_,?_⟩
  · rw [Nat.even_iff] at Es
    omega
  by_contra q
  have eq : s + (Nat.digits 3 m).count 1 + 1 = (Nat.digits 3 m).length := by
    rw [Nat.odd_iff] at oddLength
    rw [Nat.even_iff] at p Es
    omega
  obtain ⟨j,sj,_,hj⟩ := h eq
  exact remove x y s _ j (by omega) sj Es oddLength d hj S'

#print axioms stripped
#print axioms three_holes
end Ternary.OneHole
