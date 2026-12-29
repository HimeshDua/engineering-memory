$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-ReconciliationTestRoot {
    $root = Join-Path $env:TEMP ('engineering-reconciliation-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # Initialization only needs the marker; tests must never invoke real Git.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-ReconciliationProviderChange {
    param(
        [string] $Id,
        [string] $Branch,
        [ValidateSet('draft', 'open', 'merged', 'closed')][string] $State = 'open',
        [string] $Body = '',
        [string] $Title = 'Provider change',
        [string] $UpdatedAt = '2026-08-15T10:00:00.1234567+05:00',
        [string] $MergedAt = $null,
        [string] $ClosedAt = $null
    )

    if ($State -eq 'merged' -and [string]::IsNullOrWhiteSpace($MergedAt)) { $MergedAt = '2026-08-15T11:30:00.7654321+05:00' }
    if ($State -eq 'closed' -and [string]::IsNullOrWhiteSpace($ClosedAt)) { $ClosedAt = '2026-08-15T11:45:00.2345678+05:00' }
    return [pscustomobject][ordered]@{
        number = [int]$Id
        url = "https://github.test/example/product/pull/$Id"
        state = if ($State -eq 'merged') { 'MERGED' } elseif ($State -eq 'closed') { 'CLOSED' } else { 'OPEN' }
        isDraft = ($State -eq 'draft')
        headRefName = $Branch
        title = $Title
        body = $Body
        updatedAt = $UpdatedAt
        mergedAt = if ([string]::IsNullOrWhiteSpace($MergedAt)) { $null } else { $MergedAt }
        closedAt = if ([string]::IsNullOrWhiteSpace($ClosedAt)) { $null } else { $ClosedAt }
    }
}

function ConvertTo-ReconciliationAdoptedChange {
    param([pscustomobject] $RawChange)

    $state = if ($null -ne $RawChange.mergedAt) { 'merged' } elseif ([string]$RawChange.state -ieq 'closed') { 'closed' } elseif ([bool]$RawChange.isDraft) { 'draft' } else { ([string]$RawChange.state).ToLowerInvariant() }
    return [pscustomobject][ordered]@{
        provider = 'github'
        id = [string]$RawChange.number
        url = [string]$RawChange.url
        state = $state
        isDraft = [bool]$RawChange.isDraft
        sourceBranch = [string]$RawChange.headRefName
        title = [string]$RawChange.title
        body = (([string]$RawChange.body -replace "`r`n", "`n") -replace "`r", "`n") -replace "`n", "`r`n"
        updatedAt = [string]$RawChange.updatedAt
        mergedAt = $RawChange.mergedAt
        closedAt = $RawChange.closedAt
    }
}

function New-ReconciliationCommandInvoker {
    param(
        [string] $RepositoryRoot = 'C:\Clones\Product',
        [string] $RemoteUrl = 'git@github.test:example/product.git',
        [string] $CurrentBranch = 'main',
        [hashtable] $Changes = @{},
        [System.Collections.ArrayList] $Calls = $null,
        [scriptblock] $OnFirstChangeLookup = $null,
        [switch] $AuthenticationFails
    )

    $changeJson = @{}
    foreach ($key in $Changes.Keys) {
        $value = $Changes[$key]
        if ($value -is [string]) { $changeJson[[string]$key] = [string]$value }
        else { $changeJson[[string]$key] = $value | ConvertTo-Json -Depth 8 -Compress }
    }
    $changeLookupObserved = $false
    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)

        if ($null -ne $Calls) { [void]$Calls.Add([pscustomobject]@{ File = $File; Arguments = @($Arguments) }) }
        $command = $Arguments -join ' '
        if ($File -eq 'git') {
            switch ($command) {
                'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
                'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot\.git`n"; StdErr = '' } }
                'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$CurrentBranch`n"; StdErr = '' } }
                'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
                'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = "worktree $RepositoryRoot`nHEAD 111`nbranch refs/heads/$CurrentBranch`n"; StdErr = '' } }
                'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$CurrentBranch`norigin/$CurrentBranch`n"; StdErr = '' } }
                default { throw "Unexpected Git command: $command" }
            }
        }
        if ($File -eq 'gh' -and $Arguments[0] -eq 'auth') {
            if ($AuthenticationFails) { return [pscustomobject]@{ ExitCode = 1; StdOut = 'secret account'; StdErr = 'private credential path' } }
            return [pscustomobject]@{ ExitCode = 0; StdOut = 'authenticated'; StdErr = '' }
        }
        if ($File -eq 'gh' -and $Arguments[0] -eq 'pr' -and $Arguments[1] -eq 'view') {
            if (-not $changeLookupObserved -and $null -ne $OnFirstChangeLookup) {
                $changeLookupObserved = $true
                & $OnFirstChangeLookup
            }
            $identifier = [string]$Arguments[2]
            if (-not $changeJson.ContainsKey($identifier)) {
                return [pscustomobject]@{ ExitCode = 1; StdOut = 'private provider body'; StdErr = 'not found' }
            }
            $json = [string]$changeJson[$identifier]
            if ($json -eq '__NONZERO__') { return [pscustomobject]@{ ExitCode = 1; StdOut = 'private provider body'; StdErr = 'secret lookup failure' } }
            return [pscustomobject]@{ ExitCode = 0; StdOut = $json; StdErr = '' }
        }
        throw "Unexpected command: $File $command"
    }.GetNewClosure()
}

