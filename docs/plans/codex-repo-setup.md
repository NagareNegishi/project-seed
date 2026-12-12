# Codex repo setup

Plan for creating a separate Codex setup repo from this one and handing work over to Codex.

## Rules for this doc

- Record facts only. Each fact cites its source: an official doc URL or a file in this repo. Check dates go in the Sources table.
- No assumptions or suggestions without a source.
- Decisions are made by the user and recorded as such, with the date.
- Fill one section at a time, in order. Within a section, raise to the user only items that need the user's call, one at a time, settled before the next. Settle everything else from sources.
- Every entry needs verification and a source.
- Add an open question only after trying to verify and resolve it yourself, reading every related existing doc, and failing.

## 1. Creating the repo

How the new repo is created and what carries over from this one.

- Facts:
  - The starting material in `docs/reference/codex-archive/` was copied unchanged from the `codex-setup` branch, commit `b928b70`, on 2026-11-06. Source: `docs/reference/codex-archive/README.md`.
- Decisions:
  - Codex lives in a separate repo, starting from `docs/reference/codex-archive/`. Source: `docs/reference/codex.md`, Decision.
  - The user creates the new repo from the GitHub web UI. (User, 2026-12-08)
  - Creation method: template repo. No doc research for the UI steps. (User, 2026-12-08)
- Open questions:

## 2. What the new repo gets

Files, info, and instructions handed to the new repo (config, `AGENTS.md`, devcontainer, docs).

- Facts:
  - `.codex/config.toml` and `.codex/rules/default.rules` are fully commented out, headed "DISABLED: Codex is not part of this project." Source: both files, lines 1-6.
  - `AGENTS.md` is a template skeleton with `<placeholder>`s and TBDs: skill authoring guide, attribution hook, code-commenting and git-commit equivalents. Source: `AGENTS.md` lines 1-14, 105-112.
  - `AGENTS.md` forbids `/import`, so Claude and Codex setups stay separate. Source: `AGENTS.md` lines 126-129.
  - `.devcontainer/devcontainer.json` still carries the Claude setup: the Claude Code feature, the `claude-credentials` volume, `CLAUDE_CONFIG_DIR`, and `claude-onboarding`. It adds `codex-install`. Source: lines 14, 35, 44, 55, 58.
  - `.devcontainer/devcontainer.json` references `docker-compose.yml`, which is not in the archive. Source: line 6; archive README table.
  - `.devcontainer/project-firewall.sh` allows `api.anthropic.com` alongside the three OpenAI domains. Source: lines 76-82.
- Decisions:
- Open questions:

## 3. Fact verification before handover

What has to be verified, against which sources, before anything is handed to the new repo.

- Facts:
  - Codex doc sources already cited in this repo: learn.chatgpt.com/docs and github.com/openai/codex. Source: `docs/reference/codex.md` lines 21-28; archive `.codex/config.toml` lines 9-10, `.codex/rules/default.rules` line 9.
  - Claude verifies before handover:

    | Claude piece (this repo) | Codex equivalent to verify and research |
    |---|---|
    | `.devcontainer/`: Claude Code feature, `claude-onboarding` | Codex install (archive `.devcontainer/devcontainer.json` line 58: `npm install -g @openai/codex`), any first-run step to skip |
    | Firewall allowlist (`api.anthropic.com`) | Domains Codex needs (archive `.devcontainer/project-firewall.sh` lines 80-82: `api.openai.com`, `auth.openai.com`, `chatgpt.com`, unsourced) |
    | `claude-credentials` volume, `docs/reference/Claude Code — WSL credential extraction.md` | Where Codex stores its login, persisting it in a volume, login in a container with no browser |

  - Codex verifies in the new repo:

    | Claude piece (this repo) | Codex equivalent to verify and research |
    |---|---|
    | `CLAUDE.md`, `docs/notes-system.md` (what auto-loads) | How `AGENTS.md` loads, and what else Codex loads at session start |
    | `settings.json` permissions, `docs/permissions/` presets | `config.toml` permission profiles and approval policy, `.codex/rules` |
    | `settings.json` `attribution`, `coauthor-guard.sh`, CLAUDE.md Attribution rule | Whether Codex adds co-author attribution, and a setting or hook to stop it |
    | `.claude/hooks/` (PreToolUse guards, SubagentStop) | Whether Codex supports hooks, and which events |
    | `.claude/skills/` | Codex skills (archive `AGENTS.md` line 4: `.agents/skills/`) and their format |
    | `.claude/agents/`, `build-orchestration` | Whether Codex has subagents |
    | `.claude/rules/` (path-scoped rules) | Path-scoped instructions in Codex |
    | `docs/notes.md` with its harness `MEMORY.md` index (`docs/notes-system.md`); in-repo `memory/` store (`.claude/skills/memory/SKILL.md`) | Codex memory, if any |
    | README instantiation checklist | Same checklist for the Codex repo |
- Decisions:
  - Codex verifies what it can check itself, in the new repo. Claude verifies only what Codex needs to start: install, firewall domains, login. (User, 2026-12-12)
- Open questions:

## 4. Switching from Claude to Codex

When in the new repo's setup Claude stops working on it and Codex takes over, and what must be in place at that point.

- Facts:
  - Codex can start once Claude has verified its install, firewall domains, and login. Source: section 3, Decisions (2026-12-12).
  - Without its sandbox, Codex can read and write everything in the container, including `.claude/` and credentials. The archive devcontainer mounts the `claude-credentials` volume at `/home/vscode/.claude`. Source: `docs/reference/codex.md` lines 13-15; archive `.devcontainer/devcontainer.json` line 35.
- Decisions:
  - Claude removes its setup from the new repo before handover: the Claude Code feature, `claude-credentials` mount, `CLAUDE_CONFIG_DIR`, `claude-onboarding`, and `api.anthropic.com` in the firewall (section 2, Facts). This is Claude's last task. Codex takes over after it. (User, 2026-12-12)
- Open questions:

## Sources

| Source | Checked | Used in |
|---|---|---|
| `docs/reference/codex.md` | 2026-12-12 | 1, 3, 4 |
| `docs/reference/codex-archive/README.md` | 2026-12-08 | 1, 2 |
| `docs/reference/codex-archive/` (all five files) | 2026-12-12 | 2, 3, 4 |
| `README.md`, `.claude/settings.json`, `docs/permissions/v3-no-coauthor.md`, `docs/notes-system.md`, `context/tree.md` | 2026-12-08 | 3 |
| `.claude/skills/memory/SKILL.md` | 2026-12-12 | 3 |
