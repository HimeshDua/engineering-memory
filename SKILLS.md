# Development skills

The skills I use most for development work. They are not copied here: each one installs from its own repository with the `skills` CLI, which keeps it up to date.

Install all of them for Claude Code and Codex:

```bash
npx skills add obra/superpowers -g -y -a claude-code -a codex -s '*'
npx skills add jakubkrehel/skills -g -y -a claude-code -a codex -s '*'
npx skills add jakubkrehel/oklch-skill -g -y -a claude-code -a codex -s '*'
npx skills add cursor/plugins -g -y -a codex -s poteto-mode -s poteto-help
npx skills add benjitaylor/skills -g -y -a claude-code -a codex -s stageshow
```

Do not use `--all` or `-a '*'`: they install for every AI tool and add about 20 unused folders to the home folder. Claude Code gets the two `poteto` skills from the `pstack` plugin, so that line is for Codex only.

Update them later with `npx skills update -g -y`.

## Superpowers (obra/superpowers)

The process skills: plan the work, then build, debug, review and finish it in steps. Source: <https://github.com/obra/superpowers>

| Skill | Use it when |
|---|---|
| `using-superpowers` | Starting any chat. It tells the agent to check for a skill first. |
| `brainstorming` | Before building anything new. Shapes the idea into a spec. |
| `writing-plans` | You have a spec and need a step-by-step plan. |
| `executing-plans` | You build the plan yourself in one session. |
| `subagent-driven-development` | Subagents build the plan, one task at a time, with a review after each. |
| `dispatching-parallel-agents` | Two or more tasks can run at the same time. |
| `using-git-worktrees` | Feature work needs its own isolated checkout. |
| `test-driven-development` | Writing a feature or fix: test first. |
| `systematic-debugging` | Any bug or failing test, before you guess a fix. |
| `requesting-code-review` | A task or feature is done and needs review. |
| `receiving-code-review` | Review feedback arrives. Check it before you act on it. |
| `verification-before-completion` | Before you say "done": run the checks and show the output. |
| `finishing-a-development-branch` | The work passes and is ready to merge or open as a PR. |
| `writing-skills` | Making or changing a skill. |

## Interface skills (Jakub Krehel)

UI review and polish, with exact values. Sources: <https://github.com/jakubkrehel/skills> and <https://github.com/jakubkrehel/oklch-skill>

| Skill | Use it when |
|---|---|
| `better-interface` | Reviewing a whole screen. Runs the `better-*` checks below and ranks the findings. |
| `better-accessibility` | Keyboard, focus, ARIA, forms and screen readers (WCAG 2.2). |
| `better-colors` | Palettes, color tokens and contrast. |
| `better-layout` | Grouping, alignment, responsive structure and RTL. |
| `better-motion` | Animations: duration, easing, enters and exits. |
| `better-typography` | Type scale, spacing, wrapping and truncation. |
| `better-ui` | Radius, shadows, optical alignment and icon states. |
| `better-writing` | Interface copy: labels, errors and empty states. |
| `interface-review` | Reviewing a branch or PR for interface regressions. |
| `build-design` | Building UI from a Figma file or design image. |
| `variant` | Trying several versions of a component and picking one. |
| `state-machine` | Seeing every state of a component on one throwaway page. |
| `break` | Stress testing a component with every scenario that reaches it. |
| `explain-interface` | Learning how a site, effect or animation was built. |
| `upskill` | Finding skills, hooks and automations a project needs, from past sessions. |
| `afk` | Letting the agent improve a project on a local branch while you are away. |
| `oklch-skill` | Converting colors to OKLCH, building palettes and checking gamut. |

## Working style (cursor/plugins)

Source: <https://github.com/cursor/plugins>

| Skill | Use it when |
|---|---|
| `poteto-mode` | You want short answers, deliberate subagents, simple code and verified work. |
| `poteto-help` | Setting up pstack or picking the right skill for a task. |

## Product demos (benjitaylor/skills)

Source: <https://github.com/benjitaylor/skills>

| Skill | Use it when |
|---|---|
| `stageshow` | You need a faux product UI: a still shot or an animated demo with a cursor. |
