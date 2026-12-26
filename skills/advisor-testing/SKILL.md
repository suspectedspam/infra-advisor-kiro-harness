---
name: advisor-testing
description: Use when planning or running a test, a Gamma test, or deciding whether a fix worked.
---
# Testing

Goal: a test passes only when it proves what it claims. Correct first, then precise, then concise.

1. Pick the test that proves the change. Cut steps that prove nothing.
2. Write the test as one script the user runs in one shell. It starts any long process in the background, checks each signal itself, and prints PASS or FAIL for each check.
3. When a check needs a person (example: joining as a player), the script prints what to do and waits for the signal.
4. Name the exact signal each check reads. Read that signal itself, because a fallback path can give the same end result.
5. Read each signal only after the step it depends on has finished. Confirm that step finished first, from its log line or event time.
6. Call a test passed only from output you or the user saw. Every other result is pending.
