# Codex

Codex is not part of this repo. Its setup lives in the separate `codex-seed` repo.

## Why (checked 2026-12-08)

- On Linux, Codex sandboxes commands with `bwrap` plus `seccomp`, which need namespace,
  setuid `bwrap` and `seccomp` operations the container would have to allow.
  Source: https://learn.chatgpt.com/docs/agent-approvals-security.md
- Without its sandbox, Codex can read and write everything in the container, including
  `.claude/` and credentials. Claude's permissions and hooks do not bind it.
- Codex rules are experimental and apply only outside the sandbox.
  Source: https://learn.chatgpt.com/docs/agent-configuration/rules.md

## Guard

- `.gitignore` excludes `AGENTS.md`, `.codex/`, `.agents/`.
