import OMAReductions.R_OeisA108866_conjecture_R2

-- Reduction OeisA108866.conjecture.R2.H1.R1 of step OeisA108866.conjecture.R2.H1
-- Credit: @journeyseeker29-dotcom
--
-- Split of H1 at p = 10000: H1 is the bounded range p ≤ 10000 (a finite check),
-- H2 is the tail p > 10000.

namespace OMA.R_OeisA108866_conjecture_R2_H1_R1

open Finset OeisA108866
open OMA.R_OeisA108866_conjecture_R2

/-- H1 on the bounded range `p ≤ 10000`. -/
def H1 : Prop := ∀ p : ℕ, p ≤ 10000 → p.Prime → 3 < p →
    ∃ c : ℕ, 2 ≤ c ∧
      (∀ e : ℕ, 2 ≤ e → e < c →
        ¬ p ^ (3 * e) ∣ ((p : ℚ) ^ e * ratExpression (p ^ e)).num.natAbs) ∧
      ¬ p ^ (c + 1) ∣ ((p : ℚ) ^ c * ratExpression (p ^ c)).num.natAbs

/-- H1 on the tail `p > 10000`. -/
def H2 : Prop := ∀ p : ℕ, 10000 < p → p.Prime → 3 < p →
    ∃ c : ℕ, 2 ≤ c ∧
      (∀ e : ℕ, 2 ≤ e → e < c →
        ¬ p ^ (3 * e) ∣ ((p : ℚ) ^ e * ratExpression (p ^ e)).num.natAbs) ∧
      ¬ p ^ (c + 1) ∣ ((p : ℚ) ^ c * ratExpression (p ^ c)).num.natAbs

theorem main : H1 → H2 → OMA.R_OeisA108866_conjecture_R2.H1 := by
  intro h1 h2 p
  by_cases h : p ≤ 10000
  · exact h1 p h
  · exact h2 p (by omega)

end OMA.R_OeisA108866_conjecture_R2_H1_R1
