import OMAReductions.R_JugglerConjecture_juggler_conjecture_R1

-- Reduction JugglerConjecture.juggler_conjecture.R1.H2.R1 of step JugglerConjecture.juggler_conjecture.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 100000: H1 is the bounded range n ≤ 100000 (a finite check),
-- H2 is the tail n > 100000.

namespace OMA.R_JugglerConjecture_juggler_conjecture_R1_H2_R1


open OMA.R_JugglerConjecture_juggler_conjecture_R1

/-- H2 on the bounded range `n ≤ 100000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 100000 → 1000 < n → ∃ m, JugglerConjecture.jugglerStep^[m] n = 1

/-- H2 on the tail `n > 100000`. -/
def H2 : Prop := ∀ n : ℕ, 100000 < n → 1000 < n → ∃ m, JugglerConjecture.jugglerStep^[m] n = 1

theorem main : H1 → H2 → OMA.R_JugglerConjecture_juggler_conjecture_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 100000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_JugglerConjecture_juggler_conjecture_R1_H2_R1
