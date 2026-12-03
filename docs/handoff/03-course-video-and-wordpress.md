# 03: Surgery video, online course, and the kingstonendodontist.com funnel

## 1. What exists (as of 24 Oct 2026)

**Live funnel** (Facebook ad → landing page → form → course):

| Piece | Where | ID |
|---|---|---|
| Landing page (public, indexable) | https://kingstonendodontist.com/endodontic-surgery-course/ | page **492** |
| Forminator form "Endo surgery course (dentists)" | embedded on 492 as `[forminator_form id="489"]` | form **489** |
| Course page (noindex, out of the sitemap) | https://kingstonendodontist.com/endodontic-surgery-course-watch/ | page **490** |
| noindex snippet (WPCode, PHP, active) | "KDS: noindex endo surgery course page (490)" | snippet **493** |
| Media | `https://kingstonendodontist.com/wp-content/uploads/2026/10/stepNN-<slug>.mp4` + `.jpg` | jpg 495–506, step01 mp4 507, others uploaded by the user |

**Form 489** (a copy of "CPD form" 431):
- Fields: Your name (req), Email address (req), Practice name (req, `text-1`), Mobile
  (optional), hidden date.
- Submit button: "Watch the course now".
- Behaviour: **redirect** to the course page.
- Notifications:
  1. Admin email to `arsalan.farhady@gmail.com`, the same as the CPD form.
  2. "Course link to dentist" to `{email-1}`, subject "Your link: Periapical Surgery,
     Step by Step", from `noreply@kingstonendodontist.com`. Verified: it arrived in the
     inbox, not spam.

**Verified 24 Oct:**
- All 12 mp4s load with the right byte sizes.
- Each plays at 1280×720 with the right running time.
- A test submission redirected and emailed.
- PixelYourSite pixel `3858871744381260` + its `forminator_submit` tracking are on the
  landing page.

**Not verified:**
- A real phone (only emulated mobile).
- That Meta registers a Lead.

**Still to do:** delete test entry **#834** ("TEST Claude Funnel Check",
marketing@roomvu.com) in Forminator → Submissions → form 489. The outgoing session's
delete was blocked.

**Blocking before paid traffic:**
- Dr Aryafar signs off the chapter boundaries and the clinical text.
- Patient consent for educational use is confirmed.

The public pages carry no "to confirm" tags, which makes his review more important.

## 2. Content and sources
- Procedure: **periapical surgery / apicoectomy (endodontic microsurgery)**, operator
  Dr Reza Aryafar. Identity confirmed by the user's newsletter page.
- References used for all clinical text (paraphrased, never invented):
  1. Kim S, Kratchman S. *Modern endodontic surgery concepts and practice: a review.*
     J Endod 2006;32(7):601–623. Saved at
     `Kings Dental - Periapical Surgery Course/references/Kim-Kratchman-2006-Modern-endodontic-surgery-JEndod.pdf`.
  2. Aryafar R, Shibl M. *Periapical Surgery – When Non-Surgical Root Canal Treatment Is
     Not the Best Option* (Kings Dental newsletter): indications, case selection, CBCT,
     >90% success in selected cases. Photo of the page: `references/Aryafar-Shibl-newsletter-periapical-surgery.jpg`.
- Key facts used (from Kim & Kratchman Table 1 and text):
  - osteotomy 3–4 mm (vs 8–10)
  - bevel 0–10° (vs 45–65°)
  - ultrasonic root-end prep about 3 mm
  - MTA / SuperEBA
  - 5-0/6-0 monofilament sutures out at 48–72 h (vs 4-0 silk at 7 days)
  - healing 85–96.8% (vs 40–90%)
  - 2% lidocaine 1:50,000 epinephrine
  - epinephrine pellets / ferric sulfate haemostasis
  - methylene blue + micromirror at ×16–25
  - flap options: sulcular / papilla-base / submarginal

## 3. The video pipeline (reproducible)

