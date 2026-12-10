# OpsGrid AI — 9 Production-Hardened Free n8n Blueprints (`n8n 2.49.8`)

Stop importing fragile YouTube demo flows that crash in production. Every workflow in this repository uses **native n8n 2.x nodes**, passes strict n8n compiler schema validation (**9/9 PASS — 0 errors, 0 warnings**), and enforces security + reliability guards out of the box (`x-webhook-secret` HTTP `401` gates, idempotency keys, anti-hallucination cutoffs, and Error Trigger alerts).

🎬 **Step-by-Step Video Builds:** https://www.youtube.com/@OpsGridAI  
🛠️ **Need Custom Production n8n Systems or Debugging?** [Hire OpsGrid AI on Fiverr (from $150)](https://www.fiverr.com/s/Nedo2XZ)

---

## Included Blueprints (`9` Compiler-Validated Systems)

| # | Folder | What It Solves | Free Gumroad Kit (`$0+`) | Video Guide |
|---|---|---|---|---|
| 01 | `01-ai-lead-responder/` | Answers inbound web leads in `<3s` (Webhook -> Defensive JS -> GPT-4o-mini -> Gmail + Sheets) | [Download Kit](https://hamzaverse778.gumroad.com/l/free-ai-lead-responder) | [Watch](https://www.youtube.com/watch?v=-bJbAf8VBwU) |
| 02 | `02-n8n-mcp-server/` | Turns self-hosted n8n into a Bearer-protected MCP Server for Claude Desktop & ChatGPT | [Download Kit](https://hamzaverse778.gumroad.com/l/free-n8n-mcp-server) | [Watch](https://www.youtube.com/watch?v=QpJoDSRGuPs) |
| 03 | `03-whatsapp-rag-agent/` | 24/7 Meta WhatsApp Cloud AI receptionist (blocks `read`/`delivered` infinite loops) | [Download Kit](https://hamzaverse778.gumroad.com/l/free-whatsapp-rag-agent) | [Watch](https://www.youtube.com/watch?v=2xgT6cM-PnM) |
| 04 | `04-vapi-ai-phone-agent/` | Vapi AI phone receptionist with `x-vapi-secret` 401 gate + `<200ms` `toolCallId` JSON | [Download Kit](https://hamzaverse778.gumroad.com/l/free-vapi-voice-agent) | [Watch](https://www.youtube.com/watch?v=PKV-_KFHpQs) |
| 05 | `05-5-production-crash-fixes/` | 401 gate + status skip (`200`) + LLM fence JSON stripper + `429` loop cap + Error Trigger | [Download Kit](https://hamzaverse778.gumroad.com/l/free-n8n-production-fixes) | [Watch](https://www.youtube.com/watch?v=JA-p69GUkKA) |
| 06 | `06-zero-spam-cold-email/` | Business-domain gate + `<110`-word anti-spam filter + safe Gmail Draft payloads | [Download Kit](https://hamzaverse778.gumroad.com/l/free-ai-cold-email-n8n) | [Watch](https://www.youtube.com/watch?v=ziYQuBtFo7A) |
| 07 | `07-supabase-pgvector-rag/` | Persistent Postgres HNSW SQL (`tenant_id` isolated) + `0.78` cosine threshold gate | [Download Pack](https://hamzaverse778.gumroad.com/l/free-n8n-supabase-rag) | [Watch](https://www.youtube.com/watch?v=7rzTkjLTI6A) |
| 08 | `08-ai-invoice-math-audit/` | Vision OCR JSON parser + `±$0.02` subtotal/tax/total accounting audit before ledger sync | [Download Kit](https://hamzaverse778.gumroad.com/l/free-ai-invoice-extractor) | [Watch](https://www.youtube.com/watch?v=BEAnoUBLhqs) |
| 09 | `09-n8n-auto-backup-system/` | Nightly n8n API export -> empty-overwrite gate -> private GitHub backup + Docker rollback script | [Download Kit](https://hamzaverse778.gumroad.com/l/free-n8n-auto-backup) | [Watch](https://www.youtube.com/watch?v=iENvpT2fFHM) |

---

## Quick Self-Hosted Setup (`$5/mo` VPS)
1. Never leave production webhook secrets hardcoded inside workflow JSON — set `OPSGRID_WEBHOOK_SECRET` and `VAPI_WEBHOOK_SECRET` in your Docker `.env`.
2. In n8n (`v2.x`), click **Workflows → Import from File** and select any `.json` above.
3. Want all **10 complete multi-node client systems + Docker HTTPS self-host kit** bundled together? Grab the [OpsGrid All-Access Vault ($79)](https://hamzaverse778.gumroad.com/l/opsgrid-all-access-vault).
