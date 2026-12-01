---
name: long-jobs-no-questions
description: "During long-running jobs, never block on a question — decide sensibly and keep going to the end"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 9ea9cfcd-5c34-4b6f-85ed-850d75d0442c
  modified: 2026-11-26T14:09:21.848Z
---

When running a long multi-step job (e.g. the D: disk rescue, Nov 2026), do NOT stop to ask the user questions mid-way. Pick the recommended option yourself, say what you chose, and continue the WHOLE thing without stopping.

**Why:** The user fell asleep expecting the job to finish and woke up to find it paused on an AskUserQuestion dialog — hours lost. They said: "dont ask me anything again ... run the WHOLE thing without stopping."

**How to apply:** Get any needed approvals (e.g. admin/UAC prompts) up front while the user is present, then run unattended. Report decisions in the final summary instead of asking. Only stop for something genuinely destructive/irreversible.
