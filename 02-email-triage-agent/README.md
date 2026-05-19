# Email Triage Agent

Automated email classification and routing pipeline built with n8n and Claude (Anthropic).

Triages inbound emails in real time, assigns priority, routes to the correct team, and escalates uncertain or high-risk cases to human review — without manual intervention.

---

## Problem

Shared inboxes mix billing issues, production blockers, sales intent, spam, and sensitive complaints. Manual first-pass triage is slow and inconsistent.

## Solution

The workflow turns each email into a validated routing decision, escalates risky cases, and returns cached decisions for duplicate messages.

---

## What it does

An email arrives via webhook. The pipeline normalises the input, builds a deduplication key, checks for an existing result, and only calls Claude on cache misses. The model output is validated against strict enums, business routing rules are applied in code, and the final result is persisted.

Total processing time: ~1.4–1.6 seconds end-to-end.

```
Webhook → Normalize Input → Build Idempotency Key → Check Existing Result
       → Has Cached Result?
          yes → Return Cached Result → Persist Result
          no  → Build Claude Payload → HTTP Request (Claude API) → Validate Output → Persist Result
```

---

## Architecture decisions

### Same payload construction pattern as Lead Intake Router

n8n expressions embedded inside raw JSON body strings are not evaluated — they are sent as literal text. The fix, validated in the Lead Intake Router, is applied here identically: a **Build Claude Payload** Code node constructs the full API payload with `JSON.stringify()`, and the HTTP Request body is `={{ $json.claude_payload }}`.

### Idempotency branch before Claude

The workflow checks `/home/node/.n8n/storage/email-triage-results.json` before the Anthropic request. Cache hits go through **Return Cached Result** directly into **Persist Result**, so duplicate emails return the saved decision without calling Claude again.

### Human review escalation via model + code

The model is instructed to set `needs_human_review: true` for complaints with aggressive tone or legal risk signals. The Validate Output node then enforces a routing override: any email with `needs_human_review: true` is routed to `manual_review`, regardless of what the model suggested for `route_to`.

This two-layer approach — model signals intent, code enforces policy — means the escalation logic is always auditable and cannot be bypassed by model drift.

### Strict enum validation

The Validate Output node checks each field against its allowed list before any routing decision is made:

- `email_category`: `billing_issue | technical_support | sales_inquiry | partnership | complaint | hr_internal | spam | other`
- `priority`: `urgent | high | medium | low`
- `route_to`: `billing_team | tech_support | sales | partnerships | customer_success | hr | spam_filter | manual_review`

Invalid values trigger a fallback to `other / manual_review` with the reason logged in `validation_notes`.

### Business routing overrides in code

- `needs_human_review: true` → always `manual_review`
- `email_category: spam` → always `spam_filter`
- `email_category: complaint` (without human review) → always `customer_success`

## Output schema

Every processed email returns the same operational envelope:

```json
{
  "email_id": "string",
  "email_category": "billing_issue | technical_support | sales_inquiry | partnership | complaint | hr_internal | spam | other",
  "priority": "urgent | high | medium | low",
  "route_to": "billing_team | tech_support | sales | partnerships | customer_success | hr | spam_filter | manual_review",
  "summary": "short factual summary",
  "needs_human_review": true,
  "validation_status": "ok | fallback_applied",
  "request_status": "processed | duplicate_replayed",
  "duplicate_handling": "processed_and_persisted | returned_cached_result"
}
```

---

## Test results

Three consecutive runs, three distinct email types, zero fallbacks:

**Run 1 — Billing issue**
```json
{
  "email_category": "billing_issue",
  "priority": "urgent",
  "route_to": "billing_team",
  "summary": "Customer reports duplicate charge of 890 EUR for invoice #4821 requiring immediate refund processing.",
  "needs_human_review": false,
  "validation_status": "ok"
}
```

**Run 2 — Technical support (production blocking)**
```json
{
  "email_category": "technical_support",
  "priority": "urgent",
  "route_to": "tech_support",
  "summary": "Production API integration failure with 401 authentication errors blocking customer deployment — requires immediate technical investigation",
  "needs_human_review": false,
  "validation_status": "ok"
}
```

