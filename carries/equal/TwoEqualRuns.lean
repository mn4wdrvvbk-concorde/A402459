import Mathlib

/-!
# A402459 — two runs of equal length

Theorem EqualRuns.no_equal_runs rules out a ternary square with exactly two
nonempty equal runs of ones separated by a positive gap of zeros, allowing
any number of zeros on the right. There is no assumption on a second square.
This does not settle the full problem at https://oeis.org/A402459 .

The underlying division of exponents uses g = gcd(a,k), where a is the
length of either run and k is their separation measured start to start.
The Pell argument is elementary. Related uses of descent and triplication
appear in @arihantbansal's Left to Solve note on repeated ternary words
and single runs, 16 December 2026.
-/

namespace EqualRuns

/-- Two coprime residual factors in a square must themselves be squares. -/
private theorem remove_gcd {u v z : ℕ} (p : 0 < u) (h : u * v = z^2) :
    ∃ r : ℕ, u = Nat.gcd u v * r^2 := by
  let d := Nat.gcd u v
  have hd : 0 < d := Nat.gcd_pos_of_pos_left v p
  obtain ⟨x, hx⟩ : d ∣ u := Nat.gcd_dvd_left u v
  obtain ⟨y, hy⟩ : d ∣ v := Nat.gcd_dvd_right u v
  have co : IsUnit (gcd x y) :=
    isUnit_gcd_of_eq_mul_gcd hx hy hd.ne'
  have eq : d^2 * (x * y) = z^2 := by rw [← h, hx, hy]; ring
  have dz : d ∣ z :=
    (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp ⟨x*y, eq.symm⟩
  obtain ⟨w, hw⟩ := dz
  rw [hw, mul_pow] at eq
  have sq := Nat.eq_of_mul_eq_mul_left (show 0 < d^2 by positivity) eq
  obtain ⟨r, hr⟩ := exists_eq_pow_of_mul_eq_pow co sq
  exact ⟨r, hx.trans (congrArg (d * ·) hr)⟩

private theorem not_square_plus {k r : ℕ} (hk : 1 < k) (h : 3^k + 1 = r^2) : False := by
  have ht : 9 ≤ 3^k := Nat.pow_le_pow_right (n:=3) (i:=2) (by decide) hk
  have hr : 3 < r := by
    by_contra! h'
    nlinarith [Nat.mul_self_le_mul_self h']
  have prod : (r-1)*(r+1) = 3^k := by
    have e : r - 1 + 1 = r := by omega
    nlinarith [congrArg (· * r) e]
  have dvd (u : ℕ) (hu : 1 < u) (hv : u ∣ 3^k) : 3 ∣ u := by
    obtain ⟨j,_,hj⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp hv
    have jn : j ≠ 0 := by intro e; rw [e,pow_zero] at hj; omega
    rw [hj]
    exact dvd_pow_self _ jn
  have d1 := dvd (r-1) (by omega) ⟨r+1,prod.symm⟩
  have d2 := dvd (r+1) (by omega) ⟨r-1,by rw [mul_comm,prod]⟩
  omega

private theorem not_twice_square_plus {k r : ℕ} (hk : 0 < k) (h : 3^k + 1 = 2*r^2) : False := by
  have d : 3 ∣ 3^k := dvd_pow_self _ hk.ne'
  have rr : r^2%3 = 0 ∨ r^2%3 = 1 := by
    rw [Nat.pow_mod]
    rcases (show r%3=0 ∨ r%3=1 ∨ r%3=2 by omega) with w|w|w <;> rw [w] <;> decide
  omega

/-- When the normalized run length is odd, the two factors share at most
    a single factor of two. Removing that gcd makes the plus factor a
    square or twice a square, both impossible. -/
theorem odd_quotient {a k g z : ℕ} (ha : 0 < a) (hk : a < k)
    (dg : Nat.gcd a k = g) (ho : Odd (a/g))
    (h : 2*z^2 = (3^a-1)*(3^k+1)) : False := by
  have dg1 : g ∣ a := dg ▸ Nat.gcd_dvd_left a k
  have dg2 : g ∣ k := dg ▸ Nat.gcd_dvd_right a k
  have co : Nat.Coprime (a/g) (k/g) := by
    rw [← dg]
    exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left k ha)
  have co2 := (Nat.coprime_two_right.mpr ho).mul_right co
  have gg : Nat.gcd a (2*k) = g := by
    calc
      _ = Nat.gcd (g * (a/g)) (g * (2*(k/g))) := by
        rw [Nat.mul_div_cancel' dg1, mul_left_comm g 2, Nat.mul_div_cancel' dg2]
      _ = g := by rw [Nat.gcd_mul_left, co2.gcd_eq_one, mul_one]
  let u := 3^k + 1
  let v := (3^a-1)/2
  have ev : 2 ∣ 3^a-1 := Nat.pow_sub_one_dvd_pow_sub_one (m:=1) 3 (one_dvd a)
  have vv : 2*v = 3^a-1 := Nat.mul_div_cancel' ev
  have e : u*v = z^2 := by
    apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2)
    rw [h, mul_comm u, ← mul_assoc, vv]
  obtain ⟨r, hr⟩ := remove_gcd (by dsimp [u]; positivity) e
  let d := Nat.gcd u v
  have dv : d ∣ 3^a-1 :=
    (Nat.gcd_dvd_right u v).trans (Nat.div_dvd_of_dvd ev)
  have du : d ∣ 3^k+1 := Nat.gcd_dvd_left u v
  have dv2 : d ∣ 3^(2*k)-1 := by
    apply du.trans
    refine ⟨3^k-1, ?_⟩
    rw [mul_comm 2 k, pow_mul]
    have p : 0 < 3^k := by positivity
    have q : 0 < (3^k)^2 := by positivity
    have e₁ := Nat.sub_add_cancel (show 1 ≤ 3^k from p)
    have e₂ := Nat.sub_add_cancel (show 1 ≤ (3^k)^2 from q)
    nlinarith only [e₁, e₂, congrArg (· * 3^k) e₁]
  have dd := Nat.dvd_gcd dv dv2
  rw [Nat.pow_sub_one_gcd_pow_sub_one, gg] at dd
  have ds := dd.trans (Nat.pow_sub_one_dvd_pow_sub_one 3 dg2)
  have dt : d ∣ 2 := by
    have dt' := Nat.dvd_sub du ds
    have hh : 0 < 3^k := by positivity
    rwa [show 3^k+1-(3^k-1)=2 by omega] at dt'
  change 3^k+1 = d * r^2 at hr
  rcases (Nat.dvd_prime Nat.prime_two).mp dt with h1|h2
  · rw [h1,one_mul] at hr
    exact not_square_plus (by omega) hr
  · rw [h2] at hr
    exact not_twice_square_plus (by omega) hr

