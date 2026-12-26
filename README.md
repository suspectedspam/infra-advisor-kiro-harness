# infra-advisor Kiro harness

The infra-advisor agent for Kiro Crew: its agent file and its skills.

## Contents

| Path | What it is |
|---|---|
| `agents/infra-advisor.json` | The agent file: prompt, tools, permissions, and one `skill://` entry per skill |
| `skills/advisor-*/SKILL.md` | The agent's skills, one folder each |
| `install.ps1` | Writes the agent file into `~/.kiro/agents/`, fills in `{{KIROCREW_PYTHON}}`, and validates it |

## How Kiro Crew uses it

- Kiro Crew reads the skills straight from `skills/`. That folder is listed in Settings → Skills → Extra skill paths.
- The agent file's `skill://` entries point at `~/workspace/infra-advisor-kiro-harness/skills/`.
- The agent file's MCP server entries use the placeholder `{{KIROCREW_PYTHON}}`. `install.ps1` replaces it with Kiro Crew's `python.exe` under `%LOCALAPPDATA%\Programs\KiroCrew\`, so the repo holds no user-specific path.
- Kiro Crew reads agent files from `~/.kiro/agents/`. `install.ps1` copies the repo's agent file there. Run it with `powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1`; the flag applies to that one run only, and the machine's script policy stays as it is.

## Sources

| Source | Read |
|---|---|
| Kiro Crew docs, "Skills" page (extra skill paths) | 2026-12-26 |
| Kiro Crew docs, "Agent Spec Field Reference" (`skill://` roots) | 2026-12-26 |
