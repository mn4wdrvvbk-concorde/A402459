import Descent
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Data.Int.ModEq

namespace Tower
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
private def choices (v : ℕ) : Prop :=
  v=1 ∨ v=7 ∨ v=19 ∨ v=37 ∨ v=55 ∨ v=52 ∨ v=16 ∨ v=61

private theorem possibilities {d : ℕ} (h : d ∣ 1906399371247) : choices (d%81) := by
  have P (a p : ℕ) (hp : Nat.Prime p) (e : a ∣ p) : a=1 ∨ a=p :=
    (Nat.dvd_prime hp).mp e
  rw [show 1906399371247=7*(19*(37*(19441*19927))) by decide] at h
  obtain ⟨a,r,ha,hr,rfl⟩ := Nat.dvd_mul.mp h
  obtain ⟨b,s,hb,hs,rfl⟩ := Nat.dvd_mul.mp hr
  obtain ⟨c,t,hc,ht,rfl⟩ := Nat.dvd_mul.mp hs
  obtain ⟨e,f,he,hf,rfl⟩ := Nat.dvd_mul.mp ht
  have A := P _ _ (by norm_num : Nat.Prime 7) ha
  have B := P _ _ (by norm_num : Nat.Prime 19) hb
  have C := P _ _ (by norm_num : Nat.Prime 37) hc
  have E := P _ _ (by norm_num : Nat.Prime 19441) he
  have F := P _ _ (by norm_num : Nat.Prime 19927) hf
  unfold choices
  rcases A with rfl|rfl <;> rcases B with rfl|rfl <;> rcases C with rfl|rfl <;>
    rcases E with rfl|rfl <;> rcases F with rfl|rfl <;> decide

private theorem side {t T V d : ℕ} (ht : 3≤t) (hT : T=3^(3^t))
    (hV : 4*V=T+1) (hd : d ∣ V) (dd : d ∣ D 3 t) : choices (d%81) := by
  obtain ⟨e,he⟩ := dd
  obtain ⟨a,b,ab,ad,_,ha,_⟩ := descend Nat.prime_three (by decide) ht he.symm
  have hv := dvd_trans ad hd
  have hu : 3^27-1 ∣ T-1 := by
    rw [hT]
    obtain ⟨k,hk⟩ := (show 27 ∣ 3^t from pow_dvd_pow 3 ht)
    rw [hk,pow_mul]
    exact ⟨∑ i ∈ Finset.range k, (3^27)^i,by rw [mul_comm,geom_sum_mul_of_one_le (by decide : 1≤(3:ℕ)^27)]⟩
  have hc : Nat.Coprime a ((3^27-1)/2) := by
    have h1 : (3^27-1)/2 ∣ 2*V-1 := by
      obtain ⟨q,hq⟩ := hu
      exact ⟨q,by omega⟩
    apply Nat.Coprime.of_dvd_left hv
    apply Nat.Coprime.of_dvd_right h1
    rw [show 2*V-1=V+(V-1) by omega]
    simp
    exact (show Nat.Coprime (V-1+1) (V-1) by simp) |> fun e => by rwa [show V-1+1=V by omega] at e
  have hdiv : a ∣ ((3^27-1)/2)*1906399371247 := by
    rw [show ((3^27-1)/2)*1906399371247 = D 3 3 by decide]
    exact ⟨b,ab.symm⟩
  have h := possibilities (hc.dvd_of_dvd_mul_left hdiv)
  change a%81=d%81 at ha
  rw [← ha]
  exact h
private def roots (g : ℕ) : Prop := g=34 ∨ g=67 ∨ g=76 ∨ g=79

private theorem seed {g h T u : ℕ} (ht : 243 ∣ T) (hg : g%3=1)
    (hu : u%729=20 ∨ u%729=142 ∨ u%729=412)
    (he : u+g+h=T) (hp : 8*(g*h)+1=T^2) : roots (g%81) := by
  have H : 8*g*(g+u)%243=1 := by
    obtain ⟨k,hk⟩ := ht
    have e : 8*g*(g+u)+T^2=1+8*g*T := by rw [← he] at hp ⊢; nlinarith
    have a : T^2%243=0 := by rw [hk,pow_two]; simp [Nat.mul_mod]
    have b : 8*g*T%243=0 := by rw [hk]; simp [Nat.mul_mod]
    have w := congrArg (fun z : ℕ => z%243) e
    simpa only [Nat.add_mod _ (T^2),Nat.add_mod 1 (8*g*T),a,b,add_zero,Nat.mod_mod] using w
  have v : (8*(g%243)*(g%243+u%243))%243=1 := by
    simpa [Nat.mul_mod,Nat.add_mod] using H
  have check : ∀ z : Fin 243, z.val%3=1 →
      (8*z.val*(z.val+20)%243=1 ∨ 8*z.val*(z.val+142)%243=1 ∨
       8*z.val*(z.val+169)%243=1) →
      z.val%81=34 ∨ z.val%81=67 ∨ z.val%81=76 ∨ z.val%81=79 := by decide
  have hh : u%243=20 ∨ u%243=142 ∨ u%243=169 := by omega
  have H' := check ⟨g%243,by omega⟩ (by simp; omega) (by
    simp only
    rcases hh with a|a|a <;> rw [a] at v <;> tauto)
  unfold roots
  simp only at H'
  omega

