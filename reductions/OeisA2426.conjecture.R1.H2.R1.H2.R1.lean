import OMAReductions.R_OeisA2426_conjecture_R1_H2_R1
import Mathlib.Data.Nat.Choose.Lucas
import Mathlib.Data.Nat.Choose.Central

-- Reduction OeisA2426.conjecture.R1.H2.R1.H2.R1 of step OeisA2426.conjecture.R1.H2.R1.H2
-- Credit: @journeyseeker29-dotcom

/-! Proved here: the central trinomial coefficient satisfies
`a n ≡ 1 + 2 * (number of 1-bits of n above bit 0)  (mod 4)`.
Indeed `a n = ∑ₖ C(n, 2k) C(2k, k)`, `C(2k, k) = 2 C(2k - 1, k)` for `k ≥ 1`, and by Lucas'
theorem mod 2, `C(2k - 1, k)` is odd exactly when `k` is a power of two, while
`C(n, 2 ^ (j + 1)) ≡ ⌊n / 2 ^ (j + 1)⌋ (mod 2)` is bit `j + 1` of `n`.
Hence for even `n` with an odd number of 1-bits, `a n ≡ 3 (mod 4)`; since `4 ∣ n ^ 2`, such
`n` never satisfies `a n ≡ 1 (mod n ^ 2)`. (Checked numerically against the definition for
`n < 400`.) The remaining cases are odd `n` (`H1`) and even `n` with an even number of 1-bits
above bit 0 (`H2`). -/

namespace OMA.R_OeisA2426_conjecture_R1_H2_R1_H2_R1

open OeisA2426

/-- Odd `n` with at least two distinct prime factors. -/
def H1 : Prop :=
  ∀ n : ℕ, 3 < n → n.primeFactors.Nontrivial → Odd n → ¬ a n ≡ 1 [MOD n ^ 2]

/-- Even `n` with at least two distinct prime factors and an even number of 1-bits above bit 0. -/
def H2 : Prop :=
  ∀ n : ℕ, 3 < n → n.primeFactors.Nontrivial → Even n →
    (∑ j ∈ Finset.range n, n / 2 ^ (j + 1) % 2) % 2 = 0 → ¬ a n ≡ 1 [MOD n ^ 2]

lemma lucas2 (N K : ℕ) :
    N.choose K % 2 = ((N % 2).choose (K % 2) * (N / 2).choose (K / 2)) % 2 :=
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  Choose.choose_modEq_choose_mod_mul_choose_div_nat

