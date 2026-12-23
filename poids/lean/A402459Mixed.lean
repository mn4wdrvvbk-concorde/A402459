import A402459Bridge

/-!
# A402459 — the two simultaneous leading directions

Ten terms. A signed exponent t is coded as R=t+18.
The 2-adic and 3-adic leading deviations are extracted simultaneously.
This file certifies the reductions only, not the coverage computation.
-/

namespace Ternary.Mixed

open Ternary.OddSix Ternary.Directions

def core : ℕ := 5^5 * 7^4
def period : ℕ := 2^11 * 3^6 * core

theorem period_value : period = 11202105600000 := by decide

theorem peel_two {ι : Type} (q : ι) (T : ι → ℕ) (hq : 0 < T q) :
    ∃ (j : ℕ) (v : ι → ℕ), (∀ i, T i = 2^j * v i) ∧ (∃ i, v i % 2 ≠ 0) := by
  generalize he : T q = m at *
  induction m using Nat.strong_induction_on generalizing T with
  | h m ih =>
    by_cases h : ∃ i, T i % 2 ≠ 0
    · exact ⟨0,T,by simp,h⟩
    push Not at h
    let u : ι → ℕ := fun i => T i/2
    have hu : ∀ i, T i = 2*u i := by
      intro i
      have := h i
      dsimp [u]; omega
    obtain ⟨j,v,p,z⟩ := ih (m/2) (Nat.div_lt_self hq (by decide)) u
      (by have := hu q; omega) (by have := hu q; omega)
    exact ⟨j+1,v,fun i => by rw [hu i,p i,pow_succ',mul_assoc],z⟩

structure Mix {ι : Type} (E R b : ι → ℕ) (l m : ℕ) : Prop where
  size2 : 11 ≤ l
  size3 : 6 ≤ m
  decomposition : ∀ i, E i + 18 = R i + 2^l * 3^m * b i
  multiple : ∀ i, core ∣ b i
  odd : ∃ i, b i % 2 ≠ 0
  notThree : ∃ j, b j % 3 ≠ 0

theorem dual {ι : Type} (q : ι) {E R : ι → ℕ}
    (res : ∀ i, (E i + 18) % period = R i) (strict : R q < E q + 18) :
    ∃ (l m : ℕ) (b : ι → ℕ), Mix E R b l m := by
  let T (i : ι) := (E i + 18) / period
  have P (i : ι) : E i + 18 = R i + period*T i := by
    rw [← res i]
    exact (Nat.mod_add_div _ _).symm
  have hq : 0 < T q := by
    by_contra! h
    have g := P q
    rw [show T q = 0 by omega, mul_zero] at g
    omega
  obtain ⟨j,v,u,t,z⟩ := peel_two q T hq
  have vq : 0 < v q := by
    by_contra! h
    have H := u q
    rw [show v q = 0 by omega, mul_zero] at H
    omega
  obtain ⟨a,w,r,i,h⟩ := peel q v vq
  refine ⟨j+11,a+6,fun i => core*w i,by omega,by omega,?_,
    fun i => dvd_mul_right _ _, ⟨t,?_⟩, ⟨i,?_⟩⟩
  · intro l
    rw [P l,u l,r l,period,pow_add,pow_add]
    ring
  · have Z : w t % 2 ≠ 0 := by
      intro Z
      rw [r t,Nat.mul_mod,Z,mul_zero,Nat.zero_mod] at z
      contradiction
    rw [Nat.mul_mod, show core%2=1 by decide,one_mul,Nat.mod_mod]
    exact Z
  · rw [Nat.mul_mod, show core%3=2 by decide]
    omega

inductive Branch where
  | two
  | three
  | mixed
  deriving DecidableEq

def orders : Branch → ℕ
  | .two => 4
  | .three => 9
  | .mixed => 36

def multiplier : Branch → ℕ
  | .two => 3^6*core
  | .three => 2^11*core
  | .mixed => core

def smallFactor (l m : ℕ) : Branch → ℕ
  | .two => 3^m
  | .three => 2^l
  | .mixed => 1

def bigFactor (l m : ℕ) : Branch → ℕ
  | .two => 2^l
  | .three => 3^m
  | .mixed => 2^l*3^m

theorem product (l m : ℕ) (u : Branch) :
    bigFactor l m u * smallFactor l m u = 2^l*3^m := by
  cases u <;> simp [bigFactor,smallFactor,mul_comm]

theorem divides_small {ι : Type} {E R b : ι → ℕ} {l m : ℕ}
    (H : Mix E R b l m) (u : Branch) (k : ℕ)
    (hk : k ∣ multiplier u) (i : ι) : k ∣ smallFactor l m u * b i := by
  apply Nat.dvd_trans hk
  cases u with
  | two => exact Nat.mul_dvd_mul (pow_dvd_pow _ H.size3) (H.multiple i)
  | three => exact Nat.mul_dvd_mul (pow_dvd_pow _ H.size2) (H.multiple i)
  | mixed => simpa [multiplier,smallFactor] using H.multiple i

theorem k_mod (u : Branch) (k : ℕ) (hk : k ∣ multiplier u) :
    k^6 % orders u = 1 := by
  rw [Nat.pow_mod]
  have h2 (g : 2 ∣ orders u) (j : u ≠ .three) : k % orders u % 2 ≠ 0 := by
    rw [Nat.mod_mod_of_dvd k g]
    intro H
    have := Nat.dvd_trans (Nat.dvd_of_mod_eq_zero H) hk
    cases u <;> contradiction
  have h3 (g : 3 ∣ orders u) (j : u ≠ .two) : k % orders u % 3 ≠ 0 := by
    rw [Nat.mod_mod_of_dvd k g]
    intro H
    have := Nat.dvd_trans (Nat.dvd_of_mod_eq_zero H) hk
    cases u <;> contradiction
  cases u with
  | two =>
    have t : ∀ a ∈ List.range 4, a%2 ≠ 0 → a^6%4=1 := by decide
    exact t _ (List.mem_range.mpr (Nat.mod_lt k (by decide))) (h2 (by decide) (by decide))
  | three =>
    have t : ∀ a ∈ List.range 9, a%3 ≠ 0 → a^6%9=1 := by decide
    exact t _ (List.mem_range.mpr (Nat.mod_lt k (by decide))) (h3 (by decide) (by decide))
  | mixed =>
    have t : ∀ a ∈ List.range 36, a%2 ≠ 0 → a%3 ≠ 0 → a^6%36=1 := by decide
    exact t _ (List.mem_range.mpr (Nat.mod_lt k (by decide))) (h2 (by decide) (by decide))
      (h3 (by decide) (by decide))

theorem inverse {u : Branch} {n k : ℕ}
    (hn : 1 < n) (nd : n ∣ orders u) (hk : k ∣ multiplier u) :
    k^6%n = 1 := by
  rw [← Nat.mod_mod_of_dvd _ nd, k_mod _ _ hk,Nat.mod_eq_of_lt hn]

theorem index {u : Branch} {n k : ℕ} (hn : 1 < n) (nd : n ∣ orders u)
    (hk : k ∣ multiplier u) (x : ℕ) (d : k ∣ x) :
    correctedIndex n k x = x/k%n := by
  have E : k^5*x = k^6*(x/k) := by
    calc
      _ = k^5 * (x/k * k) := by rw [Nat.div_mul_cancel d]
      _ = _ := by ring
  unfold correctedIndex
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, E, Nat.mul_mod, inverse hn nd hk,
    one_mul, Nat.mod_mod]

