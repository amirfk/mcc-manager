---
description: Write the next Kings Dental change script (dry-run first) from agreed findings
---
Write `optimise-NN-kings.ps1` (next number, check the folder) for the changes the user agreed: $ARGUMENTS

Rules:
- Copy the structure of `optimise-10-kings.ps1`: header comment with what/why/evidence, `param([string]$Token=$env:MCC_API_SECRET,[switch]$Confirm,[string]$CustomerId="9427798225",...)`, a `Send` helper that adds `confirm:$true` only with `-Confirm`, a `Show` helper and a failure count.
- Account must be 9427798225. Never reuse Roomvu IDs.
- Use only actions that exist in `netlify/functions/manage.js` (see README). RSA limits: headlines ≤30 chars, descriptions ≤90; count them.
- Before adding a negative, check `data\keywords.json` for enabled keywords that contain it.
- New campaigns/ads: PAUSED, partners off, PRESENCE, copy the negatives.
- Don't decrease the total daily budget (36.70) unless the user explicitly says so.
- Run the dry run (with the user's OK), show the output, wait for an explicit "apply", then `-Confirm`, then re-pull and verify. Log it in `docs/handoff/01-…` §6.
