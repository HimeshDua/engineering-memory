Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

function Get-EngineeringMeaningfulTokens {
    param([string[]] $Values)

    $stopwords = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($stopword in @('this', 'that', 'with', 'from', 'into', 'when', 'where', 'issue', 'task', 'work', 'bug', 'fix', 'feature', 'update', 'change', 'branch', 'pull', 'request')) {
        [void]$stopwords.Add($stopword)
    }
    $tokens = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($value in @($Values)) {
        if ([string]::IsNullOrWhiteSpace([string]$value)) { continue }
        $normalized = [regex]::Replace(([string]$value).ToLowerInvariant(), '[^\p{L}\p{Nd}]', ' ')
        foreach ($token in @($normalized -split '\s+' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })) {
            if ($token.Length -ge 4 -and -not $stopwords.Contains($token)) {
                [void]$tokens.Add($token)
            }
        }
    }
    $result = [string[]]@($tokens)
    [array]::Sort($result, [System.StringComparer]::Ordinal)
    return $result
}

function Expand-EngineeringOverlapItems {
    param([AllowNull()] $Value)

    if ($null -eq $Value) { return }
    if ($Value -is [System.Array]) {
        foreach ($item in $Value) { Expand-EngineeringOverlapItems -Value $item }
        return
    }
    return $Value
}

function Get-EngineeringTokenIntersectionCount {
    param(
        [string[]] $Left,
        [string[]] $Right
    )

    $rightSet = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($token in @($Right)) { [void]$rightSet.Add([string]$token) }
    $count = 0
    foreach ($token in @($Left)) {
        if ($rightSet.Contains([string]$token)) { $count++ }
    }
    return $count
}

function Test-EngineeringBoundedIdentity {
    param(
        [AllowNull()][string] $Text,
        [AllowNull()][string] $Identity
    )

    if ([string]::IsNullOrWhiteSpace($Text) -or [string]::IsNullOrWhiteSpace($Identity)) { return $false }
    $pattern = '(?i)(?<![A-Z0-9._-])' + [regex]::Escape($Identity) + '(?![A-Z0-9._-])'
    return [regex]::IsMatch($Text, $pattern)
}

function ConvertTo-EngineeringOverlapBranch {
    param(
        [AllowNull()][string] $Branch,
        [AllowNull()][string] $RemoteName
    )

    if ([string]::IsNullOrWhiteSpace($Branch)) { return $null }
    $normalized = $Branch.Trim()
    if ($normalized.StartsWith('refs/heads/', [System.StringComparison]::OrdinalIgnoreCase)) {
        return $normalized.Substring('refs/heads/'.Length)
    }
    if ($normalized.StartsWith('refs/remotes/', [System.StringComparison]::OrdinalIgnoreCase)) {
        $normalized = $normalized.Substring('refs/remotes/'.Length)
    }
    if (-not [string]::IsNullOrWhiteSpace($RemoteName)) {
        $remotePrefix = $RemoteName.Trim() + '/'
        if ($normalized.StartsWith($remotePrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
            return $normalized.Substring($remotePrefix.Length)
        }
    }
    return $normalized
}

function New-EngineeringOverlapEvidence {
    param(
        [Parameter(Mandatory = $true)][string] $Kind,
        [Parameter(Mandatory = $true)][string] $Source,
        [AllowNull()][string] $Location,
        [AllowNull()][string] $TaskId,
        [AllowNull()][string] $ChangeId,
        [Parameter(Mandatory = $true)][int] $Score,
        [Parameter(Mandatory = $true)][string] $Reason
    )

    return [pscustomobject][ordered]@{
        Kind = $Kind
        Source = $Source
        Location = $Location
        TaskId = $TaskId
        ChangeId = $ChangeId
        Score = $Score
        Reason = $Reason
    }
}

function New-EngineeringOverlapEnvironmentException {
    param([Parameter(Mandatory = $true)][string] $Reason)

    $exception = New-Object System.InvalidOperationException("Overlap environment unavailable: $Reason")
    $exception.Data['ExitCategory'] = 4
    $exception.Data['Reason'] = $Reason
    return $exception
}

function Add-EngineeringOverlapEvidence {
    param(
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[object]] $Evidence,
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.HashSet[string]] $Keys,
        [Parameter(Mandatory = $true)][pscustomobject] $Item
    )

    $key = @([string]$Item.Source, [string]$Item.Location, [string]$Item.TaskId, [string]$Item.ChangeId, [string]$Item.Reason) -join '|'
    if ($Keys.Add($key)) { $Evidence.Add($Item) }
}

