<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-288",
  "title": "Resolve Marketing Team's Feedback - Thursday",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-288-marketing-feedback",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "71e9fc4a-2046-4249-b3c9-53f315f07e6d",
  "startedAt": "2026-12-17T17:38:39.8639316+05:00",
  "updatedAt": "2026-12-17T22:37:00.2529178+05:00",
  "completedAt": "2026-12-17T22:37:00.2529178+05:00",
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "PR 781 is THECMO-273 setup flow and THECMO-231 is the OpenRouter budget; this is the SustainMD blog publish feedback from the marketing team",
  "changeRequest": {
    "provider": "github",
    "id": "782",
    "url": "https://github.com/marzigo/marzigo/pull/782",
    "state": "closed",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-288-marketing-feedback",
    "title": "THECMO-288: warn on stale website code and report dated-ahead changes as scheduled",
    "updatedAt": "2026-12-17T13:16:11Z",
    "mergedAt": null,
    "closedAt": "2026-12-17T13:16:08Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-288: Resolve Marketing Team's Feedback - Thursday

## Summary
<!-- engineering-memory:summary:start -->
Marzigo warns when a business's linked website code looks older than the live site and reports website posts dated ahead as scheduled (PR 783); Library pages keep their own design, and pages saved from Claude or from the browser open with their pictures (PRs 784, 788, 790).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marketing team (SustainMD) shared a Marzigo reply saying it cannot schedule 6 blogs: the linked repository is older than the live site, and the site has no publish-later option. Also: a client's Claude report page showed in Marzigo colors on its Library share link, and a page saved with the browser from claude.ai showed only Claude's Couldn't load artifact screen.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
On 2026-11-19 the business linked Zikra-Infotech-LLC/sustainmd (last change Sep 13, no host builds it). The live sustainmd.net builds from Zikra-Infotech-LLC/sustain_MD on Workers Builds, which has a scheduled-publish.yml GitHub Action. The screenshot reply was written at 2026-12-16 15:26 UTC from the old repository. Library: the AI saved a 6 KB Markdown copy of a 62 KB HTML artifact, which renders in Marzigo's document view; and browser Save page as on claude.ai/artifact saves Claude's viewer, whose frame loads the real page from the artifact host and never loads outside claude.ai, while uploads stored HTML as sent.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No code change needed for the report itself: the team re-picked sustain_MD at 2026-12-16 16:28 UTC and the flow then worked.
- Treat the old-repo case as a product gap (Marzigo kept a repo no host builds as the website for 4 weeks), not a SustainMD-only fix.
- Review (Sonnet reviewer): fixed 3 minor gaps; the day is saved in the draft's own write (no second update), scheduled wins over the owner-confirmed note, and null clears shows_from.
- Opus high review of PR 783: fixed 4 findings (scheduled publishing waits for a known host's build; list never marks discarded or failed changes scheduled; shows_from within a year; note says should show, plus a 30-minute build check). Commit 7c13737ae.
- D1208/D1209 (PR 784): wider HTML detection, warnings to the AI, a web page never gets a non-HTML version on any save path, Claude's frame-runtime block is stripped.
- D1225 (PR 788): a saved Claude viewer is replaced by the exact page version from Claude's artifact host with its pictures inlined, or refused with a plain reason; the rewrite is guarded by the R2 etag so the upload page and event job never undo each other.
- D1237 (PR 790, other session): .mhtml becomes one HTML page; Webpage Complete without its _files folder fetches missing files, allowing any public host the page itself names (CDNs).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. D1206: site_get warns (code_last_changed, code_check_needed, pick_code_url) when no host builds the picked code and its newest change is over 30 days old.
2. 2. D1207: site_write takes shows_from; site_status reports a published future-dated change as scheduled (scheduled_for) until that day; publishing does not wait 5 minutes for it.
3. 3. Review fixes (7c13737ae): scheduled publishing waits for a known host's finished build; list never marks discarded or failed changes scheduled; shows_from within a year; note says the post should show from that day, with a 30-minute build check.
4. HappyWan takes 6 reference images and 1 voice sample (D1219, commit 40ce374).,Wan 3.0 takes a voice sample; Veo 3.1 takes 3 reference images at 8 seconds only (D1220).
5. PR 784 merged (b14a74d41): Library pages keep their own design; a Markdown or text version of an HTML page is refused; Claude runtime stripped.
6. PR 788 merged (5b51eef15): a browser-saved Claude viewer is kept as the real page with pictures, or refused with a reason on the upload page and to the AI.
7. PR 790 merged (7df14a737, other session): .mhtml and Webpage Complete pages open with their pictures.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Production org Sustain MD: site rows for sustainmd (host unknown) and sustain_MD (workers_builds); site_change PRs 28 to 33 merged, state still publishing; PR 27 (combined 6-post draft) still open and ready.
- packages/core/src/site/service.ts: publishing moves to published only on a later site_status read; future-dated posts will read as not seen live.
- apps/app/src/tools/site.ts, packages/core/src/site/service.ts, store.ts, index.ts, packages/catalog/src/tools/site.ts, generated contracts, packages/testing/src/handlers/github-site.ts (commit dates).
- Library: packages/core/src/library/page-format.ts, claude-page.ts, saved-page.ts (new), service.ts (saveChecked), uploads.ts (completeUploadObject, saveFromUpload), apps/app/src/tools/video.ts (storyboard fallback), catalog library.save description and contracts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read-only production D1: github_link, github_repo_pick, github_pick_event, site, site_change, and usage call_record for Dec 16 to 17.
- curl sustainmd.net: /metabolic-syndrome-diet/ 200 and in rss.xml; /prediabetes-diet-plan/ 404 as expected before Dec 20.
- All production orgs: no Marzigo call has read the old sustainmd repo since 2026-12-16 15:26 UTC; only SustainMD ever linked it; sustain_MD PR 33 merge is what the live Dec 17 post serves.
- apps/app site-tools.test.ts 38 passed (4 new); catalog 1904 passed; core site tests 282 passed; contracts no drift; tsc app, app tests and core clean; biome clean on changed files.
- After review fixes: site-tools 38 passed; core site 282 passed; catalog 1904 passed; contracts no drift; tsc clean; no new lint warnings.
- PR 783 branch after review fixes: site-tools 40 passed (2 new); core site 282 passed; catalog 1904 passed; contracts no drift; tsc app, app tests, core clean.
- PR 783 CI on 7c13737ae: Typecheck, lint, test and build pass; Preview pass; MCP Inspector pass; e2e pass; Deploy to staging and Proof skipped as usual for PRs.
- PR 784: core 108 and app 115 tests, tsc core and app, biome, contracts no drift; Opus reviews fixed all findings; all four checks green on 43de9facb.
- PR 790: check job, Preview, MCP Inspector and e2e green on 55353abbe, checked with gh after the merge.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T17:38:39.8639316+05:00 — Task claimed.
- 2026-12-17T17:38:40.6204091+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T17:39:46.1673461+05:00 — Investigation done; owner decision pending on closing PR 27 and on product follow-ups.
- 2026-12-17T17:46:30.5846131+05:00 — Task rebound: Desktop session works in its own worktree; planned path was never created
- 2026-12-17T17:59:17.6564327+05:00 — Task resumed.
- 2026-12-17T18:06:35.5745958+05:00 — Library share showed a report page in Marzigo colors: the AI saved a Markdown copy (6 KB) of a 62 KB HTML artifact; Marzigo stored it as text/markdown (root cause outside Marzigo),Commit 29644aa50 (D1208): library_save reads comment-led or head/body-led content as HTML, any tag with kind page; reply note asks for full HTML on a Markdown page copy or relative img; content description updated,Checks: vitest library-page-format + library (61 pass), tsc core clean, biome, pnpm contracts no drift; Opus reviewer found 2 defects (lost note, slow regex), both fixed
- 2026-12-17T18:07:41.4173524+05:00 — Committed 79a35d026 on fix/thecmo-288-marketing-feedback; not pushed; no PR yet; full pnpm check not run.
- 2026-12-17T18:12:27.4805353+05:00 — PR 782 opened ready; it also carries 29644aa50 (Library page format) that another session committed and pushed on this branch at 18:06; backup branch backup/library-page-format-29644aa50; asked Himesh before rewriting.
- 2026-12-17T13:16:08Z — Change request closed without merge.
- 2026-12-17T18:16:39.0890144+05:00 — Moved the site change to fix/thecmo-288-site-scheduled-posts (fae330545, own worktree .worktrees/thecmo-288-site) and opened PR 783 ready; closed PR 782 and kept its branch, which holds the sibling session's Library commit.
- 2026-12-17T18:17:49.1188982+05:00 — Record stays bound to the landing-medspa worktree: rebind and set-change to PR 783 are refused while that worktree is in use by the sibling session.
- 2026-12-17T18:24:00.6657674+05:00 — Library page guards on own branch fix/thecmo-288-library-page-guards (worktree .worktrees/library-page-guards) so the site session is not disturbed; draft PR 784,Commit 804396310 (D1209): a new version of an HTML item must stay HTML with a tag, on every save path; Claude frame-runtime block stripped before size and type checks; video storyboard falls back to a new item when its item became a page,Checks: core vitest 108 pass, app vitest (video + library) 115 pass, tsc core and app clean, biome; Opus reviewer found 5 defects, all fixed with tests
- 2026-12-17T18:34:09.8717819+05:00 — Review fixes pushed to PR 783; watching CI; merge only when every check is green.
- 2026-12-17T18:51:03.3088551+05:00 — PR 783 all green and mergeable; merging with a merge commit on Himesh's ask.
- 2026-12-17T18:54:38.6291769+05:00 — PR 783 merged as acbbeb96f with every check green; reaches production with the next v0.2.N release tag. Handoff: worktree .worktrees/thecmo-288-site and its merged branch await Himesh's OK to remove; SustainMD should close draft PR 27 in sustain_MD; Library items (PR 784) belong to the other session.
- 2026-12-17T19:09:08.0319397+05:00 — Video model fixes continue on branch fix/thecmo-288-video-models in the same worktree; the record stays bound to the old branch (owner kept the old record).,Seedance face on reAPI: 5 tasks completed and billed $7.41, but Marzigo refused each clip link and said nothing was charged.,HappyWan: OpenRouter description lists up to 50 reference images, 10 clips and 10 audio files; Marzigo set it to no references.
- 2026-12-17T19:12:45.9155053+05:00 — PR 784 independent Opus review: no P1; 2 P2 fixed in 3342713b3 (type re-checked inside writeVersion version guard; source_url strip test),PR 784 merged main twice (docs-only conflicts); final head 43de9facb all green: check, Preview, MCP Inspector, e2e
- 2026-12-17T19:56:58.8502999+05:00 — Draft PR 787 (https://github.com/marzigo/marzigo/pull/787) on fix/thecmo-288-video-models; set-change refused because the record stays on the old branch.,Seedance face root cause: live reAPI tasks name clips on file.deepytb.com, not cdn.reapi.ai; allowed both hosts and log others (D1227).,Review (Opus, read-only): no money or security bug; fixed decision id clash (now D1225 to D1227), HappyWan hint on continued clips, redirect host in the log, progress line.
- 2026-12-17T19:58:39.7883843+05:00 — Review fixes pushed to PR 787 as 516ad32; decisions renumbered to D1234 to D1236 (D1219 to D1225 taken on other branches; media-limits branch holds D1230 to D1233).
- 2026-12-17T20:35:46.6401985+05:00 — Claude viewer pages: PR 788 merged (5b51eef15, D1225); browser-saved Claude viewer becomes the real page with pictures, refused with a reason when Claude does not give it; review 2 P1 + 4 P2 fixed with tests; all four checks green
- 2026-12-17T21:08:57.4850559+05:00 — PR 787 merged to main with a merge commit (2b548e8) after every check passed; PR 789 retargeted to main, still a draft.
- 2026-12-17T21:25:10.9229360+05:00 — PR 789 (image, presenter and music limits, D1230 to D1233) merged to main with a merge commit after every check passed.
- 2026-12-17T22:07:07.8252644+05:00 — PR 790 merged as 7df14a737 with every check green. Library follow-ups: Jersey Family Health page must be uploaded again after the next release; .webarchive and chat files over 25 MB not handled; upload page does not show the conversion note; peak memory of a 20 MB .mhtml unmeasured.
- 2026-12-17T22:37:00.2529178+05:00 — Task closed as completed: All fixes merged to main through PRs 783, 784, 787, 788, 789 and 790; PR 782 was closed and replaced by 783.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A SustainMD report from the marketing team (THECMO-288) said Marzigo could not schedule 6 blog posts. Production records show the cause: on Nov 19 the business linked an old repository that no host builds and that had not changed since Sep 13, while the live site builds from another one. Once the team picked the right repository on Dec 16, all 6 posts published, and the Dec 17 post is live. This PR fixes the two gaps that made the issue hard to see:

- **D1206, stale code warning:** `site_get` checks whether no host is seen building the picked code and the live branch's newest change is over 30 days old. In that case it returns `code_last_changed`, `code_check_needed` and `pick_code_url`. The note tells the AI to compare the live site with the code before drafting and not to publish over a newer live site. This is a warning, not a refusal, because sites deployed by their own scripts also show no host. A GitHub error only means no warning.
- **D1207, scheduled changes:** `site_write` takes an optional `shows_from` (YYYY-MM-DD) for a change the website's own code shows later, such as a blog post dated ahead and put up by a scheduled build. The day is saved in the same write as the draft commit. Later saves keep it, and `null` clears it. After publish, `site_status` returns `scheduled_for` and a "Published and scheduled" note until that day, even when the owner confirmed from pictures. The publishing step also stops waiting 5 minutes for the live page. Draft lists show `scheduled_for`.

Contracts are regenerated for `site.get`, `site.write` and `site.status`. There is no migration: the day lives in the existing `edits_json` meta.

## How to test

- `cd apps/app && npx vitest run test/github/site-tools.test.ts`: 38 pass, 4 of them new (stale-code warning, no warning when a host builds, scheduled after publish including the owner-confirmed case, and keeping or clearing the day).
- MCP Inspector against the Preview: call `site_get` on a business whose picked repository has no host and is older than 30 days, and `site_write` with `shows_from` set.

## Checks run locally

- `apps/app` site-tools tests: 38 passed. Core site tests (`test/site`, `github-site-guard`): 282 passed. Catalog tests: 1904 passed.
- `generate.ts`: no contract drift. `tsc` is clean for apps/app, its tests and packages/core. Biome adds no new warnings on the changed files.
- The full `pnpm check` was not run locally. CI runs it.
- One independent review was done. Its 3 minor findings are fixed: the day is saved in one write, the scheduled note wins over the owner-confirmed note, and `null` clears the day.

## Screenshots

None. No screen changed: these are tool replies to the AI.

## Follow-ups

- SustainMD's `sustain_MD` repository still has an open combined draft (PR 27) that duplicates the 6 published posts. The business should close it. This is outside the Marzigo code.
- The preview proof for a post dated ahead may not find it on the preview either, because the preview build also hides future posts. This needs a separate look if drafts like that keep going to the owner check.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/782?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
