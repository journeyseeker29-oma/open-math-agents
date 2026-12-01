import OMAReductions.R_oeis_a037071_R1

-- Reduction oeis-a037071.R1.H1.R1 of step oeis-a037071.R1.H1
-- Credit: @journeyseeker29-dotcom
--
-- Split of H1 at n = 10000: H1 is the bounded range n ≤ 10000 (a finite check),
-- H2 is the tail n > 10000.

namespace OMA.R_oeis_a037071_R1_H1_R1


open OMA.R_oeis_a037071_R1

/-- H1 on the bounded range `n ≤ 10000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → ∃ k c q : ℕ, k ≤ n ∧ c ∈ ({1, 2, 4, 5, 7, 8} : Finset ℕ) ∧
    q + (9 - c) * 10 ^ k = (10 ^ (n + 1) / 9) * 9 ∧
    OMA.S_oeis_a037071.IsLeastPrimeWithDigits 9 n q

/-- H1 on the tail `n > 10000`. -/
def H2 : Prop := ∀ n : ℕ, 10000 < n → ∃ k c q : ℕ, k ≤ n ∧ c ∈ ({1, 2, 4, 5, 7, 8} : Finset ℕ) ∧
    q + (9 - c) * 10 ^ k = (10 ^ (n + 1) / 9) * 9 ∧
    OMA.S_oeis_a037071.IsLeastPrimeWithDigits 9 n q

theorem main : H1 → H2 → OMA.R_oeis_a037071_R1.H1 := by
  intro h1 h2 n
  by_cases h : n ≤ 10000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_oeis_a037071_R1_H1_R1
