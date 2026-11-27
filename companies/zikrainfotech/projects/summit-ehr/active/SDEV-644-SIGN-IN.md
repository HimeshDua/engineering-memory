<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-644-SIGN-IN",
  "title": "Portal sign-in code card: clinic logo, email chip, one resend line",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-644-sign-in-card",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-644-sign-in",
  "claimId": "6b70a265-65a8-4cf7-acee-bd2a205af41a",
  "startedAt": "2026-11-27T15:27:31.6976711+05:00",
  "updatedAt": "2026-11-27T11:53:29Z",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of the SDEV-644 audit (PR 1103); own branch and worktree",
  "changeRequest": {
    "provider": "github",
    "id": "1111",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1111",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-644-sign-in-card",
    "title": "feat(portal): name the clinic on the sign-in card and calm the code step (SDEV-644)",
    "updatedAt": "2026-11-27T11:53:29Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-644-SIGN-IN: Portal sign-in code card: clinic logo, email chip, one resend line

## Summary
<!-- engineering-memory:summary:start -->
Patients see their clinic's logo and name on the portal sign-in card, and a calmer code step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The portal sign-in card did not show the clinic, and the code step had a spam box and two naked links.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
GET /portal/organization returned only the name, and the clinic name lived in a thin banner above the card.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Design A trimmed: clinic logo or blue cross tile, email chip with pencil, one 'Didn't get it?' line.
- Copy keeps 'If … has a portal' so the screen never says whether an account exists.
- Spam tip dropped to keep the card short.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. ClinicIdentity on the sign-in and signed-out cards; banner removed
2. Portal organization route returns the public logo
3. Code step: email chip, pill resend with a 12px gap, Email it instead
4. CI: dev merged for web 0.4.0; release note added
5. Review: ClinicIdentity reuses ClinicMark with a new fallback prop, so a broken logo falls back to the cross tile
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/api/src/portal/routes.ts and organization-routes.test.ts
- apps/web/src/components/portal/auth/clinic-identity.tsx, sign-in.tsx, portal-signed-out.tsx
- apps/web/src/components/portal/portal-clinic-name.tsx; app/(portal)/portal/[orgSlug]/layout.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome, tsc (no new errors), ui-policy and touched bun tests pass; Codex gpt-6.1-sol review, findings fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-27T15:27:31.6976711+05:00 — Task claimed.
- 2026-11-27T16:32:49.0250856+05:00 — CI fix: dev merged in (web 0.4.0) so the release check passes; release note added.
- 2026-11-27T16:59:21.8718418+05:00 — Review feedback (1 thread) fixed, pushed and resolved.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Closes #1113.

Follow-up to #1103 (SDEV-644), which is merged.

The portal's sign-in card now names the clinic at its top: the clinic's logo, or a soft blue cross when it has none, then its name. The code step is calmer: the email is a chip with a pencil to change it, and one help line under Sign in offers Resend with its wait, then Email it instead.

Prototype: https://claude.ai/artifact/1SgJXnGEph9FMmRU5RTSih

## Screenshots

From the app (local, Maple Grove Family Clinic, no logo uploaded so the blue cross shows):

<img width="900" alt="Sign-in code step on desktop: clinic tile and name, email chip, Resend in 59s" src="https://github.com/user-attachments/assets/103fad34-bfb6-42c9-a576-aaddb8e4a322" />

<img width="320" alt="Sign-in code step on a phone" src="https://github.com/user-attachments/assets/d267c532-84ca-48e2-968e-00a4f9f96e18" />

Before and after, from the prototype:

<img width="900" alt="Prototype: today's code step beside the new one" src="https://github.com/user-attachments/assets/377ef3f8-89f0-4117-a1c3-414b6e769cd2" />

## What changed

- **Clinic on the card.** New `ClinicIdentity` (logo or cross tile, name, "Patient portal") sits at the top of the sign-in and signed-out cards. The thin "Clinic · Patient portal" banner above the page is gone, so the name shows once.
- **Logo from the API.** `GET /portal/organization` now returns the clinic logo next to its name, using `publicOrganizationLogo` as booking does. It loads through the existing stored-image hook, so only a signed storage link is followed.
- **Code step.** The email chip's pencil replaces "Use a different email". The grey spam box and the two underlined links are replaced by one line: "Didn't get it?" with a Resend pill that shows the server's wait, then Resend and Email it instead when the wait ends.
- **Shorter copy.** "If … has a portal, we sent it a code. It works for 10 minutes." The "if" stays, so the screen never says whether an account exists.

## Review notes

- The public route returns only the name and logo link. Nothing about patients or accounts.
- The spam-folder tip is dropped on purpose, to keep the card short. Easy to bring back as a line under Resend.
- The wait uses the existing cooldown (60 seconds or the API's Retry-After), so no API change was needed for it.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798369201&installation_model_id=432349&pr_number=1111&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1111&variant=see_it_in_action&signature=304fecb536108954aa546021bc42e4244b876ac7957e7a140225b75a184edddd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-light.svg"><img alt="See it in action" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-see-it-in-action-v2-dark-3x.png" width="132" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1111?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
