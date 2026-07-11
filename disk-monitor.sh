#!/bin/bash
# =============================================
# Disk Monitor Bot - Telegram Notification
# Author: Ahmad Fadli (Ahmadfadli36)
# Repo: https://github.com/Ahmadfadli36/disk-monitor-bot
# =============================================

# Load config dari file .env
if [ -f "$(dirname "$0")/.env" ]; then
  source "$(dirname "$0")/.env"
fi

# Fallback ke environment variable
TOKEN="${TELEGRAM_TOKEN}"
CHAT_ID="${TELEGRAM_CHAT_ID}"
THRESHOLD="${DISK_THRESHOLD:-10}"  # Default 10GB
MOUNT="${MOUNT_POINT:-/}"
SERVER_NAME="${SERVER_NAME:-$(hostname)}"

# Validasi token & chat ID
if [ -z "$TOKEN" ] || [ -z "$CHAT_ID" ]; then
  echo "❌ ERROR: TELEGRAM_TOKEN atau TELEGRAM_CHAT_ID belum diset!"
  echo "Salin .env.example ke .env dan isi nilainya."
  exit 1
fi

# Ambil info disk
AVAILABLE=$(df "$MOUNT" --output=avail -BG | tail -1 | tr -d 'G ')
USED=$(df "$MOUNT" --output=used -BG | tail -1 | tr -d 'G ')
TOTAL=$(df "$MOUNT" --output=size -BG | tail -1 | tr -d 'G ')
PERCENT=$(df "$MOUNT" --output=pcent | tail -1 | tr -d ' %')

# Cek threshold
if [ "$AVAILABLE" -le "$THRESHOLD" ]; then
  MSG="⚠️ *PERINGATAN STORAGE SERVER*%0A%0A"
  MSG+="🖥 Server: ${SERVER_NAME}%0A"
  MSG+="💾 Filesystem: ${MOUNT}%0A"
  MSG+="📦 Total: ${TOTAL}GB%0A"
  MSG+="🔴 Used: ${USED}GB (${PERCENT}%25)%0A"
  MSG+="🟢 Available: ${AVAILABLE}GB%0A%0A"
  MSG+="⚡ Segera lakukan pembersihan atau penambahan storage!"

  RESPONSE=$(curl -s -X POST "https://api.telegram.org/bot${TOKEN}/sendMessage" \
    -d chat_id="$CHAT_ID" \
    -d text="$MSG" \
    -d parse_mode="Markdown")

  echo "$(date '+%Y-%m-%d %H:%M:%S') - ALERT sent! Available: ${AVAILABLE}GB"
else
  echo "$(date '+%Y-%m-%d %H:%M:%S') - OK. Available: ${AVAILABLE}GB (threshold: ${THRESHOLD}GB)"
fi
