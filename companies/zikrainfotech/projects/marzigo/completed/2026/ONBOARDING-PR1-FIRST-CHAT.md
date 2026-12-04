<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ONBOARDING-PR1-FIRST-CHAT",
  "title": "First chat: shorter intake, tag reuse, clinic questions",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/first-chat-intake",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/first-chat-intake",
  "claimId": "9634e47d-5457-41cf-99e4-d89b01ed9417",
  "startedAt": "2026-12-04T21:08:37.1219155+05:00",
  "updatedAt": "2026-12-04T17:58:36Z",
  "completedAt": "2026-12-04T17:58:36Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537, 599 and 620 touch none of this PR's skill folders (checked file lists). Historical THECMO-186/187 records are different scopes.",
  "changeRequest": {
    "provider": "github",
    "id": "624",
    "url": "https://github.com/marzigo/marzigo/pull/624",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "skills/first-chat-intake",
    "title": "First chat: shorter intake, clinic questions, tags out of sight",
    "updatedAt": "2026-12-04T18:00:54Z",
    "mergedAt": "2026-12-04T17:58:36Z",
    "closedAt": "2026-12-04T17:58:36Z"
  }
}
engineering-memory:metadata:end -->

# ONBOARDING-PR1-FIRST-CHAT: First chat: shorter intake, tag reuse, clinic questions

## Summary
<!-- engineering-memory:summary:start -->
The first chat now starts with about 8 questions, never shows setup tags or skill names to the owner, and asks clinics who checks health wording, who decides on patient data and whether reviews may be used, without filling those from silence.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The first chat asks too much before giving value, skills disagree on question limits, owners are asked for internal setup tags, and clinics are never asked who signs off health wording.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Setup and intake skills each carried their own question limits, tag wording and brand step, so they disagreed. No clinic group existed, and suggested answers could stand in for consent.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The brand read moves from setup to marzigo-brand-identity; setup loads it when a step first needs the kit.
- Three clinic questions are no default: never filled from a suggested answer or silence, in the intake and the follow-up.
- The setup tag is named silently and reused from the saved plan. Eleven step question banks use one fixed tag line.
- Decision number D968. D964 is taken by PR 620, and PRs 2 to 4 hold D965 to D967.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix 1: the intake asks about 8 core questions, up to four per message, chat first, form on request.
2. Fix 2: setup leaves the brand read to the brand skill and keeps tags and skill names out of the plan.
3. Fix 3: eleven step question banks reuse the saved setup tag.
4. Fix 4: review fixes. Clinic answers never come from silence, setup reads a ready first report, the brand read runs on need, and site questions are one to three.
5. Site launch uses cloudflare.accounts and cloudflare.run for the DNS copy, builder records and Always Use HTTPS on a connected account, each after the owner's tap.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-business-context: SKILL.md, questions.md, recon.md, discovery.md, evals
- skills/marzigo-setup: SKILL.md, framework.md, evals. Also brand-identity evals.
- references/questions.md in 11 step skills, and the generated skills index
- skills/marzigo-site-launch SKILL.md and references/go-live.md (1.4.3).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Build check: 117 skills, generated files up to date.
- Offline evals: 1018 of 1018 cases, routing 485 of 485.
- Skills tests: 48 of 48, owner-words included.
- Reviews: Sonnet reviewer and Codex gpt-6.2-sol. Both found the clinic follow-up and first report gaps. Fixed with failing evals first.
- cloudflare-domain eval RED then GREEN; evals 1019 of 1019, routing 485 of 485, skills tests 48 of 48, build check clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T21:08:37.1219155+05:00 — Task claimed.
- 2026-12-04T22:27:13.2047836+05:00 — Draft PR 624 opened after a clean trial merge with main (build check, evals 1019 of 1019, routing 485 of 485). Package tests passed alone: core 3710, adapters 1425, web 592.
- 2026-12-04T23:01:09.1831374+05:00 — Two Astra xhigh review passes: 9 intake findings and 9 Cloudflare, step skill and eval findings verified; P1 and P2 fixed in e6d5af23 with 10 evals red first (1029 of 1029, routing 485 of 485).
- 2026-12-04T23:01:17.2817326+05:00 — Merged PR 624 with a merge commit (d9eeb29f) after the check job passed on e6d5af23; Preview, e2e and MCP Inspector did not run before merge.
- 2026-12-04T23:01:23.2559836+05:00 — D965, D966 and D968 are now used by other branches; the onboarding docs lines need fresh numbers from a new scan.
- 2026-12-04T17:58:36Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The first chat after a business connects Marzigo now asks less, and it asks clinics the right questions. Skill text only. No app code changes.

