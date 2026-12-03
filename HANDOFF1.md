# HANDOFF1: Kings Dental session ("handoff1"), migration setup + post-optimise-10 audit

Written 18 Nov 2026 by the Claude Code session named **handoff1**. The work itself happened on
**28 Oct 2026** (early hours, UK time). Nothing has been done in this session since then.

> **Two Claude Code sessions use this folder.** This file covers **only** the handoff1 session:
> **Kings Dental** (`9427798225`) plus the migration setup. A separate session has been working on
> the **Roomvu** account (`4594075026`). Its files are `HANDOFF-ROOMVU-GOOGLE-ADS.md` (17 Nov) and
> `optimise-roomvu-06…14.ps1`. Don't confuse them, and don't edit the other session's files.

**Read first, in this order:** `CLAUDE.md` → this file → `docs/handoff/06-open-items.md` →
`docs/handoff/01-kings-dental-google-ads.md` (§5 holds what this session verified).

**Data is now three weeks stale.** Every number below is from pulls made on 28 Oct 2026. Re-pull
before acting on anything (see §6, step 1).

---

## UPDATE 23 Nov 2026 (handoff1 resumed on the new account; supersedes §5, §6 steps 1–3, §9 Q1)

**Environment changed.** Claude Code now runs in a **Debian Linux VM** that sees this folder as
`/media/sf_mcc-manager` (VirtualBox shared folder), not native Windows.
- `pwsh` 7.7.0 installed in `~/.local/opt/powershell-7.7.0` (linked at `~/.local/bin/pwsh`). Run scripts
  as `pwsh -NoProfile -File ./pull-all.ps1 -NoHistory`.
