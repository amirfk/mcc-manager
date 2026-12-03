---
description: Fresh read-only pull + audit for Kings Dental, then a findings-first summary
---
Kings Dental Google Ads health check (read-only; nothing is changed).

1. Check `$env:MCC_API_SECRET` is set (test with `[bool]$env:MCC_API_SECRET`, never print it). If it isn't, ask the user to set it in this terminal.
2. Run `.\pull-all.ps1` from the repo root (Kings Dental, output `data\`). If the user asked for a specific window, also pull `report?customerId=9427798225&level=campaign&from=…&to=…` and `report-conversions` for it.
3. Run `python ads_audit.py --data data --leads "data\Kings Dental Leads - Leads.xlsx" --currency GBP --out data\audit-report`.
4. Compare against `docs/handoff/01-kings-dental-google-ads.md` §1–§5: budgets, network/location settings, negatives that should exist (`nhs`, the phrase "free" set), Endo ads, Implant ad group spend, and conversions vs the last snapshot.
5. Reply findings first: what changed, what's wrong, with evidence (file + numbers), confidence-tagged. Then propose the next `optimise-NN-kings.ps1`. Don't write or run any change yet.
6. Update `docs/handoff/01-…` §5 and `docs/handoff/06-open-items.md` with what you verified.
$ARGUMENTS
