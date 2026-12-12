---
name: feedback_full_run_test_failures
description: A test that fails when the whole suite runs but passes on its own is not automatically an environment problem; read its error first
metadata:
  type: feedback
---

Never dismiss a test as "flaky" or "the environment" just because it fails when the whole suite runs and passes when run on its own. Read the error message first, because the error type says where the problem is:

- The test timed out, or a "wait until this appears" step gave up: the machine was overloaded by many tests running at once. This is the environment.
- The test got a wrong value: the test itself is broken. A common cause is a test that sets up a fake (mock) of a module that the shared setup already faked, so the two fakes fight.

**Why:** a project kept a list of "known failing" tests and skipped them whenever they passed alone. Some of them turned out to be real bugs in the tests, not the environment.

**How to apply:** when a test fails only in the full run, rerun that one test file alone, read its error, and match it to one of the two cases above. Write down what you found as a fact (which test, which error, full run or alone), not as a guess about the cause.
