# 04: MCC Manager tool and infrastructure

The full reference already exists. Don't duplicate it, read it:
- `README.md`: every endpoint and every `manage` action with examples.
- `HANDOFF - Roomvu Google Ads.md` §3–§6, §9–§13: architecture, safety model, env vars,
  read/write reference, script template, lessons 1–27, security.
- `PRODUCT-SPEC - AI Google Ads Manager.md`: how this is meant to become a per-account
  agent product ("ad pilot").

## Summary
- Netlify Functions (Node, plain fetch) at `https://mcc-manager.netlify.app/.netlify/functions/<name>`.
  Google Ads REST (**env `GOOGLE_ADS_API_VERSION` = v26 now**; code default v22). Every
  call needs header `x-mcc-token: $env:MCC_API_SECRET`.
- `manage` (POST) = all writes. Dry run unless `"confirm": true`; MCC guardrail; reads the
  current value first; audits to Supabase `audit_log`; creates PAUSED.
- Supabase tables: `audit_log`, `metrics_daily` (+ customer_id column, migrated by the
  Roomvu chat). Daily `scheduled-snapshot` at 06:00 UTC for `SNAPSHOT_CUSTOMER_IDS`.
- Repo `github.com/amirfk/mcc-manager`; push to `main` deploys (~15 credits). HEAD
  `a0f7de1` (13 Oct).

## Added in the last month (all documented in README)
- Reads:
  - `report-conversions`: performance by conversion action, `all_conversions`,
    `byCampaign=1`, primary flag joined
  - `report-splits?type=all|impression_share|device|network|geo|auction_insights`:
    impression share with a plain-language diagnosis; auction insights returns
    `available:false` (METRIC_ACCESS_DENIED for this developer token)
  - `list-campaigns` now returns `search_partners`, `display_network`, `location_option`
- Writes:
  - `set_conversion_primary`
  - `set_campaign_conversion_goal` (resource
    `customers/{cid}/campaignConversionGoals/{campaignId}~{CATEGORY}~{ORIGIN}`, field
    `biddable`)
  - `set_campaign_network` (SEARCH campaigns: `searchPartners`, `display` flags)
  - `set_geo_target_type` (PRESENCE / PRESENCE_OR_INTEREST)
  - `create_campaign` defaults: partners OFF, PRESENCE

## Everyday commands (PowerShell, from the repo root)
```powershell
$env:MCC_API_SECRET = "<user types it; never in chat or files>"
.\pull-all.ps1                                            # Kings Dental → data\
.\pull-all.ps1 -CustomerId 4594075026 -OutDir data\roomvu # Roomvu
python ads_audit.py --data data --leads "data\Kings Dental Leads - Leads.xlsx" --currency GBP --out data\audit-report
.\optimise-NN-kings.ps1            # dry run
.\optimise-NN-kings.ps1 -Confirm   # apply, then re-pull and verify
```
- `pull-all.ps1` params: `-OutDir` (default `data`), `-NoHistory`, `-CustomerId`.
  It also pulls `report-conversions`, `report-splits type=all days=30`, and
  `report-is-keyword`.
- Exact-window reports for decks: `report?level=campaign&from=2026-09-01&to=2026-09-30`
  (also `during=LAST_MONTH`).
- `ads_audit.py` is deterministic and read-only. Check areas: CONV, NEG, SET, SCALE, ADS,
  TERMS, SPLIT, LEADS. It recognises already-fixed settings ("[already fixed -
  historical]").
  - Known false alarm: it flags the missing broad `free` negative, which is deliberate
    (see 01 §3).

## Secrets: where they live and the move to Supabase
- Netlify env: `GOOGLE_ADS_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`,
  `GOOGLE_OAUTH_REFRESH_TOKEN`, `GOOGLE_ADS_DEVELOPER_TOKEN`,
  `GOOGLE_ADS_LOGIN_CUSTOMER_ID` (3174788660), `GOOGLE_ADS_API_VERSION`, `SUPABASE_URL`,
  `SUPABASE_SERVICE_ROLE_KEY`, `MCC_API_SECRET`, `SNAPSHOT_CUSTOMER_IDS`.
- Env changes need a **redeploy** to take effect.
- On 21 Oct the user asked for commands to copy the Google Ads secrets into Supabase
  project **`ckrikahedhstusmyfwpw`** (for ad-pilot). The method given: `netlify env:list`
  (or `env:get`) → write a temp env file → `supabase secrets set --env-file <file>
  --project-ref ckrikahedhstusmyfwpw` → delete the temp file. Whether it was run is unknown.
- The Netlify account is [Likely] arsalan.farhady@gmail.com, with the site linked to the
  GitHub repo `amirfk/mcc-manager`.
- `.netlify/state.json` (siteId `0adc97e2-…`) appeared on 23 Oct. Someone linked or
  deployed with the Netlify CLI from this PC, so deployed code may not equal git HEAD.

## Other workstreams sharing this folder
- **Roomvu Google Ads** (4594075026): its own handoff, scripts `optimise-roomvu-01…04.ps1`,
  data `data\roomvu\`, decks in `data\roomvu\*.pptx`. Run by a different chat; current
  state is not known to this handoff. Read its scripts' headers first.
- **ad-pilot** (the "AI Ads Manager" in the Launch Nation app): its own repo at
  **`D:\Projects\ad-pilot`**, local dev at `http://localhost:8080/ads-manager`, with a
  Supabase `ads-manager` function that runs a daily check-up per client. It owns the Kings
  **lead inbox** and the offline-conversion action "ad-pilot Booked Patient" `7685189922`.
  - On 21 Oct its lead inbox was updated from the practice's call sheet: 62 leads moved
    from "New" to real results, and the Sep endo consult was marked booked at £125.
  - It also owns the paused test campaign "Kings Dental Practice - Search - Oct 2026
    (9a8d51)".
  - Not part of this folder. Coordinate with whoever runs it. Docs here:
    `AD-PILOT-Google-Ads-Handoff.md`, `PRODUCT-SPEC`.
- **Codex** (another AI agent) has worked in this folder: `data\connect-wordpress.ps1`,
  course `wordpress-*.html`, edits to `COURSE NOTES.md`. Coordinate; don't overwrite.
