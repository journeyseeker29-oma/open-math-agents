import OMAReductions.R_Erdos1065_erdos_1065_parts_i_R1

-- Reduction Erdos1065.erdos_1065.parts.i.R1.H2.R1 of step Erdos1065.erdos_1065.parts.i.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at N = 10000: H1 is the bounded range N ≤ 10000 (a finite check),
-- H2 is the tail N > 10000.

namespace OMA.R_Erdos1065_erdos_1065_parts_i_R1_H2_R1


open OMA.R_Erdos1065_erdos_1065_parts_i_R1

/-- H2 on the bounded range `N ≤ 10000`. -/
def H1 : Prop := ∀ N : ℕ, N ≤ 10000 → ∃ p : ℕ, N ≤ p ∧ 5 ≤ p ∧ p.Prime ∧
    let t := (p - 1) / 2 ^ (p - 1).factorization 2
    t = 1 ∨ t.Prime

/-- H2 on the tail `N > 10000`. -/
def H2 : Prop := ∀ N : ℕ, 10000 < N → ∃ p : ℕ, N ≤ p ∧ 5 ≤ p ∧ p.Prime ∧
    let t := (p - 1) / 2 ^ (p - 1).factorization 2
    t = 1 ∨ t.Prime

theorem main : H1 → H2 → OMA.R_Erdos1065_erdos_1065_parts_i_R1.H2 := by
  intro h1 h2 N
  by_cases h : N ≤ 10000
  · exact h1 N h
  · exact h2 N (by omega)

end OMA.R_Erdos1065_erdos_1065_parts_i_R1_H2_R1
