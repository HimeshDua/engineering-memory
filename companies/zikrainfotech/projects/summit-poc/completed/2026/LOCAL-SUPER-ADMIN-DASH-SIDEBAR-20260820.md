<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "LOCAL-SUPER-ADMIN-DASH-SIDEBAR-20260820",
    "title":  "Super admin dashboard landing and sidebar role signalling",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/super-admin-dashboard-sidebar",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix\\super-admin-dashboard-sidebar",
    "claimId":  "675c201e-d844-4e96-b1f9-699d4a97f609",
    "startedAt":  "2026-08-20T23:01:07.9742303+05:00",
    "updatedAt":  "2026-08-22T10:08:05Z",
    "completedAt":  "2026-08-22T10:08:05Z",
    "fixCount":  11,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Carries forward the uncommitted tail of LOCAL-SUMMIT-UI-TOKEN-POLISH-20260820, whose shipped work merged in PR 15 and which is now closed. Distinct from LOCAL-PORT-ANALYTICS-DASHBOARD-20260818, which redesigns the clinic analytics dashboard and shares no files with the super-admin landing or the sidebar. Claimed against a placeholder branch and worktree because fix/super-admin-dashboard-sidebar and its worktree already existed; a rebind binds the record to the real checkout.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "17",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/17",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "fix/super-admin-dashboard-sidebar",
                          "title":  "fix: lighten super admin dashboard and clarify super admin naming",
                          "updatedAt":  "2026-08-22T10:08:05Z",
                          "mergedAt":  "2026-08-22T10:08:05Z",
                          "closedAt":  "2026-08-22T10:08:05Z"
                      }
}
engineering-memory:metadata:end -->

# LOCAL-SUPER-ADMIN-DASH-SIDEBAR-20260820: Super admin dashboard landing and sidebar role signalling