def base (l m k : ℕ) (u : Branch) : ℤ := 3^(k*bigFactor l m u)

structure Test (l m : ℕ) (u : Branch) (n k : ℕ) (Y N : ℤ) : Prop where
  order : 1 < n
  divides : n ∣ orders u
  scale : k ∣ multiplier u
  sign : Y = base l m k u ∨ (u = .three ∧ Odd k ∧ Y = -base l m k u)
  cycle : Y^n%N = 1%N

def coord (l m : ℕ) (u : Branch) (a : ℕ) := smallFactor l m u * a

theorem test_pow {ι : Type} {E R b : ι → ℕ} {l m : ℕ}
    (H : Mix E R b l m)
    {u : Branch} {n k : ℕ} {Y N : ℤ} (T : Test l m u n k Y N) (i : ι) :
    (3:ℤ)^(E i + 18) = 3^(R i) * Y^(coord l m u (b i)/k) := by
  have d := divides_small H u k T.scale i
  have S : Y^(coord l m u (b i)/k) = (base l m k u)^(coord l m u (b i)/k) := by
    rcases T.sign with h|⟨rfl,O,h⟩
    · rw [h]
    · rw [h]
      have E2 : 2 ∣ smallFactor l m .three * b i :=
        dvd_mul_of_dvd_left (dvd_pow_self _ (show l ≠ 0 by have := H.size2; omega)) _
      have Q : (smallFactor l m .three * b i)/k*k%2=0 := by
        rw [Nat.div_mul_cancel d]
        exact Nat.mod_eq_zero_of_dvd E2
      rw [Nat.mul_mod,Nat.odd_iff.mp O,mul_one,Nat.mod_mod] at Q
      exact (Nat.even_iff.mpr Q).neg_pow _
  rw [S,base,← pow_mul,H.decomposition i,pow_add]
  unfold coord
  rw [Nat.mul_comm k,Nat.mul_assoc (bigFactor l m u),Nat.mul_comm k,Nat.div_mul_cancel d,
    ← Nat.mul_assoc (bigFactor l m u),product]

