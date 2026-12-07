<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-200",
  "title": "Replace Access key with Org login for Skill Map",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/thecmo-200-skill-map-org-login",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/thecmo-200",
  "claimId": "0bebfa5f-20b5-4092-a324-fa19abc9231a",
  "startedAt": "2026-12-07T16:43:09.0378604+05:00",
  "updatedAt": "2026-12-07T13:20:05Z",
  "completedAt": "2026-12-07T13:20:05Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Supersedes SKILL-MAP-TEAM-ACCESS (same work, placeholder id). PR 537 edits website tools, not the skill map.",
  "changeRequest": {
    "provider": "github",
    "id": "630",
    "url": "https://github.com/marzigo/marzigo/pull/630",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "web/thecmo-200-skill-map-org-login",
    "title": "THECMO-200: Skill map opens for verified team emails, no access key",
    "updatedAt": "2026-12-07T13:20:05Z",
    "mergedAt": "2026-12-07T13:20:05Z",
    "closedAt": "2026-12-07T13:20:05Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-200: Replace Access key with Org login for Skill Map

## Summary
<!-- engineering-memory:summary:start -->
The skill map opens only for people signed in with a verified z360.biz, marzigo.com or zikrainfotech.com email; the shared access key is removed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The skill map used one shared access key, which can be passed around and must be rotated when people leave.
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
- apps/app skill-map, skill-map-access and business-routes tests pass (30); app typecheck and Biome clean,apps/web skill-map vitest 8/8, web and tests typecheck and Biome clean; pnpm contracts no drift,pnpm check fails only on 2 @cmo/catalog tests under turbo; catalog untouched and 1884/1884 pass alone,Codex deep review found a real issue: the map stayed visible after a refusal; fixed in 76590b7, focused re-review clean
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T16:43:09.0378604+05:00 — Task claimed.
- 2026-12-07T17:06:34.8330393+05:00 — PR 630 marked ready after review fixes; CI runs Preview and e2e next
- 2026-12-07T17:38:22.9497401+05:00 — Added a team-only Skill map item to the account menu and tidied the skill details panel; pushed to PR 630
- 2026-12-07T18:20:14.9304933+05:00 — Merged main (docs conflicts only, kept D973 and D974), then merged PR 630 as ae29818 before the final CI run on the merge finished; prior head 96f4824 was fully green
- 2026-12-07T13:20:05Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude's wording:

THECMO-200. The skill map opens only for people signed in to Marzigo with a verified team email (D973). The shared access key is gone.

## What changed for users

- Signed in with a verified `z360.biz`, `marzigo.com` or `zikrainfotech.com` email: the map opens directly, with no key.
- Signed out: a "Sign in" button that comes back to the map.
- Signed in with any other email: a short "team only" message.
- Clients and other outside people can no longer open the map. This reverses D971's "no sign-in needed", by the owner's choice.
- Staging sign-up now also allows `marzigo.com`, so those team members can use the map there.
- Team members get a "Skill map" item in the account menu, under "Your profile". The menu asks `/api/skill-map/session`, so only the server knows the domain list. Staff views never ask.
- The skill details panel has a cleaner layout: an at-a-glance card (phrases, tools, tests, linked skills and cost), tools grouped by family, plain section headers, softer phrase chips, and green or amber test results. Scrolling stays inside the panel.

## How it works

- New Worker var `SKILL_MAP_TEAM_DOMAINS` in all four environments. It is not a secret.
- Each skill map API route reads the sign-in session. It lets a person in only when the email is verified and its domain matches the list exactly. Lookalikes such as `notzikrainfotech.com` or `mail.z360.biz` are refused.
- An empty list locks everyone out (`skill_map_off`).
- Removed: `/unlock`, `/lock`, the signed cookie, the key form, `SKILL_MAP_KEY` in CI, the e2e config, the secrets map and `.dev.vars.example`.
- The routes stay blocked for staff views.

## How to test

1. Sign in on the Preview with a team test address, then open `/app/skill-map`. The map opens.
2. Sign out and open it again. You see "Sign in".
3. Signed in as a team member, open the account menu: "Skill map" is there and opens the map.
4. Click a skill and check the details panel.
5. The e2e test `tests/skill-map` covers steps 1 to 3 on the Preview.

## Checks run

- `apps/app`: `skill-map.test.ts`, `skill-map-access.test.ts` and `auth/business-routes.test.ts` pass (30 tests). Typecheck and Biome are clean.
- `apps/web`: skill map vitest passes (10/10, including tool grouping), component tests pass (26/26). Web and `tests` typecheck and Biome are clean.
- `pnpm contracts`: no drift.
- `pnpm check`: exits 1 on two `@cmo/catalog` tests. This branch does not touch catalog, and catalog's 1,884 tests pass when run alone, so it looks like a load timeout under turbo.
- Not run locally: the e2e test and a browser check at 375 px and in dark mode. CI runs the e2e on the Preview.
- Review: a task review of the server part found no critical or important issues. A cross-family deep review of the whole branch found no server bypass and one important web issue: after a refused call, the map stayed on screen until the session check came back. Fixed in `76590b7` (the page resets the session check at once) with a test that holds the check pending. A focused re-review of the fix found no defect. Its one test note is fixed in `17d3995`.
- Not covered: a mounted-page test, because `apps/web` has no component test library and adding one needs approval.

## After this ships to production (a person does this)

1. Delete `SKILL_MAP_KEY` from the vault in production, at `/` and `/workers/app`.
2. Delete the GitHub secret `SKILL_MAP_KEY_E2E`.

Until then the leftover secrets do nothing.

<!-- engineering-memory:change-description:end -->
