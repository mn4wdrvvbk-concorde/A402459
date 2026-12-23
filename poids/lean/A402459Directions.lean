import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# A402459 — the first nonzero ternary direction

This file formalizes the arithmetic between the residue sieve and the
cyclotomic obstruction. It treats any finite number of terms.
Instead of signed representatives t, all representatives are translated
by 2s, using s = 2 for six terms and s = 3 for eight terms.
The inputs about the output of the sieve and the symbol tests are explicit
hypotheses; neither finite computation nor Hilbert reciprocity is assumed
as a Lean axiom.
-/

namespace Ternary.Directions

def A : ℕ := 8 * 5^5 * 7^4 * 11^3
def B : ℕ := 11*A
def D : ℕ := 120*(5*7*11)^4

theorem D_eq : D = 3*B := by decide
theorem B_res : B%3 = 1 := by decide
theorem B_even : B%2 = 0 := by decide

/-- All indices are treated simultaneously. Dividing by 3 terminates because
    the coordinate q is positive and strictly decreases in each step. -/
theorem peel {ι : Type} (q : ι) (T : ι → ℕ) (hq : 0 < T q) :
    ∃ (j : ℕ) (v : ι → ℕ), (∀ i, T i = 3^j * v i) ∧ (∃ i, v i % 3 ≠ 0) := by
  generalize he : T q = m at *
  induction m using Nat.strong_induction_on generalizing T with
  | h m ih =>
    by_cases h : ∃ i, T i % 3 ≠ 0
    · exact ⟨0,T,by simp,h⟩
    push Not at h
    let u : ι → ℕ := fun i => T i/3
    have hu : ∀ i, T i = 3*u i := by
      intro i
      have := h i
      dsimp [u]; omega
    obtain ⟨j,v,p,z⟩ := ih (m/3) (Nat.div_lt_self hq (by decide)) u
      (by have := hu q; omega) (by have := hu q; omega)
    exact ⟨j+1,v,fun i => by rw [hu i,p i,pow_succ',mul_assoc],z⟩

/-- R_i = t_i + 2s, and E_i denotes an actual exponent. -/
structure Match {ι : Type} (s : ℕ) (q : ι) (E R : ι → ℕ) : Prop where
  range : ∀ i, R i < D
  residues : ∀ i, (E i + 2*s) % D = R i
  strict : R q < E q + 2*s

structure Direction {ι : Type} (s : ℕ) (E R b : ι → ℕ) (m : ℕ) : Prop where
  pos : 1 ≤ m
  decomposition : ∀ i, E i + 2*s = R i + 3^m * b i
  multiple : ∀ i, B ∣ b i
  nonzero : ∃ i, b i % 3 ≠ 0

theorem first_direction {ι : Type} {s : ℕ} {q : ι} {E R : ι → ℕ}
    (H : Match s q E R) : ∃ (m : ℕ) (b : ι → ℕ), Direction s E R b m := by
  let T (i : ι) := (E i + 2*s) / D
  have P (i : ι) : E i + 2*s = R i + D*T i := by
    rw [← H.residues i]
    exact (Nat.mod_add_div _ _).symm
  have hq : 0 < T q := by
    by_contra! h
    have g := P q
    rw [show T q = 0 by omega, mul_zero] at g
    have := H.strict; omega
  obtain ⟨j,v,u,t,z⟩ := peel q T hq
  refine ⟨j+1, fun i => B*v i, Nat.succ_pos _, ?_, fun i => dvd_mul_right _ _, t, ?_⟩
  · intro i
    rw [P i, u i, D_eq, pow_succ']; ring
  · rw [Nat.mul_mod, B_res, one_mul,Nat.mod_mod]
    exact z

theorem k_ne_three (k : ℕ) (h : k ∣ A) : k % 3 ≠ 0 := by
  intro hk
  have a : 3 ∣ A := Nat.dvd_trans (Nat.dvd_of_mod_eq_zero hk) h
  exact (by decide : ¬3 ∣ A) a

theorem k_pos (k : ℕ) (h : k ∣ A) : 0 < k := by
  have := k_ne_three k h
  omega

theorem k_multiple (k z : ℕ) (h : k ∣ A) (d : B ∣ z) : k ∣ z :=
  Nat.dvd_trans (Nat.dvd_trans h (dvd_mul_left A 11)) d

theorem quotient_even (k z : ℕ) (h : k ∣ A) (d : B ∣ z) (hk : Odd k) :
    Even (z/k) := by
  have P : 2 ∣ z := Nat.dvd_trans (Nat.dvd_of_mod_eq_zero B_even) d
  have M := Nat.mod_eq_zero_of_dvd P
  have g : z/k * k % 2 = 0 := by rw [Nat.div_mul_cancel (k_multiple k z h d), M]
  rw [Nat.mul_mod, Nat.odd_iff.mp hk, mul_one, Nat.mod_mod] at g
  exact Nat.even_iff.mpr g

/-- k⁵ represents k⁻¹ for every k prime to 3, at both orders 3 and 9. -/
theorem inverse_six (n k : ℕ) (hn : n=3 ∨ n=9) (hk : k ∣ A) :
    k^6 % n = 1 := by
  have P := k_ne_three k hk
  rw [Nat.pow_mod]
  rcases hn with rfl|rfl
  · have H : ∀ a ∈ List.range 3, a%3 ≠ 0 → a^6%3=1 := by decide
    exact H _ (List.mem_range.mpr (Nat.mod_lt _ (by decide))) (by omega)
  · have H : ∀ a ∈ List.range 9, a%3 ≠ 0 → a^6%9=1 := by decide
    exact H _ (List.mem_range.mpr (Nat.mod_lt _ (by decide))) (by omega)

def correctedIndex (n k i : ℕ) : ℕ := (k^5 * (i%n)) % n

theorem correctedIndex_eq (n k z : ℕ) (hn : n=3 ∨ n=9) (hk : k ∣ A)
    (hz : B ∣ z) : correctedIndex n k z = (z/k)%n := by
  have d := Nat.div_mul_cancel (k_multiple k z hk hz)
  have E : k^5 * z = k^6 * (z/k) := by
    calc
      _ = k^5 * (z/k * k) := by rw [d]
      _ = _ := by ring
  unfold correctedIndex
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, E, Nat.mul_mod, inverse_six n k hn hk,
    one_mul, Nat.mod_mod]

/-- Every cyclic test can be checked with ordinary integer residues. -/
theorem add_congr {a b c d N : ℤ} (h : a%N=b%N) (g : c%N=d%N) :
    (a+c)%N = (b+d)%N := by rw [Int.add_emod,h,g,← Int.add_emod]

theorem sub_congr {a b c d N : ℤ} (h : a%N=b%N) (g : c%N=d%N) :
    (a-c)%N = (b-d)%N := by rw [Int.sub_emod,h,g,← Int.sub_emod]

theorem mul_congr {a b c d N : ℤ} (h : a%N=b%N) (g : c%N=d%N) :
    (a*c)%N = (b*d)%N := by rw [Int.mul_emod,h,g,← Int.mul_emod]

theorem pow_congr {a b N : ℤ} (h : a%N=b%N) (k : ℕ) : a^k%N=b^k%N := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ,pow_succ]; exact mul_congr ih h