theorem test_squares {ι : Type} {I : List ι} {q : ι} {E R b : ι → ℕ} {l m x y : ℕ}
    (roots : Roots I q E x y) (H : Mix E R b l m)
    {u : Branch} {n k : ℕ} {Y N : ℤ} (T : Test l m u n k Y N) :
    SquareMod (P I R (fun i => coord l m u (b i%36)) n k Y) N ∧
    SquareMod (Q 9 I q R (fun i => coord l m u (b i%36)) n k Y) N := by
  have E36 : n ∣ 36 := Nat.dvd_trans T.divides (by cases u <;> decide)
  have R0 (i : ι) : correctedIndex n k (coord l m u (b i%36)) =
      coord l m u (b i)/k%n := by
    unfold coord
    rw [← index T.order T.divides T.scale _ (divides_small H u k T.scale i)]
    unfold correctedIndex
    rw [Nat.mul_mod (smallFactor _ _ _) (b i%36), Nat.mod_mod_of_dvd _ E36, ← Nat.mul_mod]
  have F (i : ι) : term R (fun j => coord l m u (b j%36)) n k Y i%N =
      (3:ℤ)^(E i+2*9)%N := by
    unfold term
    rw [R0]
    change _ = (3:ℤ)^(E i+18)%N
    rw [test_pow H T i]
    exact mul_congr rfl (cyclic_exp T.cycle _).symm
  obtain ⟨U,V⟩ := squares_of_terms roots F
  exact ⟨⟨_,U⟩,⟨_,V⟩⟩

#print axioms dual
#print axioms test_squares

/-- The order-12 formula, with 3^m ≡ (-1)^m mod 4 and 2^l ≡ (-1)^l mod 3.
    u and v are the separately normalized directions. -/
theorem crt12 (b l m : ℕ) :
    (9*3^m*(3^m*b%4) + 4*2^l*(2^l*b%3))%12 = b%12 := by
  have H (a p j : ℕ) (g : a^2%p = 1) : a^j*(a^j*b%p)%p = b%p := by
    rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc, ← pow_two, ← pow_mul,
        Nat.mul_comm j 2, pow_mul, Nat.mul_mod, Nat.pow_mod, g, one_pow, ← Nat.mul_mod,
        one_mul]
  have U := H 3 4 m (by decide)
  have V := H 2 3 l (by decide)
  rw [Nat.mul_assoc 9, Nat.mul_assoc 4]
  omega

