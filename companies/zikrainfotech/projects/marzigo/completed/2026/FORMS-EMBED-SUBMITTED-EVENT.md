<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "FORMS-EMBED-SUBMITTED-EVENT",
  "title": "Hosted form embed posts a submitted message so sites can fire generate_lead",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "forms/embed-submitted-event",
  "worktree": "/home/hems/projects/marzigo/.worktrees/forms-embed-submitted-event",
  "claimId": "afc4c1bc-8f66-44f8-8314-98c06000d271",
  "startedAt": "2026-12-08T18:10:35.5588862+05:00",
  "updatedAt": "2026-12-08T17:54:19Z",
  "completedAt": "2026-12-08T17:54:19Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Flagged branches forms/meta-lead-fields and fix/thecmo-206-ai-media-submit are fully merged into main; this task touches the hosted form embed postMessage only",
  "changeRequest": {
    "provider": "github",
    "id": "653",
    "url": "https://github.com/marzigo/marzigo/pull/653",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "forms/embed-submitted-event",
    "title": "Forms embed: lead event for the parent page (D993)",
    "updatedAt": "2026-12-08T17:54:23Z",
    "mergedAt": "2026-12-08T17:54:19Z",
    "closedAt": "2026-12-08T17:54:19Z"
  }
}
engineering-memory:metadata:end -->

# FORMS-EMBED-SUBMITTED-EVENT: Hosted form embed posts a submitted message so sites can fire generate_lead

## Summary
<!-- engineering-memory:summary:start -->
Sites that embed a Marzigo hosted form can now fire generate_lead after the server takes a lead, with only the form key leaving the frame.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The embed posted only size and context messages to the parent page, so no site could know a submission succeeded.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D992: server adds sent=1 to the embed thank-you redirect only for a taken, non-spam post; the page carries a form-submitted meta; the frame posts {type, form} once to the pinned parent origin and drops sent with replaceState.,No signed token: only the visitor or the embedding site can load a marked page in the frame, and both can already fake analytics events.
- Renumbered D992 to D993: PR 652 (skills/setup-map-tags) took D992 on origin first.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/public/src/forms.ts,packages/core/src/forms/embed.ts and hosted.ts,skills/marzigo-forms and marzigo-tracking-setup SKILL.md, generated skills index and map
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome, typecheck core/public/skills, tsc tests, skills:check, vitest apps/public forms, core forms and skills, skills package: all pass,Codex gpt-6.2-sol medium review: found a real fake-lead path (framing page navigates nested frame); fixed with a DB lead check; cache-rollout finding rejected,e2e embed test extended, not run locally
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T18:10:35.5588862+05:00 — Task claimed.
- 2026-12-08T18:33:27.7333482+05:00 — Committed locally on forms/embed-submitted-event; PR body in .tmp/pr-body.md; coordinating session pushes and opens the draft PR
- 2026-12-08T17:54:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A website that embeds a Marzigo hosted form can now fire its analytics lead event (`generate_lead`) after Marzigo takes a lead. No form answer leaves the frame.

- After an embed post the server took and did not score as spam, the 303 to Marzigo's thank-you page adds `sent=<submission id>`.
- The thank-you page adds `<meta name="form-submitted" content="<form key>">` only when that id is a stored lead of this form: not spam, not a test, from the last 10 minutes.
- The frame script then posts `{type: "cmo:form:submitted", form: "<form key>"}` once, to the parent origin pinned when the iframe was made. It drops `sent` from its own address, so a reload does not count the lead twice.
- `marzigo-forms` shows the site's listener (exact origin check, form key check, `generate_lead` with the form key only). `marzigo-tracking-setup` points to it from the key event step.
- Decision D993 in `docs/decisions.md`.

Files: `apps/public/src/forms.ts`, `packages/core/src/forms/{embed,hosted,store,index}.ts`, two `SKILL.md` files and the generated skills index and map.

## Origin checks

- The frame posts only to `parentOrigin`, a concrete http(s) origin. It never uses `"*"`, so the browser drops the message for any other parent.
- `embed.js` is unchanged. It still accepts only size messages from the forms origin and the iframe's own window.
- The site's listener in the skill checks `event.origin` against the forms host exactly, then the form key.

## How to test

- `packages/core/test/forms-embed.test.ts` runs the real frame script against a stand-in window: one message, form key only, sent to the parent origin only, no answer in any message, nothing without the mark, after a bad mark, or with a bad parent origin.
- `apps/public/test/forms.test.ts`: the redirect names the lead; the mark appears only for a real recent lead of that form; nothing for no `sent`, `sent=1`, a made-up id, another form's lead, a lead older than 10 minutes, a spam lead, or a page without the embed.
- `tests/forms/embed.e2e.ts`: after the visitor sends the embed form, the parent page gets one `cmo:form:submitted` message with the form key, and no message holds the visitor's answers.

## Checks run locally

- `biome check .` (no errors), typecheck for `@cmo/core`, `@cmo/public`, `@cmo/skills`, `tsc -p tests`, `pnpm skills:check`.
- Vitest: `apps/public` (all 88 tests before the review fix; `test/forms.test.ts` 21 of 21 after it), `packages/core` forms and skills tests, `skills` tests.
- Not run locally: the e2e test (it needs the dev stack) and the full `pnpm check`. CI runs both.

## Review

Codex gpt-6.2-sol (medium) reviewed the diff read-only.

- Fixed: a plain `sent=1` let a page that frames the business's site navigate the nested form frame to a hand-made thank-you address and count a fake lead. The page now checks the named submission in the database.
- Fixed: a `sent` already in the owner's own redirect address is dropped, so it cannot slip past the spam guard.
- Not fixed: `/embed-frame.js` is cached for up to an hour, so during the rollout a browser with the old script can miss a lead. This goes away on its own, and the failure is a missed event, never a false one.

## Follow-ups

- Someone who sends one real lead can replay its thank-you address for 10 minutes. Closing that needs a one-time store or a signing secret. I left it out for now; the decision records it.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/653?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
