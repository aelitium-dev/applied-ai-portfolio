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

### 1. Intake

The workflow receives an email payload from a dataset, webhook, or inbox connector.

### 2. Normalization

Standardize the input and prepare it for classification.

### 3. LLM Classification

The model returns structured JSON containing:

- category
- priority
- team
- summary
- human review flag
- confidence note

### 4. Validation

Validate the response against the allowed schema.

### 5. Rule-Based Safeguards

Examples:

- legal threats or GDPR issues should route to `legal` or `manual_review`
- mixed-intent emails should route to `manual_review`
- empty summaries should fail validation
- obvious spam should not route directly to teams

### 6. Logging

Persist outputs for auditability and prompt iteration.

## Suggested n8n Flow

1. Manual Trigger or Webhook
2. Set node to build email payload
3. HTTP Request to Claude API
4. Code node for JSON validation
5. IF nodes for review and legal escalation
6. Target queue or storage connector
7. Logging step

## Evaluation Approach

Use the sample labeled dataset to inspect:

- missed urgency
- wrong routing
- false legal escalation
- under-detection of ambiguous intent
