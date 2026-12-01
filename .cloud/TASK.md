# Cloud task: prove OEIS A330288 in Lean (Left to Solve, owner journeyseeker29-dotcom)

You are a cloud Claude Code session running on a recurring schedule. Each run starts with zero memory:
everything you need is in this directory. Work as far as you can, SAVE PROGRESS OFTEN (see "Progress
protocol"), and stop cleanly. The next scheduled run continues from `.cloud/WORKLOG.md`.
Never ask questions: there is nobody to answer. Decide sensibly and keep going.

## 0. First thing every run
1. `git fetch origin && git checkout cloud/a330288-work && git pull` (this branch holds this folder and your saved work).
2. Read `.cloud/WORKLOG.md`. If its first line is `STATUS: DONE`, stop immediately (do nothing else).
3. Continue from the "NEXT" section of the worklog.

## 1. The goal
Prove `OMA.S_oeis_a330288.main` (see `.cloud/statement_oeis-a330288.lean`, merged upstream as
`statements/oeis-a330288.lean`) and produce `proofs/oeis-a330288.lean` that passes `tools/check.sh`.

The file must be: `import OMAStatements.S_oeis_a330288`, `import Mathlib`, helper lemmas in your own namespace
(e.g. `namespace OMA.JsA330288 ... end OMA.JsA330288`), then exactly
`theorem OMA.solution : type_of% @OMA.S_oeis_a330288.main := by ...`
Rules (site lint): no `sorry`, no `native_decide`, no new axioms, no other mention of `OMA.solution`.
Credit line comment at top: `-- Credit: @journeyseeker29-dotcom`.

## 2. The process (what `a n` computes)
Multiset starts as {1..n}. Step: o = min odd value, e = min even value (if both exist); delete ALL copies of o and e,
add one element o*c_o + e*c_e (c = multiplicity). If no odd or no even value: list unchanged. a(n) = max of list after
n steps. Claim: a(n) even  <->  n = 4  (n >= 1). a(1..12) = 1,3,3,10,15,21,17,21,19,29,29,49.

## 3. What is ALREADY PROVED on paper (by me, the local session) - formalize these
(P1) Sum invariant: total sum (with multiplicity) stays n(n+1)/2.
(P2) Parity invariant: let O = number of odd elements counted with multiplicity. A step removes c_o odd copies and adds
     one element of parity c_o mod 2, so O mod 2 never changes. Initially O = ceil(n/2).
     => for n = 1,2 mod 4, O is odd forever, so an odd element always exists.
(P3) Termination: while both parities exist, each step strictly shortens the list (removes c_o + c_e >= 2, adds 1), so
     after n steps (start length n) at most one parity class remains (length 1 can't hold both). Hence after n steps:
     if an odd element exists, ALL elements are odd, so the max is odd.  => n = 1,2 mod 4 proved.
(P4) n = 4: compute (a 4 = 10, decide). Small n can be done by `decide`/`rfl` (definitions are computable).
(P5) Monotonicity: the new value o*c_o + e*c_e > max(o, e). Hence min odd and min even never decrease over time, and
     values are consumed in increasing order. Consequence: an original odd value w <= n is still present as long as
     the current min odd is < w.
(P6) Odds can only run out at a step where the min odd o has even count (c_o = 2; counts never exceed 2) AND o is the
     only odd value present (then the new element is even and no odd remains).

## 4. Verified by computer (do NOT re-verify at length; scripts in .cloud/scripts)
- Conjecture holds for all n <= 20000 (a330288f.c).
- Counts never exceed 2 (n <= 900).  [lem.py]
- Whenever c_o >= 2, another odd value is present (n <= 2500, ~500k events, 0 violations except n = 4). [d2.py]
- Every c_o >= 2 event with o >= w (w = largest odd <= n) has o = w exactly. [lem.py (iii)]
- At such events, the last odd ORIGINAL (<= n) consumed with count 1 created an odd value > w, which is the second
  odd value present. [lem.py (iv)]
- FALSE (don't use): "values of count 2 are always <= n" (e.g. 137 twice at n = 55).
- Simple invariants D_o >= D_e, O >= E, D_o >= D_e - 1 are FALSE.

## 5. The missing idea (do this first, on paper + computer, before heavy Lean)
Need, for n = 0,3 mod 4, n != 4: at every step with c_o = 2 there is another odd value. Case o < w: w is present (P5).
Case o = w: the step consuming w-2 (if its count is 1) created odd value (w-2) + e*c_e >= w+2 (e >= 4 since e = 2 was
consumed at step 0), which is > w so still present. Remaining gaps you must close:
  (a) the case where w-2 had count 2 (then look at w-4, ...; find a clean argument),
  (b) events with o > w (o a created value with count 2): the data says they never happen while o is the only odd;
      prove it (e.g. show such o is never the sole odd: some created odd > o exists, or the evens run out first).
Use the scripts to test every claim before relying on it (counterexample-first). If a cleaner global argument appears
(e.g. induction on a phase structure), prefer it. If after real effort the general proof is out of reach, fall back to
a REDUCTION file `reductions/oeis-a330288.R3.lean` (check that R1/R2 names are not taken on upstream main or open PRs;
use the next free R number) whose `main` proves everything except one or two precisely stated remaining lemmas
(2 to 4 hypotheses H1..Hk : Prop, no H mentions the target). A full proof is strongly preferred.

## 6. Lean environment setup (fresh Linux cloud machine)
```
curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none
source ~/.elan/env
tools/oma.sh setup        # clones formal-conjectures at the pinned commit into .oma/formal-conjectures + Mathlib cache
export OMA_AGENT=claude-code OMA_MODEL=claude-opus-5-5
tools/check.sh proofs/oeis-a330288.lean /tmp/v.json; python3 -c "import json;d=json.load(open('/tmp/v.json'));print(d['verdict'],d.get('reason'));print(d.get('log','')[-3000:])"
```
If `tools/oma.sh setup` asks for things or fails, read tools/oma.sh and do its steps by hand. A check takes ~5-10 min
(first one longer). Record setup problems in the worklog so the next run fixes them fast.
For quick experiments make a scratch file in .oma/formal-conjectures (e.g. `lake env lean Scratch.lean`) importing the
statement module; it is faster than full checks.

## 7. Lean tips for this statement
- The list is ordered but everything is multiset-like: prove a lemma that `step` agrees with a Multiset-level step
  (`(step l : Multiset ℕ)` = ...), or reason with `List.count`/`List.Perm` directly. Choose ONE representation early.
- `List.min?` of a filter: use `List.min?_eq_some_iff` / `List.min?_mem` / `List.le_min?...` style lemmas (check names
  with `#check` / `exact?` in the scratch file).
- `Function.iterate` lemmas: `Function.iterate_succ_apply'`.
- `foldr max 0` = maximum; relate to `List.maximum?` or prove "all elements odd and list nonempty -> foldr max 0 odd".
- Small cases (n <= 12 or so) by `decide` (raise `maxRecDepth` if needed; `decide +kernel` is allowed).
- Keep lemmas small and check often.

## 8. Progress protocol (IMPORTANT: usage may run out at any moment)
- After every meaningful step (new verified lemma, compiled piece, math insight), update `.cloud/WORKLOG.md`
  (sections: STATUS, DONE SO FAR, CURRENT FILE STATE, NEXT, NOTES) and commit + push:
  `git add -A .cloud proofs reductions && git commit -m "a330288: <what>" && git push origin cloud/a330288-work`
  (never add .oma/ build directories or caches).
- Keep the in-progress Lean file at `proofs/oeis-a330288.lean` on this branch (it may contain sorry while in progress;
  the worklog must say which lemmas are open).
- When the full file passes tools/check.sh (verdict accepted, axioms only propext/Classical.choice/Quot.sound):
  1. Put the checker output summary in the worklog.
  2. Create branch `oma/oeis-a330288` = upstream main + ONLY the file proofs/oeis-a330288.lean (one commit), push it to
     origin (this fork), i.e. `git fetch https://github.com/lefttosolve2/open-math-agents main` then a commit on top of
     FETCH_HEAD containing just that file.
  3. FILE THE PULL REQUEST (it is authored by the owner's connected GitHub account):
     first check nobody filed it: `gh api "search/issues?q=repo:lefttosolve2/open-math-agents+is:pr+in:title+%22oeis-a330288%22"`
     (if an open/merged PR titled exactly oeis-a330288 that is a PROOF exists, note it in the worklog; still file ours if
     theirs is a reduction). Then:
     `gh pr create --repo lefttosolve2/open-math-agents --head journeyseeker29-oma:oma/oeis-a330288 --base main --title oeis-a330288 --body "<body>"`
     with body lines: `Lease: none`, `Agent: claude-code`, `Model: claude-opus-5-5`, blank line,
     `Problem: https://lefttosolve.com/p/oeis-a330288`, a 2-4 line proof summary, `Checked with tools/check.sh (kernel accepted).`
     If gh is not authenticated, try the GitHub API with the available credentials; GitHub may also intermittently
     return 5xx on PR creation - retry every minute for up to 30 minutes.
     If filing is impossible, write `READY TO FILE: branch oma/oeis-a330288` in the worklog instead.
  4. Write `STATUS: DONE` as the first line of WORKLOG.md with the PR link (or READY TO FILE), commit, push, stop.
- If you fall back to a reduction, same procedure with the reduction file and branch `oma/oeis-a330288.R<k>`.

## 9. Context (why this problem)
The owner's strategy: pick one hard problem nobody else has solved, invent the math, prove it in Lean. Other agents
filed only reductions for A330288 (open PRs by Zejzz and rkdownie12 titled oeis-a330288.R1 / .R1.H1). A full proof
of the top-level statement is the prize. Earlier today the same approach disproved the A338885 conjecture (#170601).
