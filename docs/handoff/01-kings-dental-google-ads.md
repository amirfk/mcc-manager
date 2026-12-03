# 01: Kings Dental Specialists: Google Ads state and history

Account `9427798225` · GBP · UK · under MCC `3174788660`.
State below was **last verified 21 Oct 2026** (pull + optimise-10 applied). Re-pull before
acting: `/kings-pull`, or `.\pull-all.ps1` (defaults to this account, output `data\`).

## 1. Live structure (after optimise-10, 21 Oct 2026)

| Campaign | ID | Budget ID | £/day | Settings |
|---|---|---|---|---|
| Patients-Leads-LP01 (Search) | `22124766621` | `14252314246` | **25.92** | Search Partners OFF, Display OFF, location PRESENCE |
| Performance Max Kings Dental | `22896785921` | `14835227033` | **4.20** | PRESENCE (partners/display not applicable) |
| Tooth Replacement - 2026-09 (Search) | `24203222393` | `15835047554` | **6.58** (~£200/mo) | Partners OFF, PRESENCE, 33 negatives |
| **Total** | | | **36.70** (~£1,115/mo) | |

The user has said **don't decrease the total budget** (Oct 2026). Rebalancing between
campaigns is fine.

Paused (leave unless asked): Demand Gen 2025-07-18, Demand Gen 2025-09-29,
Dentists-Leads-LP02 (£10/day, dentist-referral leads), Kingston Root Canal Experts
(old PMax), and **"Kings Dental Practice - Search - Oct 2026 (9a8d51)"** (£1/day,
partners off). **[Certain]** That last one is **ad-pilot's test campaign, paused on
purpose, and it stays** (per the ad-pilot check-up task of 22 Oct). Don't enable or remove it.

### Ad groups and ads that matter
- **Endo** ad group `173619569236` (Patients campaign), the best performer:
  - ad `760290339572`: best, about £11.26 CPA. Keep.
  - ad `823001723959`: enabled (Sep RSA, headline "Skip the Extraction").
  - ad `816652128686`: paused 21 Oct (49 clicks, 0 conversions).
  - ad `729436520579`: paused earlier.
- **Tooth Replacement**:
  - Prosthodontist `199472333203` (ad `823104469346`)
  - Implant `197566073417` (ad `823032260812`). Both RSAs go to
    `https://kingstonendodontist.com/prosthodontist/`. **The Implant group had not spent
    since 14 Oct.**
- Old Prosthodontist/Implant ad groups inside Patients-Leads-LP01 were paused on 1 Sep,
  which retired about 100 junk keywords.
- Crowns / cosmetic ad groups are paused. The user asked about them in Sep; they were
  left paused deliberately (no evidence they pay).

## 2. Conversions (the bidding signal)

| Action | ID | Role |
|---|---|---|
| Book appointment new (WEBPAGE, category SUBSCRIBE_PAID) | `7307992712` | **Primary**, fixed value **£75** (cut from £350 on 1 Sep: honest value) |
| New patient book appointment | `7034758458` | Secondary (was a £0 duplicate, 23% of Aug "conversions") |
| ad-pilot Booked Patient (UPLOAD_CLICKS, PURCHASE) | `7685189922` | Primary, offline upload of real bookings via ad-pilot. **No uploads in the last 30 days as of 21 Oct.** |
| Calls from ads `6694689531`, Clicks to call `7507254420`, Contact Us (GA4) `6687189790`, Submit lead form - Dentists `7030702522`, main-dentist book `7034479135` | | primary on account level |
| Local actions - Directions / Menu views / Other engagements / Website visits | `6687204633` / `7568918079` / `7508377323` / `7509273562` | GOOGLE_HOSTED, **read-only over the API** |

- Aug 2026 measurement: Google counted **197 "conversions" in a month with 5 real
  bookings**. 55% were Local-actions noise and 23% the duplicate. Fixes:
  - optimise-6 demoted what the API allows.
  - optimise-7 used `set_campaign_conversion_goal` to make the junk *categories*
    (ENGAGEMENT, GET_DIRECTIONS, PAGE_VIEW … GOOGLE_HOSTED) **non-biddable on each live
    campaign**. Verified.
- Consequence: those campaigns now use **campaign-specific goals**, so later
  account-level goal changes don't reach them.
- Open gap: real bookings with a gclid exist but aren't uploaded. One September endo
  consultation is the example: £125, 15 Sep, gclid captured; name in
  `data\September revenue.md`. Upload goes through **ad-pilot**, not MCC Manager.

## 3. Negatives and keyword hygiene

- `nhs` on Patients was "added" three times and kept vanishing. Cause: the account bid on
  its own NHS keywords ("periodontist nhs", "implants on nhs" …) and Google stripped the
  conflicting negative.
  - Fix (13 Oct): paused 8 own keywords (nhs / free / cheap), re-added `nhs`, verified it
    stuck.
  - Before adding any negative, search `keywords.json` for enabled keywords containing it.
- Broad `free` is deliberately **not** on Patients (it would block "dentist pain free").
  Phrase negatives instead: "appointment free", "free teeth", "free nhs", "free dentist"
  (21 Oct).
- Patients also has: research, trial(s), college, dental institute (King's College
  confusion: 6 leads, 0 booked), plus the 1 Sep NHS/free/cheap set and wrong-clinic towns
  (southall, greenford, camberwell, portsmouth, newbury, darwen), register, 111, "how to".
- Tooth Replacement has 33 negatives: funded-implant seekers (nhs, free, cheap,
  disabled, grant(s), government, funding, charity, eligibility, benefits, pensioner,
  research, trial(s), study, clinical, university, college, hospital, exempt, 111,
  register, low cost, help with, how to, over 60(s), dental school, dental hospital).
- PMax can't take campaign negatives through the harness. An account-level negative list
  is needed in the UI. Low priority (leak was about £0).

## 4. Settings lessons specific to this account
- Search Partners took **98%** of Tooth Replacement's September spend at a third of
  Google's conversion rate, so partners are now OFF everywhere. `create_campaign`
  defaults to partners off and PRESENCE.
- 29% of September spend came from people outside the target area (CPA £26.63 vs £16.12);
  18 leads said "too far", 0 booked. All three campaigns are now **PRESENCE**.
  Post-change week (14–20 Oct): 100% of spend in area.
- Geo: radius around Kingston via `set_geo_radius` (Jul). Proximity and location
  criteria can't coexist.

## 5. Performance snapshot

| Period | Note |
|---|---|
| Sep 2026 | Patients CPA £13.55, losing 32% of impressions to budget. PMax CPA about £85 on the clean signal (3 bookings / £256 in 30 days). Tooth: 98% of spend on partners |
| 14–20 Oct (post-changes) | Patients £24.40/day at **£18.98 CPA**; PMax 0 conversions (£56.80), so it was halved on 21 Oct; Tooth Replacement 0 conversions |
| 22–27 Oct (after optimise-10, 6 days) | Patients spent only **£20.60/day** of £25.92, with **1 conversion (a call), 0 form bookings** (vs 5 form bookings the week before, 68 clicks); Tooth Replacement £8.27/day, 2 bookings (£24.81 CPA); PMax £5.21/day, 1 booking (£31.23). Total £34.08/day. 100% Google Search, 100% presence. |

Verified 28 Oct 2026 (`data\` 30-day pull + `data\window\` dated pulls):
- **[Certain]** Budgets, partners/display OFF, PRESENCE ×3 unchanged; no MCC Manager writes since 21 Oct 15:52.
- **[Certain]** `nhs` and all four phrase "free" negatives present on Patients; Tooth's 33 negatives present.
  The audit's NEG-03 ("free missing") is a false positive: broad `free` is deliberately absent.
- **[Certain]** Campaign-specific goals still hold: Local actions don't count in campaign conversions.
- **[Certain]** Implant ad group serves again: 51 impressions, £10.99, 0.5 conv (22–27 Oct).
- **[Certain]** Still **no** "ad-pilot Booked Patient" uploads (absent from 30-day report-conversions).
- **[Likely]** Patients' form conversion stopped firing or the form stopped producing leads after 21 Oct:
  0 of 68 clicks vs ~5.7% the week before (≈2% chance by luck). Every Patients ad lands on
  `/main-page/` (Forminator form 32); Tooth/PMax bookings still record. Both pages carry the
  same AW-11403493333 and GTM tags. **Check Forminator form 32 submissions 22–27 Oct before
  any budget change.**
- **[Certain]** About £32 of 7-day search-term spend went on competitor names and other towns via BROAD
  `dentist in kingston` (Extraction), `gum specialist near me` and `kings dental clinic` (Gum
  Recession): dental beauty, pearl dental, cherry dental, brightsmile, sns, my dentist surbiton,
  gorton, wolverhampton, preston. None conflict with enabled keywords.

| Period (pulled 23 Nov 2026) | Note |
|---|---|
| Weekly, Patients "Book appointment new" | 14–20 Oct 5 · 21–27 Oct 1 · 28 Oct–3 Nov 7 · 4–10 Nov 6 · 11–17 Nov 4 · 18–22 Nov 3 (5 days). Clicks 88/88/137/141/132/79 |
| 11–22 Nov | Patients £285.52, 14 conv, CPA £20.40, lost 26% to budget / 68% to rank; Tooth £75.92, 1 conv; PMax £47.90, 1 conv. Total about £37/day 11–17 Nov |

Verified 23 Nov 2026 (`data\` 30-day pull 15:18 UTC + `data\window\` weekly pulls):
- **[Certain]** Form 32 recovered: Patients form bookings resumed 28 Oct. The 22–27 Oct zero was a
  one-week gap. Budget work is no longer blocked by it.
- **[Certain]** No MCC Manager writes since 21 Oct 15:52 UTC. Budgets, partners/display, PRESENCE,
  92 negatives all unchanged.
- **[Certain]** PMax shows target CPA £45.88. Not set via MCC Manager; origin unknown (ask user).
- **[Certain]** No ad-pilot Booked Patient uploads since Sep. Correction: Jul 1, Aug 3, Sep 1 were uploaded (monthly pulls); they stopped because bookings stopped.
- **[Certain]** About £160 of £605 30-day search-term spend went on other clinics' names. Biggest:
  Banning Dental £51.99 (2 conv), Dental Beauty £33.50 (3 conv), Kings End £8.74, Damira £8.66,
  Pearl Dental £8.13. BROAD `kings dental clinic` (Gum Recession, criterion `324204983735`): £51.31,
  44 clicks, 0 conv in 30 days.

**Proposed `optimise-11-kings.ps1` (23 Nov, not written):**
- A. PHRASE negatives on Patients `22124766621`, 0-conversion clinics: `pearl dental`, `pearl dentist`,
  `brightsmile`, `bright smile`, `aura dental`, `fabulous smile`, `dhiman`, `sage dental`,
  `triangle dental`, `manor road dental`, `dental suite`, `a&e dental`, `kingsend`, `love teeth`,
  `courtyard dental`, `my dentist`, `cherry dental`, `sns kingston`.
- B. Behind a `-IncludeConverting` switch: `banning`, `dental beauty`, `damira`, `knights hill`
  (they record conversions; **[Likely]** wrong-clinic leads; check the leads sheet first).
- C. Pause BROAD `kings dental clinic` (Gum Recession `172777892319` / `324204983735`).
- D. Wrong towns: `preston` (Tooth `24203222393`), `bournemouth` (Patients). Gorton/Wolverhampton no
  longer appear. Nearby towns (Surbiton, Twickenham, Hampton, Hounslow) stay.
- E. (added after the 23 Nov investigation) Pause BROAD `dentist in kingston` (Extraction
  `172946086545` / `305218129138`): general-dentist intent, grew from £0 to £143/month since Sep while
  bookings collapsed. Its "conversions" are enquiries, not bookings. B moves to default-on for the same reason.
- No budget changes. Patients may underspend after E; the budget stays (user rule), so watch spend.
- Next round (optimise-12): replace the "Cheapest/Affordable" Extraction and Endo RSAs (create new
  RSA, then pause old; the harness can't edit ad text).

Watch next pull (about 7 Dec): competitor-term spend after optimise-11; PMax tCPA origin and spend;
Endo ad `823001723959` (30 days: 37 clicks, £55.66, 0 conv).

## 6. Change log (all via MCC Manager scripts; Supabase `audit_log` has every write)

| Date | Script | What |
|---|---|---|
| 11 Jul | `optimise-batch.ps1` | Valued the booking conversion; paused the money-pit keyword |
| 11 Jul | `apply-prosthodontist.ps1`, `go-live-prosthodontist.ps1` | Prosthodontist ad group in Patients → /prosthodontist/ page; leak-fix negatives |
| 11 Jul | `set-geo.ps1` | Radius around Kingston |
| 12 Jul | `boost-endo.ps1` | High-intent root-canal keywords + new RSA in Endo |
| 31 Jul | `optimise-2.ps1` | Budgets +20%; Prosthodontist + Endo phrase keywords; second Prosth RSA |
| 1 Sep | `optimise-3.ps1` + `-finish` | "Book appointment new" value £350 → £75 (honest value); weak Endo ad paused; new Endo RSA created and enabled |
| 1 Sep | `optimise-4-negatives.ps1`, `optimise-5-negatives2.ps1` | NHS/free/cheap + wrong-clinic/geo/DIY negatives |
| 1 Sep | `build-restorative-campaign.ps1`, `fix-adset-urls.ps1` | New Tooth Replacement campaign (£6.58/day); RSAs repointed to /prosthodontist/; old groups paused. The user enabled it manually |
| 16 Sep | `optimise-6-goals.ps1`, `optimise-7-campaign-goals.ps1` | Conversion hygiene (see §2) |
| 13 Oct | `optimise-8-budget.ps1` | Patients 15.60 → 21.72 (+20% total, user request "spend it wise") |
| 13 Oct | `optimise-9-kings.ps1` | Paused 8 self-defeating keywords; `nhs` re-added; 6 research/college negatives; 33 Tooth negatives; partners OFF; PRESENCE ×3. Display turned off for Patients separately |
| 21 Oct | `optimise-10-kings.ps1` | Patients 21.72 → 25.92, PMax 8.40 → 4.20 (total unchanged); paused Endo ad `816652128686`; 4 phrase "free" negatives |
| 23 Nov | `optimise-11-kings.ps1` | 23 other-clinic PHRASE negatives on Patients (incl. banning, dental beauty); `bournemouth` (Patients), `preston` (Tooth); paused BROAD `kings dental clinic` (Gum Recession) and BROAD `dentist in kingston` (Extraction). Applied 19:05 UTC; verified by re-pull (117 negatives, both keywords PAUSED, 27 audit entries). No budget changes |
| 23 Nov | `optimise-12-kings.ps1 -KeepOldEndo` | Extraction: new RSA `832481745820` ("Specialist Tooth Extraction", private clinic, 0% finance, "ask whether your tooth can be saved") ENABLED; old "Cheapest/Affordable" RSAs `729355289218` + `760290339563` PAUSED. Endo `760290339572` deliberately kept (best ad; revisit later). Applied 19:27 UTC; verified by re-pull |
| 2 Dec | `optimise-13-kings.ps1 -RestoreGeneral` | After 3 lead-free days (cause: E of optimise-11 cut Extraction traffic by two-thirds): PHRASE negatives `sns dental`, `lavender dental`, `fab smile`, `orthodontist` on Patients; **re-enabled** BROAD `dentist in kingston` (user chose this over waiting to 7 Dec). Applied 3 Dec 01:02 UTC; verified (121 negatives, keyword ENABLED) |

## 7. Things to check in the Google Ads UI (not possible via the harness)
- **Recommendations → auto-apply:** make sure "remove conflicting negative keywords" and
  similar auto-applies are OFF.
- Account-level negative list for PMax (nhs / free / cheap).
- API version: Netlify env `GOOGLE_ADS_API_VERSION` is now **v26** (pull files say
  `"version":"v26"`). On 20 Oct three endpoints failed on v26 (`diag-v26.ps1`). The 21 Oct
  pull succeeded on all of them. **[Likely]** fixed by the Roomvu chat.
  - The `.netlify/` folder dated 23 Oct suggests a CLI deploy from this PC, so **deployed
    code may differ from git HEAD `a0f7de1`**. Verify before editing functions.
