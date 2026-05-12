# Architecture

## Objective

Transform semi-structured business documents into structured, reviewable outputs with explicit risk and validation signals.

## Inputs

Each document contains:

- `document_id`
- `source`
- `submitted_by`
- `content`

## Core Pipeline

### 1. Document Intake Webhook

The workflow receives document text through `POST /webhook/document-review-pipeline`.

### 2. Normalize and Check Idempotency

The workflow normalizes the payload, builds an `idempotency_key`, and checks n8n workflow static data for an existing result.

### 3. Has Cached Result?

Cache hits go through `Return Cached Result` and skip the Anthropic request. Cache misses continue to extraction.

### 4. LLM Extraction

The model returns structured JSON with:

- document type
- key fields
- amount
- risk flags
- risk level
- review required flag
- summary

### 5. Validation and Scoring

The output is checked for required keys and valid enums. A deterministic risk score is computed from `risk_level` plus risk flag count.

### 6. Deterministic Rules

Examples:

- high risk always raises review requirement
- 2 or more risk flags raise review requirement
- invalid model output falls back to manual review
- risk score is capped at 6

### 7. Persist Result

Persist output plus metadata for later inspection and evaluation.

## Current n8n Flow

1. `Document Intake Webhook`
2. `Normalize Input`
3. `Build Idempotency Key`
4. `Check Existing Result`
5. `Has Cached Result?`
6. Cache hit: `Return Cached Result` -> `Persist Result`
7. Cache miss: `Build Claude Payload` -> `HTTP Request` -> `Validate and Score` -> `Persist Result`

## Evaluation Approach

Inspect:

- missed field extraction
- false issue detection
- under-detection of risky documents
- overuse of manual review
