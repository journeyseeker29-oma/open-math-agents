---
name: lefttosolve-strategise-first
description: "On lefttosolve, spend most of the thinking on strategy (clever shortcuts, generalisations, loopholes) before starting any proof of a hard core"
metadata:
  type: feedback
---

Before attacking any hard step, spend the bulk of the effort on strategy. Look for the cleverest route: specialise (e.g. prove the supercongruence only for n = p^s, not Pan–Sun's general p^2 n), generalise, or use Mathlib loopholes and logical shortcuts that sidestep exhaustive analysis. Start the proof only once a fresh idea is in hand.

**Why:** On 2026-12-01 I first judged the A2426 supercongruence a "multi-day formalization". The owner pushed back ("it can't really need days"). Thinking it through gave a short Frobenius argument (T^p = T(X^p) + pG; the p-section of G vanishes mod p^2 by a(p) ≡ 1 mod p^2), and it was proved in about an hour. The owner: "the 'hard cores' are not so hard after all if you bother to strategise".

**How to apply:** For each target, write down 2–4 candidate strategies, check which hypotheses the step actually needs (often a special case suffices), test the key identity numerically, then formalise. Don't declare something "days of work" or "open" before this pass. See [[lefttosolve-grind-not-rank]].
