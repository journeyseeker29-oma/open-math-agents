import OMAReductions.R_oeis_a350021_R1

-- Reduction oeis-a350021.R1.H2.R1 of step oeis-a350021.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 10000: H1 is the bounded range n ≤ 10000 (a finite check),
-- H2 is the tail n > 10000.

namespace OMA.R_oeis_a350021_R1_H2_R1


open OMA.R_oeis_a350021_R1

/-- H2 on the bounded range `n ≤ 10000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → 250 < n →
    ∃ w x y z k : ℕ, x = y + 2 ^ k ∧ w ^ 4 + x ^ 2 + y ^ 2 + z ^ 2 = n

/-- H2 on the tail `n > 10000`. -/
def H2 : Prop := ∀ n : ℕ, 10000 < n → 250 < n →
    ∃ w x y z k : ℕ, x = y + 2 ^ k ∧ w ^ 4 + x ^ 2 + y ^ 2 + z ^ 2 = n

theorem main : H1 → H2 → OMA.R_oeis_a350021_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 10000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_oeis_a350021_R1_H2_R1
