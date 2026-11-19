<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-611",
  "title": "Weak Password",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-908-password-breach",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-908",
  "claimId": "17b60163-c26a-4c33-a47a-795578366ef0",
  "startedAt": "2026-11-18T22:49:50.3141774+05:00",
  "updatedAt": "2026-11-18T18:13:11Z",
  "completedAt": "2026-11-18T18:13:11Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Continues superseded SDEV-539-908 (same PR 938, branch and worktree). Historical 411 (auth design), 424 (short-screen layout), 509 (links stay open) are done and distinct. Change 873 and the branch matches are this same work or unrelated.",
  "changeRequest": {
    "provider": "github",
    "id": "938",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/938",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-908-password-breach",
    "title": "fix(auth): say why Medplum refused a new password",
    "updatedAt": "2026-11-18T18:13:14Z",
    "mergedAt": "2026-11-18T18:13:11Z",
    "closedAt": "2026-11-18T18:13:11Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-611: Weak Password

## Summary
<!-- engineering-memory:summary:start -->
Staff setting a password now see why Medplum refused it: a breached password is flagged on the field, a used or broken link gets its own view, and nothing blames password strength.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue 908: the reset and invite page showed one alert for every auth/setpassword failure (try a stronger password, or request a new link). QA read the breach refusal of 123456789 as a weak-password rule.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The page dropped Medplum outcome text. Medplum setpassword always checks Have I Been Pwned (hibp pwnedPassword, no timeout, no config flag) and refuses with Password found in breach database before marking the link used.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Medplum stays the only breach judge; the page classifies its refusal (breached, used, dead link, otherwise try again).
- Rejected: browser live HIBP check (HIBP docs warn incremental checks leak the password; a refusal does not use up the link), strength meter (Summit@2024 is breached), apps/api proxy, relaxing staging, toast.
- Design opinions from Claude Opus deep-work and Codex Astra high both chose classifying Medplum refusals; owner agreed.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. a615676df: count the password as Medplum does (characters for the 8 minimum, UTF-8 bytes for the 72 maximum, with a too-long message); 410 deleted link is a dead link; submit reads the fields it sends (autofill); stale alert cleared on submit; fallback no longer claims nothing changed; breach line shortened.
2. 9f51dd983: test titles no longer name the record vendor (CI ui-foundation check).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- reset-password-link and auth-experience tests: 23 pass; 5 new refusal tests fail with the classifier removed; web typecheck and biome clean.
- Real local Medplum: malformed link id gives 400 expression id Invalid request ID; unknown id gives 404 not-found; both classified as a dead link.
- Codex Sol medium review: one real finding (breach hint not announced, focus before render); fixed with a role=alert line and a focus assertion.
- Real app on :3000 (PR page copied into the dev container): real reset link from Mailpit; 123456789 shows the red breach line, field focused and aria-invalid; wrong secret opens This link no longer works. Real link left unused.
- Six gpt-6.2-astra max reviews (classification, state, a11y, security, tests, product): real findings were the Medplum length mismatch (3 reviewers), 410 deleted link, autofill state, stale alert, fallback wording, breach copy repeat, test gaps; all fixed with tests.
- Rejected review findings: proxy HTML 404 (speculative), focus-before-render speech order (same pattern as the page confirmation error), silent same-password retry, stripping the fragment on a dead link (secret is worthless; would turn used into expired on refresh), pre-existing expired-link copy, unstubbed invite lookup (answers current on failure).
- After a615676df: 29 auth tests pass, ui-foundation 10 pass, typecheck and biome clean; mutation check: removing each fix fails its test.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-18T22:49:50.3141774+05:00 — Task claimed.
- 2026-11-18T22:51:42.0237476+05:00 — Continues superseded SDEV-539-908 (same PR 938, branch fix/sdev-539-908-password-breach, worktree .worktrees/sdev-539-908).
- 2026-11-18T22:51:59.4756641+05:00 — Before screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-611-before.png and -before-2.png (from issue 908).
- 2026-11-18T22:52:03.7012172+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-611-after.png and -after-2.png, also in PR 938. Six gpt-6.2-astra max reviews running.
- 2026-11-18T22:54:25.0312003+05:00 — Live status 2026-11-18: PR #938 open, checks green, waiting for review.
- 2026-11-18T22:54:47.4798721+05:00 — Needs review: PR 938 at 9f51dd983 is ready for lead review (CI fix for the vendor-name check pushed; CI rerunning).
- 2026-11-18T23:02:13.6878076+05:00 — Needs review: PR 938 at a615676df. Local stack was stopped by someone else; the after shot shows the earlier breach wording, retake once the stack is up.
- 2026-11-18T18:13:11Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Fixes #908

Staff setting a password on the invite or reset page saw one message for every failure: "Try a stronger password, or request a new link". Medplum's refusal of `123456789` was a breach check, not a strength rule. The link was still good, so the "new link" offer sent people the wrong way.

## What changed

- **Breached password.** Medplum checks every new password against Have I Been Pwned on save, and refuses one it finds. The line under the field that already explains this now turns red and is read out: "This password is in a known data breach. Choose a different one." The field is focused. The same password isn't sent again, and editing it clears the error. The link stays usable.
- **Used link.** "Already used" now opens the page's existing "already used, sign in" view. A reset link says "link" there, not "invite".
- **Broken or unknown link.** A wrong secret, a malformed, unknown or deleted link now opens the existing "This link no longer works" view.
- **Length counted as Medplum counts it.** Medplum's 8 minimum is in characters (an emoji is one) and its 72 maximum is in bytes (an accented letter is two). The page now counts the same way, so these passwords are stopped on the page with a clear message instead of failing on save.
- **Anything else.** Server faults, and Medplum failing to reach Have I Been Pwned, say "We couldn't confirm your new password. Try again." A timeout can follow a save that went through, so it doesn't claim nothing changed; trying again then reaches the "already used" view. Nothing blames the password, and the alert no longer offers a new link.

## Before

![Before: generic alert for a breached password](https://github.com/user-attachments/assets/01845c34-1c12-4d8e-917f-15bae7236467)

## After

Taken on the local stack with a real reset link. `123456789` is refused by Medplum, and the page says why on the field. Since this shot the line reads "Choose a different one." in place of the longer advice:

![After: breached password flagged on the field](https://github.com/user-attachments/assets/15dfd74a-4b1c-4760-b52e-916e5c4cab07)

The same link with a wrong secret opens the "no longer works" view, not a password error:

![After: broken link view](https://github.com/user-attachments/assets/5237baf0-bf88-41e1-959f-56998609c286)

## Review notes

- Start with `refusalOf()` in `reset-password/page.tsx`. It reads Medplum's own outcome: the breach and "Already used" texts, link fields (`id`, `secret`), and 404. Anything it doesn't know goes to `failureMessage` with the neutral fallback, so a Medplum wording change can't make the page blame the password.
- Medplum stays the only judge. There is no live Have I Been Pwned check from the browser: their API docs warn that checking as someone types can reveal the password, and a refused password costs one round trip because Medplum checks before it marks the link used. No strength meter either, since a "strong" password such as `Summit@2024` is still breached.
- No toast, although the issue asked for one. The message sits on the field and is announced, so a toast would say it twice.
- Medplum calls Have I Been Pwned with no timeout. If a deployment can't reach `api.pwnedpasswords.com`, saving a password fails. The page now says "try again" for that, not "stronger password". Outbound access on staging and production is worth checking once.

<!-- engineering-memory:change-description:end -->
