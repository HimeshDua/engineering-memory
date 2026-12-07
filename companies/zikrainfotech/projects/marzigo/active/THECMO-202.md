<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-202",
  "title": "Migrate Frontend Components with Base UI",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/thecmo-202-base-ui-migration",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-202-base-ui",
  "claimId": "00be6be8-6ddb-4151-9c20-87b1d990c7b6",
  "startedAt": "2026-12-07T19:53:43.4232919+05:00",
  "updatedAt": "2026-12-07T15:55:39Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No Base UI work exists. PR 633 is an onboarding audit tool. Historical hits are unrelated design tasks.",
  "changeRequest": {
    "provider": "github",
    "id": "642",
    "url": "https://github.com/marzigo/marzigo/pull/642",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "web/thecmo-202-base-ui-migration",
    "title": "THECMO-202: Migrate Frontend Components with Base UI",
    "updatedAt": "2026-12-07T15:55:39Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-202: Migrate Frontend Components with Base UI

## Summary
<!-- engineering-memory:summary:start -->
The app runs on Base UI instead of Radix with no visible change, and agents get the shadcn and design skills.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
packages/ui is built on Radix through shadcn (radix-ui 1.7.0). The ticket moves it to Base UI (@base-ui/react) with no visible change, and gives agents the shadcn and design skills.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Skill map dialog and sheet CSS read data-open again (entry motion and reduced motion).,Dialogs and sheets open focus like Radix: first non-link tabbable, prefilled text selected.,Tab stays inside an open menu.,Select collects item labels when no items prop is given.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc --noEmit clean in packages/ui, apps/web and tests.,Vitest: packages/ui 155 passed, apps/web 605 passed.,Biome clean on 89 changed files (1 warning already on main).,Not run: browser, e2e, pnpm check as a whole.
- Reviews: Claude reviewer and Codex Sol high, findings fixed or listed as follow-ups.,After fixes: Biome whole repo 0 errors (warnings already on main); turbo typecheck 20 of 20; tests tsc clean; vitest ui 156, web 605; turbo build 5 of 5.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T19:53:43.4232919+05:00 — Task claimed.
- 2026-12-07T19:54:58.1999194+05:00 — Installed the shadcn skill and the 16 jakubkrehel design skills in .agents/skills with Claude links, pinned in skills-lock.json; mapped them in packages/ui/DESIGN.md; Biome skips vendored skill folders (2 commits).,Inventoried Radix: 25 packages/ui files, 167 asChild uses in 67 files, 44 data-[state] classes in packages/ui, data-state reads in 5 e2e and several app files.
- 2026-12-07T20:11:20.5660125+05:00 — packages/ui primitives moved to @base-ui/react 1.9.0 by four Codex workers; class token audit shows only state selector renames.,App call sites (60 files) moved to render, onClick and Base UI attributes by three Codex workers; radix-ui removed (cmdk keeps its own Radix dialog).,Logged D977 (Base UI migration) and D978 (agent skills). Added oklch-skill and stageshow skills at pinned commits.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-202

## What changed
- **Radix to Base UI.** `packages/ui` now runs on `@base-ui/react` 1.9.0 instead of `radix-ui`, following shadcn's Base UI components (D977). The look stays the same: same classes, tokens, colors, slots and exports.
  - `asChild` becomes `render` (with `nativeButton={false}` when a link is rendered).
  - Dropdown items use `onClick` in place of `onSelect`.
  - State selectors follow Base UI attributes: `data-open`, `data-closed`, `data-checked`, `data-pressed`, `data-active`, `data-popup-open`, `data-panel-open`, `data-hidden`.
  - `ToggleGroup` keeps its `type="single"` or `"multiple"` API through an adapter, and `TabsTrigger` still writes `data-state="active"`, so callers and tests that read them keep working.
  - Dialogs and sheets open focus the way Radix did (first tabbable that is not a link, prefilled text selected). Tab stays inside an open menu. `Select` shows the chosen item's label without an `items` prop.
  - `radix-ui` is removed. `cmdk` still brings its own Radix dialog for the command menu.
- **App call sites.** 60 files in `apps/web`, `packages/ui` cmo and motion components, and 5 e2e tests moved to the new API. The skill map CSS reads `data-open` again.
- **Agent skills (D978).** `.agents/skills/` (with links in `.claude/skills/`) holds `shadcn`, the 16 `jakubkrehel/skills` skills, `oklch-skill` and `stageshow`, pinned in `skills-lock.json`. `packages/ui/DESIGN.md` maps each design job to a skill; `CLAUDE.md`, `AGENTS.md` and `.claude/rules/web.md` point to it. Biome skips the vendored skill folders. These are for agents working on the repo and never ship through the connector's `skills/`.

## How it was checked
- Two independent reviews: a Claude reviewer and Codex Sol (high). Real findings are fixed in `6b8b91062`.
- A class-by-class audit of every changed component and call site: the only differences are state selector renames, each checked against the installed Base UI package.
- Lint: Biome on the whole repo, 0 errors (the warnings were already on main).
- Typecheck: `turbo run typecheck` 20 of 20, and `tsc -p tests`.
- Unit tests: `packages/ui` 156 passed (1 new Select test), `apps/web` 605 passed.
- Build: `turbo run build` 5 of 5.
- Browser: a local stack on this branch, checked by hand (dialogs and sheets, Escape and outside click, focus return, the business switcher with Tab, key rename, skill map motion, menus inside sheets, light and dark). Nothing changed visibly.
- Not run locally: e2e. This change touches many screens, so the ready run should carry the `full-e2e` label.

## How to test
1. Open any dialog or sheet (a contact record, Settings key rename). Close it with Escape and with an outside click; focus returns to the button that opened it.
2. Open the business switcher and press Tab: the menu stays open.
3. Rename an API key: the old name is selected, so typing replaces it.
4. Open the skill map's "Four words to know" dialog and its side sheet: both animate in.
5. Compare a few screens with main in light and dark.

## Follow-ups
- `Checkbox` inside a native form: `form.reset()` does not reset an uncontrolled checkbox under Base UI. Every current checkbox is controlled.
- Modal `Popover`: Base UI traps focus only when a `Popover.Close` is rendered. No screen uses the shared Popover today.
- `cmdk` still depends on `@radix-ui/react-dialog`.

## Spec questions
- `plan/architecture/tech-stack.md` still lists Radix under shadcn/ui. Should the stack pin `@base-ui/react` 1.9.0 instead?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799250938&installation_model_id=444514&pr_number=642&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F642&variant=show_it_working&signature=fefb6133f0745483d7a08ce3a42413663c43fef40698e4c839ee05599b836273"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/642?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
