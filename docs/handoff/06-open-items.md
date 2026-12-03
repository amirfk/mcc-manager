# 06: Open items (as of 27 Oct 2026). Keep this file current.

Priority: **P1** = do or decide this week, **P2** = soon, **P3** = when convenient.

## A. Kings Dental Google Ads
- **Done 3 Dec** `optimise-13-kings.ps1 -RestoreGeneral` applied and verified: 4 mop-up negatives, BROAD
  `dentist in kingston` re-enabled. Cause of the 30 Nov–2 Dec gap: Extraction traffic cut by optimise-11 E
  (page, form, tracking all fine). **Watch (about 10 Dec):** leads/week back to about 6? Do the general
  "dentist kingston" leads book, or say NHS/too expensive? Since 23 Nov: 1 booking (28 Nov).
- **Done 23 Nov** Re-pulled (VM, `pwsh`). Form 32 recovered: Patients form bookings back from
  28 Oct (7/6/4/3 per week). No MCC Manager writes since 21 Oct. See `01` §5.
- **Done 23 Nov** `optimise-11-kings.ps1` applied 19:05 UTC and verified (27 changes). **Watch
  (about 30 Nov and 7 Dec):** Patients spend vs its 25.92 budget (it may underspend after pausing
  `dentist in kingston`); competitor-term spend in fresh search terms; Endo share of spend; leads per
  week and bookings in the sheet. Revert E by setting `305218129138` back to ENABLED if Patients
  spend falls far below budget for 2 weeks with no booking gain.
- **Done 23 Nov** `optimise-12-kings.ps1 -KeepOldEndo` applied 19:27 UTC and verified: Extraction now
  runs only new RSA `832481745820`; the two cheap RSAs are paused. Check Google's ad review (Ads UI)
  within a day. **Open (P3):** replace Endo `760290339572` ("Affordable Root Canals") later, once the
  Extraction change shows whether bookings improve; run the same script without `-KeepOldEndo`
  (it would also create a second new Extraction ad, so edit it first).
- **P1 (user)** PMax shows target CPA £45.88, not set via MCC Manager. Who set it, and when?
- **Done 23 Nov** Fresh leads export checked (HANDOFF1 update block): 2 bookings from 91 leads since
  1 Sep; 44–66% never reached. Google counts enquiries, not bookings.
- **P1 (clinic)** Follow-up: Dr Aryafar confirmed (23 Nov) the clinic calls each lead **once**. Ask for
  a second call the same day plus an SMS/email on no answer. Also: leads who *are* reached book far
  less than before (Jan–Aug about 20%, Sep–Nov 2 of 39 = 5%); ask what those calls hear (price,
  availability, "maybe later") and whether "maybe later" leads get a call back.
- **P1 (user)** Restrict the leads Google Sheet: it is shared "anyone with the link" with patient data.
- **P1** Upload the 2 Nov endo booking (gclid) via ad-pilot. Uploads worked Jul–Sep (5 in total) but
  are too few to steer bidding; bidding follows enquiries.
- **P1 (clinic)** Ask: do you want routine/emergency extractions at all, and at what price? Did
  anything change on the phones in September (never answered)? Can the page promise faster than
  "We usually reply within 24 hours"?
- **P2** Landing page `/main-page/`: replace "We usually reply within 24 hours" once the clinic agrees
  a faster promise (WordPress edit; ask first).
- **P3 (user)** Optional: Forminator form 32 submissions for 22–27 Oct, to know if leads were lost.
- **P2** Budgets: Patients CPA £20.40 (11–22 Nov) and 26% lost to budget; rebalance within £36.70
  after optimise-11 lands.
- **P1** Implant decision. It waits on the clinic's answer to "do you place implants, and at
  what price?" If not, move Tooth Replacement's implant spend into root canal.
- **P2** Offline conversions: bookings with a gclid aren't being uploaded to "ad-pilot
  Booked Patient" (`7685189922`). September's £125 endo consult (15 Sep) is the
  first to upload. This is the biggest lever for Smart Bidding. Done through ad-pilot.
- **P2** In the Ads UI:
  - turn off auto-apply recommendations that remove conflicting negatives
  - add an account-level negative list for PMax
- **P3** Confirm deployed function code matches git HEAD (v26 + `.netlify/` CLI link).

## B. Course and funnel (kingstonendodontist.com)
- **P1 (user)** Delete test entry #834 in Forminator → Submissions (form 489).
- **P1 (blocker)** Dr Aryafar reviews:
  - the chapter boundaries (see `build/edl.json`)
  - every "Key principles" and "In this clip" line on the course page
  - the landing page claims
  Patient consent for educational use must also be confirmed. **No paid traffic until
  both are done.**
- **P1 (user)** Open the landing page and course page on a real phone.
- **P2** After the first real sign-up, check Meta Events Manager for the Lead event from
  pixel 3858871744381260. Then set up the Facebook campaign to the landing page.
- **P2** Decide whether the landing page should be noindex too (normal for ad-only pages).
- **P2** Reconcile with Codex's `wordpress-embed.html` / `COURSE NOTES.md` (it says
  "not published"; it is published). Pick one source of truth.
- **P3** Should admin notifications go to the clinic instead of / as well as
  arsalan.farhady@gmail.com?
- **P3** Fix the CLEAN master and 480p review copy too (they still contain the 3 freezes)
  if anyone will watch them. The course clips are already fixed.
- **P3** Add case details per chapter once Dr Aryafar supplies them: tooth, CBCT findings,
  haemostatic agent, root-end material.
- **P3** Remake intro/outro cards in the real brand (purple/yellow) if they're needed.

## C. Clinic operations (raise with the clinic; from the Sep deck questions)
- Call the 17 warm leads in `data\call-back-list.csv`.
- Speed to call and retries; text/WhatsApp when unanswered.
- Text-link deposits; urgent root-canal slots.
- Did August's about £2,400 of follow-up treatment go ahead?
- How many CPD dentists attend or refer?

## D. Reporting
- **Done 23 Nov** October deck: `build_report_oct.js` → `Kings Dental Specialists - Oct report.pptx` (+ PDF),
  13 slides, forest theme, render-checked. Oct: 35 enquiries, 0 bookings; Facebook £139 / 21.
  Not yet sent to the clinic. Next: November deck (brand palette still to decide).

## E. Other
- **P2 (user)** The Meta Ads account showed a payment failure on 21 Oct. Is it fixed?
- **P3** Whether the Netlify → Supabase (`ckrikahedhstusmyfwpw`) secret copy was done.
- **P3** Roomvu account workstream: owned by its own chat. See `HANDOFF - Roomvu Google Ads.md`.
