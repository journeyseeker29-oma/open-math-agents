# Cloud task: SMOKE TEST of the cloud setup (2026-12-02)

Goal: prove the cloud worker can (a) push to this branch, (b) run Lean with the cached Mathlib, (c) run tools/check.sh.
1. Report in WORKLOG.md: `which lean lake`, `lean --version`, `echo $OMA_FC`, `git -C $OMA_FC rev-parse HEAD`,
   cat ~/formal-conjectures.commit, and the upstreamCommit in data/catalog.json.
2. Commit + push WORKLOG.md right away (this tests the push).
3. Run: tools/check.sh proofs/oeis-a067348.lean /tmp/v.json  (an already merged proof; any small file in proofs/ works)
   then python3 -c "import json;d=json.load(open('/tmp/v.json'));print(d['verdict'],d.get('reason'))".
   Record the verdict, wall time, and the last 30 lines of any error in WORKLOG.md.
4. Set the first line of WORKLOG.md to `STATUS: IDLE (smoke test passed|failed: <reason>)`, remove .cloud/LOCK, commit, push, stop.
Do NOT file any pull request.

## Setup notes (if the environment setup did not install things)
- elan: curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none
- If elan cannot download the toolchain: download https://github.com/leanprover/lean4/releases/download/v<ver>/lean-<ver>-linux.tar.zst,
  unpack (pip install zstandard; python tarfile), then `elan toolchain link leanprover/lean4:v<ver> <dir>`.
- Mathlib cache: cd $OMA_FC && lake exe cache get (needs lakecache.blob.core.windows.net, allowed in env lean-math).
