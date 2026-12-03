<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-Z360-LINK",
  "title": "Z360 link: handoff doc uses Marzigo names and the nightly Z360 check names its test business",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "z360/handoff-and-smoke",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/z360-handoff",
  "claimId": "dfb0e0df-81fb-4ec6-9c63-902c791b9de9",
  "startedAt": "2026-12-03T19:19:10.8591703+05:00",
  "updatedAt": "2026-12-03T15:37:53Z",
  "completedAt": "2026-12-03T15:37:53Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Checked every open PR, remote branch and active record: none changes docs/z360-handoff.md, docs/runbooks/z360.md, apps/jobs/wrangler.jsonc or the Z360 smoke. Matches are keyword-only.",
  "changeRequest": {
    "provider": "github",
    "id": "588",
    "url": "https://github.com/marzigo/marzigo/pull/588",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "z360/handoff-and-smoke",
    "title": "Z360 handoff: Marzigo names and one webhook address per client (D916)",
    "updatedAt": "2026-12-03T15:37:53Z",
    "mergedAt": "2026-12-03T15:37:53Z",
    "closedAt": "2026-12-03T15:37:53Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-Z360-LINK: Z360 link: handoff doc uses Marzigo names and the nightly Z360 check names its test business

## Summary
<!-- engineering-memory:summary:start -->
The Z360 handoff now sends Z360's planned signed events to Marzigo's real addresses, one per environment, so they would not go to a dead domain.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
docs/z360-handoff.md used the old name and cmo.z360.cloud addresses; one webhook address cannot serve both environments because Z360 has one origin (D843); the nightly Z360 check had no test business.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D916: Z360 picks webhook address and secret by Marzigo client id; one v1; timed secret change; both environments get events; linked_app only to the client that made the change,B3-2 not done: staging has no Z360 link, so Z360_SMOKE_ORG_ID stays empty until a person connects Z360 on a staging test business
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
- Staging D1 read only: no z360 connection rows in marzigo-core-staging; Z360_OAUTH_CLIENT_ID set on marzigo-app-staging and marzigo-jobs-staging,Signature worked example recomputed with openssl and matches; no banned words or dashes in added lines
- Astra (gpt-6-astra high) review 1 of PR 588: no issues; first attempt timed out on a Codex reconnect and was rerun
- Astra review 2 (whole page and D916 proposal): 3 proposal gaps and 4 older lines wrong against code, all fixed; Astra recheck of the fixes: no issues,Z360_OAUTH_CLIENT_ID present on marzigo-app-production and marzigo-jobs-production (names only)
- Dedupe pass on PR 588: each webhook rule in one section, others point to it,gpt-6.2-astra high review of the whole PR: 5 real findings (per-grant revocation, per-environment org rule, reconnect keeps org, intro over-promised, no two-client checklist test), all fixed and checked against code; pushed 10fcaca0, watcher all green
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T19:19:10.8591703+05:00 — Task claimed.
- 2026-12-03T19:57:14.3044409+05:00 — PR 588 marked ready after two Astra reviews; webhook repeat bug (effects before event id check) spun off as a separate code task
- 2026-12-03T20:01:19.9696561+05:00 — PR 588 ready and mergeable (CLEAN); CI skips docs-only changes, only the Proof check ran and skipped; waiting for a reviewer and merge
- 2026-12-03T20:39:29.6407226+05:00 — PR 588 squash merged as 4e12497d after two Astra reviews, a dedupe pass and a gpt-6.2-astra high review; plan page B3-1 marked done; B3-2 parked until the shared test setup (D5)
- 2026-12-03T15:37:53Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- `docs/z360-handoff.md` uses the Marzigo name and the `marzigo.com` addresses. It still said "The CMO" and `cmo.z360.cloud`, so Z360 would have sent its signed events to a dead address.
- The webhook section now gives one address and secret for each Marzigo client (D916). Z360 has one origin for both Marzigo environments (D843), so one webhook address cannot serve staging and production.
- The webhook rules are complete enough to build from: a person at Z360 keeps the list of Marzigo's client ids (a `client_name` proves nothing), Z360 sends one `v1` and changes a secret at an agreed time, an organization linked from both environments gets each event at both, and `linked_app` goes only to the client that made the change.
- Four older lines now match the code: the call goal limit is 6,000 bytes, reading annotations and calling `get-current-organization` each need a Marzigo change, and the event `id` must be a string.
- The page says it covers one direction only: Marzigo calling Z360. Z360's agents calling Marzigo with an API key is a separate, planned link.
- The idempotency keys keep their `cmo-` prefix, because the code sends that prefix.
- `docs/runbooks/z360.md` notes that the staging database `marzigo-core-staging` has no Z360 link yet. So `Z360_SMOKE_ORG_ID` stays empty until a person connects Z360 on a staging test business.

Docs only. No code or config changes.

## How to test

- Read `docs/z360-handoff.md`: no "The CMO", `cmo.z360.cloud` or `CMO_` names remain.
- `printf '%s' '1790000000.{"id":"evt_1"}' | openssl dgst -sha256 -hmac 'whsec_example'` still gives the `v1` in section 7.
- Staging check (read only, 2026-12-03): `connection` rows with `vendor = 'z360'` in `marzigo-core-staging`: none.

## Follow-ups

- Marzigo's Z360 webhook applies an event before it checks the event id. A repeated `identifier.dnd_changed` could turn a suppression back on after the owner lifted it. Z360 does not send events yet. Fix in a separate code PR.
- A person connects Z360 on a staging test business (a Z360 admin login on `beta.z360.biz`), then sets `Z360_SMOKE_ORG_ID` in the staging block of `apps/jobs/wrangler.jsonc`. Until then the nightly Z360 check skips.

## Review

- Astra (gpt-6-astra, high), two passes. Pass 1: no issues. Pass 2 (whole page and the webhook proposal): 3 gaps in the proposal and 4 older lines that did not match the code, all fixed; 1 code bug moved to follow-ups. A recheck of the fixes found no issues.
- Dedupe pass: each webhook rule now lives in one section, and the other sections point to it.
- gpt-6.2-astra (high) on the whole PR: 5 findings (revoked grants are per grant, one organization per business is per environment, a reconnect keeps the organization, the intro over-promised, the Z360 checklist had no two-client test), all fixed.

## Spec questions

- None.

<!-- engineering-memory:change-description:end -->
