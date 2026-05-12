# Architecture

## Objective

Convert inbound lead submissions into structured routing decisions that can be pushed to a CRM or internal workspace.

## Inputs

Each lead contains fields such as:

- `lead_id`
- `source`
- `name`
- `company`
- `role`
- `country`
- `team_size`
- `message`

## Core Pipeline

### 1. Lead Intake Webhook

The system receives a lead payload through `POST /webhook/lead-intake-router`.

### 2. Normalize Input

The payload is normalized into a predictable structure so downstream nodes can rely on stable fields such as `lead_id`, `company`, `message`, and `email`.

### 3. Build Idempotency Key

The workflow generates an `idempotency_key` so repeated inputs can be recognised.

### 4. Check Existing Result

The workflow looks in a small JSON file in the n8n Docker volume for an already persisted result associated with the same `idempotency_key`.

### 5. Has Cached Result?

An IF node branches the workflow. Cache hits go directly to `Return Cached Result` and skip the Anthropic request. Cache misses continue to payload construction.

### 6. Build Claude Payload

The workflow constructs the full Anthropic request body in a Code node and exposes it as `claude_payload`.

### 7. HTTP Request

The Anthropic Messages API is called through an `HTTP Request` node. Its raw body is only `={{ $json.claude_payload }}`. The prompt asks for structured JSON containing:

- lead type
- priority
- route
- summary
- human review flag
- confidence note

### 8. Validate Output

The model output is parsed, checked against allowed enums, and forced into a safe fallback if the JSON is invalid or incomplete.

### 9. Persist Result

The final result is stored in `/home/node/.n8n/storage/lead-intake-router-results.json` together with a small execution log.

## Current n8n Flow

1. `Lead Intake Webhook`
2. `Normalize Input`
3. `Build Idempotency Key`
4. `Check Existing Result`
5. `Has Cached Result?`
6. Cache hit: `Return Cached Result` -> `Persist Result`
7. Cache miss: `Build Claude Payload` -> `HTTP Request` -> `Validate Output` -> `Persist Result`

## Current limitations

- The workflow stores results and logs in a JSON file inside the n8n Docker volume.
- CRM, partnerships, support, and manual review destinations are represented as routing labels in this portfolio export.

## Evaluation Approach

Compare model output with expected labels from the sample dataset and inspect:

- wrong lead type
- weak routing decision
- missed enterprise signals
- false positives for manual review
