import OMAReductions.R_OeisA234694_conjecture_3_R1

-- Reduction OeisA234694.conjecture_3.R1.H2.R1 of step OeisA234694.conjecture_3.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 100000: H1 is the bounded range n ≤ 100000 (a finite check),
-- H2 is the tail n > 100000.

namespace OMA.R_OeisA234694_conjecture_3_R1_H2_R1


open OMA.R_OeisA234694_conjecture_3_R1

/-- H2 on the bounded range `n ≤ 100000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 100000 → 4000 < n →
    ∃ k, 0 < k ∧ k < n ∧
      let m := k + Nat.nth Nat.Prime (n - k - 1)
      Nat.Prime (m - 1) ∧ Nat.Prime (Nat.nth Nat.Prime (m - 1) + m)

/-- H2 on the tail `n > 100000`. -/
def H2 : Prop := ∀ n : ℕ, 100000 < n → 4000 < n →
    ∃ k, 0 < k ∧ k < n ∧
      let m := k + Nat.nth Nat.Prime (n - k - 1)
      Nat.Prime (m - 1) ∧ Nat.Prime (Nat.nth Nat.Prime (m - 1) + m)

theorem main : H1 → H2 → OMA.R_OeisA234694_conjecture_3_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 100000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_OeisA234694_conjecture_3_R1_H2_R1
