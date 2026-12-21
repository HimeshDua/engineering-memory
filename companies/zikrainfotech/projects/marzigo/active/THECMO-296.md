<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-296",
  "title": "Automation emails become Plunk templates",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-296-plunk-templates",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-296-plunk-templates",
  "claimId": "64f451f1-d264-4ee7-b750-c86f2848dc17",
  "startedAt": "2026-12-21T15:30:22.0859907+05:00",
  "updatedAt": "2026-12-21T11:11:26Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No active task touches Plunk automations; Plunk branches fix/z360-plunk-audit and connections/plunk-name are merged; other hits are generic name matches",
  "changeRequest": {
    "provider": "github",
    "id": "818",
    "url": "https://github.com/marzigo/marzigo/pull/818",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-296-plunk-templates",
    "title": "THECMO-296: Automation emails become Plunk templates",
    "updatedAt": "2026-12-21T11:11:26Z",
    "mergedAt": null,
    "closedAt": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Saving an automation turns each email into a MARKETING template on a real Send email step in the business's Plunk project. Plunk sends it, adds its own unsubscribe footer and skips unsubscribed contacts (D150). Marzigo adds no second link (D1309).
- A 5-minute watch in the jobs Worker:
  - charges managed projects from Plunk's sent-email feed, one `email.business` event per Plunk email id, so each email is charged once even when two runs overlap (D1305). Direct projects are never charged.
  - turns an automation off when the wallet cannot pay or has only the sign-up credit (D546), or when a template is switched to transactional, a step gets a custom recipient, or a template or workflow is gone (D1306).
  - flags a template edited or swapped in Plunk and keeps sending it (D1306).
- `email_plunk_call` refuses changes to an automation's templates; reads and copies stay allowed.
- Template automations drop the once-a-day limit; the old webhook path keeps it (D1307).
- Saving automation emails now needs a verified sending domain, because Plunk takes a template only from one (D1308).
- Automations saved before this keep their webhook steps and still send through Marzigo until a later move.
- Migration 0101 is expand-only: one new table (`plunk_automation_step`) and five new columns.

## How to test
- `cd apps/app && npx vitest run test/email/sending.test.ts test/email/schedules.test.ts` (213 tests).
- `cd packages/db && npx vitest run` (140 tests).

## Follow-ups
- Move the old webhook automations to templates and remove the webhook route.
- Show "edited in Plunk" in Activity.
- An email Plunk sends long after newer emails were created (a retry) can fall between two feed pages and go uncharged.
- A project sending more than about 24,000 emails an hour falls behind on feed reads.
- Disconnecting a project can leave up to 5 minutes of sends uncharged.
- `email_plunk_call` does not guard `POST /workflows/bulk-update` for Marzigo's own workflows (older than this change).
- Check the managed Plunk server's version before release; add a screenshot from a throwaway Plunk project.

## Spec questions
- None open. The owner answered all five on 2026-12-21.

No release note change beyond `changes/feat-thecmo-296-plunk-templates.md`.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800443485&installation_model_id=444514&pr_number=818&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F818&variant=prove_it_works&signature=21e59a82e8a5df29b104fca9b1dd280e731cc9da8200b85252704942d2ae7674"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/818?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
