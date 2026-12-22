<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "FORMS-CONSENT-DEFAULT",
  "title": "New forms carry an email consent checkbox by default",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/forms-consent-default",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/forms-consent-default",
  "claimId": "e001800c-93d6-4458-8d43-e996139c3202",
  "startedAt": "2026-12-22T16:40:30.8656742+05:00",
  "updatedAt": "2026-12-22T12:35:37Z",
  "completedAt": "2026-12-22T12:35:37Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-324 changes the look, icon and title of the public hosted form page; this task changes which fields forms.create adds, its reply and the skills. No other branch touches forms files.",
  "changeRequest": {
    "provider": "github",
    "id": "834",
    "url": "https://github.com/marzigo/marzigo/pull/834",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/forms-consent-default",
    "title": "FORMS-CONSENT-DEFAULT: Email consent box on new forms by default",
    "updatedAt": "2026-12-22T12:35:41Z",
    "mergedAt": "2026-12-22T12:35:37Z",
    "closedAt": "2026-12-22T12:35:37Z"
  }
}
engineering-memory:metadata:end -->

# FORMS-CONSENT-DEFAULT: New forms carry an email consent checkbox by default

## Summary
<!-- engineering-memory:summary:start -->
New forms ask people if they want marketing emails, so owners can build an email list from their leads.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A form had no email consent box unless someone thought to add one, so owners collected leads they could not send marketing emails to.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
forms.create never added or mentioned a consent box, and the box reader missed common wordings such as "Unsubscribe any time", which it saved as an opt-out.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1334: new forms that save contacts get an optional, unticked email consent box by default; email_consent false leaves it out; existing forms do not change.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. forms.create adds the box and returns consent_note, so the AI tells the owner about it; the marzigo-forms skill (1.5.0) says it before the form is made.
2. The tick reader counts "Unsubscribe any time" and "no spam" after an ask as a yes, reads emails and newsletters as email words, and answers for both email and text when a box names both.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/forms/consent-box.ts, packages/core/src/contacts/arrivals.ts (existing forms too), forms tools, catalog and contracts, skills/marzigo-forms.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 834 at 45ba93778: check job, Preview, MCP Inspector and e2e all green (69 passed, 7 skipped on Previews). Independent Opus review: 9 findings, 8 fixed. Not run: live AI skill eval; the hosted form page was not looked at in a browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T16:40:30.8656742+05:00 — Task claimed.
- 2026-12-22T16:40:33.1321209+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T16:52:50.8786393+05:00 — Built the default email consent box, the owner note, the skill wording (1.5.0) and the consent wording fixes; committed locally, not pushed,Independent Opus review: 9 findings (1 P1, 5 P2, 3 P3); 8 fixed, email_consent false with an own box in fields kept as documented
- 2026-12-22T12:35:37Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

New forms ask people if they want the business's marketing emails. Before this, a form had no consent box unless someone thought to add one, so owners collected leads they could not email.

- `forms.create` adds an optional, unticked "Email me news and offers" checkbox by default. `email_consent: false` leaves it out.
- The box is not added when the form has no email field, does not save contacts (`create_contacts: false`, such as the setup questionnaire), already has a checkbox about email, or already has 30 fields.
- The reply carries `email_consent` and `consent_note`, so the AI knows what to tell the owner even when no skill is loaded. `forms.update` returns `consent_note` when a change of `fields` removes the box.
- The `marzigo-forms` skill (1.5.0) tells the owner about the box in one plain sentence before it makes the form.
- An email consent box is never a required field, on a new form or a changed one.
- The API sample leaves the box out and says to send "yes" only when the person ticked it, so copied code never subscribes anyone.
- The leads table no longer shows the tick as what the person asked.

### Consent wording rule, please review closely

The rule that reads a ticked box (`packages/core/src/contacts/arrivals.ts`) applies to existing forms too:

- "Email me offers. Unsubscribe any time" and "Email me offers, no spam" now count as a yes. They were saved as an opt-out.
- "emails" and "newsletters" count as email words.
- A box that names email and text answers for both. It answered for text only.
- "remove" counts as a refusal word.

Decision: D1334. Existing forms do not get the box. No migration.

## How to test

1. Ask the AI to make a contact form. It should mention the email box before it makes the form.
2. Open the hosted link. The box is there, unticked, and the form sends without it.
3. Send one entry with the box ticked. The contact is saved as subscribed for email.
4. Make a form with `email_consent: false`. There is no box.

## Checks run locally

- Vitest: forms, contacts and skills tests in `packages/core`, all of `packages/catalog`, and the forms tests in `apps/app`, `apps/public`, `apps/jobs` and `apps/web`. All pass. One file upload test timed out at 5 s in the wide run and passed when rerun.
- Typecheck for `packages/core`, `packages/catalog`, `packages/testing`, `apps/app` and `apps/web`. Biome on the changed files.
- Contracts show no drift. The skill build is up to date and routing is 498 of 498.
- Not run: the full `pnpm check`, e2e, a browser check of the hosted form, and the live model part of the skill eval.

## Screenshots

None yet. The hosted form gains one checkbox.

## Follow-ups

- The contacts import has no step for the owner to confirm consent when the file has no consent column.
- The check for an existing email box knows English words only, so a form in another language can get a second, English box.
- An existing box in `fields` stays even with `email_consent: false`. The schema says so.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/834?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
