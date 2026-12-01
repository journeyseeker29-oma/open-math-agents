import OMAReductions.R_Erdos393_erdos_393_R2

-- Reduction Erdos393.erdos_393.R2.H2.R1 of step Erdos393.erdos_393.R2.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at M = 10000: H1 is the bounded range M ≤ 10000 (a finite check),
-- H2 is the tail M > 10000.

namespace OMA.R_Erdos393_erdos_393_R2_H2_R1

open Filter
open scoped Nat
open OMA.R_Erdos393_erdos_393_R2

/-- H2 on the bounded range `M ≤ 10000`. -/
def H1 : Prop := ∀ M : ℕ, M ≤ 10000 → ∀ᶠ n in atTop, ∀ m : ℕ, 1 ≤ m → m ≤ M → ∀ a : ℕ, ∀ s ⊆ Finset.Icc a (a + m),
    a ∈ s → a + m ∈ s → ∏ i ∈ s, i ≠ n !

/-- H2 on the tail `M > 10000`. -/
def H2 : Prop := ∀ M : ℕ, 10000 < M → ∀ᶠ n in atTop, ∀ m : ℕ, 1 ≤ m → m ≤ M → ∀ a : ℕ, ∀ s ⊆ Finset.Icc a (a + m),
    a ∈ s → a + m ∈ s → ∏ i ∈ s, i ≠ n !

theorem main : H1 → H2 → OMA.R_Erdos393_erdos_393_R2.H2 := by
  intro h1 h2 M
  by_cases h : M ≤ 10000
  · exact h1 M h
  · exact h2 M (by omega)

end OMA.R_Erdos393_erdos_393_R2_H2_R1
