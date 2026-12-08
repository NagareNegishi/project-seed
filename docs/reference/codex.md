# Codex

Codex is not part of this project. Do not add Codex setup to the Claude branches.

## Decision

A constrained Codex cannot run alongside the Claude Dev Container.

- The only documented way to constrain Codex is its own sandbox. On Linux that is
  `bwrap` plus `seccomp`, and filesystem-restricted execution requires `bwrap`.
- `bwrap` needs namespace operations this container blocks. Running it means
  loosening the container, which weakens the Claude setup.
- Without its sandbox (`--sandbox danger-full-access`), Codex can read and write
  everything in the container, including `.claude/` and credentials. Claude's
  permissions and hooks do not bind it.

If Codex is needed, build it in a separate repo, where the container can be
loosened for `bwrap` without touching this one. That repo references this repo's
constraints and conventions by adapting them into Codex's own files (CLAUDE.md
rules into `AGENTS.md`, `docs/permissions/` policies cited as is). Codex never
reads this repo's `.claude/` or `CLAUDE.md`.

## Sources (checked 2026-12-08)

- https://learn.chatgpt.com/docs/agent-approvals-security.md: "Linux uses `bwrap`
  plus `seccomp` by default." and "the sandbox may not work if the host or
  container configuration blocks the namespace, setuid `bwrap`, or `seccomp`
  operations that Codex needs."
- https://github.com/openai/codex/blob/main/codex-rs/linux-sandbox/README.md:
  "Filesystem-restricted execution requires bubblewrap."
- https://learn.chatgpt.com/docs/agent-configuration/rules.md: rules are
  experimental and apply to commands "outside the sandbox". They do not replace it.

## Guards in this repo

- `.gitignore` excludes `AGENTS.md`, `.codex/`, `.agents/`.
- `.github/workflows/block-codex-merge.yml` fails any PR from `codex-setup` into
  `main` (required check in the "Block-codex" ruleset).
