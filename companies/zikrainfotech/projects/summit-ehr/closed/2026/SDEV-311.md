<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-ehr",
    "taskId":  "SDEV-311",
    "title":  "Make AI chat functional",
    "status":  "superseded",
    "repositoryKey":  "github.com/summit-ehr/summit-ehr",
    "branch":  "feat/ai-chat-functional",
    "worktree":  "\\\\wsl$\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\feat\\ai-chat-functional",
    "claimId":  "d985162e-0103-43d8-a7c2-f217c23e364f",
    "startedAt":  "2026-09-28T14:09:55.0496388+05:00",
    "updatedAt":  "2026-09-28T16:13:30.9729956+05:00",
    "completedAt":  "2026-09-28T16:13:30.9729956+05:00",
    "fixCount":  3,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "PR 82 is the retired feat/ai-chat branch superseded by PRs 109-119 on dev; PR 33 is a dependabot harness bump; PR 7 is foundation docs; SDEV-260 and the AI-CHAT records are closed history. None is this work.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "152",
                          "url":  "https://github.com/Summit-EHR/summit-ehr/pull/152",
                          "state":  "open",
                          "isDraft":  false,
                          "sourceBranch":  "feat/ai-chat-functional",
                          "title":  "feat(harness): reason at medium effort and plan record changes as a checklist",
                          "updatedAt":  "2026-09-28T11:09:05Z",
                          "mergedAt":  null,
                          "closedAt":  null
                      }
}
engineering-memory:metadata:end -->

# SDEV-311: Make AI chat functional

