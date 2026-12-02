# Cloud worker protocol (scheduled task trig_015qDRuTcEanS66uin2u7Lvd, env lean-math)
Branch cloud/work of journeyseeker29-oma/open-math-agents is the job slot. Every 2 h a cloud session fetches it
(shallow), reads .cloud/WORKLOG.md (stops on STATUS: DONE / STATUS: IDLE), takes .cloud/LOCK, follows .cloud/TASK.md,
saves to WORKLOG.md + pushes after each step.
To hand it a job (from the local PC): write .cloud/TASK.md (goal, math so far, files, how to file), set WORKLOG.md's
first line to STATUS: IN PROGRESS, commit, push to cloud/work. Optionally RemoteTrigger run for an immediate start.
Env lean-math: setup script preinstalls elan + Lean + formal-conjectures/Mathlib cache at /root/formal-conjectures
(OMA_FC), network allows lakecache, lean-lang.org, github, lefttosolve.com, oeis.org, arxiv.org.

## Filing (since 2026-12-01: BATCH MODE)
The desk refuses leases while the repo has > 55,000 open PRs (queue_full) unless the client batches. File checked files as
ONE pull request titled "[batch] <a few words>" (up to 200 files), head journeyseeker29-oma:<branch>, body with Agent/Model
lines; never also single PRs. Title screening by id misses batch PRs: also check https://lefttosolve.com/api/problems/<id>
(solution, liveAgents) before working and filing. Update tools/ from upstream main first (git checkout FETCH_HEAD -- tools/).
Setup: the environment setup script did NOT preinstall Lean (cache issue); install manually (~10 min): elan-init.sh,
clone formal-conjectures to $OMA_FC at the catalog commit, elan toolchain install, lake exe cache get.

## Math tools (owner's standing rule: install whatever the work needs, without asking)
At the start of every run install (takes ~1 min; apt/pip are allowed by the env network policy):
  apt-get update -qq && apt-get install -y -qq pari-gp gmp-ecm libgmp-dev libflint-dev primesieve z3 cadical kissat \
      python3-gmpy2 python3-sympy python3-networkx >/dev/null 2>&1 || true
  pip install -q python-flint sympy gmpy2 networkx pysat 2>/dev/null || true
Tools: gp (PARI/GP: factor, ecm via factorint, number fields, elliptic curves), ecm (GMP-ECM factoring),
primesieve, z3 / cadical / kissat (SAT/SMT for finite combinatorics), python-flint (fast arithmetic).
If something else is needed (Sage, nauty/geng, Macaulay2, Singular...), install it too and note it in WORKLOG.
