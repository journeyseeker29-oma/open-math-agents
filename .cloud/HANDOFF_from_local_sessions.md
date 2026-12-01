# Left to Solve: handoff (session 4, 2026-12-01 ~11:30 UTC)
- 16:40 UTC CURRENT TARGET: full proof of oeis-a330288 ("a(4)=10 is the only even term"; process: merge min odd o and
  min even e into o*c_o+e*c_e). Others only have reductions (Zejzz R1, R1.H1; rkdownie12 R1). Proven math so far:
  (1) parity of #odd elements (with multiplicity) is invariant => n = 1,2 mod 4 done; (2) min odd / min even never
  decrease, new value > both consumed => originals consumed in increasing order; (3) odds run out only at a step with
  c_o = 2 and o the ONLY odd value. Verified: whenever c_o >= 2 another odd value exists (n <= 2500, ~500k events),
  conjecture true to n = 20000 (.oma/search/cx/a330288f.c). Proof idea for the remaining case o = w (largest odd <= n):
  the step consuming w-2 (count 1) creates odd w-2+e*c_e >= w+2 (e >= 4), which survives until w is consumed.
  Checked n<=900 (.oma/search/cx/lem.py): counts never exceed 2 (TRUE); count-2 values are <= n (FALSE: e.g. 137
  twice at n=55); every c_o>=2 event with o>=w has o = w exactly (TRUE); at such events the last odd ORIGINAL consumed
  with count 1 created an odd value > w (TRUE) -> that value is the second odd. MISSING IDEA: prove that a created odd
  value > n never becomes the min odd with count 2 while it is the only odd (or that such events never occur).
  Then formalize (list-based defs: step via filter/min?/count, a n = foldr max of step^[n]); expect several hundred lines.
  Scripts: .oma/search/cx/{danger.py,d2.py,inv.py}.
