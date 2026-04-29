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

**Option A — via command (easiest, works on all platforms)**

Open Claude Code and run:
```
/config
```
Find `Status line` → toggle it **on** → save.

**Option B — edit settings.json directly**

<details>
<summary>macOS / Linux</summary>

Settings file location: `~/.claude/settings.json`

Open or create it:
```bash
# Open in default editor
open ~/.claude/settings.json

# Or edit in terminal
nano ~/.claude/settings.json
```

If the file doesn't exist yet:
```bash
echo '{ "statusLine": true }' > ~/.claude/settings.json
```

</details>

<details>
<summary>Windows</summary>

Settings file location: `%USERPROFILE%\.claude\settings.json`

Which is usually: `C:\Users\YourName\.claude\settings.json`

Open or create it:
```powershell
# Open in Notepad
notepad $env:USERPROFILE\.claude\settings.json
```

If the file doesn't exist yet, run this in PowerShell:
```powershell
$path = "$env:USERPROFILE\.claude"
if (!(Test-Path $path)) { New-Item -ItemType Directory -Path $path }
Set-Content "$path\settings.json" '{ "statusLine": true }'
```

</details>

Add this to the file:
```json
{
  "statusLine": true
}
```

---

### Step 2 — Add the marketplace

Add `extraKnownMarketplaces` to the **same** settings file:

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
| Status line enabled? | Add `"statusLine": true` to settings.json (see Step 1) |
| `jq` installed? | Run `jq --version` — see install instructions below |
| Restarted Claude Code? | Fully quit and reopen after installing |
| Settings file valid JSON? | macOS/Linux: `cat ~/.claude/settings.json \| jq .` — Windows: paste content into [jsonlint.com](https://jsonlint.com) |

---

## Requirements

- Claude Code 2.x+
- `jq` must be installed:

| Platform | Install command |
|---|---|
| macOS | `brew install jq` |
| Linux (apt) | `sudo apt install jq` |
| Linux (yum) | `sudo yum install jq` |
| Windows | `winget install jqlang.jq` or `choco install jq` or download from [jqlang.github.io/jq](https://jqlang.github.io/jq/download/) |
