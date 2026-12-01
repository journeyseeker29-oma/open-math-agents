import OMAReductions.R_OeisA238585_conjecture_5_R1

-- Reduction OeisA238585.conjecture_5.R1.H2.R1 of step OeisA238585.conjecture_5.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 1000000: H1 is the bounded range n ≤ 1000000 (a finite check),
-- H2 is the tail n > 1000000.

namespace OMA.R_OeisA238585_conjecture_5_R1_H2_R1


open OMA.R_OeisA238585_conjecture_5_R1

/-- H2 on the bounded range `n ≤ 1000000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 1000000 → 10000 < n → n ≠ 18 →
    ∃ p : ℕ, p < n ∧ p.Prime ∧
      Nat.Prime (Nat.nth Nat.Prime (p - 1) ^ 2 + Nat.nth Nat.Prime (n - 1) ^ 2 - 1)

/-- H2 on the tail `n > 1000000`. -/
def H2 : Prop := ∀ n : ℕ, 1000000 < n → 10000 < n → n ≠ 18 →
    ∃ p : ℕ, p < n ∧ p.Prime ∧
      Nat.Prime (Nat.nth Nat.Prime (p - 1) ^ 2 + Nat.nth Nat.Prime (n - 1) ^ 2 - 1)

theorem main : H1 → H2 → OMA.R_OeisA238585_conjecture_5_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 1000000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_OeisA238585_conjecture_5_R1_H2_R1
