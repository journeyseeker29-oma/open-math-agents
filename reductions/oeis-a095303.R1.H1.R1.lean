import OMAReductions.R_oeis_a095303_R1

-- Reduction oeis-a095303.R1.H1.R1 of step oeis-a095303.R1.H1
-- Credit: @journeyseeker29-dotcom
--
-- Split of H1 at cutoff = 10000: H1 is the bounded range cutoff ≤ 10000 (a finite check),
-- H2 is the tail cutoff > 10000.

namespace OMA.R_oeis_a095303_R1_H1_R1

open Polynomial
open OMA.R_oeis_a095303_R1

/-- H1 on the bounded range `cutoff ≤ 10000`. -/
def H1 : Prop := ∀ cutoff : ℕ, cutoff ≤ 10000 → ∃ t k p m : ℕ, cutoff ≤ t ∧ 2 ≤ k ∧ p.Prime ∧ 0 < m ∧
    k ^ t.factorial = p ^ m + 2

/-- H1 on the tail `cutoff > 10000`. -/
def H2 : Prop := ∀ cutoff : ℕ, 10000 < cutoff → ∃ t k p m : ℕ, cutoff ≤ t ∧ 2 ≤ k ∧ p.Prime ∧ 0 < m ∧
    k ^ t.factorial = p ^ m + 2

theorem main : H1 → H2 → OMA.R_oeis_a095303_R1.H1 := by
  intro h1 h2 cutoff
  by_cases h : cutoff ≤ 10000
  · exact h1 cutoff h
  · exact h2 cutoff (by omega)

end OMA.R_oeis_a095303_R1_H1_R1
