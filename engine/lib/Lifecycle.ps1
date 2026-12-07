Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$script:EngineeringLifecycleCopyFailureInjector = $null
$script:EngineeringLifecyclePreflightInjector = $null
$script:EngineeringLifecycleArchiveFailureInjector = $null
$script:EngineeringLifecycleRestoreFailureInjector = $null
$script:EngineeringLifecycleExportArchiveInjector = $null
$script:EngineeringLifecycleMigrationPrepareFailureInjector = $null
$script:EngineeringLifecycleMigrationSwapFailureInjector = $null
$script:EngineeringLifecycleMaintenanceGateInjector = $null
$script:EngineeringLifecycleRegistryCommitInjector = $null

function New-EngineeringLifecycleException {
    param([Parameter(Mandatory = $true)][string] $Message)

    $exception = New-Object System.InvalidOperationException($Message)
    $exception.Data['ExitCategory'] = 5
    return $exception
}

function Get-EngineeringLifecycleSha256 {
    param([Parameter(Mandatory = $true)][string] $Path)

    # Do not depend on cmdlet auto-loading: this is used by persistence guards in
    # both Windows PowerShell 5.1 and PowerShell 7.
    $stream = [IO.File]::OpenRead($Path)
    $algorithm = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($algorithm.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
    finally { $algorithm.Dispose(); $stream.Dispose() }
}

function New-EngineeringLifecycleProject {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Company,
        [Parameter(Mandatory = $true)][pscustomobject] $ProjectEntry,
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][pscustomobject] $Settings
    )

    return [pscustomobject]@{
        Company = $Company
        Project = $ProjectEntry
        MemoryRoot = $MemoryRoot
        VaultPath = Join-Path $MemoryRoot ([string]$ProjectEntry.vaultRelativePath)
        Settings = $Settings
        RegistryEntry = $ProjectEntry
        GitContext = $null
    }
}

function Get-EngineeringLifecycleActiveTasks {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        return @(Get-EngineeringTasksUnlocked -Project $Project -Location active)
    }
}

function Invoke-EngineeringLifecycleInjector {
    param([Parameter(Mandatory = $true)][string] $Name, [object[]] $Arguments = @())
    $injector = Get-Variable -Scope Script -Name $Name -ValueOnly -ErrorAction SilentlyContinue
    if ($null -ne $injector) { & $injector @Arguments }
}

function Get-EngineeringLifecycleTaskSnapshot {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return @(Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        $records = @(Get-EngineeringTasksUnlocked -Project $Project -Location all)
        return [pscustomobject]@{
            CompanyId = [string]$Project.Company.companyId
            ProjectId = [string]$Project.Project.projectId
            ActiveTasks = @($records | Where-Object { [string]$_.Metadata.status -in @($Project.Settings.activeStatuses) })
            AllTasks = @($records)
            Files = @($records | ForEach-Object { [pscustomobject]@{ Path = [string]$_.Path; Hash = Get-EngineeringLifecycleSha256 -Path $_.Path } })
        }
    })
}

function Test-EngineeringLifecycleTaskSnapshot {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project, [Parameter(Mandatory = $true)][pscustomobject] $Snapshot)
    # This deliberately avoids acquiring a project lock beneath the registry lock. Atomic task writes
    # make each observed file coherent; an added, removed, or changed canonical record fails closed.
    $records = @(Get-EngineeringTaskRecordFiles -Project $Project)
    if ($records.Count -ne @($Snapshot.Files).Count) { return $false }
    $expected = @{}; foreach ($file in @($Snapshot.Files)) { $expected[[IO.Path]::GetFullPath([string]$file.Path)] = [string]$file.Hash }
    foreach ($file in $records) {
        $path = [IO.Path]::GetFullPath($file.FullName)
        if (-not $expected.ContainsKey($path)) { return $false }
        if ((Get-EngineeringLifecycleSha256 -Path $path) -ne $expected[$path]) { return $false }
    }
    return $true
}

function Get-EngineeringLifecycleArchiveReasonValue {
    param([bool] $HasActiveTasks, [string] $AcknowledgementReason)
    if ($HasActiveTasks) { return $AcknowledgementReason.Trim() }
    if (-not [string]::IsNullOrWhiteSpace($AcknowledgementReason)) { return $AcknowledgementReason.Trim() }
    return 'Administrative archive: no active tasks were present at preflight.'
}

function ConvertTo-EngineeringLifecycleBranch {
    param([AllowNull()][string] $Branch, [string] $RemoteName = 'origin')

    if ([string]::IsNullOrWhiteSpace($Branch)) { return $null }
    $value = $Branch.Trim()
    $prefix = $RemoteName.Trim() + '/'
    if ($value.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $value.Substring($prefix.Length)
    }
    return $value
}

function Get-EngineeringLifecycleFlatItems {
    param([AllowNull()][object] $Value)

    $items = New-Object Collections.Generic.List[object]
    $pending = New-Object Collections.Generic.Stack[object]
    $pending.Push($Value)
    while ($pending.Count -gt 0) {
        $current = $pending.Pop()
        if ($null -eq $current) { continue }
        if ($current -is [string] -or -not ($current -is [Collections.IEnumerable])) { $items.Add($current); continue }
        $nested = New-Object Collections.Generic.List[object]
        foreach ($entry in $current) { $nested.Add($entry) }
        for ($index = $nested.Count - 1; $index -ge 0; $index--) { $pending.Push($nested[$index]) }
    }
    return $items.ToArray()
}

function Get-EngineeringInventoryWithSnapshot {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [scriptblock] $CommandInvoker = $null,
        [pscustomobject] $TaskSnapshot = $null
    )

    if ($null -ne $TaskSnapshot) {
        if ($TaskSnapshot.PSObject.Properties.Name -notcontains 'CompanyId' -or $TaskSnapshot.PSObject.Properties.Name -notcontains 'ProjectId' -or [string]$TaskSnapshot.CompanyId -ine [string]$Project.Company.companyId -or [string]$TaskSnapshot.ProjectId -ine [string]$Project.Project.projectId) {
            throw (New-EngineeringLifecycleException -Message 'Inventory snapshot does not belong to the resolved project.')
        }
        foreach ($record in @($TaskSnapshot.AllTasks) + @($TaskSnapshot.ActiveTasks)) {
            if ($null -eq $record -or [string]$record.Metadata.companyId -ine [string]$Project.Company.companyId -or [string]$record.Metadata.projectId -ine [string]$Project.Project.projectId) {
                throw (New-EngineeringLifecycleException -Message 'Inventory snapshot contains a task outside the resolved project.')
            }
        }
    }
    $remoteName = if ($Project.Project.PSObject.Properties.Name -contains 'remoteName' -and -not [string]::IsNullOrWhiteSpace([string]$Project.Project.remoteName)) { [string]$Project.Project.remoteName } else { 'origin' }
    $context = Get-EngineeringReconciliationRepositoryContext -Project $Project -RepositoryPath $RepositoryPath -CommandInvoker $CommandInvoker
    $allTasks = if ($null -ne $TaskSnapshot) { @($TaskSnapshot.AllTasks) } else {
        $taskLock = Get-EngineeringProjectTaskLockPath -Project $Project
        @(Get-EngineeringLifecycleFlatItems -Value (Invoke-WithEngineeringLock -LockPath $taskLock -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action { return (Get-EngineeringValidatedTaskRecords -Project $Project) }))
    }
    $activeTasks = @($allTasks | Where-Object { [string]$_.Metadata.status -in @($Project.Settings.activeStatuses) })

    $adapter = Get-EngineeringAuthenticatedProviderAdapter -Project $Project -CommandInvoker $CommandInvoker
    try {
        $listOpenChanges = $adapter.ListOpenChanges
        $openChanges = @(Get-EngineeringLifecycleFlatItems -Value (& $listOpenChanges ([string]$Project.Project.repositoryKey)))
    } catch {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The live change-request state could not be listed.')
    }

    $remoteHeads = @()
    if ($Project.Settings.PSObject.Properties.Name -contains 'queryRemoteHeadsBeforeCheck' -and [bool]$Project.Settings.queryRemoteHeadsBeforeCheck) {
        $remoteHeads = @(Get-EngineeringLifecycleFlatItems -Value (Get-EngineeringRemoteHeads -Context $context -CommandInvoker $CommandInvoker))
    }
    $worktrees = @(Get-EngineeringLifecycleFlatItems -Value $context.Worktrees)
    $localBranches = @(Get-EngineeringLifecycleFlatItems -Value $context.Branches)
    $branches = @(Get-EngineeringLifecycleFlatItems -Value (Get-EngineeringOrdinalUniqueStrings -Values (@($localBranches) + @($remoteHeads))))
    $knownBranches = @($allTasks | ForEach-Object { ConvertTo-EngineeringLifecycleBranch -Branch ([string]$_.Metadata.branch) -RemoteName $remoteName })
    $knownWorktrees = @($allTasks | ForEach-Object { [System.IO.Path]::GetFullPath([string]$_.Metadata.worktree) })
    $knownChangeIds = @($allTasks | Where-Object { $null -ne $_.Metadata.changeRequest } | ForEach-Object { [string]$_.Metadata.changeRequest.id })
    # lifecycle identity evidence deliberately includes terminal records as well as active work.

    $unmatchedWorktrees = @($worktrees | Where-Object {
        $candidate = [System.IO.Path]::GetFullPath([string]$_.Worktree)
        $matched = $false
        foreach ($knownWorktree in $knownWorktrees) { if ($knownWorktree -ieq $candidate) { $matched = $true; break } }
        -not $matched
    })
    $unmatchedBranches = @($branches | Where-Object {
        $candidate = ConvertTo-EngineeringLifecycleBranch -Branch ([string]$_) -RemoteName $remoteName
        $matched = $false
        foreach ($knownBranch in $knownBranches) { if ($knownBranch -ieq $candidate) { $matched = $true; break } }
        -not $matched
    })
    $unmatchedChanges = @($openChanges | Where-Object {
        $change = $_
        $idKnown = $false; foreach ($knownChangeId in $knownChangeIds) { if ($knownChangeId -ieq [string]$change.id) { $idKnown = $true; break } }
        $branchKnown = $false; foreach ($knownBranch in $knownBranches) { if ($knownBranch -ieq [string]$change.sourceBranch) { $branchKnown = $true; break } }
        -not ($idKnown -or $branchKnown)
    })

    return [pscustomobject]@{
        CompanyId = [string]$Project.Company.companyId
        ProjectId = [string]$Project.Project.projectId
        ActiveTasks = @($activeTasks)
        CompletedCount = @($allTasks | Where-Object { [string]$_.Metadata.status -eq 'completed' }).Count
        ClosedCount = @($allTasks | Where-Object { [string]$_.Metadata.status -in @('cancelled', 'superseded') }).Count
        Worktrees = @($worktrees)
        Branches = @($branches | ForEach-Object { $_ })
        OpenChanges = @($openChanges | ForEach-Object { $_ })
        UnmatchedWorktrees = @($unmatchedWorktrees | ForEach-Object { $_ })
        UnmatchedBranches = @($unmatchedBranches | ForEach-Object { $_ })
        UnmatchedChanges = @($unmatchedChanges | ForEach-Object { $_ })
    }
}

