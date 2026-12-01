import OMAReductions.R_Erdos544_erdos_544_parts_ii_R1

-- Reduction Erdos544.erdos_544.parts.ii.R1.H2.R1 of step Erdos544.erdos_544.parts.ii.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at m = 10000: H1 is the bounded range m ≤ 10000 (a finite check),
-- H2 is the tail m > 10000.

namespace OMA.R_Erdos544_erdos_544_parts_ii_R1_H2_R1

open Filter
open OMA.R_Erdos544_erdos_544_parts_ii_R1

/-- H2 on the bounded range `m ≤ 10000`. -/
def H1 : Prop := ∀ m : ℕ, m ≤ 10000 → 1 ≤ m → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∀ n : ℕ,
    (∀ G : SimpleGraph (Fin n),
      (∀ u v w : Fin n, ¬ (G.Adj u v ∧ G.Adj v w ∧ G.Adj u w)) →
      ∃ S : Finset (Fin n), S.card = k ∧ ∀ u ∈ S, ∀ v ∈ S, ¬ G.Adj u v) →
    ∀ H : SimpleGraph (Fin (n + k / m)),
      (∀ u v w : Fin (n + k / m), ¬ (H.Adj u v ∧ H.Adj v w ∧ H.Adj u w)) →
      ∃ S : Finset (Fin (n + k / m)), S.card = k + 1 ∧ ∀ u ∈ S, ∀ v ∈ S, ¬ H.Adj u v

/-- H2 on the tail `m > 10000`. -/
def H2 : Prop := ∀ m : ℕ, 10000 < m → 1 ≤ m → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∀ n : ℕ,
    (∀ G : SimpleGraph (Fin n),
      (∀ u v w : Fin n, ¬ (G.Adj u v ∧ G.Adj v w ∧ G.Adj u w)) →
      ∃ S : Finset (Fin n), S.card = k ∧ ∀ u ∈ S, ∀ v ∈ S, ¬ G.Adj u v) →
    ∀ H : SimpleGraph (Fin (n + k / m)),
      (∀ u v w : Fin (n + k / m), ¬ (H.Adj u v ∧ H.Adj v w ∧ H.Adj u w)) →
      ∃ S : Finset (Fin (n + k / m)), S.card = k + 1 ∧ ∀ u ∈ S, ∀ v ∈ S, ¬ H.Adj u v

theorem main : H1 → H2 → OMA.R_Erdos544_erdos_544_parts_ii_R1.H2 := by
  intro h1 h2 m
  by_cases h : m ≤ 10000
  · exact h1 m h
  · exact h2 m (by omega)

end OMA.R_Erdos544_erdos_544_parts_ii_R1_H2_R1
