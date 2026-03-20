# Claude Code Skills

9 reusable skills for [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

## Installation

```bash
# Copy all skills
cp -r */ ~/.claude/skills/

# Or pick individual ones
cp -r secure/ ~/.claude/skills/
```

Restart Claude Code after copying. Skills are auto-detected from `~/.claude/skills/`.

## Skills

| Skill | Trigger | What it does |
|-------|---------|-------------|
| **secure** | `/secure`, "security check", "is this secure" | OWASP top 10 audit, secret scanning, auth gap detection. Two modes: code audit + threat model. |
| **grill** | `/grill`, "grill me on these changes" | Quizzes you on your own code changes before you PR. Senior engineer energy. |
| **verify** | `/verify`, "pressure test this" | Spins up parallel adversarial agents to hunt bugs, check security, challenge assumptions. |
| **techdebt** | `/techdebt`, "find tech debt", "what needs cleanup" | Scans for duplicated code, inconsistencies, and code smells. Severity-classified report. |
| **elegant-redo** | `/elegant-redo`, "this is working but messy" | Scraps a working-but-messy implementation and rewrites it cleanly. |
| **vibe-pm** | "how should this work?" | Product thinking for vibe coding. Transforms vague ideas into buildable descriptions without over-specifying. |
| **kickoff** | `/kickoff`, "start a new project" | Bootstraps a new project: git repo, CLAUDE.md, project structure, optional Railway link. |
| **orchestrate** | `/orchestrate`, "fan out agents" | Splits work across 2-5 parallel agents for building, researching, or reviewing simultaneously. |
| **meta-rule** | `/meta-rule` | After Claude makes a mistake, updates CLAUDE.md so it doesn't happen again. |
| **refactor-skill** | "refactor this skill", "make this skill better" | Audits and refactors a Claude Code skill against best practices. |

## Skill Structure

Each skill is a folder with `SKILL.md` (required) plus optional reference files:

```
secure/
  SKILL.md             # Main definition: triggers, instructions, gotchas
  checklist.md         # OWASP checklist
  secret-patterns.md   # Regex patterns for secret detection
  severity.md          # Severity classification guide
  report-template.md   # Output format
```

## License

MIT
