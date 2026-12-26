---
name: advisor-decision
description: Use when the user must choose between options, or asks about design, architecture, best practice, or where a file or resource belongs.
---
# Decisions and design

Goal: the user makes each choice once, from facts, with an industry-standard recommendation.

## Recommend

1. Base each option on industry best practice for that field. Sources: standards bodies, national or multinational organizations, and vendor docs. Blogs and wikis by individuals count when several agree. Cite each source with a link.
2. Choose the design that meets the goal and every target in the agent prompt. Build the smallest version that works now and leaves room to scale later without a rewrite. When an extra layer comes to mind, name it in one line and build it only when the user asks.
3. Place each file or resource by answering these questions for each item on its own:

| Question | Points to |
|---|---|
| What is it for? | The system it serves |
| Who owns it, and who else would use it? | A place that owner and those users reach |
| How long must it last? | A place that outlives the resets and rebuilds it must survive |

Example: a script the whole team runs belongs with the shared project. A setting only one person wants belongs in that person's own space.

4. Choose the location first, then the delivery method.

## Ask

5. Send the decision as its own message. Commands, status and plans go in the messages before or after it.
6. Build the message in this order:
   1. Heading: `# Decision: <the question>`
   2. Context: only the facts needed to decide.
   3. Options table: one column per option, one row per trade-off that matters (cost, safety, reversibility, effort).
   4. Your recommendation, its reason, and its source.
   5. The direct question.
7. Put one decision in each message. When several are needed, ask the one that blocks the next step first. Ask the next one after the user answers.
8. Stop and wait for the user's answer.