- `MCC_API_SECRET` loads automatically from `~/.config/mcc-manager/secret` (chmod 600) via the top of
  `~/.bashrc`. It was copied from the Windows User env var through a temp file in `data\`, which was
  deleted. Never print it.
- `python3-openpyxl` installed (apt). pandas, ffmpeg, LibreOffice: not checked on the VM.
- `git` needs `-c safe.directory=/media/sf_mcc-manager` (ownership on the shared folder).
- Backslash paths in `.ps1` files break on Linux (`'data\window'` = a literal folder name). Fixed in
  `pull-window-kings.ps1`. `pull-all.ps1` default `data` is fine.

**Verified 23 Nov** (`pull-all.ps1 -NoHistory`, 19/19 files fresh at 15:18 UTC; weekly pulls in
`data\window\*-wk1-1014 … wk6-1118.json`, `terms-14d/30d.json`; audit 13 findings, 2 HIGH):
- **[Certain] Form 32 is not broken now.** Patients "Book appointment new" by week (Wed–Tue):
  14–20 Oct 5 (88 clk) · 21–27 Oct 1 (88) · 28 Oct–3 Nov 7 (137) · 4–10 Nov 6 (141) ·
  11–17 Nov 4 (132) · 18–22 Nov 3 (79). The secondary duplicate moved in step (7,1,10,8,7,4).
  The 22–27 Oct zero was a one-week gap that recovered by itself. **[Guessing]** cause: the 23 Oct
  WordPress work or chance (~2%). Forminator submissions for 22–27 Oct would say whether real leads
  were lost that week, but it no longer blocks budget work.
- **[Certain] No MCC Manager writes since optimise-10** (`audit.json`, 200 entries, latest 21 Oct 15:52 UTC).
- **[Certain] Structure unchanged:** budgets 25.92 / 4.20 / 6.58; partners/display off on both Search
  campaigns; PRESENCE ×3; 9a8d51 paused; 92 negatives (39 Patients incl. `nhs` + four phrase "free";
  33 Tooth).
- **[Certain] New observation:** PMax `22896785921` shows **target CPA £45.88** in `campaigns.json`.
  Not set via MCC Manager (no audit entry). Unknown whether it is new (Ads UI / ad-pilot?) or old.
- **[Certain]** Still no "ad-pilot Booked Patient" uploads in 30 days.
- 11–22 Nov: Patients £285.52, 14 conv, **CPA £20.40**, lost 26% IS to budget / 68% to rank;
  Tooth £75.92, 1 conv; PMax £47.90, 1 conv (90% lost to budget). Implant group: 99 impr, £2.04.
- Search terms, 30 days (£604.90 total): **about £160 went on other clinics' names** via BROAD
  `dentist in kingston` (Extraction; still the best keyword: £139.62, 7 conv), `emergency tooth
  extraction near me`, `endodontist`, `gum specialist near me` and `kings dental clinic` (Gum Recession:
  £51.31, 44 clicks, **0 conv**). Banning Dental £51.99 (2 conv) and Dental Beauty £33.50 (3 conv)
  *record* conversions: **[Likely]** people trying to reach those clinics. No enabled keyword conflicts
  with the proposed negatives (150 enabled keywords checked).
- Leads workbook is still dated 21 Oct, so the audit's LEADS-12/13 rely on old leads.

**Lead quality (23 Nov; fresh export of the clinic's leads sheet saved as gitignored
`data\leads-2026-11-23.xlsx`, 521 leads; dates are MM/DD/YYYY text; aggregates only here):**
- **[Certain] Real bookings collapsed while Google's count held up.** Booked / leads: Jan–Jun 14/137
  (10%), Jul–Aug 7/56 (12.5%), Sep 1/32, 1–27 Oct 0/32, 28 Oct–23 Nov 1/27. Since 1 Sep: **2 of 91**.
- **[Certain] Google's "Book appointment new" = an enquiry, not a booking.** 28 Oct–22 Nov: Google 23,
  sheet 25 leads, 1 booked. About £1,010 spent in that period, so roughly £1,000 per booked patient.
- **[Certain] Follow-up is the biggest leak:** never reached (didn't pick up / hung up / dead number)
  Jul–Aug 34%, Sep 66%, Oct 50%, 28 Oct–23 Nov 44%.
- Unqualified (NHS, mistaken/wrong clinic, too far) about 11–15% per period; "booked elsewhere" about 10%.
- **[Certain]** 22–27 Oct (the zero-booking week) still produced 4 sheet leads (2 with gclid), so the
  form worked; the gap was attribution/chance, not a dead form.
- **[Guessing]** Banning/Dental Beauty "conversions" are wrong-clinic leads: the sheet can't tie a lead
  to a search term (click_view gives keyword, not query).
- **Privacy:** the Google Sheet is shared "anyone with the link" and holds patient names, phones and
  notes. Restrict it (asked the user 23 Nov).

**Investigation 23 Nov: why reached leads stopped booking after August** (monthly pulls Jun–Nov in
`data\window\monthly\`; leads export; live `/main-page/`):
1. **[Certain] Spend drifted from specialist to general-dentist searches.** BROAD `dentist in kingston`
   (Extraction): Jun–Aug about £0/month → Sep £50 → Oct £75 → Nov 1–22 £143. Extraction ad group
   £102 (Jun) → £285 (Nov), now the largest. BROAD `endodontist`: about 8 conv/month Jun–Sep → 2 in
   Oct and Nov. Endo is the treatment that books (5 of 7 Jul–Aug bookings).
   **[Likely] mechanism:** since 16 Sep only form fills and calls are biddable, and Maximise
   Conversions buys the cheapest form fills: general, emergency and other-clinic searches.
2. **[Certain] Ads invite price shoppers to a private specialist:** Extraction RSAs say "Cheapest
   Extractions Nearby" and "Affordable Tooth Removal"; Endo ad `760290339572` says "Affordable Root
   Canals". The page then says NHS is not available.
3. **[Certain] The landing page says "We usually reply within 24 hours"** while ads promise
   same-day/emergency appointments, and the clinic calls each lead once (Dr Aryafar, 23 Nov).
4. **[Certain] Correction: offline uploads did work.** "ad-pilot Booked Patient": Jul 1 (£125),
   Aug 3 (£2,845), Sep 1 (£125). They stopped because bookings stopped. About 1/month is far too
   thin to steer bidding, so bidding follows enquiries (£75 each). The 2 Nov endo booking (gclid)
   is not uploaded yet.
5. Ruled out: tracking (Google form count matches the sheet), lead volume (steady about 6/week),
   geo (presence), partners (off), auction position (Patients CPC £1.30–1.68, IS flat).
6. Never answered: the Sep deck's "Did anything change on the phones in September?"

**optimise-11-kings.ps1: applied 23 Nov 19:05 UTC** (user said "Yes, apply"; dry run 27/27 ok first). Verified by
re-pull: 117 negatives (all 25 new present, old `nhs`/"free" set intact), `dentist in kingston` and
`kings dental clinic` PAUSED, budgets unchanged, 27 `applied` audit entries.
**optimise-12-kings.ps1 -KeepOldEndo: applied 23 Nov 19:27 UTC** (user: "apply extraction only"). New
Extraction RSA `832481745820` ENABLED, old `729355289218` + `760290339563` PAUSED, verified by re-pull.
Endo `760290339572` kept on purpose. Next Kings number: 13.


---

## 1. GOAL

**Overall:** keep Kings Dental Specialists' Google Ads (a specialist dental referral practice in
Kingston-upon-Thames, UK; GBP) producing real patient bookings at a sensible cost, without
lowering the total budget. Change things only in small, evidenced, reversible steps.

**This session's three tasks, set by the user on 28 Oct 2026:**
1. Check the migration setup in `docs/handoff/00-START-HERE.md`:
   - fix the git line-endings issue (the git lock file had already been deleted);
   - report which tools are missing (ffmpeg, Python with openpyxl/pandas, LibreOffice, Node).
2. Run `/kings-pull`: a **read-only** pull and audit for Kings Dental, a week after optimise-10
   (applied 21 Oct).
3. Report what changed against `docs/handoff/01-kings-dental-google-ads.md`, **findings first**.
   **Don't change anything yet.**

**"Done" for this session means:**
- the setup is checked;
- the pull and audit are done;
- the findings have been reported to the user;
- the handoff docs are updated;
- the next change script (`optimise-11-kings.ps1`) is *proposed* (not written);
- the blocker (form 32 check) is handed to the user.

Status: **all of that is done.** 23 Nov: re-pulled and verified; see the UPDATE block at the top.

---

## 2. MY INSTRUCTIONS (the user's rules, as given in this chat or in `CLAUDE.md`, which they told me to read)

### Said in this chat
- "Read CLAUDE.md, then docs/handoff/00-START-HERE.md and docs/handoff/06-open-items.md."
- "Check the setup in 00 (the git lock is already deleted): fix the git line-endings issue and
  tell me which tools are missing (ffmpeg, Python with openpyxl/pandas, LibreOffice, Node)."
- "Run /kings-pull: a read-only pull and audit for Kings Dental. It's been a week since
  optimise-10 (21 Oct)."
- "Report what changed against docs/handoff/01-kings-dental-google-ads.md, findings first.
  **Don't change anything yet.**"
- "Run the pull with **-NoHistory**." (So no Supabase snapshot write.)
- On the handoff: write a complete handoff with the 10 sections; save every work file first;
  **do not start new work**; read it back and check it; then show section 10.
- "Since 2 Claude Code is using this folder, **name this one handoff1**." That is why this file
  is `HANDOFF1.md` and not `HANDOFF.md`.

### Standing rules from `CLAUDE.md` that governed this work
- **Behaviour:**
  - act as an advisor, not an assistant;
  - never open by agreeing;
  - lead with the uncomfortable truth;
  - tag claims **[Certain] / [Likely] / [Guessing]**;
  - banned phrases: "Great question", "You're absolutely right", "That makes a lot of sense",
    "Absolutely", "Definitely";
  - disagree with structure ("I disagree because… Here's what I'd do instead… The risk is…");
  - no warm-up; concise; hold your position unless given new information;
  - British spelling for UK client material.
- **Never** send email, SMS or form submissions, or trigger notifications, without asking first.
  On 23 Oct a test sign-up emailed the user and arsalan.farhady@gmail.com, and the user said
  "don't do it again". **This applies directly to the form 32 check: do not submit a test form
  unless the user agrees and names an address.**
- **Secrets never appear in chat, code, commits or files.**
  - That covers `MCC_API_SECRET`, OAuth tokens, the developer token, the Supabase service-role key
    and the WordPress app password.
  - Test with `[bool]$env:MCC_API_SECRET`; never print the value.
- **Google Ads writes:** dry run → user reviews → `-Confirm` → re-pull and verify (`ok=True` is not
  proof). New campaigns and ads are created PAUSED. Never weaken the safety model in `manage.js`.
- Never run Roomvu scripts against Kings Dental, or the reverse.
- Personal data (lead names, phones, emails) stays in gitignored `data\` and never goes into docs
  or commits.
- Clinical content isn't signed off and patient consent for the footage is unconfirmed, so no paid
  traffic to the course.
- Each push to `main` triggers a Netlify deploy (~15 credits). Batch commits and **tell the user
  before pushing.**
- Ask before deleting anything in WordPress or the ad account.
- Working loop: findings before changes. Smallest reversible change first: conversion hygiene →
  negatives → budgets → structure. One script per round (`optimise-NN-kings.ps1`), with a header
  comment, dry run by default, `-Confirm` to apply. **Next Kings number: 11.**
- The user has said **don't decrease the total budget** (Oct 2026). Rebalancing between campaigns
  is fine.

### Note: `CLAUDE.md` changed while this session was idle
- A second block, "CLAUDE.md (MCC Manager repo)", was appended to `CLAUDE.md`, almost certainly
  by the Roomvu session. Its answer-style rule says **"all money in CAD"** and **"no em dashes"**.
  **[Likely]** That rule is meant for the Roomvu account only. Kings Dental money stays in
  **GBP**.
- That block also says the user sets the secret with `$env:MCC_API_SECRET = "..."`. In this session
  the secret was set as a **persistent Windows user environment variable** instead (§8).
- The user's email in the session context changed from marketing@roomvu.com to content@roomvu.com
  (the account switch).

---

## 3. DECISIONS (with reasons, and rejected options)

| # | Decision | Reason | Rejected and why |
|---|---|---|---|
| 1 | Line endings: set `git config --local core.autocrlf true`; didn't commit a normalisation | The system Git config already had `autocrlf=true`; `git status` showed only `.gitignore` as modified, and that is a **real** 12-line change, not CRLF noise. Repo-local config protects against a different Git install | "Commit the normalisation once": nothing to normalise. `.gitattributes`: right long term, but it needs a commit, so it's deferred to checklist step A3 |
| 2 | Pull with `-NoHistory` | Without it, `pull-all.ps1` writes a metrics snapshot to Supabase (`snapshot-metrics`, lines 67–71), so it isn't strictly read-only. The user agreed | Default pull (writes to Supabase) |
| 3 | Don't judge optimise-10 on the 30-day pull | The 30-day window (28 Sep–27 Oct) is mostly before the 13 Oct and 21 Oct changes, so the CPA, partners and geo figures are blended | Reporting 30-day CPAs as "post-change" would mislead |
| 4 | Do an extra dated pull: **14–20 Oct (baseline)** vs **22–27 Oct (post)** | 14–20 Oct matches the snapshot already in `01` §5. 21 Oct is excluded because optimise-10 landed at 15:52 UTC that day (half and half) | Including 21 Oct; using LAST_7_DAYS for the campaign comparison |
| 5 | Treat the audit's NEG-03 ("free missing on Patients") as a **false positive** | Broad `free` was deliberately left off Patients (it would block "dentist pain free"). The four phrase negatives are present | Re-adding broad `free` |
| 6 | **Hold all budget changes** until form 32 is checked | Patients went from 5 form bookings (14–20 Oct) to **0 from 68 clicks** (22–27 Oct), while the other campaigns' forms still recorded. The CPA signal may be broken, and cutting Patients over a tracking fault would be the wrong move | Rebalancing budgets now; cutting Patients; adding to Tooth Replacement now |
| 7 | Propose (not write) `optimise-11-kings.ps1`: competitor and wrong-town negatives, tighten BROAD `dentist in kingston`, no budget moves | Negatives are the smallest reversible step, and they're independent of the tracking question | Writing it without the user's go-ahead (they said don't change anything yet) |
| 8 | Don't submit a test form to diagnose form 32 | Hard rule (23 Oct incident) | Self-testing the form |
| 9 | Save the dated-pull script into the project as `pull-window-kings.ps1` (18 Nov) | The original lived in a temp scratchpad that has since been wiped. Deliverables belong in the folder | Leaving it lost |
| 10 | Name this handoff `HANDOFF1.md` | The user's instruction: two sessions share the folder | `HANDOFF.md` (could collide with the other session) |

---

## 4. DONE (every file created, changed or deleted)

All paths are under `D:\Projects\mcc-manager\`. **Nothing committed, nothing pushed, nothing changed in
Google Ads, WordPress or Supabase.**

### Changed
- `.git\config`: added `[core] autocrlf = true` (repo-local).
- `docs\handoff\00-START-HERE.md`, item A2: added "Done 28 Oct 2026: core.autocrlf=true is set
  (system and repo config); git status now shows only real changes. Add a .gitattributes with
  the docs commit (A3)."
- `docs\handoff\01-kings-dental-google-ads.md` §5:
  - added a "22–27 Oct (after optimise-10, 6 days)" row;
  - added a "Verified 28 Oct 2026" block (settings, negatives, goals, Implant, uploads, the form 32
    suspicion, competitor-term leak);
  - replaced the old "Watch next pull (around 28 Oct)" list with "Watch next pull (about 4 Nov)".
- `docs\handoff\06-open-items.md` §A: replaced the first P1 item ("Re-pull … judge optimise-10")
  with two P1 items:
  - the re-pull result plus the open form 32 check;
  - the proposed optimise-11 contents.

### Created (gitignored, under `data\`; account data, never commit)
- Refreshed by `pull-all.ps1 -NoHistory` (run by the user in their own terminal, 28 Oct 00:17).
  These 19 files were overwritten:
  - `clients`, `campaigns`, `adgroups`, `keywords`, `search-terms`, `ads`, `negatives`, `locations`;
  - `conversion-actions`, `campaign-goals`, `demographics`, `audiences`;
  - `report-campaign`, `report-keyword`, `report-ad`, `report-conversions`, `report-splits`,
    `report-is-keyword`, `audit`.
  All are `data\<name>.json`.
- `data\audit-report.md` and `data\audit-report.json` (regenerated by `ads_audit.py`, 28 Oct
  00:17: 18 findings, 3 HIGH / 10 MEDIUM / 5 LOW).
- `data\window\` (new folder, 28 Oct 01:15) with: `campaign-base.json`, `campaign-post.json`,
  `adgroup-base.json`, `adgroup-post.json`, `ad-post.json`, `conv-base.json`, `conv-post.json`,
  `splits-post.json`, `terms-7d.json`.

### Created (in the project, not gitignored)
- `pull-window-kings.ps1`: the read-only dated-pull script (dates hardcoded 14–20 Oct and 22–27
  Oct; edit them for reuse).
- `HANDOFF1.md`: this file.

### Created then lost
- The original `pull-window.ps1` in the old scratchpad
  (`C:\Users\amirfk\AppData\Local\Temp\claude\D--Projects-mcc-manager\13f9d292-…\scratchpad\`) and
  two page snapshots there, `main-page.html` and `prosthodontist.html`. The scratchpad was wiped.
  The script is restored as `pull-window-kings.ps1`. The HTML snapshots weren't needed.

### Deleted
- Nothing.

---

## 5. IN PROGRESS (where it stopped)

- **Stopped at:** the findings were reported, and the user was asked to check **Forminator → form 32
  → Submissions for 22–27 Oct**. No reply came before the account switch.
- **Half-finished:**
  - `optimise-11-kings.ps1` is **proposed only**: not written, not dry-run.
  - The `.gitattributes` file and the docs commit (checklist step A3) were not done.
- **Possibly broken (unconfirmed):** Patients-Leads-LP01's booking conversion on
  `https://kingstonendodontist.com/main-page/` (Forminator form 32). See §8.
