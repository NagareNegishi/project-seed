---
name: read
description: >
  Run at the start of every task, right after the user confirms it and before any
  edit, plan, or answer about the code. Read the project docs first, then every
  relevant source file, completely, not by grep or partial scan, then state what
  was read.
---

# Read

Reading means the whole file, top to bottom. Grep, keyword search, and
offset/limit reads are for locating files only, never as the reading itself.

## Steps

1. Start from the docs. Read `<doc-indexes, e.g. docs/README.md>`, then every
   doc they list for the area, in full. Open no source file before this.
2. List the files the task touches: the plan/doc for the feature, the files to
   change, their direct callers and callees, and their existing tests. To find
   them, read the one matching `##` section of `context/tree.md`, not the whole
   file, instead of `find`, `ls`, or glob sweeps.
3. Read each one in full. If a file is over the Read limit, keep reading in
   consecutive chunks until the end. No file is skipped because it looks familiar.
   Skip only a file already read in full earlier in this session and unchanged since.
4. Say in one line which files you read. Name any you did not and why.
5. Only then plan or edit. If a later step pulls in a new file, read it in full too.

## Answering how something works

- Check the answer against the docs, notes and plan already read this session,
  and cite the file and line.
- Search the code only to confirm the answer or fill a gap the notes leave.
- If the code disagrees with a note, the code wins: say so and fix the note.
