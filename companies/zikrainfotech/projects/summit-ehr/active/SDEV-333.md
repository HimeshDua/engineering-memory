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
  "updatedAt": "2026-10-05T18:15:22.1447796+05:00",
  "completedAt": null,
  "fixCount": 6,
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
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Applied user-supplied shadcn Playground Mist/Blue/Blue light and dark values to globals.css unchanged; theme fixture, design.md and PROVENANCE updated.
2. Reverted form-control borders and focus rings to stock Mira (border-input, ring-ring/30 or /50) in input, textarea, select, combobox, input-group, checkbox, radio-group, button, toggle, scroll-area and tabs; removed the --field-border token; global :focus-visible outline kept for non-shadcn elements; manifest hashes re-recorded for the eight edited registry snapshots.
3. Primary set to logo blue #1B97E2 (oklch 0.65 0.15 242.926) in both modes; white primary-foreground is 2.93:1 on it, decision pending (dark foreground vs darker fill).
4. Token-role fixes per design.md: 14 opacity-made text/icon colours replaced with text-foreground/text-muted-foreground/text-background; ring used as static selection in template editors and consent designer replaced with primary; border-input on a colour swatch replaced with border-border; composer shine uses --primary instead of --chart-5.
5. Theme rebuilt on the logo hue 242.926 from a user-supplied 9-step OKLCH ramp (500 = #1B97E2): primary exact in both modes with ramp-950 dark text (4.99:1); neutrals keep Mist L/C at the logo hue; ring 700 light / 500 dark; charts 300-900 light, reversed 100-700 dark; light muted/muted-foreground/canvas adjusted in L only; light destructive-foreground now var(--background). No new variables; ui-tokens, design-theme, ui-policy, mira tests pass.
6. text-primary as text (3.19:1 on white with the logo primary) replaced: links and the button link variant are underlined text-foreground; labels and eyebrows use foreground or muted-foreground; tinted number/icon tiles, drag ghosts, patient-field tones and merge chips use info-bg/info-fg/info-border; calendar today markers use a primary underline; icons and the large intake heading keep text-primary. Button manifest hash re-recorded.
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
