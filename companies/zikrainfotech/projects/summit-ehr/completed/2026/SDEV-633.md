<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-633",
  "title": "Changelog UI improve: timeline layout for What's new",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-633-changelog-timeline",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-633",
  "claimId": "96aa52b2-1971-4f76-b8f2-72c7c3e8527a",
  "startedAt": "2026-11-23T17:57:29.9768660+05:00",
  "updatedAt": "2026-11-23T14:37:48Z",
  "completedAt": "2026-11-23T14:37:48Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or active task touches apps/web changelog or whats-new; matches are unrelated branches",
  "changeRequest": {
    "provider": "github",
    "id": "999",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/999",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-633-changelog-timeline",
    "title": "SDEV-633: What's new as a timeline, with bold note titles and a version list on wide screens",
    "updatedAt": "2026-11-23T14:37:51Z",
    "mergedAt": "2026-11-23T14:37:48Z",
    "closedAt": "2026-11-23T14:37:48Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-633: Changelog UI improve: timeline layout for What's new

## Summary
<!-- engineering-memory:summary:start -->
What's new now reads as a timeline: version and date in a rail, bold first line per note, and a version list on wide screens.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
What's new was one narrow column of plain bullets; notes were hard to skim and wide screens were mostly empty.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Direction A Timeline picked from four artifact prototypes (https://claude.ai/artifact/R4g6RiDzZHYvSdSHYJ8vzm); round 2 added wide, dark and dialog views
- Titles come from the first sentence of existing CHANGELOG items, so no new data or format
- Version list only at 1600px+ and with more than one release; no scroll-spy highlight for now
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. ReleaseList timeline layout with rail, line, dot and Latest chip; stacked layout for the dialog
2. splitNote handles abbreviations, closing quotes and iOS-style words (from Codex review)
3. Timeline line and dot use left-1/2 so RTL keeps them aligned (from Codex review)
4. Dialog hides a lone release heading visually to stop repeating the version
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/changelog/release-list.tsx
- apps/web/src/components/changelog/release-notes-text.ts
- apps/web/src/components/changelog/whats-new-dialog.tsx
- apps/web/src/app/(staff)/whats-new/_components/whats-new-page.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test --isolate src/components/changelog: 31 pass; tsc, biome, ui-policy test, lint:css and release:check pass
- Codex second opinion (gpt-6.1-sol medium): found 2 real issues (sentence split, RTL), both fixed; bold fixes suggestion rejected by design
- Before and after shots taken on :3000 at 1440, 1920, 390 and the dialog; container files restored to dev after
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-23T17:57:29.9768660+05:00 — Task claimed.
- 2026-11-23T18:08:36.8422645+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-633-before.png
- 2026-11-23T18:08:40.5460727+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-633-after.png
- 2026-11-23T18:08:44.3179812+05:00 — Wide before/after: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-633-before-wide.png and SDEV-633-after-wide.png
- 2026-11-23T18:08:48.0810810+05:00 — Dialog before/after: C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-633-before-dialog.png and SDEV-633-after-dialog.png
- 2026-11-23T18:08:51.6562896+05:00 — PR 999 opened with before/after screenshots in the description
- 2026-11-23T18:23:10.3154088+05:00 — Ready for review: PR 999 waits on a reviewer
- 2026-11-23T19:51:42.9984144+05:00 — PR 999 merged into dev on 2026-11-23; task complete
- 2026-11-23T14:37:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
What's new now reads as a timeline. Each release hangs its version and date in a rail beside its notes, and each note leads with its first sentence in bold, so the page is easy to skim. On wide screens the empty right margin lists every version to jump to. The release summary dialog uses the same note style.

## Screenshots

At 1440 wide.

| Before | After |
|---|---|
| <img width="480" alt="Before: one narrow column of plain bullets under each version" src="https://github.com/user-attachments/assets/a97e1739-7a33-4414-9616-b470057ae38c" /> | <img width="480" alt="After: version and date in a rail with a line and dot, bold first sentence per note, ticks on fixes" src="https://github.com/user-attachments/assets/7f4ea930-0f41-4b52-878b-0f3abbfc6df4" /> |

At 1920 wide, the version list fills the right margin.

| Before | After |
|---|---|
| <img width="480" alt="Before: the narrow column leaves most of a wide screen empty" src="https://github.com/user-attachments/assets/70162eb6-f09f-46ce-89bb-9f0d177569c8" /> | <img width="480" alt="After: the notes keep a reading width and a Versions list sits on the right" src="https://github.com/user-attachments/assets/03e6cf71-d012-4872-83e0-6e41c4f6d6d6" /> |

The release summary dialog. A single release no longer repeats its version under the title.

| Before | After |
|---|---|
| <img width="480" alt="Before: dialog with plain bullets and the version shown twice" src="https://github.com/user-attachments/assets/2499586c-bf97-43ba-a2db-f58604b1b90f" /> | <img width="480" alt="After: dialog with bold first lines and ticked fixes, version shown once" src="https://github.com/user-attachments/assets/fcf83b63-2905-4d50-ba48-558cd8ff092e" /> |

On a phone the rail folds into a line above each release.

<img width="300" alt="Phone: version, date and Latest on one line above the notes" src="https://github.com/user-attachments/assets/9b3536ab-f31d-4b3d-abff-1dd6d7ec652e" />

## What changed

- `release-list.tsx`:
  - `ReleaseList` takes `layout`: `timeline` (the page, the default) or `stacked` (the dialog).
  - Timeline: version and date in a right-aligned rail from `sm` up, a line and dot beside them, "Latest" on the newest release. Below `sm` the rail sits above the notes.
  - New and Big changes show a bold title with the rest muted under it. Fixes show a tick and the title in regular weight.
  - `ReleaseIndex`: jump links to each release (`#release-0-2-0`).
  - In the dialog, a lone release keeps its heading for screen readers only, since the dialog description already names the version.
- `release-notes-text.ts`: `splitNote` takes a note's first sentence as its title. It skips abbreviations like "Dr." and handles closing quotes and "iOS"-style words. `releaseAnchor` builds the anchor ids.
- `whats-new-page.tsx`: a 3xl column, and from 100rem (1600px) a second column with the sticky version list.
- A release note for this change.

## Review notes

- No new data. Titles come from the first sentence that CHANGELOG.md already has, so new release notes should open with a short sentence. Some current notes open with a long one (the 0.2.0 fax note), which makes a long title.
- The version list shows only at 1600px and wider, and only with more than one release. Below that the page is one column.
- The version list has no "current section" highlight. Scroll tracking felt like more code than two releases need today.
- The 0.1.0 Rx badge note uses em dashes. I left shipped notes alone because `release:version` owns CHANGELOG.md.

## Review order

1. `apps/web/src/components/changelog/release-notes-text.ts` and its test
2. `apps/web/src/components/changelog/release-list.tsx`
3. `apps/web/src/app/(staff)/whats-new/_components/whats-new-page.tsx`
4. `apps/web/src/components/changelog/whats-new-dialog.tsx` and the dialog test

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798031244&installation_model_id=432349&pr_number=999&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F999&variant=see_it_in_action&signature=5d9aa2d2c4c543f5bc7bfbc512b0670f6aac1618656f22e209512a7c470a3c17"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-light.svg"><img alt="See it in action" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark-3x.png" width="132" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/999?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
