# Document Review Pipeline

Automated document extraction, risk scoring, and review routing pipeline built with n8n and Claude (Anthropic).

Processes inbound business documents, extracts structured fields, scores risk level, and queues high-risk documents for human review — without manual triage.

---

## Problem

Business documents hide operational risk in unstructured text: payment terms, missing signatures, auto-renewal, jurisdiction, and high-value commitments.

## Solution

The workflow extracts structured fields, computes a deterministic risk score, and routes risky documents to human review with proof of why.

---

## What it does

A document arrives via webhook. The pipeline normalises the input, builds a deduplication key, checks for an existing result, and only calls Claude on cache misses. The extracted output is validated, scored with business rules, and persisted.

Total processing time: ~2–3 seconds end-to-end (higher token count than classification-only pipelines).

```
Webhook → Normalize Input → Build Idempotency Key → Check Existing Result
       → Has Cached Result?
          yes → Return Cached Result → Persist Result
          no  → Build Claude Payload → HTTP Request (Claude API) → Validate and Score → Persist Result
```

---

## What makes this different from the other pipelines

The Lead Intake Router and Email Triage Agent classify a short input into a fixed category. This pipeline does something structurally different:

- **Field extraction**: Claude reads unstructured document text and extracts specific fields into a structured object (parties, amounts, dates, payment terms, governing law, auto-renewal)
- **Risk scoring**: a numeric score (0–6) is computed from risk level + flag count, not just a label
- **Multi-signal review trigger**: `review_required` is set by two independent rules — `risk_level: high` OR `risk_flags >= 2` — enforced in code after the model output

---

## Architecture decisions

### Richer Claude output with structured key_fields

The prompt instructs Claude to return a `key_fields` object with fixed keys, and to use `null` for fields not present in the document. This makes downstream processing deterministic — every response has the same schema regardless of document type.

### Numeric risk score computed in code

The model returns a `risk_level` enum. The validator converts this to a numeric base score (high=3, medium=2, low=1, none=0) and adds a flag bonus (up to +3 for flag count). This produces a 0–6 score that can be used for prioritisation or SLA assignment without relying on the model to produce a number.

### Two-condition review trigger

```
review_required = true  if  risk_level === 'high'
review_required = true  if  risk_flags.length >= 2
```

Both conditions are enforced in the Validate and Score node regardless of what the model returned. A medium-risk document with 2 or more flags gets escalated; a high-risk document with no flags also gets escalated. The conditions are independent.

## Output schema

Every processed document returns the same operational envelope:

```json
{
  "document_id": "string",
  "document_type": "invoice | contract | nda | proposal | purchase_order | compliance_report | other",
  "risk_level": "high | medium | low | none",
  "risk_score": 0,
  "review_required": true,
  "key_fields": {},
  "risk_flags": [],
  "risk_flag_count": 0,
  "validation_status": "ok | fallback_applied",
  "request_status": "processed | duplicate_replayed",
  "destination_status": "queued_for_review | cleared_for_processing"
}
```

---

## Test results

Three runs covering the full risk spectrum, zero fallbacks:

**Run 1 — High-risk contract**
```json
{
  "document_type": "contract",
  "risk_level": "high",
  "risk_score": 6,
  "review_required": true,
  "key_fields": {
    "parties": "TechCorp SAS (Client) and Vendor Inc (Provider)",
    "amount": 145000,
    "currency": "EUR",
    "start_date": "01/06/2026",
    "end_date": "01/06/2028",
    "payment_terms": "net 120 days",
    "governing_law": "Delaware, USA",
    "auto_renewal": true
  },
  "risk_flags": [
    "Provider signature missing - contract not fully executed",
    "Liability cap not specified",
    "Payment terms exceed 90 days (120 days)",
    "Contract amount exceeds 100000 EUR",
    "Auto-renewal clause present",
    "Governing law outside EU jurisdiction"
  ],
  "risk_flag_count": 6,
  "validation_status": "ok",
  "destination_status": "queued_for_review"
}
```

**Run 2 — Low-risk invoice**
```json
{
  "document_type": "invoice",
  "risk_level": "low",
  "risk_score": 1,
  "review_required": false,
  "key_fields": {
    "parties": "Design Studio Lda to Acme SAS",
    "amount": 2400,
    "currency": "EUR",
    "start_date": "23/04/2026",
    "end_date": "07/05/2026",
    "payment_terms": "14 days",
    "governing_law": null,
    "auto_renewal": null
  },
  "risk_flags": [],
  "risk_flag_count": 0,
  "validation_status": "ok",
  "destination_status": "cleared_for_processing"
}
```

**Run 3 — Medium-risk NDA with problematic clauses**
```json
{
  "document_type": "nda",
  "risk_level": "medium",
  "risk_score": 4,
  "review_required": true,
  "key_fields": {
    "parties": "DataFlow Inc and ConsultCo",
    "governing_law": "France",
    "auto_renewal": true
  },
  "risk_flags": [
    "Auto-renewal clause present with no specified opt-out deadline",
    "Confidential information definition lacks carve-out for publicly available information"
  ],
  "risk_flag_count": 2,
  "validation_status": "ok",
  "destination_status": "queued_for_review"
}
```

