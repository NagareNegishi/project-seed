---
name: feedback_no_step_numbers_in_plan_refs
description: In plan/impl docs, refer to other steps by name or topic, never "Step N" - numbers change
metadata:
  type: feedback
---

When writing or editing prose in `docs/plans/*/impl.md`, never reference another step as "Step 4" or "Step 1's endpoint". Name the thing instead ("the auth connect endpoint", "the settings UI").

**Why:** step numbers get reshuffled as the plan changes, so numeric cross-references go stale. User: "do not use step something for reference it will change".

**How to apply:** applies to every line you add or edit. Existing "Step N" references elsewhere in the doc are not mass-rewritten; step headings themselves keep their numbers.
