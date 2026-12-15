import FinalStrong

namespace Pohl
open Windows Layout

private theorem cubic (x b g t : ℕ) (large : 27 ≤ g) (lo : 2*b+g ≤ x)
    (hi : b ≤ 2*t+g) (rel : t^3=g^4) :
    x^3 ≤ 125*(x-2*b)^4 := by
  let δ := x-2*b
  have gd : g ≤ δ := by unfold δ; omega
  have lt : x ≤ 4*t+3*δ := by unfold δ; omega
  change x^3 ≤ 125*δ^4
  by_cases small : 3*δ ≤ t
  · calc
      _ ≤ (5*t)^3 := Nat.pow_le_pow_left (by omega) _
      _ = 125*g^4 := by rw [Nat.mul_pow,rel]
      _ ≤ _ := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left gd _)
  · calc
      _ ≤ (15*δ)^3 := Nat.pow_le_pow_left (by omega) _
      _ = 125*(δ^3*27) := by ring
      _ ≤ 125*(δ^3*δ) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (by omega))
      _ = _ := by ring

private theorem scales (k : ℕ) : (scale k)^3 = (surplus k)^4 := by
  unfold scale surplus
  rw [← Nat.pow_mul, ← Nat.pow_mul]
  congr 1
  ring

theorem power_gap (C : ℤ) (N : ℕ) :
    ∃ n : ℕ, N < n ∧ Barrier.Composite n ∧ Squarefree n ∧
      (∀ p : ℕ, Nat.Prime p → p ∣ n → N < p) ∧ C < D n ∧
      0 < D n ∧ (L₁ n : ℤ)^3 ≤ 125*(D n)^4 := by
  obtain ⟨d,⟨alpha⟩⟩ := Late.data ShortBridge.short_unconditional (C.toNat+N+27)
  obtain ⟨s,g,sf⟩ := Strong.construct_sf ShortBridge.short_unconditional
    Sift.distribution Sift.linear_unconditional alpha
  obtain ⟨l,b,comp,ll,kl,low,up,gap⟩ := Grid.lengths g
  have v := value ll kl
  have bd := twice_D_le (A s*B s)
  have hg := d.large
  have sm : N ≤ lengthOf d := by unfold lengthOf; omega
  refine ⟨A s*B s,by omega,comp,sf,?_,by omega,by omega,?_⟩
  · intro p hp dv
    exact Nat.lt_of_not_ge (fun le => hp.ne_one (roughAB g.arith p dv (Nat.le_trans le sm)))
  · have q := d.qmax
    have h := d.near
    have bnd := cubic l b (surplus d.k) (scale d.k) (by omega) (by omega) (by omega) (scales d.k)
    have sub : (l:ℤ) - 2*(b:ℤ) = ((l-2*b:ℕ):ℤ) := by omega
    rw [unique (first _) ll, v, sub]
    exact_mod_cast bnd

end Pohl
#check Pohl.power_gap
#print axioms Pohl.power_gap

namespace PowerAudit
def chain (n k m : Nat) (d e : Nat → Nat) : Prop :=
  d 0 = 0 ∧ e 0 = 0 ∧ ∀ i, i < m →
    d (i+1) * e (i+1) = (i+1) * n ∧
    d i + 2 ≤ d (i+1) ∧ e i + k ≤ e (i+1)
def longest (n k m : Nat) : Prop :=
  (∃ d e, chain n k m d e) ∧ ∀ l, (∃ d e, chain n k l d e) → l ≤ m
theorem checked : ∀ (C : Int) (N : Nat), ∃ n a b : Nat,
    N < n ∧ (∃ u v : Nat, 1 < u ∧ 1 < v ∧ n=u*v) ∧
    (∀ p : Nat, Nat.Prime p → p ∣ n → N < p ∧ ¬ (p*p ∣ n)) ∧
    longest n 1 a ∧ longest n 2 b ∧
    C < (a : Int) - 2 * (b : Int) ∧ 0 < (a : Int) - 2 * (b : Int) ∧
    (a : Int)^3 ≤ 125 * ((a : Int) - 2 * (b : Int))^4 := by
  intro C N
  obtain ⟨n,nl,comp,sf,far,gap,pos,pow⟩ := Pohl.power_gap C N
  exact ⟨n,Pohl.L₁ n,Pohl.L₂ n,nl,comp,
    fun p hp dv => ⟨far p hp dv, Nat.squarefree_iff_prime_squarefree.mp sf p hp⟩,
    Pohl.first n,Pohl.second n,gap,pos,pow⟩
end PowerAudit
#check PowerAudit.checked
#print axioms PowerAudit.checked