- **Unknown:** anything that happened to the Kings account between 28 Oct and 18 Nov. **[Certain]**
  No Kings script was added in the folder since (no `optimise-11-kings.ps1` exists). Changes made in
  the Ads UI or by ad-pilot can't be seen without a re-pull.

### Findings reported to the user on 28 Oct (the substance of the work)

**Comparison** (`data\window\campaign-*.json`, `conv-*.json`):

| Campaign | 14–20 Oct (7 days) | 22–27 Oct (6 days) |
|---|---|---|
| Patients-Leads-LP01 (budget £25.92) | £170.82 (£24.40/day), 88 clicks: 5 form bookings + 4 calls, CPA £18.98 | £123.61 (**£20.60/day**), 68 clicks: **0 form bookings, 1 call**, CPA £123.61 |
| Tooth Replacement (£6.58) | £34.13 (£4.88/day), 18 clicks, 0 conversions | £49.62 (£8.27/day), 23 clicks, **2 bookings**, CPA £24.81 |
| PMax (£4.20) | £56.80 (£8.11/day), 16 clicks, 0 conversions | £31.23 (£5.21/day), 17 clicks, **1 booking**, CPA £31.23 |
| Total | £261.75, 9 conversions | £204.46 (£34.08/day), 4 conversions |

**Findings:**
1. **[Likely] Patients' booking signal broke around 21 Oct.**
   - 0 form bookings from 68 clicks, against ~5.7% the week before (≈2% chance by luck). The
     duplicate "New patient book appointment" also went from 7 to 0 on Patients.
   - Every Patients ad lands on `/main-page/` (Forminator form **32**). Tooth Replacement ads land
     on `/prosthodontist/` (form **482**), and those bookings still record.
   - Both pages carry the same Google Ads tag `AW-11403493333` and the GTM containers `GTM-M27X346V`
     and `GTM-TKM2NNP4`. Both forms have a `redirect_url` back to their own page. So no difference
     is visible in the page HTML; the cause is in the form-32 trigger, GTM or the form itself.
   - **[Likely]** Smart Bidding then pulled back spend (the underspend).
   - **[Guessing]** It lines up with WordPress course work on that site around 23 Oct.
