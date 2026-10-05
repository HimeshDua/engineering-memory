<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "GBP-REVIEWS-20260825",
  "title": "Google Business Profile reviews integration",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/google-business-profile-reviews",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\google-business-profile-reviews",
  "claimId": "d2a75a3c-236c-489a-a945-b99f13739eda",
  "startedAt": "2026-08-25T18:39:53.4992521+05:00",
  "updatedAt": "2026-08-31T19:08:28.2932949+05:00",
  "completedAt": "2026-08-31T19:08:28.2932949+05:00",
  "fixCount": 12,
  "relatedTaskIds": [],
  "overlapDecision": "Historical reputation dashboard work is already merged into dev. This task adds the separate Google Business Profile OAuth, sync, pagination, and reply integration.",
  "changeRequest": {
    "provider": "github",
    "id": "31",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/31",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/google-business-profile-reviews",
    "title": "feat(reputation): add Google Business Profile review management",
    "updatedAt": "2026-08-28T14:20:18Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# GBP-REVIEWS-20260825: Google Business Profile reviews integration

## Summary
<!-- engineering-memory:summary:start -->
Google Business Profile reputation branch cleanup is complete at pushed commit 820457a4. The branch uses one combined reputation feed, retains distinct security and provider coverage, does not modify tracked or ignored seeders, passes scoped Biome, 225 relevant tests, repository typecheck, and diff validation, and is clean with local HEAD matching origin.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Summit's reputation workspace lacked a secure, organization-scoped Google Business Profile connection, full-history review synchronization, mixed-source review feed, and authorized reply workflow.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The existing reputation model was centered on Summit feedback and legacy Google Places data. It had no durable encrypted Business Profile credentials, one-time OAuth transaction lifecycle, provider-owned review versioning, or source-aware reader and tagging contract.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Task 4 replaced public callback mutation and HMAC state trust with authenticated hash-only OAuth transactions: public begin/status/disconnect, internal claim/complete/consume, and encrypted-envelope-only completion.
- Keep the real Summit dashboard shell and ShadCN token system while matching the prototype information hierarchy and inline reply interaction.
- Reuse exact-range Convex summaries when current; only auto-generate when the selected range has eligible inputs, permission, and remaining quota.
- Seeder tags use production canonical source hashing. Internal hashes derive through getInternalReviewTagSource with the organization stored poor-rating questions, including customized labels; external hashes use the redacted external source builder.
- Use one source-discriminated suggestion contract, generate four variants in one model call, keep drafts session-only, enforce a separate 30/hour/org suggestion limit after authorization eligibility and monthly budget checks, and never send anonymous or ineligible Summit feedback to the model.
- Retained security and behavior tests for OAuth replay, tenant isolation, encrypted credentials, rate limiting, stale source races, and UI regressions. Preserved operational .env.example guidance and generated directives because they are configuration contracts rather than implementation comments.
- Retained business connection OAuth/tenant tests, Google reply authorization/publication tests, sync failure/pagination tests, refresh-token encryption tests, workspace privacy/filter model tests, and the fake-review toggle tests. Accepted reduced direct coverage for API normalization, list/upsert behavior, callback routing, detailed fixture metrics, and UI layout to meet the user-set 2,000-line ceiling.
- Fake Google reviews share the production review model; there is no parallel fake-review table.
- The optional developmentFixture field marks a local fixture connection; schema deployment alone never inserts fake data.
- Production must keep DEV_SEED_ENABLED unset or false; only the exact value true enables fixture operations.
- Fixture changes require review.settings.manage and cannot replace a real Google Business Profile connection.
- Keep reputation dashboard seed implementation out of tracked convex/devSeed.ts; that file now matches origin/dev.
- The ignored runner temporarily installs its companion Convex module, seeds the dev deployment, removes the module, and syncs cleanup.
- Accepted the Cursor settings finding: isolate Google connection query failures locally so public listing settings and the rest of the form remain usable.
- Added the required minor changeset. Retained durable integration docs because repository instructions require obvious docs updates in feature changes.
- Did not split the cohesive feature for Greptile PR-size guidance because no repository PR-shape limit or concrete defect was found.
- Reduced the feature branch by deleting orphaned legacy reputation UI components and removing duplicate Google review list endpoints. The shared reputation feed now projects existingReply and canReply so the workspace uses one reactive query instead of fetching and merging the same external reviews twice.
- Final branch cleanup keeps one authoritative reputation feed for mixed-source reviews. Removed orphaned legacy reputation UI, duplicate Google review list routes, the second client-side reactive query, and redundant test setup while retaining OAuth, authorization, rate-limit, tenant-isolation, provider-failure, privacy, and pagination coverage.
- Branch feat/google-business-profile-reviews and its original PR are superseded. Do not continue, merge, or use this branch for delivery; use review-stack-03-google-connection, review-stack-04-google-sync, and review-stack-09-google-reply in the new linear stack.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review round: replaced permissive resource-name denylist with [A-Za-z0-9_-]+ allowlist and added URL-shaping/dot/slash/backslash rejection tests for account and location IDs.
2. Task 4 added one-time pending-to-claimed-to-consumed transitions, transaction-derived org/user ownership, encrypted connection storage, tenant-scoped bounded Places cleanup, safe status/health/disconnect, and connect/disconnect audits.
3. Task 5: added opaque-state-only authorize/callback routes and public Convex OAuth action using hashed atomic claim, provider-only metadata, in-action token encryption, envelope-only completion, denial/failure consumption, and grant revocation on post-exchange refusal.
4. Task 6 added connected Business Profile full-history pagination, idempotent source-aware review upserts, 400-day expiry, final-page snapshots, reply freshness preservation, tagging requeue on text changes, auth reconnect health, and deterministic two-phase org scheduling without changing crons.
5. Task 6 review round 1: added durable googleReviewDataVersion to Business Profile connections and rotated it only on connected source changes; separated success, failure, and auth_failure health outcomes so non-auth failures preserve lastSyncedAt and record lastErrorAt.
6. Task 7 added one discriminated active review source resolver with canonical location key, source retention/freshness, and connection-or-settings data version; routed seven readers, summary version lifecycle, and tagging claim/store/failure/recovery while preserving the four Places-only write guards.
7. Corrected stat grid participation, combined Google plus Summit metrics, summary/source and reference panel ordering, anonymous-name fallback, prototype filter set, and compact split inline reply rows on the routed All Reviews page.
8. Made missing eligible ranges enter automatic generation with the existing subtle skeleton while disabling manual generation for all missing summaries.
9. Added a local Google Business connection error boundary with preserved listing controls and an explicit retry action.
10. Added a minor summit-ehr changeset for Google Business Profile review management.
11. Updated frontend-audit.test.ts to validate that every detected class component implements getDerivedStateFromError or componentDidCatch instead of enforcing one filename and count.
12. Removed duplicated route-shape and helper assertions, a duplicated connection-health happy path, a copy-style assertion, and a brittle retired-control source scan while retaining security and provider-failure coverage.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Convex feedback schema, Google Business connection/OAuth/sync/reply modules, reputation dashboard and All Reviews route, settings connection UI, and ignored local reputation seeder.
- Local-only seeders live under C:\Users\User\Programming\zikrainfotech\summit-poc\docs\seeder-ignored and remain excluded by docs/*.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Focused Google Business API Bun tests passed (15); touched-file Biome passed; acceptance grep checks and whitespace/diff checks passed. Typecheck/build/browser intentionally not run.
- Round-1 focused tests passed (15, 50 expectations); touched-file Biome, allowlist/fixed-host/unknown-payload grep checks, trailing whitespace, and git diff check passed.
- Task 4 focused connection plus schema/crypto/OAuth/API regressions: 44 tests and 151 assertions passed; touched-file Biome and git diff --check passed. Convex codegen could not run because CONVEX_DEPLOYMENT is unset; no typecheck/build/server/browser was run.
- Task 5 focused tests passed: 33 tests / 131 assertions. Task 2-4 regression tests passed: 46 tests / 157 assertions. Touched-file Biome, Next route acceptance grep, and git diff --check passed. Typecheck, build, server, browser, commit, and push were not run.
- Task 6 focused plus unchanged legacy Google tests passed 59 tests / 365 assertions; Task 2 and 4 regressions passed 46 tests / 157 assertions; touched-file Biome, git diff --check, and unchanged crons check passed. Typecheck/build/server/browser were not run.
- Task 6 round 1 complete suite passed 115 tests / 584 assertions, including connected-only version changes/no-op stability and provider/partial-page failure health. Nine touched files passed Biome; git diff and unchanged-crons checks passed.
- Task 7 focused plus unchanged reputationFeed and legacy Google tests passed 77 tests / 393 assertions; 18 touched files passed Biome; reader/tagging/write-site acceptance grep and git diff --check passed. Typecheck/build/server/browser were not run.
- Task 7 independent review approved: 77 focused and legacy tests passed with 393 expectations; git diff --check passed; no material source-resolution findings.
- Focused UI/model verification passed: 23 Bun tests across workspace model, Google reply validation, charts, topic sentiment, and page utilities; touched-file Biome check passed; git diff --check passed. Typecheck, build, browser validation, and server were not run.
- Subpage verification passed: route modules imported successfully; 17 focused tests passed; Biome passed on 8 touched files; git diff --check passed. Typecheck, build, server, and browser validation were not run under repository constraints.
- Browser plugin verified desktop 1374x986, tablet 1024x768, and mobile 480x845 with no document overflow or Next error overlay; exercised source and reply-queue filters. Focused Bun tests passed 13/13, Biome checked 9 files, and git diff --check passed.
- 51 reputation tests passed; targeted Biome and git diff check passed; typecheck, build, and browser validation were not run.
- Seeded confirmed dev deployment successfully. Aggregates: 14 Summit reviews, 18 requests, ratings 1-5, 2 anonymous, 2 providers, 12 topics; 75 Google reviews, 8 replies, 12 topics. Typecheck passed. Biome lint passed across 3031 files. Branch-focused suite passed 242 tests across 31 files. git diff --check passed. No build or browser validation run.
- Final fixture correction: 12 marked Summit reviews plus 12 base rows and 75 Google rows = 99, under the 100-row workspace sample. Added canonical tagging hashes and a focused rerun/idempotence/unrelated-preservation test. Final gates: typecheck passed, lint 3032 files clean, 243 tests across 32 files passed, diff check clean.
- Provider-card focused test passed 1/1; targeted Biome passed; git diff check passed; independent read-only layout review approved. No typecheck, build, or browser validation run for this small UI task.
- Targeted Biome passed for the edited page and regression test; focused provider-card test passed with 1 test and 6 assertions; git diff --check passed; independent review approved layout scaling and accessibility. Typecheck, build, and browser validation were not run.
- Plan self-review found 8 tasks, 45 checkbox steps, 8 file sections, 8 interface sections, 8 commit gates, and zero forbidden placeholders. Git inspection confirmed feat/summit-in-app-review-replies still points to 29308a56 and its implementation remains uncommitted, so integration is a hard prerequisite.
- Focused Google Business tests passed: 76 tests, 0 failures. Biome checked 13 changed files with no fixes. git diff --check passed. Final origin/dev comparison is 96 files, 11,617 insertions, 662 deletions, net 10,955. Plans and seeders have no tracked diff; the local seeder is ignored.
- All 68 retained tests passed across six files. Biome checked all six retained test files with no fixes. git diff --check passed. Test insertions are 1,987; overall branch is 8,483 insertions, 662 deletions, net 7,821 across 73 files.
- Final full lint passed: Biome checked 3,011 files with exit 0. Final full test suite passed: 7,257 passed, 0 failed, 13 skipped, 37 existing TODO across 735 files. Full typecheck passed with exit 0. git diff --check passed. Test insertions remain 1,979; branch diff is 8,475 insertions, 664 deletions, net 7,811 across 75 files.
- Post-commit worktree is clean. Commit check passed, ignored seeder remains excluded, and final test insertions against origin/dev remain 1,979.
- Read-only inspection confirmed the environment gate, capability check, real-connection conflict guard, and hidden unavailable toggle.
- No tests, typecheck, build, server, or browser validation were run for this memory-only update.
- Current branch snapshot is clean and tracks origin/feat/google-business-profile-reviews at feac2b33100b614c34d13bee3fa5f5da34bd36a5.
- Against origin/dev the branch changes 75 files with 8,475 insertions, 664 deletions, and 7,811 net lines.
- PR #31 CI Checks and release-demo automation succeeded; Cursor PR verification remains in progress, so GitHub reports mergeStateStatus UNSTABLE.
- The retained local seeder remains excluded by the docs/* ignore rule.
- convex/devSeed.test.ts passed 9 tests with 60 assertions after removing the reputation additions.
- The temporary Convex module passed Biome; Bun transpiled both ignored TypeScript seeder files successfully.
- git diff --check passed, convex/devSeed.ts matches origin/dev, both seeders are ignored, and no temporary module remains.
- Focused settings regression passed 2 tests with 6 assertions; scoped Biome checked both edited TypeScript files successfully.
- Changeset status reports a summit-ehr minor bump; git diff check passed and test insertions remain under the user cap at 1,995.
- Post-push local HEAD and origin branch both equal c5a2c2e469c41aef6894d9d143ef815827f9c882; worktree is clean.
- GitHub Checks restarted and remain in progress after the push; Changeset Check and codesmith are skipped on this dev PR.
- frontend-audit.test.ts passed 74/74; reputation-public-review-settings.test.ts passed 2/2; scoped Biome passed; git diff --check passed; projected branch test insertions are 1999.
- Focused edited tests passed 50/50; complete reputation-specific set passed 113/113; scoped Biome passed on four edited tests; git diff --check passed. Net added test lines are 1921.
- GitHub 2026-08-28T14:20:18Z: PR #31 mergeStateStatus CLEAN, Checks SUCCESS, Greptile SUCCESS. Still awaiting reviewDecision.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-25T18:39:53.4992521+05:00 — Task claimed.
- 2026-08-25T19:07:00.0019513+05:00 — Task resumed.
- 2026-08-25T19:18:54.2263738+05:00 — Task 1 foundation completed: AES-GCM Google Business secret envelope, feedback connection and OAuth transaction schema tables, review reply capability and feature mapping, rate limit, audit catalogue, and env examples. Focused crypto/capability/catalog/audit/rate tests, touched-file Biome, and git diff check passed; typecheck/build/browser not run per instructions.
- 2026-08-25T19:24:32.3758070+05:00 — Round 1 fixes completed: feedback schema exact-list test now includes both Google Business tables, crypto suite covers tampered ciphertext, and env example comment is limited to refresh-token encryption/rotation. Crypto (5), schema (2), touched-file Biome, and git diff checks passed. Environment/integration docs intentionally deferred to Task 12.
- 2026-08-25T19:27:19.5395601+05:00 — Round 2 fix completed: tamper test now flips a decoded ciphertext byte and re-encodes via test-local helpers; production crypto unchanged. Crypto suite passed 10 consecutive runs (5 tests each), schema test passed (2), touched-file Biome and git diff checks passed.
- 2026-08-25T19:33:25.4507032+05:00 — Task 2 client and tests implemented with fixed Google hosts, runtime unknown-payload guards, account/location resource validation, and coded ConvexError failures.
- 2026-08-25T20:26:20.7377291+05:00 — Task 5 independent review approved: public route/action inputs are narrow, state is claimed before network and consumed on denial/failure, provider metadata and encrypted refresh-token envelope cross only internal completion, refusal grants are revoked, redirects/errors are safe, and focused tests passed 33/33 with 131 assertions plus git diff --check.
- 2026-08-25T20:38:52.6613878+05:00 — Task 6 connected sync completed. Connected-only active orgs are scheduled exactly once through a bounded settings-then-connections cursor; Task 7 remains responsible for source-aware readers and tagging resolution.
- 2026-08-25T20:44:41.5852880+05:00 — Task 6 revised review requested changes: connected-only orgs do not persist/rotate googleReviewDataVersion, and non-auth sync failures incorrectly advance lastSyncedAt while clearing lastErrorAt. Focused Google review suite passed 62 tests / 245 expectations; git diff check and unchanged-crons check passed.
- 2026-08-25T20:49:39.3310946+05:00 — Task 6 round-1 re-review approved: connected-only orgs now persist and rotate connection-owned review data versions; explicit success/failure/auth_failure outcomes preserve successful timestamps on failures. Google review, legacy Google, and schema suites passed 115 tests / 584 expectations; diff and unchanged-crons checks passed.
- 2026-08-25T20:59:53.8037608+05:00 — Task 7 completed: connected reviews are visible, taggable, recoverable, summarized, exported, and public under existing policy; Business Profile snapshots use 400-day freshness and connected-only summary versions persist correctly.
- 2026-08-25T21:13:42.5213679+05:00 — Task 8 listGoogleReviews query, focused coverage, report, and requested checks completed; no typecheck/build/server/browser/commit/push.
- 2026-08-25T21:24:25.2869740+05:00 — Round 1 fixes complete: bounded listGoogleReviews pagination/read options, location-change data-version rotation with metadata-only preservation, continuation regression coverage, and requested checks passed.
- 2026-08-25T21:34:17.1539395+05:00 — Task 9 complete: public Google Business Profile reply action now uses a capability/rate/source/expiry/active-location authorization mutation before secrets or HTTP, revalidates ownership and active source on persistence, records explicit auth/non-auth health outcomes, and audits length only. Focused and Task 2/4/6 regressions passed.
- 2026-08-25T21:43:08.1052769+05:00 — Task 9 Round 1 fixed: connection updatedAt now guards conditional health writes against reconnect races; refresh invalid_grant and 401 are auth failures while 429, 5xx, network, and malformed responses are non-auth failures with minimal error parsing. Task 9 and relevant Task 2/4/6 regressions passed.
- 2026-08-27T14:13:17.5724862+05:00 — Updated the ignored local environment file to target the user-selected Summit development deployment; validated the three connection keys and Git ignore coverage without recording deployment values.
- 2026-08-27T14:24:52.5386054+05:00 — Reauthenticated the machine Convex CLI to the correct project team, completed a one-time development deployment sync with typechecking disabled, and verified the remote deployment exposes registered functions. No credentials or deployment values recorded.
- 2026-08-27T15:17:01.8607418+05:00 — Implemented and committed provider-shaped development Google review fixtures, authenticated z-200 reputation toggle, retained ignored docs seeder, and reseeded the configured dev deployment with 75 idempotent reviews. Commit edfd5250 by Himesh; 218 focused tests and scoped Biome passed.
- 2026-08-27T16:57:21.7439306+05:00 — Fetched origin/dev at c3c083ee, rebased the two Google Business Profile commits without conflicts, retained the ignored docs seeder, and fixed the exhaustive Google Business API registry test to include both development fixture endpoints. Focused regression evidence: 299 tests passed across 28 files; changed-file Biome and git diff check passed. One uncommitted test-file change remains.
- 2026-08-27T16:58:12.7524546+05:00 — Committed the rebased API registry test fix as 28a23010 by Himesh with no co-author trailer. Branch is clean and 0 behind/3 ahead of origin/dev; ignored seeder remains present.
- 2026-08-27T18:04:12.2102181+05:00 — Rebased the three Google Business Profile commits onto origin/dev at 0dd7e0b0 without conflicts. Created clean child worktree C:\Users\User\Programming\zikrainfotech\summit-poc\.worktrees\feat\summit-in-app-review-replies on branch feat/summit-in-app-review-replies at 3b0af86a for the planned private Summit reply work. Installed frozen dependencies there; focused google and reputation feed baseline passed 64 tests with 0 failures. The child task is intentionally unclaimed for the next conversation.
- 2026-08-27T18:36:30.8906437+05:00 — Implemented the frontend-first Reputation redesign: four-metric summary, combined Summit and Google reply queue, source/status/low-rating filters, selected-review details, AI reply preview with tone controls, provider-backed Google reply composition, honest disabled Summit delivery seam, and preserved reconciliation operations. No backend contracts were changed.
- 2026-08-27T18:44:40.6846473+05:00 — Replaced the active All reviews sheet flow with a real reputation/reviews subpage. Added combined Summit and Google search, source/rating/status/identity/sort filters, CSV export, reply queue shortcut, expandable reply rows, shared data projection hook, and normal dashboard navigation. The legacy sheet file remains unused for safe review and later removal.
- 2026-08-27T19:25:44.0704745+05:00 — Summit private-reply footer is now hidden by default and revealed through a textarea-scoped focus-within group; added a focused render contract test. Verification: 7 focused tests passed, targeted Biome passed, git diff --check passed.
- 2026-08-27T19:28:31.2226196+05:00 — Filled both empty Review topics and Providers panel bodies with the shared bg-brand-soft/40 semantic token while retaining the Alert content surface. Verification: targeted Biome and git diff --check passed.
- 2026-08-27T19:31:04.5261459+05:00 — Extended the semantic empty-surface treatment to both halves of the review workspace when filters return no reviews, without coloring loading or populated states. Together with the existing feedback summary and insight primers, all empty card regions shown now use brand-soft. Verification: focused component test, targeted Biome, and git diff --check passed.
- 2026-08-27T19:34:31.8776958+05:00 — Corrected the empty-surface interpretation: added bordered bg-card Empty surfaces to both no-review workspace regions and a ShadCN Alert card to the missing Feedback summary, all framed by brand-soft backgrounds. Added focused render tests. Verification: 3 focused tests passed, targeted Biome passed, git diff --check passed.
- 2026-08-27T19:36:48.7993641+05:00 — All Reviews rows now own expansion: removed username and reply-status buttons/underline hover, added cursor-pointer and row onClick, plus Enter/Space keyboard activation and focus ring. Added a focused rendered-contract test. Verification: focused test passed, targeted Biome passed, git diff --check passed.
- 2026-08-27T19:38:26.6965397+05:00 — Restored the prior quiet empty treatment in the review workspace: removed nested empty cards and brand-soft surface. Removed the nested Alert from missing Feedback summary while retaining its established summary-card surface. Topics and Providers primers remain unchanged. Verification: 3 focused tests passed, targeted Biome passed, git diff --check passed.
- 2026-08-27T19:39:26.0015203+05:00 — Fixed Review sources average overflow by widening the trailing metric column from w-11 to w-24 and enforcing whitespace-nowrap, preserving the Not available copy. Verification: targeted Biome and git diff --check passed.
- 2026-08-27T19:42:11.6125448+05:00 — Review workspace status-tab counts now scope to the selected source while source-tab totals and All reviews remain global. Selecting Google 0 produces All 0, Needs reply 0, Replied 0, Low 0. Added a real interaction regression test. Verification: 10 focused tests passed, targeted Biome passed, git diff --check passed.
- 2026-08-27T19:43:22.9932330+05:00 — Added a MessageSquareText icon through ShadCN EmptyMedia to the Select a review detail empty state. Verification: focused review-workspace tests passed (2 tests), targeted Biome passed, and git diff --check passed.
- 2026-08-27T19:46:55.3036912+05:00 — Redesigned the missing Feedback Summary state with warning-border and warning-bg tokens, a responsive Sparkles cue, clearer Ready to summarize copy, and a Generate summary first action while preserving the generated-summary styling. Verification: focused ai-summary-card test passed (1 test, 7 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T19:47:52.6125977+05:00 — Aligned the review workspace empty states by matching the left queue empty region to its 18rem mobile and 29rem desktop ScrollArea viewport heights. Verification: focused review-workspace tests passed (3 tests, 10 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T19:55:18.5623783+05:00 — Refined the missing Feedback Summary state by removing card hover shadow, all visual shadows, and Sparkles icon movement. Shifted emphasis to a static ShadCN Generate summary button with an amber leading rail and Sparkles icon. Verification: focused ai-summary-card test passed (1 test, 14 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T19:56:38.4027605+05:00 — Made the desktop review queue height follow the right reply pane by replacing its fixed 29rem height with a flex-growing ScrollArea that retains a 29rem minimum. The mobile queue remains 18rem, and the empty queue can fill the responsive viewport. Verification: focused review-workspace tests passed (4 tests, 11 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T19:57:38.1186212+05:00 — Removed the standalone Sparkles badge from the missing Feedback Summary content while retaining the Sparkles treatment inside the Generate summary button. Verification: focused ai-summary-card test passed (1 test, 14 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T19:58:48.4448677+05:00 — Prevented the Feedback Summary card from flashing blue when Google review toggling temporarily reloads summary data. Null and undefined summary states now retain warning colors and the Generate action; blue is reserved for a real summary. Verification: focused ai-summary-card tests passed (2 tests, 18 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T20:00:06.4623988+05:00 — Corrected the oversized review workspace introduced by flex-growing the desktop ScrollArea. Restored the bounded 29rem baseline on the grid and made the left ScrollArea absolutely fill its grid cell, so only genuine right-pane growth adds height and the review list consumes that space without creating a huge page. Verification: focused review-workspace tests passed (4 tests, 14 assertions), targeted Biome passed, and git diff --check passed.
- 2026-08-27T21:06:17.1535887+05:00 — Settings UX now conditionally shows the authenticated Google Business Profile card only for connected clinics; disconnected clinics see public listing setup, an explicit feature limitation alert, and a connection action. The review threshold remains in its original settings position as a separate card. Added the provided Google icon asset and focused regression coverage.
- 2026-08-27T21:37:26.1031555+05:00 — Committed UI and settings refinements as 0fc32004. Added idempotent reputation demo seeding: 14 marked Summit responses, 18 requests, provider/topic/rating coverage, and tagged 75-review Google fixtures. Retained runner remains gitignored and now bootstraps demo prerequisites before reputation data.
- 2026-08-27T22:02:35.2785578+05:00 — Committed final reputation fixture, canonical tag hashing, idempotence regression coverage, safe display-name fallback, and Google invitation icon updates as a715fe93. The retained docs seeder remains gitignored. The unrelated generated API declaration remains uncommitted.
- 2026-08-27T22:27:58.0597578+05:00 — Provider comparison rows now divide the available card height evenly and include a compact rating track, removing the unstructured gap between sparse rows.
- 2026-08-27T22:32:01.7363651+05:00 — Refined the Providers card into ranked, equal-height comparison rows with rating tracks, review counts scoped to the selected range, and deltas labeled against the prior range.
- 2026-08-27T22:41:25.4110707+05:00 — Committed the scoped Providers card refinement and regression test as 29308a56. The unrelated generated Convex declaration remains uncommitted.
- 2026-08-27T23:01:21.4776390+05:00 — Wrote the detailed third-branch implementation plan at docs/superpowers/plans/2026-08-27-ai-review-reply-suggestions.md. The plan replaces deterministic UI drafts with real Gemini suggestions for Google and Summit reviews while keeping publication human-controlled.
- 2026-08-28T14:11:55.0128270+05:00 — Cleaned the feature branch diff: removed 48 branch-added code-comment lines, removed one brittle provider source-layout test, reverted two unrelated test-only edits and one source-layout settings assertion, and moved the local seeder to ignored docs/seeder-ignored/google-business-profile-reviews.ts.
- 2026-08-28T14:18:26.4760704+05:00 — Applied the requested hard test-LOC cap. The final origin/dev diff now retains six focused test files totaling 1,987 inserted lines and removes all other branch-added test files and test modifications.
- 2026-08-28T14:26:02.6606212+05:00 — Completed requested full verification after test pruning. Restored required Google feedback API/schema contract updates and timezone-sensitive schedule assertions, then removed the lower-value development-toggle component test to remain below the 2,000-line test cap.
- 2026-08-28T14:29:19.6405258+05:00 — Committed the authorized branch cleanup as feac2b33 (chore(reputation): streamline review feature branch). Commit uses Himesh with the configured Himeshz360 noreply email for both author and committer, with no co-author.
- 2026-08-28T14:32:35.7106689+05:00 — Pushed feat/google-business-profile-reviews and opened non-draft PR #31 against dev: https://github.com/Summit-EHR/summit-poc/pull/31. GitHub CI Checks queued; Cursor Automation verification is in progress.
- 2026-08-28T14:41:07.5249859+05:00 — Documented fake-review production impact and the required production environment setting.
- 2026-08-28T14:44:38.9640743+05:00 — Refreshed the branch handoff snapshot: clean pushed head feac2b33, open PR #31 against dev, CI green, and external PR verification still running.
- 2026-08-28T14:59:54.6409026+05:00 — Removed 266 tracked devSeed lines. The uncommitted branch now differs from origin/dev by 74 files, 8,209 insertions, and 664 deletions.
- 2026-08-28T15:24:23.9844113+05:00 — Review feedback fixes are local and uncommitted. Seeders were not added or edited; only the previously requested devSeed restoration remains.
- 2026-08-28T15:35:52.2355113+05:00 — Committed review fixes and devSeed restoration as c5a2c2e4 by Himesh with no co-author, then pushed the branch to PR #31.
- 2026-08-28T15:35:54.7323480+05:00 — Replied to Cursor inline review comment 3879602028 with the fix evidence and resolved review thread PRRT_kwDOT2JoN86dIIAb.
- 2026-08-28T15:41:13.8068562+05:00 — Committed and pushed React 19 audit fix as 8bdeb0c6 on feat/google-business-profile-reviews. Local and remote heads match; worktree is clean.
- 2026-08-28T18:42:26.8625380+05:00 — Validated PR 31 feedback: local settings error boundary is fixed; missing Convex functions are deployment drift; Greptile reports no blocking issue. Fast-forwarded to remote 139fcbe2 and reapplied four test-only edits.
- 2026-08-28T18:49:54.5395545+05:00 — Committed and pushed redundant reputation test cleanup as 1e553a27. Commit removes 76 lines across four test files; local and remote heads match and worktree is clean.
- 2026-08-28T19:05:10.5656029+05:00 — Uncommitted cleanup removes 1,334 net lines from the branch: branch delta against origin/dev merge-base is 7,586 insertions, 1,353 deletions, net +6,233. Targeted feature tests pass 151/151; frontend audit passes 74/74; git diff --check passes. No typecheck, build, or browser verification run.
- 2026-08-28T19:07:43.5590686+05:00 — Committed and pushed cleanup as 820457a4 refactor(reputation): remove redundant review paths. Local and origin/feat/google-business-profile-reviews are identical. Post-commit verification: 151 targeted feature tests passed, 74 frontend audit tests passed, and git diff check passed; worktree clean.
- 2026-08-28T19:15:30.4302669+05:00 — Post-push requested verification completed on commit 820457a4: scoped Biome checked edited files with no errors, 225 relevant tests passed with 0 failures, and repository typecheck exited 0. Verification generated no tracked changes; branch remains clean and identical to origin, so no empty follow-up commit was created.
- 2026-08-28T19:21:48.6880889+05:00 — Final cleanup is committed and pushed as 820457a4 refactor(reputation): remove redundant review paths on feat/google-business-profile-reviews. Branch delta was reduced from net +7,567 to net +6,233 lines. Post-push verification: scoped Biome passed, 225 relevant tests passed with 0 failures, repository typecheck exited 0, and git diff check passed. Worktree is clean and local HEAD matches origin. No follow-up commit was created because verification produced no changes.
- 2026-08-28T19:58:14.7185257+05:00 — Live GitHub refresh 2026-08-28: PR #31 remains open against dev, MERGEABLE and CLEAN. Latest head includes 1e553a27 (remove redundant coverage) and 820457a4 (remove redundant review paths). CI Checks SUCCESS; Greptile Review SUCCESS.
- 2026-08-31T19:08:25.4737630+05:00 — Superseded after reconstruction from the verified final implementation tip. Branch retained only for audit/history; no branch deletion and no GitHub PR closure were performed by this memory update.
- 2026-08-31T19:08:28.2932949+05:00 — Task closed as superseded: Branch feat/google-business-profile-reviews and its original PR are superseded. Do not continue, merge, or use this branch for delivery; use review-stack-03-google-connection, review-stack-04-google-sync, and review-stack-09-google-reply in the new linear stack.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
- add per-clinic Google Business Profile OAuth with encrypted refresh-token storage, account and location resolution, bounded review synchronization, and reconnect handling
- add tenant-safe public Google review replies with authorization, organization rate limiting, provider failure handling, idempotent persistence, and PHI-safe auditing
- replace the reputation dashboard workflow with combined Summit and Google review management, an All Reviews page, source and status filters, exact-range summaries, topic and provider insights, and responsive reply tools
- add development-only Google-shaped review fixtures and the floating fake-review toggle while keeping the local seeder outside Git

<!-- engineering-memory:change-description:end -->
