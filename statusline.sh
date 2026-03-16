#!/usr/bin/env bash
set -f
input=$(cat)
[ -z "$input" ] && { printf "Claude"; exit 0; }

# ANSI colors
reset=$'\033[0m'
invert=$'\033[7m'
blue=$'\033[38;2;0;153;255m'
magenta=$'\033[35m'
cyan=$'\033[38;2;46;149;153m'
green=$'\033[38;2;0;160;0m'
red=$'\033[38;2;255;85;85m'
yellow=$'\033[33m'
white=$'\033[38;2;220;220;220m'
black_fg=$'\033[38;2;30;30;30m'
dim=$'\033[2m'

# Background colors for progress bar
green_bg=$'\033[48;2;0;160;0m'
yellow_bg=$'\033[48;2;230;200;0m'
orange_bg=$'\033[48;2;255;176;85m'
red_bg=$'\033[48;2;255;85;85m'
white_bg=$'\033[48;2;220;220;220m'

# Parse all fields in one jq call (TSV output)
IFS=$'\t' read -r model used_pct input_tokens output_tokens lines_added lines_removed cwd session_id \
    < <(echo "$input" | jq -j '[.model.display_name // "Claude", .context_window.used_percentage // 0, .context_window.total_input_tokens // 0, .context_window.total_output_tokens // 0, .cost.total_lines_added // 0, .cost.total_lines_removed // 0, .workspace.current_dir // "", .session_id // ""] | @tsv')

# Directory: last segment
dir_display=""
if [ -n "$cwd" ]; then
    dir_display="/${cwd##*[/\\]}"
fi

# Format tokens compact
fmt() {
    local t=$1
    if [ "$t" -ge 1000000 ] 2>/dev/null; then
        awk "BEGIN { printf \"%.1fM\", $t/1000000 }"
    elif [ "$t" -ge 1000 ] 2>/dev/null; then
        awk "BEGIN { printf \"%.1fk\", $t/1000 }"
    else
        printf "%d" "$t"
    fi
}
in_fmt=$(fmt "${input_tokens:-0}")
out_fmt=$(fmt "${output_tokens:-0}")

# Integer percent
pct=${used_pct%.*}
pct=${pct:-0}

# Progress bar: 5-char text with colored background fill
build_progress() {
    local p=$1 filled=0
    if [ "$p" -ge 80 ]; then filled=5
    elif [ "$p" -ge 60 ]; then filled=4
    elif [ "$p" -ge 40 ]; then filled=3
    elif [ "$p" -ge 20 ]; then filled=2
    elif [ "$p" -ge 1 ]; then filled=1
    fi
    local colors=("$green_bg" "$green_bg" "$yellow_bg" "$orange_bg" "$red_bg")
    local txt
    txt=$(printf "%3d%% " "$p")
    local out=""
    for ((i=0; i<5; i++)); do
        if [ "$i" -lt "$filled" ]; then
            out+="${colors[$i]}${black_fg}${txt:$i:1}"
        else
            out+="${white_bg}${black_fg}${txt:$i:1}"
        fi
    done
    out+="${reset}"
    printf "%b" "$out"
}
progress=$(build_progress "$pct")

# === LINE 1 (compact) ===
line1="${blue}${invert} ${dir_display} ${reset}"
line1+="${magenta}${invert} ${model} ${reset}"
line1+="${progress}"
line1+="${cyan}↑${in_fmt}${reset}"
line1+="${yellow}↓${out_fmt}${reset}"
line1+="${green}+${lines_added:-0}${reset}"
line1+="${red}-${lines_removed:-0}${reset}"

# Read last prompt
prompt=""
if [ -n "$session_id" ]; then
    pfile=~/.claude/prompts/"$session_id"
    [ -f "$pfile" ] && prompt=$(< "$pfile")
fi

# Output: %b for ANSI stats, %s for literal prompt text
if [ -n "$prompt" ]; then
    printf "%b  %b%s%b" "$line1" "$dim" "$prompt" "$reset"
else
    printf "%b" "$line1"
fi

exit 0
