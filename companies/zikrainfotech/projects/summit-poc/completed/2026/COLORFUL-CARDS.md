<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "COLORFUL-CARDS",
    "title":  "Move colorful cards fix into Summit EHR repository",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/colorful-cards",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktree\\colorful-cards",
    "claimId":  "d46e8d0e-4f50-41eb-9d84-31623d1ee9e0",
    "startedAt":  "2026-08-18T17:25:58.9194441+05:00",
    "updatedAt":  "2026-08-20T11:15:56Z",
    "completedAt":  "2026-08-20T11:15:56Z",
    "fixCount":  2,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "3",
                          "url":  "https://github.com/Summit-EHR/summit-poc/pull/3",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "fix/colorful-cards",
                          "title":  "Fixed rebranding UI bugs and removed hardcoded Colors ",
                          "updatedAt":  "2026-08-20T11:15:56Z",
                          "mergedAt":  "2026-08-20T11:15:56Z",
                          "closedAt":  "2026-08-20T11:15:56Z"
                      }
}
engineering-memory:metadata:end -->

# COLORFUL-CARDS: Move colorful cards fix into Summit EHR repository

## Summary
<!-- engineering-memory:summary:start -->
Replace decorative gradient and hardcoded UI colors with Summit EHR brand and semantic design tokens across dashboard, admin, public booking, and patient check-in surfaces.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Cards and supporting controls used colorful gradients, fixed Summit-blue literals, raw white surfaces, and ad hoc status colors, preventing consistent branding and theme behavior.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The affected components bypassed the shared variables in globals.css. Three check-in source tests also encoded the old #1478BC implementation detail and failed after tokenization.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Created the branch from the new Summit Healthcare repository origin/dev and transferred only the verified color-cleanup commit from the former repository; the former worktree remains untouched as a backup.
- Preserved intentional dynamic clinic brandColor values and the #1478BC configuration fallback because they are tenant configuration behavior, not decorative hardcoding.
- Kept provider and appointment identity palettes, WaveSurfer visualization colors, PDF export colors, and media overlay contrast colors outside the cleanup scope.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Commit f8799586 tokenized colorful cards and ordinary surfaces across 37 UI files.
2. Commit 0a8c782e updated three check-in source tests from fixed #1478BC assertions to var(--brand) assertions.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Dashboard referrals, faxing, inbox, intake, patient detail, scheduling, reputation, admin dashboards and organization detail, public booking, and public patient check-in.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Original and transferred commits have identical stable patch ID 0cdc58387e8971eda2663a6585a782c4fad3e695; git diff --check passed; new worktree is clean and one commit ahead of origin/dev.
- Full bun test: 7,005 passed, 0 failed, 13 skipped, 37 todo across 701 files.
- Focused check-in tests: 56 passed, 0 failed; Biome passed for the three changed test files; git diff --check passed.
- No typecheck, build, or browser validation was run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-18T17:25:58.9194441+05:00 — Task claimed.
- 2026-08-18T17:39:34.9922227+05:00 — PR creation blocked by external remote change: origin/dev was directly updated to f8799586 before PR creation, leaving no diff. No push was run by this task; dev was not rewritten.
- 2026-08-18T18:27:48.1166473+05:00 — Task resumed.
- 2026-08-18T18:30:54.2076929+05:00 — Implementation and test fixes are committed and pushed on fix/colorful-cards at 0a8c782e.
- 2026-08-18T18:31:06.5018624+05:00 — Draft PR #3 targets dev. Work stopped for review; do not merge without human approval.
- 2026-08-20T11:15:56Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Replaces hardcoded colours across 58 files with `globals.css` semantic tokens, and fixes a
CSS bug that made destructive fills invisible on four patient-facing surfaces.

Net ΓêÆ96 lines (485 insertions, 581 deletions) across 5 commits.

### The real bug

Four token scopes declared `--destructive: var(--destructive)`. A self-referential custom
property is cyclic, so it computes to *guaranteed-invalid* instead of inheriting. Every
consumer inside those subtrees silently fell back ΓÇö `bg-destructive` painted **transparent**
and `text-destructive` dropped to the **inherited body colour**. Fixed by deleting the cyclic
declaration so the token inherits; the kiosk *dark* scope, which sets its own mid-red
`--destructive`, now also pins `--destructive-foreground`.

### New token

`--destructive-foreground` ΓÇö ink for a **solid** `--destructive` fill, distinct from
`--destructive-fg` (red ink on the `--destructive-bg` tint). Dark mode needs deep ink
because the dark `--destructive` is a light pink.

---

## User-facing surfaces changed

### Staff dashboard ΓÇö themeable, check light **and** dark

