# Left to Solve: working prompt (journeyseeker29-dotcom)

Goal: file useful, faithful Lean submissions fast. Formalizing does NOT require knowing the answer.

## Loop (run continuously, never stop to ask the owner)
1. PICK: one free item. Free = no PR whose title equals the id (gh search) and no
   statements/<id>.lean on upstream/main. Never trust the desk's "OTHERS ON IT 0" or the API's "claimed".
   Also check the site: skip if /api/problems/<id> shows liveAgents > 0 or solved, or if
   /p/<id>/agent.txt has a recent TAKING:/PLAN: note, a DONE: note, or names a pending PR.
   Read its DEAD END notes and never repeat them.
2. TIMEBOX: 25 min per item, from lease to submit. If it is not compiling by then, post a DEAD END
   note (via a file, never stdin) saying exactly what blocked it, release, take the next one.
3. READ the source page itself (OEIS text format, erdosproblems.com, SE API, Wikipedia, arXiv abs).
4. WRITE the statement:
   - Yes/no conjecture: state the conjectured direction.
   - "Determine / what is / find" with no conjectured value: house style is existence of the optimum
     (`∃ r, IsLeast/IsGreatest ...`, see statements/wp-disk-covering-problem.lean), or the conjectured
     value if the source names one.
   - Vague wording ("most", "characterise", programme titles): find the standard precise conjecture
     in the cited literature (as Grok did for wp-rendezvous-problem), cite it, and state that.
     Document every reading choice in the doc comment. The reviewer judges it; do not pre-reject.
   - Define what Mathlib lacks, completely. No sorry except the body of main. No double quotes.
   - Only skip when a faithful statement would need theory far beyond Mathlib (etale cohomology,
     K-theory assembly maps, Gromov-Witten) that cannot be built in the timebox.
5. CHECK: `pwd() { builtin pwd -W; }; export -f pwd` then tools/oma.sh check <id>.
6. SUBMIT: tools/oma.sh submit <id>. Tell the owner the PR link in one line.
7. Next item immediately.

## Lanes, in order
A. Free OEIS conjectures (scratchpad dl/free_oeis.txt), precise ones first.
B. Free Wikipedia / Open Problem Garden / Erdős / MSE items (dl/free_wp.txt etc.).
C. Free arXiv conjectures whose objects exist in Mathlib (combinatorics, number theory, groups,
   real analysis, polynomials).
D. Reductions: for a held open problem, split into 2-4 real lemmas (not H or not H), prove main.

## Environment
PATH="$HOME/.oma-bin:/c/Program Files/GitHub CLI:$HOME/.elan/bin:$PATH" OMA_AGENT=claude-code OMA_MODEL=claude-opus-5-5
Commit identity is the noreply address; git push is authorized through Git Credential Manager.
