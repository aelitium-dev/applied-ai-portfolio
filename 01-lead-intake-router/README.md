# Lead Intake Router

Automated lead qualification and routing pipeline built with n8n and Claude (Anthropic).

Classifies inbound leads in real time, routes them to the correct operational destination, and flags uncertain cases for human review — without manual intervention.

---

## Problem

Inbound leads arrive with mixed intent: sales, enterprise procurement, partnerships, support requests, and low-quality messages often share the same form.

## Solution

The workflow turns each lead into a validated routing decision with duplicate protection and an audit trail.

---

## What it does

A lead arrives via webhook. The pipeline normalises the input, builds a deduplication key, checks for an existing result, and only calls Claude on cache misses. The model output is validated against strict enums and persisted with routing metadata.

Total processing time: ~1.2 seconds end-to-end.

```
Webhook → Normalize Input → Build Idempotency Key → Check Existing Result
       → Has Cached Result?
          yes → Return Cached Result → Persist Result
          no  → Build Claude Payload → HTTP Request (Claude API) → Validate Output → Persist Result
```

---

## Architecture decisions

### Code node for payload construction — not raw expressions

n8n evaluates `={{ }}` expressions only when the entire field value is an expression. Embedding an expression inside a raw JSON string body (e.g., `"content": "={{ $json.name }}"`) causes n8n to send the literal text instead of the resolved value.

Fix: a dedicated **Build Claude Payload** Code node constructs the full API payload using JavaScript template strings and `JSON.stringify()`. The HTTP Request body receives `={{ $json.claude_payload }}` — the entire field is an expression, guaranteed to evaluate correctly.

This pattern eliminates a class of silent failures where the model receives `$json.name` as text and returns unpredictable output.

### Strict enum validation with explicit fallback

Claude is instructed to return exactly one of a defined set of string values. The Validate Output node checks each field against its allowed list:

- `lead_type`: `pricing_request | demo_request | enterprise_inquiry | support_misroute | partnership | low_intent`
- `priority`: `high | medium | low`
- `route_to`: `crm_sales | crm_enterprise | notion_partnerships | support_queue | manual_review`

If any field fails validation, the node applies a safe fallback (`low_intent / manual_review`), records the reason in `validation_notes`, and sets `validation_status: fallback_applied`. Valid outputs get `validation_status: ok`.

This makes every failure auditable. The workflow never silently routes a lead to the wrong destination.

### Idempotency by hash

Each lead generates a deterministic SHA-256 key from its content (source + email + company + message). If the same lead arrives twice, the pipeline returns the cached result without calling the Claude API again. This prevents duplicate processing and unnecessary API spend.

### Business routing logic in the validator

Routing rules are enforced in code, not left to the model:

- `enterprise_inquiry` + `route_to: crm_sales` → overridden to `crm_enterprise`
- `support_misroute` → always `support_queue`
- `needs_human_review: true` → always `manual_review`, regardless of other fields

The model classifies intent. The code enforces routing policy.

## Output schema

Every processed lead returns the same operational envelope:

```json
{
  "lead_id": "string",
  "lead_type": "pricing_request | demo_request | enterprise_inquiry | support_misroute | partnership | low_intent",
  "priority": "high | medium | low",
  "route_to": "crm_sales | crm_enterprise | notion_partnerships | support_queue | manual_review",
  "summary": "short factual summary",
  "needs_human_review": true,
  "validation_status": "ok | fallback_applied",
  "request_status": "processed | duplicate_replayed",
  "duplicate_handling": "processed_and_persisted | returned_cached_result"
}
```

---

## Test results

Three consecutive runs, three distinct lead types, zero fallbacks:

**Run 1 — Demo request**
```json
{
  "lead_type": "demo_request",
  "priority": "high",
  "route_to": "crm_sales",
  "summary": "Head of Operations at mid-sized company seeking to understand automation system for slow manual approval processes",
  "needs_human_review": false,
  "validation_status": "ok"
}
```

**Run 2 — Enterprise inquiry**
```json
{
  "lead_type": "enterprise_inquiry",
  "priority": "high",
  "route_to": "crm_enterprise",
  "summary": "CTO at mid-sized company (320 employees) with 12-department operations seeking enterprise demo and security documentation for automation platform evaluation.",
  "needs_human_review": false,
  "validation_status": "ok"
}
```