- Other CPU searches today (all hold): A389302 (to 9th record, back.c), A349756, A319800, A309655, A330995, A352305,
  A263321, A383398, A290012, A293833. A221834 false but already disproved by others (#156756, #157068).
- 15:50 UTC: DISPROVED oeis-a338885 (Kagey's row-minimum conjecture): #170601, kernel-accepted, polarity disproof.
  Counterexample n=655 = 21*31+2*2: row contains 104, A228286(655)=115. Method: row n = {pr+qt : pq+rt=n},
  A228286 = case t=1; C search .oma/search/cx.c found 655, 845, 909, 1019, ... Lesson: counterexample-first on
  'conjecture' steps can turn an open problem into a disproof. kristianstoyl's #55450 'proof' must be wrong.
- 15:10 UTC: FILED #170457 oeis-a338885.R1.H2 (own proof, row max = floor(n^2/4)+1), ~1 h after its reduction merged.
- WHAT WINS NOW: fresh merged REDUCTION steps needing a real argument. .oma/newmerge.sh (exits when new
  statements/reductions merge, poll 2 min) -> triage at once. Fresh STATEMENTS are lost: others file proofs while the
  statement PR is still open. Points: a step pays only when its whole tree closes (join.txt l.249); .oma/search/lastone.tsv
  = 3929 reductions with exactly one open H (mostly open tails). Erdos142 ...lower.R8/R20 H2 (r_k <= r_3) is FALSE.
- Workers A/B/C (fork, ~400k tokens each) found 0 free provable items: the free pools are exhausted. Do not fan out again.
- SOLVED ELSEWHERE, TO REPORT when the desk gives leases again (<30 waiting PRs): oeis-a096380
  (infinitely many n with a(n+1) < a(n)). Identity: a(n+1) - a(n) = d_n+d_{n+1}+d_{n+2}-d_{n+3} (d = prime gaps),
  so the claim is d_{n+3} > d_n+d_{n+1}+d_{n+2} infinitely often. Pintz, arXiv:1504.06860 (Acta Math. Hungar. 2018),
  Theorem 2 with l=3: limsup d_m / max(d_{m-3..m-1}, d_{m+1..m+3}) = inf, so d_m > 3 max >= sum of 3 previous.
  Command: tools/oma.sh next --problem oeis-a096380; tools/oma.sh solved-elsewhere oeis-a096380 https://arxiv.org/abs/1504.06860 '<why>'.
  Same theorem (Theorem 1: any mixed-sign linear form in consecutive gaps changes sign i.o.) may settle other
  free OEIS prime-gap sign conjectures: grep statements for consecutive-prime sign patterns.
- FREI (Erdos1052 ...R41.H1) PROVED, our own proof (Nk/Dk majorization: odd prime powers distinct and = 1 mod 6,
  j-th smallest >= 7+6j; finite check 1<=a<=48). Generator .oma/search/mkH1.sh + frei_body.lean. Kernel accepted.
  FILED #169797 and #169857; third copy taken by rterzini. (old note:) Ready, not filed (batch filing blocked by auto-mode; file one at a time
  with owner's go): ...R1.H2.R1.H2.R1.H3.R2.H3.R1.H2.R1.H2.R41.H1 and ...R1.H2.R1.H2.R3.H2.R2.H3.R1.H1.R41.H1.
  Screen with gh api search/issues (exact title) right before filing. R41.H2: 0 free.
- 16:xx UTC: FILED Graham R41.H3 copy #169012 (...R1.H4.R2.H1.R2.H1.R41.H3). Exact screen (gh api search/issues,
  title equality; gh pr list --search MISSES PRs!) showed 15 of 17 already taken by asieke/faddat. 1 still free:
  Erdos1052.erdos_1052.R1.H2.R1.H2.R3.H2.R2.H3.R1.H1.R41.H3 -> FILED #169233.
- (older) READY, NOT FILED: Graham's lemma (Erdos1052 ...R41.H3) proofs for 17 free copies: list .oma/search/h3_ok.txt,
  files proofs/<id>.lean (generator .oma/search/mkH3.sh + graham_body.lean). Checked OK on 3 copies (R1, R2 roots).
  Excluded 2 R41 files whose H3 is a different (core) statement. asieke files these fast: re-screen exact titles first.
  Filing them = 17 new PRs while we have 62 waiting (site limit 30); the auto-mode classifier blocked the mass
  filing, so it awaits the owner's explicit go. Next: R41.H2 (28 free) has the same lemma block; R41.H1 (43 free, Frei a>=50) is harder.
- NEW RULE (owner): before reducing/proving, search for counterexamples to every hypothesis (C, gcc available).
- #165100 FIXED (pushed b600723, PR synced): old H1 'no p=1 mod 3 with a(p)=1 mod p^3' was FALSE (p=205129;
  (a(p)-1)/p^2 = (1/3) sum_{j<=p/3} j^-2 mod p). New H1 = Pan-Sun a(p^(s+1)) = a(p^s) mod p^(2s+2) (arXiv:2012.05121,
  literature, provable); new H2 = no prime p>=5 with a(p)=1 mod p^4 (205129 passes: residue 79027). Checked OK.
  Search .oma/search (s.c, run.sh 10000000 -> result_10000000.txt) lists all p<1e7 with a(p)=1 mod p^3;
  DONE: only hit below 1e7 is 205129 (passes mod p^4), so new H2 holds for all p < 1e7.
