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

---

## Install

### Step 1 — Enable the Claude Code status line

> **This is required. The bar lives in the status line. If status line is off, nothing shows.**

**Option A — via command (easiest)**

Open Claude Code and run:
```
/config
```
Find `Status line` → toggle it **on** → save.

**Option B — edit settings.json directly**

Open `~/.claude/settings.json` (create it if it doesn't exist) and add:

```json
{
  "statusLine": true
}
```

To open the file quickly:
```bash
# macOS / Linux
open ~/.claude/settings.json

# or edit in your terminal
nano ~/.claude/settings.json
```

If the file doesn't exist yet:
```bash
echo '{ "statusLine": true }' > ~/.claude/settings.json
```

---

### Step 2 — Add the marketplace

Add `extraKnownMarketplaces` to the **same** `~/.claude/settings.json` file:

```json
{
  "statusLine": true,
  "extraKnownMarketplaces": {
    "claude-token-bar": {
      "source": {
        "source": "github",
        "repo": "sushiluideveloper-dev/claude-token-bar"
      }
    }
  }
}
```

> If `settings.json` already has other content, add the keys inside the existing `{}` — don't create a second file.

---

### Step 3 — Install the plugin

Open Claude Code → type `/plugins` → find `claude-token-bar` → click **Install**.

---

### Step 4 — Restart Claude Code

Fully quit and reopen. Bar appears at the bottom of every session.

---

## Troubleshooting

**Bar not showing after install?**

| Check | Fix |
|---|---|
| Status line enabled? | Add `"statusLine": true` to `~/.claude/settings.json` |
| `jq` installed? | Run `jq --version` — if missing, run `brew install jq` |
| Restarted Claude Code? | Fully quit and reopen after installing |
| Settings file valid JSON? | Run `cat ~/.claude/settings.json \| jq .` — fix any errors shown |

---

## Requirements

- Claude Code 2.x+
- `jq` — install with `brew install jq` (macOS) or `sudo apt install jq` (Linux)
