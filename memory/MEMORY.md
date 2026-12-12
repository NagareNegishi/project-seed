# Memory

Canonical session-memory store for this repo. Entries: `memory/<type>_<slug>.md`.
Maintained per `.claude/skills/memory/SKILL.md`.

## user

## feedback

- [No unreviewable actions](feedback_no_unreviewable_actions.md) - every change reviewable in VS Code: Edit/Write only, no Bash writes, no self-run network lookups
- [UI names from the screen](feedback_ui_names_from_screen.md) - name UI items as rendered, not as code strings; mark unconfirmed
- [Read memory in full](feedback_read_memory_in_full.md) - when fixing or auditing memory, Read every entry fully; no grep to judge noise or stale
- [One item at a time](feedback_one_item_at_a_time.md) - when settling decisions, cover only the current item; never list other open ones
- [Explain before change](feedback_explain_before_change.md) - post what was read and the plan, wait for approval, then edit
- [Record findings first](feedback_record_findings_first.md) - pasted research reply: write usable items to a doc before any query or mapping
- [Write for a cold reader](feedback_write_for_cold_reader.md) - every doc must make sense to a first-time or much-later reader; no session shorthand or dangling refs
- [Question the guard](feedback_question_the_guard.md) - a guard needing a puzzling comment: explain it plainly, offer to drop it if the case barely matters
- [No production trials](feedback_no_production_trials.md) - on a live site every step is the real change or a read-only check; never test by changing
- [Show how to check](feedback_show_how_to_check.md) - when something needs verifying, give the user the exact check; never "ask someone"
- [No unsourced doubts in docs](feedback_no_unsourced_doubts_in_docs.md) - no open gaps, "not verified", risk notes or my own advice without a source; suggestions only in a marked section at the bottom
- [Full-run test failures](feedback_full_run_test_failures.md) - fails with the whole suite, passes alone: timeout means overload, wrong value means a broken test
- [Check what exists first](feedback_check_existing_first.md) - inventory tracked + untracked before any move/copy/refactor; git status hides tracked dirs; never mv into a same-named folder
- [Hook compliance](feedback_hook_compliance.md) - never dodge a hook denial by switching tools; fix the triggering text; pick Write/Edit over a Bash heredoc up front
- [No step numbers in plan refs](feedback_no_step_numbers_in_plan_refs.md) - refer to other plan steps by name, never "Step N"; only on lines you add/edit
- [Separate concerns over micro-opt](feedback_separate_concerns_over_microopt.md) - keep related-but-separate logic in distinct blocks; after two structural rejections, explain before re-editing
- [Use adviser not critic](feedback_use_adviser_not_critic.md) - for review-my-work delegation use *-adviser agents (fix directions), not *-critic
- [Test value not framework](feedback_test_value_not_framework.md) - each test guards a named failure mode in our logic, not framework plumbing; no seam just to enable a test

## project

## reference
