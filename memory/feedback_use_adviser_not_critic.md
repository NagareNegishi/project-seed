---
name: feedback_use_adviser_not_critic
description: when delegating review of my work, use the *-adviser agents, not *-critic
metadata:
  type: feedback
---

When asked to have "a critic or adviser" (or just "another agent") review work before presenting it, use the `*-adviser` variants (`legal-adviser`, `correctness-adviser`, `design-adviser`, etc.), not the `*-critic` variants.

**Why:** advisers return a scoped fix direction with each finding; critics only report problems. The user wants the actionable form.

**How to apply:** pick the adviser on the matching axis (legal / security / design / correctness / simplicity / performance / docs / change-discipline). Only reach for a critic if the user names it explicitly.
