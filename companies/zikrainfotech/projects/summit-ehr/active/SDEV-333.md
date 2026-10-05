<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-333",
  "title": "Summit Frontend Improvements",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "sdev-333-frontend-improvements",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\sdev-333-frontend-improvements",
  "claimId": "43ac488a-f4b2-4a43-ab63-819fc06eb0b3",
  "startedAt": "2026-10-05T16:56:48.5333632+05:00",
  "updatedAt": "2026-10-05T15:54:05Z",
  "completedAt": null,
  "fixCount": 13,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct ticket on a new branch from origin/dev. SDEV-285 (navigation journey), SDEV-339 (public booking), historical SDEV-314 and SDEV-260, and PRs 7 (docs foundation) and 9 (local environment setup) are unrelated keyword hits.",
  "changeRequest": {
    "provider": "github",
    "id": "242",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/242",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "ui/fix-summit-colors",
    "title": "Summit colours from the logo blue, route progress bar, and colour-token fixes",
    "updatedAt": "2026-10-05T15:54:05Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-333: Summit Frontend Improvements

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Planned theme change: shadcn playground Base Color Mist, Theme Blue, Chart Blue, applied after the current item; custom chroma-0 tokens (canvas, field-border, ring, muted/accent fills) and design-theme fixtures to be re-tinted and re-checked with it.
- Logo primary is #1B97E2 (about oklch 0.65 0.15 243); theme primary blue-700 sits about 21 degrees of hue away.
- Field borders: all seven field primitives use border-field-border (oklch 0.61) and full-strength rings instead of stock Mira border-input and ring/30 (commit e3acf40f); user finds them heavy; revisit with the Mist change.
- Colour work moved to branch ui/fix-summit-colors (from dev at bf65b948) in the same SDEV-333 worktree; the claimed branch sdev-333-frontend-improvements is unused. When the PR is opened, set-change needs -AllowBranchMismatch with this reason.
- User: the summit-poc Color System Guide HTML is reference only, not a source; follow the oklch skill. Reverted the guide-only Slate chroma on neutrals; light --destructive redone the skill way (hue 27.325 kept, chroma clamped to sRGB, L lowered to 0.452 so text clears APCA Lc 60 on its hover tint) instead of the guide's #B42318. Kept skill-driven changes: primary hover mix, gamut clamps, dark APCA fixes.
- User prefers the overall result: slate chroma on neutrals restored (chroma only, constant hue, contrast unchanged). Final light --destructive stays the skill-derived oklch(0.452 0.184 27.325).
- User: never remove or change colours on the marketing main/landing page. Committed the repo-wide sweep amended into 6fc441c2; landing-migration tests pass and no marketing file is changed on the branch.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Applied user-supplied shadcn Playground Mist/Blue/Blue light and dark values to globals.css unchanged; theme fixture, design.md and PROVENANCE updated.
2. Reverted form-control borders and focus rings to stock Mira (border-input, ring-ring/30 or /50) in input, textarea, select, combobox, input-group, checkbox, radio-group, button, toggle, scroll-area and tabs; removed the --field-border token; global :focus-visible outline kept for non-shadcn elements; manifest hashes re-recorded for the eight edited registry snapshots.
3. Primary set to logo blue #1B97E2 (oklch 0.65 0.15 242.926) in both modes; white primary-foreground is 2.93:1 on it, decision pending (dark foreground vs darker fill).
4. Token-role fixes per design.md: 14 opacity-made text/icon colours replaced with text-foreground/text-muted-foreground/text-background; ring used as static selection in template editors and consent designer replaced with primary; border-input on a colour swatch replaced with border-border; composer shine uses --primary instead of --chart-5.
5. Theme rebuilt on the logo hue 242.926 from a user-supplied 9-step OKLCH ramp (500 = #1B97E2): primary exact in both modes with ramp-950 dark text (4.99:1); neutrals keep Mist L/C at the logo hue; ring 700 light / 500 dark; charts 300-900 light, reversed 100-700 dark; light muted/muted-foreground/canvas adjusted in L only; light destructive-foreground now var(--background). No new variables; ui-tokens, design-theme, ui-policy, mira tests pass.
6. text-primary as text (3.19:1 on white with the logo primary) replaced: links and the button link variant are underlined text-foreground; labels and eyebrows use foreground or muted-foreground; tinted number/icon tiles, drag ghosts, patient-field tones and merge chips use info-bg/info-fg/info-border; calendar today markers use a primary underline; icons and the large intake heading keep text-primary. Button manifest hash re-recorded.
7. Light primary and sidebar-primary moved to logo ramp 700 oklch(0.55 0.127 242.926) with near-white text (WCAG 4.62, APCA -74.8); dark keeps #1B97E2 with ramp-950 text. Reason: dark text on #1B97E2 measured APCA Lc 42 (muddy, user-observed) despite WCAG 4.99. Links restored to text-primary with underline (4.80:1 on white). Verified with light/dark screenshots of sign-in, patients and the Edit location dialog.
8. text-primary rule added to design.md and the summit-ui skill (links underlined and icons only; on background/card/popover/sidebar; tinted tiles use info-*; fix new installs), enforced by a new ui-policy test that flags text-primary on canvas/muted, bg-primary/N tiles, and typed text without underline.
9. Clinic mark fallback gradient no longer fades primary to transparent over bg-muted (initials measured 2.92:1 light, APCA 26.8 dark); now a solid in-oklab gradient from primary to color-mix(primary 80%, foreground), reversed in dark mode, keeping initials 4.62-6.52:1 light and 4.99-6.45:1 dark. oklch(from ...) relative colour was rejected by the summit/no-raw-colours stylelint rule.
10. Audited the Summit Color System Guide v1.0 (colours only) with the oklch skill: its Sky ramp drifts up to 17 degrees and steps 400/500 are not monotonic, so our constant-hue ramp stays; its primary/label choices already match ours; its status colours were already ours except warning, whose hue 43 collides with danger. Adopted: guide Slate chroma on all neutral tokens (L and hue unchanged); primary button hover mixes 15% toward foreground (was primary/80, label fell to 3.27/3.61:1); light --destructive takes the guide danger #B42318 (stock red was out of sRGB and 3.99:1 on its tint); out-of-gamut dark destructive, warning-fg, dark info-fg and two section tokens clamped in chroma.
11. Dark mode tuned to APCA Lc 60 on every text pair: --primary and --sidebar-primary oklch(0.765 0.13 242.926) (was exact logo blue, label Lc 42, links Lc 43), --muted-foreground L 0.78 (was 0.723, Lc ~51), --destructive oklch(0.785 0.123 22.216) (was Lc 47). Logo blue #1B97E2 now anchors the hue only (logo image, dark ring, ramp step 500). design.md and PROVENANCE updated.
12. Post-rebase audit fixes: patient-appointments 'Just booked' text-primary -> text-success-fg (policy test passes again); request-changes-dialog invalid bg-primary/10/50 -> bg-accent; consent page-rail patient field tint -> info-border/info-bg, matching the editor. Uncommitted.
13. Repo-wide banned-class sweep: app code now clean; month-view today cell drops its static bg-primary/3; @changes headers added to 8 lifted files edited for colour (4 AI chat, 4 event-calendar). New ui-policy guard rejects removed field-border, invalid double opacity, bg/text/border chart classes and nonexistent chart-N; webComponents takes extensions so this guard and the text-primary rule also scan .ts helpers (the avatar chart-6 bug lived in a .ts file and was invisible to .tsx-only checks). Marketing (hash-pinned landing lift) still has raw amber, 40 hex colours, text-muted: reported, not changed. Uncommitted.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-05T16:56:48.5333632+05:00 — Task claimed.
- 2026-10-05T19:01:42.6141887+05:00 — Committed a1622471 on local branch ui/fix-summit-colors (53 files): logo-hue theme, stock Mira borders/rings, token-role fixes, text-primary rule and policy test, clinic mark gradient. Not pushed; no PR yet.
- 2026-10-05T19:59:51.5987048+05:00 — Amended the colour commit to 03c487d8 on local ui/fix-summit-colors with the skill audit work (slate neutrals, hover fix, skill-derived destructive, gamut clamps, dark APCA fixes). Not pushed; no PR.
- 2026-10-05T20:21:30.8021094+05:00 — Local ui/fix-summit-colors now has 3 commits: 03c487d8 colours, 6b4b526f route progress bar (nextjs-toploader on staff/admin only), 41d9da08 chart-page token fixes (neutral avatars, missing chart-6, invalid bg-primary/10/50). Not pushed; stack runs from this branch; kiosk watcher was stopped at user's request.
- 2026-10-05T20:25:55.9680097+05:00 — Rebased ui/fix-summit-colors onto origin/dev b214cf5d (3 commits: 8bca568a, 9dc3d0b9, 8b4621e5; one conflict in scheduling/status.tsx resolved to dev structure plus info tile). Full audit of 607 app files after rebase: new dev code breaks the text-primary policy test (patient-appointments.tsx:179 'Just booked'); also invalid bg-primary/10/50 in request-changes-dialog.tsx:67 and a primary tint for patient fields in consent page-rail.tsx:78. Theme tokens unchanged by dev and pass in both modes. No code changed during the audit.
- 2026-10-05T20:29:45.0058950+05:00 — Amended the post-rebase audit fixes into the token-fix commit, now ee511783. Branch ui/fix-summit-colors: 8bca568a colours, 9dc3d0b9 route progress bar, ee511783 page token fixes, on origin/dev b214cf5d. Not pushed.
- 2026-10-05T20:45:39.1690533+05:00 — Pushed ui/fix-summit-colors to origin (new branch, upstream set) at 6fc441c2: 8bca568a colours, 9dc3d0b9 route progress bar, 6fc441c2 page token fixes and guard. No PR opened.
- 2026-10-05T20:52:11.5270220+05:00 — Change-request branch mismatch accepted: SDEV-333 was claimed as sdev-333-frontend-improvements; the user asked to do the colour work on ui/fix-summit-colors in the same worktree, which carries this PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-333 Summit frontend improvements: the app's colours follow the Summit logo, a progress bar shows while signed-in pages load, and pages stop borrowing or misusing colour tokens.

- **Theme on the logo hue.** Every tinted token sits on the logo hue (242.926) from one OKLCH ramp whose step 500 is the logo blue `#1B97E2`. The logo blue anchors the hue but is not the button colour: light `--primary` is step 700 with white text, and dark `--primary` is `oklch(0.765 0.13 242.926)` with dark text, so labels and links clear WCAG 4.5:1 and APCA Lc 60 in both themes. Neutrals carry a slate chroma at that hue; charts and rings come from the same ramp. No colour variables were added.
- **Buttons and fields.** The primary hover mixes toward the foreground instead of fading to 80%, which had dropped its label to about 3.3:1. Field borders and focus rings are back to stock Mira (`border-input`, `ring-ring/30` or `/50`), and `--field-border` is gone. Light destructive keeps its hue, clamped to sRGB and darkened until its text passes on its own hover tint.
- **Token roles.** Opacity-made text colours, `ring` used for selection, chart tokens used for decoration or avatars (including a `chart-6` that does not exist), and invalid classes such as `bg-primary/10/50` are fixed. `text-primary` now marks only underlined links and icons; static labels use foreground or muted-foreground, tinted tiles use the `info-*` pair.
- **Route progress bar.** `nextjs-toploader` 3.9.17 (pinned, MIT) draws a 2px primary bar while the next page loads. Only the staff and admin layouts render it, inside `AuthGuard`, so sign-in, public, kiosk and marketing pages never load it. Navigations through `next/navigation`'s router do not show it yet.
- **Rules that hold.** `apps/web/design.md` and the `summit-ui` skill record the `text-primary` rule. `tests/stack/ui-policy.test.ts` enforces it and rejects removed tokens, doubled opacities, chart colours outside chart marks and chart tokens the theme lacks. These checks now also read `.ts` helpers, where the avatar palette had hidden from the `.tsx`-only checks.
- **Untouched.** The marketing landing keeps its colours; no file under `marketing/` or `(marketing)` changes.

## Verification

- [x] Tests were added or updated first: policy guards for `text-primary`, colour roles and the progress bar's placement, each shown to fail on a planted violation
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes: not run, the local Docker stack was kept stopped
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [x] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests

- `bun run lint`: 0 errors (warnings only), stylelint clean
- `bun run test:unit`: 2451 pass, 29 skip, 0 fail across 403 files
- `bun run typecheck`: passes
- `bun run build`: passes

- Token audit over every theme pair: 0 text pairs under WCAG 4.5:1 or APCA Lc 60 in either theme; every colour inside sRGB. Remaining flags are decorative section and tool-surface borders and the light `chart-1` series, left as they are.
- Light and dark screenshots of sign-in, patients, scheduling settings, the Edit location dialog and the clinic mark were checked during the work; not re-shot after the final dark-mode tuning.

## Architecture and security impact

- New dependency `nextjs-toploader` with `nprogress` and `prop-types`, recorded in `PROVENANCE.md` with owner and purpose. It renders only after `AuthGuard` resolves an authenticated session.
- No API, tenancy, authorization, clinical-data or deployment change.
- `.agents/skills/summit-ui/SKILL.md` gains the `text-primary` rule, as requested.
- Deferred: the marketing landing's own colours (preserved lift, exempt from app policy), decorative section borders, and switching programmatic navigations to the toploader's router.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/242?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793807645&installation_model_id=432349&pr_number=242&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F242&signature=9b376a8e6940a2481d1dc28b32c4ae85322e69cfff83ed5cd605f727bac6c0fb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