theorem cyclic_exp {n : ℕ} {Y N : ℤ} (h : Y^n % N = 1%N) (a : ℕ) :
    Y^a % N = Y^(a%n) % N := by
  have H := pow_congr h (a/n)
  rw [one_pow, ← pow_mul] at H
  have G := mul_congr (show Y^(a%n)%N = Y^(a%n)%N from rfl) H
  rwa [← pow_add, Nat.mod_add_div, mul_one] at G

def testBase (m k : ℕ) : ℤ := 3^(k*3^m)

def allowed (m k : ℕ) (Y : ℤ) := Y = testBase m k ∨ (Odd k ∧ Y = -testBase m k)

theorem power_identity {ι : Type} {s m : ℕ} {E R b : ι → ℕ}
    (H : Direction s E R b m) (k : ℕ) (hk : k ∣ A) {Y : ℤ}
    (hy : allowed m k Y) (i : ι) :
    (3:ℤ)^(E i + 2*s) = 3^(R i) * Y^(b i/k) := by
  have T : Y^(b i/k) = (testBase m k)^(b i/k) := by
    rcases hy with rfl|⟨O,rfl⟩
    · rfl
    · exact (quotient_even k _ hk (H.multiple i) O).neg_pow _
  have K : k*3^m*(b i/k) = 3^m*b i := by
    rw [Nat.mul_comm k, Nat.mul_assoc, Nat.mul_comm k, Nat.div_mul_cancel (k_multiple _ _ hk (H.multiple i))]
  rw [H.decomposition i, pow_add,T,testBase,← pow_mul,K]

