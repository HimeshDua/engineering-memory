Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$script:EngineeringReconciliationWriteFailureInjector = $null

function New-EngineeringReconciliationEnvironmentException {
    param([Parameter(Mandatory = $true)][string] $Message)

    $exception = New-Object System.InvalidOperationException($Message)
    $exception.Data['ExitCategory'] = 4
    return $exception
}

function Get-EngineeringReconciliationRepositoryContext {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [scriptblock] $CommandInvoker = $null
    )

    try {
        $remoteName = if ($Project.Project.PSObject.Properties.Name -contains 'remoteName' -and -not [string]::IsNullOrWhiteSpace([string]$Project.Project.remoteName)) { [string]$Project.Project.remoteName } else { 'origin' }
        $context = Get-GitRepositoryContext -RepositoryPath $RepositoryPath -RemoteName $remoteName -CommandInvoker $CommandInvoker
    } catch {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The repository context could not be verified for live change reconciliation.')
    }
    if ([string]$context.RepositoryKey -cne [string]$Project.Project.repositoryKey) {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The repository does not match the resolved engineering-memory project.')
    }
    return $context
}

function Get-EngineeringAuthenticatedProviderAdapter {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [scriptblock] $CommandInvoker = $null
    )

    try {
        $adapter = Get-ProviderAdapter -Provider ([string]$Project.Project.provider) -CommandInvoker $CommandInvoker
        $verifyAuthentication = $adapter.VerifyAuthentication
        $authentication = & $verifyAuthentication ([string]$Project.Project.repositoryKey)
    } catch {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The configured change-request provider is unavailable.')
    }
    if ($null -eq $authentication -or $null -eq $authentication.PSObject.Properties['Success'] -or -not [bool]$authentication.Success) {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The configured change-request provider could not authenticate for this repository.')
    }
    return $adapter
}

function Get-EngineeringVerifiedProviderChange {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][pscustomobject] $Adapter,
        [string] $ChangeId = $null,
        [string] $Branch = $null
    )

    try {
        if (-not [string]::IsNullOrWhiteSpace($ChangeId)) {
            $operation = $Adapter.GetChangeById
            $change = & $operation ([string]$Project.Project.repositoryKey) $ChangeId
        } elseif (-not [string]::IsNullOrWhiteSpace($Branch)) {
            $operation = $Adapter.GetChangeByBranch
            $change = & $operation ([string]$Project.Project.repositoryKey) $Branch
        } else {
            throw 'A change ID or branch is required.'
        }
        $normalized = ConvertTo-EngineeringStoredChangeRequest -ChangeRequest $change -Project $Project
    } catch {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The live change-request state could not be verified.')
    }
    if (-not [string]::IsNullOrWhiteSpace($ChangeId) -and [string]$normalized.Metadata.id -cne $ChangeId.Trim()) {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'The provider returned a different change-request identity than requested.')
    }
    return $normalized
}

function Test-EngineeringProgressEvent {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Record,
        [Parameter(Mandatory = $true)][string] $Value
    )

    $separator = " $([char]0x2014) "
    foreach ($item in @(Get-EngineeringListItems -Content ([string]$Record.Content) -Section progress)) {
        $existingValue = [string]$item
        $separatorIndex = $existingValue.IndexOf($separator, [System.StringComparison]::Ordinal)
        if ($separatorIndex -gt 0) {
            $timestampPrefix = $existingValue.Substring(0, $separatorIndex)
            $parsedTimestamp = [DateTimeOffset]::MinValue
            if ([DateTimeOffset]::TryParse($timestampPrefix, [ref]$parsedTimestamp)) {
                $existingValue = $existingValue.Substring($separatorIndex + $separator.Length)
            }
        }
        if ($existingValue -ceq $Value) { return $true }
    }
    return $false
}

