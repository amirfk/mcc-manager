# 00: Migration checklist (Cowork to Claude Code, new account)

Written 27 Oct 2026 by the outgoing Cowork session. Do these once, in order.

## A. Fix the folder first

1. ~~Delete `.git\index.lock`~~. **Done by the user, 27 Oct 2026.** If git ever says
   "index.lock exists" again, no other git process is running, and the file is 0 bytes,
   it is safe to delete.
2. `git status` shows every tracked file as modified. **[Certain]** This is CRLF/LF line
   endings only: `git diff --ignore-cr-at-eol` is empty. HEAD = origin/main =
   `a0f7de1` (13 Oct 2026). Either commit the normalisation once or run
   `git config core.autocrlf true`. Don't mistake it for real changes.
   **Done 28 Oct 2026:** `core.autocrlf=true` is set (system and repo config); `git status`
   now shows only real changes. Add a `.gitattributes` with the docs commit (A3).
3. Commit the docs (`CLAUDE.md`, `docs/`, `.claude/`, course `build/`) **without** the
   media and personal data. `.gitignore` now excludes `*.mp4`, `*.pptx`, the course
   `clips/`, `data/` and the WordPress credential. Check with `git status` before
   `git add`.

## B. Make the new account feel at home

4. Open Claude Code **in this folder** (`cd D:\Projects\mcc-manager; claude`) so
   `CLAUDE.md` loads automatically.
5. Optional but recommended: copy the user's personal style rules into your user-level
   memory so they apply in every project:
   `docs/handoff/07-user-preferences.md` → `%USERPROFILE%\.claude\CLAUDE.md` (append).
6. Project slash commands live in `.claude/commands/`: `/kings-pull`, `/kings-optimise`,
   `/kings-monthly-report`, `/course-edit`. Permissions in `.claude/settings.json` block
   reading the secret files.

## C. Access the new session needs (the old one had these; Claude Code does not by default)

| Capability | Old (Cowork) | New (Claude Code): how |
|---|---|---|
| Read/write this folder | mounted | native |
| Run PowerShell scripts | user ran them | Claude Code can run them. Set `$env:MCC_API_SECRET` in the terminal **before** starting `claude`, or keep the old loop where the user runs and pastes |
| Google Ads data | via Netlify functions | same, unchanged |
| ffmpeg (video) | sandbox | `winget install Gyan.FFmpeg` |
| Python (audit, leads analysis) | sandbox | Python 3 + `pip install openpyxl pandas` |
| Deck render QA | soffice + pdftoppm | install LibreOffice; `soffice --headless --convert-to pdf` |
| WordPress admin (kingstonendodontist.com) | built-in browser, logged in | **Claude in Chrome** (`claude --chrome`) in the Chrome profile **"Work"**, which is logged in to wp-admin. Or REST with the application password that `data\connect-wordpress.ps1` stored (written by another agent, Codex) |
| Gmail / Meta Ads Manager | user screenshots | still user screenshots |
| Netlify / Supabase CLIs | user ran | install `netlify-cli` / `supabase` if you want Claude Code to run them; the user must log in |

**Re-sign the Chrome extension:** Claude in Chrome is signed in to the *old* account. In
the "Work" profile, open the Claude side panel and sign in with the new account, or the
new Claude Code can't drive WordPress.

**Cowork scheduled tasks don't migrate** (they live in `C:\Users\amirfk\Claude\Scheduled\`
and only Cowork runs them). Both existing ones are one-time and already ran:
`kings-ads-checkup-verify` (an ad-pilot check, 22 Oct) and `minastribe-seo-checkin-oct9`.
To schedule recurring work in Claude Code, use Windows Task Scheduler with
`claude -p "<prompt>"` from this folder.

**Other projects in the old Cowork account, not part of this folder:**
- **minastribe.com SEO** (a scheduled Search Console check on 9 Oct).
- **ad-pilot** (`D:\Projects\ad-pilot`).
Migrate those separately if needed.

**Not migrated (and not needed for Kings Dental):** Cowork's org skills (`roomvu-*`,
pptx/docx/xlsx skills, Roomvu Marketing/Metabase connectors). They matter only for the
Roomvu account workstream. If the new account lacks them, the Roomvu handoff explains
what they were used for.

## D. Accounts and IDs at a glance

| Thing | Value |
|---|---|
| Google Ads MCC | `3174788660` |
| Kings Dental Ads account | `9427798225` (GBP, UK) |
| Roomvu Ads account | `4594075026` "Roomvu - Meghna" (CAD), separate workstream |
| MCC Manager API | `https://mcc-manager.netlify.app/.netlify/functions/` |
| Netlify site | `mcc-manager`, siteId `0adc97e2-2669-4009-806c-a283cad82ac2`. Login [Likely] arsalan.farhady@gmail.com / GitHub `amirfk` |
| Repo | `github.com/amirfk/mcc-manager` (push to `main` = deploy) |
| Supabase (MCC Manager tables) | URL in Netlify env `SUPABASE_URL` |
| Supabase project the user asked to copy Google Ads secrets into | `ckrikahedhstusmyfwpw` (for ad-pilot; whether they ran it is unknown) |
| Clinic landing site (WordPress) | `https://kingstonendodontist.com` (wp-admin) |
| Clinic main site | `https://www.kingsdentalspecialists.com` |
| Facebook pixel (PixelYourSite) | `3858871744381260` |
| Clinic | 137 Richmond Road, Kingston-upon-Thames KT2 5BZ · 020 8241 3862 · reception@kingsdentalspecialists.com |

## E. Files rescued from the Cowork session's private folders (27 Oct)

Cowork kept uploads and scratch output outside this project. What was worth keeping was
copied in; everything lives under gitignored paths:
- `Kings Dental - Periapical Surgery Course/references/`: the Kim & Kratchman 2006 PDF
  and the Aryafar/Shibl newsletter page (the course's clinical sources).
- `data\cowork-uploads\`: everything the user uploaded to the chat:
  - screenshots (Google Ads UI, Meta Ads Manager figures, Forminator, landing-page bug, Gmail)
  - the original July `Search keyword report.csv` and `Search terms report.csv`
  - `Kings Dental Specialists - Apr report.pptx` (the first client deck)
- `data\cowork-outputs\`: the very first deliverables (July):
  - `MCC_Manager_Build_Plan.md` (the original tool design)
  - `Kings_Dental_Account_Audit_and_Fixes.xlsx`, `Kings_Dental_Google_Ads_Plan.xlsx`
  - `kings_dental_google_ads_import.csv`, `build_ads.py`, `build_xlsx.py`

Not copied (no lasting value): the 9.5 MB upload chunks (copies of the course clips) and
review contact sheets.

## F. The old transcript (deep archive, optional)

The full Cowork conversation (JSONL) is on this PC under
`C:\Users\amirfk\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Roaming\Claude\local-agent-mode-sessions\989e4c19-c2a4-4382-bdeb-e89b3c4cd139\e18ff746-100b-47a8-80b4-75084683251c\local_a545e647-11f9-4a76-8e74-fec95c4d2830\.claude\projects\session\`
(`60268b35-…jsonl`, `728b9334-…jsonl`). It contains lead personal data. If you copy it,
put it under `data\` (gitignored). These handoff files should make it unnecessary.

## G. First session in the new account: suggested agenda

1. Confirm A1–A3 are done.
2. `/kings-pull`: fresh read-only pull plus audit. Verify the state in
   `01-kings-dental-google-ads.md` still holds (it was last verified 21 Oct).
3. Walk the user through `06-open-items.md` and agree priorities.
