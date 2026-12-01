---
name: verify-before-reporting
description: "Double-check facts (right file, process really running) before telling the user a status — they've been burned twice"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 9ea9cfcd-5c34-4b6f-85ed-850d75d0442c
  modified: 2026-11-29T19:11:16.750Z
---

Before reporting a status, verify it against the exact item. Match full paths, not loose name patterns. Confirm that a launched process and its log really exist.

**Why:** On 2026-11-29 two mistakes upset the user. First, dupscan.py was reported as running when it had crashed on start ("you IDIOT!!!"). Second, lesson 10 was reported as "100% saved" because a `startswith('10 ')` lookup matched a different, complete "10 …" file in another folder; the real figure was 94%. The user said "be more careful from now on."

**How to apply:** Look things up by the exact full key or path. Cross-check a surprising number (e.g. a big jump) against the job's own log before announcing it. When unsure, say "checking" instead of guessing. See [[disk-rescue-state]].
