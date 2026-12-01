import OMAReductions.R_OeisA261307_conjecture_R1

-- Reduction OeisA261307.conjecture.R1.H2.R1 of step OeisA261307.conjecture.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at n = 10000: H1 is the bounded range n ≤ 10000 (a finite check),
-- H2 is the tail n > 10000.

namespace OMA.R_OeisA261307_conjecture_R1_H2_R1

open OeisA261307
open OMA.R_OeisA261307_conjecture_R1

/-- H2 on the bounded range `n ≤ 10000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → 2 < n →
    let x := a n
    let g := Nat.gcd x (7*n+6)
    let b' := 7*(n+1+(x-g))+6
    1 < g → g < x → ¬ Nat.Prime b' → x < 2*b'.minFac → b'.minFac ≤ x-g

/-- H2 on the tail `n > 10000`. -/
def H2 : Prop := ∀ n : ℕ, 10000 < n → 2 < n →
    let x := a n
    let g := Nat.gcd x (7*n+6)
    let b' := 7*(n+1+(x-g))+6
    1 < g → g < x → ¬ Nat.Prime b' → x < 2*b'.minFac → b'.minFac ≤ x-g

theorem main : H1 → H2 → OMA.R_OeisA261307_conjecture_R1.H2 := by
  intro h1 h2 n
  by_cases h : n ≤ 10000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_OeisA261307_conjecture_R1_H2_R1
