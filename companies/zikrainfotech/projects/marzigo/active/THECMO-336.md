<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-336",
  "title": "Show the real brand logo on every Catalog and Connections card",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-336-brand-logos",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-336",
  "claimId": "6b6c836a-c917-47fd-88d4-28bfa8ff4cf0",
  "startedAt": "2026-12-23T18:00:00.3710080+05:00",
  "updatedAt": "2026-12-23T18:09:31.9628437+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Only the shared brand logo list and its callers change. PRs 599, 850, 537 and 843 and THECMO-329 touch none of those files; the historical matches share only the words catalog and connections.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-336: Show the real brand logo on every Catalog and Connections card

## Summary
<!-- engineering-memory:summary:start -->
Every brand on the Catalog and Connections pages will show its real logo, where some showed a generic icon or a grey placeholder.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Some brands show a generic icon in place of their logo. Catalog, 13 cards: Microsoft ads, Amazon ads, OpenAI ads, The Trade Desk, Attentive, Impact, Awin, Taboola, Outbrain, Microsoft account, Outlook, Bing Webmaster Tools, Tag Manager. Connections, 8 apps with a grey placeholder: Microsoft ads, The Trade Desk, Attentive, Impact, Awin, Taboola, Outbrain, Campaign Manager 360. Your accounts shows the generic icon for a connected account of any of the 13. Snapchat ads and Google Slides show a yellow logo on a light tile (contrast 1.1 and 1.7 to 1).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
PlatformLogo draws from a fixed brand list, and these brands joined the directory without joining that list. Connections asks logos.composio.dev for the missing ones; for a brand it does not know it answers 200 with a placeholder image, so the onError fallback never runs. No test checks that every directory entry has a logo.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Scope from the ticket: one shared logo list for all pages, no Composio logo service for our own entries, readable Snapchat and Google Slides, matching card tints, Search data keeps the search icon, one PR.
- Correction to the overlap decision: THECMO-329 does change packages/core/src/apps/directory.ts (the order of the recommended apps, near line 332). This task changes the NATIVE_APPS entries from line 552, so the two edits do not meet.
- Himesh approved downloading 8 logo files: Amazon, Bing, Klaviyo, The Trade Desk, Attentive, Awin, Taboola, Impact. The Outbrain site refuses scripted downloads, so its logo is still open.
- D1376: logos of our own entries come only from PlatformLogo.
- Google Slides stays as it is: the contrast number looked low, but the logo reads fine on white. Only Snapchat changed.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PlatformLogo has a logo for 15 more directory entries and a readable Snapchat logo, so the Catalog, Connections and Your accounts draw from one list.
2. Our own entries no longer ask logos.composio.dev; the logo field left NATIVE_APPS and logoAt left the web app.
3. A new test, platform-logos.test.ts, fails when a brand joins the directory without a logo.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Catalog cards, Connections tiles, Your accounts rows and the card tints.
- packages/ui platform-logo.tsx and assets/logos, apps/web lib/apps.ts and pages/connections-directory.tsx, packages/core src/apps/directory.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed in packages/ui, packages/core, apps/web and tests. Biome passed on the changed files. docs:check passed.
- A one-off lookup over all 56 directory entries: only outbrain and dataforseo have no logo.
- Unit and e2e tests were not run locally, by the owner rule; CI runs them.
- Independent Opus review: three findings, all fixed (an e2e step that tapped a hidden button, small tiles that cut square logos into circles, a size test that missed the new files).
- Independent Opus review: three findings, all fixed. An e2e step tapped a button a picked area hides, small tiles cut square logos into circles, and the size test missed the new files.
- Typecheck and Biome ran again on the edited files after the fixes, with no errors.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T18:00:00.3710080+05:00 — Task claimed.
- 2026-12-23T18:00:01.3867472+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T18:01:11.4799773+05:00 — Audit done with the lookup code from main: 56 directory entries and 99 offered Composio apps checked. The 99 offered apps are fine.
- 2026-12-23T18:05:18.1007576+05:00 — Committed locally on fix/thecmo-336-brand-logos (9d33e1ee0), not pushed. Independent review running. Outbrain still needs a logo file.
- 2026-12-23T18:08:58.6887344+05:00 — Ready to push as one draft PR: two local commits, head 1c74c4ac4. Waiting for the owner's yes to push. Outbrain still needs a logo file; then take it out of WAITING in platform-logos.test.ts. An after screenshot comes from the PR Preview.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
