<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SKILL-MAP-PAGE",
  "title": "Skill map page behind an access key",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/skill-map",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/skill-map",
  "claimId": "6a4d424f-58ce-4e4a-ab76-1b49de4d4784",
  "startedAt": "2026-12-05T14:21:00.6969242+05:00",
  "updatedAt": "2026-12-05T17:37:35.6042016+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "New page; PR 627 and the historical records touch other features",
  "changeRequest": {
    "provider": "github",
    "id": "629",
    "url": "https://github.com/marzigo/marzigo/pull/629",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "web/skill-map",
    "title": "Skill map page behind a shared access key",
    "updatedAt": "2026-12-05T10:35:43Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SKILL-MAP-PAGE: Skill map page behind an access key

## Summary
<!-- engineering-memory:summary:start -->
The Zikra team can open a skill map at /app/skill-map with a shared access key and see how skills_find ranks requests.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The team had no way to see every Marzigo skill, how skills link, and how skills_find ranks a request; the prototype lived only as a local HTML file
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not a bug fix: a new page. The one late bug (full map redraw on each pick) came from React Flow dropping measured sizes for node objects passed without measured
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Owner approved the score help sentence, Show key and Hide key, and Switch to dark or light mode labels as written
- D971: hidden page outside the signed-in shell, gated by one shared SKILL_MAP_KEY and a signed 12 hour __Host- cookie,D972: add @xyflow/react 12.8.2, loaded only with this page,Live ranking shows word points in the server order; meaning-only hits say by meaning (owner choice),The address keeps the request, area, followed skill, links and panel; the welcome guide still shows on every load (owner request)
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Server gate, gated data, find and skill text API, and the skill-map.json generator output,2. Ported page: map, request panel, details, welcome, list and close-call views, key form with eye toggle, theme toggle, Ctrl+B panel,3. Fit and centering via useCardsMeasured, branch grow timing from cards already shown, mini card placement that keeps links visible,4. Word points in live ranking, animated results, address persistence,5. Full map redraw on each pick fixed by passing measured sizes back to React Flow
2. 6. Sol medium review fixes: transitions no longer drop a waiting change (Escape twice), no stale result after a failed search, key over 200 characters turns the map off, page shell is no-store and noindex, panel restores only when it was open
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/skill-map/ (routes, session, data), apps/app/src/headers.ts CSP hash, apps/app/test/skill-map.test.ts,apps/web/src/pages/skill-map/ and apps/web/src/router.tsx,skills/build/build.ts and packages/core/src/skills/generated/skill-map.json,.github/workflows/ci.yml (SKILL_MAP_KEY preview secret), docs/decisions.md D971 and D972
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- App and web tsc, Biome, skill-map server tests, page and router tests, generator tests and skills check passed locally,Headless probes on local wrangler dev: gate, fit, picks, mini placement, persistence, rank switching (no hidden cards or dropped lines after the fix),CI check job green on earlier pushes; e2e not run locally
- Sol medium review of PR 629: no P1; four P2s and one P3 fixed; the CI secret quoting P2 left as is because the secret has no quote,After fixes: web and app tsc, Biome, 7 page tests and 13 skill-map server tests passed; probes confirmed Escape twice, shell headers and rank switching
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-05T14:21:00.6969242+05:00 — Task claimed.
- 2026-12-05T15:23:09.9375593+05:00 — Built the server gate (SKILL_MAP_KEY, signed __Host- cookie, RL_FORM), the gated data, find and skill text API, the skill-map.json generator output, and the ported page (D969, D970).,Opus review found no P1; fixed error logging, unlock body cap, derived cookie key, expiry cap, key field aria-invalid and the page error view.,Checks: generator --check, app and web tsc, Biome, skill-map server tests, page and router tests, generator tests. e2e not run.
- 2026-12-05T15:30:43.5225069+05:00 — Live ranking shows word points in the server order; a meaning-only skill says by meaning; a win with fewer word points says it won on meaning (owner chose word points).
- 2026-12-05T17:21:31.8146679+05:00 — Fixed the full map redraw on each pick: new node objects lacked measured, so React Flow hid every card and dropped every line; now the last size is passed back
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- A hidden page at `/app/skill-map` shows every skill, how skills link, the route test requests, and how skills_find ranks a request. It sits outside the signed-in shell and off the nav (D971).
- One shared access key (`SKILL_MAP_KEY`, 24 characters or more) unlocks it. `POST /api/skill-map/unlock` checks it in constant time, allows 10 tries a minute per IP (`RL_FORM`), and sets a 12 hour `__Host-` cookie signed with a key derived from the access key. No skill data leaves the Worker before unlock. Every reply is `no-store` and `noindex`.
- Gated reads: `/api/skill-map/data`, `/find` (the same word and meaning ranker as skills_find), `/skills/:name` (SKILL.md from R2).
- The skills generator writes `packages/core/src/skills/generated/skill-map.json` (links and route test requests). `skills:check` covers it.
- "Try a request" keeps the server's order and shows word points. A skill found by meaning alone says "by meaning".
- Adds `@xyflow/react` 12.8.2 to apps/web, loaded only with this page (D972).
- `sameSecret` moved to `@cmo/core/crypto` so the support webhooks and the skill map share it.
- Previews get `SKILL_MAP_KEY` from the `SKILL_MAP_KEY_E2E` repository secret.

## How to test
1. Set the repository secret `SKILL_MAP_KEY_E2E` (letters and digits, 24 or more).
2. Open `<preview>/app/skill-map`, enter a wrong key (error shows), then the right key.
3. Close the welcome window, type "weekly social posts" in Try a request, pick another ranked skill, open a skill's details.

Checks run locally: generator `--check`, app and web typecheck, Biome on changed files, skill-map server tests, page and router tests, generator tests. The e2e test (`tests/skill-map/`) has not run yet.

## Screenshots
None yet.

## Follow-ups
- Set `SKILL_MAP_KEY` on staging and production before sharing the link.

## Spec questions
- `.claude/rules/web.md` says every `/app/*` page needs sign-in and a nav entry. This page skips both on purpose (D971).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799058943&installation_model_id=444514&pr_number=629&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F629&variant=show_it_working&signature=ef84b1dd222e88119b51da2235beadb53a246ba8eb2208eb64ee92cdeffeddfd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/629?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
