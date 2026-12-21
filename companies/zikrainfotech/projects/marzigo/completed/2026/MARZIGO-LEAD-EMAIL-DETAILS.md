<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-LEAD-EMAIL-DETAILS",
  "title": "Lead details in lead alert emails, per-business off switch",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/lead-email-details",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/lead-email-details",
  "claimId": "6a12aa67-1b94-4f80-a3c7-e5a21cbea6df",
  "startedAt": "2026-12-21T16:28:12.7557833+05:00",
  "updatedAt": "2026-12-21T13:06:42Z",
  "completedAt": "2026-12-21T13:06:42Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or branch changes forms/alerts.ts; 817 is Meta pixel and 818/THECMO-296 is Plunk automation templates, not lead alert emails",
  "changeRequest": {
    "provider": "github",
    "id": "819",
    "url": "https://github.com/marzigo/marzigo/pull/819",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/lead-email-details",
    "title": "Lead alert emails show the lead's details (D1314)",
    "updatedAt": "2026-12-21T13:06:44Z",
    "mergedAt": "2026-12-21T13:06:42Z",
    "closedAt": "2026-12-21T13:06:42Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-LEAD-EMAIL-DETAILS: Lead details in lead alert emails, per-business off switch

## Summary
<!-- engineering-memory:summary:start -->
Lead alert emails now show the lead name, contact details, answers and page, with Reply-To to the lead; a business can hide them with alerts_set lead_details false.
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
- D1311 replaces D487: details on by default, per-business off switch in org_data_settings.lead_email_details (new column, not a table or org metadata).,Switch is headless: alerts_set lead_details on its own, like pause_all; Automations page shows a tile only when hidden.,Subject never names the lead; page shown without query; Reply-To only for plain ASCII addresses (SES).
- Decision id moved from D1311 to D1314: PR 820 (THECMO-291) merged its own D1311 first; all references renamed in this branch only.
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
- core lead-alerts, email-layout, ad-lead-email-privacy, forms: 128 pass; forms-files 18 pass,app schedule-alerts 28 pass; web automations 28 pass (agent run); catalog contracts 1691 pass, no drift,db tests 140 pass; tsc core, app, web; biome on changed files,Independent Opus review: 0 P1; fixed page query and non-ASCII Reply-To; declined page-host check; e2e tile test deferred
- PR 819 draft check job (Typecheck, lint, test and build) green on 5bcb8980b in 9m11s.
- Preview e2e round 1 (head 5bcb8980b): 151 passed, 1 failed (lead-details test 403, key had member role), 18 skipped as not local.
- PR 819 head 6d8966a23 all green: check job 12m46s, Preview 1m, MCP Inspector 1m58s, e2e 7m57s (lead-details e2e included).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T16:28:12.7557833+05:00 — Task claimed.
- 2026-12-21T16:28:15.3149798+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T16:49:09.0533894+05:00 — Six commits on feat/lead-email-details, not pushed. Next: push and draft PR after Himesh says yes; add e2e tile test before ready.
- 2026-12-21T17:02:21.4333348+05:00 — Added tests/automations/lead-details.e2e.ts (flips lead_details over /v1, checks the Automations tile); typecheck and lint pass; not run locally; pushed to PR 819.
- 2026-12-21T17:13:18.6473516+05:00 — Himesh approved merge if PR 819 is fully green; marking ready to run Preview, MCP Inspector and e2e. PR 818 also adds migration 0101: whichever merges second renumbers.
- 2026-12-21T17:23:57.6464285+05:00 — PR 818 merged its own 0101 first; merged main into 819, kept main 0101, regenerated ours as 0102 (same ADD COLUMN, snapshot prevId checked, no drift); db 140 and core 37 tests pass; pushed 60d9f2527.
- 2026-12-21T17:25:24.4347179+05:00 — Preview e2e failed: lead-details test key had no role (member) so alerts.set returned 403; ownerOf now takes an optional admin role; pushed.
- 2026-12-21T17:26:18.9452821+05:00 — Waiting on full CI for b1f3d7ef1; merge with a merge commit when every check is green (Himesh approved).
- 2026-12-21T17:41:32.8899020+05:00 — Preview failed: shared Preview DB had 0101_lead_email_details applied from the first run, so 0102 hit duplicate column; added guarded tracker rename to scripts/reconcile-preview-core-renames.sql with tests (12 pass); pushed.
- 2026-12-21T18:06:57.1140786+05:00 — PR 819 merged to main as 500b29234 on 2026-12-21 (merge commit). Not released: needs a v0.2.N tag. Worktree .worktrees/lead-email-details kept.
- 2026-12-21T13:06:42Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Lead alert emails now show who the lead is. Marketers and a client asked to act on a lead straight from the email. This replaces D487, which kept all lead data out of the email (D1314).

- **Details on (the default):** the email lists the lead's name, email, phone, each answer by its field label, and the page they came from. Reply-To is the lead, so Reply answers them.
- **Details off:** a business turns them off with `alerts_set lead_details: false`, sent on its own like `pause_all`. The email is then exactly the one from before this PR.
- **Kept out in both:** the subject never names the lead, and the visitor's `_subject`, referrer and UTM tags stay out. The page is shown without its query, so tags and click ids stay out too.
- **Reply-To safety:** set only for a plain ASCII address. SES refuses other addresses, which would stop the whole lead email.
- **Long leads:** each answer is cut at 500 characters, and the email lists at most 30 answers, then says more are in Marzigo.
- **Storage:** new column `org_data_settings.lead_email_details` (1 or 0, default 1). Migration `0102` is one `ALTER TABLE ... ADD`, edited by hand because drizzle-kit wanted a table rebuild whose copy step would fail on real data.
- **Tools:** `alerts_list` returns `lead_details`; `alerts_set` takes it. Contracts regenerated. `marzigo-routines` skill mentions it (1.0.13).
- **Automations page:** shows "Lead emails hide the lead's details" only when a business turned them off.

## How to test

- `cd packages/core && npx vitest run test/lead-alerts.test.ts test/email-layout.test.ts test/ad-lead-email-privacy.test.ts test/forms.test.ts` (128 pass)
- `cd apps/app && npx vitest run test/tools/schedule-alerts.test.ts` (28 pass)
- `cd apps/web && npx vitest run src/pages/automations.test.tsx` (28 pass)
- `node packages/catalog/scripts/generate.ts`: no drift, 272 tools
- `pnpm exec e2e run tests/automations/lead-details.e2e.ts`: sets `lead_details` over /v1 and checks the Automations line appears and goes away. Not run locally yet; the Preview runs it once the PR is ready.
- In a client: submit a test lead and check the email shows the answers. Ask the AI to hide lead details, submit again, and check the email has none.

## Checks run

- Core, app and web tests above; catalog contracts (1691 pass); `packages/db` tests (140 pass).
- Typecheck for core, app and web; Biome on every changed file.
- Independent Opus review: no P1. Fixed the page query and the non-ASCII Reply-To. Declined a check on the page's host, since any answer can already hold a link.

## Screenshots

None yet. The email is the main change; the Automations tile shows only when details are hidden.

## Follow-ups

None.

## Spec questions

None. The owner changed D487 on 2026-12-21.

<!-- engineering-memory:change-description:end -->
