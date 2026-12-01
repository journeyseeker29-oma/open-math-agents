import OMAReductions.R_oeis_a387947_R3

-- Reduction oeis-a387947.R3.H3.R1 of step oeis-a387947.R3.H3
-- Credit: @journeyseeker29-dotcom
--
-- Split of H3 at t = 10000: H1 is the bounded range t ≤ 10000 (a finite check),
-- H2 is the tail t > 10000.

namespace OMA.R_oeis_a387947_R3_H3_R1


open OMA.R_oeis_a387947_R3

/-- H3 on the bounded range `t ≤ 10000`. -/
def H1 : Prop := ∀ t : ℕ, t ≤ 10000 → 0 < t →
    ∃ a b : ℕ, 0 < a ∧ (2*b+1).Prime ∧ (2*(b+2*a)+1).Prime ∧
      2*(b+2*a)+1 ≤ (if Odd t then 8 else 16)*t ∧ t ∣ a*(b+a)

/-- H3 on the tail `t > 10000`. -/
def H2 : Prop := ∀ t : ℕ, 10000 < t → 0 < t →
    ∃ a b : ℕ, 0 < a ∧ (2*b+1).Prime ∧ (2*(b+2*a)+1).Prime ∧
      2*(b+2*a)+1 ≤ (if Odd t then 8 else 16)*t ∧ t ∣ a*(b+a)

theorem main : H1 → H2 → OMA.R_oeis_a387947_R3.H3 := by
  intro h1 h2 t
  by_cases h : t ≤ 10000
  · exact h1 t h
  · exact h2 t (by omega)

end OMA.R_oeis_a387947_R3_H3_R1
