---
name: feedback_no_unreviewable_actions
description: Every change must be reviewable in VS Code first: file edits through Edit or Write only, no Bash writes, no self-run network lookups
metadata:
  type: feedback
---

Never run an action the user cannot review before it happens. Change files only through the Edit or Write tool so the diff shows in VS Code, never through Bash (full rule: `CLAUDE.md`, Non-negotiable rules). Never fetch a registry, token or other network resource from the container to check a fact. Show the exact edit or command and let the user approve it.

**Why:** The user rejected a self-run `curl` to a container registry: "dont try to change the way user can not review". They later said they need "all change to be reviewable in vs code".

**How to apply:** When a fact is unverified (a feature tag, a version, a host name), put it to the user as a question or hand it to the browser relay in [[browser-relay-verification]]. Do not probe the network yourself.
