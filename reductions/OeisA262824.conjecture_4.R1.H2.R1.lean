import OMAReductions.R_OeisA262824_conjecture_4_R1

-- Reduction OeisA262824.conjecture_4.R1.H2.R1 of step OeisA262824.conjecture_4.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 100000: H1 is the bounded range n ≤ 100000 (a finite check),
-- H2 is the tail n > 100000.

namespace OMA.R_OeisA262824_conjecture_4_R1_H2_R1


open OMA.R_OeisA262824_conjecture_4_R1

/-- H2 on the bounded range `n ≤ 100000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 100000 → 4999 < n →
    ∃ w x y z : ℕ, n = w ^ 2 + x ^ 3 + 2 * y ^ 3 + 6 * z ^ 4

/-- H2 on the tail `n > 100000`. -/
def H2 : Prop := ∀ n : ℕ, 100000 < n → 4999 < n →
    ∃ w x y z : ℕ, n = w ^ 2 + x ^ 3 + 2 * y ^ 3 + 6 * z ^ 4

theorem main : H1 → H2 → OMA.R_OeisA262824_conjecture_4_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 100000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_OeisA262824_conjecture_4_R1_H2_R1
