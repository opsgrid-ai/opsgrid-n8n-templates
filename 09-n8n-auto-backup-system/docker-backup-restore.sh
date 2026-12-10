#!/usr/bin/env bash
# OpsGrid AI — Safe Self-Hosted n8n Docker Backup, Upgrade & Rollback Script
# Usage:
#   ./docker-backup-restore.sh backup
#   ./docker-backup-restore.sh upgrade
#   ./docker-backup-restore.sh restore /opt/n8n-backups/n8n_data_YYYY-MM-DD_HHMMSS.tar.gz

set -euo pipefail

N8N_DIR="${N8N_DIR:-/opt/n8n}"
BACKUP_DIR="${BACKUP_DIR:-/opt/n8n-backups}"
VOLUME_NAME="${VOLUME_NAME:-n8n_n8n_data}"
KEEP_DAYS="${KEEP_DAYS:-14}"
STAMP="$(date -u +%Y-%m-%d_%H%M%S)"

mkdir -p "$BACKUP_DIR"

backup_volume() {
  echo "[1/3] Backing up Docker volume '$VOLUME_NAME' + .env..."
  cp -f "$N8N_DIR/.env" "$BACKUP_DIR/.env.$STAMP.bak"
  docker run --rm \
    -v "${VOLUME_NAME}:/source:ro" \
    -v "${BACKUP_DIR}:/backup" \
    alpine tar -czf "/backup/n8n_data_${STAMP}.tar.gz" -C /source .
  find "$BACKUP_DIR" -name "n8n_data_*.tar.gz" -mtime +"$KEEP_DAYS" -delete
  echo "[OK] Archive created: $BACKUP_DIR/n8n_data_${STAMP}.tar.gz"
}

safe_upgrade() {
  backup_volume
  cd "$N8N_DIR"
  echo "[2/3] Pulling latest n8n image..."
  docker compose pull n8n
  echo "[3/3] Restarting container cleanly..."
  docker compose up -d n8n
  sleep 6
  docker compose ps
  echo "[OK] Safe n8n upgrade finished. Pre-upgrade backup preserved at $BACKUP_DIR/n8n_data_${STAMP}.tar.gz"
}

restore_volume() {
  ARCHIVE="${1:-}"
  if [[ -z "$ARCHIVE" || ! -f "$ARCHIVE" ]]; then
    echo "Error: Provide a valid .tar.gz archive path."
    exit 1
  fi
  cd "$N8N_DIR"
  echo "[1/3] Stopping n8n container before restore..."
  docker compose stop n8n
  echo "[2/3] Restoring '$ARCHIVE' into '$VOLUME_NAME'..."
  docker run --rm \
    -v "${VOLUME_NAME}:/target" \
    -v "$(dirname "$ARCHIVE"):/backup:ro" \
    alpine sh -c "rm -rf /target/* && tar -xzf /backup/$(basename "$ARCHIVE") -C /target"
  echo "[3/3] Starting n8n container..."
  docker compose start n8n
  echo "[OK] Restore complete."
}

case "${1:-backup}" in
  backup) backup_volume ;;
  upgrade) safe_upgrade ;;
  restore) restore_volume "${2:-}" ;;
  *) echo "Usage: $0 {backup|upgrade|restore <archive.tar.gz>}"; exit 1 ;;
esac