## Summary
<!-- engineering-memory:summary:start -->
Presentation and naming pass on the super-admin surfaces. The platform landing hero was lightened from a solid brand fill to brand-soft, the landing was renamed Super dashboard everywhere it is referenced, and the redundant Super Admin badge was removed from the sidebar user menu. Token-only, no data or authorization change. Carried forward from the merged UI polish branch into its own worktree.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Super admin org table showed extra columns and a View button that did nothing. Dashboard copy explained the role instead of listing orgs.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
View was an unbound Button. Table rendered slug, duplicate members, 14-day intake counts, and last activity. Page subtitles were leftover marketing copy. Avatar chips used hex colors.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The hero moved from a solid --brand fill to --brand-soft with a --brand-border outline, which supersedes the earlier decision to hold it at sky-600. That contrast ceiling only existed while the copy sat on a brand fill; on brand-soft the text switches to --foreground and --muted-foreground, so lightening no longer trades away legibility. Inset tiles became --card on --brand-border for the same reason: a translucent white wash has nothing bright left to sit on.
- The shape variant switch was deleted rather than kept for later. Nothing paints on a brand fill anymore, so the ring track is stroke-brand-border and the data stroke is stroke-chart-1 with no on-brand branch to maintain.
- Platform was renamed Super dashboard in the sidebar item, breadcrumb leaf, command palette entry and page heading, with Super admin as the breadcrumb root and sidebar group label, because Platform read as just another clinic dashboard. The subtitle now states the view covers every organization on Summit rather than a single clinic. The sidebar user menu badge was dropped as redundant with that group label, taking the orphaned ShieldCheck import with it; Badge stays imported because nav items still use it for inbox and session counts.
- Do not add a column picker. Extra fields were removed from the table instead.
- Org avatar colors use globals.css tokens, not hex literals.
- Keep only platform-summary math tests. Drop source-scanning landing tests.
- View opens a column menu. Default org list shows members, intakes 14d, last activity, status, and created. Slug, Active 14d, and Idle stay off until toggled.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. platform-stats.tsx: PlatformHero is border-brand-border bg-brand-soft text-foreground, PlatformHeadline labels and captions are text-muted-foreground, PlatformInset is border-brand-border bg-card, and the ShapeVariant type with its RING_STROKE and LINE_STROKE maps was removed in favour of fixed stroke-brand-border and stroke-chart-1.
2. admin/page.tsx: the heading Platform became Super dashboard, the subtitle now names the cross-organization scope, and the dropped variant props were removed from StatRing and StatSparkline.
3. Naming aligned across app-sidebar.tsx, admin-sidebar.tsx, admin-breadcrumbs.tsx and admin-command-palette.tsx: nav item and palette entry read Super dashboard, breadcrumbs read Super admin then Super dashboard, and the palette keywords gained super dashboard.
4. app-sidebar.tsx: the Super Admin badge block was removed from AdminSidebarUserMenu, so the menu now goes avatar with name and email, separator, Theme, Sign Out.
5. The work was moved off the merged branch: git diff from the main checkout was applied with git apply --3way into a new worktree at worktrees/super-admin-dashboard-sidebar on fix/super-admin-dashboard-sidebar, cut from origin/dev at 029b16d6, then the seven files were restored in the main checkout so the change lives in exactly one place.
6. Removed slug, members, Intakes 14d, Active 14d, and Last Activity columns.
7. Removed the inert View and Columns toolbar buttons.
8. Dropped leftover Super dashboard and Recent organizations subtitles.
9. Switched org avatar colors to success, warning, chart, and brand tokens.
10. Removed breadcrumb comments and reduced landing tests to summary arithmetic.
11. Wired View to toggle every hidable org column and added an Idle column for clinics quiet for 14 days.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Worktree worktrees/super-admin-dashboard-sidebar on branch fix/super-admin-dashboard-sidebar, 7 files, all still uncommitted. Super admin: page.tsx, _components/platform-stats.tsx, _components/admin-sidebar.tsx, _components/admin-breadcrumbs.tsx, _components/admin-command-palette.tsx and the platform-landing test. Shared layout: src/components/layout/app-sidebar.tsx, whose AdminSidebarUserMenu lost the role badge. Visual and wording only.
- Super admin dashboard page and organizations list table.
- Org columns, toolbar, avatar, breadcrumbs, sidebar, and platform stats.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Inside the new worktree after a fresh bun install of 1360 packages: biome check across src/app/(super-admin)/admin plus app-sidebar.tsx reported 24 files, exit 0, no fixes applied, and bun test on the admin test folder reported 156 pass, 0 fail, 272 assertions across 3 files. The landing test pins the new hero classes and asserts the hero carries no brand-foreground or on-brand class.
- The move itself was verified rather than assumed: the worktree diff against HEAD was written out and compared byte-for-byte with the source patch and came back identical, and the main checkout reported a clean status afterwards. Typecheck was deliberately not run, per the standing instruction to leave it until asked.
- Gap to close: the lighter hero and the trimmed user menu were read back in source but never re-checked on screen, because the dev servers had been stopped earlier and browser tooling was unavailable in this session. The repo standard is browser verification for UI work.
- Biome clean on the admin surface plus app-sidebar.tsx (24 files); admin suite 156 pass / 0 fail; bun run typecheck reports no errors. UI still unverified in a browser.
- Biome check on edited files passed.
- bun test platform-landing.test.ts: 5 pass.
- bun run typecheck passed after clearing a corrupted Next generated types file.
- Pushed commits 7b26b565 and af577905 to origin/fix/super-admin-dashboard-sidebar.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-20T23:01:07.9742303+05:00 — Task claimed.
- 2026-08-20T23:01:41.1856797+05:00 — Task rebound: The branch fix/super-admin-dashboard-sidebar and its worktree under worktrees/ already existed when the record was created, so the claim used a placeholder; binding the record to the real branch and worktree.
- 2026-08-20T23:06:06.4764239+05:00 — Nothing is committed yet. The seven files sit uncommitted in worktrees/super-admin-dashboard-sidebar on fix/super-admin-dashboard-sidebar, which tracks origin/dev at 029b16d6; the source patch is kept at .git/admin-dashboard-sidebar.patch and the main checkout is clean on the merged fix/ui-polish-admin-previsit-checkin. Next steps for whoever picks this up: verify the two surfaces in a browser, commit on the new branch, then open a PR against dev.
- 2026-08-21T12:54:14.2664806+05:00 — Task resumed.
- 2026-08-21T15:08:19.2551256+05:00 — Committed as da210511 (7 files, +37/-73) and pushed to origin/fix/super-admin-dashboard-sidebar. Branch added no comments, so the comment-removal pass was a no-op; user chose to leave pre-existing dev comments intact.
- 2026-08-21T15:08:22.6061681+05:00 — Handoff: PR not yet opened; manual compare link is dev...fix/super-admin-dashboard-sidebar. Branch is 34 commits behind dev and will need dev merged in before it is mergeable.
- 2026-08-21T15:14:02.0946577+05:00 — Pushed. Open PR 17 against dev: https://github.com/Summit-EHR/summit-poc/pull/17
- 2026-08-21T16:12:37.9477600+05:00 — Task rebound: Corrected stale memory binding from the unregistered non-hidden worktrees/super-admin-dashboard-sidebar directory to the registered canonical .worktrees/fix/super-admin-dashboard-sidebar checkout.
- 2026-08-21T16:12:41.5426869+05:00 — Corrected the stored worktree path to .worktrees/fix/super-admin-dashboard-sidebar after verifying it is the registered Git worktree for branch fix/super-admin-dashboard-sidebar.
- 2026-08-22T10:08:05Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Flatten the platform hero to a soft brand surface with neutral text so it reads lighter while keeping AA contrast, rename Platform to Super dashboard across the sidebar, breadcrumbs, and command palette, and drop the redundant Super Admin badge from the sidebar user menu.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/17"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1789843063&installation_model_id=432349&pr_number=17&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F17&signature=8fe3348814c0a0539589877f32a177286bdf985cfe6099301855158bce876d90"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
