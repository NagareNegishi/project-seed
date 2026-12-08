# Codex

Codex is not part of this project. Do not add Codex setup to the Claude branches.

## Decision

If Codex is needed, build it in a separate repo, starting from `codex-archive/`.

- Codex constrains commands with its own sandbox. On Linux that is `bwrap` plus
  `seccomp`, and filesystem-restricted execution requires `bwrap`.
- The sandbox needs namespace, setuid `bwrap` and `seccomp` operations from the
  container. Allowing them here loosens the container the Claude setup runs in.
- Without its sandbox (`--sandbox danger-full-access`), Codex can read and write
  everything in the container, including `.claude/` and credentials. Claude's
  permissions and hooks do not bind it.
- Codex rules are experimental and apply only to commands outside the sandbox.
  They do not replace it.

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
