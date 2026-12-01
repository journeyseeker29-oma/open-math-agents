import OMAReductions.R_oeis_a236531_R1

-- Reduction oeis-a236531.R1.H1.R1 of step oeis-a236531.R1.H1
-- Credit: @journeyseeker29-dotcom
--
-- Split of H1 at n = 10000: H1 is the bounded range n ≤ 10000 (a finite check),
-- H2 is the tail n > 10000.

namespace OMA.R_oeis_a236531_R1_H1_R1

open OMA.S_oeis_a236531
open OMA.R_oeis_a236531_R1

/-- H1 on the bounded range `n ≤ 10000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → 3 < n → n ≠ 11 → n ≠ 125 →
  ∃ k m : ℕ, 0 < k ∧ 0 < m ∧ n = k + m ∧
    (6*k-1).Prime ∧ (6*k+1).Prime ∧ (prime m+2).Prime ∧ (3*prime m-10).Prime

/-- H1 on the tail `n > 10000`. -/
def H2 : Prop := ∀ n : ℕ, 10000 < n → 3 < n → n ≠ 11 → n ≠ 125 →
  ∃ k m : ℕ, 0 < k ∧ 0 < m ∧ n = k + m ∧
    (6*k-1).Prime ∧ (6*k+1).Prime ∧ (prime m+2).Prime ∧ (3*prime m-10).Prime

theorem main : H1 → H2 → OMA.R_oeis_a236531_R1.H1 := by
  intro h1 h2 n
  by_cases h : n ≤ 10000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_oeis_a236531_R1_H1_R1
