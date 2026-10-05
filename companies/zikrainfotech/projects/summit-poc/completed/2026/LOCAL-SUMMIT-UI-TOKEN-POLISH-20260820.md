<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "LOCAL-SUMMIT-UI-TOKEN-POLISH-20260820",
    "title":  "Token-only UI polish on admin, pre-visit, check-in and auth",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/ui-polish-admin-previsit-checkin",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc",
    "claimId":  "bfe240e6-b0a9-4107-bf3c-a34d20471f1f",
    "startedAt":  "2026-08-20T19:34:23.8009845+05:00",
    "updatedAt":  "2026-08-20T22:58:29.3459704+05:00",
    "completedAt":  "2026-08-20T22:58:29.3459704+05:00",
    "fixCount":  5,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct from the analytics/reputation dashboard redesign and the Plate editor split: this touches the super-admin platform landing, the pre-visit recording player, check-in and auth surfaces only, and shares no files with either open record. Claimed against a placeholder branch and worktree because the real branch already existed; a rebind binds it to the real checkout.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# LOCAL-SUMMIT-UI-TOKEN-POLISH-20260820: Token-only UI polish on admin, pre-visit, check-in and auth

## Summary
<!-- engineering-memory:summary:start -->
Token-only UI pass across the super-admin platform landing, the organization feature switchboard, the pre-visit recording player, the patient check-in room and the auth shell, plus a crash fix in the patients table. Colour now resolves through globals.css tokens everywhere, including the WaveSurfer canvas, which cannot read CSS custom properties and so had light-theme brand hexes baked in.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Three separate defects. The pre-visit waveform carried hardcoded light-theme brand hexes, so it was wrong in dark mode and drifted from globals.css on its own. The organization feature switchboard had no per-module toggle: a shared in-flight lock disabled all sixteen switches on every flip, the only working control turned all modules off at once, and disabled tiles were washed out so a deliberately lean clinic looked half broken. The patients table crashed when sorting by createdAt, a toolbar/URL-only field with no matching TanStack column.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The waveform hexes were unavoidable at the time because WaveSurfer paints to a canvas and cannot read CSS custom properties; the fix is to resolve the tokens at runtime with getComputedStyle rather than restate them. The switchboard lock was a single pending flag shared by all sixteen mutations instead of per-feature optimistic updates. The patients crash came from handing TanStack a sorting state naming a column id that does not exist on the table.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The waveform resolves --brand and --muted-foreground through getComputedStyle at create time and re-applies them from a useEffect keyed on next-themes resolvedTheme, because the canvas keeps whatever colours it was drawn with and will not repaint on a theme switch by itself.
- The unplayed waveform track is a neutral (--muted-foreground) rather than a lighter brand shade. The brand ramp inverts between themes, so two shades of brand would leave the unplayed track brighter than the played progress in dark mode.
- The admin hero is a flat bg-brand rather than a gradient into brand-deep, and its captions dropped the /75 opacity. Lightening past --brand (sky-600) was measured and rejected: sky-400 and sky-500 sit near 3.2:1 against brand-foreground even at full opacity, so anything lighter would need dark foreground text instead.
- Feature switches update optimistically per feature and Convex rolls back on failure, replacing the shared all-or-nothing lock. Off is styled as a normal chosen state rather than a degraded one.
- docs/seeder-ignored was added to tsconfig exclude. It is already covered by the .gitignore docs/* rule but the tsconfig include glob still pulled it in, which is where all 406 typecheck errors came from.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. recording-player.tsx: the WaveSurfer hexes 87B3F9 and 1478BC were replaced by a waveformColors helper that resolves --brand and --muted-foreground through getComputedStyle, spread into WaveSurfer.create, and re-applied via setOptions from a useEffect on resolvedTheme. The two bg-black video letterboxes became bg-brand-deep.
2. feature-switchboard.tsx: per-feature optimistic updates through withOptimisticUpdate replace the shared pending lock, the demo control is named Turn on/off demo mode rather than Turn off/Enable all, disabled tiles keep full-strength labels, and the whole tile is the click target.
3. Admin platform landing rebuilt around one brand hero: new platform-stats.tsx carries the hero, headline, inset tiles and two token-stroked shapes (a ring for a ratio, a sparkline for a series), and new platform-summary.ts holds the arithmetic so it is testable without rendering.
4. Patients table createdAt crash fixed by a new patient-table-sorting.ts that maps only real column ids into TanStack sorting state; createdAt stays toolbar and URL only and is applied in the filtered list instead.
5. tsconfig exclude gained docs/seeder-ignored, taking bun run typecheck from 406 errors to a clean exit in about 140 seconds.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Main checkout on fix/ui-polish-admin-previsit-checkin, 22 files. Super admin: page.tsx, _components/platform-stats.tsx (new), _components/org-columns.tsx, _lib/platform-summary.ts (new), organizations/[orgId]/_components/feature-switchboard.tsx. Dashboard: patients/page.tsx, patients/_lib/patient-table-sorting.ts (new), pre-visit/_components/recording-player.tsx and pre-visit-recording-panel.tsx, settings/workspace/team/page.tsx. Public: checkin/[token]/_components/live-room-ui.tsx and live-step.tsx. Auth: _components/auth-brand-panel.tsx, auth-content.ts, auth-shell.tsx. Plus tsconfig.json and four test files.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome check across the six edited areas and tsconfig.json: 158 files, exit 0, no fixes applied. bun test across the admin, patients, pre-visit and check-in test folders: 525 pass, 0 fail, 974 assertions over 30 files. bun run typecheck exit 0 after the tsconfig exclude.
- Verified live in the browser rather than assumed: the admin platform landing was checked in both themes after each lightening step, and the patient AI check-in room was reached by enabling the previsit flag for demo-clinic in the super-admin console and minting a session through devSeed:mintCheckInSession, since the clipboard read of the copied link was unavailable.
- Colour literals are pinned by test rather than by review: recording-player.test.tsx asserts the source carries no hex, rgb, hsl or oklch literal, that waveformColors reads --brand and --muted-foreground through getComputedStyle, and that the theme-change repaint effect is keyed on resolvedTheme. platform-landing.test.ts pins the flat bg-brand hero and the absence of text-brand-foreground/75.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-20T19:34:23.8009845+05:00 — Task claimed.
- 2026-08-20T19:34:44.3487882+05:00 — Task rebound: The branch fix/ui-polish-admin-previsit-checkin and its main checkout already existed when the record was created, so the claim used a placeholder; binding the record to the real branch and worktree.
- 2026-08-20T20:18:16.2352389+05:00 — Two commits on fix/ui-polish-admin-previsit-checkin, pushed to origin: 5aca6438 carries the UI work and the tsconfig exclude, 042cecac removes the explanatory comments the first commit introduced while keeping the biome-ignore and eslint-disable directives. dev had no new commits, so nothing was merged. No pull request is open yet.
- 2026-08-20T20:18:18.9348607+05:00 — Open follow-up: the tsconfig exclude only silences docs/seeder-ignored for typecheck. docs/seeder-ignored/full-seeder.ts still carries 406 real type errors, so it cannot be moved back under typecheck without being fixed first.
- 2026-08-20T22:04:29.9872802+05:00 — Task resumed.
- 2026-08-20T22:58:29.3459704+05:00 — Task closed as completed: Shipped and merged: PR 15 landed fix/ui-polish-admin-previsit-checkin in dev, so origin/dev now contains 042cecac. The record stays bound to the main checkout where that work was done. The uncommitted super-admin dashboard and sidebar tail was moved to fix/super-admin-dashboard-sidebar in a dedicated worktree and is tracked by LOCAL-SUPER-ADMIN-DASH-SIDEBAR-20260820. Still open there: docs/seeder-ignored/full-seeder.ts carries 406 real type errors behind the tsconfig exclude.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
