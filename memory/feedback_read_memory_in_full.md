---
name: feedback_read_memory_in_full
description: When fixing, auditing or cleaning memory, Read every entry in full before judging noise or staleness; do not grep
metadata:
  type: feedback
---

When asked to fix, audit, trim or merge memory, Read `memory/MEMORY.md` and every entry file in full with the Read tool. Judge noise and staleness only from the full text. Use grep only to find which file covers a subject, never to decide whether an entry is noise or stale.

**Why:** The user rejected a grep over the store: "better just read in full whole [memory] entry that is only way to identify noise or stale entry".

**How to apply:** Any request to fix, review or clean up memory entries. The memory skill's step 2 grep is for reconciling one new entry; it does not replace the full read here.
