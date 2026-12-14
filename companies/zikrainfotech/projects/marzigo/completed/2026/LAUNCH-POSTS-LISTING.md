<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-POSTS-LISTING",
  "title": "Bulk posts for two accounts, IG and FB connect help, GBP paths",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/posts-listing",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-posts",
  "claimId": "1a21f685-bc5a-41af-9a85-b1477658b4ad",
  "startedAt": "2026-12-14T18:09:17.0720139+05:00",
  "updatedAt": "2026-12-14T18:29:55Z",
  "completedAt": "2026-12-14T18:29:55Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix for one area; files kept apart from open PRs 720 to 725 and the other launch branches",
  "changeRequest": {
    "provider": "github",
    "id": "736",
    "url": "https://github.com/marzigo/marzigo/pull/736",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "launch/posts-listing",
    "title": "Launch posts and listing: two accounts per network, connect help, no-profile path",
    "updatedAt": "2026-12-14T18:29:57Z",
    "mergedAt": "2026-12-14T18:29:55Z",
    "closedAt": "2026-12-14T18:29:55Z"
  }
}
engineering-memory:metadata:end -->

# LAUNCH-POSTS-LISTING: Bulk posts for two accounts, IG and FB connect help, GBP paths

## Summary
<!-- engineering-memory:summary:start -->
A business with two accounts on one network can bulk post with a plain reason when a row is unclear, Instagram and Facebook say what they need before and after connect, and a founder with no Google Business Profile gets a path to create one.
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
- D1144: target problems carry owner words; bulk summary repeats the first row reason; calendar skill names the account per row,D1145: CONNECT_NEEDS line before Instagram and Facebook connect; failed connect names the need (reason codes unverified),D1146: no-profile state links to business.google.com/create and Check again,D1147: gbp-posts reads schedule.list; weekly report ends listing numbers 3 days back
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
- Worker: app social 112, web zernio 30, location-choice 2, skills 74, offline eval 31 cases and routing 12 of 12, tsc and biome clean,Lead review: diff read, owner texts are plain words; e2e and screenshots for 4 changed screens not done
- Opus high rereview: P2 Instagram copy required a Facebook Page (Zernio default is Instagram Login), P2 no e2e, P3 article and name cap; all fixed; social 113, zernio 30, location-choice 2, e2e cases typechecked not run
- Preview e2e: the zernio-connect Instagram failure text was stale after D1145 (an unreadable reason now says what Instagram needs); test updated to the unit-pinned text (956e669f3); OpenAI ads page test fix copied from PR 738; main merged; tests tsc, biome and web zernio unit tests (30) pass
- Merged main twice before merge (PR 746 landed meanwhile), docs only; skills index unchanged, contracts no drift; check job passed on f15ad80a6
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T18:09:17.0720139+05:00 — Task claimed.
- 2026-12-14T18:09:17.6788894+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T18:27:33.2271646+05:00 — Commits 3b66e301a, b367d80a2, b3cd7412a, 890b1f3f7 on launch/posts-listing; not pushed
- 2026-12-14T23:28:45.5356824+05:00 — Himesh asked to merge all six launch PRs one by one; 736 merged third with a merge commit after its check job passed on 46c369fa3
- 2026-12-14T18:29:55Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **Bulk posts work for two accounts on one network.** The calendar skill names the account per row (`targets` with `account_id`) when a business has more than one, and the bulk summary repeats the row's real reason in plain words, for example "Row 2: This business has 2 Instagram accounts (Juniper Street Bakery and Juniper Street Cafe), and the post does not say which one to use." It used to say "Row 1 has a problem." (D1144)
- **Instagram and Facebook say what they need.** Before Connect: Instagram needs a Business or Creator account (Marzigo uses Zernio's default Instagram Login, which needs no Facebook Page), and Facebook needs a Page. After a failed connect from the app page or a network screen, the error names the need and the next step. (D1145)
- **A founder with no Business Profile has a way forward.** The locations section links to Google's "Create a Business Profile", says verification can take a few days, and offers "Check again". (D1146)
- **Skills match the tools.** Business Profile posts are read from `schedule.list`, and the weekly report ends listing and Search Console numbers 3 days back, since Google fills them in late. (D1147)

No price change. No migration.

## How to test

1. A business with two Instagram accounts: send a two-row bulk calendar, one row with `targets`, one with only `platforms`. The dry run names row 2's reason. After naming the account, one yes schedules both rows to the right accounts.
2. Connections, Instagram: the needs line shows under the sign-in row. A connect that fails (not a cancel, which keeps its own words) names what Instagram needs.
3. Business Profile with a Google login that manages no location: the create path shows.

## Screens changed

- Connections, Instagram and Facebook pages: a "needs" fact row.
- Social accounts: a line under Posting accounts, and the failed-connect error text.
- Business Profile, Locations: the no-profile state.

New e2e cases: a Google login with no Business Profile (`tests/ads-connect/gbp-locations.e2e.ts`, 375 px, light and dark, axe) and the Instagram needs line (`tests/connections/one-click.e2e.ts`). Typechecked, not run locally. Screenshots: to add from the Preview.

## Checks run

- apps/app `social.test.ts` 113 (two-account bulk test, and a five-account test whose reason stays whole); web `zernio.test.ts` 30, new `location-choice.test.tsx` 2; skills 74; offline evals for the three skills 31 cases, routing 12 of 12; `tsc` and Biome clean.
- Not run: e2e, `pnpm check`, a browser.

## Review

Opus 5.5 high reviewed the branch: no P1. Fixed: the Instagram line named a Facebook Page that Instagram Login does not need (P2, checked against docs.zernio.com/platforms/instagram), missing e2e for the changed screens (P2), "a Instagram" in the owner text, and a long list of account names cutting off the reason. Then merged main.

## Follow-ups and questions

- Zernio documents no failure reasons for an Instagram or Facebook posting connect. One real failed connect on staging would show which codes arrive.
- A failed connect started from the unfocused social accounts grid names no network, so its error gives no need; the line above the grid still does.
- An account name with an underscore (`@juniper_bakery`) can still hide the summary line on the Activity page.
- A Business Profile connect that fails because the login has no profile still gets generic words.

<!-- engineering-memory:change-description:end -->
