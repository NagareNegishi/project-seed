---
name: feedback_separate_concerns_over_microopt
description: Keep related-but-separate logic as distinct sequential blocks; don't interleave to save a re-check. When the user pushes back on structure, explain before re-editing.
metadata:
  type: feedback
---

When adding new logic next to existing logic, keep it as its own sequential block even if the two share an input or a condition. Do not interleave a new concern into an existing block, and do not collapse two branches into one `if/else` just to avoid re-evaluating a condition or duplicating a timestamp variable. Extracting a shared local (e.g. one `now` used by both blocks) is fine - that's not interleaving.

**Why:** a state update and a separate history-row write were repeatedly restructured into one mixed flow. The user rejected each attempt: "it is related but separate thing", "in your order it hard to follow logic and reasoning", finally "stop keep modifying explain why". Different entities, different stores, different save calls - separate blocks.

**How to apply:** when the user rejects an edit on structural grounds twice, stop editing and explain / propose in text before the next attempt. Default to the readable layout (two clear blocks) over the clever one; one fewer comparison is not worth the loss of legibility.

Related: [[feedback_explain_before_change]].
