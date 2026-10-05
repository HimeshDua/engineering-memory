# Portable Engineering Memory Design

**Status:** Approved in conversation; awaiting written-spec review

**Date:** 2026-08-12

## Purpose

Create one machine-local engineering-memory system that Himesh can use across many products, repositories, worktrees, employers, and AI coding agents without placing its records in project Git repositories.

The system must preserve the same low-effort workflow everywhere: agents detect the current project, check existing work, claim or resume the task, maintain one canonical record, reconcile pull-request state, and archive the record. Himesh should continue assigning work normally rather than manually maintaining Markdown.

## Core distinction

The portable system has three different kinds of information:

1. **Reusable engine:** scripts, schemas, templates, tests, and agent workflow. This belongs to Himesh and can move to any product or employer.
2. **Personal reusable learnings:** sanitized engineering principles that contain no employer-specific or project-specific information. These may travel with Himesh.
3. **Company project records:** task descriptions, root causes, affected files, branches, PRs, decisions, and verification evidence. These remain isolated under the company that produced them and are handled according to that company's policy.

The engine is portable. Company records are not automatically portable.

## Non-negotiable rules

The previously approved six rules apply to every registered project:

1. Each project has one external source of truth.
2. Each task has exactly one canonical Markdown record.
3. Agents manage records through the shared local CLI rather than editing lifecycle state manually.
4. Each project's `active-work.md` is generated from active records and is never manually maintained.
5. Before changing code, agents reconcile current work, inspect overlaps, and successfully claim or resume the task.
6. Records store meaningful engineering context, not command transcripts, complete conversations, or full diffs.

Additional portability rules:

- The engine contains no hardcoded company, repository, ticket prefix, user name, worktree path, or GitHub organization.
- Company data is never searched across company boundaries unless Himesh explicitly requests an administrative audit.
- Project records never enter the project's Git status, commits, pushes, or pull requests.
- A generalized personal learning must exclude company names, product names, repository names, paths, ticket IDs, PR links, code snippets, credentials, customer data, and confidential business behavior.
- Promoting a company learning into personal memory requires explicit approval; agents may propose the sanitized wording but may not copy it automatically.

## Filesystem architecture

```text
C:\Users\User\.engineering-memory\
├── engine\
│   ├── engineering-memory.ps1
│   ├── EngineeringMemory.psm1
│   ├── providers\
│   │   └── GitHubProvider.psm1
│   ├── templates\
│   │   ├── task.md
│   │   └── reusable-learning.md
│   └── tests\
├── config\
│   ├── settings.json
│   └── registry.json
├── companies\
│   ├── z360\
│   │   ├── company.json
│   │   └── projects\
│   │       └── zscribe-v2\
│   │           ├── project.json
│   │           ├── active-work.md
│   │           ├── active\
│   │           ├── completed\
│   │           └── closed\
│   └── future-company\
│       └── projects\
│           └── future-product\
├── personal\
│   └── reusable-learnings\
├── designs\
└── plans\
```

There is one installed engine and one registry. Task records remain separated by company and project. The root can be opened as one Obsidian vault, while the folder boundaries remain visible and searchable.

## Registry and project resolution

`registry.json` maps repository identities to project vaults. A project entry contains:

- Stable `companyId` and `projectId` slugs
- Display names
- Normalized Git remote identity
- Source-control provider name
- Optional local checkout aliases
- Optional ticket-ID pattern
- Project vault path
- Active/archived state

The normalized Git remote, not the current folder name, is the primary identity. This allows several clones and worktrees of the same repository to resolve to one project record set. Local path aliases are a fallback for repositories without a usable remote and must be explicitly registered.

When an agent starts inside a repository, the CLI:

1. Finds the Git root and common Git directory.
2. Normalizes the configured remote.
3. Looks up the matching registry entry.
4. Selects only that project's records and source-control provider.
5. Fails closed if no project or more than one project matches.

The agent must never guess the company or silently create a project while performing a coding task.

## Adding another product

Registration is a one-time administrative operation:

```powershell
engineering-memory register-project `
  -CompanyId 'future-company' `
  -ProjectId 'new-product' `
  -RepositoryPath 'C:\Projects\NewProduct' `
  -Provider 'github'
```

Registration validates the repository, detects its normalized remote, rejects duplicate identities, creates the isolated project vault, and records the provider. After registration, every agent uses the same check, claim, update, reconcile, and close flow without project-specific instructions.

Adding a second product at the same employer creates a second project beneath the same company. Changing employers creates a new company namespace. Neither operation requires copying or modifying the engine.

## Agent workflow

User-level Codex and Claude instructions point to one global workflow file. The workflow applies only when the current repository resolves through the registry.

For every coding task, the agent performs:

```text
Resolve repository
→ Load one project vault
→ Reconcile recorded PRs
→ Inspect active and historical records
→ Inspect Git worktrees and branches
→ Inspect live open PRs through the configured provider
→ Resume, adopt, distinguish, or claim
→ Modify code
→ Record meaningful milestones
→ Store exact PR metadata and description
→ Reconcile and archive
```

