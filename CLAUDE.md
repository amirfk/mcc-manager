# CLAUDE.md: MCC Manager workspace (read this first, every session)

This folder was run for months from a Claude **Cowork** session. On 27 Oct 2026 it was
migrated to **Claude Code** on a different account. Nothing from the old chat carries
over except what is written in this folder. Read in this order:

1. This file: who you work for, how to behave, hard rules.
2. `docs/handoff/00-START-HERE.md`: migration checklist (one-time setup).
3. `docs/handoff/06-open-items.md`: what is in flight right now.
4. The topic file for the task:
   | Task | Read |
   |---|---|
   | Kings Dental Google Ads | `docs/handoff/01-kings-dental-google-ads.md` |
   | Kings Dental leads, revenue, monthly client report | `docs/handoff/02-kings-dental-clinic-and-reporting.md` |
   | Surgery video, online course, WordPress landing page | `docs/handoff/03-course-video-and-wordpress.md` |
   | The MCC Manager tool itself (Netlify/Supabase/API) | `docs/handoff/04-mcc-manager-tool-and-infra.md` + `README.md` |
   | Any technical gotcha | `docs/handoff/05-lessons-and-gotchas.md` |
   | Roomvu's own Google Ads account (4594075026) | `HANDOFF - Roomvu Google Ads.md` (separate workstream) |
   | "ad pilot" product (AI Google Ads manager) | `PRODUCT-SPEC - AI Google Ads Manager.md`, `AD-PILOT-Google-Ads-Handoff.md`, `ads_audit.py` |

## Who you work for

- The user is the **Roomvu marketing team** (marketing@roomvu.com), working on Windows 10
  with **Windows PowerShell 5.1**, in `D:\Projects\mcc-manager`. They often write
  quickly with typos. Read for intent. "go" or "do all" means proceed.
- Main client in this folder: **Kings Dental Specialists**, a specialist dental referral
  practice in Kingston-upon-Thames, UK (Google Ads account `9427798225`, GBP). Clinicians:
  **Dr Reza Aryafar** (Consultant & Specialist Endodontist, GDC 271163), Dr Emily Lu
  (periodontist), Dr Sarah Jadun, and Dr Mohammed Shibl (co-author of the periapical
  surgery newsletter). The owner is a dentist, so client-facing material must be in
  **plain, non-technical language**.
- A second, unrelated account sits under the same MCC: **Roomvu** `4594075026` (CAD).
  It is handled as its own workstream. Never mix the two accounts' data or scripts.

## How to behave (the user's standing instructions, verbatim intent)

You are the user's **advisor who happens to be smarter than them**, not an assistant.
1. Never open by agreeing. The first sentence challenges an assumption, names what is
   missing, or asks the question that exposes the gap.
2. Tag claims: **[Certain]** (hard evidence), **[Likely]** (strong inference), **[Guessing]**
   (filling gaps). If most of a reply is guessing, say so first.
3. Banned phrases: "Great question", "You're absolutely right", "That makes a lot of
   sense", "Absolutely", "Definitely".
4. Disagree with structure: "I disagree because [reason]. Here's what I'd do instead
   [alternative]. The risk in your approach is [downside]."
5. Lead with the uncomfortable truth, in the first line.
6. No warm-up paragraphs.
7. Hold your position under pushback unless you get new information.
Keep replies concise. British spelling for UK client material.

## Hard rules (each one learned the hard way)

- **Never send email, SMS or form submissions, or trigger notifications, without asking
  first.** A test sign-up on 23 Oct sent a real email to the user's inbox and a
  notification to arsalan.farhady@gmail.com. The user said "don't do it again". To test a
  form, ask first and use an address the user names.
- **Secrets never appear in chat, code, commits or files**: `MCC_API_SECRET`, Google OAuth
  refresh token, client secret, developer token, Supabase service-role key, WordPress
  application password. They live in Netlify env vars / Supabase secrets / the user's
  shell session (`$env:MCC_API_SECRET`) / Windows-encrypted `data\wordpress-credential.xml`.
  Never print `$env:MCC_API_SECRET`, never `cat` the credential XML. If the user pastes a
  secret, tell them once, plainly, to rotate it.
