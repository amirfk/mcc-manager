---
description: Safely edit the live course page (490) or landing page (492) on kingstonendodontist.com
---
Edit request: $ARGUMENTS

Follow `docs/handoff/03-course-video-and-wordpress.md` §4 exactly:
1. Use Claude in Chrome in the user's "Work" profile (logged in to wp-admin). Get a REST nonce from `/wp-admin/admin-ajax.php?action=rest-nonce`.
2. Read the page's `_elementor_data`, take the HTML widget string, and save a backup copy to `Kings Dental - Periapical Surgery Course/backups/page-<id>-<date>.html` before changing anything.
3. Make the edit; keep the root class (`.kds` course, `.kl` landing) and the brand tokens (purple #582e77, yellow #ffc107, Syne/Manrope).
4. POST the meta back, **clear the Elementor cache**, reload, and check desktop plus 375 px width (no sideways scroll; `scrollWidth == clientWidth`).
5. Clinical wording must stay sourced (Kim & Kratchman 2006 / Aryafar–Shibl newsletter) and must not claim things Dr Aryafar hasn't confirmed.
6. Never submit the form to test it without asking the user first (it sends real emails).
