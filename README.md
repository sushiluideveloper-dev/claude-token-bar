# claude-token-bar

Live token usage progress bar for Claude Code terminal.

```
ctx [███░░░░░░░] 32% 64k/200k  │  5h [█░░░░░░░] 8% ↺4h26m  │  7d [█░░░░░░░] 1% ↺6d18h  │  $0.515
```

## What it shows

| Section | Description |
|---|---|
| `ctx` | Context window fill for current conversation |
| `5h` | 5-hour rate limit usage + time until reset |
| `7d` | 7-day rate limit usage + time until reset |
| `$x.xxx` | Session cost so far |

Colors: green → yellow (>60%) → red (>80%)

## Install

### 1. Add marketplace to `~/.claude/settings.json`

```json
"extraKnownMarketplaces": {
  "claude-token-bar": {
    "source": {
      "source": "github",
      "repo": "sushiluideveloper-dev/claude-token-bar"
    }
  }
}
```

### 2. Install the plugin

Open Claude Code → `/plugins` → find `claude-token-bar` → install.

### 3. Done

Status bar appears at the bottom of every Claude Code session.

## Requirements

- `jq` must be installed (`brew install jq`)
- Claude Code 2.x+
