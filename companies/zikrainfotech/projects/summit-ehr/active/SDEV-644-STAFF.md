<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-644-STAFF",
  "title": "Staff states: session check split, empty states, area error pages",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-644-staff-states",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-644-staff",
  "claimId": "84bcb904-ed3a-44f7-950b-40f418c204ff",
  "startedAt": "2026-11-27T15:28:05.6295276+05:00",
  "updatedAt": "2026-11-27T16:59:48.8634328+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of the SDEV-644 audit (PR 1103); own branch and worktree",
  "changeRequest": {
    "provider": "github",
    "id": "1110",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1110",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-644-staff-states",
    "title": "feat(staff): clear session errors, real empty states and in-shell crash pages (SDEV-644)",
    "updatedAt": "2026-11-27T11:58:25Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-644-STAFF: Staff states: session check split, empty states, area error pages

## Summary
<!-- engineering-memory:summary:start -->
Staff see why a session failed, real empty states, and crash pages that keep the sidebar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff saw one vague 'Session could not be verified' for every failure, bare empty lines, and crash pages that dropped the sidebar.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
auth-provider kept no failure cause, so the guard could not tell a 403 from an outage; staff areas had no error.tsx of their own.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Split session failure into refused (403, Sign out only), unreachable (5xx or network) and unknown.
- Error boundaries call retry ?? reset, since reset reuses the failed server content.
- Signed-out screen, Switch clinic and Copy details left out: nothing triggers or calls them.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Session errors say why and offer only the actions that can work
2. Settings and team editor failures sit in their sections with a real Reload
3. Changelog, notes and summaries use the shared empty state
4. (staff) and (admin)/admin error.tsx keep the shell
5. CI: auth-experience tests updated; dev merged for web 0.4.0; release note added
6. Review: refused title is 'Your account can't open Summit'; empty Settings says there's nothing to change and to ask the admin
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/auth/auth-state.ts, auth-provider.tsx, auth-guard.tsx
- apps/web/src/components/errors/page-error.tsx; app/(staff)/error.tsx; app/(admin)/admin/error.tsx
- Settings rows, team editor (MemberEditorForm), changelog, notes and summaries empty states
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome, tsc (no new errors), ui-policy and touched bun tests pass; Codex gpt-6.1-sol review, findings fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-27T15:28:05.6295276+05:00 — Task claimed.
- 2026-11-27T16:32:44.3956265+05:00 — CI fix: session error tests updated to the split by cause; dev merged in (web 0.4.0); release note added.
- 2026-11-27T16:59:48.8634328+05:00 — Review feedback (2 threads) fixed, pushed and resolved; PR body updated.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Closes #1115.

Follow-up to SDEV-644's audit of weak screens, for the staff side.

Staff now see what went wrong and what to do: the session check names its cause, empty pages and panels use the app's own empty rows, and a crash keeps the sidebar instead of replacing the whole app.

Prototype: https://claude.ai/artifact/1SgJXnGEph9FMmRU5RTSih

## Screenshots

From the prototype. These states need a refused account, an unreachable server or a crash to show in the app, so they are not app captures. Three prototype details were not built: the "You've been signed out" screen (an expired session already goes to sign-in), the "Switch clinic" button (nothing to call) and "Copy details" on the crash page.

<img width="900" alt="Prototype: staff session screens for signed out, can't reach Summit and access refused" src="https://github.com/user-attachments/assets/af702277-d368-4d19-8877-982b1fdaf93a" />

<img width="900" alt="Prototype: Settings, team editor, chart summaries and crash page states" src="https://github.com/user-attachments/assets/31cf8137-09e6-404e-899e-f590d827119d" />

## What changed

- **Session check.** "Session could not be verified" is split by cause. A 403 shows "Your account can't open Summit" with only Sign out, since a retry won't help. A network error or 5xx shows "We can't reach Summit" with Try again. Anything else gets a plain fallback with both.
- **Settings.** The bare "No organization settings…" line is now a row in a settings section that says there's nothing to change and to ask the clinic admin for access.
- **Team editor.** "Clinic list didn't load" sits in the Clinics section with a real Reload, and the form refills its roles when the list arrives.
- **Changelog, visit summaries, notes.** Empty states match their peers: icon tile, title, one line.
- **Crash pages.** New `error.tsx` for `(staff)` and `(admin)/admin`, inside each shell. Try again uses the boundary's `retry`.

## Review notes

- A "You've been signed out" screen was planned but not built: an expired session already redirects to sign-in, so the screen would never show without changing that redirect.
- No "Switch clinic" action on the empty Settings row: the switcher is a sidebar widget with nothing to call.
- The admin boundary is at `(admin)/admin/error.tsx` because the admin shell's layout lives there.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798369177&installation_model_id=432349&pr_number=1110&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1110&variant=get_evidence&signature=028ef65425cb1be0aeb3049f846e3ef502f09f344f8f486437011605eefa5ce4"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-light.svg"><img alt="Get evidence" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark-3x.png" width="123" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1110?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
