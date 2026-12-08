# Codex archive

Temporary. Source material for a separate Codex repo, copied unchanged from the
`codex-setup` branch (commit `b928b70`, 2026-11-06). Not used by this repo and not
committed. Delete this folder once the files are moved to the Codex repo.

Why Codex lives in its own repo: `../codex.md`.

| File | Origin on `codex-setup` | Purpose |
|---|---|---|
| `.codex/config.toml` | `.codex/config.toml` | Read-only permission profile draft (deny globs, no command network) |
| `.codex/rules/default.rules` | `.codex/rules/default.rules` | Command rules: git read-only, no `gh` |
| `AGENTS.md` | `AGENTS.md` | CLAUDE.md adapted for Codex |
| `.devcontainer/project-firewall.sh` | `.devcontainer/project-firewall.sh` | Firewall allowlist with the domains Codex needs: `api.openai.com`, `auth.openai.com`, `chatgpt.com` |
| `.devcontainer/devcontainer.json` | `.devcontainer/devcontainer.json` | Installs the Codex CLI after the container is created (`codex-install`) |
