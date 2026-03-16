#!/bin/bash
# Save latest user prompt for status line display
input=$(cat)
mkdir -p ~/.claude/prompts
session_id=$(echo "$input" | jq -r '.session_id // empty')
prompt=$(echo "$input" | jq -r '.prompt // empty')
[ -z "$session_id" ] || [ -z "$prompt" ] && exit 0

trimmed=$(echo "$prompt" | sed 's/^[[:space:]]*//')
pfile=~/.claude/prompts/"$session_id"

# Don't let a normal prompt overwrite an existing /command display
if [[ ! "$trimmed" == /* ]] && [ -f "$pfile" ]; then
    existing=$(< "$pfile")
    [[ "$existing" == /* ]] && exit 0
fi

# Replace newlines with ". " using jq
echo "$input" | jq -j '.prompt // empty | gsub("\n"; ". ")' > "$pfile"
