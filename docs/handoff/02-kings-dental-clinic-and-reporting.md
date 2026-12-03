# 02: Kings Dental: leads, revenue, Facebook and the monthly client report

## 1. Data sources (all in gitignored `data\`, all contain personal data)

| File | What |
|---|---|
| `Kings Dental Leads - Leads.xlsx` | The clinic's lead sheet (Google Sheet export). Columns include date, name, contact, treatment, status, comments, and gclid for Google leads. Re-export when the user says "new file is there" |
| `April/July/August revenue.pdf`, `Feb & March revenue.jpg`, `May& June revenue.jpg`, `September revenue.md` | Booked revenue the clinic reports back, month by month |
| `call-back-list.csv` | 17 warm, unbooked leads, newest first (built 21 Oct). **Share only directly with the clinic** |
| `report-*-sep*.json`, `*-aug.json`, `*-before/after.json`, `report-*-postchange.json` | Exact-window pulls used for the decks |
| `audit-report.md/.json` | Output of `ads_audit.py` |

Rule: the client's leads must never be copied into committed files or uploaded anywhere.

## 2. What the leads say (analysis from 21 Oct; re-run on the new export)

Spam excluded (10 spam submissions in 2026, 12 all time).

| Period | Leads | Booked | Unreachable | Booked when reached |
|---|---|---|---|---|
| Jul–Aug 2026 | 54 | 7 | | **20.6%** |
| Sep–Oct 2026 | 58 | 1 | **60%** | **4.3%** |
| Sep alone | 32 | 1 | 21 | |
| Oct 2026 (23 Nov export) | 35 | 0 | 17 | 0 of 16 |
| Jul–Aug vs Sep–Oct (23 Nov export) | 54 vs 67 | 7 vs 1 | 19 vs 38 | 1 in 5 vs 1 in 27 |
| 14–21 Oct | 7 | 0 | 6 | |

Talking points that were given to the clinic. Keep them short; the owner is a dentist,
not a marketer:
- **[Certain]** The ads keep producing similar lead volume. The drop is in reaching and
  converting people, not in lead quality. Most Sep–Oct leads were never reached.
- **[Likely]** Endo (root canal) enquiries are the ones that book. Implant share of
  enquiries rose from 3% to 9%, but there was **1 implant booking all year**.
- Weekend leads book at about **half** the weekday rate. Speed to call matters.
- Deposits taken over the phone lose patients. Suggested: a text-link deposit.
- People in pain book with whoever sees them first. Suggested: hold urgent root-canal
  slots.
- 18 leads said "too far" with 0 booked. This is why location targeting went to PRESENCE.

## 3. Revenue picture (from the September deck, 21 Oct)
- **£3,695 of Google ad spend → £5,845 of booked treatment**, so **£1.58 per £1**, before
  about £2,400 of follow-up treatment booked by August's patients. The deck asks the clinic
  whether that went ahead.
- August was a strong month: 5 bookings, all with gclid.
- September: one booking, an endo consultation at **£125**, which is the clinic's usual
  endo consult fee (same as the Jul and Aug endo consults).
- Google spend: Aug £730 → Sep £927 (incl. £198 implant test). Cost per patient
  enquiry: £21 → £29.

## 4. Facebook (dentist-referral / CPD campaign, run by the user in Meta Ads Manager)

| Month | Spend | Leads | CPL |
|---|---|---|---|
| May | £99 | 57 | £1.74 |
| Jun | £134 | 46 | £2.91 |
| Jul | £135 | 36 | £3.75 |
| Aug | £156 | 32 | £4.88 |
| Sep | £137 | 35 | £3.91 |
| Oct | £139 | 21 | £6.62 (user-supplied, 23 Nov) |

- These are dentists signing up for CPD events via Forminator "CPD form" (431) on
  `/workshop/` and form 406 on `/cpd/`.
- On 21 Oct the Meta Ads account showed a **payment failure** (ads not delivering). The
  user was told; whether it was fixed is unknown.
- The new periapical-surgery course funnel (see `03-…`) is meant for Facebook traffic
  aimed at dentists.

## 5. Monthly report (deck for the clinic owner)

- Built with Node + pptxgenjs: `build_report.js` (May–Jun), `build_report_jul_aug.js`,
  `build_report_sep.js` → `Kings Dental Specialists - <period> report.pptx`.
- Copy the latest script for the next month (`build_report_oct.js`) and update the
  numbers from exact-window pulls (`report-*` with `from`/`to`). Run `node build_report_oct.js`.
- **Style rules the user set:**
  - Simple words for a dentist owner. No jargon (no "CPA" without explaining it, no
    "impression share").
  - Show **progress since six months ago** with charts.
  - Structure that worked: at a glance → enquiry trend → quality → funnel → six months →
    Facebook month-to-month → what we did → first results → trends → questions →
    next steps.
  - Frame it so **one weak booking month does not define us**: show lead volume and
    quality held, and separate "ads brought the enquiry" from "the clinic reached and
    booked them".
  - Include a "Questions for you" slide. The Sep deck asked about:
    - phone changes
    - call speed and retries
    - implant pricing (or move the implant budget to root canal)
    - August follow-ups
    - calling the 17 warm leads
    - text-link deposits
    - urgent slots
    - how many CPD dentists attend or refer
  - Old decks used a forest/cream/gold palette. **The clinic's real brand is purple
    `#582e77` + yellow `#ffc107`**, with Syne headings and Manrope body (see `03-…` §5).
    Consider moving the next deck to the brand palette (ask the user).
- QA: render to PDF (LibreOffice) and look at every slide for overlaps before handing over.

## 6. Cadence
- Re-pull weekly after a change round; full review every 2–4 weeks.
- Monthly deck once the clinic sends the month's revenue.
- After every pull, **update `06-open-items.md` and §5 of `01-…`**.