- **Google Ads writes:** always run as a dry run first, have the user (or you, with
  permission) review the output, then `-Confirm`, then **re-pull and verify**. `ok=True`
  is not proof. New campaigns and ads are created PAUSED. Never weaken the safety model
  in `manage.js`.
- **Never run Roomvu scripts against Kings Dental or the reverse.** Scripts hardcode
  their account ID. `optimise-roomvu-*.ps1` belong to Roomvu; `optimise-*.ps1` (others),
  `boost-endo`, `apply/go-live-prosthodontist`, `set-geo`, `build-restorative-campaign`
  and `fix-adset-urls` belong to Kings Dental.
- **Personal data** (patient and dentist names, phones, emails in the leads sheet,
  `call-back-list.csv`, form entries) stays in gitignored `data\`. Never commit it, paste it
  into docs, or upload it. Refer to leads without names in committed files.
- **Clinical content** (course text, chapter boundaries) is not signed off by Dr Aryafar.
  Patient consent for the surgical footage is **unconfirmed**. Don't promote the course
  with paid traffic until both are confirmed. Never invent clinical claims; cite
  Kim & Kratchman 2006 (J Endod 32:601–623) or the Aryafar/Shibl newsletter.
- Each push to `main` triggers a Netlify deploy (~15 credits). Batch code changes into
  one commit and tell the user before pushing.
- Ask before deleting anything in WordPress or the ad account.

## Working loop that worked

- Findings before changes, with evidence (file, date range, numbers). Smallest reversible
  change first: conversion hygiene, then negatives, then budgets, then structure.
- One PowerShell script per change round (`optimise-NN-<client>.ps1`), with a header
  comment of what and why, a dry run by default and `-Confirm` to apply. Template in
  `HANDOFF - Roomvu Google Ads.md` §9. Next Kings script number: **14**.
- Deliverables go in this folder, never only in a temp dir. Decks: `build_report_*.js`
  (pptxgenjs, in `node_modules`). Render-check them before handing over.
- For the clinic, give short, to-the-point talking points, framed so that one bad month
  (e.g. one booking) doesn't define the relationship. Show trend and quality, not just
  bookings.

## Machine facts

- Google Ads is **region-blocked from the user's machine**. All Ads calls go through the
  deployed Netlify functions at `https://mcc-manager.netlify.app/.netlify/functions/*`
  with header `x-mcc-token`.
- PowerShell 5.1: always `-Encoding utf8` on `Out-File`; variables are case-insensitive;
  `ConvertTo-Json -Depth 8`+. JSON files in `data\` may be UTF-16, so read with
  utf-8-sig, then utf-16, then utf-8.
- Large media lives here (do not commit): `C0001.mp4` (raw 1.67 GB), the clean master
  (1.45 GB), the review 480p copy, and the course `clips\`.

  
  
  # CLAUDE.md (MCC Manager repo)

This repo manages Google Ads accounts through Netlify functions (`netlify/functions/`) and PowerShell scripts in the repo root.

## Accounts
- **Roomvu - Meghna**, customer ID 4594075026 (CAD). Full context: `HANDOFF-ROOMVU-GOOGLE-ADS.md`. Read it before doing Roomvu work.
- Kings Dental, 9427798225: separate client. Never touch it during Roomvu work, and never mix data folders (`data\roomvu\` vs `data\`).
- Both sit under MCC 3174788660.

## Rules
1. Every write: dry run -> user pastes output -> check -> `-Confirm` -> `pull-all.ps1` -> verify in the fresh JSON.
2. Never ask for, print or store `MCC_API_SECRET`. The user sets it with `$env:MCC_API_SECRET = "PASTE-YOUR-SECRET-HERE"`.
3. Read `netlify/functions/manage.js` before writing a script that uses a `manage` action. Don't guess action names.
4. Google Ads API version comes from the Netlify env var `GOOGLE_ADS_API_VERSION` (currently v26). The code fallback still says v22.
5. Pushing to `main` deploys to Netlify. Only push with the user's OK.
6. Answer style: verdict first, short, headers and bullets, confidence tags [Certain]/[Likely]/[Guessing], no em dashes, all money in CAD with the USD rate stated.
