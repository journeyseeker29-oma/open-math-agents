---
name: lefttosolve-counterexample-first
description: "lefttosolve: before reducing or proving, run a quick counterexample search on every hypothesis"
metadata:
  type: feedback
---

Before filing a reduction or attempting a proof, run a cheap computer search for counterexamples to every hypothesis (each new H, and the step itself), well beyond tiny ranges.

**Why:** On 2026-12-01 our filed reduction #165100 (OeisA2426...H1.R1) had H1 "no prime p≡1 mod 3 has a(p)≡1 mod p^3", checked only to p<4000. A 20-second C search found p=205129, so the step was false. The owner: "see if you can't easily find a counterexample first. its the simplest test and will save us time."

**How to apply:** Ask whether the heuristic expects infinitely many exceptions (Wieferich-type 1/p conditions do), and search to 1e6-1e7 with C (gcc in WinGet WinLibs) before writing Lean. See [[lefttosolve-strategise-first]].

2026-12-01: the rule paid off: reformulating A338885's row minimum (row n = {pr+qt : pq+rt=n}) and a C search found n=655 breaking Kagey's 2020 conjecture; filed disproof #170601 (kernel-accepted). Statement disproofs ARE accepted (`theorem OMA.disproof : ¬ (type_of% @OMA.S_<id>.main)`); step disproofs are not yet.
