# Evaluation Notes

This portfolio uses lightweight evaluation to show that each workflow produces repeatable operational decisions across known cases. The goal is not to claim a full production evaluation platform. The goal is to make the decision logic inspectable before a workflow is connected to live systems.

## Scope

The evaluation set is made of golden test cases for the three workflows:

- Lead intake routing
- Email triage
- Document review

Each test case includes a representative input, the expected decision fields, and proof output from a real workflow run.

## Golden Cases

| Workflow | Core decision fields | Expected behavior |
| --- | --- | --- |
| Lead intake router | `lead_type`, `priority`, `route_to`, `needs_human_review` | Route commercial, partnership, support, and uncertain leads to the correct destination. |
| Email triage agent | `email_category`, `priority`, `route_to`, `needs_human_review` | Route operational emails while escalating legal, privacy, complaint, or ambiguous cases. |
| Document review pipeline | `document_type`, `risk_level`, `risk_score`, `review_required` | Extract document fields, score risk, and queue high-risk documents for human review. |

## Fallback And Human Review

The workflows treat invalid or incomplete model output as a control failure, not as a successful decision. When output parsing or enum validation fails, deterministic code applies a safe fallback and records the reason in `validation_notes`.

Human review is triggered by policy rules such as:

- Low-confidence or ambiguous classification
- Legal, privacy, complaint, or escalation signals
- High document risk
- Invalid model output

## Regression Principle

Before changing prompts, routing rules, validation code, or model settings, rerun the golden cases and compare:

- expected decision fields
- actual decision fields
- fallback status
- idempotency behavior
- proof output shape

A change is acceptable only when it preserves expected routing, improves a documented edge case, or intentionally updates the expected result.

## Non-Claims

This repository does not claim:

- a full production evaluation platform
- live customer data coverage
- post-deployment monitoring
- statistical quality guarantees
- compliance certification

Production deployment would require a larger dataset, model comparison, regression metrics, observability, retention rules, and integration with durable storage or a workflow runtime.