/-- The coefficient of each exponent can be tested using only b_i modulo n. -/
theorem power_residue {ι : Type} {s m : ℕ} {E R b : ι → ℕ}
    (H : Direction s E R b m) (n k : ℕ) (hn : n=3 ∨ n=9)
    (hk : k ∣ A) {Y N : ℤ} (hy : allowed m k Y)
    (cycle : Y^n % N = 1%N) (i : ι) :
    ((3:ℤ)^(R i) * Y^(correctedIndex n k (b i)))%N =
      3^(E i + 2*s)%N := by
  rw [power_identity H k hk hy i, correctedIndex_eq _ _ _ hn hk (H.multiple i)]
  exact mul_congr rfl (cyclic_exp cycle _).symm

/-- The order on the seven or five subordinate indices is immaterial.
    We use an explicit list rather than a finset, to retain multiplicities. -/
def total {ι : Type} (I : List ι) (f : ι → ℤ) := (I.map f).sum

theorem total_congr {ι : Type} (I : List ι) {N : ℤ} {f g : ι → ℤ}
    (H : ∀ i, f i%N = g i%N) : total I f % N = total I g % N := by
  induction I with
  | nil => rfl
  | cons i l ih =>
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    exact add_congr (H i) ih

theorem total_mul {ι : Type} (I : List ι) (a : ℤ) (f : ι → ℤ) :
    total I (fun i => f i*a) = total I f * a := by
  induction I with
  | nil => simp [total]
  | cons i l ih =>
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih,add_mul]

structure Roots {ι : Type} (I : List ι) (q : ι) (E : ι → ℕ) (x y : ℕ) : Prop where
  first : total I (fun i => (3:ℤ)^E i) = (x:ℤ)^2
  second : 2*y^2 + 1 = 2*x^2 + 3^(E q+1)

def term {ι : Type} (R b : ι → ℕ) (n k : ℕ) (Y : ℤ) (i : ι) :=
  (3:ℤ)^R i * Y^(correctedIndex n k (b i))

def P {ι : Type} (I : List ι) (R b : ι → ℕ) (n k : ℕ) (Y : ℤ) : ℤ :=
  4 * total I (term R b n k Y)

def Q {ι : Type} (s : ℕ) (I : List ι) (q : ι) (R b : ι → ℕ) (n k : ℕ) (Y : ℤ) : ℤ :=
  P I R b n k Y + 6*term R b n k Y q - 2*3^(2*s)

/-- Lift the coefficient-by-coefficient identity to both whole polynomials. -/
theorem squares_of_terms {ι : Type} {s n k x y : ℕ} {I : List ι} {q : ι}
    {E R b : ι → ℕ} {Y N : ℤ} (roots : Roots I q E x y)
    (Hterm : ∀ i, term R b n k Y i % N = (3:ℤ)^(E i+2*s) % N) :
    P I R b n k Y % N = (2*3^s*(x:ℤ))^2 % N ∧
    Q s I q R b n k Y % N = (2*3^s*(y:ℤ))^2 % N := by
  have Hsum := total_congr I Hterm
  simp only [pow_add (3:ℤ) _ (2*s)] at Hsum
  rw [total_mul I _ (fun i => (3:ℤ)^E i), roots.first] at Hsum
  have Hp : P I R b n k Y % N = (2*3^s*(x:ℤ))^2 % N := by
    have H4 := mul_congr (show (4:ℤ)%N=4%N from rfl) Hsum
    rw [Nat.mul_comm 2 s, pow_mul] at H4
    unfold P; rw [H4]; congr 1
    ring
  refine ⟨Hp,?_⟩
  have G := sub_congr (add_congr Hp (mul_congr (show (6:ℤ)%N=6%N from rfl) (Hterm q)))
    (show (2:ℤ)*3^(2*s)%N=2*3^(2*s)%N from rfl)
  have V : (2*3^s*(x:ℤ))^2 + 6*3^(E q+2*s) - 2*3^(2*s) = (2*3^s*(y:ℤ))^2 := by
    have r : 2*(y:ℤ)^2+1 = 2*(x:ℤ)^2 + (3:ℤ)^(E q+1) := by exact_mod_cast roots.second
    rw [pow_succ (3:ℤ) (E q)] at r
    rw [pow_add (3:ℤ) (E q), Nat.mul_comm 2 s, pow_mul]
    have U := congrArg (fun z : ℤ => 2*((3:ℤ)^s)^2*z) r
    linarith only [U]
  rw [V] at G
  exact G

