<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "KIOSK-PACKET-REFERENCE-ERROR",
    "title":  "Investigate kiosk consent packet reference error",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "dev",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc",
    "claimId":  "69179199-1401-4f64-8b63-295fd154b3d1",
    "startedAt":  "2026-09-15T14:47:19.2206203+05:00",
    "updatedAt":  "2026-09-15T14:52:48.0084275+05:00",
    "completedAt":  "2026-09-15T14:52:48.0084275+05:00",
    "fixCount":  0,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Current staging failure diagnosis is distinct from historical intake creation and consent reference work; no active task record overlaps.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# KIOSK-PACKET-REFERENCE-ERROR: Investigate kiosk consent packet reference error

## Summary
<!-- engineering-memory:summary:start -->
Pulled dev from 8052f82c0 to baa46bca3 and diagnosed the staging kiosk createFromKiosk PACKET_REFERENCE_UNAVAILABLE failures.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Different verified patients fail kiosk intake creation because the selected active kiosk packets reference consent templates without a stored PDF file and positive page count.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The seed runner intentionally creates active consent placeholders without fileId or pageCount, then inserts those consents into active seeded packets. resolveIntakePacket now requires every referenced consent to have a saved PDF, so createFromKiosk rejects the shared packet before patient-specific session creation.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- convex/seedTemplatePacks.ts seedConsents and seedPackets
- convex/lib/intakePacketResolver.ts and convex/model/settings/clinical/templates/intakePacketReferences.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Both screenshots show createFromKiosk failing at the same packet-reference guard for different seeded consents and different patient identities.
- bun test convex/packetTemplateReadiness.test.ts convex/seedTemplatePacks.test.ts: 57 passed, 0 failed; existing suites test each side separately but not seeded packet readiness end to end.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-15T14:47:19.2206203+05:00 — Task claimed.
- 2026-09-15T14:52:48.0084275+05:00 — Task closed as completed: Root cause identified from current dev source and two staging failures; user requested diagnosis, not implementation.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
