# Architecture

## Objective

Transform semi-structured business documents into structured, reviewable outputs with explicit risk and validation signals.

## Inputs

Each document contains:

- `document_id`
- `document_title`
- `source`
- `document_text`

## Core Pipeline

### 1. Intake

The workflow receives plain text extracted from a PDF, form, or uploaded file.

### 2. LLM Extraction

The model returns structured JSON with:

- document type
- parties
- effective date
- amount
- detected issues
- risk level
- human review flag
- confidence note

### 3. Validation

The output is checked for required keys and valid enums.

### 4. Deterministic Rules

Examples:

- missing termination clause raises review requirement
- inconsistent dates raise issue flags
- conflicting payment terms increase risk
- missing parties or amount reduce confidence

### 5. Logging

Persist output plus metadata for later inspection and evaluation.

## Suggested n8n Flow

1. Manual Trigger or File Upload Trigger
2. Set node to package extracted text
3. HTTP Request to Claude API
4. Code node for schema validation
5. IF nodes for missing field checks and risk escalation
6. Store report output
7. Log result

## Evaluation Approach

Inspect:

- missed field extraction
- false issue detection
- under-detection of risky documents
- overuse of manual review
