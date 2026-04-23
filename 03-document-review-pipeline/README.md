# Document Review Pipeline

## Overview

This project simulates a document review workflow that extracts structured fields from semi-structured business documents, applies validation rules, and flags higher-risk cases for human review.

The emphasis is on combining LLM extraction with deterministic checks to produce outputs that are easier to trust, inspect, and operationalize.

## Problem

Teams reviewing contracts, policies, statements of work, or administrative documents often lose time on repetitive extraction and consistency checks. The problem is not just reading the document, but making the output operational:

- extract the right fields
- detect inconsistencies
- identify risk indicators
- decide when a human should review

## What the system does

For each document, the workflow:

1. receives extracted text
2. identifies the document type
3. extracts key fields
4. applies validation rules
5. summarizes issues found
6. assigns a risk level
7. flags documents for human review when needed
8. logs the result

## Example Output

```json
{
  "document_id": "doc_003",
  "document_type": "service_agreement",
  "parties": ["NorthGrid", "Aster Consulting"],
  "effective_date": "2026-05-01",
  "amount": "12000 EUR",
  "issues": [
    "Payment terms conflict between section 2 and section 5"
  ],
  "risk_level": "medium",
  "needs_human_review": true,
  "confidence_note": "Core fields extracted, but consistency issue detected"
}
```

## Workflow Summary

The project models a workflow like:

`document text -> LLM extraction -> schema validation -> rule checks -> risk classification -> log -> review queue`

## Production Considerations

- OCR quality and missing text
- model output validation
- rule-based checks over extracted fields
- document versioning
- audit trail and retention
- privacy handling

## Why this project matters

This use case is useful for enterprise workflows because it shows how to combine probabilistic extraction with deterministic controls, which is a strong pattern for applied AI systems.

## Real n8n Workflow

This project now includes a real `n8n` workflow that calls the Anthropic Messages API:

- `workflow/document-review-pipeline.n8n.json`

### Required environment variables in n8n

- `ANTHROPIC_API_KEY`
- `ANTHROPIC_MODEL` (optional)

### Notes

- The workflow uses a real API call inside the `Claude API Call` node.
- The `Sample Input` node is only there to make testing immediate after import.
- Replace `Sample Input` with file ingestion, OCR output, or storage triggers when moving to your real flow.

## Production Hardening Added

The local workflow now includes:

- 3 API retry attempts with 5-second delay inside `Claude API Call`
- JSON parse fallback to manual review on invalid model output
- explicit `manual_review_reason` field when validation fails
- `review_queue` tagging for failed or ambiguous outputs

## Formação e Glossário

Documentação de formação detalhada em português:

- `docs/training-guide.pt.md`
- `docs/glossary.pt.md`
