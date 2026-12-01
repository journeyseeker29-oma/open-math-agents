import OMAReductions.R_oeis_a401145_R1

-- Reduction oeis-a401145.R1.H2.R1 of step oeis-a401145.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 10000: H1 is the bounded range n ≤ 10000 (a finite check),
-- H2 is the tail n > 10000.

namespace OMA.R_oeis_a401145_R1_H2_R1


open OMA.R_oeis_a401145_R1

/-- H2 on the bounded range `n ≤ 10000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → 4 ≤ n → Even n →
    ∃ s : Finset ℕ, (∀ x ∈ s, 0 < x) ∧ ∑ x ∈ s, x = n ∧ Nat.Prime (n + ∏ x ∈ s, x)

/-- H2 on the tail `n > 10000`. -/
def H2 : Prop := ∀ n : ℕ, 10000 < n → 4 ≤ n → Even n →
    ∃ s : Finset ℕ, (∀ x ∈ s, 0 < x) ∧ ∑ x ∈ s, x = n ∧ Nat.Prime (n + ∏ x ∈ s, x)

theorem main : H1 → H2 → OMA.R_oeis_a401145_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 10000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_oeis_a401145_R1_H2_R1
