#!/usr/bin/env bash
# PreToolUse hook (matcher: Write|Edit|MultiEdit): re-injects code-rule skills into
# context by denying a code-file edit with the skills' text as the reason.
#
# NOT WIRED: no entry in .claude/settings.json runs this file. To enable, fill the
# placeholder below, then add it under PreToolUse with matcher Write|Edit|MultiEdit.
#
# Placeholder:
#   <rules-skill>  Directory name under .claude/skills/ of a skill whose rules every
#                  code edit must follow (e.g. code-discipline). List as many as
#                  needed in SKILLS. A name left as a placeholder or with no readable
#                  SKILL.md is skipped.
#
# Denies the first code edit of a session and every Nth after, so the rules stay in
# context in long sessions; the agent checks the edit, rewrites it if needed, and
# re-issues it. A deny reason is used because it is the hook output known to reach
# the agent (see probe-guard.sh). Fails open when jq or every skill file is missing:
# this is a reminder, not a security boundary, and a hard failure would block edits.
set -uo pipefail

SKILLS=('<rules-skill>' code-commenting)

# Deny on edit 0, N, 2N, ... of a session. Raise N to remind less often.
EVERY=10

# Code files only; docs, config and markdown pass through. Adjust to the project.
CODE_EXT='ts|tsx|js|jsx|mjs|cjs|css|scss|sh|sql|py'

command -v jq >/dev/null 2>&1 || exit 0

# Frontmatter stripped: the reason is the rules, not the skill metadata.
strip_frontmatter() { awk 'BEGIN{c=0} /^---$/{c++; next} c>=2' "$1"; }

rules=""
for s in "${SKILLS[@]}"; do
  f="${CLAUDE_PROJECT_DIR:-.}/.claude/skills/$s/SKILL.md"
  [[ -r "$f" ]] && rules+="$(strip_frontmatter "$f")"$'\n\n'
done
[[ -n "$rules" ]] || exit 0

payload=$(cat)
target=$(printf '%s' "$payload" | jq -r '.tool_input.file_path // ""')
[[ "$target" =~ \.($CODE_EXT)$ ]] || exit 0

# One counter per session, keyed by the transcript path the payload carries.
transcript=$(printf '%s' "$payload" | jq -r '.transcript_path // ""')
key=$(printf '%s' "${transcript:-no-transcript}" | md5sum | cut -c1-16)
state="${TMPDIR:-/tmp}/code-rules-guard-$key"

n=$(cat "$state" 2>/dev/null || echo 0)
printf '%s' $((n + 1)) > "$state"

(( n % EVERY == 0 )) || exit 0

jq -n --arg r "code-rules: check this edit against these rules. If it breaks one, rewrite the edit. Then issue it.

$rules" \
  '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:$r}}'
exit 0