If the same work already exists, the agent resumes it or explains the overlap. If a PR predates the memory record, the agent adopts it only after verifying its live branch and repository. If the system cannot resolve the project or verify required state, it stops before modifying code.

## Task records

The record schema is universal. It does not require an `SDEV-` prefix or any particular provider.

Required structured metadata includes:

- Schema version
- Company and project IDs
- Canonical task ID
- Title and status
- Repository identity
- Branch and worktree
- Started, updated, and completed timestamps
- Provider-neutral change-request metadata
- Related task IDs
- Fix count
- Overlap or adoption decision when applicable

Readable Markdown sections include:

- Summary
- Problem
- Root cause
- Decisions
- Numbered fixes delivered
- Affected behavior and files
- Verification actually performed
- Progress and handoff
- Pull-request or change-request description

Provider-specific details stay inside a provider metadata object so adding GitLab or Bitbucket later does not require rewriting the overall task format.

## Source-control provider boundary

The engine uses a provider interface rather than calling `gh` throughout its core logic. The initial implementation supplies a GitHub adapter because ZScribeV2 uses GitHub.

The provider interface supports:

- Verify authentication
- List open change requests
- Get one change request by number or branch
- Normalize state to `draft`, `open`, `merged`, or `closed`
- Return URL, head branch, title, body, and relevant timestamps

Future GitLab, Bitbucket, Azure DevOps, or local-only adapters can implement the same interface. Other providers are not built initially; only the boundary is established now.

## Personal reusable learnings

Personal learnings are not a second task archive. They contain short, general lessons that remain useful without the original company context, such as:

> For anonymous upload flows, bind opaque storage identifiers to an active server-owned session before any storage read.

At task closure, an agent may propose one sanitized learning when the work produced a genuinely reusable principle. Himesh approves or rejects the proposed text. Approval creates one record under `personal\reusable-learnings`; rejection creates nothing.

The personal layer must not contain enough information to reconstruct the employer, product, ticket, customer, vulnerability, codebase, or business workflow from which the lesson came.

## Changing companies

Leaving a company does not require reinstalling the engine. The workflow is:

1. Stop active work and reconcile records.
2. Run an administrative company audit for unresolved active tasks.
3. Export, retain, archive, or delete that company namespace according to company policy.
4. Disable the company entry in the registry so agents no longer search it during normal work.
5. Keep only the reusable engine and separately approved sanitized personal learnings.
6. Register the new company's projects as they are assigned.

No previous company record is automatically copied into a new company namespace or exposed to an agent working on the new company's repository.

## Concurrency and persistence

All writes use one engine-level lock for registry changes and one project-level lock for task changes. Files are written through atomic replacement. A task claim is rechecked while holding the project lock so two local agents cannot simultaneously claim the same work.

Generated indexes are derived from canonical task files. If an index is missing or stale, the engine rebuilds it; the task files remain authoritative.

Schema versions are stored in registry, project, task, and learning records. Future schema changes use explicit migrations and retain backups until validation succeeds.

## Failure behavior

The engine fails closed when:

- The repository is not registered
- Registry resolution is ambiguous
- A canonical task is already claimed
- Possible overlap has not been reconciled
- A required provider cannot authenticate or return live state
- A record is malformed or its derived fix count is inconsistent
- A lock cannot be acquired
- An atomic write or migration fails

Failure means no coding authorization is issued and no existing record is partially rewritten. Read-only historical lookup may still work when provider access is unavailable, but the agent must label live status as unverified.

## Verification strategy

Focused tests use temporary roots and fake repositories/providers. They cover:

- Registration and unregistration
- Repository resolution across clones and worktrees
- Strict company/project isolation
- Generic task IDs and optional ticket patterns
- Atomic claims and collision handling
- Active and historical overlap detection
- Provider-neutral PR reconciliation using a mocked GitHub adapter
- Generated index recovery
- Idempotent Codex and Claude instruction installation
- Personal-learning sanitization checks and explicit approval
- Company offboarding without affecting engine or other companies
- Schema migration rollback

One final smoke test registers a disposable fake project, completes a fake task lifecycle, confirms isolation, and removes only that disposable data. ZScribeV2 project typechecking, builds, servers, and browser validation are unrelated and are not run.

## Scope boundaries

Initial implementation includes:

- One global engine
- Company/project registry
- Git repository resolution
- GitHub provider adapter
- Per-project task lifecycle
- Generated indexes
- User-level Codex and Claude workflow installation
- Personal-learning proposal and explicit approval
- Company/project disable and safe archival controls

Initial implementation excludes:

- Cloud synchronization
- Multi-machine or multi-user coordination
- A web application or database
- Non-GitHub provider implementations
- Background services
- Automated copying of company knowledge into personal memory
- Per-worktree memory files, symlinks, or junctions

## Superseded plan

The earlier file at `C:\Users\User\Programming\z360\.engineering\ZScribeV2\plans\2026-08-12-local-engineering-memory.md` is ZScribeV2-specific and must not be executed. After this design is approved in writing, a replacement implementation plan will be created under `C:\Users\User\.engineering-memory\plans` and the earlier plan will be marked superseded without moving anything into Git.
