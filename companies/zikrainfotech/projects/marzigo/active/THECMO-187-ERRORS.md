<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-ERRORS",
  "title": "Zernio errors and fallbacks: unknown outcomes, 409, 403, 4xx reasons",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-errors",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-errors",
  "claimId": "2673b6f6-512d-47c5-8ce0-29a097f2d2f4",
  "startedAt": "2026-12-03T21:56:35.6795453+05:00",
  "updatedAt": "2026-12-03T22:54:29.5292694+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "None of the flagged PRs touch packages/adapters/zernio client, rejections, crm or business-profile; 594 changes only zernio-run policy",
  "changeRequest": {
    "provider": "github",
    "id": "596",
    "url": "https://github.com/marzigo/marzigo/pull/596",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/zernio-errors",
    "title": "Zernio errors and fallbacks: a write that may have run reads as unknown (D921, THECMO-187)",
    "updatedAt": "2026-12-03T17:40:36Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-187-ERRORS: Zernio errors and fallbacks: unknown outcomes, 409, 403, 4xx reasons

## Summary
<!-- engineering-memory:summary:start -->
A Zernio write that may have run (5xx, unreadable reply, in-flight 409) now reads as unknown, so the AI does not post or email twice; refusals use words that fit the request.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T21:56:35.6795453+05:00 — Task claimed.
- 2026-12-03T22:17:13.4727398+05:00 — Root cause: client.ts mapped every 5xx and unreadable 2xx to vendor_error "try again", and every code-less 409 to the duplicate-post text, even on writes that carried an Idempotency-Key.,Fix (D921): write-aware status_unknown in client.ts and account-client.ts; keyed code-less 409 is in-flight; path-aware 404/409; code-less 403 reconnect on posts/ads/analytics; missing_field and wrong_state reasons; CRM create, CRM note and place action sent as writes.,Checks: 19 new adapter tests (15 failed on main), 18 Zernio adapter files 368 pass, 16 app files 932 pass, core 78, jobs 21; tsc adapters, app, core clean; Biome clean. Jobs tsc not run (no worker types file).
- 2026-12-03T22:40:48.4131721+05:00 — Codex review (gpt-6.1-sol high) found 4: fixed keyed mail 409, unreadable 2xx on unkeyed creates, field from param; rejected inbox platform_api_error 502 (network refusal, unchanged behaviour).,Rebased on main after PR 594 merged; draft PR 596 opened.
- 2026-12-03T22:54:29.5292694+05:00 — PR 596 review: two Astra xhigh passes on af4d2cb7, findings checked against code and spec. Real issues: inbox 502 platform_api_error may be delivered (spec) but reads as refused; CRM create-with-note says add the note again on unknown; about 20 writes lack write:true (calendar event create among them); post create with a 2xx but no id says try again; a failed retry drops the first unknown; code-less 403 sends ads add-on and scope refusals to reconnect.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The Zernio audit (THECMO-187) found that a write Zernio may have done could reach the AI as a plain failure. The AI then tries again, and a post, an email or a CRM note can go out twice. Other refusals used post wording on store, ads and inbox calls, or pointed the AI at a tool that cannot help. This PR fixes the whole "Errors and fallbacks" filter of the audit (D921).

## What changed

**A write that may have run now reads as unknown** (`status_unknown`). callTool keeps the hold, and the AI is told not to send it again.
- A 5xx on a write. A 501 stays a plain error, because the route does not exist and nothing ran.
- A 2xx on a write that Marzigo cannot parse.
- A 409 with no code on a call that carried an Idempotency-Key. This is Zernio's "first try still running" answer, which has no documented code. Before, the AI was told to change the post text, which makes a new key and a second post.
- This applies to both clients: the posting client and the account client (mail, calendar, files). A keyed mail send's code-less 409 is unknown too.

**Three writes that could repeat after a timeout are now sent as writes:** a new CRM person, a CRM note and a Business Profile place action. Zernio takes no Idempotency-Key on those routes, so none is sent. A 2xx reply Marzigo cannot read on them is unknown too.

**Refusals in the words of the request**
- 404 and 409 speak of posts only on post and account paths. Elsewhere: "Nothing with that id was found" and "That already exists or is in use, so nothing was changed."
- A 403 with no code on post, ads or analytics paths asks the owner to reconnect, with the Connections link.
- Two documented codes get Marzigo's own words: `missing_required_field` (names the field, read from Zernio's top-level `param`) and `invalid_resource_state`.

**Smaller fixes**
- Unknown-outcome hints name the matching read tool, never `usage_list`, which cannot settle it.
- The HTTP status stays out of the message (D329).
- The wrong production host message no longer names the supplier (D243).
- "The Marzigo team has been told" was not true: no alert backs it. The hint now asks the AI to report it with `support_report` and the call id. `TELL_TEAM` is one shared constant now, not three copies.
- The CRM and store wrappers keep the unknown answer, in their own words.

## Not changed, on purpose

- Zernio's own error message is still never logged. It can echo the request (THECMO-97). The audit suggested logging a scrubbed copy.
- A post that failed on every network still pays the big media fee for the GB it sent. The 2026-10-29 big media fee rule charges each time a file is sent. This is an owner decision.
- A 502 `platform_api_error` on an inbox reply or DM still reads as the network's refusal. Zernio passes on the network's own error, so nothing went out. The inbox already did this before this PR.
- The audit's example of a 422 for a past schedule date does not happen. Zernio publishes a past `scheduledFor` at once (OpenAPI).

## How it was checked

- `packages/adapters/test/zernio-errors-d921.test.ts`: 21 tests. The first commit's 19 tests (15 fail on `main`) and 2 added after review all pass.
- All 18 Zernio adapter test files: 370 pass.
- App tests that use the Zernio fake (social, ads, ads insight, CRM, Business Profile, store, store blogs, zernio.run, inbox, outreach, calendar accounts, conversion destinations): 932 pass. One test changed on purpose: a review reply that meets a 500 is now marked `unknown`, not `failed`. A 400 still marks it `failed`. Its two reviews have their own reviewer names, so a later test that counts unique names still passes.
- Core (CRM copy retry, store orders, unknown posts, CRM settings): 78 pass. Jobs (Zernio, inbox, ads): 21 pass.
- `tsc` clean on adapters, app and core. Biome clean.
- Codex review (gpt-6.1-sol, high, read-only) found 4 issues. Fixed 3 in the third commit: the keyed mail 409, an unreadable 2xx on the three unkeyed creates, and the field name from `param`. Rejected 1: see the inbox 502 note above.

## How to test

```bash
pnpm test --filter @cmo/adapters -- zernio-errors-d921
```

## Follow-ups

- Owner decision: should a post that failed on every network pay the big media fee?
- The other audit filters (Wording, the rest of zernio.run policy) come in their own PRs.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798911636&installation_model_id=444514&pr_number=596&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F596&variant=prove_it_works&signature=b3ed6f74cdfe7f68ac61232a8b2338c85db10cc4c514afa0f859a1132f9edfb0"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/596?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