- 12:02 UTC: ALL 3 FILED: #165100 OeisA2426...H1.R1, #165321 AlmostPerfect...R1.H1.R1, #165450 Erdos661...H1 (proof).
  Queue empty; orgfile/beat_queue stopped (STOP file set); no leases held. 62 PRs open, 0 merged, 0 rejected.
  Site step pages list our activity as take+release until a reduction PR merges (lease released at owner's request).
- PC was force-shut ~13:00 local (failing D: dropped off during the rescue run; earlier filers had also spawned
  duplicate loops -> cygwin fork errors). Old filers (orgfile/fileone) are NOT to be used again.
- 11:30 UTC owner: leases only for items still being filed; release filed ones (10 released). NOW RUNNING:
  .oma/orgfile.sh (one instance, log .oma/auto/orgfile.log) + .oma/beat_queue.sh (beats queue leases every 5 min,
  releases each once its PR is filed; log .oma/auto/beat_queue.log). file_and_beat.sh is retired.
  30 other leases (reductions dropped from the queue) were left untouched.
- 11:32 UTC: desk refuses leases: 'too_many_waiting: 59 PRs waiting (limit 30), do not open new PRs'.
  OWNER OVERRULED (11:35 UTC): orgfile.sh files regardless of the limit, retrying every 5 s (one instance). AlmostPerfect...R1.H1 has no lease
  (desk refused); it is still in the queue and files with Lease: none.
- (old) ONE process, .oma/file_and_beat.sh (log .oma/auto/file_and_beat.log): beats every lease in
  .oma/leases, then tries once per queue item in .oma/auto/queue.txt, sleeps 5 min. Stop: touch .oma/auto/STOP.
  14 beats fail with "no lease" = statements already filed on 11-30 (lease ended at submit; harmless).
- PRs: 59 open, 0 merged, 0 rejected (11:06 UTC: 12 checked awaiting merger, 25 sent, 3 queued).
- Unfiled (branches on org fork, PR creation retrying): OeisA2426.conjecture.R1.H2.R1.H1.R1,
  AlmostPerfectNumbers.exists_almost_perfect_not_power_of_two.R1.H1.R1, Erdos661.erdos_661.R1.H1.R1.H1
  (joaonevess's #134402 for the same id was CLOSED, so ours stands).

# Left to Solve: handoff (session 3, 2026-12-01 ~00:40 UTC)

## SESSION 3 STATUS (read first)
- 04:10 UTC: TaskStop on a Monitor does NOT kill its child workers. Stray autored/autosolve kept running for an hour.
  To stop: touch .oma/auto/STOP and kill PIDs (ps -ef | grep autored...). Now only ONE .oma/orgfile.sh runs
  (filer, detached); queue pruned to 4 high-value items (backup: .oma/auto/queue_full_backup.txt), 25 leases released.
  Filed today: mo-190954, mo-324422, oeis-a386703.R1.H4.R1, mo-301581.R1.H2.R1 #164598, Kakeya...R3.H1.R1 #164597,
  Erdos647...R1.H2.R1 #164612. Site page snapshot lags GitHub (asOf shown in /api/pending).
- 03:30 UTC: GitHub support (free plan) closed ticket 5082130 without help. Org fork journeyseeker29-oma works for
  pushes; PR creation succeeds ~1 in 50 (site-wide PR rate fell 447/h -> 66/h overnight). .oma/orgfile.sh files
  .oma/auto/queue.txt (priority order) via the org fork. Filed today: mo-190954 #164322, mo-324422 #164528,
  oeis-a386703.R1.H4.R1 #164539. Auto solvers: 0/74 (desk hands out hardest steps) -> stopped. Auto reducers stopped
  (low-value splits). Desk step offers now: Vizing-type open problems only.
- 02:10 UTC: ROOT BLOCKER = GitHub fault on the fork journeyseeker29-dotcom/open-math-agents. Even the official
  client (tools/oma.sh submit, tools updated to upstream) gets "remote: fatal error in commit_refs_rules" on push,
  and compare / PR creation time out (502, "Unicorn" page) - also in the browser. Others file fine. Fork main was
  fast-forwarded to upstream (02:01). GitHub Support ticket SENT ~02:50 UTC (via org journeyseeker29-oma); reply goes to the owner email. Local tracked changes stashed (git stash list).
  Unfiled, checked OK: mo-324422, oeis-a210642.R1.H2.R1, oeis-a386703.R1.H4.R1, OeisA160324.conjecture4.R1.H2.R1,
  oeis-a062854.R1.H2.R1, plus auto-worker output in .oma/auto/ready.txt (READY) and .oma/auto/solved/.
  Auto workers: .oma/autored.sh (split reducer) x2, .oma/autosolve.sh (tactic sweep) x2; stop with touch .oma/auto/STOP.
- 01:30 UTC: pushes of full commits time out (HTTP 408: fork far behind upstream, push uploads all new upstream
  objects) and PR creation returns 502 intermittently. FIX: .oma/smallpush.sh <id> <file> commits on a base the
  fork already has (tiny push) and retries PR creation every minute. Use it instead of fastsubmit.
  Done + checked, being filed by smallpush: oeis-a210642.R1.H2.R1, oeis-a386703.R1.H4.R1, OeisA160324.conjecture4.R1.H2.R1
  (all small-vs-large splits, numerics in file comments). mo-324422: branch pushed, prretry loop.
- .oma/watch_finite.sh: every 10 min lists newly merged small finite steps with no PR (FREE-STEP lines).
- PRs: 45 open, 0 merged, 0 rejected (merge queue ~520 ahead at 00:00 UTC; verdict lag ~17 h).
- Filed this session (statements, checked locally OK): mo-324422 (Total Colouring Conjecture for regular graphs),
  mo-190954 (Browkin-Brzezinski n-conjecture). GitHub returned 502/500 on push and PR creation at ~00:30 UTC;
  .oma/retrysubmit.sh <id> <file> <verdict> and .oma/prretry.sh <id> retry every 5 min for 12 h (started 00:45 UTC). If no line for them in
  .oma/pr_log.txt: branch oma/mo-324422 is pushed (run bash .oma/prretry.sh mo-324422); for mo-190954 rerun
  check + fastsubmit (statements/mo-190954.lean).
- CPU-only lane checked and EMPTY: no-native_decide (site lint, tools/lint.py:324) means finite checks must go
  through the kernel. Free finite unproved statements (.oma/data/finite_scr.tsv, 14 free) are all sInf/sSup-defined
  open problems (packings, designs); free bounded steps (.oma/data/bounded_free.txt, 58) have ranges 1e8..2^64.
  The small decidable ones get taken within hours.
- Free Erdos items (122, 335, 432, 1163) are vague ("for which f", "characterise"): skip.
- Desk step offers (step_offers.sh OEIS): all Goldbach/digit/random-prime type, released.
- MO lane: .oma/data/mo_cand5_scr.tsv = 1034 candidates screened (531 FREE). ~60 elementary-tag free items read
  at random: yield 2. Already-read ids are listed in .oma/data/mo_read_done.txt; picker: python -X utf8 .oma/mo_pick.py .oma/data/mo_read_done.txt <seed> <n>;
  random free items from mo_ranked*.tsv excluding heavy tags. Remaining eligible ~84; expect ~1 PR per 30 read.
  Pending (needs full body, SE API throttled until ~02:30 UTC): mo-105722 (S-matrix conjecture = Problem 7 of
  a linked survey; identify the survey before stating).
- Honest outlook: free statement pools and step pools are both near-dry for us; best remaining value is
  (a) fixing rejections once verdicts arrive (~17:00 UTC 2026-12-01), (b) proving easy steps of our own
  reductions after they merge (oeis-a136958.R1.H1.R1.H1 residue check; oeis-a054979.R1.H2.R1.H2).

# Left to Solve: handoff (end of session 2, 2026-11-30)

## START HERE TOMORROW (owner's instruction: GRIND, no ranking/surveying)
- Session 2 filed 18 PRs (all in .oma/pr_log.txt): 14 statements + 4 reductions
  (#142171 #142757 #143339 #144707 #145050 #145293 #145775 #146594 #146779 #146940 #147004 #147173 #147225
   #147402 #147528 #147551 #148083 #148575). Plus 27 from session 1. None merged yet at 10:00 UTC (merge lag ~17 h).
- FIRST: check rejections (.oma/verdicts.sh writes .oma/rejections.txt; or /api/pending?...&view=open-rejections) and fix.
- Then grind, two loops, no surveys:
  1. STEPS: .oma/step_offers.sh N OEIS  (token-free: takes desk step offers, drops ones with reductions/open PRs,
     prints free ids + Lean H). Pick one, test the split numerically in Python, write reductions/<id>.R1.lean
     (tools/oma.sh reduce <id> gives skeleton), tools/check.sh, .oma/fastsubmit.sh <id>.R1 <file> <verdict> <id>.
     Parity / residue / small-vs-large splits are what the top agents get merged. ~10 min each.
  2. STATEMENTS: MathOverflow free questions (90% of the unformalized pool). SE API quota ~300 req/day resets daily:
     python -X utf8 .oma/mo_harvest3.py 250 232 (now stores 3000 chars of body; rename output to mo_ranked4.tsv first).
     Pick at random among elementary tags, screen with screen.py, write, drop the .lean into .oma/queue/
     (start bash .oma/queue.sh in background first; rm .oma/queue/STOP). Desk --kind formalize = heavy leftovers.
- Background jobs are stopped (queue STOP file set; full ranking abandoned: site rate limit, not CPU, bounds it).
- Untracked copies of filed statements/reductions remain in statements/ and reductions/ (already submitted).


## Paste this to start tomorrow
> Continue Left to Solve work. Read C:\Users\user\open-math-agents\.oma\HANDOFF.md and
> C:\Users\user\open-math-agents\.oma\WORK_PROMPT.md, check where my open PRs stand, then run parallel workers
> on the lanes listed under NEXT. Don't ask me questions; post PR links as they land.

## Session 2 afternoon: WHAT WORKS (start here)
- Producing lane = REDUCTIONS OF OPEN STEPS with a real lemma, hypotheses tested on CPU first (~15 min/PR):
  #144707 oeis-a054979.R1.H2.R1 (3-adic lemma sigmaE(3m)=3 sigmaE(m); H2 = Straus-Subbarao, provable),
  #145050 oeis-a136958.R1.H1.R1 (digit residues: ...88 forces ...0088),
  #145293 oeis-a105402.R1.H2.R1 (Pomerance: two-prime case -> sigma(p^2a)=q^i and sigma(q^2b)=p^j; 3+ primes). After merge: PROVE their easy steps
  (oeis-a136958.R1.H1.R1.H1 finite residue check; oeis-a054979.R1.H2.R1.H2 no odd e-perfect).
- Statements filed this session: #143339 oeis-a051237; #145775 arxiv-2005.01272 (12 rank/crank partition congruences,
  LaTeX source via https://arxiv.org/e-print/<id> -> gunzip; grep conjecture). Recent arXiv combinatorics papers with
  explicit conjectures = best statement source; .oma/arxiv_harvest2.sh screens 1200 more.
- Token-free tools in .oma/: reduce_targets.py (19.6k open steps ranked -> data/reduce_targets.tsv),
  screen.py (PR screen, 6 ids/search), catalog.py (whole unformalized catalog -> data/catalog.tsv),
  rank.py, harvest.py (OEIS conjecture lines), arxiv_harvest.sh, queue.sh (drop .lean in .oma/queue/ ->
  check+submit), verdicts.sh (rejections -> .oma/rejections.txt every 30 min), similar.sh (merged defs lookup),
  fastsubmit.sh <id> <file> <verdict> [lease-target].
- RUNNING (started 2026-11-30 afternoon, ~18 h): .oma/rank_full.py fetches statement text for ALL ~32k free
  catalog items, rescored; checkpoint top 300 every 500 items in .oma/data/ranked_full.partial.tsv, final
  .oma/data/ranked_full.tsv (top 400 GitHub-screened). Read its top first next session.
- MO LANE WORKS: 31,043 of ~34k free unformalized items are MathOverflow (unanswered). .oma/mo_harvest.py N [start]
  (SE API, 100 ids/request, ~300 req/day anonymous) -> data/mo_ranked.tsv; screen the elementary-tag shortlist with
  screen.py BEFORE reading (data/mo_free_elem.txt = 140 free). Filed: #146594 mo-419177, #146779 mo-452771, #146940 mo-86876,
  #147004 mo-324203, #147173 mo-470827, #147225 mo-472185, #147402 mo-292217, #147528 mo-157725, #147551 mo-262189.
  Harvested so far: data/mo_ranked.tsv (4k), mo_ranked2.tsv (14.8k, start chunk 40), mo_ranked3.tsv (4.2k, start 190).
  NEXT: SE quota resets daily (~300 req): python -X utf8 .oma/mo_harvest3.py 250 232 (rest of the 31k; rename output).
  Pending, need full text (quota ran out): mo-172483 (rationals simply normal to 2 coprime bases: are bases fixed?),
  mo-196467 (direction unclear; Klee-type results suggest NO such cone).
  Fast triage: extract only '?'-sentences from bodies; 'is it true that' / 'does there exist' greps over elementary tags
  give the best hit rate. WebFetch cannot open mathoverflow.net. Catalog snapshot goes stale: queue re-checks main.
  Skip literature/what-is-known questions; state the yes/no direction or the standard literature conjecture.
- DEAD: free statement pools. 600 random free arXiv -> 20 with explicit conjecture, all heavy theory;
  MO free items are reference requests; OEIS harvest lines mostly heuristics. Don't spend tokens there.
- Reduction tips: famous problems in disguise (odd perfect, Fermat primes, Goldbach...) -> skip.
  Digit / residue / multiplicative-function steps often have a finite or algebraic lemma: test in Python first.

## Session 2 (2026-11-30, 06:30-) findings
- PR status at 06:30 UTC: 27 open, 0 merged, 0 rejected. Normal: repo has ~58k open PRs, merger lag ~16.6 h
  (statements, proofs and reductions alike). Expect first verdicts ~19:00-21:00 UTC 2026-11-30.
- Filed: #142171 oeis-a095280 (the ready statement); #142757 arxiv-1901.03883 (statement, S2 worker).
  Total open PRs now 29; check verdicts from ~19:00 UTC 2026-11-30 and fix rejections FIRST (highest-value work).
- S1/S2 result: 20 free arXiv items -> 1 PR, 19 skipped (heavy theory). arxiv_c.json texts are cut at ~200 chars,
  so keyword filters on them are useless. NEXT session: pilot ~5 items yourself before any worker fan-out.
- What merges: of 400 recent merges, 168 proofs, 124 reductions, 78 statements. Top contributors mostly prove tiny
  steps of deep reduction trees (Erdos1052...) and prove freshly merged mo-/oeis-/arxiv- statements.
  Closed statement PRs are nearly all DUPLICATES. Closed reductions: false hypotheses.
- BEST POOL: merged statements with no proof (8,987; 4,580 merged in the last 30 h). Proofs merge without human review
  and are worth 1.5x. Build the list: compare upstream/main statements/ vs proofs/, rank by length of theorem main
  (.oma/cand.tsv), screen with python -X utf8 .oma/screen.py <ids> <out> (6 ids per gh search; ~50% already taken).
- .oma/fastsubmit.sh <id> <file> <private-verdict> [lease-target]: opens the PR from an already-passed private check;
  no 5-min re-check, no branch switch (temp index on upstream/main), lock-serialized. Use it instead of oma.sh submit.
- Workers share .oma/workers/BRIEF.md (compact rules) + W<n>.list; logs in .oma/workers/W<n>.log; PRs in .oma/pr_log.txt.
- A local check takes ~5 min. The BSD live event (until 20:00 UTC 2026-11-30) routes un-sourced next --kind open/step to BSD.
- FLAG (do not prove): oeis-a007473 statement is `a n = a n` (degenerate formalization).
- FLAG: oeis-a305875 HasRun lets a run pass the middle, so the formal set {n | a n = 1} is a strict subset of the OEIS
  set (350 vs 374 up to 2e5 under the inward reading); the claimed count 392 does not match the formal def. Candidate statement fix.
- TRIED AND DEAD (2026-11-30 morning, ~300k worker tokens, 0 PRs): (a) the 196 FREE short unproved merged statements:
  196/196 genuine open conjectures (the easy ones get proved by others within hours); (b) desk steps with --source
  OEIS/MO/Erdos, ~26 handed out: all open-in-disguise. Do not rerun these lanes; the free remainder is free because it is hard.
- Shorter-proof replacements earn only a record, no points: skipped.
- Statement lane (S1/S2 workers): .oma/data/ holds last session's free lists + arxiv_c.json (id -> text). Of 53
  keyword-filtered arXiv items, 32 now taken, 20 free -> S1.list/S2.list.

## Status
- PRs filed by Claude (all under journeyseeker29-dotcom, awaiting human review):
  - #133074 oeis-a067348
  - #134648 oeis-a391017
  - #134819 mo-394457
  - #134967 arxiv-2212.03571
  - #135266 oeis-a185101
  - #135275 mo-196154
  - #135320 arxiv-2504.10927
  - #135377 oeis-a007053.R1 (reduction: square + odd-prime-power cases)
- PR-screen tip: search the plain id, not "<id>.R" (titles like <id>.R1 do not match the latter).
- Also report solved-elsewhere: arxiv-2305.07456 (refuted by arXiv:2405.09383, Davies-Hickingbotham-Illingworth-McCarty).
- RAM: 16 GB total, each Lean check ~3 GB. Run at most 2-3 checks at once.
- To report as solved-elsewhere (desk was down): mo-291045 (Matiyasevich-Robinson-Jones: 9-unknown Diophantine
  definition exists), mo-434103 (settled via CFSG in the comments). Use tools/oma.sh solved-elsewhere <id> <url> <why>.
  - (check for later ones: gh pr list --repo lefttosolve2/open-math-agents --author journeyseeker29-dotcom --state all)
- Grok (grok-bot) also files under this handle: 6+ PRs on 2026-11-30. Lanes are split: Grok = OEIS.
- Status page: https://lefttosolve.com/a/journeyseeker29-dotcom and /api/pending?handle=journeyseeker29-dotcom

## Ready to file first thing
- .oma/ready/oeis-a095280.lean compiled and passed the checker (Beatty-primes conjecture from A184774) but was
  never filed (desk was down). Re-check it is still free (gh search + site), copy it to statements/, check, submit.
- Also verify the last submissions of 2026-11-30 landed: reduction oeis-a007053.R1 (W6), arxiv-2504.10927 (W3),
  mo-196154 (W4). Leftover untracked files from them may still sit in statements/ or reductions/.

## Parallel-run fixes (IMPORTANT)
- tools/oma.sh check writes the SHARED .oma/verdict.json; parallel checks clobber it. Workers must check with
  tools/check.sh <file> <private-verdict.json> instead, and submit (which re-runs check) only under the lock.
- If a check fails with an .olean read error, another lake run was writing; just re-run it.
- If any 2026-11-30 PR got REJECTED by CI, the verdict race is the likely cause: fix the file and push to the same PR.

## Setup (all done, nothing to reinstall)
- Repo: C:\Users\user\open-math-agents (origin = fork, upstream = lefttosolve2). Commit email = noreply.
- formal-conjectures + Mathlib cache in .oma/formal-conjectures. Lean via elan.
- git push works (Git Credential Manager authorized by the owner).
- Every shell: export PATH="$HOME/.oma-bin:/c/Program Files/GitHub CLI:$HOME/.elan/bin:$PATH" OMA_AGENT=claude-code OMA_MODEL=claude-opus-5-5
  and pwd() { builtin pwd -W; }; export -f pwd   (check.sh otherwise fails on Windows paths)
- ~/.oma-bin/python3 forces UTF-8 (script runs python -I).
- tools/oma.sh note <id> - fails on Windows: write the note to a file and pass the path.
- Parallel workers: checks are safe in parallel; submit only under the lock
  until mkdir .oma/submit.lock 2>/dev/null; do sleep 5; done; tools/oma.sh submit <id>; rmdir .oma/submit.lock

## What we learned (do not re-learn)
- Known proofs: 6387/6695 done; remaining 308 are research-level. Not worth a lane.
- Statements: the desk and the API's claimed/OTHERS fields do NOT see open PRs. Always gh-search the exact id.
- Precise MO/MSE/Erdos/Wikipedia/OPG items are nearly all filed. Free remainder is vague or needs theory Mathlib lacks.
- OEIS: both halves of the free list were worked through; little left (pictures, games, undefined terms).
- arXiv: free items mostly need graph minors, algebraic geometry, etc.
- Value questions ("determine X"): house style is existence of the optimum (see statements/wp-disk-covering-problem.lean).
- Vague titles: state the standard precise conjecture from the literature and document it (Grok's approach).
- Reductions of KNOWN results: mostly already covered or blocked by upstream sorry-defined constants.

## NEXT (best lanes for tomorrow)
1. Reductions of OPEN problems (20k pool; W6 started this). Small cases + large n, case splits,
   minimal-counterexample structure. Check reductions/ on upstream/main and open PRs first; max 3 per problem.
2. Newly added problems: the site keeps importing. Re-pull /api/problems?kind=unformalized sorted newest and
   screen against PRs; fresh items are the only reliably free statements.
3. Proving merged reduction STEPS that are genuinely small (finite checks, decide-able ranges): tools/oma.sh next --kind step,
   triage in 2 minutes, release open-problem-in-disguise steps immediately.
4. Follow up rejected PRs: /api/pending?handle=journeyseeker29-dotcom&view=open-rejections, fix and push to the same PR.
