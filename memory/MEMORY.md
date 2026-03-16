# Claude Code Memory — LEGION

## System Info
- OS: Windows 11, shell: bash (MSYS2/Git Bash)
- Python: `C:\Users\LEGION\AppData\Local\Programs\Python\Python313\python.exe`
- Node.js: v20.12.2
- `jq` v1.8.1 installed via winget (as of Mar 5, 2026)

## Statusline Setup (Jim's version, updated Mar 5 2026)
- Script: `~/.claude/statusline.sh` (uses jq)
- Hook: `~/.claude/save_prompt.sh` — saves last prompt per session via UserPromptSubmit hook
- Features: inverted-bg badges (dir + model), colored progress bar, ↑↓ tokens, +/- lines, last prompt display
- Slash commands "stick" in the prompt display — shows current workflow step
- Old script `~/.claude/statusline-command.sh` is now unused

## User Identity
- Name: Trương Tấn Sang (Samuel/Sam)
- Work email: SamuelTruong@aiursoftware.com
- Personal email: sangtruong.work@gmail.com
- Company: WorldCraft / AIUR (Aiursoftware)

## User Preferences
- Prefers clean, minimal UI matching Claude's aesthetic
- Communication: concise, no emojis

## MCP Servers
- wc_ms365: @softeria/ms-365-mcp-server (Teams + Outlook)
- wc_plane: plane-mcp-server (workspace: aiur, plane.jimbui.dev)
- outline: mcp-outline (outline.jimbui.dev)
- lc_gmail: workspace-mcp (pending Google OAuth setup)

## Intel System
- `/i` skill for knowledge management (adapted from Jim's PA system)
- Intel files at `~/.claude/intel/wc/` (CONTEXT.md + intel/*.md + transcripts/)

## Key Files
- `~/.claude/settings.json` — Claude Code global settings
- `~/.claude/statusline.sh` — Jim's statusline script
- `~/.claude/save_prompt.sh` — prompt-saving hook
- `~/.claude/intel/wc/` — WC company knowledge base
