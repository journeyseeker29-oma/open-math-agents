import OMAReductions.R_Erdos101_erdos_101_R3_H2_R3_H2_R3_H3_R2_H2_R1_H2_R1

-- Credit: @journeyseeker29-dotcom
/-! Four-point cap (`Erdos101.erdos_101.R3.H2.R3.H2.R3.H3.R2.H2.R1.H2.R1.H1`): a line in
`linesWithPointsFor 4 T` meets `T` in exactly four points (`(↑L ∩ T).ncard = 4` by definition), and that
intersection is the coerced filter of `T`. -/

open EuclideanGeometry
open scoped Classical

theorem OMA.solution : OMA.R_Erdos101_erdos_101_R3_H2_R3_H2_R3_H3_R2_H2_R1_H2_R1.H1 := by
  intro T _ x _ y _ _ hL
  obtain ⟨-, hcard⟩ := hL
  have hset : ((line[ℝ, x, y] : Set ℝ²) ∩ (T : Set ℝ²)) =
      ((T.filter (fun p => p ∈ line[ℝ, x, y]) : Finset ℝ²) : Set ℝ²) := by
    ext p
    simp [and_comm]
  rw [hset, Set.ncard_coe_finset] at hcard
  convert hcard