function New-ReconciliationTestProject {
    param(
        [string] $MemoryRoot,
        [string] $CompanyId = 'company-a',
        [string] $ProjectId = 'product',
        [string] $RepositoryRoot = 'C:\Clones\Product',
        [string] $Provider = 'github'
    )

    if (@((Get-EngineeringMemoryRegistry -MemoryRoot $MemoryRoot).companies | Where-Object { $_.companyId -ieq $CompanyId }).Count -eq 0) {
        Register-EngineeringCompany -CompanyId $CompanyId -DisplayName $CompanyId -MemoryRoot $MemoryRoot | Out-Null
    }
    $remoteUrl = "git@github.test:example/$ProjectId.git"
    $invoker = New-ReconciliationCommandInvoker -RepositoryRoot $RepositoryRoot -RemoteUrl $remoteUrl
    Register-EngineeringProject -CompanyId $CompanyId -ProjectId $ProjectId -DisplayName $ProjectId -RepositoryPath $RepositoryRoot -Provider $Provider -MemoryRoot $MemoryRoot -CommandInvoker $invoker | Out-Null
    return Resolve-EngineeringProject -RepositoryPath $RepositoryRoot -MemoryRoot $MemoryRoot -CommandInvoker $invoker
}

function Get-ReconciliationSection {
    param([pscustomobject] $Record, [string] $Section)

    return & (Get-Module EngineeringMemory) {
        param($Content, $Name)
        $errors = New-Object 'System.Collections.Generic.List[string]'
        $value = Get-EngineeringTaskSectionValue -Content $Content -Section $Name -Errors $errors
        if ($errors.Count -gt 0) { throw ($errors -join '; ') }
        return $value
    } ([string]$Record.Content) $Section
}

function Get-ReconciliationExactChangeBody {
    param([pscustomobject] $Record)

    $startMarker = '<!-- engineering-memory:change-description:start -->'
    $endMarker = '<!-- engineering-memory:change-description:end -->'
    $start = $Record.Content.IndexOf($startMarker, [System.StringComparison]::Ordinal)
    $valueStart = $start + $startMarker.Length
    if ($Record.Content.Substring($valueStart, 2) -eq "`r`n") { $valueStart += 2 } else { $valueStart += 1 }
    $end = $Record.Content.IndexOf($endMarker, $valueStart, [System.StringComparison]::Ordinal)
    $valueEnd = $end
    if ($Record.Content.Substring($valueEnd - 2, 2) -eq "`r`n") { $valueEnd -= 2 } else { $valueEnd -= 1 }
    return $Record.Content.Substring($valueStart, $valueEnd - $valueStart)
}

