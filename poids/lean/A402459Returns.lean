import A402459Rectangles

/-!
# Concrete boundary checks for the 24 rectangles

Each row records (modulus, width, height, shift, exponent period).
The period only needs to work at the starting residue. In particular we
make no primality or unit assumption on the modulus. The interior
Jacobi tests remain external.
-/
namespace Ternary.Rectangles

def fast (x N : ℕ) : ℕ → ℕ → ℕ
  | 0, e => x^e % N
  | s+1, e =>
    let t := fast x N s (e/2)
    if e%2 = 0 then t^2 % N else t^2 * x % N

theorem fast_eq (x N s e : ℕ) : fast x N s e = x^e % N := by
  induction s generalizing e with
  | zero => rfl
  | succ s ih =>
    rw [fast]
    rw [ih]
    split
    · rw [← Nat.pow_mod, ← pow_mul, show e/2 * 2 = e by omega]
    · rw [← Nat.mod_mul_mod, ← Nat.pow_mod, Nat.mod_mul_mod,
          ← pow_mul, ← pow_succ, show e/2 * 2 + 1 = e by omega]

theorem reduce_exponent {z M N : ℕ} (period : z^(M+1) % N = z % N) (e : ℕ)
    (pos : 0 < e % M) : z^e % N = z^(e % M) % N := by
  have shift (a k : ℕ) (ha : 0 < a) : z^(a+M*k) % N = z^a % N := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.mul_succ, show a + (M*k+M) = M+1 + (a+M*k-1) by omega,
          pow_add, Nat.mul_mod, period, ← Nat.mul_mod, ← pow_succ',
          show a+M*k-1+1 = a+M*k by omega, ih]
  have h := shift (e%M) (e/M) pos
  rwa [Nat.mod_add_div] at h

def initial (N : ℕ) := fast 3 N 32 (2^11 * 3^6)

theorem tag_form (N i j : ℕ) :
    tag N i j = (initial N ^ (2^i * 3^j) % N, (11+i)%2, (6+j)%2) := by
  unfold tag initial
  rw [fast_eq, ← Nat.pow_mod, ← pow_mul, pow_add, pow_add]
  rw [show 2^11 * 3^6 * (2^i * 3^j) = 2^11 * 2^i * (3^6 * 3^j) by ring]

def Certified (N C B W M : ℕ) : Prop :=
  0 < C ∧ 0 < B ∧ C%2 = 0 ∧ B%2 = 0 ∧ W%2 = 0 ∧
  fast (initial N) N 32 (M+1) = initial N % N ∧
  fast 2 M 32 C = 1 % M ∧ 0 < 1 % M ∧
  fast 2 M 32 W = fast 3 M 32 B ∧ 0 < fast 3 M 32 B

theorem from_certificate {N C B W M : ℕ} (h : Certified N C B W M)
    (good : State → Prop) (box : ∀ i j, i < C → j < B → good (tag N i j)) :
    ∀ i j, good (tag N i j) := by
  unfold Certified at h
  simp only [fast_eq] at h
  obtain ⟨c,b,ec,eb,ew,p,ac,one,wb,bt⟩ := h
  refine cover_rectangle (W := W) c b ?_ ?_ good box
  · rw [tag_form, tag_form, pow_zero, mul_one, pow_zero, mul_one,
        reduce_exponent p (2^C) (by rwa [ac]), ac, ← reduce_exponent p 1 one,
        ← Nat.add_mod_mod 11 C 2, ec]
  · rw [tag_form, tag_form, pow_zero, one_mul, pow_zero, mul_one,
        reduce_exponent p (2^W) (by rwa [wb]), wb, ← reduce_exponent p (3^B) bt,
        ← Nat.add_mod_mod 6 B 2, eb, ← Nat.add_mod_mod 11 W 2, ew]

abbrev Record := ℕ × ℕ × ℕ × ℕ × ℕ

def records : List Record := [
    (17555044632, 9090, 80, 140, 1688929),
    (1623109848, 197838, 2, 86752, 2817899),
    (69612792, 241710, 2, 106052, 241711),
    (2079351096, 424546, 34, 337504, 7219969),
    (1570831800, 436340, 2, 246106, 1090855),
    (6123830136, 1678680, 6, 1660416, 21263299)]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem all_certified {N C B W M : ℕ} (h : (N,C,B,W,M) ∈ records) :
    Certified N C B W M := by
  simp only [records, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
  rcases h with h | h | h | h | h | h <;>
    rcases h with ⟨rfl,rfl,rfl,rfl,rfl⟩ <;> unfold Certified <;> decide +kernel

theorem cover_record {N C B W M : ℕ} (h : (N,C,B,W,M) ∈ records)
    (good : State → Prop) (box : ∀ i j, i < C → j < B → good (tag N i j)) :
    ∀ i j, good (tag N i j) :=
  from_certificate (all_certified h) good box

#print axioms all_certified
#print axioms cover_record
end Ternary.Rectangles

