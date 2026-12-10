# OpsGrid AI — Free Nightly n8n Auto-Backup & Safe Docker Upgrade Kit (`n8n 2.49.8`)

Never lose client n8n workflows, credentials, or SQLite/Postgres state during a VPS crash or `docker compose pull` upgrade.

## What Is Inside
1. `opsgrid_auto_backup_healthcheck_n8n.json` — Compiler-validated native n8n 2.x workflow:
   - Exports all workflows nightly via n8n REST API (`/api/v1/workflows`).
   - Validates non-empty export (`workflowCount > 0`) so a dead API never overwrites backups.
   - Commits deterministic timestamped snapshots directly to a **private GitHub repo** via REST API.
   - Includes a global **Error Trigger** payload formatter (`Format Global Error Alert`).
2. `docker-backup-restore.sh` — 1-command safe Docker volume backup, `n8n` upgrade, and instant `.tar.gz` rollback script.

## Environment Variables Required (`.env`)
- `N8N_BASE_URL` (e.g., `http://n8n:5678` inside Docker or `https://n8n.yourdomain.com`)
- `N8N_PUBLIC_API_KEY` (generated in n8n UI -> Settings -> n8n API)
- `GITHUB_BACKUP_REPO` (`your-username/private-n8n-backups`)
- `GITHUB_BACKUP_TOKEN` (Fine-grained GitHub PAT with `Contents: Read & Write` on the backup repo)
- `ALERT_WEBHOOK_URL` (Slack or Discord incoming webhook URL)

## Want Done-For-You n8n VPS Ops or Workflow Hardening?
- **Hire OpsGrid AI on Fiverr (from $150):** https://www.fiverr.com/s/Nedo2XZ
- **All 10 Production Blueprints + $5/mo VPS Kit ($79):** https://hamzaverse778.gumroad.com/l/opsgrid-all-access-vault
