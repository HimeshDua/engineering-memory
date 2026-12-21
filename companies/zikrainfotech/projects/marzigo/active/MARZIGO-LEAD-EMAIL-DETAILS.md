<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-LEAD-EMAIL-DETAILS",
  "title": "Lead details in lead alert emails, per-business off switch",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/lead-email-details",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/lead-email-details",
  "claimId": "6a12aa67-1b94-4f80-a3c7-e5a21cbea6df",
  "startedAt": "2026-12-21T16:28:12.7557833+05:00",
  "updatedAt": "2026-12-21T16:49:09.0533894+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR or branch changes forms/alerts.ts; 817 is Meta pixel and 818/THECMO-296 is Plunk automation templates, not lead alert emails",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T16:28:12.7557833+05:00 — Task claimed.
- 2026-12-21T16:28:15.3149798+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T16:49:09.0533894+05:00 — Six commits on feat/lead-email-details, not pushed. Next: push and draft PR after Himesh says yes; add e2e tile test before ready.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
