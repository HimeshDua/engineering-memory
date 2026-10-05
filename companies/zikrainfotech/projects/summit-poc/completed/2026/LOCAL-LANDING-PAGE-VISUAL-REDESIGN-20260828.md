<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-LANDING-PAGE-VISUAL-REDESIGN-20260828",
  "title": "Reduce landing page text, add generated summit visuals",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/landing-page-visual-redesign",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\landing-page-visual-redesign",
  "claimId": "ce5d4812-2ec6-4c7f-8297-22ea4b09dff0",
  "startedAt": "2026-08-28T17:36:42.2267525+05:00",
  "updatedAt": "2026-08-31T10:53:18Z",
  "completedAt": "2026-08-31T10:53:18Z",
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 31/32 are reputation/review features and the other flagged branches are dashboard/reputation work; none touch the marketing landing page. This task only restyles the public landing page.",
  "changeRequest": {
    "provider": "github",
    "id": "36",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/36",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/landing-page-visual-redesign",
    "title": "Feat/landing page visual redesign",
    "updatedAt": "2026-08-31T10:53:19Z",
    "mergedAt": "2026-08-31T10:53:18Z",
    "closedAt": "2026-08-31T10:53:19Z"
  }
}
engineering-memory:metadata:end -->

# LOCAL-LANDING-PAGE-VISUAL-REDESIGN-20260828: Reduce landing page text, add generated summit visuals

