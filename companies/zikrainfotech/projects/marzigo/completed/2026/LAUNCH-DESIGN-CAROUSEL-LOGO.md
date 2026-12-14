<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-DESIGN-CAROUSEL-LOGO",
  "title": "Fix 4:5 carousel refusal and SVG logo to PNG",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/design-carousel-logo",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-design",
  "claimId": "4f4c5b86-741e-4c9f-98f9-6b20295f1311",
  "startedAt": "2026-12-14T17:50:51.3809331+05:00",
  "updatedAt": "2026-12-14T17:49:25Z",
  "completedAt": "2026-12-14T17:49:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 720 changes Activity failure counts; this task changes image skills and media.transform, no shared files",
  "changeRequest": {
    "provider": "github",
    "id": "734",
    "url": "https://github.com/marzigo/marzigo/pull/734",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "launch/design-carousel-logo",
    "title": "Launch designs: SVG logos become PNGs, 4:5 carousel slides work",
    "updatedAt": "2026-12-14T17:49:27Z",
    "mergedAt": "2026-12-14T17:49:25Z",
    "closedAt": "2026-12-14T17:49:25Z"
  }
}
engineering-memory:metadata:end -->

# LAUNCH-DESIGN-CAROUSEL-LOGO: Fix 4:5 carousel refusal and SVG logo to PNG

## Summary
<!-- engineering-memory:summary:start -->
Carousel slides and 4:5 images with words are no longer refused, and a Marzigo SVG logo can now be turned into a PNG for profile pictures, print and image references.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Founder launch audit: the carousel skill asked for 4:5 at quality best, which GPT Image 2.5 does not make, so every slide was refused; media.transform refused SVG, so a media.vector logo could never become a PNG, and four image skills told the AI to pass logo_url as a reference, an input that does not exist.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Skill text named quality and ratio pairs with no check against the model table (models.ts), and the Images binding keeps SVG as is, so nothing in Marzigo could draw a vector as pixels.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1134: media.transform draws an SVG as a PNG with the page browser (img with a data URL, like the brand email logo); 1,024 px default, 4,096 px and 5 MB caps; crop on SVG refused; no new library, no price change.,D1135: 4:5 images with words use quality standard (Nano Banana 2.1); a skills test checks every quality and ratio pair a skill sentence names; image skills pass the logo as a PNG Library item.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/cloudflare/svg-draw.ts (new), apps/app/src/tools/media.ts, packages/catalog/families/media.yaml and generated contracts,skills: carousel, image-studio, brand-identity, ad-creative, product-photos (versions bumped, evals updated), skills/test/image-ratios.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome on changed files clean; tsc clean in adapters, testing, skills, apps/app (src and test),Tests: adapters svg-draw 7, cloudflare and crawl 101; app web-media 33, brand and browser users 82; skills 76; core skills 50 and site-audit 63; contracts no drift
- Codex Sol review could not run (codex not signed in); Sonnet medium reviewer instead: 2 findings fixed (SVG over 5 MB now invalid_input, product-photos best at 4:5), guard test now checks sentences with several levels
- Opus high rereview: P2 namespace-less SVG drew blank, P3 box size reported, carousel price missed logo input, fast makes no 4:5; all fixed; svg-draw 14, web-media 33, skills 82, evals 7 and 14, no contract drift
- CI check job failed twice and was fixed: TextDecoder fatal option in the adapters test typecheck, and media.transform listed as a plan description update in the catalog contracts test (1688 pass); check green at 3585b1b64
- Merged main (docs only) at d95ca706f; skills index unchanged, contracts no drift; check job passed on d95ca706f
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T17:50:51.3809331+05:00 — Task claimed.
- 2026-12-14T17:50:52.3174935+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T18:11:48.6949086+05:00 — Committed eb91504f8 on launch/design-carousel-logo; not pushed, no PR yet
- 2026-12-14T22:49:19.7337542+05:00 — Himesh asked to merge all six launch PRs one by one; 734 merged first with a merge commit
- 2026-12-14T17:49:25Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **A logo made in Marzigo can become a PNG.** `media_transform` now takes an SVG and draws it as a PNG with the page browser: 1,024 px on the longest side by default, `resize` sets the size, at most 4,096 px a side and 5 MB of SVG. A JPEG is drawn on white; WebP and background removal run on the drawn PNG. Crop on an SVG is refused with a next step. An SVG with no `xmlns` (or an undeclared `xlink:`) gets the namespace added before drawing, so it never comes out blank, and the reply gives the PNG's real size. Still free. (D1134)
- **Carousel slides at 4:5 are no longer refused.** The carousel and image-studio skills asked for 4:5 at `best`, which GPT Image 2.5 does not make, so every slide was refused before the yes. They now use `standard` at 4:5. Product photos offer `best` only at 1:1, 9:16 or 16:9, and image studio says `fast` and `best` make no 4:5. The carousel prices each slide by the images it sends in, the logo included. (D1135)
- **The logo goes into images the right way.** Image skills pass the logo's Library item in `reference_item_ids` (a PNG copy for an SVG logo), instead of a `logo_url` input no tool takes. (D1135)

No price change. No migration.

## Plan updates

- The `media.transform` description in `plan/architecture/tool-contracts` should say an SVG becomes a PNG. `packages/catalog/test/contracts.test.ts` lists it as a known difference until then.

## How to test

1. In a chat with Marzigo, make a logo with `media_vector`, then call `media_transform` on it with `format` `png` and `resize` `{ "width": 800 }`. An 800 px wide PNG lands in the Library.
2. Run the carousel skill for three slides. No slide is refused for its shape.

## Checks run

- New skills guard `skills/test/image-ratios.test.ts`: every quality and ratio pair a skill sentence names must be one the model makes. It failed on main's carousel and image-studio lines before the fix.
- After the review round: adapters svg-draw 14 (4 failed before the fix), skills 82, carousel evals 7, image-studio evals 14, contracts no drift.
- Skills 76; apps/app web-media 33 and the other fake-browser files 82; adapters svg-draw 7, cloudflare and crawl 101; core skills 50, site-audit 63.
- `tsc` in adapters, testing, skills and apps/app; Biome on changed files; contracts have no drift.
- Review: Codex was not signed in, so Sonnet medium reviewed. Two findings fixed: an SVG over 5 MB answers `invalid_input`, and product photos no longer offer `best` at 4:5.
- Not run: `pnpm check`, e2e, a browser.

## Opus 5.5 high review

No P1. Fixed: a namespace-less SVG drew as a blank PNG reported as ok (P2), the drawn size came from the box and not the PNG, the carousel price left out the logo image, and image studio did not say `fast` makes no 4:5 (the guard now reads more phrasings). Then merged main.

## Follow-ups

- The skills index (`packages/core/src/skills/generated/index.json`) also changes on the other launch branches. After each merge, take main's copy and rerun `node skills/build/cli.ts`.
- `media_image` could take an SVG reference and draw it itself, which would save the AI one step.
- A pixel check on the drawn PNG (inflate it and look for any pixel that differs from the background) would also catch SVGs that are broken XML.

<!-- engineering-memory:change-description:end -->
