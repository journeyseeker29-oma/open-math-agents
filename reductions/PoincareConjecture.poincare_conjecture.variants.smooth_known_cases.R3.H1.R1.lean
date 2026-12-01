import OMAReductions.R_PoincareConjecture_poincare_conjecture_variants_smooth_known_cases_R3

-- Reduction PoincareConjecture.poincare_conjecture.variants.smooth_known_cases.R3.H1.R1 of step PoincareConjecture.poincare_conjecture.variants.smooth_known_cases.R3.H1
-- Credit: @journeyseeker29-dotcom
--
-- Split of H1 at n = 10000: H1 is the bounded range n ≤ 10000 (a finite check),
-- H2 is the tail n > 10000.

namespace OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_known_cases_R3_H1_R1

open Metric Set Filter PoincareConjecture IsManifold InnerProductSpace
open scoped Manifold ContDiff ContinuousMap Topology EuclideanGeometry RealInnerProductSpace
open scoped unitInterval in
open OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_known_cases_R3

/-- H1 on the bounded range `n ≤ 10000`. -/
def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → n ∈ ({1, 2, 3, 5} : Set ℕ) → SmoothConjectureFor.{0} n

/-- H1 on the tail `n > 10000`. -/
def H2 : Prop := ∀ n : ℕ, 10000 < n → n ∈ ({1, 2, 3, 5} : Set ℕ) → SmoothConjectureFor.{0} n

theorem main : H1 → H2 → OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_known_cases_R3.H1 := by
  intro h1 h2 n
  by_cases h : n ≤ 10000
  · exact h1 n h
  · exact h2 n (by omega)

end OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_known_cases_R3_H1_R1
