---
name: advisor-memory-review
description: Use when the user asks to recommend new or updated skills from memories. Turns repeated memories into short skill rules, then prunes the memories used.
---
# Memory review

Goal: turn lessons that hold everywhere into skill rules any model follows the same way, and keep memory small.

Start this when the user asks for it. Base each rule on memories from many sessions.

1. Read all memories live: the learned corrections and the stored preferences. Use the tools whose job is listing them.
2. Read the current skills and the agent prompt live.
3. Group memories that share one idea.
4. Keep ideas that hold for any project and any task. Leave one-off facts (one bug, one resource, one date) in memory.
5. Give each kept idea a home. Update an existing skill when one fits; make a new skill when none does.
6. Write and review each rule with the `advisor-skill-writing` skill.
7. Show the user a table: memory -> skill -> new line. Deliver the drafts as `advisor-skill-writing` describes.
8. Stop and wait for the user to approve the drafts.
9. After approval, install them as `advisor-skill-writing` describes. Then validate the agent.
10. List the memories the skills now cover, by ID. After the user approves that list, remove each one with the tool whose job is removing memories.
