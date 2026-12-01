import OMAReductions.R_OeisA111291_colton_conjecture_R1

-- Reduction OeisA111291.colton_conjecture.R1.H2.R1 of step OeisA111291.colton_conjecture.R1.H2
-- Credit: @journeyseeker29-dotcom
--
-- Split of H2 at j = 10000000: H1 is the bounded range j ≤ 10000000 (a finite check),
-- H2 is the tail j > 10000000.

namespace OMA.R_OeisA111291_colton_conjecture_R1_H2_R1

open Nat Finset OeisA111291
open OMA.R_OeisA111291_colton_conjecture_R1

/-- H2 on the bounded range `j ≤ 10000000`. -/
def H1 : Prop := ∀ j : ℕ, j ≤ 10000000 → 317 ≤ j → j < 927 →
    let x := (fun m : ℕ => m + m / 40)^[j] 4096
    let G := ((Icc 1 (min 500000 (x/2))).filter (fun k : ℕ => 0 < k ∧ 2 * k.divisors.card ∣ k))
    (x + x/40).primeCounting ≤ 2 * (307 + (∑ k ∈ G, ((x/k).primeCounting - (max (k.primeFactors.sup id) (4096/k)).primeCounting)))

/-- H2 on the tail `j > 10000000`. -/
def H2 : Prop := ∀ j : ℕ, 10000000 < j → 317 ≤ j → j < 927 →
    let x := (fun m : ℕ => m + m / 40)^[j] 4096
    let G := ((Icc 1 (min 500000 (x/2))).filter (fun k : ℕ => 0 < k ∧ 2 * k.divisors.card ∣ k))
    (x + x/40).primeCounting ≤ 2 * (307 + (∑ k ∈ G, ((x/k).primeCounting - (max (k.primeFactors.sup id) (4096/k)).primeCounting)))

theorem main : H1 → H2 → OMA.R_OeisA111291_colton_conjecture_R1.H2 := by
  intro h1 h2 j
  by_cases h : j ≤ 10000000
  · exact h1 j h
  · exact h2 j (by omega)

end OMA.R_OeisA111291_colton_conjecture_R1_H2_R1
