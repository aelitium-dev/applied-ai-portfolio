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

The workflow looks in `workflow static data` for an already persisted result associated with the same `idempotency_key`.

### 5. HTTP Request

The Anthropic Messages API is called through an `HTTP Request` node. The prompt asks for structured JSON containing:

- lead type
- priority
- route
- summary
- human review flag
- confidence note

### 6. Validate Output

The model output is parsed, checked against allowed enums, and forced into a safe fallback if the JSON is invalid or incomplete.

### 7. Persist Result

The final result is stored in `workflow static data` together with a small execution log.

## Current n8n Flow

1. `Lead Intake Webhook`
2. `Normalize Input`
3. `Build Idempotency Key`
4. `Check Existing Result`
5. `HTTP Request`
6. `Validate Output`
7. `Persist Result`

## Current limitations

- The workflow already stores results and logs in `workflow static data`.
- The current export still sends the request through `HTTP Request` even if a duplicate is detected earlier.
- The next hardening step is an explicit conditional branch before `HTTP Request` to skip the upstream call entirely on duplicate hits.

## Evaluation Approach

Compare model output with expected labels from the sample dataset and inspect:

- wrong lead type
- weak routing decision
- missed enterprise signals
- false positives for manual review