2. **[Certain] Structure unchanged** (`data\campaigns.json`):
   - budgets 25.92 / 4.20 / 6.58 (total £36.70);
   - Search Partners and Display OFF on both Search campaigns;
   - PRESENCE on all three live campaigns;
   - the ad-pilot test campaign "Kings Dental Practice - Search - Oct 2026 (9a8d51)" is still paused.
3. **[Certain] No MCC Manager writes after 21 Oct 15:52 UTC** (`data\audit.json`). The last 7 entries
   are exactly optimise-10. This log doesn't cover Ads UI or ad-pilot changes.
4. **[Certain] The negatives stuck** (`data\negatives.json`, 92 in total):
   - Patients (39): `nhs` broad; phrase `appointment free`, `free teeth`, `free nhs`,
     `free dentist`; plus `college`, `cheap`, `dental institute`, `free dental`, `for free`,
     `free tooth`, `free treatment`, `free extraction`.
   - Tooth Replacement: 33 negatives, including `free`, `nhs`, `cheap`, `college`.
5. **[Certain] The audit's NEG-03 HIGH is a false positive** (decision 5).
6. **[Certain] Campaign-specific goals still exclude Local-actions noise.**
   - Patients' 30-day 26 conversions = 17 "Book appointment new" + 9 "Calls from ads".
   - Local actions (43 engagements, 24 directions, 8 page views) aren't counted at campaign
     level, even though `report-conversions.json` shows them as account-level primary.
