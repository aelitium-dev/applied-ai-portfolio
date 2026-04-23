# Shared n8n Assets

## Global Error Workflow

File:

- `global-error-workflow.n8n.json`

## Purpose

This workflow is designed to act as a reusable global error handler for the portfolio workflows.

## What it does

- starts from `Error Trigger`
- normalizes failure metadata
- produces a structured error log payload

## Recommended usage

Import this workflow into n8n and set it as the error workflow for your instance or for the specific portfolio workflows.

## Next production step

Connect `Build Error Log` to Slack, email, Notion, Airtable, or a database table for persistent incident tracking.
