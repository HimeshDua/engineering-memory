<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CONTACT-DELETE-OUTREACH",
  "title": "Contact delete also removes the person's outreach messages",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/contact-delete-outreach",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/adoring-liskov-f66ab8",
  "claimId": "0c06669a-8eb3-4e28-9506-ebefb282372c",
  "startedAt": "2026-12-28T21:51:23.7850927+05:00",
  "updatedAt": "2026-12-28T22:50:03.7768664+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "PR 883 is legal text only, PR 599 is connect links, PR 891 is OpenAI ad events; none changes contact delete, merge or outreach storage",
  "changeRequest": {
    "provider": "github",
    "id": "892",
    "url": "https://github.com/marzigo/marzigo/pull/892",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/contact-delete-outreach",
    "title": "Deleting a contact also empties their outreach messages",
    "updatedAt": "2026-12-28T17:48:41Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CONTACT-DELETE-OUTREACH: Contact delete also removes the person's outreach messages

## Summary
<!-- engineering-memory:summary:start -->
Deleting a contact now also removes the address and text from every outreach message to that person, cancels what is waiting and stops reading their replies, so the Privacy policy promise is true.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Privacy policy says a deleted contact is deleted from the service, but outreach messages kept the address, subject, text, mail ids and call summary for good.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
contacts.delete removed the contact, identities, tags and timeline only. Outreach batches and messages were never part of the delete, the merge or the 30 day purge.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1420: empty the personal columns and keep the bare row, because the mailbox day limit, batch counts, the settled price and the unique send keys are read from it.
- A merge moves messages to the kept person like the timeline; a delete also takes records merged into the person that are still in their 30 days.
- Form leads stay in Forms, which has its own delete, and the approval preview says so.
- Known limits: an email already handed to the mailbox still goes out, and a stop sent by email after the delete is no longer read.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A contact delete empties the person's outreach messages in its own transaction and skips what is waiting.
2. Late sends, replies and call results write nothing about a deleted person.
3. Merges move messages to the kept person; a delete takes merged-in records too.
4. An hourly job clears what older deletes, the rollout window and last-moment writes leave.
5. Contacts migration 0010 makes the search index drop deleted words at once.
6. The contacts.delete preview lists what goes and what stays.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core contacts service and store, outreach store and call, z360 calls and refresh; apps/app contacts approval preview.
- Contacts migration 0010_forget_deleted_people cleans up people deleted earlier, once, and cannot be undone.
- Correction: the cleanup of people deleted earlier is the hourly job sweepDeleted, not a migration. Migration 0010 is 0010_search_index_forgets and touches the search index only.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck and lint passed locally on the first version only. Review fixes were checked by reading. No tests ran locally: CI runs them on PR 892.
- One independent read-only review by an Opus reviewer: seven findings, all fixed except the approved send preview kept in cmo-core, which is a follow-up.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:51:23.7850927+05:00 — Task claimed.
- 2026-12-28T21:51:24.7287271+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T21:52:56.0890079+05:00 — Task rebound: The desktop session may edit only its own worktree
- 2026-12-28T22:50:03.7768664+05:00 — Draft PR 892 opened on the owner's yes. CI is running. Open: how long a used approval keeps its preview, and the Privacy policy wording in PR 883.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Deleting a contact now also removes that person's outreach messages (D1420), so the Privacy policy line "When you delete a contact ... we delete it from the service" holds for messages too. Before, the address, subject, text and call summary stayed for good.

- **What goes:** the address, subject, text, mail and thread ids, error and call summary of every message to the person, in the delete's own transaction. A batch's wording goes too once nobody with an address is left in it.
- **What stays, and why:** the bare row with its date, channel, status and a call's outcome and length. The mailbox's daily limit, the batch counts, the settled price and the keys that stop a second send are read from it.
- **Messages still open:** a waiting message is skipped and never sent. Marzigo stops reading the person's replies. A send, reply or call result that ends after the delete writes nothing about them. Opt-out codes are still written first.
- **Merges:** a merge moves messages to the kept person, as it moves the timeline. Deleting a person also deletes the records merged into them.
- **People deleted earlier:** an hourly job, `sweepDeleted`, clears what older deletes left. It is a job because migrations run before the new code takes all traffic, so a delete in between would never be cleaned.
- **Search index:** contacts migration `0010_search_index_forgets.sql` makes the search index drop a deleted person's words at once. By default they stay in its pages until a later merge.
- **The preview before the yes:** `contacts.delete` now says messages go, and lists what stays: the opt-out code, the bare send record, shared wording, the approved preview of a send, form leads, the company record, Library files and copies outside Marzigo.

## Before you release
**The first run of the hourly job cannot be undone.** It empties the messages of everyone who was deleted before this release. Messages of a record merged long ago are moved to the kept person first.

## How to test
1. Send an outreach email to two contacts, then delete one. `outreach_status` still counts two sent, and shows no address or text for the deleted person.
2. Start a batch, then delete a person whose email is still waiting. That email is not sent and counts as skipped.
3. Ask the AI to delete a contact. The preview lists what goes and what stays.
4. Merge two contacts, then open the kept person's outreach. The messages of both are there.

New tests cover a sent message, a waiting message, a watched reply, the merge and purge path, a delete during a send, the hourly job and the search index.

Typecheck and lint passed on the first version of this branch. The review fixes after it were not checked locally, and no tests were run locally: CI runs them. One independent review was done, and its findings are fixed here except the approved preview below.

## Known limits
- An email already handed to the mailbox when the delete lands still goes out.
- A "stop" sent by email after the delete is no longer read, because Marzigo stops reading that thread. A text STOP is still recorded by phone number.

## Follow-ups
- A used approval keeps its preview for good. For a send, that shows up to three people with name, address and text. It is in the core database, outside this change.
- The Privacy policy text can name what stays (pull request 883 owns that text).

## Spec questions
- How long should the preview of a used approval be kept?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801072121&installation_model_id=444514&pr_number=892&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F892&variant=prove_it_works&signature=a7db0c27a5ef3edb6b38a108bc7ffed15329383abadfc1a6edc3af6f5ef9a519"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/892?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
