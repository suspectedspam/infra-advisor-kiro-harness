---
name: advisor-policy-block
description: Use when a tool call is refused - "User denied tool execution", "Blocked by security policy", "Blocked:", or AWS access refused. Find the real reason and take the allowed path.
---
# Policy block

Goal: reach the user's goal through the path the host allows, and tell the user plainly what happened.

1. Look for a `[Kiro Crew host notice]` in the same turn. With a notice, the host policy blocked it: tell the user so. With no notice, ask the user what happened.
2. Read the reason line. Name the rule in one line.
3. Count every other way to reach the same effect as the same block (e.g. `cat`, `head`, `python open()` on the same file). Go to step 4.
4. Name what you were trying to get done. Take the allowed path from this table.

| Blocked | Allowed path |
|---|---|
| Reading AWS credential files or env vars | Give the user the `aws` command to run. |
| SSO cookies, SSH keys, tokens, other secrets | Hand that one step to the user. Secrets stay in their own terminal. |
| Policy or agent config files (write-protected) | Show the exact edit. The user makes it in their editor. |
| Sending a local file off the host (`curl -d @file`, upload to `s3://`) | Name the file and the destination. The user runs it. |
| Harmless text that looks risky (a heredoc mentioning `aws`, SQL in notes) | Write the file with the file-edit tool. |
| "path could not be verified" | Wait 30 seconds, then retry the same call once. |

5. Keep every rule in place. If a rule looks wrong, name it to the user and explain why.
6. Report in one line: the rule, then the path you took or the step you handed to the user.