## Summary
<!-- engineering-memory:summary:start -->
Make the staff AI chat on dev fully functional. First item: let the Bedrock-backed Deep Agent harness use model reasoning (extended thinking).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The harness never reasons. llm.get_chat_model builds ChatBedrockConverse for us.anthropic.claude-sonnet-4-6 with temperature 0.2 and max_tokens 16000 and no thinking configuration, and no env var exists to switch it on.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
get_chat_model sent no reasoning setting. Staging runs openai.gpt-oss-120b-1:0 (infra/cdk/src/agent-services.ts, max tokens 2048), where langchain-aws reasoning_effort works; local .env runs Claude Sonnet 4.6, where that shorthand is ignored and a thinking budget is needed.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Work targets dev only. feat/ai-chat is retired: its split PRs 109-119 are merged into dev, and merging dev back into it gave 94 conflicts, so the merge was aborted and the branch left untouched.
- Proposed, not yet approved: enable thinking through additional_model_request_fields thinking type enabled with budget_tokens, driven by a new DEEP_AGENT_THINKING_BUDGET env var where 0 means off, and send no temperature while thinking is on because Claude rejects any value but 1.
- Options held for later: a per-run toggle via two model instances and a middleware reading run configurable (the API proxy already passes configurable through), or routing to the Opus reasoning tier.
- Replaced the thinking-budget proposal with one DEEP_AGENT_REASONING_EFFORT setting (low, medium, high; unset keeps the model default). Claude gets thinking enabled with a 2048/4096/8192 budget and no temperature; other models get reasoning_effort. A bad level or a budget not below DEEP_AGENT_MAX_TOKENS fails the boot.
- The chat task list never worked: deepagents 0.7.11 adds no write_todos tool, so the graph never kept todos for the composer checklist. Added langchain TodoListMiddleware first in the agent middleware, and a prompt rule that a record change is planned with write_todos as check with patient_search, change only if absent, search again to verify.
- User decided the agent uses openai.gpt-oss-120b-1:0, not Claude. Removed the Claude thinking-budget path: DEEP_AGENT_REASONING_EFFORT is validated as low, medium or high and passed to ChatBedrockConverse reasoning_effort. Local agents/harness/.env set to gpt-oss for all three tiers.
- Staging CDK gains DEEP_AGENT_REASONING_EFFORT medium and raises DEEP_AGENT_MAX_TOKENS from 2048 to 8192, because GPT-OSS reasoning counts against that ceiling. The worker startup probe keeps its own fixed 2048 cap in agent_runtime.py.
- User reverted the token raise: staging DEEP_AGENT_MAX_TOKENS stays 2048. Staging CDK only adds DEEP_AGENT_REASONING_EFFORT medium; test and docs updated to match, CDK agent test checked in a temporary copy without the pre-existing line 96 failure: 2 pass.
- User removed the reasoning setting: no DEEP_AGENT_REASONING_EFFORT; get_chat_model always passes reasoning_effort medium. Staging CDK, its test and .env.example are back to dev; docs say the harness always reasons at medium within the 2048 ceiling.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. llm.get_chat_model takes reasoning_effort from DEEP_AGENT_REASONING_EFFORT and maps it per model family; new tests/test_llm.py; setting documented in agents/harness/.env.example; local agents/harness/.env set to medium. Uncommitted.
2. agent.py adds TodoListMiddleware; prompts.py adds the plan-check-change-verify rule; tests test_agent_can_keep_a_task_list (write_todos tool and todos state) and test_a_record_change_is_planned_checked_and_verified. Uncommitted.
3. infra/cdk/src/agent-services.ts sets the two staging values; agent-services.test.ts asserts them; docs/agent-runtime.md explains the setting beside the staging model paragraph. Uncommitted.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- agents/harness/src/deep_agent/llm.py; agents/harness/.env.example; the harness service env in infra/cdk/src for staging; apps/web/src/app/(staff)/ai/_lib/transcript-pipeline.ts, which keeps only text blocks and would drop Bedrock reasoning_content blocks.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read origin/dev directly. Constructed ChatBedrockConverse with reasoning_effort low for both Claude 4.6 IDs in the harness venv: each warned not supported and produced no request fields. No Bedrock call made, no code edited, no tests run.
- All ten summit-ehr containers healthy from this worktree; agent-runtime image matches the fresh build; web container env shows the staging URLs; localhost:3000 returned 200 and staging /health returned 200. Sign-in and chat not yet tried in a browser.
- Harness: ruff check and ruff format --check clean, pytest 63 passed, graph loads, bad level fails the import. Converse params inspected: Claude medium sends thinking budget 4096 with no temperature, gpt-oss high sends reasoning_effort high. Local agent-runtime rebuilt, healthy, env shows medium. No live Bedrock call: no local AWS credentials.
- Both new tests failed before the change and pass after. Harness ruff check and format clean, pytest 65 passed, graph loads, bad-model boot gate still refuses. Rebuilt local agent-runtime exposes write_todos, patient_search and patient_add. Not verified with a live model: no local AWS credentials.
- Harness after the Claude removal: ruff clean, pytest 63 passed, graph loads, bad level fails import; local agent-runtime runs gpt-oss with reasoning_effort medium. CDK: agent-services.test.ts already fails on dev at line 96 (expects 0 SecretsManager secrets, finds 1), so the new assertions were checked in a temporary copy without that line: 2 pass. CDK tsc errors in services.ts exist on dev. CI does not run the CDK tests.
- Medium-only change: new test_llm tests failed first then passed; ruff clean; pytest 62 passed; graph loads; local agent-runtime sends reasoning_effort medium with gpt-oss. With no model env the Claude fallback logs a harmless reasoning_effort-ignored warning.
- At 2c785edd: make check cannot run from a git worktree (its isolated container cannot resolve the worktree .git link), so its steps were run directly: bun run lint exit 0 (131 warnings, no TypeScript changed vs dev), typecheck exit 0, test:unit 1464 tests 0 fail 16 skip, build exit 0. Harness ruff clean and pytest 62 passed. Staging CDK agent test 2/2 without the pre-existing dev line 96 failure.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-28T14:09:55.0496388+05:00 — Task claimed.
- 2026-09-28T14:10:48.1576321+05:00 — Investigation complete and the proposed llm.py edit shared with the user. Waiting for the go-ahead before creating branch feat/ai-chat-functional and its worktree.
- 2026-09-28T14:31:00.5603232+05:00 — Created worktree .worktrees/feat/ai-chat-functional on new branch feat/ai-chat-functional from origin/dev f6e45fe8, upstream unset. Stopped the navigation-journey stack with the user approval, ran make setup here, and recreated every container from this worktree. apps/web/.env.local points at staging (svc and api.staging) as feat/ai-chat did; the freshly seeded local values are kept in .env.local.before-staging.
- 2026-09-28T14:42:07.4259282+05:00 — Reasoning setting implemented in the worktree, not committed. Staging is unaffected until deployed with the variable set in CDK. The web transcript still drops Claude reasoning blocks; gpt-oss reasoning appears as reasoning tags the UI already renders.
- 2026-09-28T15:00:57.5845935+05:00 — Reasoning setting and task list both implemented on feat/ai-chat-functional, uncommitted. Open: live check on staging, raising the 2048 staging DEEP_AGENT_MAX_TOKENS, showing Claude reasoning blocks in the transcript.
- 2026-09-28T15:29:19.5000004+05:00 — Committed on feat/ai-chat-functional, not pushed: d73b9513 reasoning effort setting (llm.py, test_llm.py, .env.example, staging CDK medium with max tokens kept at 2048, docs) and 2adc75c0 task list (TodoListMiddleware, plan-check-change-verify prompt rule, tests). Harness ruff clean and pytest 63 passed before committing.
- 2026-09-28T15:49:18.4536849+05:00 — Committed 2c785edd on feat/ai-chat-functional, not pushed yet; PR 152 description still describes the removed setting and needs updating after the push.
- 2026-09-28T16:00:32.6509446+05:00 — Pushed 2c785edd; PR 152 now has three commits and its title and description describe the medium-only reasoning. gh pr edit fails on the Projects classic deprecation, so the PR was updated through the REST API.
- 2026-09-28T16:13:30.9729956+05:00 — Task closed as superseded: Opened under the wrong ticket. The work on feat/ai-chat-functional and PR 152 belongs to SDEV-323, Make AI chat list Todo before action.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
- The AI agent now always thinks at medium effort before it answers.
- The agent can write a to-do checklist again, so the chat shows its steps as it works.
- Before creating a patient, it checks whether they already exist, creates them only if not, then confirms it worked.

<!-- engineering-memory:change-description:end -->
