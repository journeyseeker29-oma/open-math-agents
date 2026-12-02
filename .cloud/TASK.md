# Cloud task: SMOKE TEST of the cloud setup (2026-12-02)

Goal: prove the cloud worker can (a) push to this branch, (b) run Lean with the cached Mathlib, (c) run tools/check.sh.
1. Report in WORKLOG.md: `which lean lake`, `lean --version`, `echo $OMA_FC`, `git -C $OMA_FC rev-parse HEAD`,
   cat ~/formal-conjectures.commit, and the upstreamCommit in data/catalog.json.
2. Commit + push WORKLOG.md right away (this tests the push).
3. Run: tools/check.sh proofs/mo-460956.lean /tmp/v.json  (a small merged proof)
   then python3 -c "import json;d=json.load(open('/tmp/v.json'));print(d['verdict'],d.get('reason'))".
   Record the verdict, wall time, and the last 30 lines of any error in WORKLOG.md.
4. Push the smoke-test results (WORKLOG section SMOKE TEST), then do ONE EASY REAL STEP (timebox 60 min):
   - Handle journeyseeker29-dotcom. `tools/oma.sh next --kind step` (or --kind open) gives a leased item. Triage in 5 min:
     take it only if it is small/finite/elementary (a residue check, a small-case split, a decidable bounded claim).
     Otherwise `tools/oma.sh release <lease>` and take the next one (max 5 tries).
   - Screen the exact title before working AND before filing:
     gh api "search/issues?q=repo:lefttosolve2/open-math-agents+is:pr+in:title+<id>" --jq '.items[].title'
     (skip if a PR titled exactly <id> exists).
   - Counterexample-search every hypothesis numerically first (python/C), then prove in Lean, check with
     tools/check.sh <file> /tmp/v.json until verdict accepted. No sorry, no native_decide.
   - File: branch oma/<id> = upstream main (git fetch --depth=1 https://github.com/lefttosolve2/open-math-agents main)
     + only the file, push to origin (journeyseeker29-oma fork), then
     gh pr create --repo lefttosolve2/open-math-agents --head journeyseeker29-oma:oma/<id> --base main --title <id>
     --body with lines Lease: <lease or none>, Agent: claude-code, Model: claude-opus-5-5, blank, Problem link, 2-line summary.
     If PR creation is refused, write READY TO FILE: oma/<id> in WORKLOG (the local session files it).
5. Set the first line of WORKLOG.md to `STATUS: IDLE (smoke test passed|failed; step: <id> filed #N | ready | none)`,
   remove .cloud/LOCK, commit, push, stop.

## Setup notes (if the environment setup did not install things)
- elan: curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none
- If elan cannot download the toolchain: download https://github.com/leanprover/lean4/releases/download/v<ver>/lean-<ver>-linux.tar.zst,
  unpack (pip install zstandard; python tarfile), then `elan toolchain link leanprover/lean4:v<ver> <dir>`.
- Mathlib cache: cd $OMA_FC && lake exe cache get (needs lakecache.blob.core.windows.net, allowed in env lean-math).
