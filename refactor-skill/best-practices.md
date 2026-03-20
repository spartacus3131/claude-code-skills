# Skill Best Practices Reference

## Target Line Counts
- Task skills (numbered workflow): 18-30 lines in SKILL.md
- Reference skills (lookup/frameworks): SKILL.md under 30, heavy content in supporting files
- Supporting files: no limit, but each file has a single purpose

## Frontmatter Rules
- `name`: kebab-case, matches folder name, no spaces or capitals
- `description`: Must contain WHAT (what it does) + WHEN (3-5 trigger phrases and conditions)
- Under 1024 characters, no XML tags (< >)
- Optional: `allowed-tools`, `metadata` (author, version, mcp-server)

## Three-Level Disclosure
1. Frontmatter description → auto-invocation trigger (always loaded)
2. SKILL.md body → workflow steps and rules (loaded when relevant)
3. Supporting files → reference tables, examples, templates, scripts (loaded on demand)

## What Belongs in SKILL.md vs Supporting Files

| Keep in SKILL.md | Move to supporting files |
|-------------------|--------------------------|
| Numbered steps | Rating tables / scoring rubrics |
| Core rules (3-5 max) | Output format templates |
| File references | Before/after examples |
| Preflight checks | Long command references |
| Single-sentence rationale | Best practice lists (like this file) |

## Preflight Pattern
All skills that depend on external state must check for it first:
- git repo → `git rev-parse --is-inside-work-tree`
- gh auth → `gh auth status`
- CLAUDE.md → file existence test
- Code files → check directory is not empty
- MCP server → check connection status

## Common Audit Flags
- "be helpful" or "be thorough" → delete (default behavior)
- Generic error handling prose → replace with preflight checks
- Output format embedded in SKILL.md → move to reference.md
- Examples embedded in SKILL.md → move to examples.md
- More than 5 rules → consolidate or move to reference.md
- "Complete in under X minutes" → delete (aspirational, not instructional)
