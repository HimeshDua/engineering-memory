# Portable Engineering Memory Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use `superpowers:subagent-driven-development` (recommended) or `superpowers:executing-plans` to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build one reusable, machine-local engineering-memory engine that works across products, repositories, worktrees, source-control providers, and employers while keeping every company's task records strictly isolated and outside Git.

**Architecture:** Install one PowerShell engine under `C:\Users\User\.engineering-memory\engine`, resolve repositories through a global registry, and store task records under isolated `companies\<company>\projects\<project>` vaults. Core task logic is provider-neutral; a `local` adapter serves projects with no live change-request source, a GitHub adapter supplies read-only live pull-request state, and the contract permits future GitLab, Bitbucket, or Azure DevOps adapters without changing task records. All records are stored locally on this machine; no provider is ever used to store documentation.

**Tech Stack:** Windows PowerShell 5.1 (all engine code written to also run unmodified on PowerShell 7+), Pester 3.4.0 (assertions kept to a portable subset so a future Pester 5 migration is mechanical), Markdown with embedded JSON metadata, Git CLI, GitHub CLI (`gh`, required only for `github`-provider projects), and optional Obsidian viewing.

**Source design:** `C:\Users\User\.engineering-memory\designs\2026-08-12-portable-engineering-memory-design.md`

## Global Constraints

- Rule 1: Each registered project has one external source of truth.
- Rule 2: Each task has exactly one canonical Markdown record.
- Rule 3: Agents manage records through the shared local CLI rather than editing lifecycle state manually.
- Rule 4: Each project's `active-work.md` is generated from active records and is never manually maintained.
- Rule 5: Before changing code, agents reconcile current work, inspect overlaps, and successfully claim or resume the task.
- Rule 6: Records store meaningful engineering context, not command transcripts, complete conversations, or full diffs.
- The engine contains no hardcoded company, repository, ticket prefix, user name, worktree path, or GitHub organization.
- Company data is never searched across company boundaries during normal repository work.
- Company task records never enter project Git status, commits, pushes, or pull requests.
- The reusable engine and separately approved sanitized personal learnings may travel between employers; company project records may not be copied automatically.
- Promoting a company learning into personal memory always requires explicit approval.
- Do not create or modify any file inside ZScribeV2 or another product repository while implementing this system.
- Never stage, commit, or push this system's files into any product repository, and never open a pull request for it. `Initialize-EngineeringMemory` runs one `git init` in the memory root (with a `.gitignore` for `state/`, `backups/`, and `exports/`) so the vault can be versioned, but all commits and any pushes are manual user actions; the engine itself never commits, fetches, pushes, or configures a remote.
- Git inspection is read-only: use `git ls-remote` for current remote heads and never fetch, checkout, merge, rebase, reset, clean, or modify refs, the index, or worktree state.
- Preserve unrelated content in `C:\Users\User\.codex\AGENTS.md` and `C:\Users\User\.claude\CLAUDE.md`.
- Do not install dependencies. Use the installed Windows PowerShell 5.1, Pester 3.4.0, Git, and `gh`.
- Engine code must not rely on behavior unique to Windows PowerShell 5.1. Anything that breaks or behaves differently on PowerShell 7+ (native stderr stream wrapping, default encodings, removed APIs, `??`/`?:` absence) is avoided or worked around explicitly, so a future cross-platform move is a test-framework port, not a rewrite.
- All registry mutations use one registry lock; all task mutations use the resolved project's lock.
- A public operation acquires each required lock at most once. Compound operations call private unlocked helpers.
- Persist canonical content with atomic same-directory replacement. A failed validation, lock, provider, or canonical write leaves existing records unchanged; a derived-index write failure is reported as repairable because canonical task files remain authoritative.
- Live change-request state comes from the configured provider. Never infer a merge from a branch name or stale Markdown.
- The initial implementation ships two providers: `github` (read-only live pull-request state) and `local` (no live change-request source). Provider-specific calls stay outside core record and lifecycle logic.
- Live evidence is optional but never fabricated: for `local`-provider projects, or when the caller passes an explicit `-SkipProvider`, provider and remote-head queries are skipped and the result carries a visible `live-evidence-skipped` warning instead of an environment failure. Without a skip, an unavailable provider still fails closed.
- Destructive company deletion is excluded. Initial offboarding supports audit, export, archive, and disable operations only.

---

## Implementation Phases

Tasks execute in numeric order, but the plan has one deliberate pause so the record format is validated by real use before the larger engine is built on top of it.