/-- Both polynomial values are squares modulo N for every allowed cyclic test.
    For s=2 the roots are 18x and 18y. For s=3 they are 54x and 54y. -/
theorem both_squares {ι : Type} {s m x y : ℕ} {I : List ι} {q : ι} {E R b : ι → ℕ}
    (roots : Roots I q E x y) (H : Direction s E R b m)
    (n k : ℕ) (hn : n=3 ∨ n=9)
    (hk : k ∣ A) {Y N : ℤ} (hy : allowed m k Y) (cycle : Y^n % N = 1%N) :
    P I R b n k Y % N = (2*3^s*(x:ℤ))^2 % N ∧
    Q s I q R b n k Y % N = (2*3^s*(y:ℤ))^2 % N := by
  have Hterm (i : ι) : term R b n k Y i % N = (3:ℤ)^(E i+2*s) % N :=
    power_residue H n k hn hk hy cycle i
  exact squares_of_terms roots Hterm

#print axioms first_direction
#print axioms both_squares

def phi (r : ℕ) (Y : ℤ) := (Y^r)^2 + Y^r + 1

theorem cycle_full {N Y : ℤ} {r : ℕ} (d : N ∣ phi r Y) :
    Y^(3*r) % N = 1 % N := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  apply Int.emod_eq_zero_of_dvd
  rw [Nat.mul_comm, pow_mul,
    show (Y^r)^3-1 = phi r Y * (Y^r-1) by unfold phi; ring]
  exact dvd_mul_of_dvd_left d _

def Mplus (r : ℕ) (X : ℤ) := 1 + (3*X^2)^r + 3^((r+1)/2)*X^r
def Mminus (r : ℕ) (X : ℤ) := 1 + (3*X^2)^r - 3^((r+1)/2)*X^r

theorem split_phi (r : ℕ) (H : r=1 ∨ r=3) (X : ℤ) :
    phi r (-(3*X^2)) = Mplus r X * Mminus r X := by
  unfold phi Mplus Mminus
  rcases H with rfl|rfl <;> norm_num <;> ring

theorem cycle_split (r : ℕ) (H : r=1 ∨ r=3) (X : ℤ) (N : ℤ)
    (test : N = Mplus r X ∨ N = Mminus r X) :
    (-(3*X^2))^(3*r) % N = 1 % N := by
  apply cycle_full
  rw [split_phi _ H]
  rcases test with rfl|rfl
  · exact dvd_mul_right _ _
  · exact dvd_mul_left _ _

/-- State sequence before reducing modulo the common period. -/
def z : ℕ → ℤ
  | 0 => 1
  | m+1 => 3*(z m)^3

theorem base_z (m k : ℕ) : testBase m k = (3*(z m)^2)^k := by
  have g : (3:ℤ)^(3^m) = 3*(z m)^2 := by
    induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ (3:ℕ),pow_mul,ih,z]; ring
  exact (by rw [testBase,Nat.mul_comm k,pow_mul,g])

def halfState (m k : ℕ) := z m*(3*(z m)^2)^(k/2)

