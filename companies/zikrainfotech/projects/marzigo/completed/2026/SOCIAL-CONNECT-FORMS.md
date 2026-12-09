<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SOCIAL-CONNECT-FORMS",
  "title": "Show Bluesky, Telegram and WordPress connect forms on their app page",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ui/inline-social-forms",
  "worktree": "/home/hems/projects/marzigo",
  "claimId": "c5882578-60b8-475e-87bb-196d6d2d4bc0",
  "startedAt": "2026-12-10T03:50:08.7157804+05:00",
  "updatedAt": "2026-12-09T23:53:52Z",
  "completedAt": "2026-12-09T23:53:52Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 676, other matches are unrelated",
  "changeRequest": {
    "provider": "github",
    "id": "678",
    "url": "https://github.com/marzigo/marzigo/pull/678",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/inline-social-forms",
    "title": "Connections: show Bluesky, Telegram, WordPress and account connect steps on the app page",
    "updatedAt": "2026-12-09T23:53:55Z",
    "mergedAt": "2026-12-09T23:53:52Z",
    "closedAt": "2026-12-09T23:53:52Z"
  }
}
engineering-memory:metadata:end -->

# SOCIAL-CONNECT-FORMS: Show Bluesky, Telegram and WordPress connect forms on their app page

## Summary
<!-- engineering-memory:summary:start -->
Bluesky, Telegram, WordPress and Google or Microsoft account apps show their connect step on their own Connections page at once, with no extra click or reload.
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
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc web and tests pass; biome clean; vitest web 46 passed,PR 678 check job passed; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T03:50:08.7157804+05:00 — Task claimed.
- 2026-12-10T03:50:13.1689394+05:00 — Task rebound: Session works in the main checkout
- 2026-12-10T03:56:10.9939426+05:00 — Bluesky, Telegram, WordPress and Google or Microsoft account steps show on the app page; forms moved to social-connect-forms.tsx,Codex Sol medium review found 3 real issues (stale Telegram and account e2e steps, site and CRM naming since D846); all fixed
- 2026-12-09T23:53:52Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users
An app's own page under Connections now shows its connect step under the hero at once. There is no Connect click first, and no reload into the social accounts screen.
- **Bluesky:** the handle and app password form.
- **Telegram:** the bot code panel.
- **WordPress:** sign-in and application password side by side.
- **Google and Microsoft accounts:** the pick of which parts to connect.

"Connect another account" keeps its button, because a full form on an app you already use would be noisy.

Follow-up to #676, which did the same for ad apps.

## How it works
- The five step components move unchanged from `zernio.tsx` into `components/social-connect-forms.tsx`. The social accounts screen imports them back and behaves the same.
- `connectTile` takes `answered`, `environment` and `areas`, so a sign-in started on the app page goes straight to the vendor.
- Since D846, Wix, Webflow and the CRMs connect as Composio apps with no tile, so the site and CRM branch reaches WordPress only.

## How to test
1. Open Connections, then Bluesky. The form shows at once.
2. Open WordPress. Both ways to connect show.
3. Open Google account. The area ticks and the sign-in show.

## Checks run
- `tsc` for `apps/web` and `tests`: pass
- Biome on the changed files: pass
- Vitest web (connections, connection-kit, zernio, router, new connect-now): 46 passed
- Codex Sol review: 3 findings (two stale e2e steps and a misleading comment), all fixed
- e2e not run locally; the Preview runs the touched areas once this is ready.

## Follow-ups
- No e2e yet for an account sign-in that sends edited areas from the app page beyond `accounts.e2e.ts`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/678?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
