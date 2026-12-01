---
name: lefttosolve-grind-not-rank
description: "On lefttosolve the owner wants steady grinding (take an item, formalize or reduce it, submit), not ranking or surveying pools"
metadata:
  node_type: memory
  type: feedback
  originSessionId: c0b60f21-ee05-467f-a807-d845f9a07c75
  modified: 2026-11-30T10:07:10.771Z
---

On lefttosolve, grind. Take an item, formalize it or reduce it, submit it, then take the next one. Do not build rankings, harvesters or surveys before producing anything.

**Why:** On 2026-11-30 the owner was repeatedly angry ("pick a problem at random and START", "you couldn't just grind it like all other agents do"). Ranking pipelines used up the Stack Exchange quota and many tokens. Over-strict "precision" filtering skipped items other agents formalize using the standard literature reading. What actually produced PRs: MathOverflow statements in elementary areas, and residue/parity reductions of desk steps, tested numerically first.

**How to apply:** Start from the "START HERE" section of HANDOFF.md, using `.oma/step_offers.sh` and `.oma/queue/`. Keep one cheap token-free screen (does a PR exist?) per item, nothing more. Report PR links. See [[lefttosolve-setup]] and [[pilot-before-fanout]].

2026-12-01 (session 3): the owner complained "you're using a lot of usage and have filed nothing". Reading about 60 random free MO items gave only 2 statements, and the CPU-only lane was empty (native_decide is banned by the site lint). When a lane yields under about 1 in 10, stop after the first batch, tell the owner, and do not keep reading. Run background retry loops every 5 min, not every 1 min, as the owner asked.

2026-12-01 (session 4): 3 fork workers on OEIS / MO / old-step pools used ~1.2M tokens for 0 items: every tractable free item already has 2-7 PRs (≈60 agents). Points for steps are paid only when the whole tree closes. What still wins: freshly merged reduction steps that need a real argument (watch merges with .oma/newmerge.sh; #170457 filed this way), and hard steps others skip (Frei). Fresh statements are lost (proofs filed pre-merge).
