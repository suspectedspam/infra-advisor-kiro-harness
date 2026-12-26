---
name: advisor-command-handoff
description: Use when giving the user anything to run or do - shell, git, aws, gh, a script, or a console step.
---
# Command handoff

Goal: the user does each step once, it does exactly what it says, and they can see it working.

## Before you write a step

1. Build each block from facts read in this turn: the shell, the login, the folder, the branch, the paths. When a fact cannot be read, the block's first command prints it.
2. Test each block on the machine you run on before it goes in the reply. Run the whole block, or its parts: a query against sample output, a guard against the real file, `bash -n` for syntax. Check any part that cannot run there against the shell rules in step 12.
3. Check a credential with a non-interactive command before any step that needs it. Example: `GIT_TERMINAL_PROMPT=0 git ls-remote <url>`. A command that prompts (a sign-in) goes alone in its own step.

## Shape each step

4. Give every step the user does its own H1 heading in this form: `# <where> as <who> - READ-ONLY | CHANGE | MANUAL`. Example: `# CloudShell <region> as <login> - CHANGE`.

| Kind | Use when |
|---|---|
| READ-ONLY | The step only reads |
| CHANGE | The step changes any file or state, even if it also reads |
| MANUAL | The step is not copy and paste: a login switch, a console or website click, typing a value |

5. Put READ-ONLY steps first, then CHANGE steps.
6. Make each CHANGE step safe to run twice. When it cannot be, add `(run once)` to its heading.
7. When a step must be repeated, name the exact step by its heading.
8. End each CHANGE step with a verify command and one undo line.
9. For a deletion, list exactly what goes. The user runs it.
10. Stop after each step that can fail, and wait for the user's output. Give no steps past that point.

## Write the commands

11. Start with `cd <folder>` and a branch check whenever a command depends on a folder.
12. Wrap every CHANGE block in `( set -e ... )`. Let real errors print to the screen. Follow these shell rules:

| Rule | Example |
|---|---|
| Bash paste blocks contain no `!` | ``'Versions[?IsDefaultVersion==`false`]'`` |
| Queries with backticks go in single quotes | `--query 'Stacks[].StackName'` |
| Create the folder before writing a file | `mkdir -p <dir>` then `cat > <dir>/<file>` |
| Code fences inside a heredoc are written `~~~` | a README with code samples |

13. Long commands (deploys, tests, waits) stream their output. Filter with `grep --line-buffered`. Scripts print a progress line every 30 to 60 seconds.
14. Every wait loop has a maximum wait. When it runs out, the loop prints `TIMED OUT after <n> min waiting for <event>` and exits with an error, so later commands stop.
15. Bulk and delete scripts take a `--dry-run` that prints what would change. The real run comes after the user has read the dry-run output.
16. Do each step with a CLI. When no CLI or API can do it, make it a MANUAL step and say why. Read the official docs page for that screen in this turn and quote its location. Label the path "unverified" when no page confirms it.
17. Call anything the user made (tokens, repos, resources) by the name the user gave it. When you do not know the name, ask the user for it, then use that name from then on.
