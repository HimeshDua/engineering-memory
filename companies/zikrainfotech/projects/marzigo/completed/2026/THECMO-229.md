<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-229",
  "title": "Marzigo and Seedance 2.5 model integration issues",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-229-seedance-faces",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-229",
  "claimId": "086a2c1d-e7f9-4807-b731-b2465909607e",
  "startedAt": "2026-12-10T22:15:00.9530846+05:00",
  "updatedAt": "2026-12-17T22:37:04.5642923+05:00",
  "completedAt": "2026-12-17T22:37:04.5642923+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Seedance face refusal investigation; THECMO-228 and THECMO-205 do not cover Seedance or video",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-229: Marzigo and Seedance 2.5 model integration issues

## Summary
<!-- engineering-memory:summary:start -->
Investigation only: Seedance 2.5 video failures with human faces come from ByteDance's real-face check, not Marzigo; no code changed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A teammate reported that Seedance 2.5 videos fail whenever a human face appears and suspected Marzigo restrictions.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
ByteDance's Seedance 2.0 and 2.5 refuse start or reference images with real-looking faces (ModelArk rule; AI-made faces are often flagged too). OpenRouter returns status 400, and Marzigo only rewords it when the vendor text names a real person next to an image (REAL_PERSON in packages/adapters/openrouter/client.ts). Marzigo runs no face check of its own.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No code change: the behavior is already documented in D968 (2026-12-04), and the skill and Seedance bestFor line already steer real people away from Seedance.,Guidance for the team: real person photos go to Veo 3.1 or Wan 3.0 from a start image, or media.presenter; made-up people for Seedance are drawn from words with Seedream 5.5 (no photo, no edit of a photo).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/openrouter/client.ts: REAL_PERSON mapping to the real_person_image refusal (read only).,packages/adapters/openrouter/models.ts: Seedance 2.5 bestFor line (read only).,packages/catalog/src/tools/video.ts: 4,000 character prompt limit (read only).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read-only production D1 queries (media_job, call_record), last 14 days: Seedance 25 done and 17 failed, all for one org.,10 failures since 2026-12-07 were the real-looking face refusal (status 400, invalid_input), 2 were vendor content-rule stops (2026-12-03, 2026-12-09), older ones lack a reason; nothing was charged on any.,5 more media.video calls failed on the Marzigo 4,000 character prompt limit.,Seedance docs checked: ModelArk says Seedance 2.0 and 2.5 do not take real-face references; real people need per-person likeness verification. Workers logs (openrouter_request_refused) not read: the Cloudflare connector is not authorized.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T22:15:00.9530846+05:00 — Task claimed.
- 2026-12-10T22:16:23.5909979+05:00 — Investigation done and findings reported to Himesh; optional follow-up is a note for the teammate. Planned branch and worktree were never created.
- 2026-12-17T22:37:04.5642923+05:00 — Task closed as completed: Investigation only, no code change; later Seedance face work shipped in PR 787 under THECMO-288.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
