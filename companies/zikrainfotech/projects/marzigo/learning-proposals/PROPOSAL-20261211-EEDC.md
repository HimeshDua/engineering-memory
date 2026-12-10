<!-- engineering-memory:learning-proposal:start
{
  "schemaVersion": 1,
  "proposalId": "PROPOSAL-20261211-EEDC",
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "sourceTaskId": "THECMO-219",
  "title": "Sync a PR stack with main right before merging it",
  "status": "pending",
  "createdAt": "2026-12-11T01:31:14.1912859+05:00",
  "updatedAt": "2026-12-11T01:31:14.1912859+05:00"
}
engineering-memory:learning-proposal:end -->

# PROPOSAL-20261211-EEDC: Sync a PR stack with main right before merging it

## Principle
Before merging a stack of PRs, merge the base branch into the lowest PR and forward through the stack, and check every PR shows mergeable. A green check does not mean mergeable: when main moves mid-stack, each later PR needs its own conflict round.

## Why it generalizes
Any repo with stacked PRs and other sessions landing on main hits this; on THECMO-219 main moved after part 2 and parts 3 to 5 each needed a conflict merge, costing hours.

## Sanitization review
- Status: Pending explicit approval
