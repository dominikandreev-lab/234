#!/usr/bin/env bash
# Sends a Telegram notification when a Claude Code Stop hook fires.
# Requires TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID in the environment.
# Never hardcode credentials here — set them via .claude/settings.local.json
# (gitignored) or your shell environment.
set -euo pipefail

if [[ -z "${TELEGRAM_BOT_TOKEN:-}" || -z "${TELEGRAM_CHAT_ID:-}" ]]; then
  echo '{"systemMessage": "telegram-notify: TELEGRAM_BOT_TOKEN or TELEGRAM_CHAT_ID not set, skipping"}'
  exit 0
fi

MESSAGE="${1:-Claude Code finished responding.}"

curl -s -o /dev/null -w '%{http_code}' \
  --max-time 10 \
  -X POST \
  "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" \
  --data-urlencode "text=${MESSAGE}" \
  > /tmp/telegram-notify-status.txt || true

echo '{"suppressOutput": true}'
