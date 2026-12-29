<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-618",
  "title": "Setup Social Media",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "chore/sdev-618-summit-ehr-name",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-618",
  "claimId": "0e12addd-b087-4f7b-a430-f22d27ca5b8d",
  "startedAt": "2026-11-20T18:09:58.1925794+05:00",
  "updatedAt": "2026-12-29T22:30:57.4005488+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Brand rename Summit HCT to Summit EHR in marketing metadata and copy; PRs 977, 991, 992, 993 touch no marketing, layout or SEO files",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-618: Setup Social Media

## Summary
<!-- engineering-memory:summary:start -->
The website now says Summit EHR in the browser tab, link previews and footer, matching the new social profiles.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The site and app metadata still said Summit HCT and fell back to summithct.com, while the social profiles move to the name Summit EHR (handle summitehr).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Kept footer social links and admin@summithct.com until the summitehr accounts and mailbox are confirmed live.
- Kept summit-hct-landing-page in PROVENANCE.md and the globals.css lifted-from note: they name the upstream source.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Marketing layout title, applicationName, Open Graph title and siteName now say Summit EHR.
2. Root layout applicationName, footer labels and clinical demo caption now say Summit EHR.
3. seo.ts fallbackSiteUrl is https://summit-ehr.com; production still reads NEXT_PUBLIC_APP_URL on Vercel.
4. Re-recorded destinationSha256 for the four edited marketing files; sourceSha256 untouched.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(marketing)/layout.tsx, apps/web/src/app/(root)/layout.tsx, marketing site-footer.tsx, clinical-demo.tsx, lib/seo.ts, docs/landing-source-manifest.json
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test tests/stack/landing-migration.test.ts tests/stack/ui-policy.test.ts: 21 pass, 0 fail.
- biome lint on changed files: clean. biome check shows two import-order errors that already exist on dev in untouched import lines.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-20T18:09:58.1925794+05:00 — Task claimed.
- 2026-11-20T18:13:14.4087887+05:00 — Committed e38dc0a79 locally; not pushed, no PR. Waiting for approval to push and open a PR.
- 2026-11-20T23:05:54.6428780+05:00 — Live status 2026-11-20: commit e38dc0a79 is still local only; branch not pushed and no PR yet.
- 2026-12-29T22:30:57.4005488+05:00 — Checked 2026-12-29: branch chore/sdev-618-summit-ehr-name and commit e38dc0a79 are not on GitHub, and this laptop has no Summit checkout, so the work exists only on the earlier machine, if it was kept. Still no PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
One commit on chore/sdev-618-summit-ehr-name: rename Summit HCT to Summit EHR in marketing and root layout metadata, footer and demo caption; fallback site URL https://summit-ehr.com; re-record four destinationSha256 entries in docs/landing-source-manifest.json. No PR yet.
<!-- engineering-memory:change-description:end -->
