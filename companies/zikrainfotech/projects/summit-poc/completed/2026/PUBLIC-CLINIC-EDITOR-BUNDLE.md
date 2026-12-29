<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "PUBLIC-CLINIC-EDITOR-BUNDLE",
  "title": "Split public clinic editor bundle",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/platjs-editor-bundle",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix\\platjs-editor-bundle",
  "claimId": "3181b614-8d31-4b61-8d94-36bb91103a2f",
  "startedAt": "2026-08-18T18:22:24.7461007+05:00",
  "updatedAt": "2026-12-29T22:27:06.9323103+05:00",
  "completedAt": "2026-08-22T00:16:24.2744001+05:00",
  "fixCount": 15,
  "relatedTaskIds": [],
  "overlapDecision": "The matching local branch and worktree are this same task and predate Summit EHR project registration; creating a late recovery record before rebinding to the real branch.",
  "changeRequest": {
    "provider": "github",
    "id": "5",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/5",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/platjs-editor-bundle",
    "title": "fix: optimize public clinic editor",
    "updatedAt": "2026-08-22T10:27:13Z",
    "mergedAt": "2026-08-22T10:27:13Z",
    "closedAt": "2026-08-22T10:27:13Z"
  }
}
engineering-memory:metadata:end -->

# PUBLIC-CLINIC-EDITOR-BUNDLE: Split public clinic editor bundle

