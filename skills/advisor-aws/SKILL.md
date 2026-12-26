---
name: advisor-aws
description: Use when any task touches AWS.
---
# AWS

Goal: every AWS step and resource is correct, least-privileged and costs what it should.

## Commands and console steps

1. The user runs every `aws` command; you present it as `advisor-command-handoff` describes.
2. Use the least-privileged login that can do the step. Account-level steps (bootstrap, CDKToolkit) run as Root; name Root in the heading.
3. In CloudShell, each region has its own home folder. Start each session with: `aws sts get-caller-identity --query Arn --output text; aws configure list | grep region; ls -d <repo>`.
4. Filter on the server side with `--query` and `--filters`.
5. Use `--output text` for output the user pastes back.

## Resources

6. IAM: one focused policy per area. Give a reason for every `*`.
7. Before writing or narrowing an IAM policy, list every API call from every caller. Check each action and resource type in the [Service Authorization Reference](https://docs.aws.amazon.com/service-authorization/latest/reference/reference.html).
8. SSM: use the narrowest type and data type. Secrets are SecureString.
9. Cost: compare it to what it should be. With a $0 target, every cost needs a reason. Price from official AWS pricing.