function New-EngineeringChangeRecordCandidate {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Record,
        [Parameter(Mandatory = $true)][pscustomobject] $Change,
        [Parameter(Mandatory = $true)][ValidateSet('change_open', 'closed_unmerged')][string] $Status,
        [string] $ProgressEvent = $null,
        [string] $ProgressTimestamp = $null
    )

    $eventAlreadyPresent = -not [string]::IsNullOrWhiteSpace($ProgressEvent) -and (Test-EngineeringProgressEvent -Record $Record -Value $ProgressEvent)
    $metadata = Copy-EngineeringTaskMetadata -Metadata $Record.Metadata
    $metadata.status = $Status
    $metadata.changeRequest = $Change.Metadata
    $metadata.updatedAt = [string]$Record.Metadata.updatedAt
    $content = Set-EngineeringControlledSection -Content ([string]$Record.Content) -Section change-description -Value ([string]$Change.Body)
    $content = Set-EngineeringRecordMetadataContent -Content $content -Metadata $metadata
    $candidate = [pscustomobject]@{ Path = $Record.Path; Content = $content; Metadata = $metadata }
    if ([string]$candidate.Content -ceq [string]$Record.Content -and ([string]::IsNullOrWhiteSpace($ProgressEvent) -or $eventAlreadyPresent)) {
        return $Record
    }
    $metadata.updatedAt = [string]$Change.Metadata.updatedAt
    $content = Set-EngineeringRecordMetadataContent -Content $content -Metadata $metadata
    $candidate = [pscustomobject]@{ Path = $Record.Path; Content = $content; Metadata = $metadata }
    if (-not [string]::IsNullOrWhiteSpace($ProgressEvent) -and -not $eventAlreadyPresent) {
        $candidate = Add-EngineeringTaskItemToRecord -Record $candidate -Section progress -Value $ProgressEvent -Timestamp $ProgressTimestamp
    }
    return $candidate
}

function Assert-EngineeringChangeIdAvailableUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $ChangeId,
        [string] $ExcludedTaskId = $null
    )

    foreach ($record in @(Get-EngineeringTasksUnlocked -Project $Project -Location all)) {
        if (-not [string]::IsNullOrWhiteSpace($ExcludedTaskId) -and [string]$record.Metadata.taskId -ieq $ExcludedTaskId) { continue }
        # A superseded record handed its change to the task that replaced it.
        if ([string]$record.Metadata.status -ieq 'superseded') { continue }
        if ($null -ne $record.Metadata.changeRequest -and [string]$record.Metadata.changeRequest.id -ieq $ChangeId) {
            throw "Change request '$ChangeId' is already bound to task '$([string]$record.Metadata.taskId)'."
        }
    }
}

function Set-EngineeringChangeRequest {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [string] $ChangeId = $null,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [bool] $AllowBranchMismatch = $false,
        [string] $BranchMismatchReason = $null,
        [scriptblock] $CommandInvoker = $null
    )

    if ($AllowBranchMismatch -and [string]::IsNullOrWhiteSpace($BranchMismatchReason)) {
        throw 'BranchMismatchReason is required when AllowBranchMismatch is enabled.'
    }
    if ($null -ne $BranchMismatchReason) {
        if ($BranchMismatchReason.IndexOf("`r", [System.StringComparison]::Ordinal) -ge 0 -or $BranchMismatchReason.IndexOf("`n", [System.StringComparison]::Ordinal) -ge 0) {
            throw 'BranchMismatchReason must be a single-line value.'
        }
        Test-EngineeringMarkerValue -Value $BranchMismatchReason -Name 'BranchMismatchReason'
    }
    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    $context = Get-EngineeringReconciliationRepositoryContext -Project $Project -RepositoryPath $RepositoryPath -CommandInvoker $CommandInvoker
    $adapter = Get-EngineeringAuthenticatedProviderAdapter -Project $Project -CommandInvoker $CommandInvoker
    $lookupBranch = ConvertTo-EngineeringTaskBranch -Branch ([string]$context.CurrentBranch)
    $change = Get-EngineeringVerifiedProviderChange -Project $Project -Adapter $adapter -ChangeId $ChangeId -Branch $lookupBranch
    if ([string]$change.Metadata.state -notin @('draft', 'open')) {
        throw 'Only an open or draft change request can be bound to an active task.'
    }

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Repair-EngineeringInterruptedTaskMovesUnlocked -Project $Project
        $path = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Active task '$canonicalTaskId' was not found." }
        $record = Read-EngineeringTaskRecord -Path $path -Project $Project
        Assert-EngineeringChangeIdAvailableUnlocked -Project $Project -ChangeId ([string]$change.Metadata.id) -ExcludedTaskId $canonicalTaskId
        $branchMismatch = [string]$change.Metadata.sourceBranch -cne [string]$record.Metadata.branch
        if ($branchMismatch -and -not $AllowBranchMismatch) {
            throw "Change-request branch mismatch: provider branch '$([string]$change.Metadata.sourceBranch)' does not equal task branch '$([string]$record.Metadata.branch)'."
        }
        $event = if ($branchMismatch) { 'Change-request branch mismatch accepted: ' + $BranchMismatchReason.Trim() } else { $null }
        $candidate = New-EngineeringChangeRecordCandidate -Record $record -Change $change -Status change_open -ProgressEvent $event -ProgressTimestamp (Get-EngineeringTimestamp)
        if ([string]$candidate.Content -ceq [string]$record.Content) { return $record }
        $updated = Write-EngineeringTaskRecordUnlocked -Record $candidate -Project $Project
        Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
        return $updated
    }
}

