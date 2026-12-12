---
name: code-rules
description: Rules for every code write or edit - function and file size, pure functions, reuse, tests, comments. Apply before writing or editing any code.
---

# Code Rules

## Shape

- One responsibility per function and per file. Split by responsibility.
- Ceilings: component ~300 lines, hook or util ~200. A function you cannot name with one verb phrase gets split.
- Move logic with no side effects into pure functions, even with one caller. Components and handlers only parse input, call them, and return output.

## Reuse

- Before adding a helper, type, enum, or constant, search `<shared-code-dirs, e.g. components/, lib/, utils/>` and the feature folder. Reuse what exists.
- A literal stays inline only if it means nothing outside that one function.

## Tests and steps

- Write each new file's test in the same step as the file. Skip only when there is no branch or edge case, and say why in one line.
- Verify (build, test, or quick check) after each small piece. Never write several files in one unverified pass.

## Comments

For code comments, follow the code-commenting skill.
