---
name: custom-project-starter
description: One-time project initialization with the Project Starter Seed (create, take over, extend or read-only diagnose a project's engineering setup). Run only when the user explicitly invokes it.
disable-model-invocation: true
argument-hint: "[new | takeover | extend | diagnose] [project path or goal]"
---

# Project Starter (Claude Code launcher)

Version: v1.0 | Revised: 2026-12-20 | Seed basis: `CODEX/Project_Starter_Seed.md` v3.4

The seed is the single authoritative initialization specification; this skill only loads it and maps Codex-specific terms to Claude Code. Do not restate or override the seed here.

## Load the seed

1. Use the copy the user names. Otherwise read the formal version: local AGENT_CONFIG clone `CODEX/Project_Starter_Seed.md` if the user points to one, else https://raw.githubusercontent.com/neoggyy0814/AGENT_CONFIG/main/CODEX/Project_Starter_Seed.md. Record the version line and the commit or blob actually used.
2. Read section 0 first; read other sections when their stage is reached. Read `References/README.md` and only the knowledge files the current decision needs (seed 2.2).
3. Arguments: $ARGUMENTS. With no initialization intent (only reading or discussing), do not create files (seed 0.1). `diagnose` is read-only (seed 5.3).

## Claude Code mapping

- **Global instructions** (seed 0.4): the user's `~/.claude/CLAUDE.md` together with the global workflow skills it lists (`custom-engineering-method`, `custom-task-handoff`, `custom-verify-acceptance`, `custom-formal-delivery`, `custom-retention-cleanup`); where the seed defers to effective global rules, load the matching skill. Check what actually loaded with `/memory` when completeness matters; never edit it during initialization.
- **Project rule file** (seed 3.1, 3.2): keep `AGENTS.md` as the single project rule file so Codex and Claude Code share it; Claude Code reads `AGENTS.md` when the project has no `CLAUDE.md` or `CLAUDE.local.md` in or above the working directory. Create a project `CLAUDE.md` only when Claude-specific project rules are needed; it must then start with `@AGENTS.md` and add only Claude-specific lines, since an existing `CLAUDE.md` stops `AGENTS.md` from loading by itself. If the project will be used only with Claude Code, a single `CLAUDE.md` may take the `AGENTS.md` role. Do not create `CLAUDE.local.md` for shared rules.
- **Codex home and device guide** (seed 2.3): read `~/.claude/SHARED_ENVIRONMENT.md`, else `~/.codex/SHARED_ENVIRONMENT.md`; it points to the device guide and is not an instruction authority.
- **Skills and rules** (seed 2.3, B): project skills go in `.claude/skills/<name>/SKILL.md`, path-scoped rules in `.claude/rules/` with `paths` frontmatter. Add them only for a real, recurring project procedure or file-type rule; reference them from the project rule file instead of copying their text.
- **Permissions** (seed section 6): the seed's gates still apply. Claude Code permission prompts do not grant extra authorization. Write `.claude/settings.json` permission rules or hooks only when the user wants a rule enforced rather than advised.
- **Handoff and compaction** (seed 5.2): the `README.md`-named handoff record is authoritative; the session todo list and auto memory are not substitutes. Update the record before long steps that may trigger compaction.
- **Collaboration** (seed B5): "dot" coordination and unattended tracking are configured only when the user explicitly needs them.

When initialization is complete (seed section 7), stop using this skill and the seed; daily work follows the global and project instructions.
