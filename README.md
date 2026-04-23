# Applied AI Portfolio

This folder contains three applied AI portfolio projects aligned with current market demand for LLM-enabled automation, forward-deployed engineering, and deployment-oriented workflow design.

## Portfolio Goal

These projects are designed to demonstrate:

- workflow automation with clear business outcomes
- structured outputs over free-form model responses
- routing, validation, and fallback logic
- production-aware documentation
- realistic use cases for enterprise operations

## Projects

### 1. Lead Intake Router

Simulates an inbound lead qualification and routing workflow.

- webhook-style lead ingestion
- LLM-assisted classification
- CRM or Notion routing decision
- fallback for ambiguous or low-quality leads

Path: `01-lead-intake-router`

### 2. Email Triage Agent

Simulates inbox triage for operations teams.

- email classification
- priority assignment
- team routing
- human review for unclear or sensitive cases

Path: `02-email-triage-agent`

### 3. Document Review Pipeline

Simulates structured extraction and review of semi-structured business documents.

- document field extraction
- rule-based validation
- risk scoring
- auditable outputs with review triggers

Path: `03-document-review-pipeline`

## Suggested Order

If you want to build and present them progressively:

1. `01-lead-intake-router`
2. `02-email-triage-agent`
3. `03-document-review-pipeline`

## Target Roles

This portfolio is positioned for roles such as:

- Applied AI Engineer
- Forward Deployed Engineer
- AI Automation Engineer
- Solutions Engineer
- Deployment Engineer

## Common Themes

Across all three projects, the focus is on:

- reliable JSON outputs
- routing and operational decisions
- failure handling
- review queues for uncertain cases
- documentation that reflects production thinking

## Shared Assets

A shared error workflow is included here:

- `shared/global-error-workflow.n8n.json`

This gives you a reusable base for central error capture across the portfolio workflows.

## Formação Global

Índice geral de formação do portefólio:

- `docs/training-index.pt.md`