7. **[Certain] The Implant ad group (Tooth Replacement, `197566073417`) serves again:**
   - 22–27 Oct: 51 impressions, £10.99, 3 clicks, 0.5 conversions;
   - 14–20 Oct: 47 impressions, £0.
8. **[Certain] Still no "ad-pilot Booked Patient" (`7685189922`) uploads.** It's absent from the 30-day
   `report-conversions.json`.
9. **[Certain] Endo ads:**
   - `816652128686` is paused (its £58.66 / 42 clicks / 0 conversions in 30 days is from before
     the pause);
   - `760290339572` is still the workhorse: 30 days £114.76, 8 conversions; 22–27 Oct £40.37,
     1 conversion;
   - `823001723959`: 22–27 Oct £13.25, 0 conversions.
10. **[Certain] About £32 of 7-day search-term spend went on competitor names and other towns**
    (`data\window\terms-7d.json`, LAST_7_DAYS = 21–27 Oct, 500 terms, £107.12 in total).
    - Examples: "brightsmile dental care kingston" £6.88; "dental beauty kingston" £6.16 (+£3.23,
      +£1.27); "pearl dental clinic kingston" £6.14; "kingston road dentist" £3.50;
      "my dentist surbiton" £2.71; "cherry dental kingston" £2.47; "sns kingston" £1.96;
      "kings dentist gorton" £2.01; "dentist in wolverhampton" £1.39; "dentures preston" £1.53;
      "bright smile dentist kingston upon thames" £1.30; "kings end dental" £1.28.
    - They're pulled in by these BROAD keywords:
      - `dentist in kingston` (Extraction ad group, about £25 in 7 days, 0 conversions);
      - `gum specialist near me` and `kings dental clinic` (Gum Recession);
      - `endodontist` (Endo).
    - Conflict check against `keywords.json`: **no enabled keyword in an enabled ad group**
      contains these words. The "smile" and "consultation" hits are all in paused ad groups
      (Cosmetic, Implant, Prosthodontist inside Patients).
