<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CHATGPT-ADS-BEFORE-AFTER",
  "title": "ChatGPT ads show before and after on ad edits",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/chatgpt-ads-before-after",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/objective-sinoussi-4c9208",
  "claimId": "d7f45eb9-ff52-4f6a-8284-8c3384915f70",
  "startedAt": "2026-12-17T22:28:33.4509745+05:00",
  "updatedAt": "2026-12-18T13:49:23.2880610+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Plan B of goal 3: ads.edit before/after preview rows only; budget (plan A) and UTM (plan C) run in sibling sessions",
  "changeRequest": {
    "provider": "github",
    "id": "798",
    "url": "https://github.com/marzigo/marzigo/pull/798",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/chatgpt-ads-before-after",
    "title": "THECMO-290 (2 of 3): ChatGPT ads show before and after on ad edits",
    "updatedAt": "2026-12-17T20:48:11Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CHATGPT-ADS-BEFORE-AFTER: ChatGPT ads show before and after on ad edits

## Summary
<!-- engineering-memory:summary:start -->
Owners see an ad bid or rename's value now and after before they approve; a tap after the value moved is refused by name.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1245 untrusted_changes rows from pinned values only,D1246 bound_shown carry; validate names a moved value before the gate,D1247 confirm labels drop untrusted_ mark,D1248 ads.edit dev/Preview stub for e2e
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix 1 (980dcae24, local, review P2): a bid change always pins the bid type it read in bound_shown; a strategy switch before the tap is refused and nothing is written; D1246 updated.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- typecheck app web catalog tests; biome; contracts no drift,vitest web 800, app ads+approvals+connector 408, OpenAI block 109, preview unit 8,e2e tests/confirm 7 of 7 locally at 375 light and dark,Opus reviewer: 1 medium fixed (network text in refusal), 2 low noted in PR
- Sonnet review: 0 P1, 1 P2, fixed locally; app typecheck, ads tests 261 pass, new test fails without the fix; draft check job passed on 16d98d33c.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:28:33.4509745+05:00 — Task claimed.
- 2026-12-17T22:28:34.2556531+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-17T22:28:47.8880940+05:00 — Task rebound: Desktop session worktree is the working tree
- 2026-12-17T23:13:31.1605040+05:00 — Two local commits on feat/chatgpt-ads-before-after; waiting for Himesh's yes to push and open a draft PR; plan A not merged, not rebased on it
- 2026-12-17T23:14:26.8279692+05:00 — Task resumed.
- 2026-12-17T23:14:46.4909296+05:00 — Ticket THECMO-290, part 2 of 3 (lands after part 1, budget changes); PR title: THECMO-290 (2 of 3): ChatGPT ads show before and after on ad edits
- 2026-12-18T13:49:23.2880610+05:00 — PR 798 draft, check job green on 16d98d33c; fix 980dcae24 local only. Waits for PR 794 to merge, then merges main once (796 and 794), keeps both previewAds changes, reruns ads tests and confirm e2e, and pushes with Himesh yes. Confirm-page screenshots still to add.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->

Lands after part 1: https://github.com/marzigo/marzigo/pull/794 (THECMO-290 1 of 3). 794 merges first. Both change `previewAds` in `apps/app/src/tools/ads.ts`; this PR touches only its `ads.edit` branch. After 794 merges, this branch takes main, keeps both `previewAds` changes, and stays a draft until then.

## What changed

- An ad bid change and a rename now show each field's value now and after, in the chat preview and on the confirm page: "Max bid: $2.40 to $1.80", "Ad group name: Med spa visits to Spring facials" (D1245).
- The preview carries `untrusted_changes: [{ field, untrusted_before, untrusted_after }]`. `field` is Marzigo's words; the values keep the `untrusted_` label for the AI. No micros, no `bound_*` keys and no strategy codes reach the owner. OpenAI's strategies read "Bid cap" and "Cost cap", and a "Bid type" row shows only when the strategy changes.
- A value Marzigo could not read is `null` and reads "Could not read the current value, to ...". The change still asks.
- The values now come only from what the binder already reads: the synced ad group for a bid (and now its real name), the same ad group read for an OpenAI rename, and the campaign lookup for networks that rename the campaign.
- A tap after the value moved is refused with words that name it ("The max bid is $2.10 now. The owner was shown $2.40. Nothing ran."). The values the owner saw are kept in the stored call (`bound_shown`, carry); the values now are rebuilt (D1246). A moved name or bid type says only which field changed; the values go in `untrusted_now` and `untrusted_shown`.
- The confirm page drops the `untrusted_` mark from row labels ("Campaign name"), and keeps it in the JSON the AI reads (D1247).
- The local and Preview test stub serves `ads.edit` for `cmp_` ids, with a fixed $2.40 bid cap, so the confirm page runs end to end with no ad account (D1248). Staging and production never get it.

## How to test

- `cd apps/app && npx vitest run test/tools/ads-edit-preview.test.ts test/tools/ads.test.ts`
- `cd apps/web && npx vitest run src/pages/approvals-shared.test.ts`
- `pnpm exec e2e run tests/confirm/confirm.e2e.ts --workers 1` (new case: "an ad bid change shows the bid now and after, on a phone in light and dark")
- After release, the owner in Claude: preview one OpenAI bid change and one rename, check the rows match Ads Manager, and cancel if no change is wanted.

## Screenshots

Confirm page at 375 px, light and dark: (screenshots to be added). Before this change the same page showed "Untrusted change > Bound bid > Current micro 2400000".

## Follow-ups

- Zernio staged changes (`stage=true`, `/v2/ads/changes`): probe read-only whether a documented confirm endpoint covers OpenAI before any build.
- Before values for text, targeting and keyword edits on other networks: they need new reads.
- `ads.budget` details still list raw `budget_micro` under details on the confirm page (plan A's area).

## Notes

- One-time effect: a bid confirm link made before this release and tapped after it is refused with the general "arguments changed" message, since the pinned values gained fields. Ask again.
- Known limit, as for bids and budgets today: repeating a rename that already ran pins the new name, so it gets a mismatch instead of the stored result.

## Spec questions

1. Is "show a change before it goes live" met by an accurate preview, or does Sami want changes held at Zernio until confirmed? This PR does the preview.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800132358&installation_model_id=444514&pr_number=798&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F798&variant=prove_it_works&signature=b6b5b866c3e579c47a181d163e2a97355631bac49b664f976e3c2dd8a0e6a893"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/798?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
