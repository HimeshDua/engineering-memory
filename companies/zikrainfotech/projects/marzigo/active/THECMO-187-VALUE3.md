<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-VALUE3",
  "title": "Zernio missed value: Meta call and message ads, Page images and greetings",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-call-message-ads",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-value3",
  "claimId": "80a0a0ee-093c-4296-990e-d83d5d019417",
  "startedAt": "2026-12-04T01:17:46.1547457+05:00",
  "updatedAt": "2026-12-04T02:08:49.8530619+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Missed value ideas 1 and 4 of the THECMO-187 audit. PRs 601 and 603 did ideas 2, 5, 3 and 6.",
  "changeRequest": {
    "provider": "github",
    "id": "606",
    "url": "https://github.com/marzigo/marzigo/pull/606",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-call-message-ads",
    "title": "Zernio audit: Meta call and message ads, Page images and chat starters (D929, THECMO-187)",
    "updatedAt": "2026-12-03T20:47:20Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-187-VALUE3: Zernio missed value: Meta call and message ads, Page images and greetings

## Summary
<!-- engineering-memory:summary:start -->
The AI can now make paused Meta call and message ads, and set a Facebook Page's picture, cover, Messenger greeting and ice breakers after the owner's yes.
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
- D929 call and message ads go to the call and messaging routes, PAUSED with an Idempotency-Key and no goal; the launch line names the phone or chat app,D929 drafts, boosts and other networks refuse these goals; zernio.run routes Messaging Ads creates to ads_create,D929 zernio.run refuses any body string that starts a Zernio workflow,D23 superseded for Page picture, cover, greeting and ice breakers, with the owner go-ahead
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted tests pass in core, catalog, adapters and app; typecheck of five packages; contracts and skills check clean,Spec diff shows the same offered operations as main,Codex deep review found one real issue (chat starter languages replaced), fixed in the skill
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T01:17:46.1547457+05:00 — Task claimed.
- 2026-12-04T02:08:49.8530619+05:00 — PR 606 review (2 Astra xhigh passes, verified): 4 P2 findings: creative swap leaves stale call_phone in launch preview; ads.create summary still says call and message ads are coming soon; Library read_url (900 s) can expire before a replayed approval; social-profiles eval 14 of 15 (old sentence asserted). Merge with main conflicts in 4 files.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

THECMO-187 Zernio audit, Missed value ideas 1 and 4 (D929).

**Meta call and message ads (idea 1)**
- `ads.create` takes two more goals on Meta: `calls` and `messages`. Before, both answered "coming soon".
- A call ad needs `creative.phone_number` (E.164, such as `+15035550142`) and `creative.link_url`. It goes to `POST /v1/ads/call`.
- A message ad takes `network_options.message_app`: `messenger` (the default), `instagram_direct` or `whatsapp`. It goes to `POST /v1/ads/messaging`. It takes no link.
- Both are held the same way as every other create: the body's only status is `PAUSED`, with an Idempotency-Key. These routes take no goal, so none is sent.
- The launch line names the phone number ("calls to +15035550142") or the chat app ("chats in WhatsApp"). So the owner's yes and the confirm tap cover where people go.
- Refused before any call: these goals on other networks, on boosts and in `ads.draft` (its dry run checks the plain create route only); a `call_to_action` (the goal sets the button); a lead form; a link on a message ad; a phone number or chat app on any other goal.
- zernio.run points the Messaging Ads creates (`call`, `messaging` and the older `ctwa`) to `ads_create`, in place of the closed group refusal.

**Facebook Page images and chat starters (idea 4)**
- Zernio now has endpoints for a Page's profile picture and cover, its Messenger greeting and ice breakers, and Instagram ice breakers. zernio.find already offered all of them, each behind a yes. Only the skill text said the owner had to do them by hand (D23).
- `marzigo-social-profiles` 1.2.1 names them. A Library image goes in as its `library.get` `read_url`, fetched just before the ask, since it works for 15 minutes. A greeting or ice breaker change sends back every language already set, since Zernio replaces the whole list.
- New guard: zernio.run refuses any body string that starts with `zernio:workflow:`. An ice breaker with that payload starts a Zernio workflow, and workflows are closed because they message people with no consent check.

**Skills**
- `marzigo-ads-launch` 1.4.0: offers call and message ads on Meta and says what each needs.
- `marzigo-social-profiles` 1.2.1: as above.

## Checks run

- Tests first. The first two commits hold only tests: 3 core and 4 app tests failed before the change, then 1 more core test for the workflow guard.
- Spec diff over Zernio's 1,429 operations: zernio.find offers exactly the same set as `main`.
- Tests that pass: core policy, skills and skill parts 255; catalog 1,858; adapters zernio-ads 55; app ads, ads-insight, zernio-run and skills 377.
- Typecheck of core, adapters, catalog, testing and app. Biome on changed files. `pnpm contracts` and `pnpm skills:check` show no drift.
- Codex review (gpt-6-astra, high): one real finding, fixed. A greeting or ice breaker set replaces every language, so the skill's first text (send one `default` entry) would have deleted the others. The skill now sends back every locale it read and asks before removing any. It found no issue in the ad create, paused hold, launch line or zernio.run changes.
- Not run: `skills:eval`, because it calls models and costs money. Not tried on a live Meta ad account.

## Plan updates

- `plan/decisions.md` D23: superseded for a connected Facebook Page's picture, cover, Messenger greeting and ice breakers, and Instagram ice breakers (owner go-ahead given). The Page name and other networks' profile fields stay with the owner.
- `plan/architecture/tool-contracts`: `ads.create` gains `creative.phone_number` and `network_options.message_app`, and its `objective` text names calls and messages. The contract test lists them as known differences until the plan is updated.

## Follow-ups

- `ads.edit` with `change: creative` on a call or message ad replaces the Meta creative. A new creative could drop the Call now or Send message button. Worth a guard or a test once Zernio documents how that route treats these ads.
- Decision numbers collide across open branches: D924 (#599, #601), D926 (#603 and the perf branches), D927 (perf branches). This PR uses D929.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798922840&installation_model_id=444514&pr_number=606&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F606&variant=get_evidence&signature=73ecd4bc42e1171a68c272d766f0de8d7075146a9964c5497fd663f9e52381da"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-light.svg"><img alt="Get evidence" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark-3x.png" width="123" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/606?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