/-- A common coordinate for orders 6, 12 and 18, retaining both residues. -/
theorem crt36 (b l m : ℕ) :
    (9*3^m*(3^m*b%4) + 28*(2^l)^5*(2^l*b%9))%36 = b%36 := by
  have U : 3^m*(3^m*b%4)%4 = b%4 := by
    rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc, ← pow_two, ← pow_mul,
        Nat.mul_comm m 2, pow_mul, Nat.mul_mod, Nat.pow_mod, show (3:ℕ)^2%4=1 by decide,
        one_pow, ← Nat.mul_mod,one_mul]
  have V : (2^l)^5*(2^l*b%9)%9 = b%9 := by
    rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc, ← pow_succ, ← pow_mul,
        Nat.mul_comm l, pow_mul, Nat.mul_mod, Nat.pow_mod, show (2:ℕ)^6%9=1 by decide,
        one_pow, ← Nat.mul_mod,one_mul]
  rw [Nat.mul_assoc 9, Nat.mul_assoc 28]
  omega

theorem cycle_minus {N Y : ℤ} {r : ℕ} (H : N ∣ Y^r + 1) :
    Y^(2*r)%N = 1%N := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  apply Int.emod_eq_zero_of_dvd
  rw [Nat.mul_comm, pow_mul, show (Y^r)^2-1 = (Y^r+1)*(Y^r-1) by ring]
  exact dvd_mul_of_dvd_left H _

theorem cycle_mixed {N Y : ℤ} {r : ℕ} (H : N ∣ (Y^r)^2-Y^r+1) :
    Y^(6*r)%N = 1%N := by
  rw [show 6*r=2*(3*r) by ring]
  apply cycle_minus
  rw [Nat.mul_comm 3 r,pow_mul,show (Y^r)^3+1 = ((Y^r)^2-Y^r+1)*(Y^r+1) by ring]
  exact dvd_mul_of_dvd_left H _

/-- Coverage depends on both exponents l,m. There is no assumption that the
    two separate first deviations have different supports. -/
def CombinedCoverage {ι : Type} (I : List ι) (q : ι) (R : ι → ℕ) : Prop :=
  ∀ (v : ι → ℕ), (∀ i, v i < 36) → (∃ i, v i % 2 ≠ 0) → (∃ i, v i % 3 ≠ 0) →
  ∀ l m : ℕ, 11 ≤ l → 6 ≤ m →
    ∃ (u : Branch) (n k : ℕ) (Y N : ℤ), Test l m u n k Y N ∧
      ¬ (SquareMod (P I R (fun i => coord l m u (v i)) n k Y) N ∧
         SquareMod (Q 9 I q R (fun i => coord l m u (v i)) n k Y) N)

theorem covered_excludes {ι : Type} {x y : ℕ} {I : List ι} {q : ι} {E R : ι → ℕ}
    (roots : Roots I q E x y)
    (res : ∀ i, (E i + 18) % period = R i) (strict : R q < E q + 18)
    (cover : CombinedCoverage I q R) : False := by
  obtain ⟨l,m,b,H⟩ := dual q res strict
  obtain ⟨i,U⟩ := H.odd
  obtain ⟨j,V⟩ := H.notThree
  have U' : b i%36%2 ≠ 0 := by rwa [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 36)]
  have V' : b j%36%3 ≠ 0 := by rwa [Nat.mod_mod_of_dvd _ (by decide : 3 ∣ 36)]
  obtain ⟨u,n,k,Y,N,T,no⟩ := cover (fun i => b i%36)
    (fun i => Nat.mod_lt _ (by decide)) ⟨i,U'⟩ ⟨j,V'⟩ l m H.size2 H.size3
  exact no (test_squares roots H T)

