<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-ERRORS",
  "title": "Zernio errors and fallbacks: unknown outcomes, 409, 403, 4xx reasons",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-errors",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-errors",
  "claimId": "2673b6f6-512d-47c5-8ce0-29a097f2d2f4",
  "startedAt": "2026-12-03T21:56:35.6795453+05:00",
  "updatedAt": "2026-12-03T19:08:41Z",
  "completedAt": "2026-12-03T18:58:17Z",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "None of the flagged PRs touch packages/adapters/zernio client, rejections, crm or business-profile; 594 changes only zernio-run policy",
  "changeRequest": {
    "provider": "github",
    "id": "596",
    "url": "https://github.com/marzigo/marzigo/pull/596",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/zernio-errors",
    "title": "Zernio errors and fallbacks: a write that may have run reads as unknown (D921, THECMO-187)",
    "updatedAt": "2026-12-03T18:58:21Z",
    "mergedAt": "2026-12-03T18:58:17Z",
    "closedAt": "2026-12-03T18:58:17Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-187-ERRORS: Zernio errors and fallbacks: unknown outcomes, 409, 403, 4xx reasons

## Summary
<!-- engineering-memory:summary:start -->
A Zernio write that may have run (5xx, unreadable or empty reply, in-flight 409, a refused retry after a lost reply) now reads as unknown, so the AI does not post, message or log a CRM note twice; refusals use words that fit the request and never promise a fix that cannot work.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The THECMO-187 audit found that a write Zernio may have done could reach the AI as a plain failure, so it tried again and a post, an email, a DM or a CRM note could go out twice; refusals used post wording on store, ads and inbox calls, and hints pointed at tools that cannot settle the case.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
client.ts and account-client.ts mapped every 5xx and unreadable 2xx to vendor_error "try again" and every code-less 409 to the duplicate-post text, and write detection depended on an opt-in write flag that 17 adapter writes never set; wrappers (inbox, CRM, retry helpers) turned an unknown result back into a plain failure.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D921: a write (write: true) that meets a 5xx other than 501, an unreadable or empty-of-id 2xx, or a broken reply body is status_unknown; a 501 means the route does not exist, so nothing ran.
- A code-less 409 on a keyed write is the first try still running (status_unknown); the rule applies to writes only, so a keyed dry run is not read as running.
- Inbox 5xx platform_api_error stays unknown (the spec says Meta may have delivered it); only a 4xx platform error is the network's refusal. This reversed the PR's first choice.
- A code-less 403 on post, ads and analytics paths offers reconnect as one option, never promised (Zernio also sends it for add-ons, betas, key scopes and ownership); an add-on 403 names Marzigo's plan.
- zernio.run treats a fixed list of check and estimate POSTs as reads; validateOnly is not trusted, since some networks ignore it.
- Left out on purpose: logging Zernio's error text (THECMO-97), the big media fee on a fully failed post (owner decision), past scheduledFor (publishes at once).
- Merged on the passed check job at the owner's request; Preview, e2e and MCP Inspector not run.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 28fa15e9: failing tests for unknown write outcomes, 409, 403 and 4xx reasons (15 failed on main).
2. fb2853c9: write-aware status_unknown in both clients; keyed code-less 409 in flight; path-aware 404 and 409; 403 and 4xx reasons; CRM create, CRM note and place action sent as writes; hints name read tools and support_report, no HTTP status, no supplier name.
3. af4d2cb7: first Codex review fixes: keyed mail 409, unreadable 2xx on the unkeyed creates, field from param.
4. 0bb72db9: two Astra xhigh review fixes: inbox 5xx stays unknown; write true on 17 more adapter writes; a create 2xx with no id or a broken body is unknown; a refused retry keeps the first unknown; CRM new-person note wording; 403 and 404 wording; zernio.run check POSTs and dropped write reply; keyed 409 for writes only.
5. acebc346: Codex review of the fixes: a local error on the post retry keeps unknown; unreadable CRM change replies are unknown; CRM change after a logged note says check first.
6. Merged to main as 841bf7b0 (PR 596, squash).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio: client.ts, account-client.ts, rejections.ts, inbox.ts, crm.ts, business-profile.ts, posts.ts, ads.ts, ads-manage.ts, accounts.ts, queue.ts, reviews.ts, files.ts, commerce.ts, google-data.ts, index.ts
- packages/core/src/crm/service.ts, packages/core/src/zernio-run/policy.ts (changesNothing)
- apps/app/src/tools: social.ts (createWithRetry), business-profile.ts (once), calendar.ts (unknown wording), zernio-run.ts
- Tests: packages/adapters/test/zernio-errors-d921.test.ts and zernio-crm.test.ts; apps/app/test/tools crm, social, zernio-run and business-profile tests; packages/core/test/zernio-run-policy.test.ts
- docs/decisions.md D921
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Before review fixes: 18 Zernio adapter files 368 pass, 16 app files 932 pass, core 78, jobs 21; tsc adapters, app, core clean; Biome clean.
- Reviews: Codex gpt-6.1-sol high (4 findings, 3 fixed, inbox 502 later fixed); two Astra gpt-6-astra xhigh passes (9 confirmed issues, all fixed); Codex gpt-6.1-sol high on the fixes (3 gaps, all fixed).
- After acebc346: adapters 18 Zernio files pass (d921 30, crm 9); core policy and CRM 209, disconnect and workspace 28; app CRM, social, zernio.run, Business Profile, calendar, store, ads insight, ads, social inbox, workspace, connections page pass; tsc adapters, core, app clean; Biome clean. Codex gpt-6.1-sol high review of the fixes found 3 gaps, all fixed in acebc346.
- Not tested directly: a local (non-vendor) error on the post retry; covered by reading.
- PR 596 check job (typecheck, lint, test and build) passed on acebc346 in run 47175252731. Preview, e2e and MCP Inspector did not run before merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T21:56:35.6795453+05:00 — Task claimed.
- 2026-12-03T22:17:13.4727398+05:00 — Root cause: client.ts mapped every 5xx and unreadable 2xx to vendor_error "try again", and every code-less 409 to the duplicate-post text, even on writes that carried an Idempotency-Key.,Fix (D921): write-aware status_unknown in client.ts and account-client.ts; keyed code-less 409 is in-flight; path-aware 404/409; code-less 403 reconnect on posts/ads/analytics; missing_field and wrong_state reasons; CRM create, CRM note and place action sent as writes.,Checks: 19 new adapter tests (15 failed on main), 18 Zernio adapter files 368 pass, 16 app files 932 pass, core 78, jobs 21; tsc adapters, app, core clean; Biome clean. Jobs tsc not run (no worker types file).
- 2026-12-03T22:40:48.4131721+05:00 — Codex review (gpt-6.1-sol high) found 4: fixed keyed mail 409, unreadable 2xx on unkeyed creates, field from param; rejected inbox platform_api_error 502 (network refusal, unchanged behaviour).,Rebased on main after PR 594 merged; draft PR 596 opened.
- 2026-12-03T22:54:29.5292694+05:00 — PR 596 review: two Astra xhigh passes on af4d2cb7, findings checked against code and spec. Real issues: inbox 502 platform_api_error may be delivered (spec) but reads as refused; CRM create-with-note says add the note again on unknown; 17 writes lack write:true (the review first said about 20 with calendar event create among them; calendar create already had the flag, a scan error); post create with a 2xx but no id says try again; a failed retry drops the first unknown; code-less 403 sends ads add-on and scope refusals to reconnect.
- 2026-12-03T23:58:28.2350069+05:00 — PR 596 squash-merged to main (841bf7b0) at the owner request, on the passed check job for acebc346 (run 47175252731). Preview, e2e and MCP Inspector were not run: the PR was a draft until the merge.
- 2026-12-03T18:58:17Z — Change request merged.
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
- A 404 speaks of posts or accounts only for a post (and anything under it) or one account itself. A 409 speaks of posts only on post paths. Elsewhere: "Nothing with that id was found" and "That already exists or is in use, so nothing was changed."
- A 403 with no code on post, ads or analytics paths says the network or the account's permissions do not allow it, and offers the Connections link as one option. Zernio also sends that 403 for a missing add-on, a beta, a key scope or an object the account does not own, so a reconnect is never promised. A 403 with `ads_addon_required` or `requiresAddon` names Marzigo's own plan.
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
- The audit's example of a 422 for a past schedule date does not happen. Zernio publishes a past `scheduledFor` at once (OpenAPI).

## Review fixes (fourth and fifth commits)

Two Astra reviews (gpt-6-astra, xhigh, read-only) found these. Each one was checked against the code and the spec first.

- **Inbox:** a reply, DM or private reply that meets a 5xx `platform_api_error` stays unknown. The spec says Meta may have delivered it, and for private replies "in most observed cases the reply was still delivered". Only a 4xx platform error reads as the network's refusal. This replaces the "on purpose" note this PR had.
- **Writes without the flag:** every adapter write that changes something now sends `write: true`. That covers CRM person, deal and settings updates; Business Profile details, attributes, services, menus, place action changes and removals, photo removal and the verification code; post delete; review reply delete; queue change; profile create and rename; account disconnect; and the Drive share link, which makes a public link. Check and estimate calls (ads estimates, validate, presign, verification options) stay reads.
- **A 2xx with nothing usable:** a create whose 2xx holds no id is unknown, never "try again". That covers posts, ads, campaigns, boosts, product sets, the Business Profile photo and the verification start. So is a reply body that breaks off on a write, and a CRM change whose reply cannot be read.
- **Retries:** after an unknown first try, a retry that fails any way keeps the outcome unknown. That covers social posts, bulk rows and Business Profile photos. Before, a 429 on the retry dropped the unknown row and released the hold.
- **CRM wording:** a new person whose note is unknown no longer says "add the note again". It asks the owner to check the CRM. A change to an existing person that is unknown after its note was logged says to check before calling again.
- **zernio.run:** check and estimate POSTs are sent without a key and are not writes. A reply dropped for naming another business after a change is now unknown, since the change may have gone through.
- **409 rule:** the keyed code-less 409 rule applies to writes only, so a dry run is not read as "still running".
- **Tests changed on purpose:** a Business Profile change whose services part meets a 503 is now `status_unknown`, and its change row is `unknown`. The undo still restores the old hours. A CRM deal change that meets a 502 is now unknown; a read's 502 still says the CRM is unavailable.

## How it was checked

- `packages/adapters/test/zernio-errors-d921.test.ts`: 21 tests. The first commit's 19 tests (15 fail on `main`) and 2 added after review all pass.
- All 18 Zernio adapter test files: 370 pass.
- App tests that use the Zernio fake (social, ads, ads insight, CRM, Business Profile, store, store blogs, zernio.run, inbox, outreach, calendar accounts, conversion destinations): 932 pass. One test changed on purpose: a review reply that meets a 500 is now marked `unknown`, not `failed`. A 400 still marks it `failed`. Its two reviews have their own reviewer names, so a later test that counts unique names still passes.
- Core (CRM copy retry, store orders, unknown posts, CRM settings): 78 pass. Jobs (Zernio, inbox, ads): 21 pass.
- `tsc` clean on adapters, app and core. Biome clean.
- Codex review (gpt-6.1-sol, high, read-only) found 4 issues. Fixed 3 in the third commit: the keyed mail 409, an unreadable 2xx on the three unkeyed creates, and the field name from `param`. The fourth (inbox 502) is fixed in the review fixes.
- After the review fixes: all 18 Zernio adapter test files pass, 378 tests in total, and the D921 file has 30. Core policy and CRM: 209 pass; disconnect and workspace: 28 pass. App: CRM, social, zernio.run, Business Profile, calendar accounts, store and ads insight pass, and so do ads, social inbox, workspace and the connections page (387 pass, 44 skipped by their own conditions). `tsc` is clean on adapters, core and app, and Biome is clean on the changed files.
- A Codex review of the fourth commit (gpt-6.1-sol, high) found 3 more gaps: a local error on the post retry, unreadable CRM change replies, and the CRM update wording. All three are fixed in the fifth commit; app CRM and social tests pass after it (128).
- Not tested directly: a local (non-vendor) error on the post retry. It is covered by reading; I found no clean way to fake it in the app tests.

## How to test

```bash
pnpm test --filter @cmo/adapters -- zernio-errors-d921
```

## Follow-ups

- Owner decision: should a post that failed on every network pay the big media fee?
- The other audit filters (Wording, the rest of zernio.run policy) come in their own PRs.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/596?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
