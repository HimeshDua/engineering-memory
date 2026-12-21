<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-296",
  "title": "Automation emails become Plunk templates",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-296-plunk-templates",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-296-plunk-templates",
  "claimId": "64f451f1-d264-4ee7-b750-c86f2848dc17",
  "startedAt": "2026-12-21T15:30:22.0859907+05:00",
  "updatedAt": "2026-12-21T12:21:16Z",
  "completedAt": "2026-12-21T12:21:16Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No active task touches Plunk automations; Plunk branches fix/z360-plunk-audit and connections/plunk-name are merged; other hits are generic name matches",
  "changeRequest": {
    "provider": "github",
    "id": "818",
    "url": "https://github.com/marzigo/marzigo/pull/818",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-296-plunk-templates",
    "title": "THECMO-296: Automation emails become Plunk templates",
    "updatedAt": "2026-12-21T12:21:18Z",
    "mergedAt": "2026-12-21T12:21:16Z",
    "closedAt": "2026-12-21T12:21:17Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-296: Automation emails become Plunk templates

## Summary
<!-- engineering-memory:summary:start -->
Automation emails become Plunk marketing templates that Plunk sends itself; Marzigo charges managed sends once each and turns an automation off when the wallet is empty or a change would skip the unsubscribe check.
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
- D1304 template mode: MARKETING templates on SEND_EMAIL steps, Plunk footer is the one unsubscribe link,D1305 charge after send from Plunk sent feed via email.business usage event, UNIQUE per Plunk email id; wallet or D546 lock pauses,D1306 change watch: edit flags and keeps sending; TRANSACTIONAL, CUSTOM recipient, missing template pause,D1307 no once-a-day limit for template automations,D1308 saving automation emails needs a verified sending domain (Plunk rule)
- Renumbered template mode decision D1304 to D1309 (D1304 taken on feat/meta-pixel-capi); recheck fixes: head read during resumed sweep, no automation cap for charging (f25946dd6)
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T15:30:22.0859907+05:00 — Task claimed.
- 2026-12-21T15:30:22.9195897+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T15:49:20.5557108+05:00 — Built template save, 5-minute watch (charge and change checks), plunk_call template guard, migration 0101, docs D1304 to D1308; local commit 35a5b46ee
- 2026-12-21T16:00:24.2559496+05:00 — test
- 2026-12-21T16:00:40.4071139+05:00 — Two reviews (Opus high on money and consent, repo reviewer) found: Plunk sent feed never pages for email.sent, a deleted workflow blocked charging, re-pause after a top-up, a global LIMIT, orphan templates, a swapped template; all fixed in 1f1cc9f9c with tests,Checks: app email and schedule tests 213 passed, db 140, core 51, catalog 1914; typechecks and biome clean; jobs cron test timeouts also fail with the new step turned off
- 2026-12-21T16:07:16.9263655+05:00 — code-review high: 5 nits, 3 fixed (10932bda5), 2 accepted as documented limits; branch has 6 local commits, nothing pushed; waiting for Himesh to approve push and draft PR
- 2026-12-21T16:24:39.4564900+05:00 — Opus high re-review: 1 P1 (pause left started Plunk runs sending) and 7 more; all fixed in 8d03b4d95 with 3 new tests; D1310 split from D1305; pushed to PR 818
- 2026-12-21T17:02:11.7588670+05:00 — Second review (2 P1, 4 P2, 6 P3): P1 SEND_EMAIL config.templateId and fair watch turns fixed; P2s fixed (charge before re-save, keep-off repair and guarded pause, subscribe refused and watched, D1312 for spend limits); P3s fixed except template leak on timeout (follow-up); bulk-update already refused by the adapter; pushed 7479d9d51
- 2026-12-21T17:21:26.4879103+05:00 — PR 818 merged to main as fb5330da1 after every check passed (check, Preview, MCP Inspector, e2e); not released
- 2026-12-21T12:21:16Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Saving an automation turns each email into a MARKETING template on a real Send email step in the business's Plunk project. Plunk sends it, adds its own unsubscribe footer and skips unsubscribed contacts (D150). Marzigo adds no second link (D1309). Each step carries the template in `config.templateId` too, which Plunk's run needs.
- A 5-minute watch in the jobs Worker:
  - charges managed projects from Plunk's sent-email feed, one `email.business` event per Plunk email id, so each email is charged once even when two runs overlap (D1305). Direct projects are never charged.
  - turns an automation off when the wallet cannot pay or has only the sign-up credit (D546), or when a template is switched to transactional, a step gets a custom recipient, or a template or workflow is gone (D1306). Turning it off also cancels the workflow's started runs in Plunk, since Plunk lets those keep sending from a workflow that is off.
  - turns a Plunk workflow off when its automation is off in Marzigo, refuses (at save) and turns off a step that subscribes the contact, and never pauses an automation a save is holding or changed since the read (D1306).
  - takes the business and the automation watched longest ago first, so a run cut short skips nobody for good.
  - runs the wallet check even when the feed read fails, pages the feed itself and takes turns between pages of 100 and 77 so an email sent out of order at a page edge is still read (D1310), and watches at most 25 businesses per run within 20 seconds.
  - flags a template edited or swapped in Plunk and keeps sending it (D1306).
- `email_plunk_call` refuses changes to an automation's templates; reads and copies stay allowed.
- Template automations drop the once-a-day limit; the old webhook path keeps it (D1307).
- Saving automation emails now needs a verified sending domain, because Plunk takes a template only from one (D1308). The check runs before the owner is asked.
- A save charges a managed project's sends before it replaces the steps, because Plunk deletes a step's sent-email records with it (D1310).
- Template automation emails are charged after sending with no hold, so spend limits and the new-wallet brake do not stop them; the wallet pause bounds the cost (D1312).
- Automations saved before this keep their webhook steps and still send through Marzigo until a later move.
- Migration 0101 is expand-only: one new table (`plunk_automation_step`) and five new columns.

## How to test
- `cd apps/app && npx vitest run test/email/sending.test.ts test/email/schedules.test.ts` (223 tests).
- `cd packages/db && npx vitest run` (140 tests).

## Follow-ups
- Move the old webhook automations to templates and remove the webhook route.
- Show "edited in Plunk" in Activity.
- An email Plunk sends long after newer emails were created (a retry), or more than an hour after creating it (a send queue backlog), can go uncharged (D1310).
- A project sending more than about 24,000 emails an hour falls behind on feed reads.
- Disconnecting a project can leave up to 5 minutes of sends uncharged.
- A save whose template create or step add times out can leave a template in Plunk that Marzigo does not know; Plunk refuses to delete a template a step still uses.
- The MSW fake does not check Liquid or the sending domain on template create.
- Check the managed Plunk server's version before release; add a screenshot from a throwaway Plunk project.

## Spec questions
- Should template automation emails count toward the monthly spend limit and the new-wallet brake (D1312)? Today the wallet pause bounds them.

No release note change beyond `changes/feat-thecmo-296-plunk-templates.md`.

<!-- engineering-memory:change-description:end -->
