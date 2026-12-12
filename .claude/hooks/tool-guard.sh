#!/usr/bin/env bash
# PreToolUse hook (matcher: Bash): refuses commands that run a program the dev
# container does not provide, so it is reported as unavailable instead of tried.
#
# NOT WIRED: no entry in .claude/settings.json runs this file. To enable, fill both
# placeholders below, then add it under PreToolUse with matcher Bash.
#
# Placeholders:
#   <missing-programs>     |-separated regex alternation of program names the
#                          container lacks, e.g. python[0-9.]*|pip[0-9.]*|ffmpeg|apt-get.
#                          Verify each against .devcontainer/ before listing it.
#   <container-tools-doc>  Repo path of the doc listing what the container does and
#                          does not provide. Keep it and MISSING in sync.

command -v jq >/dev/null 2>&1 || exit 0

MISSING='<missing-programs>'
TOOLS_DOC='<container-tools-doc>'

cmd=$(jq -r '.tool_input.command // ""')

# Split on shell separators so every command in a chain is checked.
while IFS= read -r seg; do
  read -ra words <<<"$seg"
  for w in "${words[@]}"; do
    # Wrappers and env assignments sit in front of the program that actually runs.
    case "$w" in
      *=*|sudo|env|command|exec|time) continue ;;
    esac
    w=${w#[(\{]}
    prog=${w##*/}
    if printf '%s' "$prog" | grep -qE "^($MISSING)$"; then
      jq -n --arg p "$prog" --arg d "$TOOLS_DOC" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:("tool guard: " + $p + " is not in " + $d + ". Tell the user it is not available in this container and stop.")}}'
      exit 0
    fi
    break
  done
done <<EOF
$(printf '%s' "$cmd" | sed -E 's/(&&|\|\||\||;|`|\$\(|&)/\n/g')
EOF

exit 0