## Summary
<!-- engineering-memory:summary:start -->
Replace public clinic About with a plain textarea and keep Plate only for clinical notes, referrals, and consent.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Organization About used a Plate rich editor, so settings loaded the clinical editor stack for a simple public bio. Staff only needed plain text with new lines.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
About was wired through Plate, Markdown serialization, and later a leftover editor-core split. None of that served the About textarea. Public About is stored text; clinical Plate stays for notes, referrals, and consent.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Use separate import entry points rather than a runtime mode so the bundler can exclude the full clinical editor graph.
- Share controlled-value synchronization, accessibility, layout measurement, and editor surface rendering through PlateEditorCore to avoid duplicate behavior.
- Keep the lightweight editor statically available for immediate editing and exclude MarkdownPlugin because serialization is handled by plateValueFromMarkdown and plateValueToMarkdown.
- Supersedes the earlier persistence decision: use a small pure codec matching the public About contract; do not load MarkdownPlugin, BaseEditorKit, or the general Plate conversion helpers on this page.
- Parse only when server content is hydrated or reset, keep live Plate state local, and serialize only during validation or save.
- Use Plate LinkPlugin native isUrl and allowedSchemes enforcement for public-clinic links, with a small inline error because the stock floating input rejects invalid submissions silently.
- Keep the Convex Markdown limit. Show and enforce publicClinicPersistedMarkdownLength so the counter, Zod, save, and backend all use trimmed stored Markdown.
- About settings is a ShadCN textarea; Enter starts a new line and does not submit.
- Public About shows stored text with preserved line breaks. No Plate, decoder, or AboutText wrapper.
- Do not rename the Convex About field on this branch.
- Do not keep plate-editor-core. Clinical Plate stays in plate-editor.tsx.
- Keep the 10k About length schema tests. Drop decoder and AboutText tests.
- Keep the About UI and API plain-text-only without adding a schema format field. Tag new plain-text values inside the existing storage string; decode untagged legacy Plate Markdown only at the settings and public-profile read boundaries.
- The current About contract is plain text and is named publicClinicAboutText across the schema, Convex API, settings form, public projection, seed data, and clinic page. publicClinicAboutMarkdown remains only as a deprecated legacy input so existing Plate-editor content can be decoded during migration; it must not be used for new writes.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Extracted PlateEditorCore and moved common editor behavior out of the heavy full-editor module.
2. Added PublicClinicEditor with only paragraphs, H1-H3, bold, italic, ordered and unordered lists, links, undo, and redo; excluded heavy and redundant dependencies including MarkdownPlugin.
3. Rewired the organization About form to the lightweight entry and added import-boundary regression coverage.
4. Added a focused public-clinic Markdown codec with no MarkdownPlugin or BaseEditorKit dependency.
5. Reworked the About form to hydrate once, keep edits local, serialize at validation or save, and preserve dirty and reset behavior.
6. Added focused codec and save-boundary bundle regression coverage.
7. Restricted public-clinic editor links to valid absolute HTTP or HTTPS URLs and added accessible inline validation in the floating link input.
8. Aligned About counter and validation to persisted Markdown length; ignored serializer trailing newline; saved trimmed About into form state.
9. Replaced the public clinic About Plate editor with a ShadCN textarea.
10. Rendered public About as plain text; removed the custom About Markdown renderer.
11. Removed the About Markdown decoder, AboutText wrapper, and their tests.
12. Folded plate-editor-core back into plate-editor.tsx and deleted the leftover file.
13. 13. Added the storage-boundary legacy decoder and tagged plain-text codec, preserved Markdown-shaped literal text across saves, and added concise Markdown-not-supported guidance beside the About textarea.
14. New About writes store raw plain text in publicClinicAboutText and clear the deprecated publicClinicAboutMarkdown field. Reads prefer publicClinicAboutText and decode the old field only when the new field is absent. The decoder also recognizes the short-lived SUMMIT_PLAIN_TEXT_V1 prefix written by the earlier compatibility implementation.
15. Removed the unmerged SUMMIT_PLAIN_TEXT_V1 compatibility path, deleted its redundant helper-only test file, and removed all code comments introduced by this branch. Kept integration regressions for legacy rich-editor conversion and literal Markdown-shaped plain text.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Changed src/components/editor/plate-editor-core.tsx, public-clinic-editor.tsx, plate-editor.tsx, public-clinic-content-form.tsx, and the two focused editor tests.
- Added src/lib/plate/public-clinic-markdown.ts and its focused tests; updated the About form and bundle boundary test while preserving the user-owned whole-file formatting delta.
- Updated the shared link toolbar with optional validation presentation and configured only PublicClinicEditor to require absolute HTTP or HTTPS destinations.
- public-clinic-markdown.ts, public-clinic-content-form.tsx, public-clinic-content-schema.ts, and their focused tests.
- Organization About form and schema tests use a textarea and 10k limit.
- Public clinic About section renders stored text with whitespace-pre-wrap.
- Clinical Plate remains in plate-editor.tsx. plate-editor-core is deleted.
- Organization profile guide says About is plain text with Enter for a new line.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Focused bun test passed 8 tests with 0 failures; touched-file Biome passed; import-boundary audit excluded heavy packages and MarkdownPlugin; git diff --check passed. Typecheck, build, server, and browser validation were not run per repository constraints.
- Read-only Convex CLI against dev:tough-gerbil-644 returned demo-clinic About content as a valid 104-character plain string. Default production organizations table was empty, so the deployed site deployment could not be identified from that target. Headless real-editor feedback reproduction stabilized at 2 renders and 2 changes, disproving a simple infinite update loop for the seed. Local module probes measured about 897ms for PublicClinicEditor import and 617ms for serializer import, plus first parse and serialize work.
- Focused bun tests passed 23 tests with 0 failures across editor boundaries, codec behavior, and public About rendering.
- Focused Biome lint passed, new codec files pass formatting, and git diff --check passed; the form whole-file formatter delta is user-owned and was not auto-fixed.
- Static audit found no MarkdownPlugin, markdown-serialization, BaseEditorKit, or old Plate conversion helpers in the public editor, form, or codec path.
- The pure codec imported in about 4 ms and completed 10,000 round trips in about 149 ms; the form module cold-imported in about 1,012 ms under Bun.
- Git ancestry confirms dev is the branch base: dev is an ancestor and dev and HEAD are both 1624155e. Typecheck, build, server, and browser validation were not run per repository constraints.
- Focused link and editor suite passed 31 tests with 0 failures; focused Biome lint and git diff --check passed. Browser validation was not run per repository constraints.
- Commit 6180548d was created locally; post-hook verification passed 31 focused tests, focused Biome lint, and git diff --check, and the worktree is clean.
- Draft GitHub PR #5 was verified open against dev from fix/platjs-editor-bundle; local HEAD and the tracked remote are both 6180548d, and initial GitHub Actions status is pending.
- bun test markdown + form schema: 8 passed. Biome check on 5 edited files passed. bun run typecheck passed.
- After folding the editor shell: Biome on plate-editor files passed; 4 plate-editor tests passed; bun run typecheck passed; pushed 88bfba5a.
- Focused final verification passed 116 tests with 0 failures across the codec, settings contract, public organization projection, and form schema; scoped Biome and git diff --check passed. Typecheck, build, server, and browser validation were not run.
- Focused verification on 2026-08-21: 129 tests passed across six files; Biome checked all 16 touched files with no fixes; git diff --check passed. Convex codegen previously ran with typecheck disabled. No build, typecheck, or browser validation was run.
- Final gates on 2026-08-22: bun run typecheck passed; bun run lint checked 2,914 files with no fixes; bun test passed 6,993 tests with 0 failures, 13 skipped, and 37 todo; git diff --check passed. Next.js dev is ready on https://localhost:3001 from the target worktree. Convex watch is blocked by an unrelated existing feedbackResponses.staffStatus value of reviewed.
- Final post-UI verification: bun test passed 6,993 tests with 0 failures, 13 skipped, and 37 todo; touched-file Biome and git diff --check passed. The development server was stopped afterward; port 3001 was no longer listening and no worktree server processes remained.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-18T18:22:24.7461007+05:00 — Task claimed.
- 2026-08-18T18:22:36.8495050+05:00 — Task rebound: The task branch and worktree existed before Summit EHR was registered; bind the recovered task record to the real active checkout.
- 2026-08-18T18:24:43.1530652+05:00 — Implementation is complete in the local worktree on fix/platjs-editor-bundle; changes remain uncommitted and unpushed for local review.
- 2026-08-18T18:42:44.1948495+05:00 — Runtime issue remains unresolved and the earlier completion assessment is withdrawn. Current evidence points to the About form serialization/import boundary rather than Convex seed data. User has locally commented the About FormField and broadly reformatted public-clinic-content-form.tsx; preserve those user changes during further diagnosis.
- 2026-08-18T18:56:07.4838246+05:00 — Implemented the second-stage runtime fix after the user reproduced the freeze with the About form enabled. The field is restored and focused non-browser verification passes; task remains in progress pending the user's permitted local runtime confirmation.
- 2026-08-18T19:24:09.9370193+05:00 — Completed the first of the user's two requested follow-up fixes: invalid public-clinic links are blocked by Plate and receive inline validation. Waiting for the user to specify the second fix.
- 2026-08-18T19:31:57.7941924+05:00 — Committed the current implementation locally as 6180548d (fix: optimize public clinic editor). Nothing was pushed or merged.
- 2026-08-18T19:33:43.9031332+05:00 — Pushed the branch and opened draft PR #5 against dev: https://github.com/Summit-EHR/summit-poc/pull/5. No merge was performed.
- 2026-08-20T17:09:39.2443555+05:00 — Task resumed.
- 2026-08-20T17:17:12.0539233+05:00 — Resolved Greptile P1 on PR 5 locally. Changes are uncommitted.
- 2026-08-20T17:24:04.3989301+05:00 — Committed fb3c48bb and pushed to origin/fix/platjs-editor-bundle.
- 2026-08-21T15:03:23.0695029+05:00 — Pushed 88bfba5a. About is a textarea. plate-editor-core is gone. PR 5 remains open on fix/platjs-editor-bundle.
- 2026-08-21T16:09:56.3403181+05:00 — Task rebound: Relocated the registered Git worktree from .worktree/fix-platjs-editor-bundle to the canonical branch-based .worktrees/fix/platjs-editor-bundle path at the user request; branch, HEAD, and clean state were preserved.
- 2026-08-21T16:10:03.3915253+05:00 — Worktree relocated with git worktree move to .worktrees/fix/platjs-editor-bundle. Verified branch fix/platjs-editor-bundle, HEAD 88bfba5a, and a clean working tree.
- 2026-08-21T23:49:58.1249851+05:00 — Committed f83baf56 (fix: preserve legacy About content as plain text) and pushed it to origin/fix/platjs-editor-bundle; local and remote SHAs match.
- 2026-08-21T23:55:17.9423916+05:00 — Renamed the active About field to publicClinicAboutText, updated form and public rendering contracts, migrated dev seed behavior without overwriting legacy custom content, retained legacy fallback coverage, and kept user-facing guidance that Markdown formatting is unsupported.
- 2026-08-22T00:16:03.6104874+05:00 — Final About helper UI uses mt-2 and text-xs with no info icon. Commit f67f45398ed508f09de971884f16dc3d95f160a3 was pushed to origin/fix/platjs-editor-bundle, and local/remote SHAs matched. The worktree was clean after delivery.
- 2026-08-22T00:16:24.2744001+05:00 — Task closed as completed: Delivered and pushed the plain-text Public Clinic About contract with safe legacy rich-editor migration, concise plain-text guidance, and redundant compatibility tests and comments removed. Final verification passed and the worktree server was stopped.
- 2026-12-29T22:27:06.9323103+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Remove the platjs from org/settings a section where we edit the public clinic (microsite) about section or toggle it on or off.
because platejs module was loading 5mb 
which makes the page unable to stuck (basically tab gets crash even on production site)

So we simply used shadcn's textarea component
saved that text into a field in string
render that field to the about section on public clinic
<!-- engineering-memory:change-description:end -->
