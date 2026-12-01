import OMAReductions.R_oeis_a327943_R1

-- Reduction oeis-a327943.R1.H2.R1 of step oeis-a327943.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at k = 10000: H1 is the bounded range k ≤ 10000 (a finite check),
-- H2 is the tail k > 10000.

namespace OMA.R_oeis_a327943_R1_H2_R1


open OMA.R_oeis_a327943_R1

/-- H2 on the bounded range `k ≤ 10000`. -/
def H1 : Prop := ∀ k : ℕ, k ≤ 10000 → 3 ≤ k → ∀ B : ℕ, ∃ m q : ℕ,
  0 < m ∧ q ∈ m.primeFactors ∧ B < q ∧
  ∀ p ∈ m.primeFactors,
    (k : ℤ)^(m / p^(m.factorization p)) ≡ 1-k [ZMOD (p : ℤ)] ∧
    (1-(k : ℤ))^p ≡ 1-k [ZMOD (p : ℤ)^(m.factorization p)]

/-- H2 on the tail `k > 10000`. -/
def H2 : Prop := ∀ k : ℕ, 10000 < k → 3 ≤ k → ∀ B : ℕ, ∃ m q : ℕ,
  0 < m ∧ q ∈ m.primeFactors ∧ B < q ∧
  ∀ p ∈ m.primeFactors,
    (k : ℤ)^(m / p^(m.factorization p)) ≡ 1-k [ZMOD (p : ℤ)] ∧
    (1-(k : ℤ))^p ≡ 1-k [ZMOD (p : ℤ)^(m.factorization p)]

theorem main : H1 → H2 → OMA.R_oeis_a327943_R1.H2 := by
  intro h1 h2 k
  by_cases h : k ≤ 10000
  · exact h1 k h
  · exact h2 k (by omega)

end OMA.R_oeis_a327943_R1_H2_R1
