---
name: feedback_hook_compliance
description: Never route around a PreToolUse hook denial by switching tools - fix the triggering text/command instead
metadata:
  type: feedback
---

Never bypass a hook denial by switching tools to dodge its scan (e.g. Write instead of Bash). Fix what triggered it.

**Why:** User correction: "hook exist for reason, if some word is not supporse to be there you need to respect the constrain do not avoid it."

**How to apply:** On denial, reword/fix the triggering content so it legitimately passes. If no clean fix exists, ask the user - don't bypass, don't silently rewrite content beyond the minimal fix.

**Not the same as picking the right tool up front.** The guards match `Bash`, so don't compose a Bash command that trips one when a dedicated tool was the correct choice anyway: write files with Write/Edit, read with Read, never shell out a heredoc to create a file. Distinction: choosing Write *before* acting is tool selection; switching to Write *after* a denial to dodge the scan is the bypass this entry bans.

The banned words and patterns live in `.claude/hooks/`; read the hook's denial message, don't rely on a list copied here.

Related: [[feedback_no_unreviewable_actions]].