end EqualRuns

namespace EqualRuns

private theorem plus_times_minus (b : ℕ) :
    3 ^ (b*2) - 1 = (3^b+1)*(3^b-1) := by
  have t : 0 < 3^b := by positivity
  obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le (show 1 ≤ 3^b from t)
  rw [pow_mul, hv, Nat.add_sub_cancel_left]
  apply Nat.sub_eq_of_eq_add
  ring

private theorem quotient_odd {g k Q : ℕ} (dv : g ∣ k)
    (od : Odd (k/g)) (hQ : 3^k+1 = (3^g+1)*Q) : ¬2 ∣ Q := by
  let m := (3^g+1)*2
  have dvd : m ∣ 3^(g*2)-1 := by
    rw [plus_times_minus]
    apply Nat.mul_dvd_mul_left
    have H := Nat.odd_iff.mp (show Odd (3^g) from (by decide : Odd (3:ℕ)).pow)
    omega
  have phi : 1 ≡ 3^(g*2) [MOD m] :=
    (Nat.modEq_iff_dvd' (show 1 ≤ 3^(g*2) from Nat.pow_pos (by decide))).mpr dvd
  obtain ⟨t,ht⟩ := od
  have e : (g*2)*t + g = k := by
    calc
      _ = k/g*g := by rw [ht]; ring
      _ = k := Nat.div_mul_cancel dv
  have shifted := ((phi.pow t).mul_right (3^g)).add_right 1
  rw [one_pow, one_mul, ← pow_mul, ← pow_add, e] at shifted
  intro bad
  have d : m ∣ 3^k+1 := by rw [hQ]; exact Nat.mul_dvd_mul_left _ bad
  have w := (shifted.dvd_iff (dvd_refl m)).mpr d
  have h := Nat.le_of_dvd (by positivity) w
  apply (Nat.not_lt_of_ge h)
  change 3^g + 1 < (3^g+1)*2
  rw [mul_two]
  exact Nat.lt_add_of_pos_right (by positivity)

/-- After taking the common factor 3^g+1 out of both factors,
    their quotients are relatively prime. -/
theorem quotient_coprime {a k g Q R : ℕ}
    (dg : Nat.gcd a k = g) (od : Odd (k/g))
    (hQ : 3^k+1 = (3^g+1)*Q) (hR : 3^a = 2*(3^g+1)*R+1) : Nat.Coprime Q R := by
  have dv : g ∣ k := dg ▸ Nat.gcd_dvd_right a k
  let d := Nat.gcd Q R
  have hdQ : d ∣ Q := Nat.gcd_dvd_left Q R
  have hdR : d ∣ R := Nat.gcd_dvd_right Q R
  have h1 : (3^g+1)*d ∣ 3^(a*2)-1 := by
    rw [plus_times_minus, hR, Nat.add_sub_cancel]
    apply dvd_mul_of_dvd_right
    rw [mul_assoc]
    exact dvd_mul_of_dvd_right (Nat.mul_dvd_mul_left _ hdR) _
  have h2 : (3^g+1)*d ∣ 3^(k*2)-1 := by
    rw [plus_times_minus, hQ]
    exact dvd_mul_of_dvd_left (Nat.mul_dvd_mul_left _ hdQ) _
  have common := Nat.dvd_gcd h1 h2
  rw [Nat.pow_sub_one_gcd_pow_sub_one, Nat.gcd_mul_right, dg, plus_times_minus] at common
  have h3 := Nat.dvd_of_mul_dvd_mul_left (by positivity) common
  have hm : 1 ≡ 3^g [MOD d] :=
    (Nat.modEq_iff_dvd' (show 1 ≤ 3^g from Nat.pow_pos (by decide))).mpr h3
  have hn := (hm.pow (k/g)).add_right 1
  rw [one_pow, ← pow_mul, Nat.mul_div_cancel' dv] at hn
  have div2 : d ∣ 2 :=
    (hn.dvd_iff (dvd_refl d)).mpr (by rw [hQ]; exact dvd_mul_of_dvd_right hdQ _)
  rcases (Nat.dvd_prime Nat.prime_two).mp div2 with h|h
  · exact h
  · exact (quotient_odd dv od hQ (h ▸ hdQ)).elim

end EqualRuns

/-!
For positive g dividing k with odd quotient greater than one,
(3^k+1)/(3^g+1) cannot be a square.

The proof below uses only an elementary descent for (B+1)z² = Bx²+1,
with B = 3^g. The recurrence lists the positive solutions, and a
tripling identity controls their second component modulo powers of 3.
-/

namespace EqualRuns

private def advance (B : ℕ) (p : ℕ × ℕ) : ℕ × ℕ :=
  ((2*B+1)*p.1 + 2*B*p.2, 2*(B+1)*p.1 + (2*B+1)*p.2)

private def point (B : ℕ) : ℕ → ℕ × ℕ
  | 0 => (1,1)
  | n+1 => advance B (point B n)

/-- Descend from (z,x) to (w,v), with w = z−2B(x−z), v = x−z−w. -/
private theorem descend {B z x : ℕ} (hB : 3 ≤ B) (hz : 1 < z)
    (h : (B+1)*z^2 = B*x^2+1) :
    ∃ w v : ℕ, w < z ∧ (B+1)*w^2 = B*v^2+1 ∧ advance B (w,v) = (z,x) := by
  have xg : z < x := by
    by_contra! hle
    nlinarith [Nat.mul_le_mul_left B (Nat.mul_self_le_mul_self hle)]
  obtain ⟨t,xt⟩ := Nat.exists_eq_add_of_le xg.le
  have tp : 0 < t := by omega
  have e : z*z = (2*B*t)*z + (B*t^2+1) := by
    rw [xt] at h
    nlinarith only [h]
  have zgt : 2*B*t < z := by
    apply Nat.lt_of_mul_lt_mul_right (a:=z)
    omega
  obtain ⟨w,zw⟩ := Nat.exists_eq_add_of_le zgt.le
  have wp : 0 < w := by omega
  have wl : w < z := by
    have pos : 0 < 2*B*t := by positivity
    omega
  have we : w*z = B*t^2+1 := by
    rw [zw] at e ⊢
    nlinarith only [e]
  have tw : w ≤ t := by
    apply (Nat.mul_le_mul_right_iff (by omega : 0 < z)).mp
    have p : 0 < B*t^2 := by positivity
    nlinarith only [we,p,Nat.mul_le_mul_left t zgt.le]
  obtain ⟨v,tv⟩ := Nat.exists_eq_add_of_le tw
  refine ⟨w,v,wl,?_,?_⟩
  · rw [zw,tv] at we
    nlinarith only [we]
  · rw [xt,zw,tv]
    apply Prod.ext <;> simp only [advance] <;> ring

private theorem covers {B : ℕ} (hB : 3 ≤ B) (z x : ℕ)
    (h : (B+1)*z^2 = B*x^2+1) : ∃ n : ℕ, point B n = (z,x) := by
  induction z using Nat.strong_induction_on generalizing x with
  | h z ih =>
    by_cases hz : 1 < z
    · obtain ⟨w,v,wl,hw,e⟩ := descend hB hz h
      obtain ⟨n,hn⟩ := ih w wl v hw
      exact ⟨n+1, by rw [point,hn,e]⟩
    · have h1 : z = 1 := by
        by_contra ne
        rw [show z = 0 by omega] at h
        simp at h
      subst z
      have ex : x^2 = 1 := by
        apply Nat.mul_left_cancel (show 0 < B by omega)
        simpa using (show B*x^2=B by simpa using h.symm)
      have ex' : x = 1 := by nlinarith
      exact ⟨0, by rw [point,ex']⟩

private theorem pell_point (B n : ℕ) :
    (B+1)*(point B n).1^2 = B*(point B n).2^2+1 := by
  induction n with
  | zero => simp [point]
  | succ n ih =>
    simp only [point,advance]
    nlinarith only [ih]

private def cubePoint (B : ℕ) (p : ℕ × ℕ) : ℕ × ℕ :=
  (p.1*((B+1)*p.1^2+3*B*p.2^2),p.2*(3*(B+1)*p.1^2+B*p.2^2))

private theorem cube_advance (B : ℕ) (p : ℕ × ℕ) :
    advance B (advance B (advance B (cubePoint B p))) =
    cubePoint B (advance B p) := by
  apply Prod.ext <;> simp only [advance,cubePoint] <;> ring

private theorem triple (B n : ℕ) :
    point B (3*n+1) = cubePoint B (point B n) := by
  induction n with
  | zero =>
    simp only [point]
    apply Prod.ext <;> simp only [advance,cubePoint] <;> ring
  | succ n ih =>
    rw [show 3*(n+1)+1 = 3*n+1+1+1+1 by omega, point,point,point,ih,cube_advance]
    rfl

private theorem triple_snd (B n : ℕ) :
    (point B (3*n+1)).2 = (point B n).2 * (3+4*B*(point B n).2^2) := by
  rw [triple]
  simp only [cubePoint]
  have h := pell_point B n
  congr 1
  nlinarith only [h]

private theorem mod_point {B : ℕ} (dv : 3 ∣ B) (n : ℕ) :
    (point B n).1 % 3 = 1 ∧ (point B n).2 % 3 = (2*n+1) % 3 := by
  induction n with
  | zero => simp [point]
  | succ n ih =>
    have d1 := dvd_mul_of_dvd_left dv (point B n).1
    have d2 := dvd_mul_of_dvd_left dv (point B n).2
    rw [point]
    simp only [advance]
    rw [show (2*B+1)*(point B n).1 + 2*B*(point B n).2 =
        2*(B*(point B n).1)+2*(B*(point B n).2)+(point B n).1 by ring,
      show 2*(B+1)*(point B n).1+(2*B+1)*(point B n).2 =
        2*(B*(point B n).1)+2*(B*(point B n).2)+2*(point B n).1+(point B n).2 by ring]
    omega

/-- The cubic factor exceeds 3 but is never a multiple of 9. -/
private theorem not_factor {g v m : ℕ} (hg : 0 < g) (hv : 0 < v)
    (div : 3 + 4*3^g*v^2 ∣ 3^m) : False := by
  obtain ⟨j,_,hj⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp div
  have large : 3 < 3 + 4*3^g*v^2 := by
    have p : 0 < 4*3^g*v^2 := by positivity
    omega
  have h2 : 2 ≤ j := by
    by_contra! h
    have h3 : 3^j ≤ 3^1 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have h9 : 9 ∣ 3 + 4*3^g*v^2 := by
    rw [hj]
    exact Nat.pow_dvd_pow 3 h2
  by_cases one : g = 1
  · rw [one,pow_one] at h9
    have e : v^2%3=0 ∨ v^2%3=1 := by
      rw [Nat.pow_mod]
      rcases (show v%3=0 ∨ v%3=1 ∨ v%3=2 by omega) with w|w|w <;> rw [w] <;> decide
    omega
  · have d : 9 ∣ 3^g := Nat.pow_dvd_pow 3 (show 2 ≤ g by omega)
    have d' : 9 ∣ 4*3^g*v^2 := dvd_mul_of_dvd_left (dvd_mul_of_dvd_right d _) _
    omega

private theorem pell_power {g z m : ℕ} (hg : 0 < g) (hm : 0 < m)
    (h : (3^g+1)*z^2 = 3^g*(3^m)^2+1) : False := by
  have hB : 3 ≤ 3^g := Nat.pow_le_pow_right (n:=3) (i:=1) (by decide) hg
  obtain ⟨n,hn⟩ := covers hB z (3^m) h
  have M := (mod_point (B:=3^g) (dvd_pow_self _ hg.ne') n).2
  rw [hn] at M
  change 3^m % 3 = (2*n+1) % 3 at M
  rw [Nat.mod_eq_zero_of_dvd (dvd_pow_self _ hm.ne')] at M
  obtain ⟨i,rfl⟩ : ∃ i : ℕ, n=3*i+1 := ⟨n/3, by omega⟩
  have factor := triple_snd (3^g) i
  rw [hn] at factor
  change 3^m = (point (3^g) i).2 * (3+4*3^g*(point (3^g) i).2^2) at factor
  have vp : 0 < (point (3^g) i).2 := by
    by_contra! hle
    rw [show (point (3^g) i).2 = 0 by omega, zero_mul] at factor
    exact (Nat.pow_pos (by decide : 0 < 3)).ne' factor
  exact not_factor (m:=m) hg vp (by rw [factor]; exact dvd_mul_left _ _)

/-- The square quotient of two positive powers of three plus one is
    impossible when the quotient of their exponents is odd and exceeds one. -/
theorem no_plus {g k z : ℕ} (hg : 0 < g) (hk : g < k) (odd : Odd (k/g))
    (dv : g ∣ k) (h : 3^k + 1 = (3^g+1)*z^2) : False := by
  obtain ⟨r,hr⟩ := odd
  have kx : k = g + (r*g)*2 := by
    have d := Nat.div_mul_cancel dv
    rw [hr] at d
    rw [← d]
    ring
  have hm : 0 < r*g := by omega
  apply pell_power hg hm (z:=z)
  rw [← h,kx,pow_add,pow_mul]

end EqualRuns

namespace EqualRuns

private theorem splitFactors {a k g : ℕ} (dg : Nat.gcd a k = g)
    (ev : Even (a/g)) (od : Odd (k/g)) :
    ∃ Q R : ℕ, 3^k+1 = (3^g+1)*Q ∧ 3^a = 2*(3^g+1)*R+1 := by
  have dga : g ∣ a := dg ▸ Nat.gcd_dvd_left a k
  have dgk : g ∣ k := dg ▸ Nat.gcd_dvd_right a k
  have hh : (3^g+1) ∣ 3^k+1 := by
    have d := od.nat_add_dvd_pow_add_pow (3^g) 1
    rw [one_pow, ← pow_mul, Nat.mul_div_cancel' dgk] at d
    exact d
  obtain ⟨Q,hQ⟩ := hh
  have tg : 2*g ∣ a := by
    obtain ⟨w,hw⟩ := ev
    refine ⟨w, ?_⟩
    calc
      a = g * (a/g) := (Nat.mul_div_cancel' dga).symm
      _ = 2*g*w := by rw [hw]; ring
  obtain ⟨v,hv⟩ := Nat.pow_sub_one_dvd_pow_sub_one 3 tg
  have odd : Odd ((3:ℕ)^g) := Odd.pow (by decide : Odd (3:ℕ))
  obtain ⟨w,hw⟩ := odd
  have sq : 3^(2*g)-1 = 2*(3^g+1)*w := by
    rw [mul_comm 2 g,pow_mul,hw]
    have h : (2*w+1)^2 = 2*(2*w+1+1)*w+1 := by ring
    omega
  rw [sq,mul_assoc (2*(3^g+1)) w v] at hv
  have ha : 0 < 3^a := by positivity
  exact ⟨Q,w*v,hQ,by omega⟩

private theorem removeSquare {z b Q R : ℕ} (hb : 0 < b) (h : z^2=b^2*(Q*R))
    (cp : Nat.Coprime Q R) : ∃ t : ℕ, Q=t^2 := by
  have dvd : b ∣ z := (Nat.pow_dvd_pow_iff (by decide : (2:ℕ) ≠ 0)).mp ⟨Q*R,h⟩
  obtain ⟨w,hw⟩ := dvd
  rw [hw,mul_pow] at h
  have r : Q*R = w^2 := Nat.eq_of_mul_eq_mul_left (by positivity : 0 < b^2) h.symm
  exact exists_eq_pow_of_mul_eq_pow (Nat.isUnit_iff.mpr cp.gcd_eq_one) r

/-- Two equal-length runs of ones with a nonempty gap cannot form a
    square. The parameter k is the displacement between the runs. -/
theorem equal_pair
    {a k z : ℕ} (ha : 0 < a) (hk : a < k)
    (h : 2*z^2 = (3^a-1)*(3^k+1)) : False := by
  let g := Nat.gcd a k
  have hg : 0 < g := Nat.gcd_pos_of_pos_left k ha
  have gk : g < k := lt_of_le_of_lt (Nat.gcd_le_left k ha) hk
  have dv : g ∣ k := Nat.gcd_dvd_right _ _
  rcases Nat.even_or_odd (a/g) with ev|odd
  · have od : Odd (k/g) := by
      by_contra hn
      rw [Nat.odd_iff] at hn
      rw [Nat.even_iff] at ev
      have cp : Nat.Coprime (a/g) (k/g) := Nat.coprime_div_gcd_div_gcd hg
      have dvd : 2 ∣ Nat.gcd (a/g) (k/g) := Nat.dvd_gcd (by omega) (by omega)
      rw [cp.gcd_eq_one] at dvd
      omega
    obtain ⟨Q,R,hQ,hR⟩ := splitFactors (g:=g) rfl ev od
    have rel : z^2 = (3^g+1)^2*(Q*R) := by
      rw [hR, Nat.add_sub_cancel, hQ] at h
      exact Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) (h.trans (by ring))
    have cp := quotient_coprime (a:=a) (k:=k) (g:=g) rfl od hQ hR
    obtain ⟨w,hw⟩ := removeSquare (by positivity) rel cp
    rw [hw] at hQ
    exact no_plus hg gk od dv hQ
  · exact odd_quotient ha hk rfl odd h

private theorem ones (a : ℕ) :
    2 * Nat.ofDigits 3 (List.replicate a 1) + 1 = 3^a := by
  induction a with
  | zero => decide
  | succ a ih =>
    rw [List.replicate_succ,Nat.ofDigits_cons,pow_succ]
    omega

/-- Canonical ternary digits, least significant first, as in A402459.
    No parity or length restriction is imposed. -/
theorem no_equal_runs {a b s m : ℕ} (ha : 0 < a) (hb : 0 < b) (sq : IsSquare m)
    (word : Nat.digits 3 m = List.replicate s 0 ++ List.replicate a 1 ++
      List.replicate b 0 ++ List.replicate a 1) : False := by
  obtain ⟨x,hx⟩ := sq
  let r := Nat.ofDigits 3 (List.replicate a 1)
  have read : x^2 = 3^s * (r * (3^(a+b)+1)) := by
    have w := congrArg (Nat.ofDigits 3) word
    rw [Nat.ofDigits_digits,hx] at w
    simp only [Nat.ofDigits_append,Nat.ofDigits_replicate_zero,List.length_append,
      List.length_replicate,pow_add] at w
    rw [pow_two,w,pow_add]
    dsimp [r]
    ring
  have unit : r % 3 = 1 := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero ha.ne'
    simp only [r,List.replicate_succ,Nat.ofDigits_cons,Nat.add_mul_mod_self_left]
  have nu : ¬ 3 ∣ r*(3^(a+b)+1) := by
    have t : 3 ∣ 3^(a+b) := dvd_pow_self _ (by omega)
    rw [Nat.dvd_iff_mod_eq_zero, Nat.mul_mod, unit, Nat.add_mod, Nat.mod_eq_zero_of_dvd t]
    decide
  have strip (v : ℕ) (nv : ¬ 3 ∣ v) (s x : ℕ) (eq : x^2=3^s*v) : ∃ z : ℕ, z^2=v := by
    induction s using Nat.strong_induction_on generalizing x with
    | h s ih =>
      cases s with
      | zero => exact ⟨x, by simpa using eq⟩
      | succ s =>
        rw [pow_succ' (3:ℕ) s, mul_assoc] at eq
        have dx : 3 ∣ x := Nat.prime_three.dvd_of_dvd_pow ⟨_,eq⟩
        obtain ⟨y,rfl⟩ := dx
        have q : 3*y^2 = 3^s*v := by nlinarith
        cases s with
        | zero => simp at q; exact False.elim (nv ⟨_,q.symm⟩)
        | succ s =>
          rw [pow_succ' (3:ℕ) s,mul_assoc] at q
          exact ih s (by omega) y (Nat.eq_of_mul_eq_mul_left (by decide) q)
  obtain ⟨z,hz⟩ := strip _ nu s x read
  apply equal_pair (z:=z) ha (show a < a+b by omega)
  have hr : 2*r+1 = 3^a := ones a
  rw [hz,show 3^a-1=2*r by omega]
  ring

end EqualRuns