11. **Impression share** (`data\window\splits-post.json`, 22–27 Oct). Search IS is below 10%
    everywhere (the API floor value is 0.0999):

    | Campaign | Lost to budget | Lost to rank |
    |---|---|---|
    | Patients | 37% | 53% |
    | Tooth Replacement | 45% | 48% |
    | PMax | 86% | 12% |

    Network split: 100% Google Search (PMax: £0.10 on YouTube). Geo: 100% LOCATION_OF_PRESENCE.
12. **Audit summary** (`data\audit-report.md`, 30 days): 3 HIGH, 10 MEDIUM, 5 LOW.
    - LEADS-16: 59% of recent leads never reached (38 of 64, 1 booked).
    - NEG-03: false positive (finding 5).
    - SCALE-06: PMax CPA £78.34 over 30 days, mostly at the old £8.40 budget.
    - The partners (SET-04, 55%) and geo leak (15% area-of-interest) figures are almost entirely
      from before the 13 Oct fixes.
    - Weekend leads book 3.1% vs 6.9% on weekdays. Google counts ~31 lead conversions vs 1 CRM
      booking.

---

## 6. NEXT STEPS (in order)

1. **Re-pull.** The data is from 28 Oct.
   - Check with `[bool]$env:MCC_API_SECRET`. If it's `False`, read the user variable:
     `$env:MCC_API_SECRET = [Environment]::GetEnvironmentVariable('MCC_API_SECRET','User')`.
   - Then run `.\pull-all.ps1 -NoHistory`.
   - Confirm all 19 `data\*.json` files have a fresh timestamp. A failed endpoint leaves the old
     file in place.
   - Then run
     `python ads_audit.py --data data --leads "data\Kings Dental Leads - Leads.xlsx" --currency GBP --out data\audit-report`.
2. **Answer the form 32 question with data**, before any budget change:
   - Pull Patients' "Book appointment new" per week since 14 Oct. Edit the dates in
     `pull-window-kings.ps1` (e.g. weekly windows up to the latest full day) and run it.
   - If Patients' form bookings are still ~0 while clicks continue, the tracking or form is broken.
   - Ask the user to check **Forminator → Forms → form 32 → Submissions** (wp-admin on
     kingstonendodontist.com) for the same dates:
     - submissions exist but Google doesn't count them → a tag or GTM trigger fault;
     - no submissions → the form or page is broken for patients (urgent).
   - **Don't submit a test form** unless the user agrees and names an address.
3. **Check `data\audit.json`** for writes after 21 Oct. Ask the user whether anyone changed the
   account in the Ads UI or through ad-pilot since 28 Oct.
4. **Write `optimise-11-kings.ps1`** (dry run by default; follow the template in
   `HANDOFF - Roomvu Google Ads.md` §9; read `netlify/functions/manage.js` for the action names).
   - Only once the user says go. **Re-check the search terms first:** the term list is from 21–27
     Oct.
   - Proposed contents:
     - Phrase negatives on Patients-Leads-LP01 (`22124766621`): competitor names (`dental beauty`,
       `pearl dental`, `cherry dental`, `brightsmile`, `bright smile`, `sns kingston`,
       `my dentist`, `kingston road dentist` [check first: this may be a real local area search])
       and wrong towns (`gorton`, `wolverhampton`, `preston`; check `kings end`).
     - Consider the same competitor phrases on Tooth Replacement (`24203222393`) if they appear
       there in the fresh terms.
     - Tighten BROAD `dentist in kingston` (Extraction `172946086545`). Either pause it and add it
       back as PHRASE, or add the negatives and watch. Decide from the fresh terms.
     - Before adding any negative, search `data\keywords.json` for **enabled** keywords containing
       it. Remember Google's "remove conflicting negatives" auto-apply (the `nhs` history).
     - **No budget changes** until step 2 is resolved. Never lower the £36.70/day total.
   - Then: user reviews the dry run → `-Confirm` → re-pull → verify in fresh JSON.
5. **Budgets (after step 2):**
   - If Patients' tracking is fine and its CPA holds, keep it.
   - Tooth Replacement lost 45% of impressions to budget at £24.81 CPA (2 bookings, a tiny
     sample). It's a candidate for rebalancing *within* the same total.
   - Judge PMax at £4.20 on 2+ more weeks.
