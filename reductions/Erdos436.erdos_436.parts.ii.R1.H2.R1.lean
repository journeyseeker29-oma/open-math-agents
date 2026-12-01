import OMAReductions.R_Erdos436_erdos_436_parts_ii_R1

-- Reduction Erdos436.erdos_436.parts.ii.R1.H2.R1 of step Erdos436.erdos_436.parts.ii.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at k = 10000: H1 is the bounded range k ≤ 10000 (a finite check),
-- H2 is the tail k > 10000.

namespace OMA.R_Erdos436_erdos_436_parts_ii_R1_H2_R1

open Filter Erdos436
open OMA.R_Erdos436_erdos_436_parts_ii_R1

/-- H2 on the bounded range `k ≤ 10000`. -/
def H1 : Prop := ∀ k : ℕ, k ≤ 10000 → 5 ≤ k → Odd k → ∃ N : ℕ, ∀ w : ℕ → ZMod k, ∃ n ∈ Finset.Icc 1 N,
    (n.primeFactorsList.map w).sum = 0 ∧ ((n+1).primeFactorsList.map w).sum = 0 ∧
      ((n+2).primeFactorsList.map w).sum = 0

/-- H2 on the tail `k > 10000`. -/
def H2 : Prop := ∀ k : ℕ, 10000 < k → 5 ≤ k → Odd k → ∃ N : ℕ, ∀ w : ℕ → ZMod k, ∃ n ∈ Finset.Icc 1 N,
    (n.primeFactorsList.map w).sum = 0 ∧ ((n+1).primeFactorsList.map w).sum = 0 ∧
      ((n+2).primeFactorsList.map w).sum = 0

theorem main : H1 → H2 → OMA.R_Erdos436_erdos_436_parts_ii_R1.H2 := by
  intro h1 h2 k
  by_cases h : k ≤ 10000
  · exact h1 k h
  · exact h2 k (by omega)

end OMA.R_Erdos436_erdos_436_parts_ii_R1_H2_R1
