# Limitations

## Known Failure Modes

- imperfect OCR or missing text
- ambiguous legal wording
- long documents with implicit references
- multiple versions of the same agreement
- subtle contradictions across sections

## What this version does not cover

- OCR pipeline integration
- clause-level highlighting in the source document
- version comparison between document revisions
- benchmark metrics over a larger labeled dataset
- access controls and production retention policies

## Human Review Triggers

Send to review when:

- required fields are missing
- contradictory terms are detected
- the document contains legal or regulatory ambiguity
- risk is classified as `medium` or `high`

## Next Improvements

- add document chunking strategy
- add field-level confidence scoring
- compare extraction across prompt versions
- attach source snippets for each detected issue
- integrate a simple reviewer queue
