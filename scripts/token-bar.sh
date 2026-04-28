#!/bin/bash
INPUT=$(cat)

bar() {
  local PCT=$1 WIDTH=$2
  local FILLED=$(( PCT * WIDTH / 100 ))
  # show at least 1 block if any usage
  [ "$PCT" -gt 0 ] && [ "$FILLED" -eq 0 ] && FILLED=1
  local EMPTY=$(( WIDTH - FILLED ))
  local B=""
  for ((i=0; i<FILLED; i++)); do B="${B}█"; done
  for ((i=0; i<EMPTY; i++)); do B="${B}░"; done
  echo "$B"
}

pct_color() {
  local PCT=$1
  if [ "$PCT" -gt 80 ]; then echo "\033[31m"
  elif [ "$PCT" -gt 60 ]; then echo "\033[33m"
  else echo "\033[32m"; fi
}

reset_timer() {
  local RESET_AT=$1
  local NOW
  NOW=$(date +%s)
  local DIFF=$(( RESET_AT - NOW ))
  if [ "$DIFF" -le 0 ]; then echo "now"; return; fi
  local D=$(( DIFF / 86400 ))
  local H=$(( (DIFF % 86400) / 3600 ))
  local M=$(( (DIFF % 3600) / 60 ))
  if [ "$D" -ge 1 ]; then
    echo "${D}d${H}h"
  elif [ "$H" -gt 0 ]; then
    echo "${H}h${M}m"
  else
    echo "${M}m"
  fi
}

RESET="\033[0m"
DIM="\033[90m"
CYAN="\033[36m"

# --- Context window ---
CTX_PCT=$(echo "$INPUT" | jq -r '.context_window.used_percentage // 0' 2>/dev/null)
CTX_SIZE=$(echo "$INPUT" | jq -r '.context_window.context_window_size // 200000' 2>/dev/null)
CTX_USED=$(echo "$INPUT" | jq -r '
  (.context_window.current_usage.input_tokens // 0) +
  (.context_window.current_usage.output_tokens // 0) +
  (.context_window.current_usage.cache_creation_input_tokens // 0) +
  (.context_window.current_usage.cache_read_input_tokens // 0)' 2>/dev/null)

CTX_K=$(( CTX_USED / 1000 ))
CTX_SIZE_K=$(( CTX_SIZE / 1000 ))
CTX_COL=$(pct_color "$CTX_PCT")
CTX_BAR=$(bar "$CTX_PCT" 10)
CTX_OUT="${CTX_COL}ctx [${CTX_BAR}] ${CTX_PCT}%% ${CTX_K}k/${CTX_SIZE_K}k${RESET}"

# --- 5-hour rate limit ---
FH_PCT=$(echo "$INPUT" | jq -r '.rate_limits.five_hour.used_percentage // 0' 2>/dev/null)
FH_RESET=$(echo "$INPUT" | jq -r '.rate_limits.five_hour.resets_at // 0' 2>/dev/null)
FH_TIMER=$(reset_timer "$FH_RESET")
FH_COL=$(pct_color "$FH_PCT")
FH_BAR=$(bar "$FH_PCT" 8)
FH_OUT="${FH_COL}5h [${FH_BAR}] ${FH_PCT}%% ↺${FH_TIMER}${RESET}"

# --- 7-day rate limit ---
SD_PCT=$(echo "$INPUT" | jq -r '.rate_limits.seven_day.used_percentage // 0' 2>/dev/null)
SD_RESET=$(echo "$INPUT" | jq -r '.rate_limits.seven_day.resets_at // 0' 2>/dev/null)
SD_TIMER=$(reset_timer "$SD_RESET")
SD_COL=$(pct_color "$SD_PCT")
SD_BAR=$(bar "$SD_PCT" 8)
SD_OUT="${SD_COL}7d [${SD_BAR}] ${SD_PCT}%% ↺${SD_TIMER}${RESET}"

# --- Cost ---
COST=$(echo "$INPUT" | jq -r '.cost.total_cost_usd // 0' 2>/dev/null)
COST_FMT=$(printf "\$%.3f" "$COST" 2>/dev/null || echo "\$${COST}")
COST_OUT="${CYAN}${COST_FMT}${RESET}"

printf "${CTX_OUT}  ${DIM}│${RESET}  ${FH_OUT}  ${DIM}│${RESET}  ${SD_OUT}  ${DIM}│${RESET}  ${COST_OUT}"
