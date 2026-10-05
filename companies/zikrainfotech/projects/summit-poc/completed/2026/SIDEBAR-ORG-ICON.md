<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "SIDEBAR-ORG-ICON",
    "title":  "Show organization logos in sidebar switcher list",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/sidebar-org-icon",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktree\\sidebar-org-icon",
    "claimId":  "427395bf-f327-43df-a3ce-8e284fe53922",
    "startedAt":  "2026-08-18T22:30:49.3889104+05:00",
    "updatedAt":  "2026-08-18T22:37:16.5595066+05:00",
    "completedAt":  "2026-08-18T22:37:16.5595066+05:00",
    "fixCount":  4,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# SIDEBAR-ORG-ICON: Show organization logos in sidebar switcher list

## Summary
<!-- engineering-memory:summary:start -->
Sidebar All Organizations now shows each org logo when one exists, using logoUrl from getMyOrgs instead of a current-org-only query.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The sidebar organization switcher shows a letter avatar for orgs that already have a logo image. The selected-org trigger renders the logo, but the All Organizations list does not.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The selected-org trigger fetched organizations.getLogoUrl for the current org only. The All Organizations list always rendered a letter avatar from the org name and never received logoUrl, even when logoFileId existed.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Resolve each org logo in getMyOrgs and render image-or-letter from org.logoUrl in the switcher list and trigger, instead of a current-org-only getLogoUrl query.
- Resolve logo URLs in orgMembers.getMyOrgs so every switcher row has the same image data as the current-org trigger, and share one OrgSwitcherAvatar helper for image-or-initials rendering.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. getMyOrgs now returns logoUrl from Convex storage for orgs with logoFileId, otherwise null.
2. 2. OrgSwitcherAvatar renders the image when logoUrl exists and a letter fallback otherwise; workspace and admin switcher lists and triggers both use it.
3. getMyOrgs now returns logoUrl from storage when logoFileId is set, otherwise null.
4. Sidebar All Organizations and admin org lists render OrgSwitcherAvatar from org.logoUrl instead of a letter-only fallback.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- convex/orgMembers.ts getMyOrgs; src/components/layout/org-switcher-avatar.tsx; src/components/layout/app-sidebar.tsx; dashboard and super-admin layout-client org types
- convex/orgMembers.ts getMyOrgs; src/components/layout/app-sidebar.tsx; src/components/layout/org-switcher-avatar.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test convex/orgMembers.test.ts src/components/layout/__tests__/org-switcher-avatar.test.ts src/components/layout/__tests__/app-sidebar.onboarding.source.test.ts — 123 pass, 0 fail. biome check on touched files — clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-18T22:30:49.3889104+05:00 — Task claimed.
- 2026-08-18T22:34:02.7963541+05:00 — Root cause confirmed in app-sidebar and getMyOrgs. Writing failing tests before the fix.
- 2026-08-18T22:36:57.7078389+05:00 — Fix complete on fix/sidebar-org-icon in .worktree/sidebar-org-icon. Not committed or pushed.
- 2026-08-18T22:37:16.5595066+05:00 — Task closed as completed: Sidebar switcher list now renders organization logos when logoUrl is present and keeps the letter fallback otherwise. Work remains local and uncommitted.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Render each organization logo in the sidebar All Organizations list when the org has an image, and keep the letter fallback only when no image exists.
<!-- engineering-memory:change-description:end -->
