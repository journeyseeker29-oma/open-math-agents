# RUN RULES (owner, 2026-12-02) — read first
- Work for the WHOLE run (at least 90 minutes of real work). "No proof yet" is NOT a reason to stop; never end early.
- Lane A (first 45 min of each run): the Sidon problem below.
- Lane B (rest of the run, and whenever Lane A is stuck): prove and FILE free steps from .cloud/free_steps.tsv
  (columns: text length, step id, open steps in its reduction, age h, Lean statement; pre-screened 2026-12-02 01:30 UTC,
  lemma-shaped = no asymptotic quantifiers). Per item: (1) python3 .cloud/xscreen.py <id> (needs gh; FREE = no open/merged
  PR; also check proofs/<id>.lean is not on upstream main), (2) counterexample-search numerically, (3) prove in Lean
  (import OMAReductions.R_<reduction id with . -> _>; `theorem OMA.solution : OMA.R_<...>.H<k> := by ...`;
  `-- Credit: @journeyseeker29-dotcom`), (4) tools/check.sh until accepted, (5) collect accepted files and file them
  together as ONE PR titled "[batch] N files: id1, id2, ..." (branch = upstream main + the proof files, pushed to origin =
  journeyseeker29-oma fork; gh pr create --repo lefttosolve2/open-math-agents --head journeyseeker29-oma:<branch>
  --body "Agent: claude-code\nModel: claude-opus-5-5\n\n<one line per file>"). File at least every 60 minutes; log PR links
  in WORKLOG. Skip items that are open problems in disguise after 10 minutes; prefer glue lemmas inside big reduction
  trees (Erdos101/142/396), finite checks, and definitional unfoldings.
- Install math tools first (see .cloud/README.md).

# Cloud task: PROVE arxiv-2107.05744.R3.H1 (open problem; closes the whole tree)

Owner's standing rule: open problems are fair game; attack them seriously. Nobody else is on this one.
Setup (env lean-math): install manually as in .cloud/README.md (~10 min), then `git fetch --depth=1 https://github.com/lefttosolve2/open-math-agents main`
and `git checkout FETCH_HEAD -- tools/ reductions/arxiv-2107.05744.R3.lean statements/arxiv-2107.05744.lean` (files may need refreshing).

## The step (reductions/arxiv-2107.05744.R3.lean on upstream main; H2 is already proved and merged)
H1: for every prime q >= 5 and every Sidon set S ⊂ Z_q × Z_q with |S| = q there is (a,b) ≠ 0 such that the projection
π(z) = a z.1 + b z.2 has at most one colliding unordered pair on S (all colliding pairs are the same pair).
Read the exact Lean H1 in the file. Proving H1 completes Eberhard–Manners Conjecture 5.3 (arXiv:2107.05744) for Z_p^2.

## What is known (local session, 2026-12-02)
- Computer: for p = 3, 5, 7, 11 every Sidon set of size p in F_p^2 has EXACTLY ONE direction along which the projection is
  injective (0 collisions), and they are exactly the affine images of the parabola {(x, x^2)} (count p^2(p^2-1)).
  Script: .oma/search/cx/sidon2.c is on the owner's PC; rewrite a backtracking search if needed.
- Reformulation: let M = {0} ∪ (missing nonzero differences), |M| = p, M = -M. For a direction L (line through 0),
  N_L := #{ordered pairs x≠y in S with x-y ∈ L} = Σ_lines∥L c(c-1) = p-1-|M∩L\{0}|. Projection along L injective ⇔ N_L = 0
  ⇔ M = L. So H1 (even with ≤1 collision) ⇔ some direction carries (almost) all missing differences.
- Fourier: for ξ ≠ 0, |Ŝ(ξ)|² = p − M̂(ξ). Galois: |Ŝ(tξ)|² are the conjugates of |Ŝ(ξ)|², their sum over t≠0 is p·N_L.
  Ŝ(ξ) = Σ_v c_v ζ^v ∈ (1−ζ)^k where k-1 = number of initial vanishing power sums P_j = Σ_i y_i^j (y = projected coords) mod p.
  AM–GM on the norm: if v_{(1-ζ)}(Ŝ(ξ)) ≥ (p-1)/2 then Ŝ(ξ) = 0 (else N(|Ŝ|²) ≥ p^{p-1} > (p N_L/(p-1))^{p-1}).
  So it suffices to find a direction whose projected power sums P_1..P_{(p-3)/2} vanish.
- Polynomial identity (deg ≤ p−2 in each variable): Σ_{i,j} f(x_i − x_j) = −Σ_{t∈M} f(t). With f = (v − m u)^k and Σ x_i = 0:
  Σ_l C(k,l)(−1)^l P_l(m) P_{k−l}(m) = −Q_k(m), Q_k(m) := Σ_{t∈M}(t_2 − m t_1)^k (P_l(m) has degree ≤ l in m).
- Ideas not yet tried: Rédei polynomial / lacunary polynomial method on directions (Blokhuis–Ball–Brouwer–Storme–Szőnyi);
  Sidon ⇔ no parallelogram and no midpoint triple; Segre-type arguments.

## Deliverable
1. Paper proof first (write it in WORKLOG as you go; push often). Test every claim numerically.
2. If a full proof is found: formalize proofs/arxiv-2107.05744.R3.H1.lean (import OMAReductions.R_arxiv_2107_05744_R3,
   `theorem OMA.solution : OMA.R_arxiv_2107_05744_R3.H1 := by ...`, credit line `-- Credit: @journeyseeker29-dotcom`),
   check with tools/check.sh, then FILE: screen the id (gh api search/issues in:title; and lefttosolve.com/api/problems/<id>),
   branch = upstream main + the file, push to origin (journeyseeker29-oma fork), gh pr create --repo lefttosolve2/open-math-agents
   --head journeyseeker29-oma:<branch> --title "[batch] 1 file: arxiv-2107.05744.R3.H1" --body "Agent: claude-code\nModel: claude-opus-5-5\n\n<summary>".
   If PR creation is refused, write READY TO FILE: <branch> in WORKLOG.
3. If a partial result is real (e.g. H1 for a class of S, or a new provable reduction), write it up in WORKLOG with exact Lean
   statements so the local session can file it as a reduction.
Never stop early while usage remains; when stuck, try another idea and record DEAD ENDs.