function New-EngineeringReconciliationResult {
    param(
        [Parameter(Mandatory = $true)][bool] $Skipped,
        [AllowNull()][string] $Warning,
        [Parameter(Mandatory = $true)][int] $TransitionCount,
        [object[]] $Records = @()
    )

    return [pscustomobject][ordered]@{
        Skipped = $Skipped
        Warning = $Warning
        TransitionCount = $TransitionCount
        Records = @($Records)
    }
}

function Get-EngineeringBoundTaskMembership {
    param([Parameter(Mandatory = $true)][AllowEmptyCollection()][object[]] $Records)

    $membership = New-Object 'System.Collections.Generic.Dictionary[string,string]' ([System.StringComparer]::Ordinal)
    foreach ($record in @($Records)) {
        if ($null -eq $record.Metadata.changeRequest) { continue }
        $taskId = [string]$record.Metadata.taskId
        $changeId = [string]$record.Metadata.changeRequest.id
        if ($membership.ContainsKey($taskId)) { throw "Active bound-task membership contains duplicate task '$taskId'." }
        $membership.Add($taskId, $changeId)
    }
    return $membership
}

function Test-EngineeringBoundTaskMembershipEqual {
    param(
        [Parameter(Mandatory = $true)] $Expected,
        [Parameter(Mandatory = $true)] $Actual
    )

    if ($Expected.Count -ne $Actual.Count) { return $false }
    foreach ($taskId in $Expected.Keys) {
        if (-not $Actual.ContainsKey($taskId) -or [string]$Actual[$taskId] -cne [string]$Expected[$taskId]) { return $false }
    }
    return $true
}

