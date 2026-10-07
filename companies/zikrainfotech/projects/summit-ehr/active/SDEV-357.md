<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-357",
  "title": "Q/A Agent Chat",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-357-agent-chat-qa",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-357-agent-chat-qa",
  "claimId": "5dedfa5d-5b1b-4d2e-bfad-4f1de055f778",
  "startedAt": "2026-10-07T16:12:12.1624108+05:00",
  "updatedAt": "2026-10-07T22:05:23.5334313+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "QA bug hunt on the merged AI chat in dev; #82 is the kept umbrella review PR, other PRs are deps/tests/docs",
  "changeRequest": {
    "provider": "github",
    "id": "250",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/250",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-357-agent-chat-qa",
    "title": "fix(ai-chat): SDEV-357 QA fixes for idle errors, Stop and recovery",
    "updatedAt": "2026-10-07T16:28:21Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-357: Q/A Agent Chat

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
QA of the staff AI chat: an idle chat shows an error after a few minutes; hunt for similar bugs and report.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Aegra closes an idle thread event stream after 30 s (session.py _IDLE_GRACE_SECONDS); langgraph-sdk 1.11 treats each clean close as a failure and gives up after 5 reconnects with no data, so stream.error surfaces as 'Answer interrupted' about 3-4 minutes after the last run.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Fix idle-stream error in the client hook, not vendored Aegra: hide stream errors that arrive while no run and no history load is active; next submit clears the SDK error and reopens the stream.,Reconnect banner shows only while a run is active.
- Stop fix keeps per-thread submission tokens in memory; never cancels runs without this tab's token, so a colleague's run on a shared thread stays safe.,Reload support (sessionStorage token) deferred: it needs auth-provider sign-out cleanup changes.
- User asked for all fixes on one branch: fix/sdev-357-agent-chat-qa; Stop commit cherry-picked from fix/sdev-357-agent-stop (that branch kept, not deleted).
- UI polish on stacked branch ui/sdev-357-ai-chat-polish (same worktree), separate PR from #250: light delayed skeleton, rail skeleton instead of full-screen loader, all notices above composer, Dismiss instead of Give up, calmer composer, ShineBorder removed.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Idle chat no longer shows Reconnecting every 30 s or Answer interrupted after ~4 min (use-aegra-chat.ts).
2. Stop cancels the first run of a new chat and a run revisited after a thread switch (use-agent-stop.ts, branch fix/sdev-357-agent-stop).
3. Gateway passes upstream 401 on thread lookup as 401; 403 stays 404 (proxy.ts loadOwnedThread).,Double-send guard, Give up leaves unreadable link, per-thread stop pending, retry rejoins via controller.hydrate on connection errors, maxReconnectAttempts 10, rail drops deleted threads, New chat pushes history, background run banner with 5 s status poll.,Stop after reload: submission token in sessionStorage, cleared at sign-out and clinic switch (clearAegraThreadKeys).
4. Harness staging auth answers 503 (not 401) when Summit cannot verify a session, so outages no longer sign users out.,Review fixes: idle-error rule limited to connection errors with no send in flight; leave-disconnect keeps Stop record; New chat push via push-next-publish flag; background banner title from rail and cleared on delete or clinic switch; stop errors stay in their thread; rail keeps threads created after the refresh read.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(staff)/ai/_hooks/use-aegra-chat.ts,apps/web/src/app/(staff)/ai/tests/use-aegra-chat.test.tsx
- apps/web/src/app/(staff)/ai/_hooks/use-agent-stop.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test use-aegra-chat + run-status: 33 pass; new idle test fails without the fix; tsc --noEmit apps/web clean; biome check on edited files clean.
- Stop fix: use-aegra-chat + use-agent-stop tests 37 pass; both new tests fail on old hooks; tsc apps/web and biome on edited files clean.
- All AI chat, storage and auth web tests 302 pass; proxy tests 67 pass; harness test_staging_auth 22 pass; tsc web+api, biome, ruff clean.
- Browser self-review (headless Chromium, staging test login as Provider): landing light/dark, live chat stream, finished table, rail open, mobile 390px, gateway-down error notice light/dark; fixes committed 5400957dc and follow-up.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-07T16:12:12.1624108+05:00 — Task claimed.
- 2026-10-07T16:20:31.8674613+05:00 — Bug hunt done (read-only): idle-stream error confirmed in code; also found stop not cancelling on new or rejoined threads, double-Enter double thread, Give up no-op on unavailable link, retry re-asks answered question, stale thread list, gateway 401 to 404, minor history and banner bugs.,Handoff: report given to user; no code changed; awaiting choice of fixes.
- 2026-10-07T17:06:47.6316279+05:00 — Idle-stream fix committed b2c91e1e5 on fix/sdev-357-agent-chat-qa; not pushed; browser check on staging still owed.
- 2026-10-07T17:17:24.5333908+05:00 — Stop fix committed on fix/sdev-357-agent-stop (worktree .worktrees/sdev-357-agent-stop); not pushed; browser check owed.
- 2026-10-07T17:33:23.0582426+05:00 — All 11 QA bugs committed on fix/sdev-357-agent-chat-qa (5 commits); three-agent review running; not pushed.
- 2026-10-07T17:41:28.3193573+05:00 — Three-agent review done and fixed (commits ab360e74a, 1a1477da4). Local stack moved from sdev-367 worktree to this branch with staging web env (agent via svc.staging); rebuild running.
- 2026-10-07T18:07:11.0965032+05:00 — PR #250 opened against dev (7 commits). Local stack runs this branch against staging; staging test login works. Browser QA steps listed in the PR; old branch fix/sdev-357-agent-stop kept pending user OK to delete.
- 2026-10-07T18:10:46.7983778+05:00 — Deleted local branch fix/sdev-357-agent-stop and its worktree (never pushed; commit 11c12282d already on PR #250 as d53d68bde).
- 2026-10-07T18:21:34.6190695+05:00 — dev merged into fix branch locally (a2cfbf45a, not pushed). UI polish committed 7c1cad77b on ui/sdev-357-ai-chat-polish; 300 chat tests, ui-policy, lint:css, tsc, biome clean; awaiting user browser review; not pushed.
- 2026-10-07T18:26:12.2393531+05:00 — UI branch: landing/new-thread skeletons (82889ef73) and smoother streaming with word reveal, 1px block-in, real shimmer utility, fading caret (a55e167b7); 309 chat tests, ui-policy, lint:css, tsc, biome clean; not pushed.
- 2026-10-07T18:29:45.7110145+05:00 — Agent prompt fix on separate branch fix/sdev-357-agent-patient-prompt (worktree .worktrees/sdev-357-agent-prompt, commit 5b0b8fd9d): no invented patient fields, confirm before patient_add, success only from tool results, plain-action todos closed before turn ends; harness 71 tests pass, ruff clean; not pushed.,UI branch: todo drawer fits its list, solid, no blur (5cbd5703c).
- 2026-10-07T18:58:50.3185302+05:00 — UI: text blocks no longer run together (d157071f0); landing flash on opening a thread fixed by tracking New-chat threads locally (verified in browser: skeleton -> transcript). Prompt: no self-narration, ask required details up front (0bd5237df, 29787f488).
- 2026-10-07T19:11:57.9070991+05:00 — PRs #251 (UI, stacked on #250) and #252 (prompt, into dev) opened. Local stack runs local/sdev-357-all-prs (merge of all 3 PRs, not pushed) with web on staging env; local agent cannot run (no AWS credentials on machine), so gateway/prompt changes only verifiable after staging deploy.
- 2026-10-07T19:19:49.9049037+05:00 — Pushed: #251 links only tool-returned patient refs and wraps tables (3a3d86aec); #252 staff audience, decline untooled requests, no example refs (fb58d1f00); PR bodies updated; combined local branch refreshed, web synced.
- 2026-10-07T19:33:14.7760778+05:00 — Final browser review (staging Provider test account): fixed early Stop never cancelling on Aegra (match by context.summit_membership, bb7042043 on #250), duplicate gateway-down notice (150307f7a) and send ignored while rail loads (#251); verified cancel sent and no busy error. SDK unhandled ConnectionError on gateway-down left as SDK issue.
- 2026-10-07T19:49:09.7979207+05:00 — PR review pass (3 reviewers): #250 token/sessionStorage and leavingRef removed, Stop matches by context.summit_membership (b029fcb10); #251 fresh-thread prune, hidden-conversation notice dedupe, dead Loader/TextShimmer removed, class/copy tests trimmed, lost tests restored (b11661d58); #252 prompt rewritten as one ordered flow, tests consolidated (98402722f). All pushed, PR bodies updated.
- 2026-10-07T21:28:28.9762500+05:00 — Final browser review round 2: cancel cut off by Bun 10s idle timeout -> exempt cancel route (e2f5e96cc, #250); streaming perf (rail memo, cached formatters, stable retry; p95 frame 333->50ms) and per-word 2px blur-in (78e326ce5), task drawer slide-in (045b7c719), New chat push race during load (47aa9a483) on #251. All pushed.
- 2026-10-07T21:57:15.4627502+05:00 — Staging agent is openai.gpt-oss-120b (agent-services.ts); its tool-call preambles leaked as answer text. UI folds text that arrives with a tool call into collapsed reasoning (fc67c4184, #251); prompt tells it to write nothing before/between tool calls (e10bc7782, #252). Registered-patient box links the chart (91e6d0d34). Thread switching verified loading correctly; empty threads are stopped/failed runs. GitHub push returning 500 at 16:56Z; retrying.
- 2026-10-07T22:05:23.5334313+05:00 — No-answer line added (889220dea, #251). 'Answer missing until I sent ?' traced: a second view of a running conversation doesn't rejoin live on local next-dev builds, including plain dev code; production build on app.staging rejoins live. Not a regression; no change. GitHub 500s cleared; all three branches pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-357: Q/A of the staff AI chat. This PR fixes the reported bug, where an open chat showed an error after a few idle minutes. It also fixes ten more bugs found in the same QA pass.

**Idle and connection errors**
- An idle chat no longer flashes "Reconnecting" every 30 s or shows "Answer interrupted" after about 4 minutes. The cause: Aegra closes an idle thread stream after 30 s, and the SDK counts each empty reopen as a failure. A stream error is now hidden only when it is a connection error and no send is in flight, so a real run failure still shows.
- "Try again" after a dropped connection rejoins the thread (`hydrate`) instead of asking the question again, which the server refused as busy. The stream retries 10 times before giving up, not 5.

**Stop**
- Stop now cancels the first answer of a new chat. It also cancels a run you come back to after a thread switch, a Back press or a reload.
- A run id is kept per thread only while that thread stays open. Without one, Stop lists the thread's running and pending runs and cancels the clinician's own, matched by the membership the gateway stamps into each run's context (Aegra's runs carry no metadata, so a submission token never comes back). A colleague's run on a shared thread is never touched.
- A stop still settling in one thread no longer blocks sending, or stopping, in another. A stop that fails later is not reported in a different thread.
- Found in a browser review against staging: an early Stop never cancelled because the original token match could not work on Aegra. Verified after the fix: Stop pressed at once sends the cancel, and the answer stops.

**Thread rail and navigation**
- Pressing send twice opens one thread and one run, not two.
- "Give up" on an unreadable conversation link now leaves the link.
- The rail drops conversations deleted or made private elsewhere. It keeps the open conversation, and any created after the refreshed page was read.
- "New chat" pushes a history entry, so Back returns to the previous conversation.
- A run left behind in another thread is named in the composer and marked in the rail until the server says it has finished. Its status is polled every 5 s with `GET /threads/:id`, which is not rate-limited.

**Auth**
- Stop's cancel (`POST …/runs/{id}/cancel?wait=1`) waits for the run to stop and could outlast Bun's ten-second idle timeout, which cut it off with no CORS headers. A browser check timed one failure at 9.3 s. The cancel route now shares the stream routes' timeout exemption.
- The gateway passes an upstream 401 on a thread lookup through as 401, so the browser refreshes its token. Before, it returned 404 "Conversation unavailable". A 403 still reads as 404, so no thread outside the caller's scope is confirmed to exist.
- Aegra's staging auth now answers 503, not 401, when Summit cannot verify a session (timeout, network error, 5xx, bad config). Without this, a short Summit outage would sign users out through the 401 above.

## Verification

- [x] Tests were added or updated first. Each new test was seen failing on the old code, except the reload-Stop and deleted-thread tests.
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (not run locally; CI runs it)
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes (no doc change needed)
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [x] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (`@changes` updated on the lifted hooks)

- `bun test "apps/web/src/app/(staff)/ai/tests/"`: 297 pass, 0 fail
- `bun test apps/api/tests/agent/proxy.test.ts apps/api/tests/agent/stream-timeout.test.ts`: 72 pass, 0 fail
- `uv run --extra dev pytest tests/test_staging_auth.py` (agents/harness): 22 pass
- `bunx tsc --noEmit -p .` in apps/web and apps/api: clean
- `bunx biome check` on the changed TS files: clean. `ruff check` on the changed Python files: clean.
- Manual: a local web container on this branch, pointed at the staging API and agent, signed in with a staging test account. The browser steps below have not all been run yet.

Review: three review passes (React state and races, auth and security, SDK behaviour). Their findings are fixed in the last two commits. One is deferred because it was there before this PR: a late `onCreated` can attach a run id to the wrong thread, if you send in one thread, switch, and send in another before the first run id arrives.

**To check in a browser:** stay idle 5 minutes on an answered chat. Press Stop right after starting a new chat, then send again. Leave a long answer running, switch threads, come back, and press Stop (and again after a reload). Click New chat, then press Back.

## Architecture and security impact

- Gateway (`proxy.ts` `loadOwnedThread`): only an upstream 401 passes through. Aegra's 401 depends only on the bearer token, the clinic header and `/v1/session`, never on the thread, so it reveals nothing about a thread.
- Harness (`staging_auth.py`): 401 only when `/v1/session` itself returns 401 or 403. Every other failure is a 503, which the gateway maps to 502.
- Stop's membership match is a courtesy, not an access control. Run listing and cancel still go through the gateway's thread scope check, and Aegra only lists runs for the caller's own identity.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/250?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793970418&installation_model_id=432349&pr_number=250&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F250&signature=0d240ebccf1506ffed85163bf4d891171e9de3701b39b418cdd9763c7e245d57"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
