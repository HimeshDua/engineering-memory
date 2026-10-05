<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-333",
  "title": "Summit Frontend Improvements",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "sdev-333-frontend-improvements",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\sdev-333-frontend-improvements",
  "claimId": "43ac488a-f4b2-4a43-ab63-819fc06eb0b3",
  "startedAt": "2026-10-05T16:56:48.5333632+05:00",
  "updatedAt": "2026-10-05T19:51:59.7284844+05:00",
  "completedAt": null,
  "fixCount": 11,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct ticket on a new branch from origin/dev. SDEV-285 (navigation journey), SDEV-339 (public booking), historical SDEV-314 and SDEV-260, and PRs 7 (docs foundation) and 9 (local environment setup) are unrelated keyword hits.",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
