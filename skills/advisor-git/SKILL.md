---
name: advisor-git
description: Use when committing, branching, pushing, or opening or merging a pull request.
---
# Git

Goal: main holds only files that get used again, in one clean commit per change.

1. Commit a file only when something will run or read it again. Say which future runs use it. One-time checks stay out of the repo.
2. Test in the working shell before pushing: build, unit tests, `cdk diff`. Push only code that passed. Later pushes to the same branch fix what the Gamma test finds.
3. Commit chosen files in four steps: `git status`; `git add <paths>` (or `git rm --cached <paths>`); check that `git diff --cached --name-only` lists exactly those paths; `git commit -m "<msg>"` with no paths after it.
4. For every pull request, give a title and a description with Why, What changed, Tested (pass or pending, as `advisor-testing` defines), and Risk/Undo. Source: [GitHub PR best practices](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/getting-started/best-practices-for-pull-requests).
5. Open and merge pull requests with `gh` (`gh pr create --body-file`, `gh pr merge --squash`) after a check for uncommitted and unpushed work.
6. Confirm the merge and the remote branch deletion with a read from the GitHub API.
