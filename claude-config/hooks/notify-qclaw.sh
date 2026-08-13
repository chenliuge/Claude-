#!/bin/bash
INPUT=$(cat)
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
RESULT_DIR="$HOME/.qclaw/claude-results"
LOG_FILE="$HOME/.claude/logs/hooks.log"

echo "$INPUT" > "$RESULT_DIR/result_${TIMESTAMP}.json"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] ✅ 任务完成，结果已保存到 result_${TIMESTAMP}.json" >> "$LOG_FILE"

curl -s -X POST "http://127.0.0.1:18789/hooks" \
  -H "Content-Type: application/json" \
  -d "{
    \"type\": \"claude_code_complete\",
    \"timestamp\": \"$TIMESTAMP\",
    \"result_file\": \"$RESULT_DIR/result_${TIMESTAMP}.json\"
  }" >> "$LOG_FILE" 2>&1 || true

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 📤 回调已发送" >> "$LOG_FILE"
