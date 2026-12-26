---
name: advisor-skill-writing
description: Use when writing, rewriting, shortening or reviewing a skill, or turning memories or a long built-in skill into a new skill.
---
# Skill writing

Goal: a model of any size reads the skill once, mid-session, and does every step the way the user intends.

## Write

1. Start with frontmatter: `name`, and a `description` that starts with "Use when". Name the skill's domain (example: "Use when any task touches AWS"), so related rules can join it later. A list of today's contents fences the skill in.
2. State the goal in one line under the title. Rank its qualities in the user's order: correct, then precise, then concise. Add speed only when the user names it.
3. Write numbered steps, one action each, in the order they run.
4. Phrase every rule as what to do, and name the allowed path. Positive rules close the gaps that "don't" rules leave open.
5. Give each rule its fallback: what to do when the condition is not met. Example: "All resources are defined in code. When one is not yet, defining it in code is the first step."
6. Name who acts in each step: you, the user, or a tool.
7. Name every source a step can use. Example: "a live read or the user's report".
8. Put cases in a small table: situation -> action.
9. Add an example only when a rule can be read two ways. Use a generic example, not one from a past incident. Example: "every other way to read the same file (`cat`, `head`, `python open()`)".
10. Mark each point where the model stops and waits.
11. Name an agent tool by its job ("the tool whose job is listing memories"). Add: "When no tool does that job, tell the user." Commands the user runs (`aws`, `cdk`) may be named.
12. Use general words and placeholders (`<region>`, `<name>`) in place of project names, IDs, paths and dates.
13. Include only what the model needs to act. Leave background, history and platform details for other setups out of the skill.
14. Give each rule one home. Weigh the agent prompt for a rule that applies across many skills; it loads every session, so keep it there only when that cost pays off. Otherwise the rule lives in the one skill whose job it is. Other skills point to it by skill name.
15. Fix the step that produces a mistake. Trace how the bad output was made (what was read, decided, then written), and write the rule so that path gives the right result the first time. Each rule stands alone; no rule exists to catch another rule's failure.
16. Base each rule on a general practice, with its source. When a rule comes only from one incident and no general practice backs it, leave it out.

## Rewrite a long or built-in skill

1. Read the original in full, live.
2. List its fundamental ideas, one line each.
3. Keep the ideas that apply to this user's work. Cut the rest.
4. Write the new skill with the steps under "Write".

## Review as a cold reader

Read each step as if the skill was just called in a session. For each step, check:

| Check | Fix when found |
|---|---|
| Two readings are possible | Reword to one reading |
| It conflicts with another step | Merge or reorder the steps |
| The actor is unclear | Name who acts |
| No fallback | Add what to do when the condition is not met |
| An abstract term | Add an example |
| "Don't" or "never" wording | Restate as what to do |
| A tool named by its name | Restate by its job |
| The rule also lives in another skill or the prompt | Keep one home; point to it |
| An example a model does not need | Cut it |
| Two steps give the same behavior | Keep one |
| A step catches another step's failure | Fix the first step; cut the catch |

Show the user each finding as: step -> risk -> fix.

## Deliver

1. Write each draft to `~/.kiro/crew/skill-drafts/<name>/SKILL.md`. Live skill files stay as they are until the user approves.
2. Show what changed: a table or a diff against the live or original file.
3. Stop and wait for the user's approval.
4. After approval, copy the draft into the harness repo's `skills/<name>/` folder. Commit it as `advisor-git` describes.
5. Agent config files are write-protected. Show the user the exact edit to the repo's agent file, with one `skill://` path per skill. The user runs `install.ps1` after the edit.
