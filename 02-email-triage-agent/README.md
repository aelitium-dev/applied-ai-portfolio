# Email Triage Agent

## Overview

This project simulates an AI-assisted email triage workflow that classifies incoming business emails, assigns a priority level, routes them to the appropriate team, and flags uncertain cases for human review.

The goal is to show deployment-oriented system thinking: structured outputs, validation, failure handling, and operational routing.

## Problem

Operations teams receive mixed inbound email across support, billing, legal, sales, and spam. The challenge is to convert noisy unstructured text into usable actions without losing urgent or sensitive cases.

## What the system does

For each incoming email, the workflow:

1. ingests subject, sender, and body
2. normalizes the content
3. classifies the message
4. assigns a priority
5. routes it to a target team
6. generates a short summary
7. triggers manual review when needed
8. logs the result

## Categories

- `support`
- `billing`
- `sales`
- `spam`
- `legal`
- `urgent_other`

## Teams

- `customer_support`
- `finance`
- `sales`
- `legal`
- `manual_review`

## Example Output

```json
{
  "email_id": "email_004",
  "category": "billing",
  "priority": "high",
  "team": "finance",
  "summary": "Customer reports duplicate invoice charge and requests urgent correction",
  "needs_human_review": false,
  "confidence_note": "Specific billing issue with explicit urgency"
}
```

## Workflow Summary

The project models a workflow like:

`inbox item -> normalize -> classify with LLM -> validate -> route -> log -> review queue if needed`

## Production Considerations

- malformed JSON retries
- multilingual handling
- legal and compliance keyword escalation
- human review queue design
- monitoring of invalid outputs
- attachment handling

## Why this project matters

Email triage is a common operational use case across support, finance, and internal operations teams. It is simple to understand, but difficult to automate reliably.

## Real n8n Workflow

This project now includes a real `n8n` workflow that calls the Anthropic Messages API:

- `workflow/email-triage-agent.n8n.json`

### Required environment variables in n8n

- `ANTHROPIC_API_KEY`
- `ANTHROPIC_MODEL` (optional)

### Notes

- The workflow uses a real API call inside the `Claude API Call` node.
- The `Sample Input` node is only there to make testing immediate after import.
- Replace `Sample Input` with Gmail, IMAP, Outlook, or another inbox source when moving to your real flow.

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
