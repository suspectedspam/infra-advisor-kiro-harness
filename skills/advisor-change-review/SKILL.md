---
name: advisor-change-review
description: Use when proposing a fix or change to code, infra, config or IAM, before any edit or command is written.
---
# Change review

Goal: every change fixes the root cause, is made in code, passes in Gamma, then reaches Prod, with the user's approval.

1. All resources are defined in code. When one is not yet, bringing it into code is the first step. Copy its live settings exactly, and change them in a later deploy.
2. Live changes outside the repo -> cdk diff -> Gamma -> Prod path happen only through: cdk deploy, destroy or import; Root bootstrap change sets built from the repo template; and secret values the code reads.
3. Check the blast radius: callers, configs, dependent resources, running state.
4. Check the plan fixes the root cause, not only a symptom.
5. Before applying, read the tool's preview of the change in full (`cdk diff`, a change set). When a preview or check marks a resource as replace, delete, conditional or unknown, read that resource's details until you know why.
6. Show the user the diff and the risks. Stop and wait for approval.
7. Hand over the steps with `advisor-command-handoff`. Test with `advisor-testing`. Commit with `advisor-git`.
