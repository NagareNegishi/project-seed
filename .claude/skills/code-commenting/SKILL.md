---
name: code-commenting
description: >
  Apply whenever writing or editing code in any language, even if comments are
  not explicitly requested. Enforces comment and documentation discipline:
  concise file headers, function docs in the language's native format, inline
  comments for non-obvious logic, and protection of existing comments. Not
  required during suggestion-only or discussion when no file is written.
---

# Code Commenting

Governs comments and documentation only. Does not change how the code itself is written.

Follow these steps in order. Do not write any comment text before Step 3.

## Step 1: List what a reader cannot get from the code

Read the function name, the signature AND the body. List only facts a reader cannot get from them:

- why a value, branch or line exists (a reason, not a description)
- a contract the types do not show: units, valid ranges, side effects, thrown errors
- a workaround, a security assumption, or a product rule

Anything visible in the code is NOT on the list: constants, math, control flow, and anything the name already says.

## Step 2: Decide where

- Every file: a one or two line header stating what the file is in general. No implementation detail.
- Every function: a doc comment in the language's native format stating what it does, not how. Skip functions that are trivial, self-evident, or not conventionally documented (getters, setters, one-liners whose name already says everything). Put Step 1 items a caller needs (contracts, side effects, thrown errors) in it.
- An item about one line or block: inline comment directly above that line.
- No other comments. An empty list means no inline comments.

Native doc formats: C# XML doc (`///`), Java Javadoc (`/** */`), Python docstrings, JS/TS JSDoc/TSDoc, Go doc comments (`// Name ...`), Rust `///`. For any other language, use its accepted standard.

## Step 3: Write each item in plain words

- One sentence per item. Each sentence gives a reason or a contract.
- No general CS shorthand (jitter, backoff, 0-based, idempotent, debounce). Say what it means instead. Project domain terms are fine.
- Full sentences with a subject. No fragments.
- No filler ("and so on", "This function...", "Note that").
- No em dash.

## Step 4: Cut

For each sentence ask: "If I delete it, does the reader lose something the code does not show?" If no, delete it. Then check every remaining word against Step 3. The required file header and function doc stay; cut only words inside them.

## Existing comments (protected)

- Do not modify, rewrite, or delete existing comments unrelated to the change.
- Adding new comments is allowed freely.
- Update a comment when your change makes it stale.
- To remove or change any other comment, including obvious or no-value ones, ask permission first.

## When the user corrects a comment

Start again from Step 1. Do not patch the words they pointed at.

## Worked example

```ts
export function retryDelay(attempt: number): number {
  return Math.min(1000 * 2 ** attempt, 30000) + Math.random() * 250;
}
```

Step 1: the doubling and the 30s cap are visible in the code. Not visible: why a random amount is added.
Step 2: a one-liner whose name says what it returns, so no function doc. One item about one line, so an inline comment.
Result:

```ts
export function retryDelay(attempt: number): number {
  // The random part stops clients that failed together from all retrying at once.
  return Math.min(1000 * 2 ** attempt, 30000) + Math.random() * 250;
}
```

Wrong versions and the step they fail:

- `/** Exponential backoff capped at 30s. ... */`: restates the code (Step 1).
- "jitter", "(0-based)": jargon (Step 3).
- "Set `attempt` to 0 for the first retry, 1 for the second, and so on": filler (Step 3), adds nothing the code hides (Step 4).