function Get-EngineeringInventory {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][pscustomobject] $Project, [Parameter(Mandatory = $true)][string] $RepositoryPath, [scriptblock] $CommandInvoker = $null)
    return Get-EngineeringInventoryWithSnapshot -Project $Project -RepositoryPath $RepositoryPath -CommandInvoker $CommandInvoker
}

function Get-EngineeringLifecycleFileSnapshot {
    param([Parameter(Mandatory = $true)][string] $Path)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { return $null }
    return [IO.File]::ReadAllBytes($Path)
}

function Restore-EngineeringLifecycleFileSnapshot {
    param([Parameter(Mandatory = $true)][string] $Path, [AllowNull()][byte[]] $Bytes)
    Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleRestoreFailureInjector -Arguments @($Path)
    if ($null -eq $Bytes) {
        if (Test-Path -LiteralPath $Path -PathType Leaf) { Remove-Item -LiteralPath $Path -Force }
        return
    }
    $parent = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    $temporary = Join-Path $parent ('.' + [IO.Path]::GetFileName($Path) + '.' + [guid]::NewGuid().ToString('N') + '.tmp')
    $backup = Join-Path $parent ('.' + [IO.Path]::GetFileName($Path) + '.' + [guid]::NewGuid().ToString('N') + '.bak')
    try {
        [IO.File]::WriteAllBytes($temporary, $Bytes)
        if (Test-Path -LiteralPath $Path -PathType Leaf) { [IO.File]::Replace($temporary, $Path, $backup) } else { [IO.File]::Move($temporary, $Path) }
    } finally {
        if (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary -Force }
        if (Test-Path -LiteralPath $backup) { Remove-Item -LiteralPath $backup -Force }
    }
}

function Write-EngineeringLifecycleArchiveReason {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project, [Parameter(Mandatory = $true)][string] $Reason)
    $path = Join-Path $Project.VaultPath 'archive-reason.md'
    $content = "# Archive acknowledgement`r`n`r`nArchived: $(Get-EngineeringTimestamp)`r`n`r`nReason: $($Reason.Trim())`r`n"
    Write-EngineeringTextAtomic -Path $path -Content $content
    return $path
}

function Copy-EngineeringLifecycleJsonObject {
    param([Parameter(Mandatory = $true)] $Value)
    return ($Value | ConvertTo-Json -Depth 12 | ConvertFrom-Json)
}

function Set-EngineeringLifecycleProjectGateUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [bool] $AcknowledgeActiveTasks,
        [string] $AcknowledgementReason
    )

    Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
    $records = @(Get-EngineeringTasksUnlocked -Project $Project -Location all)
    $activeTasks = @($records | Where-Object { [string]$_.Metadata.status -in @($Project.Settings.activeStatuses) })
    if ($activeTasks.Count -gt 0 -and (-not $AcknowledgeActiveTasks -or [string]::IsNullOrWhiteSpace($AcknowledgementReason))) {
        throw (New-EngineeringLifecycleException -Message "Project '$([string]$Project.Company.companyId)/$([string]$Project.Project.projectId)' has active tasks and requires explicit acknowledgement with a reason.")
    }
    $reason = Get-EngineeringLifecycleArchiveReasonValue -HasActiveTasks ($activeTasks.Count -gt 0) -AcknowledgementReason $AcknowledgementReason
    $archivedEntry = Copy-EngineeringLifecycleJsonObject -Value $Project.Project
    $archivedEntry.status = 'archived'
    $archivedEntry.updatedAt = Get-EngineeringTimestamp
    $projectMirror = Join-Path $Project.VaultPath 'project.json'
    $reasonPath = Join-Path $Project.VaultPath 'archive-reason.md'
    $beforeProject = Get-EngineeringLifecycleFileSnapshot -Path $projectMirror
    $beforeReason = Get-EngineeringLifecycleFileSnapshot -Path $reasonPath
    try {
        # The mirror is the lifecycle gate read by every project-local mutator while
        # holding this same lock. Publishing it first makes archival win atomically.
        Write-EngineeringTextAtomic -Path $projectMirror -Content ($archivedEntry | ConvertTo-Json -Depth 8)
        Write-EngineeringLifecycleArchiveReason -Project $Project -Reason $reason | Out-Null
    } catch {
        $failure = $_
        try {
            Restore-EngineeringLifecycleFileSnapshot -Path $projectMirror -Bytes $beforeProject
            Restore-EngineeringLifecycleFileSnapshot -Path $reasonPath -Bytes $beforeReason
        } catch {
            throw (New-EngineeringLifecycleException -Message "Project lifecycle gate failed and rollback also failed: $($failure.Exception.Message) $($_.Exception.Message)")
        }
        throw (New-EngineeringLifecycleException -Message "Project lifecycle gate failed: $($failure.Exception.Message)")
    }
    return [pscustomobject]@{
        Project = $Project
        ArchivedEntry = $archivedEntry
        ActiveTaskCount = $activeTasks.Count
        ProjectMirror = $projectMirror
        ProjectMirrorHash = Get-EngineeringLifecycleSha256 -Path $projectMirror
        ReasonPath = $reasonPath
        BeforeProject = $beforeProject
        BeforeReason = $beforeReason
    }
}

function Restore-EngineeringLifecycleProjectGate {
    param([Parameter(Mandatory = $true)][pscustomobject] $Gate)
    $project = $Gate.Project
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $project
    Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$project.Settings.lockTimeoutSeconds) -Action {
        Restore-EngineeringLifecycleFileSnapshot -Path ([string]$Gate.ProjectMirror) -Bytes $Gate.BeforeProject
        Restore-EngineeringLifecycleFileSnapshot -Path ([string]$Gate.ReasonPath) -Bytes $Gate.BeforeReason
    }
}

function Restore-EngineeringLifecycleProjectGates {
    param([Parameter(Mandatory = $true)][AllowEmptyCollection()][object[]] $Gates)
    $errors = New-Object Collections.Generic.List[string]
    for ($index = $Gates.Count - 1; $index -ge 0; $index--) {
        try { Restore-EngineeringLifecycleProjectGate -Gate $Gates[$index] }
        catch { $errors.Add($_.Exception.Message) }
    }
    if ($errors.Count -gt 0) { throw ($errors -join '; ') }
}

function Disable-EngineeringProject {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $CompanyId,
        [Parameter(Mandatory = $true)][string] $ProjectId,
        [bool] $AcknowledgeActiveTasks = $false,
        [string] $AcknowledgementReason = $null,
        [string] $MemoryRoot = $null
    )

    $companySlug = ConvertTo-EngineeringSlug -Value $CompanyId
    $projectSlug = ConvertTo-EngineeringSlug -Value $ProjectId
    if ($AcknowledgeActiveTasks -and [string]::IsNullOrWhiteSpace($AcknowledgementReason)) { throw (New-EngineeringLifecycleException -Message 'AcknowledgementReason is required when active tasks are acknowledged.') }
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    $preflightRegistry = Get-Content -LiteralPath $paths.Registry -Raw
    $preflight = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
    $preflightCompany = @($preflight.companies | Where-Object { [string]$_.companyId -ieq $companySlug }) | Select-Object -First 1
    $preflightEntry = @($preflight.projects | Where-Object { [string]$_.companyId -ieq $companySlug -and [string]$_.projectId -ieq $projectSlug }) | Select-Object -First 1
    if ($null -eq $preflightCompany -or $null -eq $preflightEntry) { throw (New-EngineeringLifecycleException -Message "Project '$companySlug/$projectSlug' is not registered.") }
    if ([string]$preflightEntry.status -eq 'archived') { return [pscustomobject]@{ CompanyId = $companySlug; ProjectId = $projectSlug; Status = 'archived'; Idempotent = $true } }
    $preflightProject = New-EngineeringLifecycleProject -Company $preflightCompany -ProjectEntry $preflightEntry -MemoryRoot $paths.Root -Settings $settings
    $taskSnapshot = @(Get-EngineeringLifecycleTaskSnapshot -Project $preflightProject)[0]
    if ($taskSnapshot.ActiveTasks.Count -gt 0 -and (-not $AcknowledgeActiveTasks -or [string]::IsNullOrWhiteSpace($AcknowledgementReason))) { throw (New-EngineeringLifecycleException -Message "Project '$companySlug/$projectSlug' has active tasks and requires explicit acknowledgement with a reason.") }
    Invoke-EngineeringLifecycleInjector -Name EngineeringLifecyclePreflightInjector -Arguments @('after-project-preflight', $preflightProject)
    $gate = $null
    try {
        $taskLock = Get-EngineeringProjectTaskLockPath -Project $preflightProject
        $gate = Invoke-WithEngineeringLock -LockPath $taskLock -TimeoutSeconds ([int]$settings.lockTimeoutSeconds) -Action {
            Set-EngineeringLifecycleProjectGateUnlocked -Project $preflightProject -AcknowledgeActiveTasks $AcknowledgeActiveTasks -AcknowledgementReason $AcknowledgementReason
        }
        Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleRegistryCommitInjector -Arguments @('project')
        $result = Invoke-WithEngineeringLock -LockPath $paths.RegistryLock -TimeoutSeconds ([int]$settings.lockTimeoutSeconds) -Action {
            # This is the archive/migration linearization point. If maintenance won,
            # compensation runs after this lock is released. If archival won, migration
            # subsequently obtains this registry lock and its backup includes the commit.
            Assert-EngineeringMaintenanceAvailableUnlocked -MemoryRoot $paths.Root
            if ((Get-Content -LiteralPath $paths.Registry -Raw) -cne $preflightRegistry) { throw (New-EngineeringLifecycleException -Message 'Project archive registry preflight changed before archival; retry.') }
            $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
            Assert-EngineeringRegistryIsValid -Registry $registry -Settings $settings
            $entry = @($registry.projects | Where-Object { [string]$_.companyId -ieq $companySlug -and [string]$_.projectId -ieq $projectSlug }) | Select-Object -First 1
            if ($null -eq $entry -or [string]$entry.status -ne 'active') { throw (New-EngineeringLifecycleException -Message "Project '$companySlug/$projectSlug' is no longer active in the registry.") }
            if ((Get-EngineeringLifecycleSha256 -Path ([string]$gate.ProjectMirror)) -cne [string]$gate.ProjectMirrorHash) { throw (New-EngineeringLifecycleException -Message 'Project lifecycle gate changed before registry commit.') }
            $entry.status = 'archived'; $entry.updatedAt = [string]$gate.ArchivedEntry.updatedAt
            Write-EngineeringTextAtomic -Path $paths.Registry -Content ($registry | ConvertTo-Json -Depth 8)
            return [pscustomobject]@{ CompanyId = $companySlug; ProjectId = $projectSlug; Status = 'archived'; ActiveTaskCount = $gate.ActiveTaskCount; ArchiveReasonPath = $gate.ReasonPath; Idempotent = $false }
        }
        return $result
    } catch {
        $failure = $_
        if ($null -ne $gate) {
            try { Restore-EngineeringLifecycleProjectGate -Gate $gate }
            catch { throw (New-EngineeringLifecycleException -Message "Project archive failed and rollback also failed: $($failure.Exception.Message) $($_.Exception.Message)") }
        }
        if ($failure.Exception.Data['ExitCategory'] -eq 5) { throw $failure }
        throw (New-EngineeringLifecycleException -Message "Project archive failed: $($failure.Exception.Message)")
    }
}

