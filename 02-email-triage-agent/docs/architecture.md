# Architecture

## Objective

Turn inbound unstructured emails into structured operational decisions with clear routing and fallback logic.

## Inputs

Each email contains:

- `email_id`
- `subject`
- `sender`
- `body`

## Core Pipeline

### 1. Email Intake Webhook

The workflow receives an email payload through `POST /webhook/email-triage-agent`.

### 2. Normalize Input

The payload is normalized into stable fields such as `email_id`, `from`, `subject`, `body_text`, `received_at`, and `source`.

### 3. Build Idempotency Key

The workflow generates an `idempotency_key` from `email_id` when present, otherwise from sender, subject, and body snippet.

### 4. Check Existing Result

The workflow looks in `/home/node/.n8n/storage/email-triage-results.json` for an already persisted result with the same key.

### 5. Has Cached Result?

An IF node branches the workflow. Cache hits go directly to `Return Cached Result` and skip the Anthropic request. Cache misses continue to Claude.

### 6. Build Claude Payload and Classify

The model returns structured JSON containing:

- email category
- priority
- route
- summary
- human review flag

### 7. Validate Output

The response is parsed, checked against allowed enum values, and forced into safe fallback if invalid.

### 8. Rule-Based Safeguards

Examples:

- legal threats or GDPR issues route to `manual_review`
- mixed-intent emails should route to `manual_review`
- empty summaries should fail validation
- obvious spam should not route directly to teams

### 9. Persist Result

Persist outputs and execution metadata for auditability and prompt iteration.

## Current n8n Flow

1. `Email Intake Webhook`
2. `Normalize Input`
3. `Build Idempotency Key`
4. `Check Existing Result`
5. `Has Cached Result?`
6. Cache hit: `Return Cached Result` -> `Persist Result`
7. Cache miss: `Build Claude Payload` -> `HTTP Request` -> `Validate Output` -> `Persist Result`

## Evaluation Approach

Use the sample labeled dataset to inspect:

- missed urgency
- wrong routing
- false legal escalation
- under-detection of ambiguous intent
