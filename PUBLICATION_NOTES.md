# Publication Notes

Created: 2026-05-12

## Status

The portfolio is publication-ready. Live smoke tests on workflows 01 and 02 were executed on 2026-05-12; raw outputs live in the ignored `smoke-output/` folder and visual proof is captured in:

- `01-lead-intake-router/screenshots/08-smoke-cache-miss-processed.png`
- `01-lead-intake-router/screenshots/09-smoke-cache-hit-duplicate-replay.png`
- `02-email-triage-agent/screenshots/05-smoke-cache-miss-processed.png`
- `02-email-triage-agent/screenshots/06-smoke-cache-hit-duplicate-replay.png`

## Verified Before Publication

### 1. Live n8n smoke test — completed 2026-05-12

Workflows 01 and 02 were run end-to-end through the production webhook path with the `Has Cached Result?` IF branch active.

For each workflow:

```text
Run 1: cache miss -> Claude call -> persisted result
Run 2: same payload -> cache hit -> cached result returned
```

Evidence: in every smoke pair, `anthropic_id` is identical between r1 and r2, confirming that r2 replayed the cached result instead of producing a new model response.

Checks performed and asserted in `scripts/smoke-test-n8n.ps1`:

- `idempotency_hit` is `false` on run 1
- `idempotency_hit` is `true` on run 2
- `request_status` is `processed` on run 1
- `request_status` is `duplicate_replayed` on run 2
- `anthropic_id` matches between r1 and r2

Helper script:

```powershell
.\scripts\start-n8n-for-smoke.ps1
.\scripts\smoke-test-n8n.ps1 -Workflow 01
.\scripts\smoke-test-n8n.ps1 -Workflow 02
```

The script writes local outputs to ignored `smoke-output/`.

### 2. n8n environment assumptions

Lead Intake and Email Triage currently use `require('fs')` in Code nodes and write under:

```text
/home/node/.n8n/storage
```

Document before publication or configure n8n accordingly:

- Code-node built-in module access may require `NODE_FUNCTION_ALLOW_BUILTIN=fs`.
- Environment access may require `N8N_BLOCK_ENV_ACCESS_IN_NODE=false` for `$env.ANTHROPIC_API_KEY`.
- Storage under `.n8n` may be restricted depending on the n8n security setup.

### 3. Internal docs archived locally

These were useful for learning but are not public buyer proof. They were moved to local ignored archive:

- `_archive/internal-planning_2026-05-12/docs/formation/`
- `_archive/internal-planning_2026-05-12/docs/superpowers/`
- `_archive/internal-planning_2026-05-12/workflow-old-exports/email-triage-agent_pre-prompt-port_2026-04-28.json`
- `_archive/internal-planning_2026-05-12/workflow-migration-scripts/update_email_workflow_*.js`

## Clean Public Proof

Use these as public proof:

- root `README.md`
- project `README.md` files
- `workflow/*.n8n.json`
- `workflow/workflow-spec.json`
- `workflow/prompt.txt`
- `test-payloads/`
- `data/*.json`
- `proof-output/`
- `screenshots/`
- `demo/*.mp4`

## Current Strategic Framing

```text
AI workflows that take decisions, validate them, escalate safely, and leave proof for handoff.
```