| File (this folder) | What |
|---|---|
| `C0001.mp4` | Raw camera file, 1.67 GB, 73:24, 1080p H.264, **variable frame rate (avg 24.07 fps)** |
| `Kings Dental - operation CLEAN master.mp4` | Lossless stream-copy edit, 46:31 (2791 s), muted. Dead footage, dark/glove/cheek bits and the tray footage at the end removed (cut list in `Kings Dental - VIDEO NOTES.md`) |
| `Kings Dental - operation REVIEW 480p.mp4` | 854×480 12 fps copy on the same timeline, sent to Dr Aryafar |
| `Kings Dental - operation captions.srt` | Old caption skeleton (`[to confirm]` placeholders). Superseded by the course text |
| `intro_card.png` / `outro_card.png` | Title cards. **Off-brand** (forest/gold); remake in purple/yellow if used |
| `Kings Dental - Periapical Surgery Course/clips/` | The 12 chapter clips + posters + `full-procedure.mp4` (38:25, 527 MB, not on the website) |
| `…/build/edl.json` | Chapter cut list (seconds on the CLEAN master timeline) |
| `…/build/build_chapters.py` | Rebuilds clips from the EDL with the live encode settings |
| `…/index.html` | Offline version of the course (opens from the folder) |
| `…/wordpress-embed.html`, `wordpress-preview.html`, `COURSE NOTES.md` §"WordPress draft" | Written by **another agent (Codex)** on 24 Oct. **Its note "has not been inserted into WordPress or published" is out of date.** Pages 490/492 were built and published by the Cowork session from its own HTML. The live pages do not use `wordpress-embed.html`. Pick one source of truth with the user before editing |

**Dr Aryafar's complaint "around 2 min the video stops or goes black":**
- It was **frozen camera images**, not black. `freezedetect` found three, all removed
  from the course clips:
  - 1:24–2:20 (56 s): the one he saw
  - 19:13–19:44 (31 s)
  - 37:04–38:02 (59 s)
- 19 more stretches (3–38 s each, about 5.5 min in total) showed the microscope pointing
  at the cheek. Those were also cut.
- Detector: 1 fps frames; "off target" = metal-grey pixel fraction < 0.005 and
  blood-red fraction < 0.008, smoothed over 3 s. Every run was checked visually.
- The final full video re-scanned clean (no freeze ≥ 3 s, no black).
- **The CLEAN master and the 480p review copy still contain the freezes.** Only the
  course clips and `full-procedure.mp4` are fixed.

Chapter boundaries are a visual reading of the instruments on screen and are
**unconfirmed**. Least certain:
- osteotomy vs resection split (14:27 on the master)
- ch. 3 (exposure)
- ch. 9 (refine/check)

## 4. How the WordPress site is built (kingstonendodontist.com)

- Theme Twenty Twenty-Five + **Elementor (free)**. Every landing page is a page with
  template `elementor_canvas` holding **one container with one HTML widget**: hand-written
  HTML/CSS/JS (pattern from the CPD page 395).
- Plugins that matter: Elementor, Forminator, PixelYourSite (Meta pixel), Site Kit
  (Google), WPCode ("Code Snippets" menu), Trustindex, Duplicator Pro (unlicensed nag).
- Pages (ID, slug):

  | ID | Slug |
  |---|---|
  | 473 | prosthodontist (Google Ads LP for Tooth Replacement) |
  | 452 | thank-you-cpd |
  | 432 | workshop |
  | 395 | cpd |
  | 368 | request-your-callback |
  | 298 | main-page |
  | 253 | dentist-thank-you |
  | 214 | patient-referrals |
  | 144 | thank-you |
  | 6 | main |

  384 and 386 are empty Elementor drafts.
- Forms:

  | ID | Name |
  |---|---|
  | 482 | lp prosthodontist |
  | 431 | CPD form (current FB CPD funnel) |
  | 406 | cpd |
  | 367 | request call back |
  | 252 | lp dentists |
  | 32 | lp (patients) |
  | 489 | Endo surgery course |