function Test-EngineeringLifecycleTempStage {
    param([Parameter(Mandatory = $true)][string] $Path)
    $tempRoot = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd([char[]]@('\', '/'))
    $candidate = [IO.Path]::GetFullPath($Path)
    $prefix = $tempRoot + [IO.Path]::DirectorySeparatorChar
    if (-not $candidate.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase) -or (Split-Path -Leaf $candidate) -notmatch '^engineering-memory-export-[0-9a-f]{32}$') {
        throw (New-EngineeringLifecycleException -Message 'Export staging path is not a validated temporary GUID child.')
    }
}

function New-EngineeringCompanyExport {
    param(
        [Parameter(Mandatory = $true)][string] $CompanyId,
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [string] $ExportPath = $null
    )

    $destination = if ([string]::IsNullOrWhiteSpace($ExportPath)) { Join-EngineeringPath $MemoryRoot ('exports\' + $CompanyId + '-' + (Get-Date).ToString('yyyyMMddTHHmmssfff') + '.zip') } else { [IO.Path]::GetFullPath($ExportPath) }
    $stage = Join-Path ([IO.Path]::GetTempPath()) ('engineering-memory-export-' + [guid]::NewGuid().ToString('N'))
    Test-EngineeringLifecycleTempStage -Path $stage
    $ready = $false
    try {
        New-Item -ItemType Directory -Path (Join-Path $stage 'companies') -Force | Out-Null
        $source = Join-Path $MemoryRoot (Join-Path 'companies' $CompanyId)
        Assert-EngineeringLifecycleExportTree -CompanyPath $source -MemoryRoot $MemoryRoot
        $companyStage = Join-Path $stage (Join-Path 'companies' $CompanyId)
        Copy-Item -LiteralPath $source -Destination $companyStage -Recurse -Force
        $files = @(Get-ChildItem -LiteralPath $companyStage -File -Recurse | Sort-Object FullName)
        $hashes = @($files | ForEach-Object {
            [pscustomobject][ordered]@{ path = ('companies/' + $CompanyId + '/' + $_.FullName.Substring($companyStage.Length).TrimStart([char[]]@('\', '/'))).Replace('\', '/'); sha256 = Get-EngineeringLifecycleSha256 -Path $_.FullName }
        })
        $manifest = [pscustomobject][ordered]@{ companyId = $CompanyId; exportedAt = Get-EngineeringTimestamp; fileCount = $hashes.Count; files = $hashes }
        Write-EngineeringTextAtomic -Path (Join-Path $stage 'manifest.json') -Content ($manifest | ConvertTo-Json -Depth 8)
        if (Test-Path -LiteralPath $destination) { throw 'Export destination already exists and will not be overwritten.' }
        $parent = Split-Path -Parent $destination
        if (-not (Test-Path -LiteralPath $parent -PathType Container)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
        $stagedZip = Join-Path $stage 'company-export.zip'
        Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $stagedZip -Force
        if (-not (Test-Path -LiteralPath $stagedZip -PathType Leaf) -or ([IO.FileInfo]$stagedZip).Length -le 0) { throw 'The staged export ZIP was not created or is empty.' }
        Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleExportArchiveInjector -Arguments @($stagedZip, $stage, $CompanyId)
        Test-EngineeringCompanyExportArchive -ZipPath $stagedZip -StageRoot $stage -CompanyId $CompanyId
        $ready = $true
        return [pscustomobject]@{ StagePath = $stage; ZipPath = $stagedZip; Destination = $destination }
    } finally {
        Test-EngineeringLifecycleTempStage -Path $stage
        if (-not $ready -and (Test-Path -LiteralPath $stage -PathType Container)) { Remove-Item -LiteralPath $stage -Recurse -Force }
    }
}

function Assert-EngineeringLifecycleExportTree {
    param([Parameter(Mandatory = $true)][string] $CompanyPath, [Parameter(Mandatory = $true)][string] $MemoryRoot)
    $root = [IO.Path]::GetFullPath($MemoryRoot).TrimEnd([char[]]@('\','/'))
    $company = [IO.Path]::GetFullPath($CompanyPath)
    if (-not $company.StartsWith($root + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw 'Export company path escapes the engineering-memory root.' }
    if (-not (Test-Path -LiteralPath $company -PathType Container)) { throw 'Export company path does not exist.' }
    $ancestor = $root
    $ancestorPaths = New-Object Collections.Generic.List[string]
    $ancestorPaths.Add($ancestor)
    $relativeCompany = $company.Substring($root.Length).TrimStart([char[]]@('\','/'))
    foreach ($segment in @($relativeCompany -split '[\\/]' | Where-Object { $_ -ne '' })) {
        $ancestor = Join-Path $ancestor $segment
        $ancestorPaths.Add($ancestor)
    }
    foreach ($ancestorPath in $ancestorPaths) {
        if (-not (Test-Path -LiteralPath $ancestorPath)) { continue }
        $ancestorItem = Get-Item -LiteralPath $ancestorPath -Force
        if (($ancestorItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Export path contains a reparse-point ancestor: $($ancestorItem.FullName)" }
    }
    # Enumerate physical directory entries one level at a time.  In particular, do not use a
    # recursive provider traversal here: a provider may dereference a junction before we see it.
    $pending = New-Object 'System.Collections.Generic.Queue[string]'
    $pending.Enqueue($company)
    while ($pending.Count -gt 0) {
        $current = $pending.Dequeue()
        $currentItem = Get-Item -LiteralPath $current -Force
        if (($currentItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Export company tree contains a reparse point: $($currentItem.FullName)" }
        foreach ($childPath in [IO.Directory]::EnumerateFileSystemEntries($current)) {
            $child = Get-Item -LiteralPath $childPath -Force
            if (($child.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Export company tree contains a reparse point: $($child.FullName)" }
            if ($child -is [IO.DirectoryInfo]) { $pending.Enqueue($child.FullName) }
        }
    }
}

function Test-EngineeringCompanyExportArchive {
    param(
        [Parameter(Mandatory = $true)][string] $ZipPath,
        [Parameter(Mandatory = $true)][string] $StageRoot,
        [Parameter(Mandatory = $true)][string] $CompanyId
    )

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        $entries = @($archive.Entries | ForEach-Object { [pscustomobject]@{ Name = $_.FullName.Replace('\', '/'); Entry = $_ } })
        $manifestEntries = @($entries | Where-Object { $_.Name -eq 'manifest.json' })
        if ($manifestEntries.Count -ne 1) { throw 'The export ZIP must contain exactly one manifest.json entry.' }
        $manifestEntry = $manifestEntries[0]
        $reader = New-Object IO.StreamReader($manifestEntry.Entry.Open(), [Text.Encoding]::UTF8)
        try { $manifest = $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
        if ([string]$manifest.companyId -ne $CompanyId) { throw 'The export manifest company ID does not match the requested company.' }
        $manifestFiles = @(Get-EngineeringLifecycleFlatItems -Value $manifest.files)
        if ([int]$manifest.fileCount -ne $manifestFiles.Count) { throw 'The export manifest file count does not match its file list.' }
        foreach ($item in $manifestFiles) {
            $relative = [string]$item.path
            if ($relative -notmatch ('^companies/' + [regex]::Escape($CompanyId) + '/')) { throw 'The export manifest contains a non-company path.' }
            $sourcePath = Join-EngineeringPath $StageRoot ($relative.Replace('/', [string][IO.Path]::DirectorySeparatorChar))
            if (-not (Test-Path -LiteralPath $sourcePath -PathType Leaf)) { throw 'The export manifest references a missing staged file.' }
            $hash = Get-EngineeringLifecycleSha256 -Path $sourcePath
            if ($hash -ne ([string]$item.sha256).ToLowerInvariant()) { throw 'The export manifest hash does not match staged content.' }
            $zipEntry = @($entries | Where-Object { $_.Name -eq $relative })
            if ($zipEntry.Count -ne 1) { throw 'The export ZIP does not contain every manifest file exactly once.' }
            $stream = $zipEntry[0].Entry.Open()
            $algorithm = [Security.Cryptography.SHA256]::Create()
            try { $archiveHash = ([BitConverter]::ToString($algorithm.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() } finally { $algorithm.Dispose(); $stream.Dispose() }
            if ($archiveHash -ne ([string]$item.sha256).ToLowerInvariant()) { throw 'The export ZIP content hash does not match its manifest.' }
        }
        foreach ($entry in $entries) {
            if ([string]::IsNullOrWhiteSpace($entry.Name) -or $entry.Name -eq 'manifest.json') { continue }
            if ($entry.Name -eq 'companies/' -or $entry.Name -eq ('companies/' + $CompanyId + '/') -or $entry.Name -match ('^companies/' + [regex]::Escape($CompanyId) + '/')) { continue }
            throw "The export ZIP contains an out-of-scope entry '$($entry.Name)'."
        }
        $fileEntries = @($entries | Where-Object { -not [string]::IsNullOrWhiteSpace($_.Name) -and -not $_.Name.EndsWith('/') -and $_.Name -ne 'manifest.json' })
        if ($fileEntries.Count -ne $manifestFiles.Count) { throw 'The export ZIP file-entry count does not match the manifest.' }
        foreach ($entry in $fileEntries) { if (@($manifestFiles | Where-Object { [string]$_.path -eq $entry.Name }).Count -ne 1) { throw 'The export ZIP contains an extra file entry.' } }
    } finally {
        $archive.Dispose()
    }
}

function Invoke-EngineeringCompanyOffboarding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $CompanyId,
        [Parameter(Mandatory = $true)][ValidateSet('disable', 'export-and-disable')][string] $Mode,
        [string] $ExportPath = $null,
        [bool] $AcknowledgeActiveTasks = $false,
        [string] $AcknowledgementReason = $null,
        [string] $MemoryRoot = $null,
        [scriptblock] $CommandInvoker = $null
    )

    $companySlug = ConvertTo-EngineeringSlug -Value $CompanyId
    if ($AcknowledgeActiveTasks -and [string]::IsNullOrWhiteSpace($AcknowledgementReason)) { throw (New-EngineeringLifecycleException -Message 'AcknowledgementReason is required when active tasks are acknowledged.') }
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    $preflightRegistry = Get-Content -LiteralPath $paths.Registry -Raw
    $preflight = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
    $preflightCompany = @($preflight.companies | Where-Object { [string]$_.companyId -ieq $companySlug }) | Select-Object -First 1
    if ($null -eq $preflightCompany) { throw (New-EngineeringLifecycleException -Message "Company '$companySlug' is not registered.") }
    if ([string]$preflightCompany.status -eq 'archived') { return [pscustomobject]@{ CompanyId = $companySlug; Status = 'archived'; Idempotent = $true; ExportPath = $null; Audit = @() } }
    $preflightEntries = @($preflight.projects | Where-Object { [string]$_.companyId -ieq $companySlug -and [string]$_.status -eq 'active' })
    $preflightSnapshots = @{}
    $audit = New-Object Collections.Generic.List[object]
    foreach ($preflightEntry in $preflightEntries) {
        $preflightProject = New-EngineeringLifecycleProject -Company $preflightCompany -ProjectEntry $preflightEntry -MemoryRoot $paths.Root -Settings $settings
        try { $snapshot = @(Get-EngineeringLifecycleTaskSnapshot -Project $preflightProject)[0] }
        catch { throw (New-EngineeringLifecycleException -Message "Company offboarding audit failed for project '$([string]$preflightEntry.projectId)': $($_.Exception.Message)") }
        $preflightSnapshots[[string]$preflightEntry.projectId] = $snapshot
        $alias = @($preflightEntry.localAliases | Where-Object { Test-Path -LiteralPath $_ -PathType Container } | Select-Object -First 1)
        $unresolved = $false; $unmatchedWorktrees = 0; $unmatchedBranches = 0; $unmatchedChanges = 0
        if ($alias.Count -gt 0) {
            try {
                $inventory = Get-EngineeringInventoryWithSnapshot -Project $preflightProject -RepositoryPath ([string]$alias[0]) -CommandInvoker $CommandInvoker -TaskSnapshot $snapshot
                $unmatchedWorktrees = @($inventory.UnmatchedWorktrees).Count; $unmatchedBranches = @($inventory.UnmatchedBranches).Count; $unmatchedChanges = @($inventory.UnmatchedChanges).Count
                if ($unmatchedWorktrees -gt 0 -or $unmatchedBranches -gt 0 -or $unmatchedChanges -gt 0) { $unresolved = $true }
            } catch { $unresolved = $true }
        } elseif ($snapshot.ActiveTasks.Count -gt 0) { $unresolved = $true }
        $audit.Add([pscustomobject]@{ ProjectId = [string]$preflightEntry.projectId; ActiveTaskCount = $snapshot.ActiveTasks.Count; Unresolved = $unresolved; UnmatchedWorktrees = $unmatchedWorktrees; UnmatchedBranches = $unmatchedBranches; UnmatchedChanges = $unmatchedChanges; RepositoryPath = if ($alias.Count -gt 0) { [string]$alias[0] } else { $null } })
    }
    $blocked = @($audit | Where-Object { $_.ActiveTaskCount -gt 0 -or $_.Unresolved })
    if ($blocked.Count -gt 0 -and (-not $AcknowledgeActiveTasks -or [string]::IsNullOrWhiteSpace($AcknowledgementReason))) { throw (New-EngineeringLifecycleException -Message "Company '$companySlug' offboarding is blocked by active or unresolved work.") }
    Invoke-EngineeringLifecycleInjector -Name EngineeringLifecyclePreflightInjector -Arguments @('after-company-preflight', $null)
    $gates = New-Object Collections.Generic.List[object]
    $exportPackage = $null
    $publishedExport = $false
    try {
        foreach ($preflightEntry in @($preflightEntries | Sort-Object { [string]$_.projectId })) {
            $project = New-EngineeringLifecycleProject -Company $preflightCompany -ProjectEntry $preflightEntry -MemoryRoot $paths.Root -Settings $settings
            $taskLock = Get-EngineeringProjectTaskLockPath -Project $project
            $gate = Invoke-WithEngineeringLock -LockPath $taskLock -TimeoutSeconds ([int]$settings.lockTimeoutSeconds) -Action {
                Set-EngineeringLifecycleProjectGateUnlocked -Project $project -AcknowledgeActiveTasks $AcknowledgeActiveTasks -AcknowledgementReason $AcknowledgementReason
            }
            $gates.Add($gate)
        }

        if ($Mode -eq 'export-and-disable') {
            try { $exportPackage = New-EngineeringCompanyExport -CompanyId $companySlug -MemoryRoot $paths.Root -ExportPath $ExportPath }
            catch { throw (New-EngineeringLifecycleException -Message "Company export failed: $($_.Exception.Message)") }
            Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleArchiveFailureInjector -Arguments @('before-export-publish')
            [IO.File]::Move([string]$exportPackage.ZipPath, [string]$exportPackage.Destination)
            $publishedExport = $true
        }

        Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleRegistryCommitInjector -Arguments @('company')
        $result = Invoke-WithEngineeringLock -LockPath $paths.RegistryLock -TimeoutSeconds ([int]$settings.lockTimeoutSeconds) -Action {
            # This is the offboarding/migration linearization point under the one
            # registry lock shared by both operations. See the project path above.
            Assert-EngineeringMaintenanceAvailableUnlocked -MemoryRoot $paths.Root
            $beforeRegistry = Get-Content -LiteralPath $paths.Registry -Raw
            if ($beforeRegistry -cne $preflightRegistry) { throw (New-EngineeringLifecycleException -Message 'Company offboarding registry preflight changed before commit; retry.') }
            $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
            Assert-EngineeringRegistryIsValid -Registry $registry -Settings $settings
            $company = @($registry.companies | Where-Object { [string]$_.companyId -ieq $companySlug }) | Select-Object -First 1
            $entries = @($registry.projects | Where-Object { [string]$_.companyId -ieq $companySlug -and [string]$_.status -eq 'active' })
            if ($null -eq $company -or [string]$company.status -ne 'active' -or $entries.Count -ne $gates.Count) { throw (New-EngineeringLifecycleException -Message 'Company offboarding registry membership changed before commit.') }
            foreach ($gate in $gates) {
                $entry = @($entries | Where-Object { [string]$_.projectId -ieq [string]$gate.ArchivedEntry.projectId }) | Select-Object -First 1
                if ($null -eq $entry) { throw (New-EngineeringLifecycleException -Message 'Company offboarding project membership changed before commit.') }
                if ((Get-EngineeringLifecycleSha256 -Path ([string]$gate.ProjectMirror)) -cne [string]$gate.ProjectMirrorHash) { throw (New-EngineeringLifecycleException -Message 'Company offboarding project gate changed before registry commit.') }
                $entry.status = 'archived'; $entry.updatedAt = [string]$gate.ArchivedEntry.updatedAt
            }
            $timestamp = Get-EngineeringTimestamp
            $company.status = 'archived'; $company.updatedAt = $timestamp
            $companyPath = Join-Path $paths.Root (Join-Path (Join-Path 'companies' $companySlug) 'company.json')
            $beforeCompany = Get-EngineeringLifecycleFileSnapshot -Path $companyPath
            try {
                Write-EngineeringTextAtomic -Path $companyPath -Content ($company | ConvertTo-Json -Depth 8)
                Write-EngineeringTextAtomic -Path $paths.Registry -Content ($registry | ConvertTo-Json -Depth 8)
            } catch {
                $commitFailure = $_
                try { Restore-EngineeringLifecycleFileSnapshot -Path $companyPath -Bytes $beforeCompany; Write-EngineeringTextAtomic -Path $paths.Registry -Content $beforeRegistry }
                catch { throw (New-EngineeringLifecycleException -Message "Company registry commit failed and rollback also failed: $($commitFailure.Exception.Message) $($_.Exception.Message)") }
                throw $commitFailure
            }
            return [pscustomobject]@{ CompanyId = $companySlug; Status = 'archived'; Idempotent = $false; ExportPath = if ($null -eq $exportPackage) { $null } else { [string]$exportPackage.Destination }; Audit = @($audit.ToArray()) }
        }
        return $result
    } catch {
        $failure = $_
        $rollbackErrors = New-Object Collections.Generic.List[string]
        if ($publishedExport -and $null -ne $exportPackage -and (Test-Path -LiteralPath ([string]$exportPackage.Destination) -PathType Leaf)) {
            try { [IO.File]::Delete([string]$exportPackage.Destination) } catch { $rollbackErrors.Add($_.Exception.Message) }
        }
        try { Restore-EngineeringLifecycleProjectGates -Gates @($gates.ToArray()) } catch { $rollbackErrors.Add($_.Exception.Message) }
        if ($rollbackErrors.Count -gt 0) { throw (New-EngineeringLifecycleException -Message "Company offboarding failed and rollback also failed: $($failure.Exception.Message) $($rollbackErrors -join '; ')") }
        if ($failure.Exception.Data['ExitCategory'] -eq 5) { throw $failure }
        throw (New-EngineeringLifecycleException -Message "Company offboarding failed: $($failure.Exception.Message)")
    } finally {
        if ($null -ne $exportPackage -and -not [string]::IsNullOrWhiteSpace([string]$exportPackage.StagePath) -and (Test-Path -LiteralPath ([string]$exportPackage.StagePath) -PathType Container)) {
            Test-EngineeringLifecycleTempStage -Path ([string]$exportPackage.StagePath)
            Remove-Item -LiteralPath ([string]$exportPackage.StagePath) -Recurse -Force
        }
    }
}

function Get-EngineeringBuiltInMigrations { return @{} }

function Assert-EngineeringLifecycleMigrationRootsPhysical {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot)

    foreach ($name in @('config','companies','personal')) {
        $path = Join-Path $MemoryRoot $name
        try { $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop }
        catch { throw (New-EngineeringLifecycleException -Message "Migration root '$name' is missing or cannot be inspected safely.") }
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw (New-EngineeringLifecycleException -Message "Migration root '$name' is a reparse point.") }
        if (-not $item.PSIsContainer -or $item -isnot [IO.DirectoryInfo]) { throw (New-EngineeringLifecycleException -Message "Migration root '$name' is not a physical directory.") }
    }
}

function Copy-EngineeringLifecycleTree {
    param([Parameter(Mandatory = $true)][string] $Source, [Parameter(Mandatory = $true)][string] $Destination, [string] $Name = '')
    Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleCopyFailureInjector -Arguments @($Name)
    if (-not (Test-Path -LiteralPath $Source)) { return }
    Copy-Item -LiteralPath $Source -Destination $Destination -Recurse -Force
}

function Get-EngineeringLifecycleTreeManifest {
    param([Parameter(Mandatory = $true)][string] $Root, [Parameter(Mandatory = $true)][string[]] $Names)
    $items = New-Object Collections.Generic.List[object]
    foreach ($name in $Names) {
        $path = Join-Path $Root $name
        if (-not (Test-Path -LiteralPath $path)) { $items.Add([pscustomobject]@{ Path = $name; Type = 'missing'; Hash = $null }); continue }
        foreach ($item in @(Get-ChildItem -LiteralPath $path -Force -Recurse | Sort-Object FullName)) {
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Lifecycle tree contains a reparse point: $($item.FullName)" }
            $relative = $item.FullName.Substring($Root.Length).TrimStart([char[]]@('\', '/')).Replace('\', '/')
            $items.Add([pscustomobject]@{ Path = $relative; Type = if ($item.PSIsContainer) { 'directory' } else { 'file' }; Hash = if ($item.PSIsContainer) { $null } else { Get-EngineeringLifecycleSha256 -Path $item.FullName } })
        }
    }
    return @($items.ToArray())
}

function New-EngineeringLifecycleBackup {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot, [Parameter(Mandatory = $true)][string] $BackupPath)
    $names = @('config', 'companies', 'personal')
    $sourceManifest = Get-EngineeringLifecycleTreeManifest -Root $MemoryRoot -Names $names
    New-Item -ItemType Directory -Path $BackupPath -Force | Out-Null
    try {
        foreach ($name in $names) { Copy-EngineeringLifecycleTree -Source (Join-Path $MemoryRoot $name) -Destination (Join-Path $BackupPath $name) -Name $name }
        $backupManifest = Get-EngineeringLifecycleTreeManifest -Root $BackupPath -Names $names
        if ((($sourceManifest | ConvertTo-Json -Depth 6 -Compress)) -cne (($backupManifest | ConvertTo-Json -Depth 6 -Compress))) { throw 'Migration backup verification did not match the live source trees.' }
        Write-EngineeringTextAtomic -Path (Join-Path $BackupPath 'backup-manifest.json') -Content ($sourceManifest | ConvertTo-Json -Depth 6)
        return $sourceManifest
    } catch { throw (New-EngineeringLifecycleException -Message "Migration backup failed before mutation: $($_.Exception.Message)") }
}

function Restore-EngineeringLifecycleMigrationTrees {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot, [Parameter(Mandatory = $true)][string] $BackupRoot)
    if (-not (Test-Path -LiteralPath (Join-Path $BackupRoot 'backup-manifest.json') -PathType Leaf)) { throw 'Migration rollback refused an incomplete backup.' }
    try {
        Invoke-EngineeringLifecycleMigrationRestoreAttempt -MemoryRoot $MemoryRoot -BackupRoot $BackupRoot -UseInjectors
    } catch {
        $firstFailure = $_
        try { Invoke-EngineeringLifecycleMigrationRestoreAttempt -MemoryRoot $MemoryRoot -BackupRoot $BackupRoot }
        catch { throw "Migration restoration retry failed after '$($firstFailure.Exception.Message)': $($_.Exception.Message)" }
    }
}

function Get-EngineeringLifecycleFileSystemItem {
    param([Parameter(Mandatory = $true)][string] $Path)

    return @(Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue)[0]
}

function Move-EngineeringLifecycleFileSystemObject {
    param(
        [Parameter(Mandatory = $true)][string] $Source,
        [Parameter(Mandatory = $true)][string] $Destination
    )

    $item = Get-EngineeringLifecycleFileSystemItem -Path $Source
    if ($null -eq $item) { throw "Lifecycle restoration source does not exist: $Source" }
    if ($item.PSIsContainer) { [IO.Directory]::Move($Source, $Destination) }
    else { [IO.File]::Move($Source, $Destination) }
}

function Remove-EngineeringLifecycleFileSystemObject {
    param([Parameter(Mandatory = $true)][string] $Path)

    $item = Get-EngineeringLifecycleFileSystemItem -Path $Path
    if ($null -eq $item) { return }
    if ($item.PSIsContainer) {
        $recursive = (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -eq 0)
        [IO.Directory]::Delete($Path, $recursive)
    } else { [IO.File]::Delete($Path) }
}

function Invoke-EngineeringLifecycleMigrationRestoreAttempt {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $BackupRoot,
        [switch] $UseInjectors
    )
    $names = @('config','companies','personal')
    $operationId = [guid]::NewGuid().ToString('N')
    $preparationRoot = Join-Path $MemoryRoot ('.engineering-migration-restore-' + $operationId)
    $displacedPaths = New-Object Collections.Generic.List[object]
    $published = $false
    try {
        if ($UseInjectors -and $null -ne $script:EngineeringLifecycleMigrationPrepareFailureInjector) {
            & $script:EngineeringLifecycleMigrationPrepareFailureInjector 'before-prepare' '' '' $preparationRoot ''
        }
        New-Item -ItemType Directory -Path $preparationRoot -Force | Out-Null
        foreach ($name in $names) {
            $backup = Join-Path $BackupRoot $name
            $prepared = Join-Path $preparationRoot $name
            if (Test-Path -LiteralPath $backup -PathType Container) { Copy-Item -LiteralPath $backup -Destination $prepared -Recurse -Force }
        }
        $backupManifest = Get-EngineeringLifecycleTreeManifest -Root $BackupRoot -Names $names
        $preparedManifest = Get-EngineeringLifecycleTreeManifest -Root $preparationRoot -Names $names
        if ((($backupManifest | ConvertTo-Json -Depth 8 -Compress)) -cne (($preparedManifest | ConvertTo-Json -Depth 8 -Compress))) { throw 'Prepared migration restoration trees do not match the verified backup.' }
        if ($UseInjectors -and $null -ne $script:EngineeringLifecycleMigrationPrepareFailureInjector) {
            & $script:EngineeringLifecycleMigrationPrepareFailureInjector 'after-prepare' '' '' $preparationRoot ''
        }

        foreach ($name in $names) {
            $target = Join-Path $MemoryRoot $name
            $prepared = Join-Path $preparationRoot $name
            $displaced = Join-Path $MemoryRoot ('.engineering-migration-displaced-' + $operationId + '-' + $name)
            $targetExisted = $null -ne (Get-EngineeringLifecycleFileSystemItem -Path $target)
            if ($targetExisted) { Move-EngineeringLifecycleFileSystemObject -Source $target -Destination $displaced }
            $displacedPaths.Add([pscustomobject]@{ Name = $name; Target = $target; Displaced = $displaced; OriginalExisted = $targetExisted })
            try {
                if ($UseInjectors -and $null -ne $script:EngineeringLifecycleMigrationSwapFailureInjector) {
                    & $script:EngineeringLifecycleMigrationSwapFailureInjector 'after-displace' $name $target $prepared $displaced
                }
                if ($null -ne (Get-EngineeringLifecycleFileSystemItem -Path $prepared)) { Move-EngineeringLifecycleFileSystemObject -Source $prepared -Destination $target }
            } catch {
                $swapFailure = $_
                if ($null -eq (Get-EngineeringLifecycleFileSystemItem -Path $target) -and $null -ne (Get-EngineeringLifecycleFileSystemItem -Path $displaced)) { Move-EngineeringLifecycleFileSystemObject -Source $displaced -Destination $target }
                throw $swapFailure
            }
        }
        $liveManifest = Get-EngineeringLifecycleTreeManifest -Root $MemoryRoot -Names $names
        $expectedManifest = Get-EngineeringLifecycleTreeManifest -Root $BackupRoot -Names $names
        if ((($liveManifest | ConvertTo-Json -Depth 8 -Compress)) -cne (($expectedManifest | ConvertTo-Json -Depth 8 -Compress))) { throw 'Published migration restoration trees do not match the verified backup.' }
        $published = $true
    } catch {
        $failure = $_
        $compensationErrors = New-Object Collections.Generic.List[string]
        for ($index = $displacedPaths.Count - 1; $index -ge 0; $index--) {
            $item = $displacedPaths[$index]
            $targetItem = Get-EngineeringLifecycleFileSystemItem -Path ([string]$item.Target)
            $displacedItem = Get-EngineeringLifecycleFileSystemItem -Path ([string]$item.Displaced)
            if ($null -eq $displacedItem) { continue }
            $failedPublished = Join-Path $preparationRoot ('.failed-published-' + $index)
            try {
                if ($null -ne $targetItem) { Move-EngineeringLifecycleFileSystemObject -Source ([string]$item.Target) -Destination $failedPublished }
                try { Move-EngineeringLifecycleFileSystemObject -Source ([string]$item.Displaced) -Destination ([string]$item.Target) }
                catch {
                    if ($null -eq (Get-EngineeringLifecycleFileSystemItem -Path ([string]$item.Target)) -and $null -ne (Get-EngineeringLifecycleFileSystemItem -Path $failedPublished)) { Move-EngineeringLifecycleFileSystemObject -Source $failedPublished -Destination ([string]$item.Target) }
                    throw
                }
            } catch { $compensationErrors.Add($_.Exception.Message) }
        }
        if ($compensationErrors.Count -gt 0) { throw "Migration restoration attempt failed and compensation also failed: $($failure.Exception.Message) $($compensationErrors -join '; ')" }
        throw $failure
    } finally {
        if ($published) {
            foreach ($item in $displacedPaths) { Remove-EngineeringLifecycleFileSystemObject -Path ([string]$item.Displaced) }
        }
        Remove-EngineeringLifecycleFileSystemObject -Path $preparationRoot
    }
}

function Assert-EngineeringLifecycleExactProperties {
    param(
        [Parameter(Mandatory = $true)] $Value,
        [Parameter(Mandatory = $true)][string[]] $Expected,
        [Parameter(Mandatory = $true)][string] $Description
    )
    if ($null -eq $Value -or $Value -is [string] -or $Value -is [ValueType]) { throw "$Description must be an object." }
    $actual = @($Value.PSObject.Properties.Name)
    $missing = @($Expected | Where-Object { $actual -notcontains $_ })
    $extra = @($actual | Where-Object { $Expected -notcontains $_ })
    if ($missing.Count -gt 0 -or $extra.Count -gt 0) {
        throw "$Description properties are invalid. Missing: $($missing -join ', '). Unsupported: $($extra -join ', ')."
    }
}

function Assert-EngineeringLifecycleTimestamp {
    param([AllowNull()] $Value, [Parameter(Mandatory = $true)][string] $Description, [switch] $AllowNull)
    if ($null -eq $Value) {
        if ($AllowNull) { return }
        throw "$Description is required."
    }
    $parsed = [DateTimeOffset]::MinValue
    if ([string]::IsNullOrWhiteSpace([string]$Value) -or -not [DateTimeOffset]::TryParse([string]$Value, [ref]$parsed)) { throw "$Description is not a valid timestamp." }
}

function Assert-EngineeringLifecycleTaskTemplate {
    param([Parameter(Mandatory = $true)][pscustomobject] $Record)
    $content = (([string]$Record.Content -replace "`r`n", "`n") -replace "`r", "`n")
    $expectedHeader = '# ' + [string]$Record.Metadata.taskId + ': ' + [string]$Record.Metadata.title
    if (@([regex]::Matches($content, '(?m)^# .+$') | ForEach-Object { $_.Value }).Count -ne 1 -or -not $content.Contains($expectedHeader + "`n")) { throw "Task '$([string]$Record.Metadata.taskId)' title header is invalid." }
    $skeleton = [regex]::Replace($content, '(?ms)^(<!-- engineering-memory:metadata:start)\n.*?\n(engineering-memory:metadata:end -->)$', '$1' + "`n<CONTENT>`n" + '$2')
    foreach ($section in @($script:EngineeringTaskSections | Where-Object { $_ -ne 'metadata' })) {
        $start = '<!-- engineering-memory:' + $section + ':start -->'
        $end = '<!-- engineering-memory:' + $section + ':end -->'
        $pattern = '(?ms)^(' + [regex]::Escape($start) + ')\n.*?\n(' + [regex]::Escape($end) + ')$'
        $skeleton = [regex]::Replace($skeleton, $pattern, '$1' + "`n<CONTENT>`n" + '$2')
    }
    $skeleton = $skeleton.Replace($expectedHeader, '# <TASK>: <TITLE>')
    $templatePath = Join-EngineeringPath (Split-Path -Parent $PSScriptRoot) 'templates\task.md'
    $template = (([IO.File]::ReadAllText($templatePath, [Text.Encoding]::UTF8) -replace "`r`n", "`n") -replace "`r", "`n")
    $template = $template.Replace('{{TASK_ID}}', '<TASK>').Replace('{{TITLE}}', '<TITLE>')
    $template = [regex]::Replace($template, '(?ms)^(<!-- engineering-memory:metadata:start)\n.*?\n(engineering-memory:metadata:end -->)$', '$1' + "`n<CONTENT>`n" + '$2')
    foreach ($section in @($script:EngineeringTaskSections | Where-Object { $_ -ne 'metadata' })) {
        $start = '<!-- engineering-memory:' + $section + ':start -->'
        $end = '<!-- engineering-memory:' + $section + ':end -->'
        $pattern = '(?ms)^(' + [regex]::Escape($start) + ')\n.*?\n(' + [regex]::Escape($end) + ')$'
        $template = [regex]::Replace($template, $pattern, '$1' + "`n<CONTENT>`n" + '$2')
    }
    if ($skeleton -cne $template) { throw "Task '$([string]$Record.Metadata.taskId)' does not match the locked task template." }
}

function Assert-EngineeringLifecycleTaskSemantics {
    param([Parameter(Mandatory = $true)][pscustomobject] $Record, [Parameter(Mandatory = $true)][pscustomobject] $Project)
    Assert-EngineeringLifecycleExactProperties -Value $Record.Metadata -Expected @($script:EngineeringTaskMetadataProperties) -Description "Task '$([string]$Record.Metadata.taskId)' metadata"
    foreach ($name in @('startedAt','updatedAt')) { Assert-EngineeringLifecycleTimestamp -Value $Record.Metadata.$name -Description "Task '$([string]$Record.Metadata.taskId)' $name" }
    Assert-EngineeringLifecycleTimestamp -Value $Record.Metadata.completedAt -Description "Task '$([string]$Record.Metadata.taskId)' completedAt" -AllowNull
    $claimId = [guid]::Empty
    if (-not [guid]::TryParse([string]$Record.Metadata.claimId, [ref]$claimId) -or $claimId -eq [guid]::Empty) { throw "Task '$([string]$Record.Metadata.taskId)' claimId is invalid." }
    if ($null -ne $Record.Metadata.changeRequest) {
        Assert-EngineeringLifecycleExactProperties -Value $Record.Metadata.changeRequest -Expected @($script:EngineeringChangeRequestProperties) -Description "Task '$([string]$Record.Metadata.taskId)' changeRequest"
        Assert-EngineeringLifecycleTimestamp -Value $Record.Metadata.changeRequest.updatedAt -Description "Task '$([string]$Record.Metadata.taskId)' changeRequest updatedAt"
        Assert-EngineeringLifecycleTimestamp -Value $Record.Metadata.changeRequest.mergedAt -Description "Task '$([string]$Record.Metadata.taskId)' changeRequest mergedAt" -AllowNull
        Assert-EngineeringLifecycleTimestamp -Value $Record.Metadata.changeRequest.closedAt -Description "Task '$([string]$Record.Metadata.taskId)' changeRequest closedAt" -AllowNull
        $state = [string]$Record.Metadata.changeRequest.state
        if ($state -eq 'merged' -and $null -eq $Record.Metadata.changeRequest.mergedAt) { throw "Task '$([string]$Record.Metadata.taskId)' merged change is missing mergedAt." }
        if ($state -eq 'closed' -and ($null -eq $Record.Metadata.changeRequest.closedAt -or $null -ne $Record.Metadata.changeRequest.mergedAt)) { throw "Task '$([string]$Record.Metadata.taskId)' closed change timestamps are invalid." }
        if ($state -in @('draft','open') -and ($null -ne $Record.Metadata.changeRequest.mergedAt -or $null -ne $Record.Metadata.changeRequest.closedAt)) { throw "Task '$([string]$Record.Metadata.taskId)' active change contains terminal timestamps." }
        $candidate = [ordered]@{}
        foreach ($property in $script:EngineeringChangeRequestProperties) { $candidate[$property] = $Record.Metadata.changeRequest.$property }
        $candidate.body = ''
        [void](ConvertTo-EngineeringStoredChangeRequest -ChangeRequest ([pscustomobject]$candidate) -Project $Project)
    }
    Assert-EngineeringLifecycleTaskTemplate -Record $Record
}

function Assert-EngineeringLifecycleProposalSemantics {
    param([Parameter(Mandatory = $true)][pscustomobject] $Proposal, [Parameter(Mandatory = $true)][pscustomobject] $Project)
    $status = [string]$Proposal.Metadata.status
    $expected = @('schemaVersion','proposalId','companyId','projectId','sourceTaskId','title','status','createdAt','updatedAt')
    if ($status -eq 'approved') { $expected += 'learningId' }
    Assert-EngineeringLifecycleExactProperties -Value $Proposal.Metadata -Expected $expected -Description "Learning proposal '$([string]$Proposal.Metadata.proposalId)' metadata"
    Assert-EngineeringLearningProposalIdentity -Proposal $Proposal -Project $Project
    [void](Assert-EngineeringLearningText -Value ([string]$Proposal.Metadata.title) -Name 'Learning proposal title')
    if ([string]$Proposal.Metadata.proposalId -notmatch '^PROPOSAL-\d{8}-[A-F0-9]{4}$') { throw 'Learning proposal ID is invalid.' }
    foreach ($name in @('createdAt','updatedAt')) { Assert-EngineeringLifecycleTimestamp -Value $Proposal.Metadata.$name -Description "Learning proposal '$([string]$Proposal.Metadata.proposalId)' $name" }
    if ($status -eq 'approved' -and [string]$Proposal.Metadata.learningId -notmatch '^LEARN-\d{8}-[A-F0-9]{4}$') { throw 'Approved learning proposal has an invalid learningId.' }
    $sourceTask = Get-EngineeringSourceTaskForLearningUnlocked -Project $Project -TaskId ([string]$Proposal.Metadata.sourceTaskId)
    $content = (([string]$Proposal.Content -replace "`r`n", "`n") -replace "`r", "`n")
    $start = '<!-- engineering-memory:learning-proposal:start'; $end = 'engineering-memory:learning-proposal:end -->'
    if ([regex]::Matches($content, '(?m)^' + [regex]::Escape($start) + '$').Count -ne 1 -or [regex]::Matches($content, '(?m)^' + [regex]::Escape($end) + '$').Count -ne 1 -or $content.IndexOf($start, [StringComparison]::Ordinal) -ne 0) { throw 'Learning proposal markers do not match the locked template.' }
    $principle = Get-EngineeringLearningSectionValue -Content $Proposal.Content -Heading 'Principle'
    $why = Get-EngineeringLearningSectionValue -Content $Proposal.Content -Heading 'Why it generalizes'
    $endIndex = $content.IndexOf($end, [StringComparison]::Ordinal)
    $expectedBody = "`n`n# $([string]$Proposal.Metadata.proposalId): $([string]$Proposal.Metadata.title)`n`n## Principle`n$principle`n`n## Why it generalizes`n$why`n`n## Sanitization review`n- Status: Pending explicit approval`n"
    if ($endIndex -lt 0 -or $content.Substring($endIndex + $end.Length) -cne $expectedBody) { throw 'Learning proposal content does not match the locked template.' }
    return $sourceTask
}

function Get-EngineeringLifecycleFlatMarkdownLayout {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][string] $Description,
        [switch] $AllowMissing
    )

    try { $directory = Get-Item -LiteralPath $Path -Force -ErrorAction Stop }
    catch {
        if ($AllowMissing -and -not (Test-Path -LiteralPath $Path)) { return [pscustomobject]@{ Exists = $false; Files = @() } }
        throw "$Description is missing or cannot be inspected safely."
    }
    if (($directory.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "$Description is a reparse point." }
    if (-not $directory.PSIsContainer -or $directory -isnot [IO.DirectoryInfo]) { throw "$Description is not a physical directory." }
    $files = New-Object Collections.Generic.List[object]
    foreach ($entryPath in [IO.Directory]::EnumerateFileSystemEntries($directory.FullName)) {
        $entry = Get-Item -LiteralPath $entryPath -Force -ErrorAction Stop
        if (($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "$Description contains reparse entry '$($entry.Name)'." }
        if ($entry.PSIsContainer -or $entry -isnot [IO.FileInfo]) { throw "$Description must be flat and contains unsupported directory '$($entry.Name)'." }
        if ($entry.Extension -cne '.md') { throw "$Description contains unsupported file '$($entry.Name)'." }
        $files.Add($entry)
    }
    return [pscustomobject]@{ Exists = $true; Files = @($files | Sort-Object Name) }
}

function Test-EngineeringMigrationState {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][int] $ExpectedSchemaVersion
    )
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'
    $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
    Assert-EngineeringLifecycleExactProperties -Value $settings -Expected @('schemaVersion','defaultRemote','lockTimeoutSeconds','queryRemoteHeadsBeforeCheck','personalLearningRequiresApproval','activeStatuses','terminalStatuses','supportedProviders') -Description 'Migration settings'
    Assert-EngineeringLifecycleExactProperties -Value $registry -Expected @('schemaVersion','companies','projects','ignoredRepositories') -Description 'Migration registry'
    if ([int]$settings.schemaVersion -lt 1) { throw 'Migration settings schemaVersion must be positive.' }
    if (-not ($settings.queryRemoteHeadsBeforeCheck -is [bool]) -or -not ($settings.personalLearningRequiresApproval -is [bool])) { throw 'Migration settings lifecycle flags must be Boolean values.' }
    foreach ($settingArray in @(
        [pscustomobject]@{ Name = 'activeStatuses'; Value = $settings.activeStatuses; Expected = @('in_progress','change_open','closed_unmerged') },
        [pscustomobject]@{ Name = 'terminalStatuses'; Value = $settings.terminalStatuses; Expected = @('completed','cancelled','superseded') },
        [pscustomobject]@{ Name = 'supportedProviders'; Value = $settings.supportedProviders; Expected = @('github','local') }
    )) {
        if ($settingArray.Value -isnot [array] -or (@($settingArray.Value) -join '|') -cne (@($settingArray.Expected) -join '|')) { throw "Migration settings $($settingArray.Name) does not match the locked schema." }
    }
    if (-not [bool]$settings.personalLearningRequiresApproval) { throw 'Migration settings must retain explicit personal-learning approval.' }
    $settingsForValidation = $settings | ConvertTo-Json -Depth 12 | ConvertFrom-Json; $settingsForValidation.schemaVersion = 1
    $registryForValidation = $registry | ConvertTo-Json -Depth 12 | ConvertFrom-Json; $registryForValidation.schemaVersion = 1
    $settingsErrors = @(Test-EngineeringSettings -Settings $settingsForValidation); if ($settingsErrors.Count -gt 0) { throw ('Migration settings validation failed: ' + ($settingsErrors -join '; ')) }
    $registryErrors = @(Test-EngineeringRegistry -Registry $registryForValidation -Settings $settingsForValidation); if ($registryErrors.Count -gt 0) { throw ('Migration registry validation failed: ' + ($registryErrors -join '; ')) }
    if ([int]$settings.schemaVersion -ne $ExpectedSchemaVersion -or [int]$registry.schemaVersion -ne $ExpectedSchemaVersion) { throw "Migration schema version advanced before final publication; expected $ExpectedSchemaVersion." }
    $companyIds = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    foreach ($company in @($registry.companies)) {
        Assert-EngineeringLifecycleExactProperties -Value $company -Expected @('companyId','displayName','status','createdAt','updatedAt') -Description "Company '$([string]$company.companyId)'"
        if ([string]$company.status -notin @('active','archived')) { throw "Company '$([string]$company.companyId)' status is invalid." }
        if ([string]::IsNullOrWhiteSpace([string]$company.displayName) -or -not $companyIds.Add([string]$company.companyId)) { throw "Company '$([string]$company.companyId)' identity or display name is invalid." }
        foreach ($name in @('createdAt','updatedAt')) { Assert-EngineeringLifecycleTimestamp -Value $company.$name -Description "Company '$([string]$company.companyId)' $name" }
        $companyPath = Join-Path $MemoryRoot (Join-Path (Join-Path 'companies' ([string]$company.companyId)) 'company.json')
        $mirror = Read-EngineeringJsonFile -Path $companyPath -Description 'company mirror'
        if ((ConvertTo-EngineeringCanonicalMetadataJson -Metadata $mirror) -cne (ConvertTo-EngineeringCanonicalMetadataJson -Metadata $company)) { throw "Migration company mirror '$($company.companyId)' differs from registry." }
    }
    $approvedLinks = New-Object Collections.Generic.List[object]
    $projectIds = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    foreach ($entry in @($registry.projects)) {
        Assert-EngineeringLifecycleExactProperties -Value $entry -Expected @('companyId','projectId','displayName','status','provider','remoteName','repositoryKey','localAliases','taskIdPattern','vaultRelativePath','createdAt','updatedAt') -Description "Project '$([string]$entry.projectId)'"
        if ([string]$entry.status -notin @('active','archived')) { throw "Project '$([string]$entry.projectId)' status is invalid." }
        $projectIdentity = [string]$entry.companyId + '/' + [string]$entry.projectId
        if (-not $projectIds.Add($projectIdentity) -or [string]::IsNullOrWhiteSpace([string]$entry.displayName) -or [string]::IsNullOrWhiteSpace([string]$entry.remoteName)) { throw "Project '$projectIdentity' identity or display metadata is invalid." }
        if ([string]$entry.vaultRelativePath -cne ('companies/{0}/projects/{1}' -f [string]$entry.companyId, [string]$entry.projectId)) { throw "Project '$projectIdentity' vaultRelativePath is invalid." }
        if ($entry.localAliases -isnot [array] -or @($entry.localAliases).Count -eq 0) { throw "Project '$projectIdentity' localAliases must be a nonempty array." }
        $aliases = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
        foreach ($alias in @($entry.localAliases)) { if ([string]::IsNullOrWhiteSpace([string]$alias) -or -not [IO.Path]::IsPathRooted([string]$alias) -or -not $aliases.Add([IO.Path]::GetFullPath([string]$alias))) { throw "Project '$projectIdentity' contains an invalid local alias." } }
        if ($null -ne $entry.taskIdPattern) { try { [void][regex]::new([string]$entry.taskIdPattern) } catch { throw "Project '$projectIdentity' taskIdPattern is invalid." } }
        $owner = @($registry.companies | Where-Object { [string]$_.companyId -ieq [string]$entry.companyId }) | Select-Object -First 1
        if ([string]$entry.status -eq 'active' -and [string]$owner.status -ne 'active') { throw "Active project '$projectIdentity' belongs to an archived company." }
        foreach ($name in @('createdAt','updatedAt')) { Assert-EngineeringLifecycleTimestamp -Value $entry.$name -Description "Project '$([string]$entry.projectId)' $name" }
        $company = @($registry.companies | Where-Object { [string]$_.companyId -ieq [string]$entry.companyId }) | Select-Object -First 1
        if ($null -eq $company) { throw "Migration project '$($entry.projectId)' has no company." }
        $project = New-EngineeringLifecycleProject -Company $company -ProjectEntry $entry -MemoryRoot $MemoryRoot -Settings $settings
        $mirror = Read-EngineeringJsonFile -Path (Join-Path $project.VaultPath 'project.json') -Description 'project mirror'
        if ((ConvertTo-EngineeringCanonicalMetadataJson -Metadata $mirror) -cne (ConvertTo-EngineeringCanonicalMetadataJson -Metadata $entry)) { throw "Migration project mirror '$($entry.projectId)' differs from registry." }
        foreach ($record in @(Get-EngineeringValidatedTaskRecords -Project $project)) { Assert-EngineeringLifecycleTaskSemantics -Record $record -Project $project }
        $proposalDirectory = Join-Path $project.VaultPath 'learning-proposals'
        $proposalLayout = Get-EngineeringLifecycleFlatMarkdownLayout -Path $proposalDirectory -Description "Learning proposal directory for '$projectIdentity'"
        foreach ($proposalFile in @($proposalLayout.Files)) {
            $proposal = [pscustomobject]@{ Path = $proposalFile.FullName; Content = [IO.File]::ReadAllText($proposalFile.FullName, [Text.Encoding]::UTF8); Metadata = ConvertFrom-EngineeringLearningContent -Content ([IO.File]::ReadAllText($proposalFile.FullName, [Text.Encoding]::UTF8)) -Kind 'learning-proposal' }
            $sourceTask = Assert-EngineeringLifecycleProposalSemantics -Proposal $proposal -Project $project
            if ([string]$proposal.Metadata.status -eq 'approved') { $approvedLinks.Add([pscustomobject]@{ LearningId = [string]$proposal.Metadata.learningId; Project = $project; Proposal = $proposal; SourceTask = $sourceTask }) }
        }
    }
    $personal = Join-EngineeringPath $MemoryRoot 'personal\reusable-learnings'
    $personalLayout = Get-EngineeringLifecycleFlatMarkdownLayout -Path $personal -Description 'Personal learning directory' -AllowMissing
    if ($personalLayout.Exists) {
        $personalIds = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::Ordinal)
        foreach ($file in @($personalLayout.Files)) {
            $content = [IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8)
            $metadata = ConvertFrom-EngineeringLearningContent -Content $content -Kind 'reusable-learning'
            Assert-EngineeringLifecycleExactProperties -Value $metadata -Expected @('schemaVersion','learningId','title','createdAt','updatedAt') -Description "Reusable learning '$($file.Name)' metadata"
            $learningId = [string]$metadata.learningId
            if ([int]$metadata.schemaVersion -ne 1 -or $learningId -notmatch '^LEARN-\d{8}-[A-F0-9]{4}$' -or $learningId -cne [IO.Path]::GetFileNameWithoutExtension($file.Name)) { throw "Reusable learning '$($file.Name)' identity is invalid." }
            foreach ($name in @('createdAt','updatedAt')) { Assert-EngineeringLifecycleTimestamp -Value $metadata.$name -Description "Reusable learning '$learningId' $name" }
            $links = @($approvedLinks | Where-Object { [string]$_.LearningId -ceq $learningId })
            if ($links.Count -ne 1) { throw "Reusable learning '$learningId' must have exactly one approved proposal linkage." }
            [void](Assert-EngineeringReusableLearningRecord -Path $file.FullName -Project $links[0].Project -Proposal $links[0].Proposal -SourceTask $links[0].SourceTask)
            [void]$personalIds.Add($learningId)
        }
        foreach ($link in $approvedLinks) { if (-not $personalIds.Contains([string]$link.LearningId)) { throw "Approved proposal points to missing personal learning '$([string]$link.LearningId)'." } }
    } elseif ($approvedLinks.Count -gt 0) { throw 'Approved learning proposals exist without a personal learning directory.' }
}

function Invoke-EngineeringLifecycleMaintenanceDrain {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][pscustomobject] $Settings,
        [Parameter(Mandatory = $true)][string] $OwnerId
    )

    Assert-EngineeringMaintenanceOwnerUnlocked -MemoryRoot $MemoryRoot -OwnerId $OwnerId | Out-Null
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry maintenance-drain snapshot'
    foreach ($entry in @($registry.projects | Sort-Object { [string]$_.companyId }, { [string]$_.projectId })) {
        $company = @($registry.companies | Where-Object { [string]$_.companyId -ieq [string]$entry.companyId }) | Select-Object -First 1
        if ($null -eq $company) { continue }
        $project = New-EngineeringLifecycleProject -Company $company -ProjectEntry $entry -MemoryRoot $MemoryRoot -Settings $Settings
        # A registry mutation that began before gate publication may have committed its
        # registry entry but not yet published the project mirror. It cannot have task
        # writers yet, so do not create its vault while draining; the later registry lock
        # waits for registration to finish and the backup includes the completed mirror.
        if (-not (Test-Path -LiteralPath $project.VaultPath -PathType Container)) { continue }
        $lockPath = Get-EngineeringProjectTaskLockPath -Project $project
        # Invoke-WithEngineeringLock creates its lock file. If it is absent there is
        # no writer already holding or waiting on this project; post-gate writers
        # fail their maintenance check, so an artifact-free drain can skip it.
        if (-not (Test-Path -LiteralPath $lockPath -PathType Leaf)) { continue }
        Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Settings.lockTimeoutSeconds) -Action {
            Assert-EngineeringMaintenanceOwnerUnlocked -MemoryRoot $MemoryRoot -OwnerId $OwnerId | Out-Null
        }
    }
    $personalLockPath = Get-EngineeringPersonalLearningLockPath -MemoryRoot $MemoryRoot
    if (Test-Path -LiteralPath $personalLockPath -PathType Leaf) {
        Invoke-WithEngineeringLock -LockPath $personalLockPath -TimeoutSeconds ([int]$Settings.lockTimeoutSeconds) -Action {
            Assert-EngineeringMaintenanceOwnerUnlocked -MemoryRoot $MemoryRoot -OwnerId $OwnerId | Out-Null
        }
    }
}

function Invoke-EngineeringStoreMigration {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][int] $TargetSchemaVersion,
        [string] $MemoryRoot = $null,
        [hashtable] $MigrationSteps = $null
    )

    if ($TargetSchemaVersion -lt 1) { throw (New-EngineeringLifecycleException -Message 'TargetSchemaVersion must be positive.') }
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    Assert-EngineeringLifecycleMigrationRootsPhysical -MemoryRoot $paths.Root
    if (-not (Test-Path -LiteralPath $paths.Settings -PathType Leaf)) { Initialize-EngineeringMemory -MemoryRoot $paths.Root | Out-Null }
    $settingsForLock = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'
    $selectedSteps = if ($PSBoundParameters.ContainsKey('MigrationSteps') -and $null -ne $MigrationSteps) { $MigrationSteps } else { Get-EngineeringBuiltInMigrations }
    $gate = $null
    $result = $null
    $operationFailure = $null
    $cleanupFailure = $null
    try {
        $gate = New-EngineeringMaintenanceMarker -MemoryRoot $paths.Root
        Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleMaintenanceGateInjector -Arguments @('after-publish', [string]$gate.OwnerId, [string]$gate.Path)
        Invoke-EngineeringLifecycleMaintenanceDrain -MemoryRoot $paths.Root -Settings $settingsForLock -OwnerId ([string]$gate.OwnerId)
        $result = Invoke-WithEngineeringLock -LockPath $paths.RegistryLock -TimeoutSeconds ([int]$settingsForLock.lockTimeoutSeconds) -Action {
            Assert-EngineeringMaintenanceOwnerUnlocked -MemoryRoot $paths.Root -OwnerId ([string]$gate.OwnerId) | Out-Null
            $settings = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'
            $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
            $current = [int]$settings.schemaVersion
            if ([int]$registry.schemaVersion -ne $current) { throw (New-EngineeringLifecycleException -Message 'Settings and registry schema versions do not match.') }
            if ($TargetSchemaVersion -eq $current) { return [pscustomobject]@{ SchemaVersion = $current; Idempotent = $true; BackupPath = $null } }
            if ($TargetSchemaVersion -lt $current) { throw (New-EngineeringLifecycleException -Message 'Schema migrations cannot move backwards.') }
            $steps = $selectedSteps
            foreach ($version in (($current + 1)..$TargetSchemaVersion)) { if (-not $steps.ContainsKey($version)) { throw (New-EngineeringLifecycleException -Message "No continuous migration step exists for version $version.") } }
            $backupPath = Join-Path $paths.Root (Join-Path 'backups' ((Get-Date).ToUniversalTime().ToString('yyyyMMddTHHmmssfff') + '-' + [guid]::NewGuid().ToString('N')))
            $backupComplete = $false
            try {
                [void](New-EngineeringLifecycleBackup -MemoryRoot $paths.Root -BackupPath $backupPath)
                $backupComplete = $true
                foreach ($version in (($current + 1)..$TargetSchemaVersion)) {
                    $context = [pscustomobject]@{ MemoryRoot = $paths.Root; FromVersion = $version - 1; ToVersion = $version }
                    & $steps[$version] $context
                    Test-EngineeringMigrationState -MemoryRoot $paths.Root -ExpectedSchemaVersion $current
                }
                $settingsAfter = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'
                $registryAfter = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
                $settingsAfter.schemaVersion = $TargetSchemaVersion
                $registryAfter.schemaVersion = $TargetSchemaVersion
                Write-EngineeringTextAtomic -Path $paths.Settings -Content ($settingsAfter | ConvertTo-Json -Depth 12)
                Write-EngineeringTextAtomic -Path $paths.Registry -Content ($registryAfter | ConvertTo-Json -Depth 12)
                Test-EngineeringMigrationState -MemoryRoot $paths.Root -ExpectedSchemaVersion $TargetSchemaVersion
                return [pscustomobject]@{ SchemaVersion = $TargetSchemaVersion; Idempotent = $false; BackupPath = $backupPath }
            } catch {
                $failure = $_
                if (-not $backupComplete) { throw (New-EngineeringLifecycleException -Message "Migration failed before mutation: $($failure.Exception.Message)") }
                try { Restore-EngineeringLifecycleMigrationTrees -MemoryRoot $paths.Root -BackupRoot $backupPath } catch { throw (New-EngineeringLifecycleException -Message "Migration failed and rollback also failed: $($failure.Exception.Message) $($_.Exception.Message)") }
                throw (New-EngineeringLifecycleException -Message "Migration failed: $($failure.Exception.Message)")
            }
        }
    } catch { $operationFailure = $_ }
    finally {
        if ($null -ne $gate) {
            try {
                Invoke-EngineeringLifecycleInjector -Name EngineeringLifecycleMaintenanceGateInjector -Arguments @('before-clear', [string]$gate.OwnerId, [string]$gate.Path)
                Remove-EngineeringMaintenanceMarker -MemoryRoot $paths.Root -OwnerId ([string]$gate.OwnerId)
            } catch { $cleanupFailure = $_ }
        }
    }
    if ($null -ne $cleanupFailure) {
        $message = if ($null -eq $operationFailure) { "Migration maintenance cleanup failed: $($cleanupFailure.Exception.Message)" } else { "Migration failed and maintenance cleanup also failed: $($operationFailure.Exception.Message) $($cleanupFailure.Exception.Message)" }
        throw (New-EngineeringLifecycleException -Message $message)
    }
    if ($null -ne $operationFailure) {
        if ($operationFailure.Exception.Data['ExitCategory'] -eq 5) { throw $operationFailure }
        throw (New-EngineeringLifecycleException -Message "Migration failed: $($operationFailure.Exception.Message)")
    }
    return $result
}