- **Phase 1 (Tasks 1-5):** durable local records, registration, claims, semantic updates, resume, close, and the generated index. Everything in Phase 1 works fully offline with no provider and no `gh`.
- **Phase 1 checkpoint:** stop after Task 5 and activate minimally through the module (the CLI does not exist yet):

  ```powershell
  Import-Module "$env:USERPROFILE\.engineering-memory\engine\EngineeringMemory.psm1" -Force
  Initialize-EngineeringMemory
  Register-EngineeringCompany -CompanyId 'z360' -DisplayName 'Z360'
  Register-EngineeringProject -CompanyId 'z360' -ProjectId 'zscribe-v2' -DisplayName 'ZScribeV2' `
      -RepositoryPath 'C:\Users\User\Programming\z360\ZScribeV2' -Provider 'github'
  ```

  Use claims, semantic updates, and closes on real work for at least a few days before continuing. Record-schema changes discovered during the checkpoint are cheap; after Phase 2 they require migrations. Task 13 Step 5 treats this early registration as idempotent success.
- **Phase 2 (Tasks 6-13):** providers, overlap detection, reconciliation, learnings, lifecycle, instructions, the CLI, and full activation. Continue only after the checkpoint has produced no pending record-schema changes.

At the Phase 1 checkpoint, also move this plan file and the source design under the memory root (`plans\` and `designs\`) and continue tracking checkboxes and Execution Notes there, so every long-term artifact lives beneath the one versioned root and can never sit inside a product repository by accident.

## Exact Installation Root

Resolve the default root at runtime with:

```powershell
Join-Path $env:USERPROFILE '.engineering-memory'
```

The expected path on this machine is `C:\Users\User\.engineering-memory`. Tests may pass a temporary `-MemoryRoot`; production commands use the default or `ENGINEERING_MEMORY_ROOT` when explicitly configured.

## Locked File Map

All paths below are relative to `C:\Users\User\.engineering-memory` unless absolute.

| Path | Single responsibility |
|---|---|
| `engine\engineering-memory.ps1` | Thin CLI parameter contract, command dispatch, stable output, and process exit code. |
| `engine\EngineeringMemory.psm1` | Dot-source implementation units and export the supported public API. |
| `engine\lib\Core.ps1` | Root resolution, slugs, timestamps, native commands, locks, and atomic text persistence. |
| `engine\lib\Registry.ps1` | Global initialization, one-time vault `git init`, company/project registration, ignored repositories, registry validation, and repository-to-project resolution. |
| `engine\lib\Records.ps1` | Task template rendering, parsing, validation, controlled updates, claims, resume, close, and generated active index. |
| `engine\lib\GitContext.ps1` | Git-root, remote, worktree, branch, and repository-key discovery. |
| `engine\lib\Providers.ps1` | Provider contract validation and provider-neutral invocation. |
| `engine\providers\GitHubProvider.ps1` | `gh` authentication, open-PR listing, and normalized PR lookup. |
| `engine\providers\LocalProvider.ps1` | Null adapter for projects with no live change-request source. |
| `engine\lib\Overlap.ps1` | Combine active/history records, worktrees, branches, and live change requests into deterministic overlap evidence. |
| `engine\lib\Reconciliation.ps1` | Bind/adopt change requests, refresh state, archive merged tasks, and flag closed-unmerged work. |
| `engine\lib\Learnings.ps1` | Create isolated learning proposals, enforce sanitization, and approve portable personal learnings. |
| `engine\lib\Lifecycle.ps1` | Inventory, project archive/disable, company offboarding/export, and transactional schema migrations. |
| `engine\lib\Instructions.ps1` | Idempotently install one managed workflow block for Codex and Claude. |
| `engine\templates\task.md` | Universal task record with metadata and controlled Markdown sections. |
| `engine\templates\learning-proposal.md` | Company-isolated reusable-learning proposal. |
| `engine\templates\reusable-learning.md` | Sanitized personal learning record. |
| `engine\agent-workflow.md` | Tool-neutral mandatory workflow loaded by local coding agents. |
| `engine\tests\Core.Tests.ps1` | Root, slug, atomic write, native command, and lock tests. |
| `engine\tests\Registry.Tests.ps1` | Company/project registration, isolation, and repository-resolution tests. |
| `engine\tests\Records.Tests.ps1` | Task parsing, validation, claim, update, fix count, index, resume, and close tests. |
| `engine\tests\GitContext.Tests.ps1` | Remote normalization, clone/worktree equivalence, branch, and worktree parsing tests. |
| `engine\tests\Providers.Tests.ps1` | Provider contract and mocked GitHub adapter tests. |
| `engine\tests\Overlap.Tests.ps1` | Exact, possible, historical, worktree, branch, and live-PR overlap tests. |
| `engine\tests\Reconciliation.Tests.ps1` | PR adoption, open/merged/closed transitions, idempotence, and provider-failure tests. |
| `engine\tests\Learnings.Tests.ps1` | Proposal isolation, sanitization rejection, approval, and portable-output tests. |
| `engine\tests\Lifecycle.Tests.ps1` | Inventory, archive, offboarding, export, migration, backup, and rollback tests. |
| `engine\tests\Instructions.Tests.ps1` | Managed-block preservation and idempotence tests. |
| `engine\tests\Cli.Tests.ps1` | Child-process CLI commands, exit codes, and result-line tests. |
| `engine\tests\EndToEnd.Tests.ps1` | Disposable two-company, multi-project lifecycle verification. |
| `config\settings.json` | Engine-level schema, defaults, lock timeout, and safety settings. |
| `config\registry.json` | Registered companies and projects, provider mapping, repository identities, and archive state. |
| `state\registry.lock` | Stable file used only for the exclusive registry-lock handle. |
| `companies\<companyId>\company.json` | Company display metadata and lifecycle state. |
| `companies\<companyId>\projects\<projectId>\project.json` | Project identity, provider, repository key, aliases, and optional ticket pattern. |
| `companies\<companyId>\projects\<projectId>\active\<TASK-ID>.md` | Only live canonical record for one task. |
| `companies\<companyId>\projects\<projectId>\completed\<YEAR>\<TASK-ID>.md` | Canonical merged/completed record. |
| `companies\<companyId>\projects\<projectId>\closed\<YEAR>\<TASK-ID>.md` | Canonical cancelled/superseded record. |
| `companies\<companyId>\projects\<projectId>\learning-proposals\<ID>.md` | Company-isolated proposal awaiting explicit approval. |
| `companies\<companyId>\projects\<projectId>\active-work.md` | Generated project-only active summary. |
| `companies\<companyId>\projects\<projectId>\state\write.lock` | Stable project write-lock file. |
| `personal\reusable-learnings\<ID>.md` | Approved, sanitized, employer-independent engineering principle. |
| `backups\<timestamp>\` | Transactional pre-migration copies retained until validation succeeds. |
| `exports\<companyId>-<timestamp>.zip` | Optional offboarding export created only on explicit command. |

Do not create `.obsidian` configuration. Obsidian can open the root without making editor settings part of the engine.

## Locked Engine Configuration

`config\settings.json` starts as:

```json
{
  "schemaVersion": 1,
  "defaultRemote": "origin",
  "lockTimeoutSeconds": 10,
  "queryRemoteHeadsBeforeCheck": true,
  "personalLearningRequiresApproval": true,
  "activeStatuses": ["in_progress", "change_open", "needs_review"],
  "terminalStatuses": ["completed", "cancelled", "superseded"],
  "supportedProviders": ["github", "local"]
}
```

`config\registry.json` starts as:

```json
{
  "schemaVersion": 1,
  "companies": [],
  "projects": [],
  "ignoredRepositories": []
}
```

Company registry entries use:

```json
{
  "companyId": "z360",
  "displayName": "Z360",
  "status": "active",
  "createdAt": "2026-08-12T18:00:00+05:00",
  "updatedAt": "2026-08-12T18:00:00+05:00"
}
```

Project registry entries use:

```json
{
  "companyId": "z360",
  "projectId": "zscribe-v2",
  "displayName": "ZScribeV2",
  "status": "active",
  "provider": "github",
  "remoteName": "origin",
  "repositoryKey": "github.com/ansarullahanasz360/zscribev2",
  "localAliases": ["C:\\Users\\User\\Programming\\z360\\ZScribeV2"],
  "taskIdPattern": null,
  "vaultRelativePath": "companies/z360/projects/zscribe-v2",
  "createdAt": "2026-08-12T18:00:00+05:00",
  "updatedAt": "2026-08-12T18:00:00+05:00"
}
```

`ignoredRepositories` entries are normalized repository keys, or absolute local paths for repositories without a usable remote. An ignored repository resolves to a distinct ignored outcome, is never auto-registered, and is never asked about again.

The registry never stores credentials, access tokens, PR bodies, task details, or source code.

## Locked Task Metadata

Each task record embeds this JSON object inside controlled HTML comment markers:

```json
{
  "schemaVersion": 1,
  "companyId": "z360",
  "projectId": "zscribe-v2",
  "taskId": "SDEV-123",
  "title": "Patient portal stale data",
  "status": "in_progress",
  "repositoryKey": "github.com/ansarullahanasz360/zscribev2",
  "branch": "fix/sdev-123-patient-portal-stale-data",
  "worktree": "C:\\Worktrees\\sdev-123",
  "claimId": "8e91cf62-b37c-4c3f-b90d-d03f581f0eab",
  "startedAt": "2026-08-12T18:00:00+05:00",
  "updatedAt": "2026-08-12T18:00:00+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": null,
  "changeRequest": null
}
```

`changeRequest`, when present, has this provider-neutral shape:

```json
{
  "provider": "github",
  "id": "381",
  "url": "https://github.com/example/example/pull/381",
  "state": "open",
  "isDraft": false,
  "sourceBranch": "fix/sdev-123-patient-portal-stale-data",
  "title": "fix: prevent stale portal data",
  "updatedAt": "2026-08-12T18:15:00Z",
  "mergedAt": null,
  "closedAt": null
}
```

## Locked Markdown Sections

Every task template contains exactly one controlled marker pair for:

- `metadata`
- `summary`
- `problem`
- `root-cause`
- `decisions`
- `fixes`
- `affected`
- `verification`
- `progress`
- `change-description`

`fixCount` always equals the number of numbered entries inside `fixes`. Agents may add meaningful prose only through the CLI operations defined below. An "exact" provider body means identical Unicode text after newline normalization to CRLF, with no summarization or Markdown rewriting.

## Locked Public API

`EngineeringMemory.psm1` exports only these functions:

```text
Get-EngineeringMemoryRoot
Initialize-EngineeringMemory
Get-EngineeringMemorySettings
Get-EngineeringMemoryRegistry
Register-EngineeringCompany
Register-EngineeringProject
Resolve-EngineeringProject
Add-EngineeringIgnoredRepository
Get-GitRepositoryContext
Get-ProviderAdapter
Find-EngineeringOverlap
New-EngineeringTaskClaim
Resume-EngineeringTask
Get-EngineeringTasks
Set-EngineeringTaskSection
Add-EngineeringTaskItem
Set-EngineeringChangeRequest
Invoke-EngineeringReconciliation
Close-EngineeringTask
Write-EngineeringActiveIndex
New-EngineeringLearningProposal
Approve-EngineeringLearning
Get-EngineeringInventory
Disable-EngineeringProject
Invoke-EngineeringCompanyOffboarding
Invoke-EngineeringStoreMigration
Install-EngineeringMemoryInstructions
Test-EngineeringMemoryHealth
```

Private helpers remain in the dot-sourced `lib` and provider files.

## Locked CLI Commands and Exit Codes

The CLI accepts these command names:

```text
init
register-company
register-project
resolve-project
ignore-repository
doctor
inventory
check
claim
resume
set
append
set-change
reconcile
close
list
rebuild-index
propose-learning
approve-learning
archive-project
offboard-company
migrate
install-instructions
```

Exit codes are stable:

| Code | Meaning |
|---|---|
| `0` | Success; for `check`, no blocking overlap. |
| `2` | Exact active conflict, reused historical task ID, or exact live change-request conflict. |
| `3` | Possible overlap needs reconciliation. |
| `4` | Git, provider, authentication, or read-only remote query unavailable. |
| `5` | Validation, lock, atomic persistence, export, or migration failure. |
| `6` | Repository is unregistered or project resolution is ambiguous. |
| `7` | Explicit human approval is required. |

Every command ends with one parseable result line:

```text
ENGINEERING_MEMORY_RESULT command=claim status=ok company=z360 project=zscribe-v2 task=SDEV-123 exit=0
```

Failures use `status=blocked`, the actual exit code, and a concise reason without printing credentials, PR bodies, task bodies, or source code.

---
### Task 1: Build the engine foundation and deterministic local store

**Files:**
- Create: `C:\Users\User\.engineering-memory\config\settings.json`
- Create: `C:\Users\User\.engineering-memory\config\registry.json`
- Create: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`
- Create: `C:\Users\User\.engineering-memory\engine\lib\Core.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\templates\task.md`
- Create: `C:\Users\User\.engineering-memory\engine\templates\learning-proposal.md`
- Create: `C:\Users\User\.engineering-memory\engine\templates\reusable-learning.md`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Core.Tests.ps1`

**Interfaces:**
- Consumes: `$env:USERPROFILE` and optional `$env:ENGINEERING_MEMORY_ROOT`.
- Produces:
  - `Get-EngineeringMemoryRoot([string] $OverrideRoot = $null) -> string`
  - Private `ConvertTo-EngineeringSlug([string] $Value) -> string`
  - Private `Get-EngineeringTimestamp() -> string`
  - Private `Write-EngineeringTextAtomic([string] $Path, [string] $Content) -> void`
  - Private `Invoke-WithEngineeringLock([string] $LockPath, [scriptblock] $Action, [int] $TimeoutSeconds) -> object`
  - Private `Invoke-EngineeringNativeCommand([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables = @{}) -> PSCustomObject`

- [ ] **Step 1: Write failing foundation tests**

Create `engine\tests\Core.Tests.ps1`:

```powershell
$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'
$corePath = Join-Path $engineRoot 'lib\Core.ps1'

Describe 'Engineering memory foundation' {
    BeforeAll {
        Import-Module $modulePath -Force
        . $corePath
    }

    It 'uses an explicit root before environment or profile defaults' {
        Get-EngineeringMemoryRoot -OverrideRoot 'C:\memory-test' | Should Be 'C:\memory-test'
    }

    It 'creates stable lower-case slugs' {
        ConvertTo-EngineeringSlug -Value 'Future Company Platform' | Should Be 'future-company-platform'
    }

    It 'rejects a slug with no letters or numbers' {
        { ConvertTo-EngineeringSlug -Value '---' } | Should Throw
    }

    It 'atomically replaces UTF-8 text without a byte-order mark' {
        $root = Join-Path $env:TEMP ('engineering-core-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        try {
            $path = Join-Path $root 'value.md'
            Write-EngineeringTextAtomic -Path $path -Content 'first'
            Write-EngineeringTextAtomic -Path $path -Content 'second'
            [System.IO.File]::ReadAllText($path) | Should Be 'second'
            ([System.IO.File]::ReadAllBytes($path)[0]) | Should Not Be 239
        } finally {
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'executes an action under one exclusive lock' {
        $root = Join-Path $env:TEMP ('engineering-lock-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        try {
            $result = Invoke-WithEngineeringLock -LockPath (Join-Path $root 'write.lock') -TimeoutSeconds 1 -Action { 'locked' }
            $result | Should Be 'locked'
        } finally {
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'times out without running the action when another writer owns the lock' {
        $root = Join-Path $env:TEMP ('engineering-lock-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        $lockPath = Join-Path $root 'write.lock'
        $owner = [System.IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
        try {
            $state = [pscustomobject]@{ Entered = $false }
            { Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds 1 -Action { $state.Entered = $true } } | Should Throw
            $state.Entered | Should Be $false
        } finally {
            $owner.Dispose()
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'captures native stdout, stderr, and exit code without throwing' {
        $result = Invoke-EngineeringNativeCommand -File 'cmd.exe' -Arguments @('/c', 'echo out& echo err 1>&2& exit 3') -WorkingDirectory $env:TEMP
        $result.ExitCode | Should Be 3
        $result.StdOut | Should Match 'out'
        $result.StdErr | Should Match 'err'
    }
}
```

- [ ] **Step 2: Run the test and verify it fails for missing engine files**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Core.Tests.ps1'
```

Expected: failure because `EngineeringMemory.psm1` and `lib\Core.ps1` do not exist.

- [ ] **Step 3: Create the fixed engine settings and empty registry**

Create `config\settings.json` and `config\registry.json` with the exact JSON from **Locked Engine Configuration**. Use UTF-8 without a byte-order mark.

- [ ] **Step 4: Implement the core helpers**

Create `engine\lib\Core.ps1`:

```powershell
Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

function Get-EngineeringMemoryRoot {
    [CmdletBinding()]
    param([string] $OverrideRoot)

    $candidate = $OverrideRoot
    if ([string]::IsNullOrWhiteSpace($candidate)) {
        $candidate = $env:ENGINEERING_MEMORY_ROOT
    }
    if ([string]::IsNullOrWhiteSpace($candidate)) {
        $candidate = Join-Path $env:USERPROFILE '.engineering-memory'
    }
    return [System.IO.Path]::GetFullPath($candidate)
}

function ConvertTo-EngineeringSlug {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][string] $Value)

    $slug = $Value.Trim().ToLowerInvariant() -replace '[^a-z0-9]+', '-'
    $slug = $slug.Trim('-')
    if ($slug.Length -lt 2 -or $slug.Length -gt 64) {
        throw "Slug must contain 2-64 letters or numbers after normalization: '$Value'."
    }
    return $slug
}

function Get-EngineeringTimestamp {
    return [DateTimeOffset]::Now.ToString('o')
}

function Write-EngineeringTextAtomic {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Content
    )

    $fullPath = [System.IO.Path]::GetFullPath($Path)
    $parent = Split-Path -Parent $fullPath
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $temporary = Join-Path $parent ('.' + [System.IO.Path]::GetFileName($fullPath) + '.' + [guid]::NewGuid().ToString('N') + '.tmp')
    $encoding = New-Object System.Text.UTF8Encoding($false)
    try {
        [System.IO.File]::WriteAllText($temporary, $Content, $encoding)
        if (Test-Path -LiteralPath $fullPath -PathType Leaf) {
            [System.IO.File]::Replace($temporary, $fullPath, $null)
        } else {
            [System.IO.File]::Move($temporary, $fullPath)
        }
    } finally {
        if (Test-Path -LiteralPath $temporary) {
            Remove-Item -LiteralPath $temporary -Force
        }
    }
}

function Invoke-WithEngineeringLock {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $LockPath,
        [Parameter(Mandatory = $true)][scriptblock] $Action,
        [int] $TimeoutSeconds = 10
    )

    $parent = Split-Path -Parent $LockPath
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $deadline = [DateTime]::UtcNow.AddSeconds($TimeoutSeconds)
    $stream = $null
    while ($null -eq $stream -and [DateTime]::UtcNow -lt $deadline) {
        try {
            $stream = [System.IO.File]::Open($LockPath, 'OpenOrCreate', 'ReadWrite', 'None')
        } catch [System.IO.IOException] {
            Start-Sleep -Milliseconds 100
        }
    }
    if ($null -eq $stream) {
        throw "Timed out acquiring engineering-memory lock: $LockPath"
    }
    try {
        return (& $Action)
    } finally {
        $stream.Dispose()
    }
}

function ConvertTo-EngineeringProcessArgument {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string] $Value)

    if ($Value -ne '' -and $Value -notmatch '[\s"]') {
        return $Value
    }
    $escaped = $Value -replace '(\\*)"', '$1$1\"'
    $escaped = $escaped -replace '(\\+)$', '$1$1'
    return '"' + $escaped + '"'
}

function Invoke-EngineeringNativeCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $File,
        [string[]] $Arguments = @(),
        [Parameter(Mandatory = $true)][string] $WorkingDirectory,
        [hashtable] $EnvironmentVariables = @{}
    )

    # PowerShell 5.1 wraps native stderr in NativeCommandError records when it is
    # redirected with 2>, which terminates under ErrorActionPreference Stop even
    # when the exe exits 0. Git and gh write progress to stderr routinely, so
    # this helper bypasses the PowerShell stream machinery entirely.
    $startInfo = New-Object System.Diagnostics.ProcessStartInfo
    $startInfo.FileName = $File
    $startInfo.WorkingDirectory = $WorkingDirectory
    $startInfo.UseShellExecute = $false
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true
    $startInfo.CreateNoWindow = $true
    $startInfo.Arguments = (($Arguments | ForEach-Object { ConvertTo-EngineeringProcessArgument -Value $_ }) -join ' ')
    foreach ($name in $EnvironmentVariables.Keys) {
        $startInfo.EnvironmentVariables[$name] = [string] $EnvironmentVariables[$name]
    }

    $process = [System.Diagnostics.Process]::Start($startInfo)
    try {
        # Read stderr asynchronously while draining stdout synchronously so a
        # full stderr pipe buffer can never deadlock a large stdout payload.
        $stdErrTask = $process.StandardError.ReadToEndAsync()
        $stdOut = $process.StandardOutput.ReadToEnd()
        $stdErr = $stdErrTask.Result
        $process.WaitForExit()
        return [pscustomobject]@{
            ExitCode = $process.ExitCode
            StdOut = $stdOut
            StdErr = $stdErr
        }
    } finally {
        $process.Dispose()
    }
}
```

- [ ] **Step 5: Create the module loader**

Create `engine\EngineeringMemory.psm1`:

```powershell
Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$implementationFiles = @(
    'lib\Core.ps1'
)
foreach ($relativePath in $implementationFiles) {
    . (Join-Path $PSScriptRoot $relativePath)
}

Export-ModuleMember -Function Get-EngineeringMemoryRoot
```

- [ ] **Step 6: Create universal templates**

Create `engine\templates\task.md` with exact tokens `{{METADATA_JSON}}`, `{{TASK_ID}}`, `{{TITLE}}`, and `{{STARTED_AT}}`, plus every marker from **Locked Markdown Sections**. Initial text is `Not recorded yet.` for scalar sections, `- None recorded.` for non-fix lists, `No fixes recorded yet.` for fixes, and `- {{STARTED_AT}} — Task claimed.` for progress.

Create `learning-proposal.md` with controlled metadata, `Principle`, `Why it generalizes`, and `Sanitization review` sections. Create `reusable-learning.md` with metadata, `Principle`, `When to apply`, and `Trade-offs` sections. Neither portable template contains a source-company field.

- [ ] **Step 7: Run the focused foundation tests**

Run the Task 1 `Invoke-Pester` command.

Expected: 7 tests pass and 0 fail.

- [ ] **Step 8: Record a non-Git checkpoint**

Append to this plan's final `Execution Notes`: `Task 1 complete: engine root, safe persistence primitives, configuration, and universal templates verified.` Do not run Git against the engine root yet; vault versioning is initialized in Task 3.

---

### Task 2: Implement provider-independent Git repository discovery

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\GitContext.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\GitContext.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: `Invoke-EngineeringNativeCommand` from Task 1.
- Produces:
  - `Get-GitRepositoryContext([string] $RepositoryPath, [string] $RemoteName = 'origin', [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - Private `ConvertTo-EngineeringRepositoryKey([string] $RemoteUrl) -> string`
  - Private `ConvertFrom-EngineeringWorktreePorcelain([string] $Text) -> PSCustomObject[]`
  - Private `Get-EngineeringRemoteHeads([PSCustomObject] $Context, [scriptblock] $CommandInvoker = $null) -> string[]`

- [ ] **Step 1: Write failing remote and worktree tests**

Create `engine\tests\GitContext.Tests.ps1` and dot-source `Core.ps1` plus the new `GitContext.ps1`. Assert all of these remote forms normalize to `github.com/example/product`:

```text
git@github.com:Example/Product.git
ssh://git@github.com/Example/Product.git
https://github.com/Example/Product.git
https://github.com/Example/Product/
```

Use an injected invoker that returns deterministic results for:

```text
git rev-parse --show-toplevel
git rev-parse --git-common-dir
git branch --show-current
git remote get-url origin
git worktree list --porcelain
git for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin
git ls-remote --heads origin
```

Assert that a base checkout and a linked worktree return the same `RepositoryKey` and `GitCommonDirectory`, while retaining their own `CurrentWorktree` and `CurrentBranch`. Add failures for a non-Git folder, missing remote, and detached HEAD.

- [ ] **Step 2: Run the Git-context test and confirm missing-function failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\GitContext.Tests.ps1'
```

Expected: failure because repository normalization and discovery are not implemented.

- [ ] **Step 3: Implement repository-key normalization**

`ConvertTo-EngineeringRepositoryKey` must:

1. Trim whitespace, trailing slash, and one trailing `.git`.
2. Parse SCP-like SSH syntax with `^(?:[^@]+@)?(?<host>[^:]+):(?<path>.+)$`.
3. Parse URI syntax with `[Uri]` for `ssh`, `http`, and `https`.
4. Return lowercase `<host>/<path>` with forward slashes.
5. Throw when host or repository path cannot be determined.

Do not special-case GitHub domains or organization names.

- [ ] **Step 4: Implement porcelain worktree parsing**

`ConvertFrom-EngineeringWorktreePorcelain` splits blank-line records, reads `worktree`, `HEAD`, `branch`, `detached`, and `prunable` fields, strips only `refs/heads/` from branch names, and returns absolute worktree paths without touching the filesystem.

- [ ] **Step 5: Implement Git discovery with dependency injection**

`Get-GitRepositoryContext` invokes the first six commands listed in Step 1 through the supplied invoker or `Invoke-EngineeringNativeCommand`. It throws with the failed command and stderr on a nonzero exit. It returns:

```powershell
[pscustomobject]@{
    RepositoryRoot = 'C:\Projects\Product'
    GitCommonDirectory = 'C:\Projects\Product\.git'
    CurrentWorktree = 'C:\Projects\Product'
    CurrentBranch = 'feature/example'
    RemoteName = 'origin'
    RemoteUrl = 'git@github.com:Example/Product.git'
    RepositoryKey = 'github.com/example/product'
    Worktrees = @()
    Branches = @()
}
```

Reject a blank branch as detached HEAD for claim/resume use. Read-only inventory may catch that exception and report the detached state.

- [ ] **Step 6: Implement read-only live remote-head discovery**

`Get-EngineeringRemoteHeads` executes `git ls-remote --heads <RemoteName>` from `CurrentWorktree` while passing `GIT_TERMINAL_PROMPT = '0'` through the native-command helper's per-process `-EnvironmentVariables`, leaving the parent process environment untouched. A nonzero exit throws environment failure before overlap checks. Ignore blank lines; require every other line to match `^[0-9a-fA-F]+\s+refs/heads/(?<branch>.+)$`; return unique branch names sorted ordinally. This command reads the remote without updating local refs, the index, HEAD, or worktree files.

- [ ] **Step 7: Add `GitContext.ps1` to the module loader and export discovery**

Append `lib\GitContext.ps1` after `lib\Core.ps1` and export `Get-GitRepositoryContext` alongside `Get-EngineeringMemoryRoot`.

- [ ] **Step 8: Run focused Git-context tests**

Expected: all remote forms, worktree parsing, branch parsing, and failure tests pass.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 2 complete: provider-independent repository, clone, branch, and worktree discovery verified.`

---

### Task 3: Implement company/project registration and strict project resolution

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Registry.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Registry.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: root, locks, atomic persistence, timestamps, slugs, and Git context from Tasks 1-2.
- Produces:
  - `Initialize-EngineeringMemory([string] $MemoryRoot = $null) -> PSCustomObject`
  - `Get-EngineeringMemorySettings([string] $MemoryRoot = $null) -> PSCustomObject`
  - `Get-EngineeringMemoryRegistry([string] $MemoryRoot = $null) -> PSCustomObject`
  - `Register-EngineeringCompany([string] $CompanyId, [string] $DisplayName, [string] $MemoryRoot = $null) -> PSCustomObject`
  - `Register-EngineeringProject([string] $CompanyId, [string] $ProjectId, [string] $DisplayName, [string] $RepositoryPath, [string] $Provider, [string] $RemoteName = 'origin', [string] $TaskIdPattern = $null, [string] $MemoryRoot = $null, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - `Resolve-EngineeringProject([string] $RepositoryPath, [string] $MemoryRoot = $null, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - `Add-EngineeringIgnoredRepository([string] $RepositoryPath, [string] $MemoryRoot = $null, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`

- [ ] **Step 1: Write failing registry-isolation tests**

Create `Registry.Tests.ps1` with a fresh temporary memory root per test. Copy only fixed settings/templates, then assert:

- `Initialize-EngineeringMemory` is idempotent.
- Registering `company-a/product` and `company-b/product` creates different vault paths.
- Two clones with the same normalized remote resolve to the same project.
- A linked worktree resolves by remote identity rather than folder name.
- A repository with a different remote does not resolve.
- Two active projects with the same repository key are rejected at registration.
- A missing company is rejected.
- An archived project is ignored during normal resolution.
- A local alias is used only if remote discovery is unavailable and exactly one active alias matches.
- A repository listed in `ignoredRepositories` resolves to a distinct ignored outcome (category `6`, reason `ignored`) and is never auto-registered.
- `Add-EngineeringIgnoredRepository` is idempotent and rejects a repository that is already registered as an active project.

Mock Git discovery by injecting command results; do not create actual repositories in this unit test.

- [ ] **Step 2: Run registry tests and verify expected failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Registry.Tests.ps1'
```

Expected: failure because registry functions do not exist.

- [ ] **Step 3: Implement initialization and JSON validation**

`Initialize-EngineeringMemory` creates missing `engine`, `config`, `state`, `companies`, `personal\reusable-learnings`, `backups`, and `exports` directories. It creates settings and registry only when absent. Existing malformed JSON causes a validation failure; initialization never overwrites it.

`Initialize-EngineeringMemory` also prepares the vault for manual versioning: when the memory root has no `.git`, run `git init` there and write a root `.gitignore` containing `state/`, `backups/`, and `exports/`. It creates no commits and never configures a remote; committing or pushing the vault is always a manual user action. If Git is unavailable, initialization still succeeds with a `vault-versioning-unavailable` warning and a later `init` retries.

Private `Test-EngineeringRegistry` returns an array of errors for wrong schema, duplicate company IDs, duplicate active repository keys, invalid slugs, unsupported providers, missing vault paths, malformed or duplicate ignored-repository entries, and projects referencing nonexistent companies.

- [ ] **Step 4: Implement atomic registry mutation**

Private `Invoke-WithEngineeringRegistryMutation` acquires `state\registry.lock`, rereads and validates the registry under the lock, passes it to one mutation scriptblock, validates the result, and persists `registry.json` once through `Write-EngineeringTextAtomic`. It also writes matching `company.json` or `project.json` only after registry persistence succeeds; if a mirror write fails, restore the pre-mutation registry text and throw.

- [ ] **Step 5: Implement company registration**

Normalize `CompanyId` with `ConvertTo-EngineeringSlug`, require a nonblank display name, reject duplicates case-insensitively, append the exact company-entry shape from **Locked Engine Configuration**, create `companies\<companyId>\projects`, and return the stored object.

- [ ] **Step 6: Implement project registration**

Normalize company/project IDs, require an active company, validate `Provider` against `supportedProviders`, obtain Git context, and reject a duplicate active repository key. Validate a nonblank `TaskIdPattern` by constructing `[regex]` once. Store the project entry shape from **Locked Engine Configuration** and create:

```text
active
completed
closed
learning-proposals
state
active-work.md
project.json
```

The initial generated index contains the project display name and `No active tasks.`. Never write into `RepositoryPath`.

- [ ] **Step 7: Implement strict resolution**

Resolution order is:

1. If the normalized repository key or absolute repository path matches `ignoredRepositories`, throw category `6` with reason `ignored`. Callers treat this as memory-not-active and proceed with normal work without records.
2. Active exact normalized repository-key match.
3. If Git remote discovery failed, active exact normalized local-alias match.

Zero matches throws project-resolution exit category `6` with reason `unregistered`. More than one match throws ambiguity exit category `6`. Return company, project, absolute vault path, settings, registry entry, and Git context. Never auto-register or search task content from other projects.

- [ ] **Step 8: Update module loading and exports**

Load `lib\Registry.ps1` after `GitContext.ps1`. Export `Initialize-EngineeringMemory`, `Get-EngineeringMemorySettings`, `Get-EngineeringMemoryRegistry`, `Register-EngineeringCompany`, `Register-EngineeringProject`, `Resolve-EngineeringProject`, and `Add-EngineeringIgnoredRepository`.

- [ ] **Step 9: Run registry and foundation tests**

Run Task 1-3 test files. Expected: all pass with no files created inside a product repository.

- [ ] **Step 10: Record a non-Git checkpoint**

Append: `Task 3 complete: reusable company/project registry and strict repository resolution verified across clones and worktrees.`

---

### Task 4: Implement canonical task records, validation, locks, and atomic claims

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Records.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Records.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\templates\task.md`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: resolved project context, project lock, templates, timestamps, and atomic persistence from Tasks 1-3.
- Produces:
  - Private `Read-EngineeringTaskRecord([string] $Path, [PSCustomObject] $Project) -> PSCustomObject`
  - Private `Test-EngineeringTaskRecord([PSCustomObject] $Record, [PSCustomObject] $Project) -> string[]`
  - `New-EngineeringTaskClaim([PSCustomObject] $Project, [string] $TaskId, [string] $Title, [string] $Branch, [string] $Worktree, [string[]] $RelatedTaskIds = @(), [string] $OverlapDecision = $null) -> PSCustomObject`
  - Private `New-EngineeringGeneratedTaskId([PSCustomObject] $Project) -> string`
  - Private `Write-EngineeringTaskRecordUnlocked([PSCustomObject] $Record, [PSCustomObject] $Project) -> PSCustomObject`

- [ ] **Step 1: Lock the complete task template**

Set `engine\templates\task.md` to:

```markdown
<!-- engineering-memory:metadata:start
{{METADATA_JSON}}
engineering-memory:metadata:end -->

# {{TASK_ID}}: {{TITLE}}

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- {{STARTED_AT}} — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
```

- [ ] **Step 2: Write failing record tests**

Create `Records.Tests.ps1`. In a fresh temporary root, register one company and project with a fake Git context, then assert:

```powershell
$record = New-EngineeringTaskClaim `
    -Project $project `
    -TaskId 'work-123' `
    -Title 'Prevent stale portal data' `
    -Branch 'fix/work-123' `
    -Worktree 'C:\Worktrees\work-123'

$record.Metadata.taskId | Should Be 'WORK-123'
$record.Metadata.companyId | Should Be $project.Company.companyId
$record.Metadata.projectId | Should Be $project.Project.projectId
$record.Metadata.status | Should Be 'in_progress'
$record.Metadata.fixCount | Should Be 0
Test-Path -LiteralPath (Join-Path $project.VaultPath 'active\WORK-123.md') | Should Be $true
```

Add tests for:

- Blank task ID generates `LOCAL-<yyyyMMdd>-<HHmmss>-<four uppercase hex>`.
- A project `taskIdPattern` accepts a matching ID and rejects a nonmatching explicit ID.
- A task ID or related task ID already present as either primary or related identity in any active, completed, or closed record is rejected.
- Duplicate active branch or normalized worktree is rejected.
- The same task ID may exist in a different project because project vaults are isolated.
- Invalid metadata JSON, duplicate markers, missing markers, wrong company/project identity, unsupported status, and incorrect fix count are rejected without rewrite.
- Task values containing `engineering-memory:` marker text are rejected.

- [ ] **Step 3: Run the record tests and verify missing-function failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Records.Tests.ps1'
```

Expected: failure because record functions do not exist.

- [ ] **Step 4: Implement canonical task IDs and record paths**

Private `ConvertTo-EngineeringTaskId` trims and uppercases explicit IDs, then requires `^[A-Z0-9][A-Z0-9._-]{1,79}$`. If the project has `taskIdPattern`, require a full regex match. Generated IDs use the exact local timestamp format and four uppercase GUID hex characters. Normalize every related ID through the same function, reject duplicates and the primary ID, and search primary plus related identities across all three lifecycle folders before accepting any ID. Multiple assigned tickets intentionally delivered by one branch/PR belong in one record as a primary task plus `relatedTaskIds`, not duplicate records for the same workstream.

Private `Get-EngineeringTaskPath` combines only the validated project vault, lifecycle folder, optional four-digit year, and canonical task ID. Resolve the resulting absolute path and require it to start with the resolved project vault plus a directory separator.

- [ ] **Step 5: Implement controlled metadata parsing**

`Read-EngineeringTaskRecord` reads UTF-8 text and requires exactly one metadata start marker and one metadata end marker in the correct order. Extract JSON only between those markers, call `ConvertFrom-Json`, and return:

```powershell
[pscustomobject]@{
    Path = $fullPath
    Content = $content
    Metadata = $metadata
}
```

Never repair malformed content during read.

- [ ] **Step 6: Implement complete record validation**

`Test-EngineeringTaskRecord` returns all errors in one string array. Validate:

- `schemaVersion = 1`
- Required metadata properties from **Locked Task Metadata**
- Company, project, and repository identity equal the resolved project
- Task ID and branch/worktree formats
- Status is in configured active or terminal statuses
- Exactly one start/end marker for every locked section
- Marker order and no nested marker text inside section values
- `fixCount` equals numbered lines matching `^\d+\. ` in the fixes section
- `relatedTaskIds` is a unique canonical array, excludes `taskId`, and contains no identity used by another record in the project
- Stored change-request metadata contains every property from the locked persisted shape, contains no `body` property, and corresponds to the single body held in `change-description`
- Active records physically live under `active`; terminal records live under their matching year folder

Callers throw one message joining these errors with `; ` before any persistence.

- [ ] **Step 7: Implement atomic record creation under the project lock**

`New-EngineeringTaskClaim` resolves branch/worktree, acquires `<VaultPath>\state\write.lock`, rereads lifecycle folders, and rejects exact task/branch/worktree conflicts inside the lock. Render metadata with `ConvertTo-Json -Depth 10`, replace the four template tokens, validate the rendered record, persist once with `Write-EngineeringTextAtomic`, and return the reread record.

The initial `claimId` is a GUID string. The record does not contain agent chat text, command history, diffs, credentials, or company data outside its own project context.

- [ ] **Step 8: Add record loading to the module**

Load `lib\Records.ps1` after `Registry.ps1`. Export `New-EngineeringTaskClaim`; keep parsing, validation, ID, path, and unlocked persistence helpers private.

- [ ] **Step 9: Run Tasks 1-4 tests**

Expected: all focused tests pass. Inspect the temporary roots and confirm each task has one file in exactly one project.

- [ ] **Step 10: Record a non-Git checkpoint**

Append: `Task 4 complete: universal task schema, validation, project locking, and atomic canonical claims verified.`

---

### Task 5: Implement semantic updates, generated indexes, resume, and terminal archival

**Files:**
- Modify: `C:\Users\User\.engineering-memory\engine\lib\Records.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\tests\Records.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: valid canonical records and Git context from Tasks 2 and 4.
- Produces:
  - `Set-EngineeringTaskSection([PSCustomObject] $Project, [string] $TaskId, [string] $Section, [string] $Value) -> PSCustomObject`
  - `Add-EngineeringTaskItem([PSCustomObject] $Project, [string] $TaskId, [string] $Section, [string] $Value) -> PSCustomObject`
  - `Write-EngineeringActiveIndex([PSCustomObject] $Project) -> void`
  - `Resume-EngineeringTask([PSCustomObject] $Project, [string] $TaskId, [string] $RepositoryPath, [bool] $AllowRebind = $false, [string] $RebindReason = $null, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - `Get-EngineeringTasks([PSCustomObject] $Project, [string] $Location = 'active') -> PSCustomObject[]`
  - `Close-EngineeringTask([PSCustomObject] $Project, [string] $TaskId, [string] $Outcome, [string] $Reason, [Nullable[DateTimeOffset]] $CompletedAt = $null) -> PSCustomObject`
  - Private `Get-EngineeringTasksUnlocked([PSCustomObject] $Project, [string] $Location) -> PSCustomObject[]`
  - Private `Repair-EngineeringInterruptedTaskMovesUnlocked([PSCustomObject] $Project) -> void`

- [ ] **Step 1: Add failing semantic-update tests**

Append tests that claim one task, set summary/problem/root cause, add two fixes, add one decision, affected file, verification, and progress item, then assert:

```powershell
$record = Add-EngineeringTaskItem -Project $project -TaskId 'WORK-123' -Section 'fixes' -Value 'Refresh data after navigation.'
$record = Add-EngineeringTaskItem -Project $project -TaskId 'WORK-123' -Section 'fixes' -Value 'Invalidate the stale cache entry.'
$record.Metadata.fixCount | Should Be 2
$record.Content | Should Match '1\. Refresh data after navigation\.'
$record.Content | Should Match '2\. Invalidate the stale cache entry\.'
```

Also assert:

- Scalar updates preserve every byte outside the controlled section and metadata timestamp.
- Blank values and marker injection are rejected.
- List defaults are replaced only on the first append.
- `progress` automatically receives an ISO timestamp.
- `active-work.md` is sorted by `updatedAt` descending and contains only that project.
- `Get-EngineeringTasks` accepts only `active`, `completed`, `closed`, or `all`, validates every returned record, sorts updated descending then task ID ascending, and never mutates files.
- Resume succeeds from the recorded branch/worktree.
- Resume fails from a different active branch.
- Missing old worktree can be rebound only with `AllowRebind` and a reason.
- Completed moves to `completed\YEAR`; cancelled/superseded move to `closed\YEAR`.
- Closing a non-merged task requires a reason and leaves no active duplicate.
- A simulated destination-move failure restores the exact active preimage; a terminal-status record left in `active` by simulated process interruption is completed safely by the next mutating lifecycle operation.
- Repeating close, resume, or index generation is idempotent where applicable.

- [ ] **Step 2: Run record tests and verify new failures**

Expected: Task 4 tests pass; new lifecycle functions are missing.

- [ ] **Step 3: Implement exact controlled-section replacement**

Private `Set-EngineeringControlledSection` accepts only a locked section name. It finds the start and end marker exactly once, rejects marker text in the value, preserves content before/after the pair, normalizes inserted content to CRLF, and returns the new string without writing.

`Set-EngineeringTaskSection` permits `summary`, `problem`, `root-cause`, and `change-description`. It acquires the project lock, rereads the active record, updates the section and `metadata.updatedAt`, validates, writes atomically, and rebuilds the index through a private unlocked helper before releasing the lock.

- [ ] **Step 4: Implement list append and derived fix count**

`Add-EngineeringTaskItem` permits `decisions`, `fixes`, `affected`, `verification`, and `progress`.

- Fixes render as a sequential numbered list and recompute `fixCount` from stored items.
- Other sections render bullets.
- Progress prefixes the current ISO timestamp.
- Default placeholder text disappears on first append.
- Exact duplicate list items are ignored and return the unchanged record.

- [ ] **Step 5: Implement read-only task listing and the generated project index**

The public `Get-EngineeringTasks` acquires the project lock and delegates to `Get-EngineeringTasksUnlocked`. The private helper reads only the selected lifecycle location beneath the resolved project vault. `active` reads `active\*.md`; `completed` and `closed` recurse through their year folders; `all` combines those three sets. It validates every record, returns record objects sorted by `updatedAt` descending and task ID ascending, and performs no write or provider call. Compound operations already holding the lock call only the private helper.

Private `Write-EngineeringActiveIndexUnlocked` reads and validates every `active\*.md`, then renders:

```markdown
# Active Work — ZScribeV2

> Generated by Engineering Memory. Do not edit manually.

## SDEV-123: Patient portal stale data

- Status: In progress
- Related tasks: None
- Branch: `fix/sdev-123`
- Worktree: `C:\Worktrees\sdev-123`
- Change request: Not opened
- Fixes recorded: 2
- Updated: 2026-08-12T18:15:00+05:00
```

Use the registered project display name dynamically. Sort updated descending, then task ID ascending. With no active tasks, render `No active tasks.`. The public wrapper acquires the project lock; compound record operations use the private unlocked helper.

After a canonical mutation, retry a failed index write once. If it still fails, keep the valid canonical record authoritative, emit one nonterminating `index-stale` warning, and return mutation success. The CLI captures that warning and adds `warning=index-stale` to its result line; the next pre-code `check` attempts index regeneration before it can authorize coding.

- [ ] **Step 6: Implement safe resume and rebind**

`Resume-EngineeringTask` gets current Git context. Matching recorded branch/worktree succeeds and appends one nonduplicated resume progress event. If the recorded worktree is absent from `git worktree list`, `AllowRebind` plus a nonblank reason may bind the same branch to the current worktree. A branch change also requires that the old branch is absent from every worktree and a reason is recorded. Otherwise throw before write.

- [ ] **Step 7: Implement terminal archival**

`Close-EngineeringTask` permits only `completed`, `cancelled`, or `superseded`. Under the project lock, keep the original active content in memory, render and validate terminal content, atomically replace the active file with that terminal content, then use `[System.IO.File]::Move` to atomically rename that exact file into the absent year destination on the same volume. If the move throws, atomically restore the original active content before returning failure. Rebuild the index once after success.

`Repair-EngineeringInterruptedTaskMovesUnlocked` runs at the start of every task mutation. It recognizes only a terminal-status record stranded in `active` whose sole validation error is the expected lifecycle-folder mismatch, derives its one allowed year destination, refuses any destination collision, and completes the same-volume move. It never guesses how to repair malformed content or an active-status record found in a terminal folder. Read-only health reports those invalid states; it does not repair them.

- [ ] **Step 8: Export the new lifecycle functions and run focused tests**

Export `Get-EngineeringTasks` with the other Task 5 lifecycle functions. Expected: all record update, count, listing, index, resume, rebind, close, and existing tests pass.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 5 complete: semantic context updates, derived indexes, worktree resume, and terminal archival verified.`

---

### Task 6: Implement the provider contract and initial GitHub adapter

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Providers.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\providers\GitHubProvider.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\providers\LocalProvider.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Providers.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: native-command abstraction and project provider from Tasks 1 and 3.
- Produces:
  - `Get-ProviderAdapter([string] $Provider, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - Private `Test-EngineeringProviderAdapter([PSCustomObject] $Adapter) -> string[]`
  - Private `New-GitHubProviderAdapter([scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - Private `New-LocalProviderAdapter() -> PSCustomObject`

- [ ] **Step 1: Write failing provider-contract tests**

Create `Providers.Tests.ps1` and assert a valid adapter exposes:

```text
Name
VerifyAuthentication
ListOpenChanges
GetChangeById
GetChangeByBranch
```

Each operation except `Name` is a scriptblock. Reject missing or non-scriptblock operations and unsupported provider names.

Lock the operation signatures as:

```text
VerifyAuthentication(RepositoryKey)
ListOpenChanges(RepositoryKey)
GetChangeById(RepositoryKey, ChangeId)
GetChangeByBranch(RepositoryKey, Branch)
```

Every caller passes the resolved project's normalized repository key; the adapter never guesses a repository from the current directory.

Inject a fake native invoker returning GitHub REST-page JSON for listing and `gh pr view` JSON for lookup. Assert normalized change objects have exactly:

```text
provider
id
url
state
isDraft
sourceBranch
title
body
updatedAt
mergedAt
closedAt
```

Cover `draft`, `open`, `merged`, and `closed` normalization. Assert authentication failure, malformed JSON, missing PR, and nonzero `gh` exit return provider errors without task writes.

Also assert the `local` adapter satisfies the same contract: `VerifyAuthentication` always succeeds, `ListOpenChanges` returns an empty array, and both lookups return a provider error stating the local provider has no live change-request source. The `local` adapter never invokes a native command.

- [ ] **Step 2: Run provider tests and verify missing adapter failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Providers.Tests.ps1'
```

Expected: failure because provider files do not exist.

- [ ] **Step 3: Implement contract validation and dispatch**

`Test-EngineeringProviderAdapter` checks the five properties and returns all errors. `Get-ProviderAdapter` lowercases the provider, creates the adapter, validates it, and returns it. Accepted initial names are `github` and `local`; unsupported names fail without falling back. `New-LocalProviderAdapter` implements the contract with no external calls: authentication always succeeds, open-change listing returns an empty array, and ID/branch lookups fail with a clear no-live-source provider error.

- [ ] **Step 4: Implement GitHub authentication**

`VerifyAuthentication` derives the host from the first segment of `RepositoryKey` and executes:

```text
gh auth status --hostname <host>
```

Return `{ Success, Error }`. Never store stdout containing account details, tokens, or credential paths in records.

- [ ] **Step 5: Implement GitHub open-change listing**

Split the GitHub repository key into exactly `<host>/<owner>/<repository>`, URI-escape the owner and repository path segments, and execute:

```text
gh api --hostname <host> --paginate --slurp "repos/<owner>/<repository>/pulls?state=open&per_page=100"
```

Flatten the returned array of pages before normalization. Map REST fields `number`, `html_url`, `state`, `draft`, `head.ref`, `title`, `body`, `updated_at`, `merged_at`, and `closed_at` to the provider-neutral shape. Do not hardcode a host or organization, and never impose a silent page/count cap. GitHub `draft = true` maps state to `draft`; otherwise GitHub `open`, a non-null `merged_at`, and GitHub `closed` map to the normalized states.

- [ ] **Step 6: Implement lookup by ID and branch**

Both operations execute:

```text
gh pr view <id-or-branch> --repo <host/owner/repository> --json number,url,state,isDraft,headRefName,title,body,updatedAt,mergedAt,closedAt
```

Return one normalized object. Preserve the exact PR body but do not print it in ordinary CLI output.

- [ ] **Step 7: Load provider files and export only adapter lookup**

Load `lib\Providers.ps1`, then `providers\GitHubProvider.ps1` and `providers\LocalProvider.ps1`, after `GitContext.ps1` and before overlap/reconciliation files. Export `Get-ProviderAdapter`.

- [ ] **Step 8: Run provider and prior focused tests**

Expected: provider contract, GitHub normalization, error handling, and existing tests pass without real network access.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 6 complete: provider-neutral change-request contract and mocked GitHub adapter verified.`

---

### Task 7: Implement deterministic overlap detection across every current-work signal

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Overlap.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Overlap.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: resolved project, records, refreshed Git context, provider adapter, and live open changes from Tasks 2-6.
- Produces:
  - `Find-EngineeringOverlap([PSCustomObject] $Project, [string] $TaskId = $null, [string] $Title = $null, [string[]] $Keywords = @(), [string] $Branch = $null, [string] $Worktree = $null, [string] $ChangeId = $null, [string] $RepositoryPath = $null, [bool] $SkipProvider = $false, [scriptblock] $CommandInvoker = $null) -> PSCustomObject[]`
  - Private `Get-EngineeringMeaningfulTokens([string[]] $Values) -> string[]`

- [ ] **Step 1: Write failing overlap-source tests**

Create `Overlap.Tests.ps1` with one project containing active, completed, and closed fixtures; fake Git worktrees/branches; and fake live provider changes. Assert each result has:

```text
Kind
Source
Location
TaskId
ChangeId
Score
Reason
```

Cover these exact cases:

- Same active primary/related task ID, branch, worktree, or change ID returns `Kind = exact`, `Score = 100`, and blocks.
- Reusing a completed or closed task ID returns exact historical evidence and blocks.
- A different task whose title shares at least two meaningful tokens returns `Kind = possible`.
- A matching worktree/branch with no task record returns local Git evidence.
- A matching live PR branch or task ID in title returns live provider evidence.
- Other historical keyword matches return `Kind = historical` and do not block a distinct task ID.
- A record in a different project or company never appears.
- A provider authentication/list failure raises environment failure before claiming, unless the project provider is `local` or `SkipProvider` is set; those cases skip live provider evidence and attach one `live-evidence-skipped` warning to the result.
- A read-only remote-head query failure raises environment failure when `queryRemoteHeadsBeforeCheck` is true, unless `SkipProvider` is set; then it downgrades to the same warning.
- Skipped live evidence never converts an exact record or local Git conflict into a pass; only live PR and remote-head evidence is skipped.
- Unrelated titles return an empty collection.

- [ ] **Step 2: Run overlap tests and verify missing-function failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Overlap.Tests.ps1'
```

Expected: failure because overlap aggregation is not implemented.

- [ ] **Step 3: Implement meaningful tokenization**

Lowercase input, replace non-alphanumeric characters with spaces, split on whitespace, remove duplicates, ignore tokens shorter than four characters, and remove this fixed stopword set:

```text
this that with from into when where issue task work bug fix feature update change branch pull request
```

Never use cross-project task text, embeddings, network AI, or fuzzy proprietary-data indexing.

- [ ] **Step 4: Implement project-scoped record evidence**

Read only the resolved project's `active`, `completed`, and `closed` folders. Exact active comparisons are case-insensitive primary/related task ID and branch, normalized absolute worktree, and normalized change ID. Historical reuse of either primary or related task identity is exact. For textual comparison, combine title, summary, branch, affected section, and caller keywords.

Possible score is `10 * intersecting token count`, capped at `90`, and requires at least two tokens. Historical textual matches use `Kind = historical` and never raise their score above `80`.

- [ ] **Step 5: Implement Git and provider evidence**

When configured, query live remote heads without fetching, then collect existing local refs. Compare caller task ID/title/keywords against worktree branch names, local refs, and live remote branch names. Verify provider authentication, list open changes, and compare against change ID, source branch, title, and body tokens.

Do not copy provider bodies into overlap output. Store only IDs, branch, URL, score, and a one-sentence reason.

When the project provider is `local`, or `SkipProvider` is true, skip remote-head queries and provider calls entirely, evaluate record and local Git evidence normally, and attach one `live-evidence-skipped` warning so callers can surface it. Never silently omit live evidence without that warning.

- [ ] **Step 6: Implement deterministic ordering and deduplication**

Deduplicate on `Source|Location|TaskId|ChangeId|Reason`. Sort exact first, possible second, historical third; then score descending; then task ID/change ID ascending. Return a real empty array when no evidence exists.

- [ ] **Step 7: Load and export overlap detection**

Load `lib\Overlap.ps1` after provider files. Export `Find-EngineeringOverlap`.

- [ ] **Step 8: Run overlap and prior tests**

Expected: every evidence source, company boundary, provider failure, and deterministic sort test passes.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 7 complete: project-scoped duplicate detection across records, Git work, and live change requests verified.`

---

### Task 8: Implement change-request adoption and live lifecycle reconciliation

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Reconciliation.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Reconciliation.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\lib\Records.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: canonical records, provider adapter, project lock, and terminal archival from Tasks 4-7.
- Produces:
  - `Set-EngineeringChangeRequest([PSCustomObject] $Project, [string] $TaskId, [string] $ChangeId = $null, [string] $RepositoryPath, [bool] $AllowBranchMismatch = $false, [string] $BranchMismatchReason = $null, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - `Invoke-EngineeringReconciliation([PSCustomObject] $Project, [string] $RepositoryPath, [bool] $SkipProvider = $false, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - An extended `New-EngineeringTaskClaim` optional parameter: `[PSCustomObject] $AdoptedChangeRequest = $null`

- [ ] **Step 1: Write failing reconciliation tests with a fake provider**

Create `Reconciliation.Tests.ps1`. Inject a provider adapter whose scriptblocks return controlled normalized objects. Cover:

- Binding an open change sets `status = change_open`, stores normalized metadata without `body`, and writes the exact normalized body once to `change-description`.
- Binding by branch works when no ID is supplied.
- Branch mismatch fails unless explicitly allowed with a nonblank reason.
- A pre-existing open PR with no record can be adopted into one canonical task only when its source branch equals current branch.
- Draft remains active with normalized change state `draft`.
- Open refresh is idempotent.
- Merged sets `completedAt = mergedAt` and moves the record to `completed\<merged-year>`.
- Closed without merge sets `needs_review`, remains active, and adds one nonduplicated progress event.
- Authentication, lookup, malformed object, or provider-state failure leaves every record byte-for-byte unchanged.
- If any lookup fails during project reconciliation, no record is mutated.
- Reconciliation never reads another project's records.
- Reconciling a `local`-provider project succeeds with zero transitions and no provider calls.
- With `SkipProvider` set, reconciliation returns a skipped result carrying a `live-evidence-skipped` warning, with no provider calls and no record changes.

- [ ] **Step 2: Run reconciliation tests and verify expected failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Reconciliation.Tests.ps1'
```

Expected: failure because reconciliation functions do not exist.

- [ ] **Step 3: Extend task creation for verified adoption**

Add optional `AdoptedChangeRequest` to `New-EngineeringTaskClaim`. When supplied, validate every provider-neutral live property, require `sourceBranch` to equal the claim branch, reject an existing task/change ID, set status to `change_open`, persist `changeRequest` after removing `body`, and insert the exact normalized body into `change-description` within the same locked write. Ordinary claim behavior remains unchanged.

- [ ] **Step 4: Implement one-task binding**

`Set-EngineeringChangeRequest` authenticates first and performs the lookup scoped to the project's exact repository key. It validates the returned source branch, then acquires the project lock and rereads the task. A permitted mismatch records the supplied reason in progress. Persist metadata without `body`, status, the exact normalized `change-description` body, and the index atomically.

- [ ] **Step 5: Implement read-first project reconciliation**

Before acquiring the project lock:

1. Verify provider authentication.
2. Read all active tasks with change metadata.
3. Retrieve normalized live state for every task.
4. Validate every returned object.

If any read fails, return environment failure and mutate nothing. After all reads succeed, acquire the project lock once, reread all records, verify their change IDs are unchanged, then apply every transition and rebuild the index once.

For a `local`-provider project, or when `SkipProvider` is set, return a skipped result immediately: no provider calls, no mutations, and one visible `live-evidence-skipped` warning. Records keep their last known change state; nothing is inferred.

- [ ] **Step 6: Implement normalized transitions**

- `draft` or `open`: retain active record, update body/metadata, and set `change_open`.
- `merged`: set `completed`, use provider `mergedAt`, append one merge event, and archive through private unlocked close logic.
- `closed` with no merge: set `needs_review`, retain active file, and append one closed-unmerged event.

Do not infer `merged` from missing branch, local commits, or provider URL.

- [ ] **Step 7: Load and export reconciliation functions**

Load `lib\Reconciliation.ps1` after `Overlap.ps1`. Export `Set-EngineeringChangeRequest` and `Invoke-EngineeringReconciliation`.

- [ ] **Step 8: Run reconciliation and prior tests**

Expected: adoption, exact-body capture, all state transitions, transaction-style read-first failure behavior, and prior tests pass.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 8 complete: verified change-request adoption and fail-closed live lifecycle reconciliation verified.`

---

### Task 9: Implement company-isolated learning proposals and approved personal learnings

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Learnings.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Learnings.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\templates\learning-proposal.md`
- Modify: `C:\Users\User\.engineering-memory\engine\templates\reusable-learning.md`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: resolved project identity, task records, project lock, atomic persistence, and global personal folder.
- Produces:
  - `New-EngineeringLearningProposal([PSCustomObject] $Project, [string] $TaskId, [string] $Title, [string] $Principle, [string] $WhyItGeneralizes) -> PSCustomObject`
  - `Approve-EngineeringLearning([PSCustomObject] $Project, [string] $ProposalId, [bool] $Approved, [string] $WhenToApply, [string] $TradeOffs, [string] $MemoryRoot = $null) -> PSCustomObject`
  - Private `Test-EngineeringReusableLearningText([PSCustomObject] $Project, [string[]] $Values) -> string[]`

- [ ] **Step 1: Lock the proposal and portable-learning templates**

Set `learning-proposal.md` to:

```markdown
<!-- engineering-memory:learning-proposal:start
{{METADATA_JSON}}
engineering-memory:learning-proposal:end -->

# {{PROPOSAL_ID}}: {{TITLE}}

## Principle
{{PRINCIPLE}}

## Why it generalizes
{{WHY_IT_GENERALIZES}}

## Sanitization review
- Status: Pending explicit approval
```

Set `reusable-learning.md` to:

```markdown
<!-- engineering-memory:reusable-learning:start
{{METADATA_JSON}}
engineering-memory:reusable-learning:end -->

# {{LEARNING_ID}}: {{TITLE}}

## Principle
{{PRINCIPLE}}

## When to apply
{{WHEN_TO_APPLY}}

## Trade-offs
{{TRADE_OFFS}}
```

Portable metadata contains only `schemaVersion`, `learningId`, `title`, `createdAt`, and `updatedAt`. It contains no company, project, repository, task, branch, worktree, PR, customer, or source-path property.

- [ ] **Step 2: Write failing isolation and sanitization tests**

Create `Learnings.Tests.ps1` and assert:

- Proposal exists only beneath the source project's `learning-proposals` folder.
- Proposal metadata may reference source task ID because it remains company-isolated.
- Approval with `Approved = false` returns exit category `7` and writes nothing personal.
- Approval rejects company ID/display name, project ID/display name, repository host/path, local aliases, source task ID, matching ticket IDs, PR URLs, HTTP URLs, Windows/Unix absolute paths, Markdown code fences, email addresses, likely credential assignments, and marker text.
- Approval requires nonblank principle, applicability, and trade-offs.
- A generic principle passes and creates exactly one personal file.
- The personal file contains none of the source identifiers and cannot be traced through stored metadata.
- Repeated approval of the same proposal is idempotent and does not duplicate the learning.
- A proposal from company A cannot be approved while resolving company B's project.

- [ ] **Step 3: Run learning tests and verify missing-function failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Learnings.Tests.ps1'
```

Expected: failure because learning functions do not exist.

- [ ] **Step 4: Implement project-local proposals**

Require an existing task in the resolved project. Generate `PROPOSAL-<yyyyMMdd>-<four uppercase hex>`. Store `schemaVersion`, proposal ID, company/project IDs, source task ID, title, status `pending`, and timestamps only inside the project proposal. Validate nonblank text and persist under the project lock.

Creating a proposal never writes into `personal` and never marks it approved.

- [ ] **Step 5: Implement conservative sanitization**

Build case-insensitive blocked literal values from company/project IDs and display names, repository key, remote URL when available, local aliases, task ID, branch, worktree, and change URL. Also reject matches for:

```text
https?://
[A-Za-z]:\\
/(?:Users|home|var|srv|opt)/
(?:\x60){3}[\s\S]*(?:\x60){3}
\b[A-Z][A-Z0-9]+-\d+\b
\b[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}\b
(?i)(token|secret|password|api[_-]?key)\s*[:=]
engineering-memory:
```

Return every violation. Automatic checks are a guardrail, not proof of employer permission; explicit approval remains mandatory.

- [ ] **Step 6: Implement explicit approval and portable output**

Require `Approved = true`, rerun sanitization under the project lock, generate `LEARN-<yyyyMMdd>-<four uppercase hex>`, render the portable template, and write to `personal\reusable-learnings`. Mark the company-local proposal `approved` with only the new learning ID. Do not write the source task ID into the personal file.

- [ ] **Step 7: Load and export learning functions**

Load `lib\Learnings.ps1` after reconciliation. Export `New-EngineeringLearningProposal` and `Approve-EngineeringLearning`.

- [ ] **Step 8: Run learning and prior tests**

Expected: proposal isolation, conservative rejection, explicit approval, portable output, and all prior tests pass.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 9 complete: company-isolated learning proposals and explicitly approved portable engineering learnings verified.`

---

### Task 10: Implement inventory, project archival, company offboarding, export, and migrations

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Lifecycle.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Lifecycle.Tests.ps1`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: registry, project resolution, Git/provider inventory, reconciliation, locks, and validation.
- Produces:
  - `Get-EngineeringInventory([PSCustomObject] $Project, [string] $RepositoryPath, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - `Disable-EngineeringProject([string] $CompanyId, [string] $ProjectId, [bool] $AcknowledgeActiveTasks = $false, [string] $AcknowledgementReason = $null, [string] $MemoryRoot = $null) -> PSCustomObject`
  - `Invoke-EngineeringCompanyOffboarding([string] $CompanyId, [string] $Mode, [string] $ExportPath = $null, [bool] $AcknowledgeActiveTasks = $false, [string] $AcknowledgementReason = $null, [string] $MemoryRoot = $null, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - `Invoke-EngineeringStoreMigration([int] $TargetSchemaVersion, [string] $MemoryRoot = $null, [hashtable] $MigrationSteps = $null) -> PSCustomObject`

- [ ] **Step 1: Write failing lifecycle tests**

Create `Lifecycle.Tests.ps1` and assert:

- Inventory lists active records, completed/closed counts, Git worktrees, local/remote branches, open provider changes, and unmatched live work without creating task records.
- Inventory contains only one resolved project.
- Disabling a project with active tasks fails unless explicit acknowledgement and reason are supplied.
- Disabled project no longer resolves during coding work but remains readable by administrative company audit.
- Offboarding audits every project, refuses unresolved active work by default, and disables all company projects plus company registry state only after a complete audit.
- `export-and-disable` creates one ZIP containing only that company directory plus a manifest; it excludes engine, personal learnings, other companies, credentials, and global configuration.
- Export failure leaves registry state active.
- No operation deletes company data.
- Migration creates a dated backup before mutation, runs steps in ascending version order, validates every resulting JSON/record, and removes no backup.
- A failing migration restores all changed files byte-for-byte from backup.
- Target equal to current schema is idempotent.

- [ ] **Step 2: Run lifecycle tests and verify missing-function failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Lifecycle.Tests.ps1'
```

Expected: failure because lifecycle functions do not exist.

- [ ] **Step 3: Implement read-only project inventory**

Return:

```powershell
[pscustomobject]@{
    CompanyId = $Project.Company.companyId
    ProjectId = $Project.Project.projectId
    ActiveTasks = @()
    CompletedCount = 0
    ClosedCount = 0
    Worktrees = @()
    Branches = @()
    OpenChanges = @()
    UnmatchedWorktrees = @()
    UnmatchedBranches = @()
    UnmatchedChanges = @()
}
```

Match known records by branch/worktree/change ID. Inventory never adopts, claims, closes, or rewrites work.

- [ ] **Step 4: Implement safe project disable**

Under the registry lock, count active records. Refuse when nonzero unless acknowledgement and nonblank reason are provided. Set registry/project mirror status to `archived`, timestamp it, and write `archive-reason.md` inside the project vault. Do not move or delete task records.

- [ ] **Step 5: Implement company audit and offboarding**

Valid modes are `disable` and `export-and-disable`. Audit every active project using the first existing local alias. If a project has active records but no accessible checkout/provider context, treat it as unresolved. Without explicit acknowledgement, any active/unresolved work blocks the entire operation before registry changes.

For export mode, create a temporary staging directory under `$env:TEMP`, copy only the target company directory, write `manifest.json` with company ID, timestamp, file count, and SHA-256 hashes, then call `Compress-Archive`. Verify the ZIP exists and is nonempty before disabling. Always remove only the explicit staging directory in `finally` after validating it is beneath `$env:TEMP`.

- [ ] **Step 6: Implement transactional migration infrastructure**

Private `Get-EngineeringBuiltInMigrations` returns an empty hashtable for initial schema version `1`; this is a valid current state, not an unfinished branch. `Invoke-EngineeringStoreMigration` selects injected test steps or built-in steps, verifies a continuous version path, and acquires the registry lock.

Copy `config`, `companies`, and `personal` to `backups\<timestamp>` before the first mutation. Run each migration scriptblock with `{ MemoryRoot, FromVersion, ToVersion }`, validate registry/project/task/learning schemas after each step, and update schema versions last. On failure, restore those three exact trees from backup and report exit category `5`.

- [ ] **Step 7: Load and export lifecycle functions**

Load `lib\Lifecycle.ps1` after learnings. Export `Get-EngineeringInventory`, `Disable-EngineeringProject`, `Invoke-EngineeringCompanyOffboarding`, and `Invoke-EngineeringStoreMigration`.

- [ ] **Step 8: Run lifecycle and prior tests**

Expected: inventory, no-delete archive, company isolation, export manifest, transaction rollback, and prior tests pass.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 10 complete: inventory, non-destructive offboarding, isolated export, and transactional migration infrastructure verified.`

---

### Task 11: Install universal agent instructions and implement health checks

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\lib\Instructions.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\agent-workflow.md`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Instructions.Tests.ps1`
- Modify through installer: `C:\Users\User\.codex\AGENTS.md`
- Create or modify through installer: `C:\Users\User\.claude\CLAUDE.md`
- Modify: `C:\Users\User\.engineering-memory\engine\EngineeringMemory.psm1`

**Interfaces:**
- Consumes: all validation, resolution, provider, index, and lifecycle operations from Tasks 1-10.
- Produces:
  - `Install-EngineeringMemoryInstructions([string] $MemoryRoot = $null, [string] $CodexPath = $null, [string] $ClaudePath = $null) -> PSCustomObject`
  - `Test-EngineeringMemoryHealth([string] $RepositoryPath = $null, [string] $MemoryRoot = $null, [bool] $RequireProvider = $false, [scriptblock] $CommandInvoker = $null) -> PSCustomObject`
  - Private `Set-EngineeringManagedBlock([string] $Path, [string] $StartMarker, [string] $EndMarker, [string] $Content) -> void`

- [ ] **Step 1: Write failing instruction and health tests**

Create `Instructions.Tests.ps1` using temporary fake Codex/Claude files. Assert:

- Unrelated content is preserved byte-for-byte.
- Installation twice produces exactly one managed block.
- Missing Claude file is created.
- One missing marker or duplicate markers fail without rewrite.
- Installed wording is universal and contains no company/repository/ticket prefix.
- In an unregistered Git repository, the workflow proceeds without records, offers registration at most once, honors `ignoredRepositories`, and never guesses an employer or searches existing company task content.
- Health detects malformed settings/registry/task/learning records, stale active indexes, ambiguous projects, inaccessible lock paths, missing Git, and unavailable required provider.
- Health can validate the engine without a repository/provider.
- Health never rewrites records; index staleness is reported with the explicit repair command.

- [ ] **Step 2: Run instruction tests and verify missing-function failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Instructions.Tests.ps1'
```

Expected: failure because instruction functions do not exist.

- [ ] **Step 3: Create the universal agent workflow**

Create `engine\agent-workflow.md` exactly:

```markdown
# Local Engineering Memory Workflow

For every Git repository, resolve it through `%USERPROFILE%\.engineering-memory\config\registry.json` before starting work. If resolution reports the repository as ignored, or it is an unregistered scratch, experimental, or third-party repository, engineering memory is not active there: proceed with normal work and create no records. When an unregistered repository looks like long-term company work, offer registration once; if the user declines, record the decision with `ignore-repository` so the question is never repeated. Never guess the employer or inspect other company namespaces.

Before starting or resuming work on a task in a registered project (once per task, not before every individual edit):

1. Set `$memoryCli = Join-Path $env:USERPROFILE '.engineering-memory\engine\engineering-memory.ps1'`.
2. Run `& $memoryCli -Command resolve-project -RepositoryPath (Get-Location).Path`.
3. Run `& $memoryCli -Command reconcile -RepositoryPath (Get-Location).Path`.
4. Run `check` through the same CLI using the task ID, title, current branch, and meaningful keywords.
5. Inspect exact, possible, historical, worktree, branch, and live change-request evidence.
6. Resume an existing record, explicitly adopt verified pre-existing work, record why possible overlap is distinct, or claim a new task.
7. In a registered project, do not modify code unless `claim` or `resume` succeeds. If live GitHub state is unavailable and work must continue, pass `-SkipProvider`, accept that live change-request conflicts will not be detected, and note that the result line carries `warning=live-evidence-skipped`.

During work, use CLI `set`/`append` operations to record only meaningful milestones: problem, established root cause, important decisions, numbered fixes, affected behavior/files, checks actually performed, and handoff state. Do not store commands, complete conversations, full diffs, credentials, or unrelated data.

Before a change request exists, record its proposed description through CLI `set`. Immediately after creation and after later updates, use `set-change` so exact live metadata and the current description are stored. At handoff and completion, run `reconcile`. Never edit a generated `active-work.md`, never copy records into a worktree, and never search another company during normal project work.

Portable personal learning requires a company-isolated proposal and explicit user approval. Never copy company task content directly into personal memory.
```

- [ ] **Step 4: Implement safe managed blocks**

Use exact markers:

```text
<!-- portable-engineering-memory:start -->
<!-- portable-engineering-memory:end -->
```

If neither exists, append one blank line plus the block. If both exist exactly once in order, replace only their enclosed block. Any malformed/duplicate state throws without write. Use atomic persistence.

Codex block:

```markdown
## Portable local engineering memory

In every Git repository, read and strictly follow `C:\Users\User\.engineering-memory\engine\agent-workflow.md` before modifying code. That workflow resolves registered projects and handles one-time onboarding without crossing company boundaries.
```

Claude block:

```markdown
@C:/Users/User/.engineering-memory/engine/agent-workflow.md
```

At install time, derive the actual profile path and render it into both blocks so moving profiles is handled by reinstalling, not hardcoded engine logic.

The Claude include is intentionally global and loads into every session; the ignored/unregistered behavior in the workflow is what keeps it silent in repositories where memory is not active.

- [ ] **Step 5: Implement read-only health validation**

Return `{ Success, Errors, Warnings, CheckedProjects }`. Validate engine/config presence, schemas, registry uniqueness, project mirror consistency, every task/learning record, generated-index hash equivalence, and lock-directory writability through a temporary uniquely named probe file removed immediately. When a repository is supplied, resolve it and optionally require provider authentication. Do not repair during health.

- [ ] **Step 6: Load and export instruction/health functions**

Load `lib\Instructions.ps1` after lifecycle. Export `Install-EngineeringMemoryInstructions` and `Test-EngineeringMemoryHealth`. Confirm the final module export list exactly matches **Locked Public API**.

- [ ] **Step 7: Run instruction and all module tests**

Expected: managed-block preservation, universal wording, health diagnostics, and all prior module tests pass.

- [ ] **Step 8: Record a non-Git checkpoint**

Append: `Task 11 complete: universal Codex/Claude workflow installation and read-only health diagnostics verified.`

---

### Task 12: Implement the stable CLI and zero-effort agent command flow

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\engineering-memory.ps1`
- Create: `C:\Users\User\.engineering-memory\engine\tests\Cli.Tests.ps1`

**Interfaces:**
- Consumes: all public operations from Tasks 1-11.
- Produces: the locked command list, stable result lines, and process exit codes `0`, `2`, `3`, `4`, `5`, `6`, and `7`.

- [ ] **Step 1: Write failing child-process CLI tests**

Create `Cli.Tests.ps1` using a fresh GUID-named temporary memory root and child `powershell.exe -NoProfile -ExecutionPolicy Bypass -File`. For repository-dependent cases, create disposable repositories beneath `$env:TEMP` with `git init -b main` and add inert test remotes; do not stage, commit, push, or contact those remotes. Cover:

- `init` twice exits `0`.
- `register-company` and `register-project` create one registry entry each.
- `resolve-project` selects the expected isolated vault.
- `check` and `claim` create no record before authorization and then create one canonical task.
- `resume`, `set`, `append`, `set-change`, `reconcile`, `close`, `list -Location all`, and `rebuild-index` each dispatch to the matching operation and preserve one canonical lifecycle file.
- `propose-learning` requires `Principle` and `WhyItGeneralizes`; `approve-learning` requires `Approve`, `WhenToApply`, and `TradeOffs` and produces one sanitized personal record.
- `inventory`, `archive-project`, `offboard-company`, and `migrate -TargetSchemaVersion 1` dispatch with isolated fixtures and preserve data according to Task 10.
- `doctor -RequireProvider` and `install-instructions` with temporary `CodexPath`/`ClaudePath` exercise Task 11 without touching real user instruction files.
- Duplicate active claim exits `2`.
- Possible overlap exits `3` without decision parameters.
- Unregistered repository exits `6`.
- Invalid record exits `5`.
- Provider-unavailable reconcile exits `4` without changing files.
- Learning approval without approval switch exits `7`.
- `register-project -Provider local` followed by `check`, `claim`, and `reconcile` succeeds with no `gh` on `PATH`.
- `check -SkipProvider` on a `github` project succeeds with `warning=live-evidence-skipped` when the fake `gh` is absent.
- `ignore-repository` marks the current repository; a later `resolve-project` exits `6` with reason `ignored` and the repository is never asked about again.
- No CLI command creates a commit in the vault Git repository; `git -C <root> log` after a full lifecycle shows no engine-authored commits.
- Every result ends with exactly one `ENGINEERING_MEMORY_RESULT` line.

For provider-dependent child commands, generate a temporary `gh.cmd` at the front of the child process's `PATH`. It must return success for `auth status`, paged deterministic fixture JSON for `api --paginate --slurp`, deterministic lookup JSON for `pr view`, record received arguments outside the memory root, and exit nonzero for every unrecognized invocation. Change the lookup fixture from open to merged to exercise reconciliation. Restore the parent environment and remove the exact temporary fixture directory in `finally`. CLI tests never contact GitHub.

- [ ] **Step 2: Run CLI tests and verify missing-script failures**

Run:

```powershell
Invoke-Pester -Script 'C:\Users\User\.engineering-memory\engine\tests\Cli.Tests.ps1'
```

Expected: failure because the CLI does not exist.

- [ ] **Step 3: Create the exact CLI parameter contract**

Start `engineering-memory.ps1` with:

```powershell
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('init','register-company','register-project','resolve-project','ignore-repository','doctor','inventory','check','claim','resume','set','append','set-change','reconcile','close','list','rebuild-index','propose-learning','approve-learning','archive-project','offboard-company','migrate','install-instructions')]
    [string] $Command,
    [string] $MemoryRoot,
    [string] $RepositoryPath = (Get-Location).Path,
    [string] $CompanyId,
    [string] $ProjectId,
    [string] $DisplayName,
    [string] $Provider = 'github',
    [string] $RemoteName = 'origin',
    [string] $TaskIdPattern,
    [string] $TaskId,
    [string] $Title,
    [string[]] $Keywords,
    [string] $Branch,
    [string] $Worktree,
    [ValidateSet('active','completed','closed','all')]
    [string] $Location = 'active',
    [ValidateSet('summary','problem','root-cause','change-description','decisions','fixes','affected','verification','progress')]
    [string] $Section,
    [string] $Value,
    [string] $ChangeId,
    [string[]] $RelatedTaskIds,
    [switch] $AllowPotentialOverlap,
    [string] $OverlapDecision,
    [switch] $SkipProvider,
    [switch] $AdoptExistingChange,
    [switch] $AllowBranchMismatch,
    [string] $BranchMismatchReason,
    [switch] $AllowRebind,
    [string] $RebindReason,
    [ValidateSet('completed','cancelled','superseded')]
    [string] $Outcome,
    [string] $Reason,
    [string] $ProposalId,
    [string] $Principle,
    [string] $WhyItGeneralizes,
    [string] $WhenToApply,
    [string] $TradeOffs,
    [switch] $Approve,
    [int] $TargetSchemaVersion = 1,
    [switch] $RequireProvider,
    [ValidateSet('disable','export-and-disable')]
    [string] $OffboardingMode = 'disable',
    [string] $ExportPath,
    [switch] $AcknowledgeActiveTasks,
    [string] $AcknowledgementReason,
    [string] $CodexPath,
    [string] $ClaudePath,
    [switch] $AllowTestRoot
)
```

Resolve the root, import the sibling module, dispatch one command, catch categorized exceptions, compute one exit code, and call `exit` once at the bottom.

- [ ] **Step 4: Implement repository safety for alternate roots**

Production uses the default root or explicit environment setting. `MemoryRoot` is accepted for administrative relocation and tests. Before a mutating command, resolve the target and any repository root; reject a memory root inside that repository. `AllowTestRoot` permits a GUID-named directory beneath `$env:TEMP` only.

- [ ] **Step 5: Implement pre-code `check` and `claim` orchestration**

`check` resolves one project, regenerates the active index, reconciles recorded change requests, calls `Find-EngineeringOverlap`, prints concise evidence, and maps exact to `2`, possible to `3`, and no block to `0`. An index regeneration failure maps to `5` and cannot authorize coding.

`claim` repeats `check`, refuses exact evidence, and requires both `AllowPotentialOverlap` and nonblank `OverlapDecision` for possible evidence. When `AdoptExistingChange` is set, require `ChangeId`, retrieve it live, verify branch/repository, and pass normalized metadata into atomic claim. The claim function rechecks task/branch/worktree collisions under the lock.

With `-SkipProvider`, or when the project provider is `local`, `check` and `claim` skip reconciliation's provider calls and live provider/remote-head evidence, still evaluate record and local Git evidence fully, and add `warning=live-evidence-skipped` to their result lines. `AdoptExistingChange` is incompatible with `-SkipProvider` because adoption requires live verification.

- [ ] **Step 6: Implement remaining command dispatch**

- `init` calls `Initialize-EngineeringMemory`; `register-company`, `register-project`, and `resolve-project` call their matching registry operations with the exact CLI parameters.
- `resume` validates recorded/current worktree and optional explicit rebind.
- `set` and `append` update controlled semantic sections.
- `set-change` stores exact provider metadata/body.
- `reconcile` applies live project transitions.
- `close` archives with outcome/reason.
- `list` calls `Get-EngineeringTasks`, reads active by default, accepts only `active`, `completed`, `closed`, or `all`, and never mutates.
- `rebuild-index` derives the project index.
- `propose-learning` passes `TaskId`, `Title`, `Principle`, and `WhyItGeneralizes`; `approve-learning` passes `ProposalId`, the explicit `Approve` switch, `WhenToApply`, and `TradeOffs` to Task 9.
- `inventory`, `archive-project`, `offboard-company`, and `migrate` dispatch to Task 10; migration passes `TargetSchemaVersion`.
- `doctor` passes `RequireProvider`; `install-instructions` passes optional `CodexPath` and `ClaudePath` to Task 11.
- `ignore-repository` records the current repository's normalized key (or absolute path when no usable remote exists) in `ignoredRepositories` through `Add-EngineeringIgnoredRepository` under the registry lock.
- No command commits, fetches, or pushes the memory-root Git repository; versioning the vault is a manual user action.

Every project-scoped command except registration resolves the project from `RepositoryPath` before calling its operation. Global administrative commands operate only on explicit company/project IDs or the memory root and never search task content across companies.

- [ ] **Step 7: Implement stable result output**

Success example:

```text
ENGINEERING_MEMORY_RESULT command=claim status=ok company=z360 project=zscribe-v2 task=SDEV-123 exit=0
```

Blocked example:

```text
ENGINEERING_MEMORY_RESULT command=check status=blocked company=z360 project=zscribe-v2 task=SDEV-123 exit=3 reason=possible-overlap
```

Escape newline, carriage return, and spaces in result values. Human-readable detail appears before this line. Never print full record/change bodies or secrets. When a canonical mutation succeeded but its derived index remained stale after retry, emit success with `warning=index-stale`; do not misreport the canonical mutation as lost. The same pattern applies to `warning=live-evidence-skipped` (command succeeded without live provider evidence). Multiple warnings join with commas in one `warning=` value.

- [ ] **Step 8: Run the complete CLI test file**

Expected: initialization, registry, resolution, task lifecycle, overlap exit codes, result lines, and safety checks pass.

- [ ] **Step 9: Record a non-Git checkpoint**

Append: `Task 12 complete: stable CLI and pre-code check/claim workflow verified without user-maintained Markdown.`

---

### Task 13: Verify the complete portable system and activate ZScribeV2 as the first project

**Files:**
- Create: `C:\Users\User\.engineering-memory\engine\tests\EndToEnd.Tests.ps1`
- Create through CLI: `C:\Users\User\.engineering-memory\companies\z360\company.json`
- Create through CLI: `C:\Users\User\.engineering-memory\companies\z360\projects\zscribe-v2\project.json`
- Modify through installer: `C:\Users\User\.codex\AGENTS.md`
- Create or modify through installer: `C:\Users\User\.claude\CLAUDE.md`
- Modify only if verification exposes defects: engine files listed in Tasks 1-12

**Interfaces:**
- Consumes: the complete engine and CLI from Tasks 1-12.
- Produces: an initialized portable installation, registered ZScribeV2 project, shared worktree resolution, installed agent workflow, live GitHub readiness, and no project-repository changes.

- [ ] **Step 1: Write the disposable two-company end-to-end test**

Create `EndToEnd.Tests.ps1`. Under one GUID-named temporary memory root:

1. Initialize the engine.
2. Register `company-a/product-one`, `company-a/product-two`, and `company-b/product-one` using fake repository contexts with distinct normalized remotes.
3. Resolve a base clone and two linked worktrees of `company-a/product-one` to one project vault.
4. Claim `WORK-101`, add root cause, two fixes, affected files, verification, and a decision.
5. Bind a fake open change, reconcile it as merged, and assert one completed canonical record.
6. Assert neither other project can read or list `WORK-101`.
7. Create a company-local learning proposal, reject one unsanitized approval, approve one generic replacement, and assert one personal record without source identifiers.
8. Generate every active index twice and assert stable hashes.
9. Inventory all three projects and confirm no cross-project evidence.
10. Export-and-disable company A, assert company B still resolves, and inspect the ZIP manifest for company-A-only paths.
11. Run a successful injected schema migration and a failing injected migration; assert backup retention and rollback.
12. Remove only the resolved GUID-named temporary root after all assertions.

Use injected Git/provider operations. This test must not contact GitHub or create a real repository.

- [ ] **Step 2: Run the complete focused test suite**

Run each test file explicitly:

```powershell
$testRoot = 'C:\Users\User\.engineering-memory\engine\tests'
$testFiles = @(
    'Core.Tests.ps1',
    'GitContext.Tests.ps1',
    'Registry.Tests.ps1',
    'Records.Tests.ps1',
    'Providers.Tests.ps1',
    'Overlap.Tests.ps1',
    'Reconciliation.Tests.ps1',
    'Learnings.Tests.ps1',
    'Lifecycle.Tests.ps1',
    'Instructions.Tests.ps1',
    'Cli.Tests.ps1',
    'EndToEnd.Tests.ps1'
)
foreach ($testFile in $testFiles) {
    $result = Invoke-Pester -Script (Join-Path $testRoot $testFile) -PassThru
    if ($result.FailedCount -ne 0) {
        throw "$testFile failed: $($result.FailedCount) test(s)."
    }
}
```

The provider adapter's in-memory object also contains `body`; persistence deliberately removes that property from metadata and stores the body once in `change-description`. This prevents two stored copies of the description from drifting.

Expected: every focused test passes. Record actual passed counts rather than predicting totals.

- [ ] **Step 3: Capture repository safety baselines**

Before real activation, run:

```powershell
$repository = 'C:\Users\User\Programming\z360\ZScribeV2'
$beforeStatus = git -C $repository status --short
$beforeHead = git -C $repository rev-parse HEAD
$beforeBranch = git -C $repository branch --show-current
$beforeRefs = git -C $repository for-each-ref --format='%(refname) %(objectname)' refs/heads refs/remotes
$beforeWorktrees = git -C $repository worktree list --porcelain
```

Store these values only in the current execution context and final report, not in personal learnings or task records.

- [ ] **Step 4: Initialize the real portable root idempotently**

Run:

```powershell
& "$env:USERPROFILE\.engineering-memory\engine\engineering-memory.ps1" -Command init
```

Expected result line:

```text
ENGINEERING_MEMORY_RESULT command=init status=ok exit=0
```

Initialization must preserve the existing portable design file and any unrelated content already beneath the root. Also verify the vault is ready for manual versioning: `.git` exists in the memory root and `git -C "$env:USERPROFILE\.engineering-memory" remote` prints nothing. Do not create commits; committing or pushing the vault is always the user's manual action.

- [ ] **Step 5: Register Z360 and ZScribeV2 once**

Run:

```powershell
$memoryCli = "$env:USERPROFILE\.engineering-memory\engine\engineering-memory.ps1"
& $memoryCli -Command register-company -CompanyId 'z360' -DisplayName 'Z360'
& $memoryCli `
    -Command register-project `
    -CompanyId 'z360' `
    -ProjectId 'zscribe-v2' `
    -DisplayName 'ZScribeV2' `
    -RepositoryPath 'C:\Users\User\Programming\z360\ZScribeV2' `
    -Provider 'github' `
    -RemoteName 'origin'
```

Expected: one active company and one active project with repository key `github.com/ansarullahanasz360/zscribev2`. Leave `taskIdPattern` unset so SDEV, ZQA, generated local IDs, and future ticket formats remain valid.

If an exact matching registration already exists, return idempotent success. A conflicting entry must fail for manual inspection rather than overwrite it.

- [ ] **Step 6: Establish one-time GitHub CLI authentication**

This step applies only to `github`-provider projects; a project registered with the `local` provider skips it entirely.

Check:

```powershell
gh auth status --hostname github.com
```

If the status check reports no authenticated account for the repository host, run the interactive one-time command:

```powershell
gh auth login --hostname github.com --web
```

After the browser/device flow completes, rerun `gh auth status` and require success. Never place tokens, auth output, account email, or credential paths in the engineering-memory store.

- [ ] **Step 7: Install universal Codex and Claude guidance**

Run:

```powershell
& $memoryCli -Command install-instructions
```

Expected: exactly one managed block in each user-level instruction file. Verify that existing Codex mentoring/execution constraints and unrelated Claude settings remain intact.

- [ ] **Step 8: Run live health and project resolution**

Run:

```powershell
& $memoryCli -Command doctor -RepositoryPath $repository
& $memoryCli -Command resolve-project -RepositoryPath $repository
```

Expected: engine, registry, project, schemas, locks, indexes, Git context, and GitHub authentication pass; resolution returns `z360/zscribe-v2`.

- [ ] **Step 9: Verify multiple real worktrees share one project vault**

Read `git worktree list --porcelain`. Resolve the base checkout plus these currently registered linked worktrees when they still exist:

```text
C:\Users\User\Programming\z360\zscribe-appt
C:\Users\User\Programming\z360\ZScribeV2\.worktrees\booking-intake-handoff
```

If either path has been removed, select the first two existing linked worktrees printed by Git and record the substitution. Every resolution must return the same company ID, project ID, repository key, and project vault path while preserving its own current branch/worktree.

- [ ] **Step 10: Inventory existing open work without manufacturing task history**

Run:

```powershell
& $memoryCli -Command inventory -RepositoryPath $repository
```

Expected: current worktrees, branches, open GitHub PRs, and unmatched work are reported. Do not automatically create records for every historical/stale branch or teammate PR. Future `check` calls still inspect live open PRs, so unimported work remains duplicate-work evidence.

For an existing user-owned PR that will continue after activation, adopt it only when Himesh assigns that task or explicitly requests adoption. Record its exact live body and branch at that time.

- [ ] **Step 11: Verify one complete fake lifecycle outside the real project vault**

Create a new GUID-named root beneath `$env:TEMP` using the same fixture pattern as `EndToEnd.Tests.ps1` and the temporary fake `gh.cmd` from Task 12. Do not reuse the test root that the test suite already removed. Run `check`, `claim`, semantic updates, change binding, reconciliation, close, learning proposal, approval, and offboarding through the CLI. Confirm every command emits one result line and expected exit code, then remove only the resolved temporary root and fake-provider directory in `finally`.

No fake `LOCAL-VERIFY` record may remain under the real ZScribeV2 project.

- [ ] **Step 12: Prove no repository was changed**

Run:

```powershell
$afterStatus = git -C $repository status --short
$afterHead = git -C $repository rev-parse HEAD
$afterBranch = git -C $repository branch --show-current
$afterRefs = git -C $repository for-each-ref --format='%(refname) %(objectname)' refs/heads refs/remotes
$afterWorktrees = git -C $repository worktree list --porcelain

if (($beforeStatus -join "`n") -ne ($afterStatus -join "`n")) {
    throw 'ZScribeV2 git status changed during engineering-memory activation.'
}
if ($beforeHead -ne $afterHead) {
    throw 'ZScribeV2 HEAD changed during engineering-memory activation.'
}
if ($beforeBranch -ne $afterBranch) {
    throw 'ZScribeV2 branch changed during engineering-memory activation.'
}
if (($beforeRefs -join "`n") -ne ($afterRefs -join "`n")) {
    throw 'ZScribeV2 local or remote-tracking refs changed during engineering-memory activation.'
}
if (($beforeWorktrees -join "`n") -ne ($afterWorktrees -join "`n")) {
    throw 'ZScribeV2 worktree registrations changed during engineering-memory activation.'
}
```

Also search registered worktree roots for newly created `.engineering-memory` or `docs\.engineering` records and require none. Do not delete pre-existing user files encountered by this read-only check.

- [ ] **Step 13: Review the six rules and portability guarantees**

Record evidence that:

- Each project resolves to one external vault.
- Each task lifecycle produced one canonical file.
- All task mutations went through the CLI.
- Active indexes were generated from records.
- Coding authorization failed closed for conflicts, ambiguous projects, and unavailable live state.
- Records stored semantic engineering context without command/chat/diff noise.
- Company A was invisible from company B during normal work.
- The engine contained no Z360, ZScribeV2, SDEV, repository, worktree, or GitHub-organization hardcoding.
- Only explicitly approved sanitized learning text reached personal memory.
- Product repositories remained unchanged.
- Live-evidence skips surfaced as explicit `live-evidence-skipped` warnings and never silently passed for `github`-provider claims.
- The vault Git repository exists for manual versioning and the engine itself never committed, fetched, or pushed it.

- [ ] **Step 14: Record final actual results**

Append to `Execution Notes`:

- Actual Pester passed/failed counts per file
- Real health result
- GitHub authentication readiness without account details
- Registered company/project IDs and repository key
- Worktree-resolution paths checked
- Inventory counts without confidential PR bodies
- Instruction-installation result
- Repository status, HEAD, branch, refs, and worktree-registration comparison result
- Any deliberately unrun checks

Do not claim implementation complete unless every required result is evidenced.

---

## Explicitly Deferred

The initial implementation deliberately excludes:

- Cloud synchronization or shared multi-machine coordination
- A database, daemon, web dashboard, or Obsidian plugin
- GitLab, Bitbucket, or Azure DevOps adapter implementations
- Automatic copying of company task content into personal memory
- Deleting company data from disk
- Per-worktree memory files, symlinks, junctions, or repository pointers
- Full conversation, command, terminal, or diff capture
- Semantic embeddings or network AI for overlap scoring

Provider interfaces, schema versions, registry identity, and company/project boundaries make these additions possible later without changing the six core rules.

## Plan Self-Review Checklist

- The portable design's purpose, data boundaries, registry, onboarding, agent flow, task schema, provider boundary, personal learnings, offboarding, concurrency, failure behavior, verification, and scope each map to at least one task.
- Every created or modified implementation file has one responsibility in **Locked File Map**.
- Public names used by dependent tasks match **Locked Public API**.
- Every CLI command maps to a public operation and stable exit code.
- Company/project resolution happens before any task search or mutation.
- Provider calls are injected in tests and isolated from core records.
- Locks are non-nested and writes are atomic.
- No product repository file, Git commit, push, or PR is part of implementation; the engine never commits, fetches, or pushes the vault repository.
- Provider-optional paths (`local` provider, `-SkipProvider`) never fabricate live state; they downgrade to explicit warnings.
- Engine code stays PowerShell 7 compatible and test assertions stay within the portable Pester subset.
- The Phase 1 checkpoint (after Task 5) is honored before Phase 2 begins.
- Every implementation step names the required function, format, decision, and error behavior.

## Execution Notes

No implementation has been performed. Record only actual results here during task-by-task execution.

