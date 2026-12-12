---
name: feedback_explain_before_change
description: Show the plan and what was read, and wait for approval, before editing code or creating files
metadata:
  type: feedback
---

Before changing any file, state what you read, what you found, and what you will change, then wait for the user's approval. Never write first and explain after.

**Why:** the user said "you need to report and explain before make change" after two new files were written with no explanation. Reading files needs no approval; edits do, and so do queries and probes.

**How to apply:** after reading, post the plan (files, behaviour, tests, commit) in plain text and stop. A "go ahead" on that plan covers it. For a new step, repeat the plan before editing. Doc and tree updates the user asked for by name need no separate plan.

Related: [[feedback_one_item_at_a_time]], [[feedback_no_unreviewable_actions]].
