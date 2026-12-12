---
name: feedback_question_the_guard
description: a guard that needs a puzzling comment to justify it may not be worth keeping; check the case first
metadata:
  type: feedback
---

When a guard needs a comment to justify it, explain the guard to the user in plain words first. If the case it guards barely matters, offer to remove the guard and its comment rather than rewording the comment.

**Why:** a double-click filter on a write needed a comment the user could not follow ("can you actually understand what is it? i can not"), and it only stopped a stored date moving by milliseconds. Removed with the user's approval.

**How to apply:** when a comment explains a race, a retry or an edge case, ask what goes wrong without the guard and how much it matters. Small or already covered elsewhere means offering to remove it. See [[feedback_write_for_cold_reader]].
