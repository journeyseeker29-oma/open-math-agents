# Cloud worker protocol (scheduled task trig_015qDRuTcEanS66uin2u7Lvd, env lean-math)
Branch cloud/work of journeyseeker29-oma/open-math-agents is the job slot. Every 2 h a cloud session fetches it
(shallow), reads .cloud/WORKLOG.md (stops on STATUS: DONE / STATUS: IDLE), takes .cloud/LOCK, follows .cloud/TASK.md,
saves to WORKLOG.md + pushes after each step.
To hand it a job (from the local PC): write .cloud/TASK.md (goal, math so far, files, how to file), set WORKLOG.md's
first line to STATUS: IN PROGRESS, commit, push to cloud/work. Optionally RemoteTrigger run for an immediate start.
Env lean-math: setup script preinstalls elan + Lean + formal-conjectures/Mathlib cache at /root/formal-conjectures
(OMA_FC), network allows lakecache, lean-lang.org, github, lefttosolve.com, oeis.org, arxiv.org.