**Run 3 — Escalated complaint with legal threat**
```json
{
  "email_category": "complaint",
  "priority": "urgent",
  "route_to": "manual_review",
  "summary": "Escalated customer complaint regarding unresolved issue from 3 weeks ago with threat of legal action and demand for manager; requires immediate senior review due to aggressive tone and legal risk.",
  "needs_human_review": true,
  "review_queue": "manual_review_queue",
  "destination_status": "queued_for_manual_review",
  "validation_status": "ok"
}
```

Run 3 demonstrates human oversight by design: the model identified legal risk and aggressive tone, set `needs_human_review: true`, and the routing override was applied automatically.

---

## Demo

[demo/email-triage-agent-walkthrough.mp4](demo/email-triage-agent-walkthrough.mp4) — ~44s walkthrough showing the full pipeline: inbound email, Claude classification, validated JSON output, human oversight escalation, and duplicate replay behaviour.

---

## Proof / Screenshots

The n8n workflow was tested via the production webhook path, not manual node execution.

| Proof | Screenshot |
|-------|------------|
| Billing email classified as `billing_issue` and routed to `billing_team` | [01-billing-processed.png](screenshots/01-billing-processed.png) |
| Production support email classified as `technical_support` and routed to `tech_support` | [02-technical-support-processed.png](screenshots/02-technical-support-processed.png) |
| Escalated complaint with legal risk routed to `manual_review` | [03-complaint-manual-review.png](screenshots/03-complaint-manual-review.png) |
| Duplicate replay returns cached result with `idempotency_hit: true` | [04-duplicate-replay.png](screenshots/04-duplicate-replay.png) |
| Evaluation results across 12 labelled emails | [triage_eval_results.json](data/triage_eval_results.json) |

Duplicate handling proof:

```text
Run 1: storage_lookup=miss, request_status=processed, duplicate_handling=processed_and_persisted
Run 2: storage_lookup=hit, request_status=duplicate_replayed, duplicate_handling=returned_cached_result
```

---

## Stack

| Component | Tool |
|-----------|------|
| Workflow orchestration | n8n (self-hosted, Docker) |
| LLM classification | Claude Haiku (`claude-haiku-4-5-20251001`) |
| API protocol | Anthropic Messages API |
| Persistence | n8n file storage (`/home/node/.n8n/storage/email-triage-results.json`) |
| Trigger | HTTP webhook (POST) |
| Runtime | Self-hosted n8n via Docker |

---

## What this demonstrates

**Structured LLM outputs** — Model constrained to a fixed JSON schema with enum fields. Output validated programmatically before routing.

**Human oversight by design** — Escalation logic combines model signal (`needs_human_review`) with code enforcement (routing override). Neither layer alone is sufficient; together they make escalation auditable and enforceable.

**Idempotency** — Duplicate emails are detected by deterministic key and return cached results without a second Claude request.

---

## Business value

Operations teams get faster first-touch routing, fewer missed urgent cases, and a clear audit trail for sensitive complaints.

---

## Limitations

This portfolio version uses webhook payloads and simulated routing labels. Production deployment would add inbox connectors, auth, team queue integrations, monitoring, and retention policy.

---

## How to run

1. Start n8n: `docker start n8n` -> `localhost:5678`
2. Import `workflow/email-triage-agent.n8n.json`
3. Set `ANTHROPIC_API_KEY` in the n8n container environment, allow env access in nodes, and allow Node built-ins `fs,crypto`
4. Publish the workflow
5. Send a POST request to `http://localhost:5678/webhook/email-triage-agent`

Example payload:

```json
{
  "email_id": "email_demo_billing_20260428_001",
  "from": "customer@example.com",
  "subject": "Invoice charged twice",
  "body": "Invoice #4821 was charged twice for 890 EUR. Please refund the duplicate charge today."
}
```

Expected response: `validation_status: ok`, `email_category: billing_issue`, `route_to: billing_team`.

All sample emails in `data/` and `test-payloads/` are synthetic portfolio fixtures.

---

## File

`workflow/email-triage-agent.n8n.json` — import directly into n8n.
