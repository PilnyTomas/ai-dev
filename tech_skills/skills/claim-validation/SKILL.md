---
name: claim-validation
description: Validate technical and architectural claims against authoritative repository evidence
compatibility: opencode
metadata:
  opencode/autoinvoke: "true"
---

# Claim Validation

Validate a claim by tracing it to hard evidence, not by accepting the first
note, comment, prior agent statement, or plausible convention.

## Evidence quality

1. Collect candidate evidence items.
2. For each item, record:
   - source (file/line, test, config entry, runtime artifact, or external spec),
   - kind (code, test, config, documentation, comment, agent statement, plausibility),
   - weight (authoritative implementation > passing test > configuration >
     documentation > comment > prior agent output > plausibility).
3. Reject weak evidence as standalone proof. Two low-weight items (for example,
   two comments or two notes) do not corroborate a high-impact claim.
4. Require at least two independent corroborating items for non-trivial claims.
   "Independent" means different sources or different mechanisms, not the same
   fact restated twice.
5. When claims conflict, score them: count supporting items, weight each item,
   and note which side has stronger evidence. If the conflict cannot be resolved
   from available evidence, test further or mark the claim `CONFLICTING`.

## Absence is not proof

A failed search proves absence only when the search covered the relevant
identifiers and storage locations. Entity IDs, symbols, and configuration keys
may be derived from names, unique IDs, slugs, or generated artifacts. If
coverage is incomplete, report the claim as `UNCONFIRMED`, not as false.

## False positives

Do not treat a document, note, comment, or generated file as authoritative
merely because it exists. Trace the claim to the implementation, configuration,
test, or runtime evidence that actually establishes it. If the chain cannot be
traced, the claim is unsupported.

## Output

For each claim, report:

- CLAIM
- EVIDENCE COLLECTED (item, source, weight)
- CONFLICTS (if any, with scores)
- OVERALL CONFIDENCE (high / medium / low)
- VERDICT (supported / unsupported / unconfirmed)