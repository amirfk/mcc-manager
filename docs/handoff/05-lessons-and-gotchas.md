# 05: Lessons and gotchas (new ones; lessons 1–27 are in `HANDOFF - Roomvu Google Ads.md` §10)

## Google Ads / account management
1. **ok=True is not proof.** Re-pull and verify. Example: the `nhs` negative "applied"
   three times and wasn't there (Google removed it as conflicting with our own keywords).
2. Google-hosted conversion actions (Local actions, GBP) are read-only:
   `MUTATE_NOT_ALLOWED`. Use `set_campaign_conversion_goal` per campaign instead.
3. Impression-share values of 0.0999 mean "<10%" and 0.9 means ">90%". These are Google's
   caps, not real numbers. PMax "lost to budget 90%" is normal and is not a reason to feed it.
4. Search Partners and "presence or interest" silently ate a lot of budget on this
   account (98% and 29%). Check `list-campaigns` network/location fields on every audit.
5. Copy negatives to every new campaign; negatives are per campaign.
6. The harness can't edit an ad's final URL. Recreate the RSA (same text, new URL), then
   remove the old one. See `fix-adset-urls.ps1`.
7. Look up a newly created ad or ad group by **campaign id + name**. Old objects share names.
8. If the user creates or enables something by hand in the UI, use `list-ads` /
   `list-campaigns` to find the real state instead of re-running a create (avoids duplicates).
9. `metrics.conversions` counts only biddable actions. Use `all_conversions` to see everything.
10. Value changes aren't retroactive. Months that straddle a change mix values (the
    £350 → £75 change on 1 Sep).

## Working with this user
11. "Spend it wise" with a budget increase means **put it where marginal CPA is
    proven** (Patients search), not spread evenly.
12. The user wants **no decrease in total budget** right now. Rebalance instead.
13. Clinic-facing material: plain words, short points, charts, and "one booking doesn't
    judge us" framing.
14. **Never fire real emails or form submissions without asking** (see CLAUDE.md).
15. When the user offers to do a manual step (upload files, log in, click in the Ads UI),
    take it if it's faster. Don't burn an hour automating a 2-minute drag-and-drop.
16. The user often runs scripts in a fresh PowerShell window and forgets
    `$env:MCC_API_SECRET`, which gives a 401 or "Set $env:MCC_API_SECRET first". Remind them.

## WordPress / Elementor / Forminator
17. Elementor caches rendered widget HTML. After changing `_elementor_data` over REST
    you **must** clear the Elementor cache (see 03 §4) or you'll see the old page.
18. Twenty Twenty-Five sets body text to about 22 px. Set explicit font sizes inside your
    HTML widget.
19. CSS grid `1fr` columns overflow on phones when content is wide. Use `minmax(0,1fr)` +
    `min-width:0`.
20. Forminator's builder saves the whole form JSON with `forminator_save_builder`. You can
    script field, behaviour and notification changes without clicking.
21. A form's admin notification currently goes to arsalan.farhady@gmail.com, not the clinic.
22. WordPress REST media upload: `POST /wp-json/wp/v2/media` with `Content-Disposition:
    attachment; filename="x.mp4"` and the raw body. It works from a logged-in browser tab
    with the REST nonce. Bandwidth from this PC is about 200 KB/s.

## Browser / Claude in Chrome
23. Two Chrome profiles are connected. Only the **"Work"** profile is logged in to WordPress.
    The other one shows wp-login with `reauth=1`.
24. Chrome-extension `file_upload` is limited to 10 MB **per call, and per batch in
    total**. Large transfers drop the bridge. Parallel calls make it worse. One at a time.
25. The in-app browser can't read local files. It can only use what's on the web.

## Video (ffmpeg)
26. The camera writes **variable frame rate**. Mixing stream-copied VFR pieces with CFR
    re-encodes breaks timestamps (wrong duration, "missing" frames). Either stream-copy
    everything with keyframe-snapped cuts and concat via MPEG-TS, or re-encode everything
    to a fixed `fps=24`.
27. Source keyframes are about 5 s apart, so frame-accurate cuts need a re-encode.
28. Detect problems with `freezedetect=n=0.004:d=3` and `blackdetect=d=1:pix_th=0.12:pic_th=0.90`
    on a downscaled copy. Verify each hit by comparing frames (mean absolute difference
    about 0 inside a freeze).
29. Off-target microscope shots (camera on the cheek) aren't freezes. Detect them by the
    absence of instrument-grey and blood-red pixels, then check visually.
30. When a cloud sandbox was used: about 170 s per command, no background jobs, `/tmp`
    wiped between sessions. **Anything worth keeping must be saved into this folder.**
    (The original course build script was lost this way and was recreated in `build/`.)
    On Claude Code (native Windows) these limits don't apply.

## Files and git
31. Don't run `git` from a sandbox that can't delete files in the mount. It leaves
    `.git\index.lock` behind. (Happened 27 Oct.)
32. Tracked files show as modified because of CRLF/LF. Check with `git diff --ignore-cr-at-eol`.
