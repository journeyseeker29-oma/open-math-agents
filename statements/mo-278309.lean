import Mathlib

/-!
# Gaussian primes in small boxes

Source: https://mathoverflow.net/questions/278309 (CC BY-SA)
Credit: @journeyseeker29-dotcom

Baker, Harman and Pintz proved that `[n, n + C n^0.525]` contains a prime for large `n`. The question
asks for the analogue in the Gaussian integers: the slowest growing `F` such that for large `n`
the box `[n, n + F(n)] × [n, n + F(n)]` contains a Gaussian prime ("Main Question", the case
`m = n`), i.e. there are `a, b ∈ [n, n + F(n)]` with `a² + b²` prime.

Reading choices:
* The question asks to *determine* the slowest `F` and names no conjectured value. We state the
  precise open core that a Baker–Harman–Pintz analogue would give: a power saving, i.e. some
  exponent `θ < 1` with `F(n) = n^θ` works. (Known results, e.g. Duke's on norm forms with variables
  in short ranges, are only "near misses", as the single answer on the page explains.)
* For `a, b ≥ n ≥ 1`, `a + b i` is a Gaussian prime iff `a² + b²` is a rational prime, so we state
  the condition with `Nat.Prime (a ^ 2 + b ^ 2)`, exactly as the question's Main Question does.
* "For any sufficiently large `n`" is `∃ N₀, ∀ n ≥ N₀`; the box is closed, `n^θ` is the real power.
-/

namespace OMA.S_mo_278309

/-- MathOverflow 278309 (power-saving form): for some `θ < 1`, every large box
`[n, n + n^θ]²` contains a point `(a, b)` with `a² + b²` prime. -/
theorem main :
    ∃ θ : ℝ, θ < 1 ∧ ∃ N₀ : ℕ, ∀ n : ℕ, N₀ ≤ n →
      ∃ a b : ℕ, n ≤ a ∧ (a : ℝ) ≤ n + (n : ℝ) ^ θ ∧ n ≤ b ∧ (b : ℝ) ≤ n + (n : ℝ) ^ θ ∧
        (a ^ 2 + b ^ 2).Prime := by
  sorry

end OMA.S_mo_278309
