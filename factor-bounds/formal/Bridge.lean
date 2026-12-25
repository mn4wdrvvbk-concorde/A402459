import H2Suffix

namespace Window
def legal (a : ℕ) := ∀ i : ℕ, a / 3^i % 3 ≤ 1

private theorem complement {a b k : ℕ} (h : 2*(a+b)+1=3^k)
    (ha : legal a) : legal b := by
  induction k generalizing a b with
  | zero =>
    rw [pow_zero] at h
    simp [legal,show b=0 by omega]
  | succ k ih =>
    rw [pow_succ] at h
    have low := ha 0
    simp at low
    have rest : legal (a/3) := by
      intro i
      rw [Nat.div_div_eq_div_mul,← pow_succ']
      exact ha _
    have hb := ih (a:=a/3) (b:=b/3) (by omega) rest
    intro i
    cases i with
    | zero => simp; omega
    | succ i =>
      rw [pow_succ',← Nat.div_div_eq_div_mul]
      exact hb i

private theorem concat {a b n : ℕ} (ha : legal a) (hb : legal b) (h : b<3^n) :
    legal (b+3^n*a) := by
  intro i
  by_cases e : n ≤ i
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le e
    rw [pow_add,← Nat.div_div_eq_div_mul,
      Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt h,zero_add]
    exact ha j
  · obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show i+1≤n by omega)
    rw [hj,pow_add,pow_succ, mul_assoc,mul_assoc,Nat.add_mul_div_left _ _ (by positivity),
      Nat.add_mul_mod_self_left]
    exact hb i

theorem bridge {n u x : ℕ} (hn : 2 ≤ n) (hu : 0 < u) (ht : 10*u < 3^n)
    (hx : 3 ∣ x) (hs : u^2 < 3^n) (hl : 3^n ≤ 2*u^2+1)
    (ha : legal (2*u-1)) (hb : legal (3^n-1-u^2))
    (eq : 2*x^2+4*u*3^n=(3^n)^2+2*u^2+1) :
    legal (x^2) ∧ 3^(2*n) ≤ 3*x^2 ∧ x^2 < 3^(2*n) ∧
    (3^n-u)^2=x^2+(3^(2*n)-1)/2 := by
  obtain ⟨h6,_,_,_,_⟩ := ZeroCarry.suffix hn hu ht hx hs hl ha hb eq
  rw [mul_comm 2 n,pow_mul]
  let T:=3^n
  have large : 729≤T := Nat.pow_le_pow_right (by decide : 0<3) h6
  change u^2<T at hs
  change 2*x^2+4*u*T=T^2+2*u^2+1 at eq
  have bound : 12*u<T := by
    by_contra! h
    nlinarith
  have cy : T-1-u^2+u^2+1=T := by omega
  have ca : 2*u-1+1=2*u := by omega
  have key : 2*((T-1-u^2+T*(2*u-1))+x^2)+1=T^2 := by
    nlinarith [congrArg (fun z : ℕ => T*z) ca]
  have dy : T-u+u=T := by omega
  refine ⟨complement (a:=T-1-u^2+T*(2*u-1)) (k:=n*2) (by rw [pow_mul]; exact key)
    (concat (n:=n) ha hb (by change T-1-u^2 < T; omega)),?_,?_,?_⟩
  · change T^2≤3*x^2
    nlinarith [Nat.mul_le_mul_right T bound.le]
  · change x^2<T^2
    nlinarith
  · change (T-u)^2=x^2+(T^2-1)/2
    have H : 2*(T-u)^2+1=2*x^2+T^2 := by
      nlinarith [congrArg (fun z : ℕ => z^2) dy,congrArg (fun z : ℕ => z*u) dy]
    omega
end Window
#check Window.bridge
#print axioms Window.bridge