private theorem avoid {g d v : ℕ} (hg : roots (g%81)) (hd : choices (d%81))
    (hv : (2*g*v+d)%81=0) :
    let S := 2*(d:ℤ)^2-((v:ℤ)-2*d)^2
    S ≠ 1 ∧ S ≠ -1 := by
  have e : (2*(g:ℤ)*v+d) ≡ 0 [ZMOD 81] := by
    have h := congrArg (fun z : ℕ => (z:ℤ)) hv
    push_cast at h
    exact h
  have sq : (2*(g:ℤ)*v-4*g*d)^2 ≡ (-(d:ℤ)-4*g*d)^2 [ZMOD 81] := by
    have h := e.sub_right (d:ℤ)
    rw [add_sub_cancel_right,zero_sub] at h
    exact (h.sub_right _).pow _
  have eg : (g:ℤ) ≡ ↑(g%81) [ZMOD 81] := by
    unfold Int.ModEq
    push_cast
    rw [Int.emod_emod]
  have ed : (d:ℤ) ≡ ↑(d%81) [ZMOD 81] := by
    unfold Int.ModEq
    push_cast
    rw [Int.emod_emod]
  have X := (eg.mul_left 2).pow 2
  have W := (X.mul ((ed.pow 2).mul_left 2)).sub
    ((ed.neg.sub ((eg.mul_left 4).mul ed)).pow 2)
  have reduced : ((2*(g:ℤ))^2*(2*(d:ℤ)^2)-(-d-4*(g:ℤ)*d)^2)%81 ≠
       (2*(g:ℤ))^2%81 ∧
      ((2*(g:ℤ))^2*(2*(d:ℤ)^2)-(-d-4*(g:ℤ)*d)^2)%81 ≠
       (-((2*(g:ℤ))^2))%81 := by
    have negX := X.neg
    unfold Int.ModEq at W X negX
    rw [W,X,negX]
    rcases hg with h|h|h|h <;> rcases hd with f|f|f|f|f|f|f|f <;> rw [h,f] <;> decide
  have hh := (Int.ModEq.refl ((2*(g:ℤ))^2*(2*(d:ℤ)^2))).sub sq
  constructor
  · intro h1
    apply reduced.1
    have hh' : (2*(g:ℤ))^2*(2*(d:ℤ)^2)-(2*(g:ℤ)*v-4*g*d)^2=(2*(g:ℤ))^2 := by
      linear_combination (2*(g:ℤ))^2*h1
    rw [hh'] at hh
    exact hh.symm
  · intro h1
    apply reduced.2
    have hh' : (2*(g:ℤ))^2*(2*(d:ℤ)^2)-(2*(g:ℤ)*v-4*g*d)^2= -((2*(g:ℤ))^2) := by
      linear_combination (2*(g:ℤ))^2*h1
    rw [hh'] at hh
    exact hh.symm

private theorem first {t m : ℕ} (hm : m ∣ D 3 t) : m%3=1 := by
  obtain ⟨k,hk⟩ := hm
  obtain ⟨a,b,ab,_,_,ha,_⟩ := descend Nat.prime_three (by decide) (Nat.zero_le t) hk.symm
  have ha1 : a=1 := Nat.eq_one_of_dvd_one (show a ∣ 1 from ⟨b,ab.symm⟩)
  subst a
  exact ha.symm

private theorem factor {a v d p u T : ℕ}
    (hu : 0<u) (hs : u+a*d+v*p=T) (hU : 2*(a*v)+1=T) (hV : 4*(d*p)=T+1)
    (h1 : let S := 2*(d:ℤ)^2-((v:ℤ)-2*d)^2; S≠1 ∧ S≠ -1)
    (h2 : let R := 2*(p:ℤ)^2-((a:ℤ)-2*p)^2; R≠1 ∧ R≠ -1) :
    ¬ Nat.Prime (2*u^2-1) := by
  let S := 2*(d:ℤ)^2-((v:ℤ)-2*d)^2
  let R := 2*(p:ℤ)^2-((a:ℤ)-2*p)^2
  have e : (u:ℤ)=(a:ℤ)*v+2*d*p-a*d-v*p := by
    exact_mod_cast (show (u:ℤ)=(a:ℤ)*v+2*d*p-a*d-v*p by
      have A := congrArg (fun z : ℕ => (z:ℤ)) hs
      have B := congrArg (fun z : ℕ => (z:ℤ)) hU
      have C := congrArg (fun z : ℕ => (z:ℤ)) hV
      push_cast at A B C
      linarith)
  have f : 2*(d:ℤ)*p-a*v=1 := by
    have B := congrArg (fun z : ℕ => (z:ℤ)) hU
    have C := congrArg (fun z : ℕ => (z:ℤ)) hV
    push_cast at B C
    linarith
  have hp : S*R=((2*u^2-1:ℕ):ℤ) := by
    rw [Nat.cast_sub (by nlinarith : 1≤2*u^2)]
    push_cast
    rw [e]
    calc
      _ = 2*((a:ℤ)*v+2*d*p-a*d-v*p)^2-(2*(d:ℤ)*p-a*v)^2 := by unfold S R; ring
      _ = _ := by rw [f]; ring
  have H := congrArg Int.natAbs hp
  rw [Int.natAbs_mul,Int.natAbs_natCast] at H
  have s : S.natAbs≠1 := by change S≠1 ∧ S≠ -1 at h1; omega
  have r : R.natAbs≠1 := by change R≠1 ∧ R≠ -1 at h2; omega
  intro pp
  rcases (Nat.dvd_prime pp).mp (show S.natAbs ∣ 2*u^2-1 from ⟨_,H.symm⟩) with w|w
  · exact s w
  · rw [w] at H
    exact r (Nat.mul_left_cancel pp.pos (by simpa using H : (2*u^2-1)*R.natAbs=(2*u^2-1)*1))

theorem composite {t T u g h : ℕ} (ht : 3≤t) (hT : T=3^(3^t)) (hu : 0<u)
    (hr : u%729=20 ∨ u%729=142 ∨ u%729=412)
    (he : u+g+h=T) (hp : g*h=D 3 t) : ¬ Nat.Prime (2*u^2-1) := by
  have ht0 : 243 ∣ T := by
    rw [hT]
    exact pow_dvd_pow 3 (show 5≤3^t from le_trans (show 5≤3^3 by decide) (Nat.pow_le_pow_right (by decide) ht))
  have hn : T^2=N 3 t := by rw [hT,← pow_mul,mul_comm,pow_mul]; rfl
  have hm : T%4=3 := by
    obtain ⟨k,hk⟩ := (show Odd (3:ℕ) by decide).pow (n:=t)
    rw [hT,hk,pow_succ,pow_mul,Nat.mul_mod,Nat.pow_mod]
    simp
  have hd : 8*(g*h)+1=T^2 := by
    rw [hp,eight,← hn]; have : 1≤T^2 := by nlinarith
    omega
  have hg := seed ht0 (first (show g ∣ D 3 t from ⟨h,hp.symm⟩)) hr he hd
  have hh := seed ht0 (first (show h ∣ D 3 t from ⟨g,by rw [← hp,mul_comm]⟩)) hr
      (by omega : u+h+g=T) (by rwa [mul_comm h g])
  let U := (T-1)/2
  let V := (T+1)/4
  have hU : 2*U+1=T := by unfold U; omega
  have hV : 4*V=T+1 := by unfold V; omega
  have eq : U*V=g*h := by
    have B := congrArg (fun z : ℕ => z*(4*V)) hU
    have C := congrArg (fun z : ℕ => T*z) hV
    nlinarith
  obtain ⟨a,d,⟨v,hv⟩,⟨p,hp'⟩,ad⟩ := Nat.dvd_mul.mp (show g ∣ U*V from ⟨h,eq⟩)
  have vp : v*p=h := by
    apply Nat.mul_left_cancel (show 0<g by by_contra! h; simp [show g=0 by omega] at hg; unfold roots at hg; omega)
    rw [← eq,hv,hp',← ad]
    ring
  have hD : V ∣ D 3 t := ⟨U,by rw [mul_comm V,eq,hp]⟩
  have dV : d ∣ V := ⟨p,hp'⟩
  have pV : p ∣ V := ⟨d,by rw [hp',mul_comm]⟩
  have ds := side ht hT hV dV (dvd_trans dV hD)
  have ps := side ht hT hV pV (dvd_trans pV hD)
  rw [hv] at hU
  rw [hp'] at hV
  have div : 81 ∣ T := dvd_trans (by decide : 81 ∣ 243) ht0
  have A : (2*g*v+d)%81=0 := by
    rw [← ad,show 2*(a*d)*v+d=(2*(a*v)+1)*d by ring,hU]
    exact Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left div _)
  have B : (2*h*a+p)%81=0 := by
    rw [← vp,show 2*(v*p)*a+p=(2*(a*v)+1)*p by ring,hU]
    exact Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left div _)
  exact factor hu (by rw [ad,vp];exact he : u+a*d+v*p=T) hU hV (avoid hg ds A) (avoid hh ps B)
end Tower
#check Tower.composite
#print axioms Tower.composite
