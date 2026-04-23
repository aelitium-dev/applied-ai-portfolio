# Lead Intake Router

## Overview

This project simulates an AI-assisted lead intake workflow for qualifying inbound requests and routing them to the right team or system.

The workflow is designed to reflect a realistic applied AI automation scenario rather than a simple prompt demo. It uses structured outputs, routing rules, and manual review fallbacks to convert unstructured lead messages into usable operational decisions.

## Problem

Teams often receive inbound leads from forms, email, landing pages, or manual outreach. The challenge is not only collecting those leads, but deciding:

- whether the lead is relevant
- what kind of request it represents
- how urgent it is
- which system or team should handle it next

Manual triage slows down response time and leads to inconsistent routing.

## What the system does

For each incoming lead, the workflow:

1. ingests a structured lead payload
2. classifies the lead type
3. assigns a priority level
4. determines the target route
5. produces a short factual summary
6. flags unclear cases for manual review
7. logs the final output

## Lead Types

- `pricing_request`
- `demo_request`
- `enterprise_inquiry`
- `support_misroute`
- `partnership`
- `low_intent`

## Priority Levels

- `high`
- `medium`
- `low`

## Routes

- `crm_sales`
- `crm_enterprise`
- `notion_partnerships`
- `support_queue`
- `manual_review`

## Output Schema

```json
{
  "lead_id": "lead_004",
  "lead_type": "enterprise_inquiry",
  "priority": "high",
  "route_to": "crm_enterprise",
  "summary": "Large healthcare group requests security review and implementation discussion",
  "needs_human_review": false,
  "confidence_note": "Clear enterprise request with explicit deployment requirements"
}
```

## Workflow Summary

The project models a workflow like:

`webhook -> normalize lead -> classify with LLM -> validate output -> apply routing rules -> log -> notify`

## Production Considerations

- deduplication of repeated leads
- CRM write failures and retry policy
- spam or low-intent detection
- owner assignment based on geography or segment
- audit trail of routing decisions
- evaluation against expected labels

## Why this project matters

This use case matches a common market need: turning inbound lead chaos into structured routing and sales operations. It demonstrates system design, routing logic, and documentation rather than just model usage.

## Study Path

If you want to learn this project step by step, use these files in this order:

1. `docs/architecture.md` — quick mental model of the system and the current n8n flow
2. `docs/training-guide.pt.md` — guided explanation of the workflow, node by node
3. `docs/glossary.pt.md` — human-friendly definitions for the main terms used in the project

For hands-on practice, the guided learning path and controlled webhook test are documented in `docs/training-guide.pt.md`.

## Importable n8n Workflow

An importable workflow export is included here:

- `workflow/lead-intake-router.n8n.json`

### How to use it

1. Import `workflow/lead-intake-router.n8n.json` into n8n.
2. Expose `ANTHROPIC_API_KEY` in the n8n runtime environment.
3. Optionally set `ANTHROPIC_MODEL`; otherwise the workflow defaults to `claude-3-5-sonnet-latest`.
4. Send a `POST` request to `/webhook/lead-intake-router` with a lead payload.

### What this workflow does now

This version is the real endpoint-driven workflow. It uses an `HTTP Request` node to call the Anthropic Messages API, validates the JSON output, and persists the final result in workflow static data.

### Recommended next step

Keep this export as the single source of truth and, if needed later, add an explicit conditional branch before the `HTTP Request` node to skip upstream API calls on duplicate hits.

## Real n8n Workflow

This project now includes a real `n8n` workflow that calls the Anthropic Messages API:

- `workflow/lead-intake-router.n8n.json`

### Required environment variables in n8n

- `ANTHROPIC_API_KEY`
- `ANTHROPIC_MODEL` (optional)

### Notes

- The workflow calls Anthropic through the `HTTP Request` node.
- The API key is read from `ANTHROPIC_API_KEY` at runtime rather than being embedded in the export.
- The trigger is already a `Webhook`, so you can test it directly with a local `POST` request.

## Production Hardening Added

The local workflow now includes:

- JSON parse fallback to manual review on invalid model output
- explicit `manual_review_reason` field when validation fails
- `review_queue` tagging for failed or ambiguous outputs
- persistent result and log storage in `n8n` workflow static data

## Remaining Gap

True idempotency for duplicate `lead_id` values still requires an external state store such as Redis, Postgres, or a CRM-side uniqueness constraint.

## Anchor Workflow Architecture

The primary workflow is now a real endpoint-driven flow with:

- `Webhook` trigger at `POST /webhook/lead-intake-router`
- normalized input payload handling
- generated `idempotency_key`
- persistent deduplication using `n8n` workflow static data
- real Anthropic API call through `HTTP Request`
- JSON validation and fallback to `manual_review`
- persistent execution log inside workflow state

## Example webhook payload

```json
{
  "lead_id": "lead_021",
  "source": "website_form",
  "name": "Camille Robert",
  "company": "Axis Health",
  "role": "Operations Director",
  "country": "France",
  "team_size": 55,
  "email": "camille@example.com",
  "message": "We want to evaluate your workflow automation approach for regulated document review and would like pricing plus an implementation discussion."
}
```

## Idempotency behavior

- the workflow stores results by `idempotency_key` inside `n8n` workflow static data
- duplicate requests reuse the cached result in the final persisted output and are logged with `duplicate_replayed`
- the next hardening step is an explicit branch before `HTTP Request` to avoid upstream API calls entirely on duplicates

## Important note

This anchor version uses persistent workflow state inside `n8n` rather than a dedicated `Data Store` node. That makes the export more portable across `n8n` versions while still giving you real idempotency and log persistence.

The next production upgrade would be moving this state to `Data Store`, `Postgres`, or another external persistence layer.

## Canonical Import File

Use this file as the primary import source:

- `workflow/lead-intake-router.n8n.json`

A legacy copy is kept in sync here only to avoid confusion with older tests:

- `workflow/lead_intake_router_updated.json`

## Current Model Default

If `ANTHROPIC_MODEL` is not set, the workflow defaults to:

- `claude-3-5-sonnet-latest`

## Formação e Glossário

Documentação de formação detalhada em português:

- `docs/training-guide.pt.md`
- `docs/glossary.pt.md`
