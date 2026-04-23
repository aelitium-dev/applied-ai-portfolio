# Limitations

## Known Failure Modes

- multiple intents in one message
- spam disguised as legitimate business requests
- very short messages with missing context
- multilingual inputs
- indirect legal threats or compliance references

## What this version does not cover

- attachment parsing
- real inbox authentication
- automatic reply generation
- confidence scoring beyond manual review flag
- monitoring dashboard

## Human Review Triggers

Send to `manual_review` when:

- the email combines several distinct intents
- the target team is uncertain
- the model output fails validation
- the email contains legal, regulatory, or compliance ambiguity

## Next Improvements

- add attachment support
- enrich multilingual test coverage
- build a labeled evaluation report
- track retry counts and invalid model outputs
- integrate queueing for manual review
