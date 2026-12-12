---
name: feedback_no_unsourced_doubts_in_docs
description: never write open gaps, "not verified", risks or doubts into plans, notes or research docs without a source
metadata:
  type: feedback
---

Write only sourced facts and decisions into plans, notes and research docs. Never add an "open gap", "not verified", "not documented", risk or caveat section unless a source shows a real problem that changes a decision.

**Why:** later sessions read these as true and reopen settled questions: "you tend to raise non issue without src so often and later session see it as true it just creating needless job".

**How to apply:** before writing a doubt into a doc, name its source and the decision it changes. Neither -> leave it out. Also check new claims, such as what a log line contains, against the code before writing them. Related: [[feedback_write_for_cold_reader]].

Facts and suggestions never mix. Facts are only what was measured or read from code, git or docs, with no explanation of cause. A cause, fix or improvement goes in a separate **Suggestions** section at the bottom, marked unverified: later sessions verify it before acting and never cite it as fact.

Same for advice: a how-to note describes how the code works now, not my rules or suggestions for others' work. The author may still be working on it and knows it better than a scan does.