- **Shorter intake.** The intake starts with about 8 core questions, up to four per message, in the chat. A form is offered in one line for anyone who would rather answer later. Later steps ask their own questions when they need them. Site-specific questions are one to three.
- **First report first.** When `marzigo_start` returns a ready `first_report`, setup and the intake read it before they read the website. When it is missing, running or failed, the `web.read` path runs as before.
- **Clinic group.** A new Clinic group asks for the specialty, new patients and booking, and three questions with no default: who checks health wording, who decides on patient data, and permission to use reviews and photos. A suggested answer or silence never fills those three, in the intake or the follow-up. When only the Business Profile category suggests a clinic, the AI asks "Is this a clinic?" first.
- **Brand read on need.** Setup no longer reads the logo, colors and fonts in the first chat. When a step first needs them and the kit is empty, it loads the brand skill, which reads them from the website. The `brand-from-website` eval case moves to `marzigo-brand-identity`.
- **Tags out of sight.** Setup names the setup tag itself and reuses the saved plan's tag. Eleven step question banks used to suggest `project:setup-2026-10` to the owner. Each now has one fixed line that reads the tag from the saved plan and never shows it. The setup plan shows the job, the gate and a status, with no skill names.
- **Domain on Cloudflare.** The launch skill told the owner to add DNS records and turn on "Always Use HTTPS" in Cloudflare's screens, though `cloudflare.accounts` and `cloudflare.run` are in the catalog (#587). With the domain active on the owner's Cloudflare account, it now exports the DNS copy, sets only the records the builder names, and turns on "Always Use HTTPS", each after the owner's tap. Email records and the SSL mode stay untouched. Without a connection, the hand steps stay. The tools are named in the text only, so the launch skill does not list Cloudflare as a capability it needs.
- **Form alert.** The intake form passes `notify` only for a member the owner names. Without it, the alert goes to whoever made the form.

Skills changed (version raised on each): business-context, setup, brand-identity, brand-guide, brand-research, gbp-setup, local-listings, print-collateral, seo-facts, site-launch, web-design, web-plan, web-qa. No `description` or `when_to_use` changed, so routing is unchanged.

## Review fixes

Two Astra (xhigh) review passes, one on the intake and consent, one on the Cloudflare path, the step skills and CI. Each finding was checked against the code before the fix, and each fix has an eval that failed first.

- **Clinic consent.** The three no-default clinic questions are never dropped or filled from the website, the first report or the memory. A form answer to one of them counts only after the owner confirms it in the chat. The recon "reviews on another site" question is never used for a clinic. The permission question asks to describe reviews and photos without patient names, photos or visit details.
- **Intake.** `forms.create` no longer gets `kind: "hosted"`, which the schema refuses. In a setup, the business memory interview leaves its questions to the intake, so the owner gets about 8, not 19. A ready first report is read first, then `web.read` only for what it does not cover; with no website, the interview starts. Without `notify`, the form alert follows the lead alert settings, and the skills now say so.
- **Brand read.** The empty-kit check moved into the step loop, so a resumed setup still reaches it, and the accepted values are saved with `brand.update`.
- **Setup tag.** Setup and the 11 step banks find the plan with tag `setup:plan`, tell two plans apart by type and date, and use no tag for one-off work. The tag no longer shows in the setup summary, the mood board or the local foundation report.
- **Cloudflare.** Nothing changes until the DNS copy is complete; a `truncated` export falls back to the paged record list. Existing records keep their proxy setting. No A, AAAA or CNAME change on a name an MX record points to. "Always Use HTTPS" only after reading the current setting and SSL mode, for a site behind the proxy, with the zone-wide effect named in the preview. Each tap is read back before the next change. A pending zone waits or uses the current DNS host. Each change goes in the launch log, and a rollback reverses each one.

## How to test

```bash
node skills/build/cli.ts --check
```

```bash
node skills/build/eval.ts --offline
```

```bash
pnpm test --filter @cmo/skills
```

By hand on a Preview: connect a fresh clinic in Claude and say "let's get started". Expect about 8 questions in two messages, no tag in any reply, and the three clinic questions asked with no suggested name.

## Follow-ups

- `marzigo-market-research/references/questions.md` still suggests a setup tag. PR "Writing checks" owns that folder and changes it.
- Business memory's tag line does not say to reuse the tag setup already named in the same chat. The month formula gives the same tag, so this is minor.

## Docs lines

Added in one docs commit after the four onboarding PRs merge. D968 is now taken by `fix/seedance-face-guidance`, so the decision number is picked from a fresh scan of every branch when that commit is written.

- decisions.md: `- **D<next>** (2026-12-04, first chat) The intake starts with about 8 core questions in the chat, and later steps ask their own. Three clinic questions (who checks health wording, who decides on patient data, permission to use reviews and photos) never take a suggested answer or silence as a yes. Setup reads a ready first report first, leaves the brand read to the brand skill until a step needs it, and never shows the setup tag or skill names to the owner. The launch skill makes DNS and HTTPS changes on a connected Cloudflare account, each after the owner's tap.`
- progress.md: `- 2026-12-04 First chat (D<next>): shorter intake, a Clinic group with three no-default questions, first report read first, brand read on need, setup tag reused and kept out of sight in 11 step question banks, Cloudflare DNS and HTTPS in the launch skill.`

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