**Run 3 — Partnership**
```json
{
  "lead_type": "partnership",
  "priority": "high",
  "route_to": "notion_partnerships",
  "summary": "Partnership Manager from workflow tools company seeking integration partnership with clear business rationale and call readiness",
  "needs_human_review": false,
  "validation_status": "ok"
}
```

---

## Proof / Demo

| Asset | Description |
|-------|-------------|
| [demo/lead-intake-router-walkthrough.mp4](demo/lead-intake-router-walkthrough.mp4) | ~48s walkthrough: full pipeline, validation step, duplicate detection |
| [demo/duplicate-proof.json](demo/duplicate-proof.json) | Run 1 vs Run 2 — full JSON output showing `miss → processed` and `hit → duplicate_replayed` |
| [demo/duplicate-proof.txt](demo/duplicate-proof.txt) | Human-readable summary of idempotency behaviour |
| [screenshots/01-webhook-input.png](screenshots/01-webhook-input.png) | Webhook payload and normalised input |
| [screenshots/02-claude-response.png](screenshots/02-claude-response.png) | Raw Claude API response before validation |
| [screenshots/03-validation-output.png](screenshots/03-validation-output.png) | Validated output with `validation_status: ok` |
| [screenshots/04-persisted-record.png](screenshots/04-persisted-record.png) | Persisted result in n8n file storage |
| [screenshots/05-duplicate-test.png](screenshots/05-duplicate-test.png) | Second run returning cached result |
| [screenshots/06-n8n-executions-3x.png](screenshots/06-n8n-executions-3x.png) | Three consecutive successful executions in n8n |
| [screenshots/07-powershell-partnership.png](screenshots/07-powershell-partnership.png) | PowerShell output for partnership lead type |

---

## Stack

| Component | Tool |
|-----------|------|
| Workflow orchestration | n8n (self-hosted, Docker) |
| LLM classification | Claude Haiku (`claude-haiku-4-5-20251001`) |
| API protocol | Anthropic Messages API |
| Persistence | JSON file in the n8n Docker volume |
| Trigger | HTTP webhook (POST) |
| Runtime | Windows + Docker Desktop |

---

## What this demonstrates

**Structured LLM outputs** — The model is constrained to return a fixed JSON schema with enum fields. Output is validated programmatically before any routing decision is made.

**Routing and operational logic** — Classification and routing are separated. The model handles intent; the code enforces business rules. This is the correct boundary.

**Failure handling** — Every invalid output is caught, explained, and redirected. No silent failures. `validation_status` and `validation_notes` make every edge case observable.

**Idempotency** — Duplicate leads are detected by SHA-256 content hash and return cached results without re-processing.

**Production-aware design** - API key stored in the n8n container environment (not in workflow JSON). Fallback logic handles JSON parse errors, missing fields, and enum mismatches independently. Audit log persisted per execution.

---

## Business value

Sales and operations teams get fast lead qualification, fewer misroutes, duplicate protection, and an auditable trail for why each lead was routed to sales, enterprise, partnerships, support, or review.

---

## Limitations

This portfolio export represents CRM, partnerships, support, and manual review as routing labels. Production deployment would add real destination connectors, auth, monitoring, retention policy, and external durable storage.

---

## How to run

1. Start n8n: `docker start n8n` -> `localhost:5678`
2. Import `workflow/lead-intake-router.n8n.json`
3. Set `ANTHROPIC_API_KEY` in the n8n container environment, allow env access in nodes, and allow Node built-ins `fs,crypto`
4. Publish the workflow
5. Send a POST request to `http://localhost:5678/webhook/lead-intake-router`

Example payload:

```json
{
  "name": "Marc Dubois",
  "company": "IndustraTech",
  "role": "CTO",
  "country": "France",
  "team_size": 320,
  "email": "mdubois@industratech.fr",
  "message": "We are evaluating automation platforms for our 12-department operations. Need a full enterprise demo and security documentation."
}
```

Expected response: `validation_status: ok`, `route_to: crm_enterprise`.

All sample leads in `data/` and `test-payloads/` are synthetic portfolio fixtures.

---

## File

`workflow/lead-intake-router.n8n.json` — import directly into n8n.
