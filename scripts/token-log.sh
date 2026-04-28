#!/bin/bash
INPUT=$(cat)

SESSION=$(echo "$INPUT" | jq -r '.session_id // "unknown"' 2>/dev/null)
INPUT_TOK=$(echo "$INPUT" | jq -r '.usage.input_tokens // .input_tokens // 0' 2>/dev/null)
OUTPUT_TOK=$(echo "$INPUT" | jq -r '.usage.output_tokens // .output_tokens // 0' 2>/dev/null)
CACHE_READ=$(echo "$INPUT" | jq -r '.usage.cache_read_input_tokens // .cache_read_input_tokens // 0' 2>/dev/null)
CACHE_WRITE=$(echo "$INPUT" | jq -r '.usage.cache_creation_input_tokens // .cache_creation_input_tokens // 0' 2>/dev/null)

TOTAL=$((INPUT_TOK + OUTPUT_TOK))

if [ "$TOTAL" -gt 0 ]; then
  DATE=$(date '+%Y-%m-%d')
  TIME=$(date '+%H:%M:%S')
  echo "{\"date\":\"$DATE\",\"time\":\"$TIME\",\"session\":\"$SESSION\",\"input\":$INPUT_TOK,\"output\":$OUTPUT_TOK,\"cache_read\":$CACHE_READ,\"cache_write\":$CACHE_WRITE,\"total\":$TOTAL}" >> ~/.claude/token-usage.jsonl
fi