function Invoke-EngineeringReconciliation {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [bool] $SkipProvider = $false,
        [scriptblock] $CommandInvoker = $null
    )

    if ($SkipProvider -or [string]$Project.Project.provider -ieq 'local') {
        return New-EngineeringReconciliationResult -Skipped $true -Warning 'live-evidence-skipped' -TransitionCount 0
    }

    [void](Get-EngineeringReconciliationRepositoryContext -Project $Project -RepositoryPath $RepositoryPath -CommandInvoker $CommandInvoker)
    $adapter = Get-EngineeringAuthenticatedProviderAdapter -Project $Project -CommandInvoker $CommandInvoker
    try {
        $readRecords = @(Get-EngineeringTasks -Project $Project -Location active | Where-Object { $null -ne $_.Metadata.changeRequest })
    } catch {
        throw (New-EngineeringReconciliationEnvironmentException -Message 'Active engineering-memory records could not be read for reconciliation.')
    }
    $liveByTask = [ordered]@{}
    foreach ($record in $readRecords) {
        $taskId = [string]$record.Metadata.taskId
        $recordedChangeId = [string]$record.Metadata.changeRequest.id
        $liveByTask[$taskId] = Get-EngineeringVerifiedProviderChange -Project $Project -Adapter $adapter -ChangeId $recordedChangeId
    }

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        $expectedMembership = Get-EngineeringBoundTaskMembership -Records $readRecords
        $lockedBoundRecords = @(Get-EngineeringTasksUnlocked -Project $Project -Location active | Where-Object { $null -ne $_.Metadata.changeRequest })
        $lockedMembership = Get-EngineeringBoundTaskMembership -Records $lockedBoundRecords
        if (-not (Test-EngineeringBoundTaskMembershipEqual -Expected $expectedMembership -Actual $lockedMembership)) {
            throw 'Active bound-task membership changed while live change-request state was being read.'
        }

        $operations = New-Object 'System.Collections.Generic.List[object]'
        foreach ($readRecord in $readRecords) {
            $taskId = [string]$readRecord.Metadata.taskId
            $path = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $taskId
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Task '$taskId' changed while live state was being read." }
            $record = Read-EngineeringTaskRecord -Path $path -Project $Project
            if ($null -eq $record.Metadata.changeRequest -or [string]$record.Metadata.changeRequest.id -cne [string]$readRecord.Metadata.changeRequest.id) {
                throw "Task '$taskId' change-request identity changed while live state was being read."
            }
            $change = $liveByTask[$taskId]
            Assert-EngineeringChangeIdAvailableUnlocked -Project $Project -ChangeId ([string]$change.Metadata.id) -ExcludedTaskId $taskId
            $state = [string]$change.Metadata.state
            if ($state -in @('draft', 'open')) {
                $candidate = New-EngineeringChangeRecordCandidate -Record $record -Change $change -Status change_open
                $destination = $null
            } elseif ($state -ceq 'closed') {
                $candidate = New-EngineeringChangeRecordCandidate -Record $record -Change $change -Status closed_unmerged -ProgressEvent 'Change request closed without merge.' -ProgressTimestamp ([string]$change.Metadata.closedAt)
                $destination = $null
            } elseif ($state -ceq 'merged') {
                $candidate = New-EngineeringChangeRecordCandidate -Record $record -Change $change -Status change_open -ProgressEvent 'Change request merged.' -ProgressTimestamp ([string]$change.Metadata.mergedAt)
                $mergedAt = [DateTimeOffset]::MinValue
                [void][DateTimeOffset]::TryParse([string]$change.Metadata.mergedAt, [ref]$mergedAt)
                $destination = Get-EngineeringTaskPath -Project $Project -Lifecycle completed -TaskId $taskId -Year $mergedAt.ToString('yyyy')
                if (Test-Path -LiteralPath $destination) { throw "Terminal task destination already exists: $destination" }
                $terminalMetadata = Copy-EngineeringTaskMetadata -Metadata $candidate.Metadata
                $terminalMetadata.status = 'completed'
                $terminalMetadata.completedAt = [string]$change.Metadata.mergedAt
                $terminalMetadata.updatedAt = [string]$change.Metadata.mergedAt
                $terminalContent = Set-EngineeringRecordMetadataContent -Content ([string]$candidate.Content) -Metadata $terminalMetadata
                $terminalCandidate = [pscustomobject]@{ Path = $destination; Content = $terminalContent; Metadata = $terminalMetadata }
                $terminalErrors = @(Test-EngineeringTaskRecord -Record $terminalCandidate -Project $Project -SkipProjectIdentityUsage)
                if ($terminalErrors.Count -gt 0) { throw "Merged task '$taskId' is not safely archivable: $($terminalErrors -join '; ')" }
            } else {
                throw (New-EngineeringReconciliationEnvironmentException -Message 'The provider returned an unsupported live change-request state.')
            }

            if ($state -ceq 'merged' -or [string]$candidate.Content -cne [string]$record.Content) {
                $operations.Add([pscustomobject][ordered]@{
                    TaskId = $taskId
                    Original = $record
                    Candidate = $candidate
                    State = $state
                    Destination = $destination
                })
            }
        }

        $applied = New-Object 'System.Collections.Generic.List[object]'
        $createdDirectories = New-Object 'System.Collections.Generic.List[string]'
        try {
            foreach ($operation in $operations) {
                if ($null -ne $script:EngineeringReconciliationWriteFailureInjector) { & $script:EngineeringReconciliationWriteFailureInjector }
                if ([string]$operation.State -ceq 'merged') {
                    $destinationDirectory = Split-Path -Parent ([string]$operation.Destination)
                    $directoryExisted = Test-Path -LiteralPath $destinationDirectory -PathType Container
                    $updated = Close-EngineeringTaskUnlocked -Project $Project -TaskId ([string]$operation.TaskId) -Outcome completed -Reason '' -CompletedAtTimestamp ([string]$operation.Candidate.Metadata.changeRequest.mergedAt) -Record $operation.Candidate -SkipIndex
                    if (-not $directoryExisted -and (Test-Path -LiteralPath $destinationDirectory -PathType Container)) { $createdDirectories.Add($destinationDirectory) }
                } else {
                    $updated = Write-EngineeringTaskRecordUnlocked -Record $operation.Candidate -Project $Project
                }
                $applied.Add([pscustomobject][ordered]@{ Operation = $operation; Updated = $updated })
            }
        } catch {
            $applyError = $_
            $rollbackErrors = New-Object 'System.Collections.Generic.List[string]'
            for ($index = $applied.Count - 1; $index -ge 0; $index--) {
                $appliedItem = $applied[$index]
                $operation = $appliedItem.Operation
                try {
                    if ([string]$operation.State -ceq 'merged') {
                        if (-not (Test-Path -LiteralPath ([string]$operation.Destination) -PathType Leaf)) { throw "Merged rollback destination is missing: $($operation.Destination)" }
                        if (Test-Path -LiteralPath ([string]$operation.Original.Path)) { throw "Merged rollback source already exists: $($operation.Original.Path)" }
                        [System.IO.File]::Move([string]$operation.Destination, [string]$operation.Original.Path)
                    }
                    Write-EngineeringTextAtomic -Path ([string]$operation.Original.Path) -Content ([string]$operation.Original.Content)
                } catch {
                    $rollbackErrors.Add($_.Exception.Message)
                }
            }
            foreach ($directory in @($createdDirectories | Sort-Object Length -Descending)) {
                try {
                    if ((Test-Path -LiteralPath $directory -PathType Container) -and [System.IO.Directory]::GetFileSystemEntries($directory).Length -eq 0) {
                        [System.IO.Directory]::Delete($directory, $false)
                    }
                } catch {
                    $rollbackErrors.Add($_.Exception.Message)
                }
            }
            if ($rollbackErrors.Count -gt 0) {
                throw "Engineering reconciliation failed: $($applyError.Exception.Message) Rollback also failed: $($rollbackErrors -join '; ')"
            }
            throw $applyError
        }

        Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
        return New-EngineeringReconciliationResult -Skipped $false -Warning $null -TransitionCount $operations.Count -Records @($applied | ForEach-Object { $_.Updated })
    }
}

