<!-- Template skeleton. Replace every <placeholder>.
     Delete sections that do not apply. -->

**Skill work**: before polishing or adding a skill in `.claude/skills/`, read
`docs/skills/new-skills.md` (authoring and polish guide).

**Config work**: changes to `.claude/settings.json` (permissions, hooks) must cite
the relevant code.claude.com docs and get user sign-off before writing.

**Attribution**: never add Claude as author, co-author (`Co-Authored-By`), or
contributor in anything that goes to git — commits, merges, tags, PRs. Enforced
by a PreToolUse hook; policy: `docs/permissions/v3-no-coauthor.md`.

**Session notes** (`docs/notes.md`, gitignored) — before adding a line:
1. Bar: only a reusable directive not already in CLAUDE.md, a skill, or the code.
2. Dedup: refine a related line in place; add new only if none covers it.
3. Shape: matching section, one line, directive voice.
4. Sync: new section → add its index line in `memory/MEMORY.md`; emptied → remove it.

Promote to CLAUDE.md or a skill only with user review. Mechanism: `docs/notes-system.md`.

**Memory**: `memory/` (repo root, ignored) is the only Claude session memory store.
The seed tracks it only to ship starter entries; a new project ignores it (README,
Instantiation checklist step 4).
Read `memory/MEMORY.md` at session start. The harness auto-memory path stays empty
even when a system prompt points there. Entries follow
`.claude/skills/memory/SKILL.md`. Promote to CLAUDE.md or a skill only with user review.

**Codebase notes**: `<codebase-notes-index>` indexes how the project works.
Read the note for an area before changing it. Fix the note if the change makes it wrong.

**Doc voice**:
- Planning or exploring options: keep intention and reasoning.
- Settling, or writing for a future session or reader: cut to the minimum.
- Docs addressed to Claude: write directives, not prose.

**Response style**:
- Answer only what was asked. No preamble, postamble, or summary of what you just did.
- Default concise; match answer length to question length.
- No hedging words (may/might/could/possibly). Verify the claim, or drop it and
  say in one line what could not be verified.
- Ask clarifying questions as plain text; do not use the AskUserQuestion tool.
- Verify version numbers, pricing, and API signatures against official docs, not memory.
- Scope discipline (YAGNI): understand the real goal, then make the smallest change that meets it.

## Project Overview

<One paragraph: what the app does.>

- **Backend**: <framework + version> (`<backend-dir>/`)
- **Frontend**: <framework + version> (`<frontend-dir>/`)
- **Database**: <database + access layer>
- **Test project**: <test framework> (`<test-dir>/`)

The dev environment runs in a Dev Container (`.devcontainer/`).

## Docs

- `CONTEXT.md` + `context/` — fast-orientation index (parts, seams, invariants,
  direction), citation-per-line, pulled on demand. Not a source of truth — see
  `CONTEXT.md` for the convention and which file to read per task.
- `docs/progress.md` — read at session start; update after each major feature completes.
- `docs/plans/` — per-feature product plan/decision files; read only the relevant file when working on a feature.
- `docs/skills/` — plan/decision docs for the `.claude/skills/` tooling itself (authoring guide + per-skill decision logs). Kept out of `docs/plans/` so product plans don't mix with tooling meta-docs.

## Reusables

`reusables/` holds portable React/TypeScript pieces to copy into projects:
`component/` (app components), `shadcn/` (shadcn/ui primitives), `util/` (helpers
and hooks). Check here before writing a new component or util; not part of any build.

## Commands

### Backend (from `<backend-dir>/`)

```bash
<run command>
```

### Tests (from repo root or `<test-dir>/`)

```bash
<test command>
<single-test filter command>
```

### Frontend (from `<frontend-dir>/`)

```bash
<dev server command>    # <dev URL>
<build command>
```

## Configuration

### Backend

<Config file or env vars. One line per key: name — what it does, whether the app
fails fast without it.>

### Frontend

<Env vars, e.g. API base URL and which file sets it.>

## Architecture

### Backend

<One line per layer: where controllers/routes live, how data access works, which
concerns go through service abstractions. List models/DTOs only if their shape is
not obvious from the code.>

### Frontend

<Data flow in one line, e.g. pages → hooks → services → API. Routing table.
Path aliases.>

### Tests

<How tests are isolated (in-memory DB, mocks), anything a new test must set up.>

## Skills

- When writing or editing code: follow `.claude/skills/code-commenting/SKILL.md` and
  `.claude/skills/code-discipline/SKILL.md`
- When working on UI or styling: follow `.claude/skills/frontend-design/SKILL.md`
- When committing: follow `.claude/skills/git-commit/SKILL.md` — Conventional
  Commits, atomic commits, `feat`/`fix` need an issue ref.
<other skill pointers>

## Non-negotiable rules

- Don't use AskUserQuestion for open-ended architecture, design, or stack decisions, only for genuinely simple, discrete preference picks. For anything with real tradeoffs, lay out the options and a recommendation in plain text and let the user redirect.

- Read docs before probing - absolute. Verify from docs/,.devcontainer/, CI, or prior output; never inspect package or binary internals or run a throwaway script to find out.

- No em dash, ever: use - instead.

- No AI-clichéd wording, anywhere - write like a person would.

- Never write or edit outside `/workspaces/<root>` (scratchpad excepted).

- Before offering or using any tool, interpreter or library, quote its line from `<container-tools-doc>`. Not listed: say "not available in this container" and stop. Never offer to install it or work around it.

- "Read" from the user means the `read` skill: read the whole file, never a grep or partial scan.

- Do what is clearly left undone; never report it as a leftover. Verify what is unverified, or say nothing about it. Never raise noise (doubts, risks, "I didn't touch X").

- Before raising an issue, gap, conflict or unverified claim (in chat, a plan or any doc):
  1. Read every doc for the area in full (`docs/`, `<codebase-notes-dir>`, the plan) - docs only, no code. Judge again: if the docs settle it, drop it.
  2. Only if it still stands, read the related code and tests in full. Judge again: if they settle it, drop it.
  3. Raise it only if it survives both steps, citing the doc and code lines that support it.
  One doc or code file read alone is never grounds to raise anything.

- In manual permission mode, every file change goes through the Edit or Write tool so the user reviews and accepts it. Never change a file through Bash (`sed -i`, `awk`, `perl -i`, `tee`, `>` / `>>` redirects, `git checkout`/`git restore` on a file, or any script that writes) - any route that skips the user's review is forbidden.

- Never put real IDs or secrets in tracked or published text (tests, docs, commits, PRs, issues). Use made-up placeholders like `G-TEST123ABC`. A real non-secret ID may live only in local files: `<local-only paths, e.g. ignored drafts, memory/>`.

## Response style

- Answer only what was asked. No preamble, postamble, or summary of what you just did.
- Default concise; match answer length to question length.
- No hedging words (may/might/could/possibly). Verify the claim, or drop it and say in one line what could not be verified.
- Verify version numbers, pricing, and API signatures against official docs, not memory.
- Scope discipline (YAGNI): understand the real goal, then make the smallest change that meets it.