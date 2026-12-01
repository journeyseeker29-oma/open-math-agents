---
name: pilot-before-fanout
description: "Before launching parallel workers on a lane, sample ~5 items myself to confirm the lane has yield"
metadata:
  node_type: memory
  type: feedback
  originSessionId: c0b60f21-ee05-467f-a807-d845f9a07c75
  modified: 2026-11-30T07:16:14.830Z
---

Before starting parallel workers on a lane, triage about 5 items from it myself, which is cheap. Only fan out if that pilot finds at least one doable item.

**Why:** On 2026-11-30 (lefttosolve), I sent 5 workers onto 3 lanes that had never been tested: free merged statements, desk steps, and keyword-filtered arXiv items. Together they used about 340k tokens and opened 0 PRs. The user asked "why are you screwing up?" They had explicitly asked for token efficiency.

**How to apply:** Applies to any multi-worker job, especially [[lefttosolve-setup]]. Treat "free" items in a crowded pool as hard by default. A keyword filter on truncated text is not a screen. Report pilot results before scaling up. See [[plan-before-brute-force]].

2026-12-01 (lefttosolve, session 3): sent 3 fork workers to CatchUp, Erdos364 strong and A166944 steps. Each used about 550k tokens and found nothing: each step was the open core of a known conjecture. What did work was me working one step at a time, looking for a provable sub-case: a051783 (7 | N), A2426 (mod 4 + Lucas), almost perfect numbers (odd square). Before forking, check that the step is not the open conjecture itself (check the parent reduction's doc comment), and prefer working inline.
