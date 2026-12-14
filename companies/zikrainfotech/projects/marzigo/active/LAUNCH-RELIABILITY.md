<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-RELIABILITY",
  "title": "Ops alerts fan out, deep health in releases, cron steps fail alone",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/reliability-alerts-release",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-reliability",
  "claimId": "bb1efd48-9b34-4d47-afab-aa9e9b8cb3ee",
  "startedAt": "2026-12-14T16:10:23.4917866+05:00",
  "updatedAt": "2026-12-14T17:03:01.0103634+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix set of 2026-12-14, one area per branch. Matches are keyword hits: sibling LAUNCH-* tasks own other areas and files, PR 599 is the business-link connect flow, and the historical records are closed.",
  "changeRequest": {
    "provider": "github",
    "id": "718",
    "url": "https://github.com/marzigo/marzigo/pull/718",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "launch/reliability-alerts-release",
    "title": "Launch reliability: alerts reach more than one place, releases check real health, cron steps fail alone",
    "updatedAt": "2026-12-14T12:01:59Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LAUNCH-RELIABILITY: Ops alerts fan out, deep health in releases, cron steps fail alone

## Summary
<!-- engineering-memory:summary:start -->
Production failures now reach a list of people and a chat webhook, releases check real health and roll back both Workers, and one failing cron task no longer skips the rest or the weekly backup silently.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Launch audit 2026-12-14: one alert inbox through the same mailer as sign-in codes, a fixed /health in the release soak, rollback for cmo-app only, unwrapped cron calls that skip later steps and the Sunday 03:30 backup, swallowed startBrief read errors.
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
1. OPS_ALERT_EMAIL comma list plus optional OPS_ALERT_WEBHOOK_URL, channels independent; email-only bug reports stay failed or logged without email (D1090),/health/deep checks D1, KV and R2; in run_worker_first; soak pins the new version with the override header after a 60 s wait; EXIT trap rolls cmo-jobs back (D1091),every scheduled() call through step(), repeated failure alerts once; backup starts any minute 03:30 to 04:29 Sunday with a KV mark; daily freshness alert; startBrief logs failed reads (D1092)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest: ops-alert 11, start-brief 24, cron-steps 2, backup 7, backup-freshness 7, health 5, file-route 10, cron 2, support 26 passed,tsc core, workflows, jobs, app (src and test) clean; biome clean; bash -n and stub-wrangler rehearsals of gradual-deploy.sh,Opus high review: P1 (/health/deep missing from run_worker_first), 3 P2, 1 P3; all fixed in 25389d286 and rechecked clean
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:10:23.4917866+05:00 — Task claimed.
- 2026-12-14T16:10:24.0598044+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:03:01.0103634+05:00 — Draft PR passed the check job and is marked ready for review; Preview e2e runs next.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Branch: `launch/reliability-alerts-release` (the build, then the review fixes, then a merge of main). Launch audit fixes 5, 6 and 7 (High). Decisions D1090 to D1092.

## What changed

**Ops alerts (D1090)**
- `OPS_ALERT_EMAIL` takes a comma-separated list. Each address gets its own email.
- New optional Worker secret `OPS_ALERT_WEBHOOK_URL` (cmo-app and cmo-jobs): each alert is also posted as `{ "text": ... }` to a chat incoming webhook, such as Google Chat.
- Each channel is tried on its own (`Promise.allSettled`). A throttled or broken mailer does not stop the chat post, and the other way round.
- The result is `sent` when any channel delivered; only then does the hourly throttle start. All channels failing gives `failed`, as before.
- A failed channel logs `ops_alert_channel_failed` with the channel and the error kind. The webhook URL is never logged, and a fetch error is reduced to its kind because its text can quote the URL.
- Bug reports that could not reach Plane set `detailsByEmailOnly`: the chat post carries the title only, the report's words stay in email (D192). Such an alert counts as `sent` only when an email went: `failed` when every email failed and `logged` with no mailer, as before, so a title-only chat post never marks a report emailed or starts the throttle.
- Every caller that builds the alert config by hand now passes the webhook secret too (cmo-app: social, OpenRouter, Zernio routes and mailbox; cmo-jobs: alerts, dead letters, error rate, smoke, support; the memory review Workflow). The backup Workflow passes its whole env.

**Deep health and the release (D1091)**
- cmo-app answers `/health/deep`: `SELECT 1` on each D1 database, a read of `OAUTH_KV` and `CACHE`, and a head on `LIBRARY`. Each check has a 5 second limit. 200 with a map of checks, or 503 with `failed: [...]`. No error text in the reply. `Cache-Control: no-store`. The reply carries the serving version id (`CF_VERSION_METADATA`).
- `/health/deep` is in all three `run_worker_first` lists in `apps/app/wrangler.jsonc`; without it the assets layer answers with the 404 page (the D409 class). `test/health.test.ts` and `test/library/file-route.test.ts` read the config to hold this.
- `/health` stays a fixed answer for uptime checks.
- `scripts/gradual-deploy.sh`: the soak pins every check to the new version with `Cloudflare-Workers-Version-Overrides: marzigo-app-production="<new>"`. A location that has not received the new deployment ignores the override, so the script first waits up to 60 seconds for one passing check from the new version (fails closed if none). After that, a reply from another version is a failed check. The check after 100 percent reads `/health/deep` with retries.
- The release reads cmo-jobs' serving version before it deploys cmo-jobs (non-first releases only) and passes it as `JOBS_ROLLBACK_VERSION`. Any non-zero exit of the script (an EXIT trap: a rollback, a bad input, a failed read or upload, a secret sync during the release) runs `versions deploy <that version>@100` in `apps/jobs`, once. Messages now say "cmo-app was not changed" in place of "Nothing was deployed". A failed cmo-jobs rollback prints the manual command.
- The post-release "Check production" step also reads `/health/deep`.
- Runbook rule: a new service RPC method or queue message kind ships one release before its first caller or producer.

**Cron steps (D1091)**
- Every call in `scheduled()` runs through `step()`. Newly wrapped: account charges, unpaid Zernio removals, merged contact purge, hold reaper, rule sends sweep, analytics rollup, media sweep, every smoke report, Google, site audit, Business Profile, public data, workspace and Z360 smokes. No task changes what it does.
- `step()` lives in `apps/jobs/src/cron-step.ts`. A first failure sets a KV mark `cronfail:<step>` for 90 minutes. A second failure inside that window sends one ops alert (key `cron:<step>`, hourly throttle). Alert bookkeeping can never throw out of the tick.

**Backups (D1092)**
- The weekly backup may start in any minute from Sunday 03:30 to 04:29 UTC.
- A second start the same day was already a no-op (Workflows refuses the same id, and the start reads that as "exists"). A KV mark `backup:started:<date>` now stops the later minutes from calling Workflows at all.
- New daily check at 07:13 UTC, only where `BACKUP_SCHEDULE` is not `off`: the newest `backups/<date>/manifest.json` must be at most 8 days old and `ok`. A date folder with no manifest counts as the week before. No manifest at all also alerts. Staging keeps `BACKUP_SCHEDULE` off and is never checked.

**marzigo_start (startBrief)**
- The ten `to_fix` reads keep the same fallbacks and now log one `start_read_failed` line with a label (`unpicked_ad_accounts`, `unalerted_leads` and so on) when they fail.

**Docs**
- `docs/runbooks/production.md`: the new secret in the vault table, the list form of `OPS_ALERT_EMAIL`, how fan-out works, the deep check, the soak pinning, the cmo-jobs rollback and the RPC/queue rule, the backup window and the freshness check.
- `scripts/secrets-map.json`: `OPS_ALERT_WEBHOOK_URL` on app and jobs.
- D1090 to D1092 in `docs/decisions.md`; one line in `docs/progress.md`.

## How to test

- `packages/core`: `npx vitest run test/ops-alert.test.ts` (fan-out to a list and the webhook; mailer down still posts; webhook down still emails; all down gives `failed` and no throttle; URL never logged; report words stay out of chat).
- `packages/core`: `npx vitest run test/start-brief.test.ts` (a failing `alert_pause` read logs `start_read_failed` with `read: "unalerted_leads"` and the brief still answers).
- `apps/jobs`: `npx vitest run test/cron-steps.test.ts` (the hold reaper's read throws at Sunday 03:30; the tick resolves and the backup starts; three failures in 10 minutes send exactly one alert; later minutes do not call Workflows again).
- `apps/jobs`: `npx vitest run test/backup.test.ts` (the 03:30 to 04:29 window; the KV mark; Workflows' own duplicate refusal still reads as "exists").
- `apps/jobs`: `npx vitest run test/backup-freshness.test.ts` (fresh, stale, failed, no manifest yet, none at all, off).
- `apps/app`: `npx vitest run test/health.test.ts` (200 with every check; 503 naming `usage` when that D1 throws, with no error text; 503 naming `oauth_kv` when missing; `/health` unchanged).
- Deploy script: `bash -n scripts/gradual-deploy.sh`; `DRY_RUN=1 scripts/gradual-deploy.sh v0.0.0 10 300`.
- On the next staging or production release: watch the soak lines say "Passed N deep health checks on <new>".

## Follow-ups (person steps)

- Set `OPS_ALERT_WEBHOOK_URL` in the production vault (and staging if wanted) for cmo-app and cmo-jobs, from a Google Chat space (Apps and integrations, Webhooks, Add). Recommended: a team space.
- Add a second recipient to `OPS_ALERT_EMAIL` in the production blocks of `apps/jobs/wrangler.jsonc` and `apps/app/wrangler.jsonc` (comma-separated). Recommended: Himesh next to the owner.
- Cloudflare notification policies (runbook, "Notification policies"): Worker Issues, error rate, queue backlog, dead-letter counts, sent to the alert inbox and the same chat webhook.
- Start one backup by hand before launch (Workflows, `marzigo-backup-production`), so the daily freshness check does not alert every day until the first Sunday.
- Add `OPS_ALERT_WEBHOOK_URL=` to `.dev.vars.example` (a person step: agent permission settings block that file).
- Edit the zone Transform Rule `cmo-app version affinity` (D889, dashboard only) to `(http.host eq "marzigo.com" and not http.request.uri.path in {"/health" "/health/deep"})` before the next release, so the version key never competes with the soak's override header (runbook, Releases step 0).
- Next round (out of scope here): D1 retry window, account charge batch size, usage batch splitting, first-report dead-letter queue, a per-step timeout.
- Consider a rate limit on `/health/deep` (it does six cheap reads per request and is public).

- Code follow-up (P3 from review): while email is down, each queue retry of an email-only bug report posts its title to chat again, because no throttle starts when every email fails (`packages/core/src/notify/ops.ts:189`). Post to chat only on the first attempt, or skip the webhook when the throttle key is set.

## Spec questions

- **Version override in the soak.** The soak pins each check with `Cloudflare-Workers-Version-Overrides` (documented: applied only when the version is in the current deployment, ignored at a location that has not received it yet). The docs do not say whether the zone's version key or the override wins, so the runbook now asks a person to leave `/health/deep` out of the affinity rule. If the override never applies within 60 seconds, the script fails closed and rolls back. Please confirm on the next release.
- **cmo-jobs rollback command.** The script uses `wrangler versions deploy <id>@100 --env production` in `apps/jobs`, the same command it uses for cmo-app. cmo-jobs has queue consumers, cron triggers and Workflows but no Durable Objects. Not rehearsed against Cloudflare (no deploys from this branch).
- **Failure window.** The plan said "fails again within the hour". 90 minutes is used, so an hourly step (the account charge at minute 0) also alerts after two failed hours in a row. Daily steps never repeat inside the window; the smokes alert on their own.
- **First-release check.** The first-release deploy steps are unchanged, but the shared "Check production" step now also reads `/health/deep`.
- **Reading cmo-jobs' version fails.** The release stops before deploying cmo-jobs (migrations, skills and the search index have already run; all are safe to repeat). The alternative was to warn and continue without a cmo-jobs rollback. Chosen: stop.

## Checks run (exact results)

Build commit:
- `packages/core`: `npx vitest run test/start-brief.test.ts`: 24 passed (1 new).
- `apps/jobs`: `npx vitest run test/cron-steps.test.ts`: 2 passed (new file); `test/backup.test.ts`: 7 passed; `test/backup-freshness.test.ts`: 7 passed (new file); `test/cron.test.ts`: 2 passed.
- `npx tsc --noEmit`: `packages/workflows`, `apps/jobs` (src and test, after `wrangler types`), `apps/app` src: no errors.
- `npx biome check` on all 32 changed files: no errors.
- `release.yml` parsed with the `yaml` package: valid.

Review fixes commit:
- `packages/core`: `npx vitest run test/ops-alert.test.ts`: 11 passed (2 new: an email-only alert fails when every email failed, even though chat posted; it is logged when there is no mailer).
- `apps/app`: `npx vitest run test/health.test.ts`: 5 passed (new config assertion); `test/library/file-route.test.ts`: 10 passed (the list check includes `/health` and `/health/deep`).
- `apps/jobs`: `npx vitest run test/support.test.ts`: 26 passed.
- `npx tsc --noEmit`: `packages/core` (src and test), `apps/app` test: no errors.
- `npx biome check` on the changed TypeScript and JSON files: no errors.
- `bash -n scripts/gradual-deploy.sh`: pass. shellcheck is not installed.
- `DRY_RUN=1 scripts/gradual-deploy.sh`: exit 0.
- Stub rehearsal with a fake Wrangler and file-based health replies:
  - upload fails: exit 1, cmo-jobs rolled back once;
  - bad share: exit 2, cmo-jobs rolled back;
  - the new version answers after 7 seconds: the warm-up waits, then 100 percent;
  - healthy: 100 percent with no rollback;
  - the new version never answers: after 60 seconds, cmo-app and cmo-jobs are each rolled back once, exit 1.
- Not run: `pnpm check`, the full suite, builds, dev servers, any Cloudflare call.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799840669&installation_model_id=444514&pr_number=718&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F718&variant=prove_it_works&signature=3851bfc4e356fe783d7a47d2a0913ac5490354ec92bb9345c79b0f7d45242107"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/718?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
