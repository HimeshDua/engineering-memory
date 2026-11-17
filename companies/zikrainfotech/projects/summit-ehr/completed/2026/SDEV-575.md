<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-575",
  "title": "Fix the red Patient texts Failing tile",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-575-texts-tile",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/fix/sdev-575-texts-tile",
  "claimId": "e959e41e-2e9b-44e5-a5cb-8342ab95b063",
  "startedAt": "2026-11-17T20:37:02.4442780+05:00",
  "updatedAt": "2026-11-17T17:00:22Z",
  "completedAt": "2026-11-17T17:00:22Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches admin health or the Telnyx transport; possible overlaps are unrelated branches",
  "changeRequest": {
    "provider": "github",
    "id": "888",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/888",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-575-texts-tile",
    "title": "SDEV-575: Patient texts no longer read as Failing when Telnyx refuses a made-up number",
    "updatedAt": "2026-11-17T17:00:25Z",
    "mergedAt": "2026-11-17T17:00:22Z",
    "closedAt": "2026-11-17T17:00:22Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-575: Fix the red Patient texts Failing tile

## Summary
<!-- engineering-memory:summary:start -->
The admin console no longer shows Patient texts as Failing when Telnyx refuses made-up or foreign patient numbers.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A-11: admin dashboard showed Patient texts 0.0% delivered, Failing on staging.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Staging texts went to fake or foreign numbers (+1 453, +1 555, +1 246). Telnyx refused them at submit; the transport stored SMS_PROVIDER_REJECTION, which health counts as a service failure.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Map Telnyx 4xx codes 40309, 40310, 40319 to SMS_DESTINATION_UNSUPPORTED; keep key, sender and 10DLC refusals as service failures. Keep PROVIDER_UNAVAILABLE counted as failing (missing config is an outage).
- Deferred: keep Telnyx code on delivery-failed webhooks (needs notification_feedback column); no body size cap (trusted provider, tiny error bodies).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Telnyx number refusals recorded as SMS_DESTINATION_UNSUPPORTED; staff see a check-the-number reason.
2. 2. Review (4x Astra xhigh): 40309 stays a service failure; 40300 STOP saved as SMS_OPT_OUT and left out of health; staff copy "Summit couldn't text this number".
3. 3. Dedupe: SMS transport and delivery-receipt parser share one telnyxErrors zod schema; refusal tests table-driven.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test telnyx, admin-health, delivery-history pass; new transport test fails without the fix; biome check and api/web tsc clean.
- After dedupe: telnyx + admin-health tests pass; full API suite ran by mistake (3260 pass, 0 fail); biome and api tsc clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T20:37:02.4442780+05:00 — Task claimed.
- 2026-11-17T20:41:26.2039985+05:00 — Committed 613b148fa on fix/sdev-575-texts-tile; not pushed, awaiting approval.
- 2026-11-17T20:48:20.8278627+05:00 — Pushed fix/sdev-575-texts-tile and opened PR 888 against dev.
- 2026-11-17T17:00:22Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-575 (A-11). The admin dashboard showed Patient texts as "0.0% delivered, Failing" on staging, although texting worked. The texts went to made-up or foreign patient numbers. A number Telnyx refuses now counts as the patient's record, like a missing phone, so the tile stays calm. A real texting fault still turns it red.

## Why it happened

On staging, the refused texts all went to numbers with an area code that is not in use (+1 453), not real (+1 555) or another country's (+1 246, Barbados). Texts to real US area codes were accepted. Telnyx refused the bad numbers when Summit sent them, and the transport saved every 4xx refusal as `SMS_PROVIDER_REJECTION`. Service health counts that code as the service failing.

## What changed

- On a 4xx, the Telnyx transport reads the error code in Telnyx's reply. Codes 40310 (invalid "to" number) and 40319 (that kind of number can't take texts) are saved as `SMS_DESTINATION_UNSUPPORTED`. Service health already leaves that code out, the same as a sender that can't reach the number.
- Code 40300 (the patient sent STOP) is saved as `SMS_OPT_OUT`, and service health leaves it out too.
- Every other refusal stays `SMS_PROVIDER_REJECTION`, for example a bad API key, a bad sender, an unregistered sender or 40309. A 5xx stays `unknown`. A reply that can't be read falls back to the old code.
- On a visit's patient messages, staff now see "Summit couldn't text this number. Check the patient's mobile number." Before, it said "The texting service refused it."

## Review notes

- The core phone helpers (`toE164`, `optionalUsPhoneSchema`) accept any 10 digits after +1, so they pass all three bad numbers. Only Telnyx can tell, so the fix reads Telnyx's code rather than checking the number in Summit.
- 40309 (the destination's region is not on the messaging profile's list) stays a service failure. A profile that lost the US would refuse every patient, and the tile must show that. So a foreign number such as Barbados can still count as failed.
- A STOP refusal still reads as a failed message in the visit's history, with "The patient opted out of texts." Only Summit's own suppressions read as settled; that is left as is.
- Texts that are never sent because texting is not set up (`PROVIDER_UNAVAILABLE`) still count as failing, on purpose. If a deployment loses its texting setup, the tile should go red.
- Out of scope: Telnyx can also accept a text and report later that it could not be delivered (codes 40001, 40012). That path still saves a generic code (`SMS_DELIVERY_FAILED`), so a fake number refused that way can still turn the tile red. Keeping Telnyx's code there needs a column on `notification_feedback`, so it is left for a follow-up. Staging showed none of those.
- Callers check only the result's state, which stays `failed`, so portal sign-in codes and patient links behave as before.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797522484&installation_model_id=432349&pr_number=888&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F888&signature=46186d629e982299eca7d844d62755b5fecc52f3dd3290a83e33f4a28eb5422e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/888?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