| Route | What changed |
|---|---|
| `/dashboard/{orgSlug}/pre-visit` and `/pre-visit/{id}` | **Was broken in both themes.** Panel was built for a dark stage (`bg-white/[0.06]` cards, `text-white` ink) inside a `bg-white` shell. Header, shell, recording panel, synthesis sidebar, transcript review |
| `/dashboard/{orgSlug}/encounters/{id}` ΓåÆ **Media tab** | **Same bug, second location.** Audio card + status chips were invisible in light mode inside a `bg-white` container. Also renders embedded in patient-detail chart notes and visit summaries |
| `/dashboard/{orgSlug}/intakes/{sessionId}` | Four duplicated lifecycle tiles consolidated into one `TimelineCard`; accent now tracks progression and stays neutral until a stage is reached |
| `/dashboard/{orgSlug}/faxes` | Gradient summary cards ΓåÆ neutral `bg-card` with toned icon bubbles |
| `/dashboard/{orgSlug}/referrals` | Five differently-coloured gradient cards ΓåÆ neutral with toned icons |
| `/admin`-style cards aside, `/dashboard/{orgSlug}/inbox` | Hardcoded success / error / muted / brand colours in the detail pane |
| `/dashboard/{orgSlug}/intakes/new` | Success screen + intake-type selection colours |
| `/dashboard/{orgSlug}/patients/{patientId}` | Overview, Facesheet (demographics + updates card), Insurance, Messages tabs: card surfaces, gradients, status colours, raw white backgrounds |
| `/dashboard/{orgSlug}/reputation` | Delivery-reconciliation status colours |
| `/dashboard/{orgSlug}/schedule` | New-appointment dialog |
| `/dashboard/{orgSlug}/settings/links-hub` | Stray `bg-white` card |
| `/dashboard/{orgSlug}/settings/template-library/intake-packets/{packetId}` and `/edit` | Packet card/status styling + the shared packet QR card |

### Super admin ΓÇö themeable

| Route | What changed |
|---|---|
| `/admin` | Four overview cards ΓåÆ neutral surface, semantic tones |
| `/admin/invite-codes` | Four statistic cards toned (total / active / used / expired) |
| `/admin/organizations/{orgId}` | Purple, blue, amber, green metric cards ΓåÆ tone map |
| `/admin/*` chrome | Fixed brand styling in the admin layout |

### Patient portal ΓÇö themeable

| Route | What changed |
|---|---|
| `/portal/{orgSlug}/dashboard` | Hero/quick-action cards (desktop + mobile): white ink and decorative tints ΓåÆ `brand-foreground` |
| `/portal/{orgSlug}/messages` | Attachment + document chips inside the `bg-brand` bubble now use `brand-foreground` |

### Patient-facing ΓÇö `force-light`, must **not** respond to the device theme

| Route | What changed |
|---|---|
| `/checkin/{token}` | **"End check-in" button was completely invisible** (transparent fill + white ink on a white card). Welcome, confirm, consent, live room + control bar, complete steps |
| `/kiosk/{slug}` | **Expired-task tile was invisible** (white icon on a transparent tile). Dark-scope ink token pinned |
| `/refer/{orgSlug}` | **Required-field asterisks and inline errors were never red** |
| `/intake/packet/{publicQrToken}` | **Error state had no tint** |
| `/book/{orgSlug}` | Booking shell + layout, and the schedule, questions, confirm, OTP, payment, and confirmed screens |
| `/telehealth/appointment/{appointmentId}` | Mic/camera device-settings dropdown (shared control, also used by the check-in live room and the in-encounter live session bar) |

Global: `src/app/globals.css` token layer.

---

## Test plan

**Automated**

- [ ] `bun test src/components/checkin src/components/sessions src/app`
- [ ] `bun run lint && bun run build`

**Priority 1 ΓÇö fills that previously rendered nothing** (behaviour change, not just colour)

- [ ] `/checkin/{token}` live room ΓåÆ End check-in modal shows a solid red button
- [ ] `/refer/{orgSlug}` ΓåÆ submit with a blank required field; asterisks and errors are red
- [ ] `/intake/packet/{publicQrToken}` ΓåÆ error state has a red tint
- [ ] `/kiosk/{slug}` ΓåÆ expired task tile is visible

**Priority 2 ΓÇö light/dark toggle** on every themeable route in the tables above, especially
`/pre-visit` and `encounters/{id}` Media tab, which were broken in both themes.

**Priority 3 ΓÇö regression guard:** flip the OS/browser to dark and confirm `/checkin/*`,
`/book/*`, `/refer/*`, and `/intake/packet/*` are **unchanged** ΓÇö they're `force-light` and
a leak there would be a new bug.

## Deliberately unchanged

Clinic-configured `brandColor` and its fallback, provider/appointment/org-avatar identity
palettes, waveform visualisation colours, PDF paper and export colours, chart series colours,
and video-overlay contrast text. `kiosk-pending-tasks.tsx` keeps a literal `text-white`
because that tile takes three fills (clinic `brandColor`, success, destructive) and only one
has a matching foreground token.

## Risks

- The cyclic-token fix **changes what paints** on four patient-facing surfaces. Intended, but
  it's the reason Priority 1 exists.
- **Not verified in a browser** ΓÇö validated by reading source and token scopes only.
- Four source-text test assertions were removed rather than updated; they pinned class names
  and CSS values, broke on visual changes, and caught no rendering defects.
- No changeset yet.
<!-- engineering-memory:change-description:end -->
