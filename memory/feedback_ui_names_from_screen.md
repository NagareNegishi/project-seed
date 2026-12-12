---
name: feedback_ui_names_from_screen
description: When telling the user where to click or what to look for, use names confirmed on the rendered page, never strings read from code
metadata:
  type: feedback
---

When you ask the user to check something in the UI, name it as the user sees it on the rendered page. Never quote a label, title or button text straight from the code. If the name is unconfirmed, say so and ask the user to read it off the screen.

**Why:** The user: "when even you ask to check something to user you must check what user would see as page not variable in code base". Code strings often differ from what the page renders.

**How to apply:** Before giving click steps or UI names, either get the text from the user (a pasted line or screenshot) or mark it "from code, unconfirmed". Docs that list UI names carry the same caveat.
