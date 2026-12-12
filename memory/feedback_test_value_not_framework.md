---
name: feedback_test_value_not_framework
description: tests must guard a real failure mode in our logic, not exercise framework behavior; drop seams that only exist to enable a weak test
metadata:
  type: feedback
---

When proposing a test, lead with the specific bug or invariant it guards (e.g. "comparison direction: `>` instead of `<` here logs out every user"). If the test would only exercise the framework (an ORM's query translation, a router's wiring), it has no value - skip it.

Don't add an interface or service seam whose only purpose is to make a low-value class reachable from a test. A concrete class registered directly is fine; test the concrete class.

**Why:** the user pushed back twice on an interface added only so a cleanup service could be tested: "are we testing EF Core here? then it had no value". The resolution kept the concrete class plus tests that pin the expiry comparison direction and the "revoked-but-unexpired rows survive" rule.

**How to apply:** justify each test by its failure mode before writing it; prefer concrete classes over interfaces unless there's a real second implementation or a mock boundary.