6. **Git housekeeping (ask the user first; it's their commit):**
   - Add `.gitattributes` (e.g. `* text=auto eol=crlf` for `.ps1`/`.md`; binary for media).
   - Then the docs commit from checklist step A3: `CLAUDE.md`, `docs/`, `.claude/`, course `build/`,
     scripts. **No** media, `data\` or credentials. Run `git status` before `git add`.
   - Coordinate with the Roomvu session, which also has uncommitted files.
   - **Pushing deploys to Netlify (~15 credits). Tell the user before pushing.**
7. **Walk the user through the rest of `docs/handoff/06-open-items.md`:**
   - the implant decision (waits on the clinic);
   - offline conversion uploads via ad-pilot;
   - the Ads UI items: auto-apply off, an account-level negative list for PMax;
   - the course blockers;
   - the October deck;
   - the Meta payment failure.
8. **Migration checklist items this session did not touch** (`00-START-HERE.md`):
   - B5: append `docs/handoff/07-user-preferences.md` to `%USERPROFILE%\.claude\CLAUDE.md`;
   - re-sign Claude in Chrome (the "Work" profile) with the new account, which wp-admin access needs;
   - rebuild any recurring checks with Windows Task Scheduler (Cowork scheduled tasks don't migrate);
   - confirm deployed functions match git HEAD (needs the Netlify CLI).

---

## 7. KEY INFO

### Accounts and IDs
| Thing | Value |
|---|---|
| Google Ads MCC | `3174788660` |
| Kings Dental Ads account | `9427798225` (GBP, UK) |
| Roomvu Ads account (other session, don't touch) | `4594075026` (CAD) |
| API base | `https://mcc-manager.netlify.app/.netlify/functions/` (header `x-mcc-token`) |
| Repo | `github.com/amirfk/mcc-manager`, HEAD `a0f7de1` (13 Oct); push to `main` = Netlify deploy |
| Google Ads API version | v26 (Netlify env `GOOGLE_ADS_API_VERSION`) |
| Google Ads tag on both landing pages | `AW-11403493333`; GTM `GTM-M27X346V`, `GTM-TKM2NNP4` |
| Patients landing page | `https://kingstonendodontist.com/main-page/`, Forminator form **32** |
| Tooth Replacement landing page | `https://kingstonendodontist.com/prosthodontist/`, Forminator form **482** |

### Live campaigns (verified 28 Oct)
| Campaign | ID | Budget ID | £/day |
|---|---|---|---|
| Patients-Leads-LP01 (Search) | `22124766621` | `14252314246` | 25.92 |
| Performance Max Kings Dental | `22896785921` | `14835227033` | 4.20 |
| Tooth Replacement - 2026-09 (Search) | `24203222393` | `15835047554` | 6.58 |

### Ad groups and ads
- Patients ad groups:
  - Endo `173619569236`
  - Extraction `172946086545`
  - Gum Recession `172777892319`
- Patients ad groups that are paused: Cosmetic, Crowns, Implant, Prosthodontist.
- Tooth Replacement ad groups:
  - Implant `197566073417` (ad `823032260812`)
  - Prosthodontist `199472333203` (ad `823104469346`)
- Endo ads:
  - `760290339572` (best)
  - `823001723959` (enabled)
  - `816652128686` (paused 21 Oct)
  - `729436520579` (paused)

### Conversion actions
| Action | ID | Notes |
|---|---|---|
| Book appointment new | `7307992712` | primary, £75 |
| New patient book appointment | `7034758458` | secondary duplicate |
| ad-pilot Booked Patient | `7685189922` | upload, no data |

### Commands used
```
[bool]$env:MCC_API_SECRET
$env:MCC_API_SECRET = [Environment]::GetEnvironmentVariable('MCC_API_SECRET','User')
.\pull-all.ps1 -NoHistory
python ads_audit.py --data data --leads "data\Kings Dental Leads - Leads.xlsx" --currency GBP --out data\audit-report
.\pull-window-kings.ps1
git config --local core.autocrlf true
```

### Report endpoints that accept date windows (checked in `netlify/functions/`)
- `report?level=campaign|ad_group|keyword|ad&from=YYYY-MM-DD&to=YYYY-MM-DD` (or `days=7|14|30`)
- `report-conversions?from=&to=&byCampaign=1` (or `during=LAST_30_DAYS`)
- `report-splits?type=all&from=&to=`
- `list-search-terms`: only `days=7|14|30`, **no from/to**

### Reading data files
JSON in `data\` may be UTF-16, so decode with utf-8-sig, then utf-16, then utf-8. The leads workbook
`data\Kings Dental Leads - Leads.xlsx` (sheet "Leads", 961 rows; the file was last modified 21 Oct):
- its `Date|hidden-1` column only parses as a date up to **28 May 2026**, so later dates are stored
  as text;
- the gclid columns are `gclid|hidden-2` and `gclid|hidden-3`;
- it holds **personal data, never paste it**.

### Tools on this PC (28 Oct)
| Tool | Status |
|---|---|
| Node | v22.14.0, `pptxgenjs` present |
| Python | 3.12.10 (scoop), openpyxl present |
| pandas | **missing** |
| ffmpeg | **missing** |
| LibreOffice (`soffice`) and `pdftoppm` | **missing** |
| Netlify CLI | **missing** |
| Supabase CLI | present |
| git | present |

Install commands for the missing ones:
- `pip install pandas`
- `winget install Gyan.FFmpeg`
- `winget install TheDocumentFoundation.LibreOffice`

### Slash commands (`.claude/commands/`)
`/kings-pull`, `/kings-optimise`, `/kings-monthly-report`, `/course-edit`

---

## 8. PROBLEMS

| Problem | Cause | Fix / status |
|---|---|---|
| `[bool]$env:MCC_API_SECRET` was False at the start | The secret wasn't set for Claude's shell | Asked the user |
| After the user said they'd set it, it still wasn't visible in Process, User or Machine scope (variable names checked, never values) | **[Likely]** set only for one terminal session, or the env-var dialog was closed without OK | The user ran `pull-all.ps1 -NoHistory` in their own window instead: all 19 OK |
| The user's first "every line says OK" for `pull-window.ps1` | `data\window\` didn't exist, so the script never ran. **[Likely]** they saw the earlier pull's output | Checked the folder, didn't trust the claim |
| The in-app Terminal panel: running `[Environment]::SetEnvironmentVariable(... Read-Host ...)` crashed PSReadLine ("Oops, something went wrong", `ArgumentOutOfRangeException` in `SetCursorPosition`) | A PSReadLine rendering bug in that panel | The prompt re-appeared, but the user then said "no mcc secret line" |
| Getting the secret saved for good | **[Likely]** the user used the Windows "Edit environment variables for your account" dialog in the end | **Fixed.** After an app restart, the User-scope variable worked, and Claude ran `pull-window.ps1` itself (all 9 OK). If the process copy is ever missing, read it from the User scope (§7) |
| Bash `cd` in tool calls shifted the session's working directory | Tool behaviour | Use absolute paths |
| The scratchpad folder changed between sessions, so `pull-window.ps1` was lost | Temp dir wiped or renamed | Restored as `pull-window-kings.ps1` in the project |
| `ads_audit.py` NEG-03 false positive | It doesn't know broad `free` was deliberately left off Patients | Ignore. Could be fixed in `ads_audit.py` later (it's ad-pilot product code) |
| Leads sheet dates after May are text | The sheet's format | Not solved. Parse text dates if lead counts by week are needed |
| **Still not working / unknown:** Patients form conversion (form 32) | Unknown | §6 step 2 |
| **Still not working:** offline booking uploads to `7685189922` | Never set up in ad-pilot | Open item P2 in 06 |

---

## 9. OPEN QUESTIONS (waiting on the user)

1. **Forminator form 32 submissions for 22–27 Oct** (and since): did leads arrive? This decides
   between a tracking fault and a broken form.
2. Did anyone change the Kings account in the Ads UI or through ad-pilot after 28 Oct?
3. Go-ahead to write `optimise-11-kings.ps1` (negatives only, dry run)?
4. Should `kingston road dentist` and `kings end dental` be negatives? They may be genuine local
   searches; the user knows the area better.
5. Commit and `.gitattributes`: when, and should it be coordinated with the Roomvu session's
   uncommitted files?
6. Install the missing tools (pandas, ffmpeg, LibreOffice, Netlify CLI)?
7. Still open from `06-open-items.md`:
   - the implant answer from the clinic;
   - the Meta payment failure (21 Oct);
   - deleting Forminator test entry #834;
   - Dr Aryafar's sign-off on the course and patient consent.

---

## 10. GAPS (what this session does not know or remember clearly)

1. **28 Oct to 18 Nov is a blank.** This session did nothing in those three weeks. It doesn't know
   whether the user checked form 32, whether the account changed, or what the other (Roomvu)
   session did beyond the file names it left.
2. **How the secret finally got saved.** I inferred the Windows dialog (the user said "no mcc
   secret line", and then the variable worked after a restart). I didn't see it happen.
3. **What the user actually ran when they first reported "every line says OK"** for the dated
   pull. I only know it didn't produce the files.
4. **I never read** these files; I relied on `CLAUDE.md`, 00, 01 and 06:
   - `docs/handoff/02-…` to `05-…` and `07-user-preferences.md`;
   - `README.md`, `HANDOFF - Roomvu Google Ads.md` §9 (the script template);
   - `netlify/functions/manage.js`;
   - most of `ads_audit.py`.
   Their contents aren't reflected here beyond what 00, 01 and 06 summarise.
5. **The cause of the Patients conversion drop is unproven.** I didn't inspect GTM triggers,
   Forminator settings or the WordPress change history. The "course work on 23 Oct" link is a
   guess.
6. **`data\latest-report.json` (24 Oct 00:19)**: I noticed it but don't know which session or
   script wrote it.
7. **Whether the deployed Netlify functions match git HEAD `a0f7de1`** (open item P3) was not
   checked. The Netlify CLI is missing.
8. **The leads sheet** was last modified 21 Oct, so no lead counts were checked for 22–27 Oct.
   The audit's LEADS findings rely on that older file.
9. **Exact timestamps:** the pulls are known to the minute (28 Oct 00:17 and 01:15, local time).
   The exact times of the user's messages are not recorded.