## Summary
<!-- engineering-memory:summary:start -->
Boss asked for less text and a more creative, on-brand landing page. Replaced the stock hero-sky photo with the generated seeded ridgeline scene (shared math moved to src/components/summit-scene/, auth repointed with identical defaults), added a stroke-only CrestLines dusk scene to the closing band replacing the circle blob, and trimmed copy by sentence deletion (problem paragraph, in-command body, honesty strip, whole-system intro, closing sub; removed founder placeholder quote incl. the visible "Founder name & title, §13 confirm" placeholder). Hero uses per-surface HERO_LAYERS with deeper horizon and top-right flock so text stays clear at 390px. Removed --mk-hero-sky token and public/marketing/hero-sky.jpg. Verified: biome clean, tsc clean, 86 audit tests pass, browser-checked at 375/1440 px; auth scene unchanged.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The public landing page was text-heavy, depended on a stock hero image and generic closing decoration, and still exposed a founder placeholder.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Timeline autoplay and visitor selection both wrote the active index, but the timer had no durable user-ownership state and could overwrite explicit click, touch, keyboard, or dwell-hover selection.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Use deterministic generated summit scenes rather than stock photography; share scene generators while keeping per-surface layers; prioritize hero capture and CTA readability; keep ridge motion static and limit parallax to the wordmark with reduced-motion support; leave unrelated email and SEO domains unchanged.
- Manual row selection permanently owns the timeline preview for the component mount; one local ref is the authoritative latch, and the timer callback checks it synchronously to close queued-callback races without adding a reducer or public API.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1) Responsive hero scene: narrow keeps deep-horizon layers, lg+ uses higher bases (0.62-0.92) so far peaks show above the capture frame. 2) New FrontRidge foreground crest (summit-scene/front-ridge.tsx, lg+ only) overlaps the capture bottom so the workspace rises from behind the ridge. 3) CrestLines closing-band strokes brightened (opacity 0.22-0.55). 4) Verifier cleanups: removed dead bodyBefore key and JSX slot, orphaned mk-grain utility, unneeded use-client in crest-lines.
2. 5) User feedback round 2: FrontRidge overlay read as a flat dark slab at wide viewports (slice cropped the peaks) - removed it; hero now ends with bottom padding (pb-20/lg:pb-32) so the back scene front ridge shows below the rounded capture frame. 6) Closing-band CrestLines strokes read as water ripples - replaced with NightRidges (filled brand-deep/mk-deep-2 silhouette layers with faint brand-light crest strokes); crest-lines.tsx and front-ridge.tsx deleted.
3. 7) Closing band round 3 per user: ground lightened to mk-deep-2, ridges recolored to luminous brand blues (brand-light 0.45 / brand 0.7 / brand-deep) with slate-0 crest light, bases pushed to 0.84-0.95 with larger bottom padding so CTA sits on flat ground (verified clear at 375 and 1920). 8) Added ClosingBackdrop client component: giant SUMMIT wordmark watermark (text-background/10, clamp display size, header tracking idiom) behind the ridges with spring-smoothed pointer parallax (+-26px x, +-12px y), disabled under reduced motion. User explicitly rejected the scroll-into-view ridge entrance animation - NightRidges must stay static; only the wordmark moves.
4. 9) Curved wordmark: SUMMIT set on an asymmetric SVG textPath arc, then merged INTO the NightRidges svg via a new inlay prop rendered inside the far-ridge layer group so mid/front peaks overlap the letters; parallax motion.g moves it within the scene; hidden below lg (slice-crop would cut letters on mobile). 10) Footer: summithct.com display text replaced with summit-ehr.com (site-footer.tsx only; @summithct.com emails and seo.ts fallback URL left untouched deliberately). First commit 1d8f80a7 covers items 1-8 context; 9-10 uncommitted pending user word.
5. 11) Round three (commit 5fa1949c covers rounds 1-2 second commit): honesty strip removed; in-command replaced with the climb band (wave edges, gradient, exact mockup copy, kicker later removed); problem section rounded top over trust strip; climb waves solid tokens with light taking over at 70% card height; hero capture widened (lg:-mx-16); timeline scroll-select replaced by opt-in autoAdvance loop (max(3.5s, clip pass), pauses on hover/offscreen/hidden, off under reduced motion; chapter-list untouched). 12) Wordmark upgraded: Playfair Display italic 600 via next/font, mixed-case Summit on the arc, plus mouse-position bending: gaussian bump (spread 420, up 45 / down 30) on the textPath d driven by spring-smoothed normalized cursor, layered on the parallax. Uncommitted: Playfair + bending changes.
6. 13) Alpenglow warm-accent prototype and the wobbly mountain thread line were both built, reviewed by the user, and REJECTED - fully reverted, never committed. Do not re-propose decorative overlays or warm accents on the landing page. 14) Problem section emptiness fixed with content not ornament: then/now ledger (before/now keys - Biome noThenProperty forbids a then key) plus type scale-up. 15) Hero capture given 16/10 via a new optional aspect prop on CaptureFrame; breakout margins made progressive (xl:-mx-8 2xl:-mx-16) after finding the flat lg:-mx-16 clipped between 1024-1150px. 16) Whole-system Live chip line removed. 17) Early-access form vertical rhythm opened up (group gap 2.5, grid gap-y-7, form gap-8, textarea min-h-40). 18) Footer social row: brand-icons.tsx with YouTube/LinkedIn/X/Instagram full-colour marks (hex is identity data, never tokenise), URLs in SOCIAL_LINKS in marketing content.ts - real handles are summithct/summit-hct, supplied by user. Responsive sweep verified 375/768/1100/1280/1440/2560.
7. 1. Stop timeline autoplay after deliberate click, touch, keyboard, or dwell-hover selection, including an already queued timer callback. 2. Add deterministic lifecycle coverage for viewport gating, visible autoplay, reduced motion, and manual-selection preservation. 3. Add the required minor release changeset for the landing-page redesign.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Marketing hero, closing band and backdrop, content sections, footer display domain, shared src/components/summit-scene modules, auth ridge imports, global marketing tokens, and removal of public/marketing/hero-sky.jpg.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Recorded from current worktree handoff: Biome clean, tsc clean, 86 audit tests pass, browser-checked at 375/1440 px; auth scene unchanged. No pull request opened yet.
- Focused StickyPreviewList lifecycle suite passed 5 tests in about 1 second; touched-file Biome passed; git diff --check passed; Changesets recognized summit-ehr as a minor bump. No typecheck, build, server, or browser validation was run under repository constraints.
- bun run lint passed; focused sticky-preview-list tests passed (5/5); bun run typecheck passed. Full bun run test retained two schedule count failures also reproduced on clean dev and passing in isolation, establishing a pre-existing suite-order issue. git diff --check and staged diff check passed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-28T17:36:42.2267525+05:00 — Task claimed.
- 2026-08-28T19:58:04.5815172+05:00 — Two-week memory refresh 2026-08-28: still local on feat/landing-page-visual-redesign; no GitHub PR. Latest recorded work is curved SUMMIT wordmark inlay plus footer display-domain change, last noted as uncommitted pending user word.
- 2026-08-30T14:21:32.4369136+05:00 — Task resumed.
- 2026-08-30T14:43:00.9208980+05:00 — Review feedback resolved locally in the branch worktree. Changes remain uncommitted and unpushed; PR replies and merge state remain human-owned until explicit Git authorization.
- 2026-08-30T14:51:55.3931732+05:00 — Resolved landing-page timeline review feedback, committed as 384a6f83, and pushed feat/landing-page-visual-redesign to origin for PR #36.
- 2026-08-31T10:53:18Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Re tweaked the landing page

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/36"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1790540666&installation_model_id=432349&pr_number=36&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F36&signature=600e4c66478dea285bd430d6e46e40620065d6c7fdf1a00bf857220e92299231"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
