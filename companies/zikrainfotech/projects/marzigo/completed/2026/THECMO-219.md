<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-219",
  "title": "Activity and Auditing accuracy",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-219-activity-accuracy",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-219",
  "claimId": "cb2ae03b-787e-49dc-af33-9b9e277741ee",
  "startedAt": "2026-12-10T15:01:22.8248416+05:00",
  "updatedAt": "2026-12-10T16:21:56Z",
  "completedAt": "2026-12-10T16:21:56Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only: older audit/* branches are tool and skill audits, THECMO-195 is the Activity visual redesign, and the activity-audit scratch worktree is this task's read-only main checkout. This task fixes the accuracy of call records, approvals and Activity wording.",
  "changeRequest": {
    "provider": "github",
    "id": "685",
    "url": "https://github.com/marzigo/marzigo/pull/685",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-219-activity-accuracy",
    "title": "THECMO-219 part 1: Check inputs before the yes, and say when a yes is spent",
    "updatedAt": "2026-12-10T16:33:48Z",
    "mergedAt": "2026-12-10T16:21:56Z",
    "closedAt": "2026-12-10T16:21:56Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-219: Activity and Auditing accuracy

## Summary
<!-- engineering-memory:summary:start -->
Owners no longer approve calls that cannot run, and Activity, the usage log and the MCP usage tools now show one true record per request, with the right cost, status, blame and day.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Prod 2026-12-10 (call_01M9FMQYXCPJ6PGET9WDC2D3PJ, Google Antigravity): media.video asked for a yes, then failed after the yes with 'prompt is over 4000 characters'; the AI reused the approval and got approval_mismatch; the person approved three times for one clip. The Activity sheet also showed the finished clip as 'Timed job' and 'Picture', wrapped 'Not charged' mid-word, and the KPI card read 55000%.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
media.video's 4,000-char prompt limit lives only in the handler (promptOf, apps/app/src/tools/openrouter.ts:219); the catalog schema has prompt: z.string() with no max (packages/catalog/src/tools/media.ts:1320), so the check runs after the approval and the AI never sees the limit. Async job finish rows are written with surface job, which the web labels Timed job.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Recommended: one prepare step per paid or approval tool that callTool runs before quote and approval, plus a contract test that handler limits exist in zod.
- Recommended: give the yes back when an approved call fails on input before any supplier call, with a clear hint.
- Recommended: one shared finish-row builder with parent_call_id (expand-only), the original surface, and a sent-flag outbox resend.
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
- tsc clean for core, catalog, db, adapters, workflows, app, jobs, web and test projects on the stack top.
- Cross-part vitest files pass one at a time, including media-openrouter 213, billing pages 42, logical-calls 16, media-job 54, outreach-email 48, activity page 39.
- Not run: full pnpm check, e2e, MCP Inspector, browser checks.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T15:01:22.8248416+05:00 — Task claimed.
- 2026-12-10T15:01:45.3516286+05:00 — Diagnosed the media.video incident from prod call_record rows (read only).,Started a five-part read-only audit at origin/main 90a2993ff: approval order, call_record writes, web Activity, prod data, MCP replies and usage tools.
- 2026-12-10T15:05:31.1498697+05:00 — Audit done with 5 read-only Opus agents, spot-checked: 7 P1, 14 P2, 11 P3 after dedupe.
- 2026-12-10T15:05:41.3915688+05:00 — Prod 30 days: 29 approved calls failed after the yes (20 media.video, 18 or more preventable), 5 approval_mismatch, 369 async requests split into a free start row plus a priced job row, about 78 rows blame the wrong party; 0 money lost, 0 open holds, 0 unknown rows.
- 2026-12-10T15:05:44.4447382+05:00 — P1 class A: yes asked before cheap checks (media prompt length, content rule, frames, storage, voice, scene; library.delete, forms.delete, context.forget, site.publish, seo.ai_prompts); the validate hook is opt-in per family.
- 2026-12-10T15:05:47.3895683+05:00 — P1 class B: a failed approved call spends the yes (approvals/gate.ts:529) and the reply hints try again, so the retry hits approval_mismatch.
- 2026-12-10T15:05:50.5151499+05:00 — P1 latent: media and outreach finish rows are sent once and errors swallowed (media/jobs.ts:1498); reconcile settles unknown timed calls without updating the row (tools/call.ts:1160).
- 2026-12-10T15:05:53.6705261+05:00 — P1 UI and MCP: a started job reads Made a video clip; the trend percent has no floor (activity-range.ts:184); a deferred job envelope says cost_usd 0.
- 2026-12-10T15:05:59.8461270+05:00 — Findings page: .tmp/diagrams/thecmo-219-activity-audit.html.
- 2026-12-10T15:07:19.1662411+05:00 — Count after final dedupe on the page: 32 findings (7 P1, 16 P2, 9 P3).
- 2026-12-10T15:13:20.4355108+05:00 — Worktree .worktrees/thecmo-219 on fix/thecmo-219-activity-accuracy from origin/main; part 1 plan (check before the yes, honest reply after) at .tmp/plans/thecmo-219-approvals.md, waiting for approval.
- 2026-12-10T15:45:54.8986447+05:00 — Part 1 A and B built in one commit 870335749 (local, not pushed): validate checks for media and five tools, spent-yes reply and refused status, contracts regenerated, D1036 to D1038; Codex deep review running.
- 2026-12-10T15:55:04.8082071+05:00 — Codex deep review of part 1 found 4 real P2s (tap and web got the spent-yes reply, a running image twin was blocked by a gone reference, blank required image ids passed, ratio hint offered schema-rejected ratios); all fixed in 55225c1c2 with tests.
- 2026-12-10T15:55:09.9084203+05:00 — Remaining 26 findings split into stacked worktrees on 55225c1c2: records (Opus), usage and MCP (Sonnet), web Activity (Sonnet), failing prod tools (Sonnet); async start and finish rows join on (org_id, hold_id) in the usage service, no new column.
- 2026-12-10T17:14:42.3229892+05:00 — Parts 2 to 4 and the tools fix stacked on part 1 (4322228ec, e4bc78599, df8bb9d2c, 272cf0946, b5249ce82, 3f2df62e9); decisions moved to D1040 to D1050 after a D1036 clash with THECMO-218; 13 cross-part test files pass on the stack top. Codex Astra high review of parts 2 to 4 found 8 real P2s and no P1; fixes running.
- 2026-12-10T17:39:04.4728284+05:00 — The 8 Codex P2s on parts 2 to 4 are fixed in 29a7b0861 (usage money by settle time via MONEY_CALLS, unknown starts pair, resent rows keep done_at, vendor blame kept past retries) and 0ad1e666b (chart count, waiting link, Santiago midnight, All time zone). Stack top is fix/thecmo-219-tools; nothing pushed.
- 2026-12-10T17:45:08.5963494+05:00 — Rebased the stack on origin/main (decisions now D1040 to D1050 after THECMO-218 took D1036 on main) and opened drafts: umbrella marzigo/marzigo#684, split parts #685 to #689 stacked in merge order; CI watchers running.
- 2026-12-10T17:47:19.1946100+05:00 — Himesh asked to merge each part as soon as its check job is green, in stack order #685 to #689, with merge commits; the umbrella #684 stays open and unmerged. Each next part is retargeted to main after its parent merges.
- 2026-12-10T16:21:56Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-219 part 1 of 5. Base: `main`.

## What changed
- Media input rules (prompt length, content rules, Library images by id, Library room, voice, saved name, image ratio) run in the validate hook, before the price, the hold and the yes. Media prompt schemas carry the 4,000 character limit, so the AI sees it.
- The same holds for `library.delete`, `forms.delete`, `context.forget`, `site.publish` and `seo.ai_prompts`.
- An approved chat call stopped by its own input replies with `approval_used: true` and one next step, and logs `refused`. Tap and web runs keep their plain error.
- An unsupported image ratio is refused before the yes instead of quietly made in another shape. A blank required image id is refused before the yes. A running image job still answers its twin.

## How to test
`npx vitest run test/tools/media-input-before-yes.test.ts` (apps/app), `npx vitest run test/approvals/approvals.test.ts` (packages/core).

Decisions D1040 to D1042. Codex review (Astra, high) found 4 P2s; all fixed in the second commit with tests.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/685?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
