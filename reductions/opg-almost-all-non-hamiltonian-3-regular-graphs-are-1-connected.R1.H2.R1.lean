import OMAReductions.R_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected_R1

-- Reduction opg-almost-all-non-hamiltonian-3-regular-graphs-are-1-connected.R1.H2.R1 of step opg-almost-all-non-hamiltonian-3-regular-graphs-are-1-connected.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at m = 10000: H1 is the bounded range m ≤ 10000 (a finite check),
-- H2 is the tail m > 10000.

namespace OMA.R_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected_R1_H2_R1


open OMA.R_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected_R1

/-- H2 on the bounded range `m ≤ 10000`. -/
def H1 : Prop := ∀ m : ℕ, m ≤ 10000 → 1 ≤ m → ∃ N₀ : ℕ, ∀ n ≥ N₀, 1 ≤ OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NH n ∧
    m * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NHB n ≤ (m + 1) * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NH n ∧
    m * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NH n ≤ (m + 1) * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NHB n

/-- H2 on the tail `m > 10000`. -/
def H2 : Prop := ∀ m : ℕ, 10000 < m → 1 ≤ m → ∃ N₀ : ℕ, ∀ n ≥ N₀, 1 ≤ OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NH n ∧
    m * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NHB n ≤ (m + 1) * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NH n ∧
    m * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NH n ≤ (m + 1) * OMA.S_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected.NHB n

theorem main : H1 → H2 → OMA.R_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected_R1.H2 := by
  intro h1 h2 m
  by_cases h : m ≤ 10000
  · exact h1 m h
  · exact h2 m (by omega)

end OMA.R_opg_almost_all_non_hamiltonian_3_regular_graphs_are_1_connected_R1_H2_R1