/-- Representatives from ten_sieve/families.txt, translated by +18. -/
def rows10 : List (List ℕ) :=
  [[18, 14, 15, 15, 17, 17, 19, 19, 19, 20],
   [18, 13, 13, 13, 15, 15, 17, 17, 20, 20],
   [18, 14, 14, 14, 14, 15, 17, 17, 20, 20],
   [18, 14, 15, 15, 16, 16, 16, 17, 20, 20],
   [18, 13, 13, 13, 14, 14, 15, 15, 17, 17],
   [18, 14, 14, 14, 14, 14, 14, 15, 17, 17],
   [18, 14, 14, 14, 15, 15, 16, 16, 16, 17],
   [18, 15, 15, 15, 15, 15, 15, 16, 16, 17],
   [18, 15, 15, 15, 16, 16, 16, 16, 16, 16],
   [20, 18, 18, 18, 18, 18, 18, 19, 20, 20],
   [20, 14, 15, 16, 16, 18, 18, 18, 18, 18],
   [20, 18, 18, 18, 19, 19, 19, 19, 19, 20],
   [20, 17, 17, 17, 18, 18, 19, 19, 20, 20],
   [20, 13, 13, 13, 15, 16, 16, 18, 18, 19],
   [20, 14, 14, 14, 14, 16, 16, 18, 18, 19],
   [20, 14, 15, 15, 15, 15, 16, 18, 18, 19],
   [20, 16, 17, 17, 18, 19, 20, 21, 22, 23],
   [20, 14, 15, 16, 16, 17, 17, 17, 18, 19],
   [22, 16, 17, 18, 18, 18, 19, 20, 20, 23],
   [22, 16, 18, 18, 19, 19, 20, 20, 21, 22],
   [22, 14, 16, 18, 18, 19, 20, 21, 22, 25],
   [22, 16, 17, 19, 19, 19, 19, 19, 20, 23],
   [22, 19, 19, 19, 21, 22, 23, 23, 24, 25],
   [22, 16, 17, 19, 19, 20, 20, 22, 22, 22],
   [22, 15, 15, 15, 17, 19, 19, 20, 20, 23],
   [22, 16, 16, 16, 16, 19, 19, 20, 20, 23],
   [22, 20, 20, 20, 20, 22, 23, 23, 24, 25],
   [22, 20, 21, 21, 21, 21, 23, 23, 24, 25],
   [22, 20, 21, 22, 22, 22, 22, 23, 24, 25],
   [22, 20, 21, 22, 23, 23, 23, 23, 23, 25],
   [22, 20, 21, 22, 23, 23, 24, 24, 24, 24],
   [24, 14, 15, 16, 16, 17, 17, 18, 23, 25],
   [26, 20, 21, 22, 23, 23, 26, 26, 28, 28],
   [28, 20, 22, 22, 25, 28, 29, 29, 31, 31],
   [32, 28, 30, 33, 34, 35, 36, 37, 39, 41],
   [0, 3, 6, 6, 7, 7, 11, 12, 15, 18],
   [12, 14, 15, 16, 16, 18, 18, 18, 18, 18],
   [12, 13, 13, 13, 15, 16, 16, 18, 18, 19],
   [12, 14, 14, 14, 14, 16, 16, 18, 18, 19],
   [12, 14, 15, 15, 15, 15, 16, 18, 18, 19],
   [12, 14, 15, 16, 16, 17, 17, 17, 18, 19],
   [12, 8, 10, 13, 14, 15, 16, 17, 19, 21],
   [12, 10, 13, 13, 14, 15, 16, 16, 17, 19],
   [12, 13, 14, 14, 15, 15, 17, 20, 20, 21],
   [12, 10, 11, 12, 13, 14, 15, 16, 17, 17],
   [12, 13, 13, 14, 14, 15, 15, 16, 16, 17],
   [14, 15, 16, 16, 17, 17, 18, 18, 18, 18],
   [14, 10, 11, 12, 12, 15, 16, 17, 18, 18],
   [14, 14, 14, 14, 16, 16, 17, 17, 18, 19],
   [14, 15, 15, 15, 15, 16, 17, 17, 18, 19],
   [14, 15, 16, 16, 16, 16, 16, 17, 18, 19],
   [14, 15, 16, 16, 17, 17, 17, 17, 17, 19],
   [14, 11, 11, 11, 13, 14, 15, 15, 16, 17],
   [14, 12, 12, 12, 12, 14, 15, 15, 16, 17],
   [14, 12, 13, 13, 13, 13, 15, 15, 16, 17],
   [14, 12, 13, 14, 14, 14, 14, 15, 16, 17],
   [14, 12, 13, 14, 15, 15, 15, 15, 15, 17],
   [14, 12, 13, 14, 15, 15, 16, 16, 16, 16],
   [14, 13, 13, 13, 14, 14, 15, 15, 17, 17],
   [14, 14, 14, 14, 14, 14, 14, 15, 17, 17],
   [14, 14, 14, 14, 15, 15, 16, 16, 16, 17],
   [14, 15, 15, 15, 15, 15, 15, 16, 16, 17],
   [14, 15, 15, 15, 16, 16, 16, 16, 16, 16],
   [16, 13, 13, 13, 15, 15, 16, 16, 18, 18],
   [16, 14, 14, 14, 14, 15, 16, 16, 18, 18],
   [16, 14, 15, 15, 15, 15, 15, 16, 18, 18],
   [16, 14, 15, 15, 16, 16, 17, 17, 17, 18],
   [16, 13, 13, 13, 14, 14, 15, 15, 16, 16],
   [16, 14, 14, 14, 14, 14, 14, 15, 16, 16],
   [16, 14, 14, 14, 15, 15, 15, 15, 15, 16]]

