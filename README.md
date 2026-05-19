# Applied AI Workflow Portfolio

Three production-pattern AI workflows that apply a Decision Assurance pattern to operational LLM systems.

Built with n8n (self-hosted) + Claude (Anthropic). Each pipeline classifies or extracts from unstructured input, validates output against strict enums, applies business routing rules in code, and persists auditable results.

The shared pattern is: cache before model calls, separate model output from policy decisions, validate every structured response, escalate uncertain cases to human review, and keep an execution trail that can be inspected after the fact.

---

## The Systems

### 1. Lead Intake Router

Classifies inbound leads and routes to CRM, partnerships, support, or human review.

- ~1.2s end-to-end
- Idempotent by SHA-256 content hash (duplicates return cached result)
- Strict enum validation with fallback to `manual_review`
- Business routing overrides enforced in code, not in the prompt

**Demo**: [48s video walkthrough](01-lead-intake-router/demo/lead-intake-router-walkthrough.mp4)

### 2. Email Triage Agent

Prioritises emails, routes to correct team, escalates complaints with legal risk.

- ~1.4s end-to-end
- Idempotent by SHA-256 content hash (duplicates return cached result)
- Human oversight by design: model flags risk, code enforces escalation
- Complaints with aggressive tone or legal signals always go to `manual_review`

**Demo**: [44s video walkthrough](02-email-triage-agent/demo/email-triage-agent-walkthrough.mp4)

### 3. Document Review Pipeline

Extracts structured fields from contracts, invoices, and NDAs. Computes risk score (0-6). Queues high-risk documents for review.

- ~2-3s end-to-end
- Field extraction (not just classification): parties, amounts, dates, payment terms, governing law
- Two independent review triggers: `risk_level: high` OR `risk_flags >= 2`
- Risk score computed in code, not by the model

**Demo**: [62s video walkthrough](03-document-review-pipeline/demo/document-review-pipeline-walkthrough.mp4)

---

## Architecture Pattern (shared across all three)

```
Webhook -> Normalize -> Idempotency Check -> Cache Hit? -> Return Cached Result -> Persist
                                      Cache Miss -> Claude API -> Validate -> Route -> Persist
```

| Principle | Implementation |
|-----------|---------------|
| Structured outputs | Claude returns fixed JSON schema with enum fields |
| Model / policy separation | Model classifies intent; code enforces routing |
| Failure handling | Invalid output -> explicit fallback + `validation_notes` |
| Idempotency | Content hash prevents duplicate processing |
| Auditability | Every output has `validation_status` and routing trace |
| Security | API key in container env, never in workflow JSON |

---

## Proof

| Metric | Value |
|--------|-------|
| Production webhook proof runs | 9 (3 per pipeline) |
| Offline labelled eval cases | 12 for Email Triage |
| Fallbacks triggered | 0 |
| Video walkthroughs | 3 (48s + 44s + 62s) |
| Screenshots | 21 (real n8n executions, including cache miss/hit smoke captures) |
| JSON proof / eval outputs | 01: `demo/duplicate-proof.json`; 02: `data/triage_eval_results.json`; 03: `proof-output/*.json` |

All datasets, emails, companies, and document contents are synthetic portfolio fixtures.

---

## Stack

| Component | Tool |
|-----------|------|
| Workflow orchestration | n8n (self-hosted, Docker) |
| LLM | Claude Haiku (Anthropic Messages API) |
| Persistence | n8n file storage / static data |
| Trigger | HTTP webhooks (POST) |
| Runtime | Self-hosted n8n via Docker |

---

## What this demonstrates

**AI workflows that take decisions** - not assistants that suggest. Each pipeline receives input, classifies or extracts, and routes to a destination with an auditable decision trail.

**Human oversight by design** - uncertain or high-risk cases are escalated to human review. The escalation logic is in code, not in the prompt. It cannot be bypassed by model drift.

**Production-aware patterns** - idempotency, enum validation, fallback handling, API key isolation, and structured error reporting. These are the patterns that separate demo code from deployable systems.

**Decision Assurance pattern** - the model produces structured analysis; deterministic code validates, overrides, routes, persists, and exposes the decision path for later review.

## Shared Assets

Reusable error workflow: [shared/global-error-workflow.n8n.json](shared/global-error-workflow.n8n.json)
