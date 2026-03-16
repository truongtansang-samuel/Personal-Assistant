# Personal Assistant

Claude Code personal assistant configuration for Sam (Truong Tan Sang).

## Structure

```
├── statusline.sh          # Custom statusline script (jq-based)
├── save_prompt.sh         # UserPromptSubmit hook — saves last prompt per session
├── play-notification.ps1  # Windows notification sound player
├── settings.json          # Claude Code global settings (hooks, statusline, model)
├── settings.local.json    # Local permission rules
├── commands/
│   └── i.md               # /i skill — intel/knowledge management
├── intel/wc/              # Company knowledge base
│   ├── CONTEXT.md
│   ├── intel/*.md         # People, processes, projects, timeline, tools
│   └── transcripts/       # Meeting transcripts
├── sounds/                # Notification sound files
└── memory/
    └── MEMORY.md          # Persistent memory index
```

## Setup

Files map to `~/.claude/` in a Claude Code installation:

| Repo path | Install path |
|---|---|
| `statusline.sh` | `~/.claude/statusline.sh` |
| `save_prompt.sh` | `~/.claude/save_prompt.sh` |
| `play-notification.ps1` | `~/.claude/play-notification.ps1` |
| `settings.json` | `~/.claude/settings.json` |
| `settings.local.json` | `~/.claude/settings.local.json` |
| `commands/` | `~/.claude/commands/` |
| `intel/` | `~/.claude/intel/` |
| `sounds/` | `~/.claude/sounds/` |
| `memory/` | `~/.claude/projects/<project>/memory/` |