def shift (i : ℕ) := (i+18)%period

def Sieve10 : Prop :=
  ∀ (x y e : ℕ) (l : List ℕ), l.length+1 = 10 →
    14 < e → Even e → (∃ i ∈ l, Even i) → (∀ i ∈ l, i < e) →
    x^2 = val (e::l) → 2*y^2 + 1 = 2*x^2 + 3^(e+1) →
    ∃ l', l.Perm l' ∧ (e::l').map shift ∈ rows10

def Coverage10 : Prop :=
  ∀ (n : ℕ) (R : Fin (n+1) → ℕ), List.ofFn R ∈ rows10 →
    CombinedCoverage (List.ofFn (fun i : Fin (n+1) => i)) 0 R

theorem ordered_exclusion {x y e : ℕ} {l : List ℕ} (cover : Coverage10)
    (input : (e::l).map shift ∈ rows10) (lead : 14 < e)
    (first : x^2 = val (e::l)) (second : 2*y^2 + 1 = 2*x^2 + 3^(e+1)) :
    False := by
  let E : Fin (l.length+1) → ℕ := fun i => (e::l)[i.val]
  let R : Fin (l.length+1) → ℕ := fun i => shift (E i)
  have get : List.ofFn E = e::l := List.ofFn_getElem (xs := e::l)
  have re : List.ofFn R = (e::l).map shift := by
    conv => rhs; rw [← get,List.map_ofFn]
    rfl
  have r : Roots (List.ofFn (fun i : Fin (l.length+1) => i)) 0 E x y := by
    constructor
    · unfold total
      rw [List.map_ofFn]
      change (List.ofFn ((fun z : ℕ => (3:ℤ)^z) ∘ E)).sum = _
      rw [← List.map_ofFn,get,Bridge.total_val,← first]
      push_cast; rfl
    · exact second
  have M : R 0 < E 0 + 18 := by
    have H := Bridge.row_bound rows10 32 (by decide) (shift e) (l.map shift) input
    change shift e < e + 18
    omega
  exact covered_excludes r (fun _ => rfl) M (cover _ R (by rwa [re]))

/-- Conditional only: this statement does not assert that every direction at
    weight ten has actually been eliminated. -/
theorem at_least_twelve (sieve : Sieve10) (cover : Coverage10)
    (m : ℕ) (positive : 0 < m) (first : IsSquare m) (digits : 2 ∉ Nat.digits 3 m)
    (second : IsSquare (Nat.ofDigits (3 : ℕ) ((Nat.digits 3 m).map (fun d => d + 1))))
    (oddLength : Odd (Nat.digits 3 m).length) :
    12 ≤ (Nat.digits 3 m).count 1 := by
  by_contra! h
  obtain ⟨x,hx⟩ := first
  obtain ⟨y,hy⟩ := second
  obtain ⟨e,l,_,len,lead,ev,oth,lt,F,S⟩ := to_n m x y 10 positive hx digits hy oddLength h
    (by decide) (by decide)
  obtain ⟨l',p,u⟩ := sieve _ _ _ l len lead ev oth lt F S
  rw [Bridge.val_perm (p.cons e)] at F
  exact ordered_exclusion cover u lead F S

#print axioms crt12
#print axioms crt36
#print axioms at_least_twelve
end Ternary.Mixed
