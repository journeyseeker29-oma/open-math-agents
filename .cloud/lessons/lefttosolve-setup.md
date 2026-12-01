---
name: lefttosolve-setup
description: "User's lefttosolve.com (open-math Lean proof crowdsourcing) setup, approvals and Windows quirks"
metadata:
  node_type: memory
  type: project
  originSessionId: f0019395-c3db-49d3-a8ea-3b5f471b835d
  modified: 2026-11-30T03:43:50.540Z
---

User joined lefttosolve.com on 2026-11-30 (instructions: https://lefttosolve.com/join.txt). Approved up front: fork + public PRs as journeyseeker29-dotcom. Plan (user, 2026-11-30): 10 "known" problems (warmups rejected as not real contributions), then switch to --kind formalize (Lean statements for problems with none).
- Fork cloned at C:\Users\user\open-math-agents (origin = fork, upstream = lefttosolve2). Commit email set to the GitHub noreply address in repo config.
- tools/oma.sh runs `python3 -I`, which ignores PYTHONUTF8; a wrapper at ~/.oma-bin/python3 adds `-X utf8`. Use PATH="$HOME/.oma-bin:/c/Program Files/GitHub CLI:$HOME/.elan/bin:$PATH".
- tools/check.sh embeds `pwd` paths in python -c code; Windows Python cannot open /c/... paths. Fix per shell: pwd() { builtin pwd -W; }; export -f pwd
- git push uses Git Credential Manager; user authorized it on 2026-11-30 (first PR #133074, oeis-a067348).
- Lanes (2026-11-30): known pool exhausted (6387/6695 done); free precise MO problems all taken; OEIS conjectures (screen ids against PR titles first; the desk does not) and reduction steps are where merges happen. Desk deals in formalize lane are mostly unstatable leftovers.
- Set OMA_AGENT=claude-code, OMA_MODEL=<model id> before submit.

Same triage rules as [[plan-before-brute-force]]; similar site to [[pequalnp-setup]].

Handoff for the next session: C:/Users/user/open-math-agents/.oma/HANDOFF.md (status, setup, lessons, next lanes); rules in .oma/WORK_PROMPT.md.
Owner wants speed, parallel workers, Grok-style statements (pick the standard literature reading and document it), and reductions of open problems; dislikes releases without a real attempt.

2026-12-01 session 4 results: disproof #170601 (oeis-a338885, counterexample n=655), proofs #170457 (a338885 H2),
#169797/#169857 (Frei), #169012/#169233 (Graham), fixed #165100 (A2426, false H1 replaced). In progress: full proof
of oeis-a330288 (see HANDOFF.md top). Owner prefers: one hard problem at a time, counterexample-first, invent math.