function Compare-EngineeringOverlapEvidence {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Left,
        [Parameter(Mandatory = $true)][pscustomobject] $Right
    )

    $kindRanks = @{ exact = 0; possible = 1; historical = 2; warning = 3 }
    $leftRank = if ($kindRanks.ContainsKey([string]$Left.Kind)) { $kindRanks[[string]$Left.Kind] } else { 99 }
    $rightRank = if ($kindRanks.ContainsKey([string]$Right.Kind)) { $kindRanks[[string]$Right.Kind] } else { 99 }
    if ($leftRank -ne $rightRank) { return $leftRank.CompareTo($rightRank) }
    if ([int]$Left.Score -ne [int]$Right.Score) { return ([int]$Right.Score).CompareTo([int]$Left.Score) }
    foreach ($propertyName in @('TaskId', 'ChangeId', 'Source', 'Location', 'Reason')) {
        $comparison = [string]::CompareOrdinal([string]$Left.$propertyName, [string]$Right.$propertyName)
        if ($comparison -ne 0) { return $comparison }
    }
    return 0
}

function Sort-EngineeringOverlapEvidence {
    param([object[]] $Evidence)

    $ordered = [object[]]@($Evidence)
    for ($index = 1; $index -lt $ordered.Length; $index++) {
        $candidate = $ordered[$index]
        $scan = $index - 1
        while ($scan -ge 0 -and (Compare-EngineeringOverlapEvidence -Left $ordered[$scan] -Right $candidate) -gt 0) {
            $ordered[$scan + 1] = $ordered[$scan]
            $scan--
        }
        $ordered[$scan + 1] = $candidate
    }
    return $ordered
}

function Get-EngineeringOverlapRepositoryPath {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [AllowNull()][string] $RepositoryPath
    )

    if (-not [string]::IsNullOrWhiteSpace($RepositoryPath)) { return [System.IO.Path]::GetFullPath($RepositoryPath) }
    if ($Project.PSObject.Properties.Name -contains 'GitContext' -and $null -ne $Project.GitContext) {
        foreach ($propertyName in @('CurrentWorktree', 'RepositoryRoot')) {
            $property = $Project.GitContext.PSObject.Properties[$propertyName]
            if ($null -ne $property -and -not [string]::IsNullOrWhiteSpace([string]$property.Value)) {
                return [System.IO.Path]::GetFullPath([string]$property.Value)
            }
        }
    }
    if ($Project.Project.PSObject.Properties.Name -contains 'localAliases') {
        $alias = @($Project.Project.localAliases | Where-Object { -not [string]::IsNullOrWhiteSpace([string]$_) }) | Select-Object -First 1
        if ($null -ne $alias) { return [System.IO.Path]::GetFullPath([string]$alias) }
    }
    throw (New-EngineeringOverlapEnvironmentException -Reason 'repository-path-unavailable')
}

