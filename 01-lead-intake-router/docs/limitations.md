# Limitations

## Known Failure Modes

- low-context or one-line submissions
- multiple intents in the same lead
- spam that mimics legitimate requests
- unclear distinction between sales and support
- enterprise signals hidden in vague wording

## What this version does not cover

- real CRM authentication
- lead deduplication across multiple channels
- scoring based on historical conversion data
- multilingual evaluation at scale
- owner assignment based on revenue tier or geography

## Human Review Triggers

The workflow should route a lead to `manual_review` when:

- the message contains mixed intents
- the lead type is uncertain
- key context is missing
- the model response fails validation

## Next Improvements

- add confidence thresholding
- connect to a live CRM sandbox
- track prompt and model version per decision
- add spam heuristics before model classification
- add evaluation reports over labeled examples