function Update-EngineeringFinishedChangeRequest {
    # Reconciliation reads active records only, so a finished record keeps the change state it had when it closed.
    # This refreshes that change metadata and logs it. The task status, completedAt and description stay as they were.
    # Records are independent here: one failure never blocks the others or hides the ones already saved, and a rerun
    # picks up what is left.
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [string] $TaskId = $null,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [scriptblock] $CommandInvoker = $null
    )

    $refreshed = New-Object 'System.Collections.Generic.List[object]'
    $failed = New-Object 'System.Collections.Generic.List[object]'
    if ([string]$Project.Project.provider -ieq 'local') {
        return [pscustomobject][ordered]@{ Warning = 'live-evidence-skipped'; Refreshed = @(); Failed = @() }
    }

    $finished = @(Get-EngineeringTasks -Project $Project -Location all | Where-Object { @($Project.Settings.terminalStatuses) -contains [string]$_.Metadata.status })
    if ([string]::IsNullOrWhiteSpace($TaskId)) {
        $selected = @($finished | Where-Object { $null -ne $_.Metadata.changeRequest -and [string]$_.Metadata.changeRequest.state -in @('draft', 'open') })
    } else {
        $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
        $selected = @($finished | Where-Object { [string]$_.Metadata.taskId -ceq $canonicalTaskId })
        if ($selected.Count -eq 0) {
            if (Test-Path -LiteralPath (Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId) -PathType Leaf) {
                throw "Task '$canonicalTaskId' is still active. Use reconcile for active tasks."
            }
            throw "Finished task '$canonicalTaskId' was not found."
        }
        if ($null -eq $selected[0].Metadata.changeRequest) { throw "Finished task '$canonicalTaskId' has no change request." }
    }
    if ($selected.Count -eq 0) { return [pscustomobject][ordered]@{ Warning = $null; Refreshed = @(); Failed = @() } }

    [void](Get-EngineeringReconciliationRepositoryContext -Project $Project -RepositoryPath $RepositoryPath -CommandInvoker $CommandInvoker)
    $adapter = Get-EngineeringAuthenticatedProviderAdapter -Project $Project -CommandInvoker $CommandInvoker
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    foreach ($readRecord in $selected) {
        $readTaskId = [string]$readRecord.Metadata.taskId
        try {
            $change = Get-EngineeringVerifiedProviderChange -Project $Project -Adapter $adapter -ChangeId ([string]$readRecord.Metadata.changeRequest.id)
            $transition = Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
                Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
                $record = Read-EngineeringTaskRecord -Path ([string]$readRecord.Path) -Project $Project
                $stored = $record.Metadata.changeRequest
                # A merge is final. Another session may have saved it after this session read the change as open.
                if ($null -ne $stored -and [string]$stored.state -ceq 'merged') { return $null }
                if ($null -eq $stored -or [string]$stored.id -cne [string]$change.Metadata.id) { throw "Task '$readTaskId' changed while live state was being read." }
                $unchanged = @('state', 'mergedAt', 'closedAt' | Where-Object { [string]$stored.$_ -cne [string]$change.Metadata.$_ }).Count -eq 0
                if ($unchanged) { return $null }

                $timestamp = Get-EngineeringTimestamp
                $metadata = Copy-EngineeringTaskMetadata -Metadata $record.Metadata
                $metadata.changeRequest = $change.Metadata
                $metadata.updatedAt = $timestamp
                $candidate = [pscustomobject]@{ Path = $record.Path; Content = (Set-EngineeringRecordMetadataContent -Content ([string]$record.Content) -Metadata $metadata); Metadata = $metadata }
                $event = "Change request state refreshed: $([string]$stored.state) to $([string]$change.Metadata.state)."
                if (-not (Test-EngineeringProgressEvent -Record $candidate -Value $event)) {
                    $candidate = Add-EngineeringTaskItemToRecord -Record $candidate -Section progress -Value $event -Timestamp $timestamp
                }
                if ($null -ne $script:EngineeringReconciliationWriteFailureInjector) { & $script:EngineeringReconciliationWriteFailureInjector }
                [void](Write-EngineeringTaskRecordUnlocked -Record $candidate -Project $Project)
                return [pscustomobject][ordered]@{ TaskId = $readTaskId; From = [string]$stored.state; To = [string]$change.Metadata.state }
            }
            if ($null -ne $transition) { $refreshed.Add($transition) }
        } catch {
            $failed.Add([pscustomobject][ordered]@{ TaskId = $readTaskId; Reason = $_.Exception.Message })
        }
    }
    return [pscustomobject][ordered]@{ Warning = $null; Refreshed = $refreshed.ToArray(); Failed = $failed.ToArray() }
}