Run 3 demonstrates the two-condition trigger: `risk_level` is medium (not high), but 2 flags triggered `review_required: true` via the flag-count rule.

---

## Demo

[demo/document-review-pipeline-walkthrough.mp4](demo/document-review-pipeline-walkthrough.mp4) — ~62s walkthrough showing the full pipeline: document ingestion, Claude field extraction, risk scoring (0–6), two-condition review trigger, idempotency replay, and the risk scoring architecture.

---

## Proof / Screenshots

The n8n workflow was tested via the production webhook path, not manual node execution. Each run used a fresh `document_id` to ensure `idempotency_hit: false` for primary proof runs.

| Proof | Screenshot |
|-------|------------|
| High-risk contract: `risk_score: 6`, `destination_status: queued_for_review` | [01-high-risk-contract-queued-review.png](screenshots/01-high-risk-contract-queued-review.png) |
| Low-risk invoice: `risk_score: 1`, `destination_status: cleared_for_processing` | [02-low-risk-invoice-cleared.png](screenshots/02-low-risk-invoice-cleared.png) |
| Medium-risk NDA: flag-count trigger (`risk_flags: 2`), `review_required: true` despite `risk_level: medium` | [03-medium-risk-nda-flag-trigger.png](screenshots/03-medium-risk-nda-flag-trigger.png) |
| Duplicate replay: `idempotency_hit: true`, `request_status: duplicate_replayed` | [04-duplicate-replay.png](screenshots/04-duplicate-replay.png) |
| Workflow overview: full node sequence and execution history | [05-workflow-overview.png](screenshots/05-workflow-overview.png) |
| Three successful production-webhook executions in n8n | [06-executions-3x.png](screenshots/06-executions-3x.png) |

Raw proof outputs:

- [01-high-risk-contract-output.json](proof-output/01-high-risk-contract-output.json)
- [02-low-risk-invoice-output.json](proof-output/02-low-risk-invoice-output.json)
- [03-medium-risk-nda-output.json](proof-output/03-medium-risk-nda-output.json)
- [04-duplicate-replay-output.json](proof-output/04-duplicate-replay-output.json)

Duplicate handling proof:

```text
Run 1: idempotency_hit=false, request_status=processed, destination_status=queued_for_review
Run 2: idempotency_hit=true,  request_status=duplicate_replayed, cached result returned
```

---

## Stack

| Component | Tool |
|-----------|------|
| Workflow orchestration | n8n (self-hosted, Docker) |
| LLM extraction + assessment | Claude Haiku (`claude-haiku-4-5-20251001`) |
| API protocol | Anthropic Messages API |
| Persistence | n8n workflow static data |
| Trigger | HTTP webhook (POST) |
| Runtime | Self-hosted n8n via Docker |

---

## What this demonstrates

**Structured field extraction** — Claude reads unstructured text and returns a consistent schema with typed fields. Not classification — extraction.

**Multi-signal risk scoring** — Risk is computed from two independent signals (level + flags) and expressed as a numeric score. Gives downstream systems something to act on.

**Auditable review triggers** — Every escalation has a documented reason. `risk_flags` is a list of specific issues, not a generic label.

**Separation of model and policy** — The model identifies signals; the code makes the review decision. The policy (when to escalate) is readable, testable, and not hidden inside a prompt.

**Failure handling** — JSON parse failures default to `risk_level: high` and `review_required: true`. The safest fallback for a document pipeline is always escalation, not clearance.

---

## Business value

Legal, finance, and operations teams get structured extraction, deterministic risk scoring, and a clear review queue instead of manual first-pass document triage.

---

## Limitations

This portfolio export processes text payloads, not binary PDFs. Production deployment would add document ingestion/OCR, auth, monitoring, retention policy, and real queue or case-management integrations.

---

## How to run

1. Start n8n: `docker start n8n` -> `localhost:5678`
2. Import `workflow/document-review-pipeline.n8n.json`
3. Set `ANTHROPIC_API_KEY` in the n8n container environment, allow env access in nodes, and allow Node built-ins `fs,crypto`
4. Publish the workflow
5. Send a POST request to `http://localhost:5678/webhook/document-review-pipeline`

Example payload:

```json
{
  "document_id": "doc-001",
  "content": "SERVICE AGREEMENT between TechCorp SAS (Client) and Vendor Inc (Provider). Duration: 24 months starting 01/06/2026, auto-renewal unless cancelled 30 days before expiry. Total value: 145000 EUR. Payment terms: net 120 days. Liability cap: not specified. Governing law: Delaware, USA. Signatures: Client signed. Provider signature: MISSING."
}
```

Expected response: `risk_level: high`, `risk_score: 6`, `review_required: true`, `destination_status: queued_for_review`.

All sample documents in `data/`, `test-payloads/`, and `proof-output/` are synthetic portfolio fixtures.

---

## File

`workflow/document-review-pipeline.n8n.json` — import directly into n8n.
