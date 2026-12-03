<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-185",
  "title": "CloudFlare Integration in Marzigo connectors",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "cloudflare/connect",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/cloudflare-connect",
  "claimId": "9891f9e3-1bf4-40b3-b152-0756b8e0fdb1",
  "startedAt": "2026-12-03T15:23:16.9591335+05:00",
  "updatedAt": "2026-12-03T16:45:11.2662088+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 558, 559, 562, 570 and THECMO-187 touch GitHub, website states, Files and Zernio connect; none touch a Cloudflare connection, token storage or cloudflare tools",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-185: CloudFlare Integration in Marzigo connectors

## Summary
<!-- engineering-memory:summary:start -->
A business can connect its own Cloudflare account (Cloudflare sign-in or a pasted API token) so its AI can read accounts and zones and call the Cloudflare API, with every write behind the confirm link.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo had no Cloudflare connection; site.connect_cloudflare was coming soon and the Composio Cloudflare app was off the offered list (D832).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Own Cloudflare connection over Composio: Composio cloudflare is API key only with fixed actions, no generic call and no Workers rollback, and would hold the owner token.
- OAuth (Z360 pattern) plus pasted API token fallback (DataForSEO own-key pattern) in one connection row per business; the token path ships before the Cloudflare OAuth client (K39) exists.
- external_account_id stays NULL so agencies can share one Cloudflare account across businesses.
- Every cloudflare.run write needs the confirm link (infrastructure_change); credential and membership paths are refused.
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
- Codex gpt-6-astra high review found 5 real issues: upload-token and turn_keys credential reads, Access policy writes, same-kind reconnect kept old approvals, disconnect could clear a replacement row, a failed refresh write lost the rotated token.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T15:23:16.9591335+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