function Find-EngineeringOverlap {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [string] $TaskId = $null,
        [string] $Title = $null,
        [string[]] $Keywords = @(),
        [string] $Branch = $null,
        [string] $Worktree = $null,
        [string] $ChangeId = $null,
        [string] $RepositoryPath = $null,
        [bool] $SkipProvider = $false,
        [scriptblock] $CommandInvoker = $null
    )

    if ($null -eq $Project.Project -or $null -eq $Project.Settings) { throw 'A resolved engineering project is required.' }
    $canonicalTaskId = if ([string]::IsNullOrWhiteSpace($TaskId)) { $null } else { ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated }
    $canonicalBranch = if ([string]::IsNullOrWhiteSpace($Branch)) { $null } else { ConvertTo-EngineeringTaskBranch -Branch $Branch }
    $canonicalWorktree = if ([string]::IsNullOrWhiteSpace($Worktree)) { $null } else { ConvertTo-EngineeringTaskWorktree -Worktree $Worktree }
    $canonicalChangeId = if ([string]::IsNullOrWhiteSpace($ChangeId)) { $null } else { $ChangeId.Trim() }
    $callerTokens = @(Get-EngineeringMeaningfulTokens -Values (@($Title, $canonicalBranch) + @($Keywords)))
    $gitCallerTokens = @(Get-EngineeringMeaningfulTokens -Values (@($canonicalTaskId, $Title, $canonicalBranch) + @($Keywords)))
    $evidence = New-Object 'System.Collections.Generic.List[object]'
    $evidenceKeys = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::Ordinal)

    foreach ($record in @(Get-EngineeringTasks -Project $Project -Location all)) {
        $metadata = $record.Metadata
        $isActive = @($Project.Settings.activeStatuses | Where-Object { [string]$_ -ieq [string]$metadata.status }).Count -gt 0
        $source = if ($isActive) { 'active-record' } else { 'historical-record' }
        $identities = @([string]$metadata.taskId) + @($metadata.relatedTaskIds | ForEach-Object { [string]$_ })
        $exactReasons = New-Object System.Collections.Generic.List[string]
        if ($null -ne $canonicalTaskId -and @($identities | Where-Object { [string]$_ -ieq $canonicalTaskId }).Count -gt 0) { $exactReasons.Add('task identity') }
        if ($isActive -and $null -ne $canonicalBranch -and [string]$metadata.branch -ieq $canonicalBranch) { $exactReasons.Add('branch') }
        if ($isActive -and $null -ne $canonicalWorktree) {
            $recordWorktree = ConvertTo-EngineeringTaskWorktree -Worktree ([string]$metadata.worktree)
            if ($recordWorktree -ieq $canonicalWorktree) { $exactReasons.Add('worktree') }
        }
        $recordChangeId = $null
        if ($null -ne $metadata.changeRequest) { $recordChangeId = [string]$metadata.changeRequest.id }
        if ($isActive -and $null -ne $canonicalChangeId -and $null -ne $recordChangeId -and $recordChangeId -ieq $canonicalChangeId) { $exactReasons.Add('change ID') }

        if ($exactReasons.Count -gt 0) {
            $reason = if ($isActive) {
                "Active task '$([string]$metadata.taskId)' matches the requested $($exactReasons -join ', ')."
            } else {
                "Historical task '$([string]$metadata.taskId)' already used the requested task identity."
            }
            Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind exact -Source $source -Location ([string]$record.Path) -TaskId ([string]$metadata.taskId) -ChangeId $recordChangeId -Score 100 -Reason $reason)
            continue
        }

        if ($callerTokens.Count -gt 0) {
            $sectionErrors = New-Object 'System.Collections.Generic.List[string]'
            $summary = Get-EngineeringTaskSectionValue -Content ([string]$record.Content) -Section summary -Errors $sectionErrors
            $affected = Get-EngineeringTaskSectionValue -Content ([string]$record.Content) -Section affected -Errors $sectionErrors
            if ($sectionErrors.Count -gt 0) { throw "Task record '$($record.Path)' cannot be searched: $($sectionErrors -join '; ')" }
            $recordTokens = @(Get-EngineeringMeaningfulTokens -Values @([string]$metadata.title, [string]$summary, [string]$metadata.branch, [string]$affected))
            $intersectionCount = Get-EngineeringTokenIntersectionCount -Left $callerTokens -Right $recordTokens
            if ($intersectionCount -ge 2) {
                $score = [Math]::Min(($intersectionCount * 10), $(if ($isActive) { 90 } else { 80 }))
                $kind = if ($isActive) { 'possible' } else { 'historical' }
                $reason = if ($isActive) {
                    "Active task '$([string]$metadata.taskId)' shares $intersectionCount meaningful tokens with the requested work."
                } else {
                    "Historical task '$([string]$metadata.taskId)' shares $intersectionCount meaningful tokens with the requested work."
                }
                Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind $kind -Source $source -Location ([string]$record.Path) -TaskId ([string]$metadata.taskId) -ChangeId $recordChangeId -Score $score -Reason $reason)
            }
        }
    }

    $resolvedRepositoryPath = Get-EngineeringOverlapRepositoryPath -Project $Project -RepositoryPath $RepositoryPath
    try {
        $remoteName = if ($Project.Project.PSObject.Properties.Name -contains 'remoteName' -and -not [string]::IsNullOrWhiteSpace([string]$Project.Project.remoteName)) { [string]$Project.Project.remoteName } else { [string]$Project.Settings.defaultRemote }
        $gitContext = Get-GitRepositoryContext -RepositoryPath $resolvedRepositoryPath -RemoteName $remoteName -CommandInvoker $CommandInvoker
    } catch {
        throw (New-EngineeringOverlapEnvironmentException -Reason 'local-git-context-unavailable')
    }

    foreach ($gitWorktree in @(Expand-EngineeringOverlapItems -Value $gitContext.Worktrees)) {
        $matchingParts = New-Object System.Collections.Generic.List[string]
        $worktreeBranch = ConvertTo-EngineeringOverlapBranch -Branch ([string]$gitWorktree.Branch) -RemoteName ([string]$gitContext.RemoteName)
        if ($null -ne $canonicalBranch -and $null -ne $worktreeBranch -and $worktreeBranch -ieq $canonicalBranch) { $matchingParts.Add('branch') }
        if ($null -ne $canonicalWorktree) {
            try { $gitWorktreePath = ConvertTo-EngineeringTaskWorktree -Worktree ([string]$gitWorktree.Worktree) } catch { $gitWorktreePath = $null }
            if ($null -ne $gitWorktreePath -and $gitWorktreePath -ieq $canonicalWorktree) { $matchingParts.Add('worktree') }
        }
        if ($null -ne $canonicalTaskId -and (Test-EngineeringBoundedIdentity -Text $worktreeBranch -Identity $canonicalTaskId)) { $matchingParts.Add('task identity') }
        if ($matchingParts.Count -gt 0) {
            $reason = "Local Git worktree matches the requested $($matchingParts -join ', ')."
            Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind exact -Source 'git-worktree' -Location ([string]$gitWorktree.Worktree) -TaskId $canonicalTaskId -ChangeId $null -Score 100 -Reason $reason)
        } elseif ($gitCallerTokens.Count -gt 0) {
            $worktreeTokens = @(Get-EngineeringMeaningfulTokens -Values @($worktreeBranch))
            $intersectionCount = Get-EngineeringTokenIntersectionCount -Left $gitCallerTokens -Right $worktreeTokens
            if ($intersectionCount -ge 2) {
                Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind possible -Source 'git-worktree' -Location ([string]$gitWorktree.Worktree) -TaskId $null -ChangeId $null -Score ([Math]::Min($intersectionCount * 10, 90)) -Reason "Local Git worktree branch shares $intersectionCount meaningful tokens with the requested work.")
            }
        }
    }

    foreach ($gitBranchValue in @(Expand-EngineeringOverlapItems -Value $gitContext.Branches)) {
        $gitBranch = ConvertTo-EngineeringOverlapBranch -Branch ([string]$gitBranchValue) -RemoteName ([string]$gitContext.RemoteName)
        $exactBranch = $null -ne $canonicalBranch -and $gitBranch -ieq $canonicalBranch
        $exactIdentity = $null -ne $canonicalTaskId -and (Test-EngineeringBoundedIdentity -Text $gitBranch -Identity $canonicalTaskId)
        if ($exactBranch -or $exactIdentity) {
            $reason = if ($exactBranch) { 'A local Git branch exactly matches the requested branch.' } else { 'A local Git branch contains the requested task identity.' }
            Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind exact -Source 'git-branch' -Location $gitBranch -TaskId $(if ($exactIdentity) { $canonicalTaskId } else { $null }) -ChangeId $null -Score 100 -Reason $reason)
        } elseif ($gitCallerTokens.Count -gt 0) {
            $branchTokens = @(Get-EngineeringMeaningfulTokens -Values @($gitBranch))
            $intersectionCount = Get-EngineeringTokenIntersectionCount -Left $gitCallerTokens -Right $branchTokens
            if ($intersectionCount -ge 2) {
                Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind possible -Source 'git-branch' -Location $gitBranch -TaskId $null -ChangeId $null -Score ([Math]::Min($intersectionCount * 10, 90)) -Reason "Local Git branch shares $intersectionCount meaningful tokens with the requested work.")
            }
        }
    }

    $providerName = [string]$Project.Project.provider
    $skipLiveEvidence = $SkipProvider -or $providerName -ieq 'local'
    if ($skipLiveEvidence) {
        Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind warning -Source environment -Location ([string]$Project.Project.repositoryKey) -TaskId $null -ChangeId $null -Score 0 -Reason 'live-evidence-skipped')
    } else {
        $queryRemoteHeads = $false
        if ($Project.Settings.PSObject.Properties.Name -contains 'queryRemoteHeadsBeforeCheck') { $queryRemoteHeads = [bool]$Project.Settings.queryRemoteHeadsBeforeCheck }
        if ($queryRemoteHeads) {
            try { $remoteHeads = @(Expand-EngineeringOverlapItems -Value (Get-EngineeringRemoteHeads -Context $gitContext -CommandInvoker $CommandInvoker)) } catch { throw (New-EngineeringOverlapEnvironmentException -Reason 'remote-head-query-failed') }
            foreach ($remoteHeadValue in $remoteHeads) {
                $remoteHead = ConvertTo-EngineeringOverlapBranch -Branch ([string]$remoteHeadValue) -RemoteName ([string]$gitContext.RemoteName)
                $exactBranch = $null -ne $canonicalBranch -and $remoteHead -ieq $canonicalBranch
                $exactIdentity = $null -ne $canonicalTaskId -and (Test-EngineeringBoundedIdentity -Text $remoteHead -Identity $canonicalTaskId)
                if ($exactBranch -or $exactIdentity) {
                    $reason = if ($exactBranch) { 'A live remote branch exactly matches the requested branch.' } else { 'A live remote branch contains the requested task identity.' }
                    Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind exact -Source 'remote-head' -Location $remoteHead -TaskId $(if ($exactIdentity) { $canonicalTaskId } else { $null }) -ChangeId $null -Score 100 -Reason $reason)
                } elseif ($gitCallerTokens.Count -gt 0) {
                    $headTokens = @(Get-EngineeringMeaningfulTokens -Values @($remoteHead))
                    $intersectionCount = Get-EngineeringTokenIntersectionCount -Left $gitCallerTokens -Right $headTokens
                    if ($intersectionCount -ge 2) {
                        Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind possible -Source 'remote-head' -Location $remoteHead -TaskId $null -ChangeId $null -Score ([Math]::Min($intersectionCount * 10, 90)) -Reason "Live remote branch shares $intersectionCount meaningful tokens with the requested work.")
                    }
                }
            }
        }

        try {
            $adapter = Get-ProviderAdapter -Provider $providerName -CommandInvoker $CommandInvoker
            $verifyAuthentication = $adapter.VerifyAuthentication
            $authentication = & $verifyAuthentication ([string]$Project.Project.repositoryKey)
        } catch {
            throw (New-EngineeringOverlapEnvironmentException -Reason 'provider-authentication-failed')
        }
        if ($null -eq $authentication -or $null -eq $authentication.PSObject.Properties['Success'] -or -not [bool]$authentication.Success) {
            throw (New-EngineeringOverlapEnvironmentException -Reason 'provider-authentication-failed')
        }
        try {
            $listOpenChanges = $adapter.ListOpenChanges
            $openChanges = @(Expand-EngineeringOverlapItems -Value (& $listOpenChanges ([string]$Project.Project.repositoryKey)))
        } catch {
            throw (New-EngineeringOverlapEnvironmentException -Reason 'provider-change-list-failed')
        }
        foreach ($openChange in $openChanges) {
            if ($null -eq $openChange) { continue }
            $changeIdValue = [string]$openChange.id
            $sourceBranch = [string]$openChange.sourceBranch
            $exactChangeId = $null -ne $canonicalChangeId -and $changeIdValue -ieq $canonicalChangeId
            $exactBranch = $null -ne $canonicalBranch -and $sourceBranch -ieq $canonicalBranch
            $exactTaskId = $null -ne $canonicalTaskId -and ((Test-EngineeringBoundedIdentity -Text ([string]$openChange.title) -Identity $canonicalTaskId) -or (Test-EngineeringBoundedIdentity -Text $sourceBranch -Identity $canonicalTaskId))
            if ($exactChangeId -or $exactBranch -or $exactTaskId) {
                $reason = if ($exactChangeId) { 'An open change request exactly matches the requested change ID.' } elseif ($exactBranch) { 'An open change request exactly matches the requested branch.' } else { 'An open change request contains the requested task identity.' }
                Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind exact -Source 'provider-change' -Location ([string]$openChange.url) -TaskId $(if ($exactTaskId) { $canonicalTaskId } else { $null }) -ChangeId $changeIdValue -Score 100 -Reason $reason)
            } elseif ($gitCallerTokens.Count -gt 0) {
                $changeTokens = @(Get-EngineeringMeaningfulTokens -Values @([string]$openChange.title, [string]$openChange.body, $sourceBranch))
                $intersectionCount = Get-EngineeringTokenIntersectionCount -Left $gitCallerTokens -Right $changeTokens
                if ($intersectionCount -ge 2) {
                    Add-EngineeringOverlapEvidence -Evidence $evidence -Keys $evidenceKeys -Item (New-EngineeringOverlapEvidence -Kind possible -Source 'provider-change' -Location ([string]$openChange.url) -TaskId $null -ChangeId $changeIdValue -Score ([Math]::Min($intersectionCount * 10, 90)) -Reason "Open change request #$changeIdValue shares $intersectionCount meaningful tokens with the requested work.")
                }
            }
        }
    }

    $ordered = @(Sort-EngineeringOverlapEvidence -Evidence $evidence.ToArray())
    if ($ordered.Count -eq 0) { return ,@() }
    return $ordered
}
