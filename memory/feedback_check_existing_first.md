---
name: feedback_check_existing_first
description: Before moving/copying/refactoring, inventory what already exists in the repo - git status hides tracked dirs
metadata:
  type: feedback
---

Before proposing or doing any move, copy, or refactor, first inventory what already
exists in the target areas of the repo. Do not assume a destination is empty.

**Why:** `git status` only lists untracked paths, so a git-tracked destination
folder can go unnoticed and get overwritten or nested into by mistake. User: "i
asked first check what exist in this project."

**How to apply:** At the start of a move/copy/refactor task, list the real current
state of every area you'll touch - both tracked and untracked. `git status` alone is
not enough; run `git ls-files <dir>` and `ls -R` (or equivalent). Confirm the
destination and existing structure before acting. Never `mv` a folder to a path where
a same-named folder already exists (it nests inside).