function Get-ReconciliationRecordSnapshot {
    param([pscustomobject] $Project)

    $snapshot = [ordered]@{}
    foreach ($file in @(Get-ChildItem -LiteralPath $Project.VaultPath -Filter '*.md' -File -Recurse | Where-Object { $_.Name -ne 'active-work.md' } | Sort-Object FullName)) {
        $relative = $file.FullName.Substring(([string]$Project.VaultPath).Length).TrimStart([char[]]@('\', '/'))
        $snapshot[$relative] = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($file.FullName))
    }
    return ($snapshot | ConvertTo-Json -Compress)
}

function Invoke-ReconciliationCapturingError {
    param([scriptblock] $Action)

    try {
        & $Action | Out-Null
        return $null
    } catch {
        return $_.Exception
    }
}

function New-ReconciliationFinishedTask {
    param([pscustomobject] $Project, [string] $Id, [string] $State = 'open', [string] $Outcome = 'completed')

    $change = ConvertTo-ReconciliationAdoptedChange -RawChange (New-ReconciliationProviderChange -Id $Id -Branch "fix/work-$Id" -State $State -Body 'body at finish')
    New-EngineeringTaskClaim -Project $Project -TaskId "WORK-$Id" -Title "Task $Id" -Branch "fix/work-$Id" -Worktree "C:\Worktrees\work-$Id" -AdoptedChangeRequest $change | Out-Null
    return Close-EngineeringTask -Project $Project -TaskId "WORK-$Id" -Outcome $Outcome -Reason 'Finished before the change request did'
}

Describe 'Engineering change-request reconciliation' {
    BeforeAll {
        Import-Module $modulePath -Force
    }

    BeforeEach {
        $script:memoryRoot = New-ReconciliationTestRoot
        $script:project = New-ReconciliationTestProject -MemoryRoot $script:memoryRoot
        Mock -CommandName Get-EngineeringTimestamp -ModuleName EngineeringMemory -MockWith { return '2026-08-15T10:05:00.0000000+05:00' }
    }

    AfterEach {
        & (Get-Module EngineeringMemory) { $script:EngineeringReconciliationWriteFailureInjector = $null }
        Remove-Item -LiteralPath $script:memoryRoot -Recurse -Force
    }

    It 'exports reconciliation operations while keeping validation helpers private' {
        $module = Get-Module EngineeringMemory
        @($module.ExportedFunctions.Keys) -contains 'Set-EngineeringChangeRequest' | Should Be $true
        @($module.ExportedFunctions.Keys) -contains 'Invoke-EngineeringReconciliation' | Should Be $true
        @($module.ExportedFunctions.Keys) -contains 'ConvertTo-EngineeringStoredChangeRequest' | Should Be $false
    }

    It 'adopts one verified open change into one canonical task with one exact body copy' {
        $raw = New-ReconciliationProviderChange -Id '101' -Branch 'fix/work-101' -Body "  leading`nbody $([char]0x2603)  " -Title 'Adopt existing work'
        $change = ConvertTo-ReconciliationAdoptedChange -RawChange $raw

        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-101' -Title 'Adopt existing work' -Branch 'fix/work-101' -Worktree 'C:\Worktrees\work-101' -AdoptedChangeRequest $change

        $record.Metadata.status | Should Be 'change_open'
        $record.Metadata.changeRequest.id | Should Be '101'
        @($record.Metadata.changeRequest.PSObject.Properties.Name) -contains 'body' | Should Be $false
        (Get-ReconciliationExactChangeBody -Record $record) | Should Be "  leading`r`nbody $([char]0x2603)  "
        ([regex]::Matches($record.Content, [regex]::Escape("  leading`r`nbody $([char]0x2603)  "))).Count | Should Be 1

        $duplicateRaw = New-ReconciliationProviderChange -Id '101' -Branch 'fix/work-102'
        $duplicate = ConvertTo-ReconciliationAdoptedChange -RawChange $duplicateRaw
        $error = Invoke-ReconciliationCapturingError { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-102' -Title 'Duplicate adoption' -Branch 'fix/work-102' -Worktree 'C:\Worktrees\work-102' -AdoptedChangeRequest $duplicate }
        $error.Message | Should Match 'change.*101.*already'
        @(Get-EngineeringTasks -Project $script:project -Location all).Count | Should Be 1
    }

    It 'rejects adoption unless the verified source branch equals the claim branch' {
        $change = ConvertTo-ReconciliationAdoptedChange -RawChange (New-ReconciliationProviderChange -Id '102' -Branch 'fix/different')

        $error = Invoke-ReconciliationCapturingError { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-102' -Title 'Wrong branch' -Branch 'fix/work-102' -Worktree 'C:\Worktrees\work-102' -AdoptedChangeRequest $change }

        $error.Message | Should Match 'source branch'
        @(Get-EngineeringTasks -Project $script:project -Location all).Count | Should Be 0
    }

    It 'binds an open change by ID with normalized metadata and the exact body once' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-201' -Title 'Bind change' -Branch 'fix/work-201' -Worktree 'C:\Worktrees\work-201' | Out-Null
        $raw = New-ReconciliationProviderChange -Id '201' -Branch 'fix/work-201' -Body " first`nsecond  "
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-201' -Changes @{ '201' = $raw }

        $record = Set-EngineeringChangeRequest -Project $script:project -TaskId 'WORK-201' -ChangeId '201' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        $record.Metadata.status | Should Be 'change_open'
        $record.Metadata.changeRequest.id | Should Be '201'
        $record.Metadata.changeRequest.state | Should Be 'open'
        @($record.Metadata.changeRequest.PSObject.Properties.Name) -contains 'body' | Should Be $false
        (Get-ReconciliationExactChangeBody -Record $record) | Should Be " first`r`nsecond  "
        ([regex]::Matches($record.Content, [regex]::Escape(" first`r`nsecond  "))).Count | Should Be 1
    }

    It 'binds by the current branch when no change ID is supplied' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-202' -Title 'Branch binding' -Branch 'fix/work-202' -Worktree 'C:\Worktrees\work-202' | Out-Null
        $calls = New-Object System.Collections.ArrayList
        $raw = New-ReconciliationProviderChange -Id '202' -Branch 'fix/work-202'
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-202' -Changes @{ 'fix/work-202' = $raw } -Calls $calls

        $record = Set-EngineeringChangeRequest -Project $script:project -TaskId 'WORK-202' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        $record.Metadata.changeRequest.id | Should Be '202'
        @($calls | Where-Object { $_.File -eq 'gh' -and $_.Arguments[0] -eq 'pr' })[0].Arguments[2] | Should Be 'fix/work-202'
    }

    It 'requires explicit nonblank reasoning for a branch mismatch and records it only once' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-203' -Title 'Mismatch binding' -Branch 'fix/work-203' -Worktree 'C:\Worktrees\work-203' | Out-Null
        $raw = New-ReconciliationProviderChange -Id '203' -Branch 'fix/provider-branch'
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-203' -Changes @{ '203' = $raw }
        $before = Get-ReconciliationRecordSnapshot -Project $script:project

        $rejected = Invoke-ReconciliationCapturingError { Set-EngineeringChangeRequest -Project $script:project -TaskId 'WORK-203' -ChangeId '203' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }
        $rejected.Message | Should Match 'branch mismatch'
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
        $blank = Invoke-ReconciliationCapturingError { Set-EngineeringChangeRequest -Project $script:project -TaskId 'WORK-203' -ChangeId '203' -RepositoryPath 'C:\Clones\Product' -AllowBranchMismatch $true -BranchMismatchReason ' ' -CommandInvoker $invoker }
        $blank.Message | Should Match 'reason'

        $first = Set-EngineeringChangeRequest -Project $script:project -TaskId 'WORK-203' -ChangeId '203' -RepositoryPath 'C:\Clones\Product' -AllowBranchMismatch $true -BranchMismatchReason 'Provider retained the original branch name.' -CommandInvoker $invoker
        $second = Set-EngineeringChangeRequest -Project $script:project -TaskId 'WORK-203' -ChangeId '203' -RepositoryPath 'C:\Clones\Product' -AllowBranchMismatch $true -BranchMismatchReason 'Provider retained the original branch name.' -CommandInvoker $invoker
        @((Get-ReconciliationSection -Record $second -Section progress) -split "`r`n" | Where-Object { $_ -match 'Provider retained the original branch name' }).Count | Should Be 1
        $second.Content | Should Be $first.Content
    }

    It 'keeps draft changes active and makes an unchanged open refresh byte-for-byte idempotent' {
        $draftRaw = New-ReconciliationProviderChange -Id '301' -Branch 'fix/work-301' -State draft -Body 'draft body'
        $draft = ConvertTo-ReconciliationAdoptedChange -RawChange $draftRaw
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-301' -Title 'Draft lifecycle' -Branch 'fix/work-301' -Worktree 'C:\Worktrees\work-301' -AdoptedChangeRequest $draft
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-301' -Changes @{ '301' = $draftRaw }
        $before = Get-ReconciliationRecordSnapshot -Project $script:project

        $result = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        $result.TransitionCount | Should Be 0
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
        $active = @(Get-EngineeringTasks -Project $script:project -Location active)
        $active.Count | Should Be 1
        $active[0].Metadata.status | Should Be 'change_open'
        $active[0].Metadata.changeRequest.state | Should Be 'draft'
    }

    It 'uses the exact provider mergedAt and archives a merged change under its merged year' {
        $openRaw = New-ReconciliationProviderChange -Id '401' -Branch 'fix/work-401' -Body 'open body'
        $open = ConvertTo-ReconciliationAdoptedChange -RawChange $openRaw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-401' -Title 'Merged lifecycle' -Branch 'fix/work-401' -Worktree 'C:\Worktrees\work-401' -AdoptedChangeRequest $open | Out-Null
        $mergedAt = '2027-01-02T03:04:05.1234567+05:00'
        $mergedRaw = New-ReconciliationProviderChange -Id '401' -Branch 'fix/work-401' -State merged -Body "merged`nbody" -MergedAt $mergedAt
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-401' -Changes @{ '401' = $mergedRaw }

        $result = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        $result.TransitionCount | Should Be 1
        @(Get-EngineeringTasks -Project $script:project -Location active).Count | Should Be 0
        $completed = @(Get-EngineeringTasks -Project $script:project -Location completed)
        $completed.Count | Should Be 1
        $completed[0].Metadata.status | Should Be 'completed'
        $completed[0].Metadata.completedAt | Should Be $mergedAt
        $completed[0].Metadata.changeRequest.state | Should Be 'merged'
        (Get-ReconciliationExactChangeBody -Record $completed[0]) | Should Be "merged`r`nbody"
        $completed[0].Path | Should Match '[\\/]completed[\\/]2027[\\/]WORK-401\.md$'
        @((Get-ReconciliationSection -Record $completed[0] -Section progress) -split "`r`n" | Where-Object { $_ -match 'Change request merged' }).Count | Should Be 1
    }

    It 'retains a closed-unmerged task for review and appends one idempotent progress event' {
        $openRaw = New-ReconciliationProviderChange -Id '402' -Branch 'fix/work-402'
        $open = ConvertTo-ReconciliationAdoptedChange -RawChange $openRaw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-402' -Title 'Closed lifecycle' -Branch 'fix/work-402' -Worktree 'C:\Worktrees\work-402' -AdoptedChangeRequest $open | Out-Null
        $closedRaw = New-ReconciliationProviderChange -Id '402' -Branch 'fix/work-402' -State closed -Body 'closed body'
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-402' -Changes @{ '402' = $closedRaw }

        $first = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker
        $afterFirst = Get-ReconciliationRecordSnapshot -Project $script:project
        $second = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker
        $record = @(Get-EngineeringTasks -Project $script:project -Location active)[0]

        $first.TransitionCount | Should Be 1
        $second.TransitionCount | Should Be 0
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $afterFirst
        $record.Metadata.status | Should Be 'closed_unmerged'
        @((Get-ReconciliationSection -Record $record -Section progress) -split "`r`n" | Where-Object { $_ -match 'closed without merge' }).Count | Should Be 1
    }

    It 'moves a closed draft change to closed_unmerged instead of keeping it active' {
        $draftRaw = New-ReconciliationProviderChange -Id '403' -Branch 'fix/work-403' -State draft
        $draft = ConvertTo-ReconciliationAdoptedChange -RawChange $draftRaw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-403' -Title 'Closed draft lifecycle' -Branch 'fix/work-403' -Worktree 'C:\Worktrees\work-403' -AdoptedChangeRequest $draft | Out-Null
        $closedDraftRaw = New-ReconciliationProviderChange -Id '403' -Branch 'fix/work-403' -State closed
        $closedDraftRaw.isDraft = $true
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-403' -Changes @{ '403' = $closedDraftRaw }

        $result = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker
        $record = @(Get-EngineeringTasks -Project $script:project -Location active)[0]

        $result.TransitionCount | Should Be 1
        $record.Metadata.status | Should Be 'closed_unmerged'
        $record.Metadata.changeRequest.state | Should Be 'closed'
        $record.Metadata.changeRequest.closedAt | Should Not BeNullOrEmpty
    }

    It 'archives a change that was merged while it was still a draft' {
        $draft = ConvertTo-ReconciliationAdoptedChange -RawChange (New-ReconciliationProviderChange -Id '404' -Branch 'fix/work-404' -State draft)
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-404' -Title 'Merged draft lifecycle' -Branch 'fix/work-404' -Worktree 'C:\Worktrees\work-404' -AdoptedChangeRequest $draft | Out-Null
        $mergedDraftRaw = New-ReconciliationProviderChange -Id '404' -Branch 'fix/work-404' -State merged
        $mergedDraftRaw.isDraft = $true
        $invoker = New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-404' -Changes @{ '404' = $mergedDraftRaw }

        $result = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        $result.TransitionCount | Should Be 1
        $completed = @(Get-EngineeringTasks -Project $script:project -Location completed)
        $completed.Count | Should Be 1
        $completed[0].Metadata.status | Should Be 'completed'
        $completed[0].Metadata.changeRequest.state | Should Be 'merged'
        $completed[0].Metadata.changeRequest.isDraft | Should Be $true
    }

    It 'fails closed for authentication, lookup, malformed-object, or provider-state failures' {
        $openRaw = New-ReconciliationProviderChange -Id '501' -Branch 'fix/work-501'
        $open = ConvertTo-ReconciliationAdoptedChange -RawChange $openRaw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-501' -Title 'Failure lifecycle' -Branch 'fix/work-501' -Worktree 'C:\Worktrees\work-501' -AdoptedChangeRequest $open | Out-Null
        $before = Get-ReconciliationRecordSnapshot -Project $script:project
        $badState = New-ReconciliationProviderChange -Id '501' -Branch 'fix/work-501'
        $badState.state = 'UNKNOWN'
        $cases = @(
            (New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-501' -Changes @{} -AuthenticationFails),
            (New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-501' -Changes @{ '501' = '__NONZERO__' }),
            (New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-501' -Changes @{ '501' = '{"number":501}' }),
            (New-ReconciliationCommandInvoker -CurrentBranch 'fix/work-501' -Changes @{ '501' = $badState })
        )

        foreach ($invoker in $cases) {
            $error = Invoke-ReconciliationCapturingError { Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }
            $error | Should Not Be $null
            $error.Data['ExitCategory'] | Should Be 4
            $error.Message | Should Not Match 'secret|private provider body|credential'
            (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
        }
    }

    It 'does not mutate any record when one lookup in a project fails' {
        foreach ($id in @('601', '602')) {
            $raw = New-ReconciliationProviderChange -Id $id -Branch "fix/work-$id"
            $change = ConvertTo-ReconciliationAdoptedChange -RawChange $raw
            New-EngineeringTaskClaim -Project $script:project -TaskId "WORK-$id" -Title "Task $id" -Branch "fix/work-$id" -Worktree "C:\Worktrees\work-$id" -AdoptedChangeRequest $change | Out-Null
        }
        $closed = New-ReconciliationProviderChange -Id '601' -Branch 'fix/work-601' -State closed
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '601' = $closed; '602' = '__NONZERO__' }
        $before = Get-ReconciliationRecordSnapshot -Project $script:project

        $error = Invoke-ReconciliationCapturingError { Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }

        $error.Data['ExitCategory'] | Should Be 4
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
    }

    It 'returns zero transitions for a stable GitHub project with no bound tasks' {
        $invoker = New-ReconciliationCommandInvoker
        $before = Get-ReconciliationRecordSnapshot -Project $script:project

        $result = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        $result.Skipped | Should Be $false
        $result.TransitionCount | Should Be 0
        @($result.Records).Count | Should Be 0
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
    }

    It 'fails closed when the active bound-task membership changes during provider reads' {
        $firstRaw = New-ReconciliationProviderChange -Id '611' -Branch 'fix/work-611' -Body 'original body'
        $firstChange = ConvertTo-ReconciliationAdoptedChange -RawChange $firstRaw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-611' -Title 'Original task' -Branch 'fix/work-611' -Worktree 'C:\Worktrees\work-611' -AdoptedChangeRequest $firstChange | Out-Null

        $secondRaw = New-ReconciliationProviderChange -Id '612' -Branch 'fix/work-612' -Body 'concurrent body'
        $secondChange = ConvertTo-ReconciliationAdoptedChange -RawChange $secondRaw
        $projectForRace = $script:project
        $raceState = [pscustomobject]@{ SnapshotAfterConcurrentClaim = $null; Error = $null }
        $onFirstLookup = {
            try {
                New-EngineeringTaskClaim -Project $projectForRace -TaskId 'WORK-612' -Title 'Concurrent task' -Branch 'fix/work-612' -Worktree 'C:\Worktrees\work-612' -AdoptedChangeRequest $secondChange | Out-Null
                $snapshot = [ordered]@{}
                foreach ($file in @(Get-ChildItem -LiteralPath $projectForRace.VaultPath -Filter '*.md' -File -Recurse | Where-Object { $_.Name -ne 'active-work.md' } | Sort-Object FullName)) {
                    $relative = $file.FullName.Substring(([string]$projectForRace.VaultPath).Length).TrimStart([char[]]@('\', '/'))
                    $snapshot[$relative] = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($file.FullName))
                }
                $raceState.SnapshotAfterConcurrentClaim = $snapshot | ConvertTo-Json -Compress
            } catch {
                $raceState.Error = $_.Exception.Message
                throw
            }
        }.GetNewClosure()
        $closedFirst = New-ReconciliationProviderChange -Id '611' -Branch 'fix/work-611' -State closed -Body 'changed body'
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '611' = $closedFirst } -OnFirstChangeLookup $onFirstLookup

        $error = Invoke-ReconciliationCapturingError { Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }

        $error | Should Not Be $null
        $raceState.Error | Should Be $null
        $error.Message | Should Match 'membership changed'
        $raceState.SnapshotAfterConcurrentClaim | Should Not Be $null
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $raceState.SnapshotAfterConcurrentClaim
        $records = @(Get-EngineeringTasks -Project $script:project -Location active)
        $records.Count | Should Be 2
        @($records | Where-Object { $_.Metadata.taskId -eq 'WORK-611' })[0].Metadata.status | Should Be 'change_open'
    }

    It 'fails closed when the final active bound task is removed during provider reads' {
        $raw = New-ReconciliationProviderChange -Id '613' -Branch 'fix/work-613' -Body 'original body'
        $change = ConvertTo-ReconciliationAdoptedChange -RawChange $raw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-613' -Title 'Final active task' -Branch 'fix/work-613' -Worktree 'C:\Worktrees\work-613' -AdoptedChangeRequest $change | Out-Null

        $projectForRace = $script:project
        $raceState = [pscustomobject]@{ SnapshotAfterRemoval = $null; Error = $null }
        $onFirstLookup = {
            try {
                Close-EngineeringTask -Project $projectForRace -TaskId 'WORK-613' -Outcome cancelled -Reason 'Concurrent cancellation.' | Out-Null
                $snapshot = [ordered]@{}
                foreach ($file in @(Get-ChildItem -LiteralPath $projectForRace.VaultPath -Filter '*.md' -File -Recurse | Where-Object { $_.Name -ne 'active-work.md' } | Sort-Object FullName)) {
                    $relative = $file.FullName.Substring(([string]$projectForRace.VaultPath).Length).TrimStart([char[]]@('\', '/'))
                    $snapshot[$relative] = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($file.FullName))
                }
                $raceState.SnapshotAfterRemoval = $snapshot | ConvertTo-Json -Compress
            } catch {
                $raceState.Error = $_.Exception.Message
                throw
            }
        }.GetNewClosure()
        $providerState = New-ReconciliationProviderChange -Id '613' -Branch 'fix/work-613' -State closed -Body 'changed body'
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '613' = $providerState } -OnFirstChangeLookup $onFirstLookup

        $error = Invoke-ReconciliationCapturingError { Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }

        $error | Should Not Be $null
        $raceState.Error | Should Be $null
        $error.Message | Should Match 'membership changed'
        $raceState.SnapshotAfterRemoval | Should Not Be $null
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $raceState.SnapshotAfterRemoval
        @(Get-EngineeringTasks -Project $script:project -Location active).Count | Should Be 0
        $closed = @(Get-EngineeringTasks -Project $script:project -Location closed)
        $closed.Count | Should Be 1
        $closed[0].Metadata.status | Should Be 'cancelled'
    }

    It 'rolls every canonical write back when a later reconciliation write fails' {
        $changes = @{}
        foreach ($id in @('701', '702')) {
            $raw = New-ReconciliationProviderChange -Id $id -Branch "fix/work-$id" -Body 'old body'
            $change = ConvertTo-ReconciliationAdoptedChange -RawChange $raw
            New-EngineeringTaskClaim -Project $script:project -TaskId "WORK-$id" -Title "Task $id" -Branch "fix/work-$id" -Worktree "C:\Worktrees\work-$id" -AdoptedChangeRequest $change | Out-Null
            $changes[$id] = New-ReconciliationProviderChange -Id $id -Branch "fix/work-$id" -Body 'new body' -UpdatedAt "2026-08-15T12:0$($id.Substring(2)):00Z"
        }
        $invoker = New-ReconciliationCommandInvoker -Changes $changes
        $before = Get-ReconciliationRecordSnapshot -Project $script:project
        & (Get-Module EngineeringMemory) {
            $script:reconciliationWriteCount = 0
            $script:EngineeringReconciliationWriteFailureInjector = {
                $script:reconciliationWriteCount++
                if ($script:reconciliationWriteCount -eq 2) { throw 'simulated canonical write failure' }
            }
        }

        $error = Invoke-ReconciliationCapturingError { Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }

        $error.Message | Should Match 'simulated canonical write failure'
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
    }

    It 'reads and mutates only the resolved project vault' {
        $other = New-ReconciliationTestProject -MemoryRoot $script:memoryRoot -CompanyId 'company-b' -ProjectId 'secret' -RepositoryRoot 'C:\Clones\Secret'
        $otherRaw = New-ReconciliationProviderChange -Id '801' -Branch 'fix/secret-801'
        $otherChange = ConvertTo-ReconciliationAdoptedChange -RawChange $otherRaw
        New-EngineeringTaskClaim -Project $other -TaskId 'SECRET-801' -Title 'Secret task' -Branch 'fix/secret-801' -Worktree 'C:\Worktrees\secret-801' -AdoptedChangeRequest $otherChange | Out-Null
        $primaryRaw = New-ReconciliationProviderChange -Id '802' -Branch 'fix/work-802'
        $primaryChange = ConvertTo-ReconciliationAdoptedChange -RawChange $primaryRaw
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-802' -Title 'Primary task' -Branch 'fix/work-802' -Worktree 'C:\Worktrees\work-802' -AdoptedChangeRequest $primaryChange | Out-Null
        $otherBefore = Get-ReconciliationRecordSnapshot -Project $other
        $calls = New-Object System.Collections.ArrayList
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '802' = (New-ReconciliationProviderChange -Id '802' -Branch 'fix/work-802' -State closed) } -Calls $calls

        Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker | Out-Null

        (Get-ReconciliationRecordSnapshot -Project $other) | Should Be $otherBefore
        @($calls | Where-Object { $_.File -eq 'gh' -and $_.Arguments[0] -eq 'pr' -and $_.Arguments[2] -eq '801' }).Count | Should Be 0
    }

    It 'skips local and explicit-skip projects with one warning and no native calls or mutations' {
        $local = New-ReconciliationTestProject -MemoryRoot $script:memoryRoot -ProjectId 'local-product' -RepositoryRoot 'C:\Clones\LocalProduct' -Provider local
        New-EngineeringTaskClaim -Project $local -TaskId 'LOCAL-901' -Title 'Local task' -Branch 'fix/local-901' -Worktree 'C:\Worktrees\local-901' | Out-Null
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-902' -Title 'Skipped task' -Branch 'fix/work-902' -Worktree 'C:\Worktrees\work-902' | Out-Null
        $calls = New-Object System.Collections.ArrayList
        $invoker = New-ReconciliationCommandInvoker -Calls $calls -AuthenticationFails
        $localBefore = Get-ReconciliationRecordSnapshot -Project $local
        $githubBefore = Get-ReconciliationRecordSnapshot -Project $script:project

        $localResult = Invoke-EngineeringReconciliation -Project $local -RepositoryPath 'C:\Clones\LocalProduct' -CommandInvoker $invoker
        $skipResult = Invoke-EngineeringReconciliation -Project $script:project -RepositoryPath 'C:\Clones\Product' -SkipProvider $true -CommandInvoker $invoker

        $localResult.Skipped | Should Be $true
        $localResult.TransitionCount | Should Be 0
        $localResult.Warning | Should Be 'live-evidence-skipped'
        $skipResult.Skipped | Should Be $true
        $skipResult.TransitionCount | Should Be 0
        $skipResult.Warning | Should Be 'live-evidence-skipped'
        $calls.Count | Should Be 0
        (Get-ReconciliationRecordSnapshot -Project $local) | Should Be $localBefore
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $githubBefore
    }

    It 'refreshes the change state of finished records and nothing else' {
        $merged = New-ReconciliationFinishedTask -Project $script:project -Id '911'
        $closed = New-ReconciliationFinishedTask -Project $script:project -Id '912' -State draft -Outcome superseded
        $closedRaw = New-ReconciliationProviderChange -Id '912' -Branch 'fix/work-912' -State closed -Body 'edited later'
        $closedRaw.isDraft = $true
        $invoker = New-ReconciliationCommandInvoker -Changes @{
            '911' = (New-ReconciliationProviderChange -Id '911' -Branch 'fix/work-911' -State merged -Body 'edited later')
            '912' = $closedRaw
        }

        $first = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker
        $afterFirst = Get-ReconciliationRecordSnapshot -Project $script:project
        $second = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        (@($first.Refreshed | Sort-Object TaskId | ForEach-Object { "$($_.TaskId) $($_.From) $($_.To)" }) -join ', ') | Should Be 'WORK-911 open merged, WORK-912 draft closed'
        @($first.Failed).Count | Should Be 0
        @($second.Refreshed).Count | Should Be 0
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $afterFirst
        $updated = @(Get-EngineeringTasks -Project $script:project -Location completed)[0]
        $updated.Path | Should Be $merged.Path
        $updated.Metadata.status | Should Be 'completed'
        $updated.Metadata.completedAt | Should Be $merged.Metadata.completedAt
        $updated.Metadata.changeRequest.state | Should Be 'merged'
        $updated.Metadata.changeRequest.mergedAt | Should Be '2026-08-15T11:30:00.7654321+05:00'
        (Get-ReconciliationExactChangeBody -Record $updated) | Should Be 'body at finish'
        @((Get-ReconciliationSection -Record $updated -Section progress) -split "`r`n" | Where-Object { $_ -match 'Change request state refreshed: open to merged\.' }).Count | Should Be 1
        $superseded = @(Get-EngineeringTasks -Project $script:project -Location closed)[0]
        $superseded.Path | Should Be $closed.Path
        $superseded.Metadata.status | Should Be 'superseded'
        $superseded.Metadata.changeRequest.state | Should Be 'closed'
    }

    It 'refreshes a finished record whose change was merged while it was still a draft' {
        New-ReconciliationFinishedTask -Project $script:project -Id '913' -State draft | Out-Null
        $mergedDraftRaw = New-ReconciliationProviderChange -Id '913' -Branch 'fix/work-913' -State merged
        $mergedDraftRaw.isDraft = $true
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '913' = $mergedDraftRaw }

        $result = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        @($result.Failed).Count | Should Be 0
        (@($result.Refreshed | ForEach-Object { "$($_.TaskId) $($_.From) $($_.To)" }) -join ',') | Should Be 'WORK-913 draft merged'
        @(Get-EngineeringTasks -Project $script:project -Location completed)[0].Metadata.changeRequest.state | Should Be 'merged'
    }

    It 'leaves active and already final records alone without asking the provider about them' {
        $activeChange = ConvertTo-ReconciliationAdoptedChange -RawChange (New-ReconciliationProviderChange -Id '921' -Branch 'fix/work-921')
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-921' -Title 'Active task' -Branch 'fix/work-921' -Worktree 'C:\Worktrees\work-921' -AdoptedChangeRequest $activeChange | Out-Null
        New-ReconciliationFinishedTask -Project $script:project -Id '922' | Out-Null
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '922' = (New-ReconciliationProviderChange -Id '922' -Branch 'fix/work-922' -State merged) }
        Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker | Out-Null
        $before = Get-ReconciliationRecordSnapshot -Project $script:project
        $calls = New-Object System.Collections.ArrayList
        $counting = New-ReconciliationCommandInvoker -Calls $calls

        $result = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $counting

        @($result.Refreshed).Count | Should Be 0
        @($calls | Where-Object { $_.File -eq 'gh' -and $_.Arguments[0] -eq 'pr' }).Count | Should Be 0
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
    }

    It 'saves the finished records it could verify and names the ones it could not' {
        foreach ($id in @('931', '932')) { New-ReconciliationFinishedTask -Project $script:project -Id $id | Out-Null }
        $invoker = New-ReconciliationCommandInvoker -Changes @{ '931' = '__NONZERO__'; '932' = (New-ReconciliationProviderChange -Id '932' -Branch 'fix/work-932' -State merged) }

        $result = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        (@($result.Refreshed | ForEach-Object { $_.TaskId }) -join ',') | Should Be 'WORK-932'
        (@($result.Failed | ForEach-Object { $_.TaskId }) -join ',') | Should Be 'WORK-931'
        $states = @(Get-EngineeringTasks -Project $script:project -Location completed | Sort-Object { $_.Metadata.taskId } | ForEach-Object { $_.Metadata.changeRequest.state })
        ($states -join ',') | Should Be 'open,merged'
    }

    It 'refreshes one named finished record, even a closed one, and refuses other task IDs' {
        New-ReconciliationFinishedTask -Project $script:project -Id '942' | Out-Null
        $closing = New-ReconciliationCommandInvoker -Changes @{ '942' = (New-ReconciliationProviderChange -Id '942' -Branch 'fix/work-942' -State closed) }
        Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $closing | Out-Null
        New-ReconciliationFinishedTask -Project $script:project -Id '941' | Out-Null
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-943' -Title 'Active task' -Branch 'fix/work-943' -Worktree 'C:\Worktrees\work-943' | Out-Null
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-944' -Title 'No change request' -Branch 'fix/work-944' -Worktree 'C:\Worktrees\work-944' | Out-Null
        Close-EngineeringTask -Project $script:project -TaskId 'WORK-944' -Outcome completed -Reason 'Done without a change request' | Out-Null
        $invoker = New-ReconciliationCommandInvoker -Changes @{
            '941' = (New-ReconciliationProviderChange -Id '941' -Branch 'fix/work-941' -State merged)
            '942' = (New-ReconciliationProviderChange -Id '942' -Branch 'fix/work-942' -State merged)
        }

        $result = Update-EngineeringFinishedChangeRequest -Project $script:project -TaskId 'work-942' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker

        (@($result.Refreshed | ForEach-Object { "$($_.TaskId) $($_.From) $($_.To)" }) -join ',') | Should Be 'WORK-942 closed merged'
        $before = Get-ReconciliationRecordSnapshot -Project $script:project
        foreach ($case in @(@('WORK-943', 'still active'), @('WORK-944', 'has no change request'), @('WORK-999', 'was not found'))) {
            $error = Invoke-ReconciliationCapturingError { Update-EngineeringFinishedChangeRequest -Project $script:project -TaskId $case[0] -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker }
            $error.Message | Should Match $case[1]
        }
        (Get-ReconciliationRecordSnapshot -Project $script:project) | Should Be $before
    }

    It 'still names the saved finished records when a later one cannot be written' {
        $changes = @{}
        foreach ($id in @('951', '952')) {
            New-ReconciliationFinishedTask -Project $script:project -Id $id | Out-Null
            $changes[$id] = New-ReconciliationProviderChange -Id $id -Branch "fix/work-$id" -State merged
        }
        & (Get-Module EngineeringMemory) {
            $script:refreshWriteCount = 0
            $script:EngineeringReconciliationWriteFailureInjector = {
                $script:refreshWriteCount++
                if ($script:refreshWriteCount -eq 2) { throw 'simulated refresh write failure' }
            }
        }

        $result = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-ReconciliationCommandInvoker -Changes $changes)

        @($result.Refreshed).Count | Should Be 1
        @($result.Failed).Count | Should Be 1
        $result.Failed[0].Reason | Should Match 'simulated refresh write failure'
        $saved = @(Get-EngineeringTasks -Project $script:project -Location completed | Where-Object { $_.Metadata.changeRequest.state -eq 'merged' })
        $saved.Count | Should Be 1
        $saved[0].Metadata.taskId | Should Be $result.Refreshed[0].TaskId
    }

    It 'never puts a merged finished record back to an older state read before the merge' {
        New-ReconciliationFinishedTask -Project $script:project -Id '961' -State draft | Out-Null
        $target = $script:project
        $mergedInvoker = New-ReconciliationCommandInvoker -Changes @{ '961' = (New-ReconciliationProviderChange -Id '961' -Branch 'fix/work-961' -State merged) }
        $otherSession = { Update-EngineeringFinishedChangeRequest -Project $target -RepositoryPath 'C:\Clones\Product' -CommandInvoker $mergedInvoker | Out-Null }.GetNewClosure()
        $staleInvoker = New-ReconciliationCommandInvoker -Changes @{ '961' = (New-ReconciliationProviderChange -Id '961' -Branch 'fix/work-961' -State open) } -OnFirstChangeLookup $otherSession

        $result = Update-EngineeringFinishedChangeRequest -Project $script:project -RepositoryPath 'C:\Clones\Product' -CommandInvoker $staleInvoker

        @($result.Refreshed).Count | Should Be 0
        @($result.Failed).Count | Should Be 0
        @(Get-EngineeringTasks -Project $script:project -Location completed)[0].Metadata.changeRequest.state | Should Be 'merged'
    }
}
