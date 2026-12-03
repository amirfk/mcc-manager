---
description: Build the monthly Kings Dental client deck (plain language, for a dentist owner)
---
Build the Kings Dental report for: $ARGUMENTS (e.g. "October 2026").

1. Read `docs/handoff/02-kings-dental-clinic-and-reporting.md` (style rules, structure, past numbers).
2. Data: exact-window pulls (`report` level=campaign/adgroup/keyword with `from`/`to`, `report-conversions`, `report-splits`), the leads sheet in `data\` (exclude spam; count leads, reached, booked, unreachable, by treatment and weekday/weekend), the month's revenue file the clinic sent, and the Facebook numbers the user gives you (spend, leads).
3. Copy the latest `build_report_*.js` to `build_report_<mon>.js`, update every number, and keep month-to-month comparisons for Google AND Facebook plus a six-month progress view.
4. Plain words, short points, charts. Frame it so one weak booking month doesn't define the relationship. Include "What we did", "First results", "Trends in your leads" and "Questions for you".
5. `node build_report_<mon>.js`, then render to PDF with LibreOffice and inspect every slide for overlaps before handing over.
6. Never put patient names in the deck.