lemma choose_pow_two_mod (n i : ℕ) : n.choose (2 ^ i) % 2 = n / 2 ^ i % 2 := by
  induction i generalizing n with
  | zero => simp
  | succ i ih =>
    have h1 : 2 ^ (i + 1) % 2 = 0 := by rw [pow_succ]; simp
    have h2 : 2 ^ (i + 1) / 2 = 2 ^ i := by rw [pow_succ]; simp
    rw [lucas2, h1, h2, Nat.choose_zero_right, one_mul, ih, Nat.div_div_eq_div_mul, ← pow_succ']

lemma q_even (q : ℕ) (hq : 1 ≤ q) :
    (2 * (2 * q) - 1).choose (2 * q) % 2 = (2 * q - 1).choose q % 2 := by
  rw [lucas2]
  have h1 : (2 * (2 * q) - 1) % 2 = 1 := by omega
  have h2 : (2 * (2 * q) - 1) / 2 = 2 * q - 1 := by omega
  have h3 : (2 * q) % 2 = 0 := by omega
  have h4 : (2 * q) / 2 = q := by omega
  rw [h1, h2, h3, h4, Nat.choose_zero_right, one_mul]

lemma q_odd (q : ℕ) (hq : 1 ≤ q) : (2 * (2 * q + 1) - 1).choose (2 * q + 1) % 2 = 0 := by
  rw [lucas2]
  have h1 : (2 * (2 * q + 1) - 1) % 2 = 1 := by omega
  have h2 : (2 * (2 * q + 1) - 1) / 2 = 2 * q := by omega
  have h3 : (2 * q + 1) % 2 = 1 := by omega
  have h4 : (2 * q + 1) / 2 = q := by omega
  rw [h1, h2, h3, h4, Nat.choose_self, one_mul, ← Nat.centralBinom_eq_two_mul_choose]
  obtain ⟨c, hc⟩ := Nat.two_dvd_centralBinom_of_one_le hq
  rw [hc]
  simp

lemma q_pow (j : ℕ) : (2 * 2 ^ j - 1).choose (2 ^ j) % 2 = 1 := by
  induction j with
  | zero => decide
  | succ j ih => rw [pow_succ', q_even (2 ^ j) Nat.one_le_two_pow, ih]

lemma q_not_pow (k : ℕ) : 1 ≤ k → (∀ j, k ≠ 2 ^ j) → (2 * k - 1).choose k % 2 = 0 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro hk hnp
    rcases Nat.even_or_odd' k with ⟨q, rfl | rfl⟩
    · have hq : 1 ≤ q := by omega
      rw [q_even q hq]
      exact ih q (by omega) hq (fun j hj => hnp (j + 1) (by rw [hj, pow_succ']))
    · rcases Nat.eq_zero_or_pos q with h0 | hq
      · subst h0; exact absurd rfl (hnp 0)
      · exact q_odd q hq

lemma central (m : ℕ) (hm : 1 ≤ m) : (2 * m).choose m = 2 * (2 * m - 1).choose m := by
  obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
  have h1 : 2 * (t + 1) = (2 * t + 1) + 1 := by ring
  have h2 : 2 * (t + 1) - 1 = 2 * t + 1 := by omega
  rw [h2, h1, Nat.choose_succ_succ', Nat.choose_symm_of_eq_add (show 2 * t + 1 = t + (t + 1) by ring)]
  ring

lemma mul_mod_two (x y : ℕ) : x * y % 2 = (x % 2) * (y % 2) := by
  rcases Nat.mod_two_eq_zero_or_one x with h | h <;>
    rcases Nat.mod_two_eq_zero_or_one y with h' | h' <;> simp [Nat.mul_mod, h, h']

lemma key (n : ℕ) :
    ∑ k ∈ Finset.range (n / 2), (n.choose (2 * (k + 1)) % 2) * ((2 * (k + 1) - 1).choose (k + 1) % 2)
      = ∑ j ∈ Finset.range n, n / 2 ^ (j + 1) % 2 := by
  have step1 : ∀ k ∈ Finset.range (n / 2), (2 * (k + 1) - 1).choose (k + 1) % 2 =
      ∑ j ∈ Finset.range n, if k + 1 = 2 ^ j then 1 else 0 := by
    intro k hk
    rw [Finset.mem_range] at hk
    by_cases h : ∃ j, k + 1 = 2 ^ j
    · obtain ⟨j, hj⟩ := h
      have hjn : j < n := by
        have h1 : 2 ^ j < 2 ^ n := by
          have := @Nat.lt_two_pow_self n
          omega
        exact (Nat.pow_lt_pow_iff_right (by norm_num)).mp h1
      rw [hj, q_pow]
      have hinj : ∀ j', (2 ^ j = 2 ^ j') ↔ (j = j') := fun j' =>
        (Nat.pow_right_injective (le_refl 2)).eq_iff
      simp only [hinj]
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr hjn)]
    · push_neg at h
      rw [q_not_pow (k + 1) (by omega) h]
      exact (Finset.sum_eq_zero (fun j _ => if_neg (h j))).symm
  rw [Finset.sum_congr rfl (fun k hk => by rw [step1 k hk])]
  simp only [Finset.mul_sum, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have hpos : 1 ≤ 2 ^ j := Nat.one_le_two_pow
  have hcond : ∀ k, (k + 1 = 2 ^ j) ↔ (k = 2 ^ j - 1) := fun k => by omega
  simp only [hcond]
  rw [Finset.sum_ite_eq']
  split_ifs with hmem
  · rw [show 2 * (2 ^ j - 1 + 1) = 2 ^ (j + 1) by rw [pow_succ']; omega, choose_pow_two_mod]
  · rw [Finset.mem_range] at hmem
    have hlt : n < 2 ^ (j + 1) := by rw [pow_succ']; omega
    rw [Nat.div_eq_of_lt hlt]
    simp

lemma a_mod_four (n : ℕ) :
    a n % 4 = (1 + 2 * ((∑ j ∈ Finset.range n, n / 2 ^ (j + 1) % 2) % 2)) % 4 := by
  have hsplit : a n = 2 * (∑ k ∈ Finset.range (n / 2),
      n.choose (2 * (k + 1)) * (2 * (k + 1) - 1).choose (k + 1)) + 1 := by
    unfold OeisA2426.a
    rw [Finset.sum_range_succ', Finset.mul_sum]
    congr 1
    · apply Finset.sum_congr rfl
      intro k _
      rw [central (k + 1) (by omega)]
      ring
    · simp
  have hmod : (∑ k ∈ Finset.range (n / 2),
      n.choose (2 * (k + 1)) * (2 * (k + 1) - 1).choose (k + 1)) % 2 =
      (∑ j ∈ Finset.range n, n / 2 ^ (j + 1) % 2) % 2 := by
    rw [Finset.sum_nat_mod, Finset.sum_congr rfl (fun k _ => mul_mod_two _ _), key]
  rw [hsplit]
  omega

theorem main : H1 → H2 → OMA.R_OeisA2426_conjecture_R1_H2_R1.H2 := by
  intro h1 h2 n hn hnt hcong
  rcases Nat.even_or_odd n with he | ho
  · by_cases hs : (∑ j ∈ Finset.range n, n / 2 ^ (j + 1) % 2) % 2 = 0
    · exact h2 n hn hnt he hs hcong
    · have hs1 : (∑ j ∈ Finset.range n, n / 2 ^ (j + 1) % 2) % 2 = 1 := by omega
      have h4 := a_mod_four n
      rw [hs1] at h4
      have hdiv : 4 ∣ n ^ 2 := by
        obtain ⟨t, rfl⟩ := he
        exact ⟨t ^ 2, by ring⟩
      have h41 := hcong.of_dvd hdiv
      unfold Nat.ModEq at h41
      omega
  · exact h1 n hn hnt ho hcong

end OMA.R_OeisA2426_conjecture_R1_H2_R1_H2_R1
