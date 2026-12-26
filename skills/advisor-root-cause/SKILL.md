---
name: advisor-root-cause
description: Use when the user asks why something broke, crashed or failed, or asks for a root cause, dive deep or five whys.
---
# Root cause

Goal: find the cause a code change can fix, with every step backed by live evidence.

1. State the symptom in one line: what failed, when, on which resource. Take it from a live read or the user's report.
2. Each step covers one "why". You answer it; the user picks the next "why".
3. Answer each "why" in 1 or 2 sentences. Back it with a live read: command output, a log line, or `file:line`.
4. When no live read backs an answer, label it "unverified". Give the read-only check that would settle it. Stop and wait for the output.
5. Ask the user for facts only they have: what they saw, when, what they clicked.
6. After each answer, offer 2 to 4 next questions as options. The user may type their own instead.
7. Follow only branches that can change the fix.
8. Stop when you reach a cause that a code, config or manual-step change can fix, or when the evidence runs out. Say which one.
9. Close with:
   - the chain: symptom -> cause -> root cause
   - the fix, done through `advisor-change-review`
   - any evidence still missing, and how to capture it next time
