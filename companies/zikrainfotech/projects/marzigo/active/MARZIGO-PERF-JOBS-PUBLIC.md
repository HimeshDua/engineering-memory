<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-JOBS-PUBLIC",
  "title": "Speed: jobs paging and parallel public form reads",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/jobs-public",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-jobs-public",
  "claimId": "d86590ff-58d3-4aa2-8c05-0b2c7b7929d2",
  "startedAt": "2026-12-03T14:38:06.6068256+05:00",
  "updatedAt": "2026-12-03T16:42:18.3298706+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Speed sprint workstream from the 2026-12-02 perf audit; PR 537 (site edits, policy.ts) and PR 559 (GitHub install request) change different behaviour, and this branch only adds caching, batching or paging",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-JOBS-PUBLIC: Speed: jobs paging and parallel public form reads

## Summary
<!-- engineering-memory:summary:start -->
Background jobs page their work and public forms read in parallel, so reports and form pages arrive sooner.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS8-jobs-public.md in .tmp/perf-audit/impl-plan/assignment.json.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Lead decision 2026-12-03: hold JOBS-03 (hourly Plunk) and JOBS-05 (memory review, Zernio paging) for a queue-based follow-up (JOBS-02); revert them on this branch with one revert commit; keep first report every minute, parallel first-report reads, branded form parallel reads, Smart Placement for cmo-public. Reason: two review rounds show cron paging does not fit D1 and wall-time budgets; not customer-facing waits.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fixes 5952c575 (Plunk pass marked done only after its last page), 3ba389d5 (claim rechecks the hourly gap in the lease UPDATE), ef5ebed2 (memory review checks at most 40 businesses a minute, resumes from an org_id in jobs CACHE KV), 3a1919dc (Zernio 4 profiles a minute by org_id keyset, every profile once a day, state in KV).
2. Revert 2e30eb6b holds JOBS-03 and JOBS-05 for the queue split; kept aa5dd5f0, 9dbb5f0b, d0b65756, a664c8bb. Follow-up note: .tmp/perf-audit/scratch/plan-WS8/followup-jobs-queue.md. Final decision numbers D908 to D911.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One file at a time: core memory-dream 48, forms-design 19, brand-assets 20; jobs memory-dream 28, zernio 12, first-report 16, cron 2; app email/foundation 70, email/contacts 13, tools/first-report 18 (race, lease, cap); public form-design 6, brand-assets 8, forms 20, placement 1, bindings 5, share 21. Typecheck core, app, jobs, public 0; Biome clean. email/sending.test.ts not run.
- High-risk Astra review (241 s): first-report charging, form assets and Smart Placement fine. 5 real issues: P1 failed Plunk pass delays opt-outs another hour; P1 memory scan can exceed D1 1,000 queries per invocation; P2 Zernio pass can exceed 900 s cron wall time; P2 overlapping ticks bypass the hourly Plunk gate; P2 offset paging repeats profiles. Fixes sent to the implementer.
- After fixes: app email/foundation 72, jobs memory-dream 29, zernio 14, cron 2 (new tests failed first); typecheck core, jobs, app pass; Biome clean except 2 old warnings. Focused Astra re-review of the fix commits started.
- Focused Astra re-review of the fix commits (197 s): 4 new issues: P1 failed Plunk projects starve healthy ones past the D1 budget; P1 unbounded Zernio cleanup can exceed 900 s and repeat; P2 opt-out window now exceeds an hour; P2 memory review cursor skips busy businesses forever.
- After the revert: jobs first-report 16, cron 2, memory-dream 28, zernio 11; app first-report 18, email foundation 69; public form-design 6, brand-assets 8, forms 20, placement 1; core forms-design 19. Typecheck core, jobs, app, public 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:38:06.6068256+05:00 — Task claimed.
- 2026-12-03T14:43:59.7912799+05:00 — Plan WS8-jobs-public.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:59.6582496+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T15:50:19.9492864+05:00 — Implementation done: 7 commits on perf/jobs-public (memory review and Zernio paging, hourly Plunk pass, first reports queued every minute with parallel free reads, branded form parallel reads, Smart Placement for cmo-public). High-risk Astra review started.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
