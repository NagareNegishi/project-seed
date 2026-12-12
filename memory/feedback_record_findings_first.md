---
name: feedback_record_findings_first
description: When the user hands back research findings, record the usable items in a doc before any further query or mapping
metadata:
  type: feedback
---

When the user pastes back research findings, first write the usable items to a doc in the plan's `research/` folder, with source and date. Only then propose follow-up queries or mapping.

**Why:** after a pasted browser-research reply, a DB query was started to map the findings; the user stopped it: "first thing we should be doing is recording usable item in doc".

**How to apply:** on any pasted research reply, the next action is the doc write. Mapping and checks come after, each proposed to the user first.

Related: [[feedback_explain_before_change]].
