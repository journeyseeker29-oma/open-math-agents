import OMAReductions.R_oeis_a024677_R1

-- Reduction oeis-a024677.R1.H2.R1 of step oeis-a024677.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at p = 10000: H1 is the bounded range p ≤ 10000 (a finite check),
-- H2 is the tail p > 10000.

namespace OMA.R_oeis_a024677_R1_H2_R1

open OMA.S_oeis_a024677
open OMA.R_oeis_a024677_R1

/-- H2 on the bounded range `p ≤ 10000`. -/
def H1 : Prop := ∀ p : ℕ, p ≤ 10000 → p.Prime → 5 ≤ p → {n : ℕ | 1 ≤ n ∧ a n = p}.Infinite

/-- H2 on the tail `p > 10000`. -/
def H2 : Prop := ∀ p : ℕ, 10000 < p → p.Prime → 5 ≤ p → {n : ℕ | 1 ≤ n ∧ a n = p}.Infinite

theorem main : H1 → H2 → OMA.R_oeis_a024677_R1.H2 := by
  intro h1 h2 p
  by_cases h : p ≤ 10000
  · exact h1 p h
  · exact h2 p (by omega)

end OMA.R_oeis_a024677_R1_H2_R1
