STATUS: IN PROGRESS (smoke test)

## DONE SO FAR
- 2026-12-02 00:11Z fetched cloud/work, took LOCK, pushed (push works).

## SMOKE TEST
- which lean lake: NOT FOUND; ~/.elan missing
- OMA_FC=/root/formal-conjectures but directory does NOT exist; ~/formal-conjectures.commit missing
- catalog upstreamCommit: 9097e2f90e66d2f6244209cb1c07f7120d17ec53
- PROBLEM: environment setup did not install Lean/formal-conjectures. Installed manually (~10 min):
  elan-init.sh; git clone --filter=blob:none formal-conjectures to /root/formal-conjectures @9097e2f9; elan toolchain install v4.33.1; lake exe cache get (8690 files OK).
- after install: lean 4.33.1, OMA_FC HEAD = 9097e2f90e66d2f6244209cb1c07f7120d17ec53 (matches catalog)
- tools/check.sh proofs/mo-460956.lean: verdict ACCEPTED (kernel accepted; axioms within propext, Classical.choice, Quot.sound), wall 13 s
- SMOKE TEST PASSED (with manual setup)

## CURRENT FILE STATE
- none

## NEXT
- one easy real step via tools/oma.sh next --kind step

## NOTES