theorem base_half (m k : ℕ) (hk : Odd k) : testBase m k = 3*(halfState m k)^2 := by
  have B : k = k/2*2+1 := by rw [Nat.odd_iff] at hk; omega
  unfold halfState
  rw [base_z]
  conv => lhs; rw [B, pow_succ, pow_mul]
  ring

#print axioms split_phi
#print axioms base_half

/-- Admissible cyclic moduli for the two branches of the verifier. -/
def AllowedTest (m r k : ℕ) (Y N : ℤ) : Prop :=
  (Y = testBase m k ∧ N = phi r Y) ∨
    (Odd k ∧ Y = -testBase m k ∧
      (N = Mplus r (halfState m k) ∨ N = Mminus r (halfState m k)))

theorem cycles {m r k : ℕ} {Y N : ℤ} (r13 : r=1 ∨ r=3) (test : AllowedTest m r k Y N) :
    allowed m k Y ∧ Y^(3*r) % N = 1 % N := by
  rcases test with ⟨y,h⟩|⟨o,y,h⟩
  · exact ⟨Or.inl y,cycle_full (by rw [h])⟩
  · refine ⟨Or.inr ⟨o,y⟩,?_⟩
    rw [y,base_half m k o]
    exact cycle_split r r13 _ _ h

/-- Only the ternary direction modulo 9 is needed, even for the tests of order 3. -/
theorem truncated {ι : Type} {s m x y : ℕ} {I : List ι} {q : ι} {E R b : ι → ℕ}
    (roots : Roots I q E x y) (H : Direction s E R b m)
    (r k : ℕ) (hr : r=1 ∨ r=3)
    (hk : k ∣ A) {Y N : ℤ} (test : AllowedTest m r k Y N) :
    P I R (fun i => b i % 9) (3*r) k Y % N = (2*3^s*(x:ℤ))^2 % N ∧
    Q s I q R (fun i => b i % 9) (3*r) k Y % N = (2*3^s*(y:ℤ))^2 % N := by
  obtain ⟨a,c⟩ := cycles hr test
  have K : 3*r = 3 ∨ 3*r = 9 := by omega
  have L : 3*r ∣ 9 := by rcases hr with rfl|rfl <;> decide
  have t : term R (fun i => b i % 9) (3*r) k Y = term R b (3*r) k Y := by
    funext i
    unfold term correctedIndex
    rw [Nat.mod_mod_of_dvd _ L]
  unfold Q P
  rw [t]
  exact both_squares roots H _ _ K hk a c

def SquareMod (z N : ℤ) := ∃ w : ℤ, z%N = w^2%N

/-- Exact, non-computational version of what remains to be established by the
    periodic Jacobi-symbol tests. The quantifier over m is intentionally explicit. -/
def Covered {ι : Type} (s : ℕ) (I : List ι) (q : ι) (R : ι → ℕ) : Prop :=
  ∀ (v : ι → ℕ), (∀ i, v i < 9) → (∃ i, v i % 3 ≠ 0) →
    ∀ m : ℕ, 1 ≤ m → ∃ (r k : ℕ) (Y N : ℤ), (r=1 ∨ r=3) ∧ k ∣ A ∧
      AllowedTest m r k Y N ∧
      ¬ (SquareMod (P I R v (3*r) k Y) N ∧ SquareMod (Q s I q R v (3*r) k Y) N)

theorem covered_excludes {ι : Type} {s x y : ℕ} {I : List ι} {q : ι} {E R : ι → ℕ}
    (roots : Roots I q E x y) (matchR : Match s q E R) (cover : Covered s I q R) : False := by
  obtain ⟨m,b,H⟩ := first_direction matchR
  obtain ⟨j,J⟩ := H.nonzero
  have nz : b j%9%3 ≠ 0 := by rwa [Nat.mod_mod_of_dvd _ (by decide : 3 ∣ 9)]
  obtain ⟨r,k,Y,N,hr,hk,test,no⟩ := cover (fun i => b i%9)
    (fun i => Nat.mod_lt _ (by decide)) ⟨j,nz⟩ m H.pos
  obtain ⟨u,v⟩ := truncated roots H r k hr hk test
  exact no ⟨⟨_,u⟩,⟨_,v⟩⟩

#print axioms covered_excludes
end Ternary.Directions