- Assets to reuse:
  - logo `https://kingstonendodontist.com/wp-content/uploads/2025/01/logo-1.png`
  - Dr Aryafar photo `…/2025/01/996ohMPQqPt05evZVsIx0Gg0cRuaVi86jSgzzQ6j.png`
  - clinic photos `…/2025/01/20240414-_DSF0947-Edit-11.jpg` (reception),
    `…/20240414-_DSF1302-Enhanced-NR-11.jpg` (equipment), `…/Untitled-1-1.jpg` (NewTom CBCT)
- Uploads: max 1 GB per file; year/month folders. A second upload with the same name
  becomes `name-1.ext` and breaks hard-coded links. **Delete the old media item first.**

### Editing a page (proven method)
1. Get a REST nonce while logged in: `GET /wp-admin/admin-ajax.php?action=rest-nonce`.
2. `GET /wp-json/wp/v2/pages/<id>?context=edit&_fields=meta`, then
   `JSON.parse(meta._elementor_data)[0].elements[0].settings.html` is the page source.
3. Change the string, then `POST /wp-json/wp/v2/pages/<id>` with
   `{meta:{_elementor_data: JSON.stringify(d)}}`.
4. **Clear Elementor's cache or the change won't show:** read the nonce from
   `/wp-admin/admin.php?page=elementor-tools` (button `elementor-clear-cache-button`,
   `data-nonce`), then `POST admin-ajax.php action=elementor_clear_cache&_nonce=…`.
5. Reload with a cache-buster and check on desktop **and** at 375 px width.
- CSS: the theme forces body text to about 22 px. Pages set `font-size` explicitly on
  their root class (`.kl` landing, `.kds` course). Use `minmax(0,1fr)` grid columns or
  mobile overflows sideways.

### Editing a Forminator form without the UI
- On `admin.php?page=forminator-cform-wizard&id=<id>`, `forminatorData.currentForm` holds
  the full form JSON (wrappers, settings, notifications, behaviorArray).
- Save: `POST admin-ajax.php` with `action=forminator_save_builder`,
  `_wpnonce=forminatorData.formNonce`, `form_id`, `formName`, `status=publish`,
  `version=forminatorData.version`, `data=JSON.stringify(state)`.
- To duplicate a form: the list page has a hidden form with `forminator_action=clone`.

### noindex snippet 493 (WPCode, PHP, run everywhere)
```php
add_filter('wp_robots', function($r){ if (is_page(490)) { $r['noindex']=true; $r['nofollow']=true; } return $r; });
add_filter('wp_sitemaps_posts_query_args', function($a, $t){ if ($t==='page') { $a['post__not_in'] = array_merge(isset($a['post__not_in']) ? (array)$a['post__not_in'] : array(), array(490)); } return $a; }, 10, 2);
```
The gate is soft: anyone with the course URL can watch.

### Access for the new session
- **Claude in Chrome** in the user's **"Work"** Chrome profile, which is logged in to
  wp-admin. The other connected profile is not logged in.
- file_upload through the extension is capped at **10 MB per call** and the bridge
  dropped repeatedly on 9 MB pieces. For big media, **ask the user to drag-and-drop**
  into Media → Add New (worked; about 510 MB in one go).
- Alternative: `data\connect-wordpress.ps1` (by Codex) stores an application password
  encrypted with Windows DPAPI in `data\wordpress-credential.xml`. A PowerShell script
  can load it with `Import-Clixml` and call the REST API with Basic auth.
  **Never print or read the credential into chat.**

## 5. Brand (Kings Dental Specialists, from the live site)
- Purple **#582e77** (dark #3f2156, light tint #f3edf8), button yellow **#ffc107** with
  black text.
- Headings **Syne**, body **Manrope** (loaded from Google Fonts in the page CSS).
- Logo: purple tooth with crown, "KINGS / Dental Specialists".
- Footer line: "Kings Dental Specialists · 137 Richmond Road, Kingston-upon-Thames,
  KT2 5BZ · 020 8241 3862".
- Tone for dentists: collegial, "supporting our referring dental colleagues"; offer the
  referral route (`/patient-referrals/`).

## 6. Open items for this workstream
See `06-open-items.md` §B.
