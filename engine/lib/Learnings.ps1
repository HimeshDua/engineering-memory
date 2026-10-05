Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$script:EngineeringPersonalLearningMutationInjector = $null

function Assert-EngineeringLearningText {
    param(
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Value,
        [Parameter(Mandatory = $true)][string] $Name
    )

    if ([string]::IsNullOrWhiteSpace($Value)) { throw "$Name is required." }
    Test-EngineeringMarkerValue -Value $Value -Name $Name
    return $Value.Trim()
}

function New-EngineeringLearningIdentifier {
    param([Parameter(Mandatory = $true)][ValidateSet('PROPOSAL', 'LEARN')][string] $Prefix)

    return ('{0}-{1}-{2}' -f $Prefix, [DateTimeOffset]::Now.ToString('yyyyMMdd'), [guid]::NewGuid().ToString('N').Substring(0, 4).ToUpperInvariant())
}

function Get-EngineeringLearningProposalPath {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $ProposalId
    )

    if ($ProposalId -notmatch '^PROPOSAL-\d{8}-[A-F0-9]{4}$') { throw "Learning proposal ID '$ProposalId' is invalid." }
    return Assert-EngineeringTaskPhysicalContainment -Path (Join-EngineeringPath ([string]$Project.VaultPath) ('learning-proposals\' + $ProposalId + '.md')) -Project $Project
}

function Get-EngineeringPersonalLearningPath {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $LearningId
    )

    if ($LearningId -notmatch '^LEARN-\d{8}-[A-F0-9]{4}$') { throw "Personal learning ID '$LearningId' is invalid." }
    $root = Get-EngineeringMemoryRoot -OverrideRoot $MemoryRoot
    return Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $root -Path (Join-EngineeringPath $root ('personal\reusable-learnings\' + $LearningId + '.md'))
}

function Assert-EngineeringPersonalLearningPhysicalContainment {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $Path
    )

    $root = [System.IO.Path]::GetFullPath($MemoryRoot).TrimEnd([char[]]@('\', '/'))
    $personalRoot = [System.IO.Path]::GetFullPath((Join-EngineeringPath $root 'personal')).TrimEnd([char[]]@('\', '/'))
    $fullPath = [System.IO.Path]::GetFullPath($Path)
    $personalPrefix = $personalRoot + [System.IO.Path]::DirectorySeparatorChar
    if (-not $fullPath.StartsWith($personalPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Personal learning path escapes the engineering-memory personal root: $fullPath"
    }
    $rootPrefix = $root + [System.IO.Path]::DirectorySeparatorChar
    $relativePath = $fullPath.Substring($rootPrefix.Length)
    $pathsToInspect = New-Object 'System.Collections.Generic.List[string]'
    $pathsToInspect.Add($root)
    $currentPath = $root
    foreach ($segment in @($relativePath -split '[\\/]' | Where-Object { $_ -ne '' })) {
        $currentPath = [System.IO.Path]::Combine($currentPath, $segment)
        $pathsToInspect.Add($currentPath)
    }
    foreach ($candidatePath in $pathsToInspect) {
        if (-not ([System.IO.Directory]::Exists($candidatePath) -or [System.IO.File]::Exists($candidatePath))) { continue }
        $attributes = [System.IO.File]::GetAttributes($candidatePath)
        if (($attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw "Personal learning path contains a reparse point and is not physically contained in the engineering-memory root: $candidatePath"
        }
    }
    return $fullPath
}

function Get-EngineeringPersonalLearningLockPath {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot)

    $root = Get-EngineeringMemoryRoot -OverrideRoot $MemoryRoot
    return (Join-EngineeringPath $root 'state\personal-learnings.lock')
}

function Get-EngineeringLearningContentHash {
    param([Parameter(Mandatory = $true)][byte[]] $Bytes)

    $algorithm = [System.Security.Cryptography.SHA256]::Create()
    try {
        return ([System.BitConverter]::ToString($algorithm.ComputeHash($Bytes))).Replace('-', '')
    } finally {
        $algorithm.Dispose()
    }
}

function Write-EngineeringPersonalLearningTemporaryContent {
    param(
        [Parameter(Mandatory = $true)][System.IO.FileStream] $Stream,
        [Parameter(Mandatory = $true)][byte[]] $Bytes
    )

    $Stream.Write($Bytes, 0, $Bytes.Length)
    $Stream.Flush()
}

function Close-EngineeringPersonalLearningTemporaryStream {
    param([Parameter(Mandatory = $true)][System.IO.FileStream] $Stream)

    $Stream.Dispose()
}

function New-EngineeringPersonalLearningFile {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Content
    )

    $safePath = Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path $Path
    $bytes = (New-Object System.Text.UTF8Encoding($false)).GetBytes($Content)
    $parent = Split-Path -Parent $safePath
    $temporaryPath = Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path (Join-Path $parent ('.' + [System.IO.Path]::GetFileName($safePath) + '.' + [guid]::NewGuid().ToString('N') + '.tmp'))
    $temporaryOwned = $false
    $stream = $null
    $primaryError = $null
    try {
        try {
            $stream = [System.IO.File]::Open($temporaryPath, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
            $temporaryOwned = $true
            Write-EngineeringPersonalLearningTemporaryContent -Stream $stream -Bytes $bytes
        } finally {
            if ($null -ne $stream) {
                $streamToClose = $stream
                $stream = $null
                Close-EngineeringPersonalLearningTemporaryStream -Stream $streamToClose
            }
        }
        [void](Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path $temporaryPath)
        [void](Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path $safePath)
        try {
            # Same-directory File.Move is an atomic no-overwrite publish on the supported Windows runtimes.
            [System.IO.File]::Move($temporaryPath, $safePath)
        } catch [System.IO.IOException] {
            if (Test-Path -LiteralPath $safePath -PathType Leaf) { return $null }
            throw
        }
        [void](Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path $safePath)
        return [pscustomobject]@{ Path = $safePath; ContentHash = (Get-EngineeringLearningContentHash -Bytes $bytes) }
    } catch {
        $primaryError = $_
        throw
    } finally {
        if ($temporaryOwned -and (Test-Path -LiteralPath $temporaryPath -PathType Leaf)) {
            try {
                $safeTemporaryPath = Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path $temporaryPath
                [System.IO.File]::Delete($safeTemporaryPath)
            } catch {
                $cleanupError = $_
                if ($null -ne $primaryError) {
                    $combined = New-Object System.InvalidOperationException('Temporary portable learning cleanup failed after a persistence failure.', $cleanupError.Exception)
                    $combined.Data['PrimaryFailure'] = $primaryError.Exception
                    throw $combined
                }
                throw
            }
        }
    }
}

function Test-EngineeringPersonalLearningOwnership {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][string] $ContentHash
    )

    $safePath = Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $MemoryRoot -Path $Path
    if (-not (Test-Path -LiteralPath $safePath -PathType Leaf)) { return $false }
    return ((Get-EngineeringLearningContentHash -Bytes ([System.IO.File]::ReadAllBytes($safePath))) -ceq $ContentHash)
}

function ConvertFrom-EngineeringLearningContent {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)][ValidateSet('learning-proposal', 'reusable-learning')][string] $Kind
    )

    $startMarker = "<!-- engineering-memory:$Kind`:start"
    $endMarker = "engineering-memory:$Kind`:end -->"
    $startIndex = $Content.IndexOf($startMarker, [System.StringComparison]::Ordinal)
    $endIndex = $Content.IndexOf($endMarker, [System.StringComparison]::Ordinal)
    if ($startIndex -lt 0 -or $endIndex -le $startIndex) { throw "$Kind metadata markers are invalid." }
    $jsonStart = $startIndex + $startMarker.Length
    $json = $Content.Substring($jsonStart, $endIndex - $jsonStart).Trim()
    try {
        $metadata = $json | ConvertFrom-Json
    } catch {
        throw "$Kind metadata JSON is invalid: $($_.Exception.Message)"
    }
    if ($null -eq $metadata) { throw "$Kind metadata is required." }
    return $metadata
}

function Read-EngineeringLearningProposal {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $ProposalId
    )

    $path = Get-EngineeringLearningProposalPath -Project $Project -ProposalId $ProposalId
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Learning proposal '$ProposalId' was not found in the resolved project." }
    $content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)
    $metadata = ConvertFrom-EngineeringLearningContent -Content $content -Kind 'learning-proposal'
    return [pscustomobject]@{ Path = $path; Content = $content; Metadata = $metadata }
}

function Assert-EngineeringLearningProposalIdentity {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Proposal,
        [Parameter(Mandatory = $true)][pscustomobject] $Project
    )

    foreach ($property in @('schemaVersion', 'proposalId', 'companyId', 'projectId', 'sourceTaskId', 'title', 'status', 'createdAt', 'updatedAt')) {
        if ($Proposal.Metadata.PSObject.Properties.Name -notcontains $property) { throw "Learning proposal metadata is missing '$property'." }
    }
    if ([int]$Proposal.Metadata.schemaVersion -ne 1) { throw 'Learning proposal schemaVersion must be 1.' }
    if ([string]$Proposal.Metadata.proposalId -cne [System.IO.Path]::GetFileNameWithoutExtension([string]$Proposal.Path)) { throw 'Learning proposal filename and metadata identity do not match.' }
    if ([string]$Proposal.Metadata.companyId -cne [string]$Project.Company.companyId) { throw 'Learning proposal company identity does not match the resolved company.' }
    if ([string]$Proposal.Metadata.projectId -cne [string]$Project.Project.projectId) { throw 'Learning proposal project identity does not match the resolved project.' }
    if ([string]$Proposal.Metadata.status -notin @('pending', 'approved')) { throw "Learning proposal status '$([string]$Proposal.Metadata.status)' is invalid." }
}

function Get-EngineeringSourceTaskForLearningUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId
    )

    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    foreach ($record in @(Get-EngineeringTasksUnlocked -Project $Project -Location all)) {
        if ([string]$record.Metadata.taskId -ceq $canonicalTaskId) { return $record }
    }
    throw "Source task '$canonicalTaskId' does not exist in the resolved project."
}

function ConvertTo-EngineeringLearningTemplateContent {
    param(
        [Parameter(Mandatory = $true)][ValidateSet('learning-proposal', 'reusable-learning')][string] $Kind,
        [Parameter(Mandatory = $true)][hashtable] $Tokens
    )

    $templatePath = Join-EngineeringPath (Split-Path -Parent $PSScriptRoot) ('templates\' + $Kind + '.md')
    $template = [System.IO.File]::ReadAllText($templatePath, [System.Text.Encoding]::UTF8)
    $evaluator = [System.Text.RegularExpressions.MatchEvaluator]{
        param($match)
        $token = $match.Value.Substring(2, $match.Value.Length - 4)
        if (-not $Tokens.ContainsKey($token)) { throw "Unknown $Kind template token '$token'." }
        return [string]$Tokens[$token]
    }
    $content = [regex]::Replace($template, '\{\{[A-Z_]+\}\}', $evaluator)
    $content = (($content -replace "`r`n", "`n") -replace "`r", "`n")
    return ([regex]::Split($content, "`n") -join "`r`n")
}

function New-EngineeringApprovalRequiredException {
    $exception = New-Object System.InvalidOperationException('Explicit human approval is required before a reusable learning can be written.')
    $exception.Data['ExitCategory'] = 7
    return $exception
}

function Test-EngineeringReusableLearningText {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][string[]] $Values,
        [pscustomobject] $SourceTask = $null
    )

    $violations = New-Object 'System.Collections.Generic.List[string]'
    $literals = New-Object 'System.Collections.Generic.List[string]'
    $projectLiterals = @(
        [string]$Project.Company.companyId,
        [string]$Project.Company.displayName,
        [string]$Project.Project.projectId,
        [string]$Project.Project.displayName,
        [string]$Project.Project.repositoryKey
    )
    if ($null -ne $Project.GitContext -and $Project.GitContext.PSObject.Properties.Name -contains 'RemoteUrl') {
        $projectLiterals += [string]$Project.GitContext.RemoteUrl
    }
    foreach ($value in $projectLiterals + @($Project.Project.localAliases | ForEach-Object { [string]$_ })) {
        if (-not [string]::IsNullOrWhiteSpace($value)) { $literals.Add($value) }
    }
    if ($null -ne $SourceTask) {
        $sourceValues = @(
            [string]$SourceTask.Metadata.taskId
            [string]$SourceTask.Metadata.branch
            [string]$SourceTask.Metadata.worktree
        )
        if ($null -ne $SourceTask.Metadata.changeRequest) { $sourceValues += [string]$SourceTask.Metadata.changeRequest.url }
        foreach ($value in $sourceValues) {
            if (-not [string]::IsNullOrWhiteSpace($value)) { $literals.Add($value) }
        }
    }

    $patterns = @(
        [pscustomobject]@{ Name = 'URL'; Pattern = 'https?://' },
        [pscustomobject]@{ Name = 'Windows absolute path'; Pattern = '[A-Za-z]:\\' },
        [pscustomobject]@{ Name = 'Unix absolute path'; Pattern = '/(?:Users|home|var|srv|opt)/' },
        [pscustomobject]@{ Name = 'Markdown code fence'; Pattern = '(?:\x60){3}[\s\S]*(?:\x60){3}' },
        [pscustomobject]@{ Name = 'ticket identifier'; Pattern = '\b[A-Z][A-Z0-9]+-\d+\b' },
        [pscustomobject]@{ Name = 'email address'; Pattern = '\b[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}\b' },
        [pscustomobject]@{ Name = 'credential assignment'; Pattern = '(token|secret|password|api[_-]?key)\s*[:=]' },
        [pscustomobject]@{ Name = 'engineering-memory marker'; Pattern = 'engineering-memory:' }
    )
    foreach ($value in @($Values)) {
        if ($null -eq $value) { continue }
        foreach ($literal in @($literals)) {
            if (([string]$value).IndexOf([string]$literal, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
                $violations.Add('Contains company-local source identifier.')
            }
        }
        foreach ($pattern in $patterns) {
            if ([regex]::IsMatch([string]$value, [string]$pattern.Pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
                $violations.Add(('Contains ' + [string]$pattern.Name + '.'))
            }
        }
    }
    return @($violations)
}

function Assert-EngineeringReusableLearningRecord {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][pscustomobject] $Proposal,
        [Parameter(Mandatory = $true)][pscustomobject] $SourceTask
    )

    $fullPath = Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot ([string]$Project.MemoryRoot) -Path $Path
    $content = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $startMarker = '<!-- engineering-memory:reusable-learning:start'
    $endMarker = 'engineering-memory:reusable-learning:end -->'
    if ([regex]::Matches($content, '(?m)^' + [regex]::Escape($startMarker) + '\r?$').Count -ne 1 -or [regex]::Matches($content, '(?m)^' + [regex]::Escape($endMarker) + '\r?$').Count -ne 1 -or $content.IndexOf($startMarker, [System.StringComparison]::Ordinal) -ne 0) {
        throw 'Reusable learning metadata markers do not match the locked portable template.'
    }
    $metadata = ConvertFrom-EngineeringLearningContent -Content $content -Kind 'reusable-learning'
    $expectedNames = @('schemaVersion', 'learningId', 'title', 'createdAt', 'updatedAt')
    $actualNames = @($metadata.PSObject.Properties.Name)
    if ($actualNames.Count -ne $expectedNames.Count -or @($actualNames | Where-Object { $expectedNames -notcontains $_ }).Count -gt 0) {
        throw 'Reusable learning metadata contains unsupported properties.'
    }
    if ([int]$metadata.schemaVersion -ne 1) { throw 'Reusable learning schemaVersion must be 1.' }
    if ([string]$metadata.learningId -cne [string]$Proposal.Metadata.learningId) { throw 'Approved learning proposal points to a mismatched personal learning.' }
    if ([string]$metadata.title -cne [string]$Proposal.Metadata.title) { throw 'Reusable learning title does not match its approved proposal.' }
    foreach ($timestampProperty in @('createdAt', 'updatedAt')) {
        $timestamp = [DateTimeOffset]::MinValue
        if (-not [DateTimeOffset]::TryParse([string]$metadata.$timestampProperty, [ref]$timestamp)) { throw "Reusable learning $timestampProperty is invalid." }
    }
    $principle = Get-EngineeringLearningSectionValue -Content $content -Heading 'Principle'
    $whenToApply = Get-EngineeringLearningSectionValue -Content $content -Heading 'When to apply'
    $tradeOffs = Get-EngineeringLearningSectionValue -Content $content -Heading 'Trade-offs'
    $endIndex = $content.IndexOf($endMarker, [System.StringComparison]::Ordinal)
    $expectedBody = "`r`n`r`n# $([string]$metadata.learningId): $([string]$metadata.title)`r`n`r`n## Principle`r`n$principle`r`n`r`n## When to apply`r`n$whenToApply`r`n`r`n## Trade-offs`r`n$tradeOffs`r`n"
    if ($endIndex -lt 0 -or $content.Substring($endIndex + $endMarker.Length) -cne $expectedBody) { throw 'Reusable learning content does not match the locked portable template.' }
    $violations = @(Test-EngineeringReusableLearningText -Project $Project -SourceTask $SourceTask -Values @([string]$metadata.title, $principle, $whenToApply, $tradeOffs))
    if ($violations.Count -gt 0) { throw ('Reusable learning is blocked by sanitization: ' + ($violations -join ' ')) }
    return [pscustomobject]@{ Path = $fullPath; Content = $content; Metadata = $metadata }
}

function New-EngineeringLearningProposal {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Title,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Principle,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $WhyItGeneralizes
    )

    $title = Assert-EngineeringLearningText -Value $Title -Name 'Proposal title'
    $principle = Assert-EngineeringLearningText -Value $Principle -Name 'Proposal principle'
    $whyItGeneralizes = Assert-EngineeringLearningText -Value $WhyItGeneralizes -Name 'Proposal why-it-generalizes text'
    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    try {
        $result = Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        [void](Get-EngineeringSourceTaskForLearningUnlocked -Project $Project -TaskId $canonicalTaskId)
        $proposalId = New-EngineeringLearningIdentifier -Prefix PROPOSAL
        $path = Get-EngineeringLearningProposalPath -Project $Project -ProposalId $proposalId
        if (Test-Path -LiteralPath $path -PathType Leaf) { throw "Learning proposal '$proposalId' already exists." }
        $timestamp = Get-EngineeringTimestamp
        $metadata = [ordered]@{
            schemaVersion = 1
            proposalId = $proposalId
            companyId = [string]$Project.Company.companyId
            projectId = [string]$Project.Project.projectId
            sourceTaskId = $canonicalTaskId
            title = $title
            status = 'pending'
            createdAt = $timestamp
            updatedAt = $timestamp
        }
        $content = ConvertTo-EngineeringLearningTemplateContent -Kind 'learning-proposal' -Tokens @{
            METADATA_JSON = ($metadata | ConvertTo-Json -Depth 4)
            PROPOSAL_ID = $proposalId
            TITLE = $title
            PRINCIPLE = $principle
            WHY_IT_GENERALIZES = $whyItGeneralizes
        }
        Write-EngineeringTextAtomic -Path $path -Content $content
        return Read-EngineeringLearningProposal -Project $Project -ProposalId $proposalId
        }
        return $result
    } catch {
        throw $_
    }
}

function Approve-EngineeringLearning {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $ProposalId,
        [Parameter(Mandatory = $true)][bool] $Approved,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $WhenToApply,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $TradeOffs,
        [string] $MemoryRoot = $null
    )

    if (-not $Approved) { throw (New-EngineeringApprovalRequiredException) }
    $whenToApply = Assert-EngineeringLearningText -Value $WhenToApply -Name 'Learning applicability'
    $tradeOffs = Assert-EngineeringLearningText -Value $TradeOffs -Name 'Learning trade-offs'
    $canonicalProposalId = $ProposalId.Trim().ToUpperInvariant()
    $root = Get-EngineeringMemoryRoot -OverrideRoot $(if ([string]::IsNullOrWhiteSpace($MemoryRoot)) { [string]$Project.MemoryRoot } else { $MemoryRoot })
    if ($root -cne [System.IO.Path]::GetFullPath([string]$Project.MemoryRoot)) { throw 'MemoryRoot does not match the resolved project context.' }
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    try {
        $result = Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
            Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
            # Lock ordering is always project first, then this one global personal lock.
            # No call path acquires a project lock while holding the personal lock.
            $personalLockPath = Get-EngineeringPersonalLearningLockPath -MemoryRoot $root
            return Invoke-WithEngineeringLock -LockPath $personalLockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
                Assert-EngineeringMaintenanceAvailableUnlocked -MemoryRoot $root
                if ($null -ne $script:EngineeringPersonalLearningMutationInjector) { & $script:EngineeringPersonalLearningMutationInjector }
                $proposal = Read-EngineeringLearningProposal -Project $Project -ProposalId $canonicalProposalId
                Assert-EngineeringLearningProposalIdentity -Proposal $proposal -Project $Project
                if ([string]$proposal.Metadata.status -ceq 'approved') {
                    if ($proposal.Metadata.PSObject.Properties.Name -notcontains 'learningId') { throw 'Approved learning proposal is missing its learning ID.' }
                    $approvedPath = Get-EngineeringPersonalLearningPath -MemoryRoot $root -LearningId ([string]$proposal.Metadata.learningId)
                    if (-not (Test-Path -LiteralPath $approvedPath -PathType Leaf)) { throw 'Approved learning proposal points to a missing personal learning.' }
                    $sourceTask = Get-EngineeringSourceTaskForLearningUnlocked -Project $Project -TaskId ([string]$proposal.Metadata.sourceTaskId)
                    return Assert-EngineeringReusableLearningRecord -Path $approvedPath -Project $Project -Proposal $proposal -SourceTask $sourceTask
                }

                $sourceTask = Get-EngineeringSourceTaskForLearningUnlocked -Project $Project -TaskId ([string]$proposal.Metadata.sourceTaskId)
                $principle = Get-EngineeringLearningSectionValue -Content $proposal.Content -Heading 'Principle'
                $whyItGeneralizes = Get-EngineeringLearningSectionValue -Content $proposal.Content -Heading 'Why it generalizes'
                $violations = @(Test-EngineeringReusableLearningText -Project $Project -SourceTask $sourceTask -Values @([string]$proposal.Metadata.title, $principle, $whyItGeneralizes, $whenToApply, $tradeOffs))
                if ($violations.Count -gt 0) { throw ('Learning approval is blocked by sanitization: ' + ($violations -join ' ')) }

                $timestamp = Get-EngineeringTimestamp
                $personalWrite = $null
                $learningId = $null
                $personalPath = $null
                $personalContent = $null
                for ($attempt = 0; $attempt -lt 32 -and $null -eq $personalWrite; $attempt++) {
                    $candidateLearningId = New-EngineeringLearningIdentifier -Prefix LEARN
                    $candidatePath = Get-EngineeringPersonalLearningPath -MemoryRoot $root -LearningId $candidateLearningId
                    $personalMetadata = [ordered]@{
                        schemaVersion = 1
                        learningId = $candidateLearningId
                        title = [string]$proposal.Metadata.title
                        createdAt = $timestamp
                        updatedAt = $timestamp
                    }
                    $candidateContent = ConvertTo-EngineeringLearningTemplateContent -Kind 'reusable-learning' -Tokens @{
                        METADATA_JSON = ($personalMetadata | ConvertTo-Json -Depth 4)
                        LEARNING_ID = $candidateLearningId
                        TITLE = [string]$proposal.Metadata.title
                        PRINCIPLE = $principle
                        WHEN_TO_APPLY = $whenToApply
                        TRADE_OFFS = $tradeOffs
                    }
                    $candidateWrite = New-EngineeringPersonalLearningFile -MemoryRoot $root -Path $candidatePath -Content $candidateContent
                    if ($null -ne $candidateWrite) {
                        $learningId = $candidateLearningId
                        $personalPath = $candidatePath
                        $personalContent = $candidateContent
                        $personalWrite = $candidateWrite
                    }
                }
                if ($null -eq $personalWrite) { throw 'Unable to allocate a unique personal learning identifier after 32 collision retries.' }

                $proposalMetadata = [ordered]@{}
                foreach ($property in $proposal.Metadata.PSObject.Properties) { $proposalMetadata[$property.Name] = $property.Value }
                $proposalMetadata.status = 'approved'
                $proposalMetadata.learningId = $learningId
                $proposalMetadata.updatedAt = $timestamp
                $updatedProposalContent = Set-EngineeringLearningMetadataContent -Content $proposal.Content -Kind 'learning-proposal' -Metadata $proposalMetadata
                try {
                    Write-EngineeringTextAtomic -Path $proposal.Path -Content $updatedProposalContent
                } catch {
                    $writeError = $_
                    $proposalCommitted = $false
                    try {
                        if (Test-Path -LiteralPath $proposal.Path -PathType Leaf) {
                            $proposalCommitted = ([System.IO.File]::ReadAllText($proposal.Path, [System.Text.Encoding]::UTF8) -ceq $updatedProposalContent)
                        }
                    } catch {
                        $proposalCommitted = $true
                    }
                    if (-not $proposalCommitted -and (Test-EngineeringPersonalLearningOwnership -MemoryRoot $root -Path $personalWrite.Path -ContentHash $personalWrite.ContentHash)) {
                        $safePersonalPath = Assert-EngineeringPersonalLearningPhysicalContainment -MemoryRoot $root -Path $personalWrite.Path
                        [System.IO.File]::Delete($safePersonalPath)
                    }
                    throw $writeError
                }
                return [pscustomobject]@{ Path = $personalPath; Content = $personalContent; Metadata = (ConvertFrom-EngineeringLearningContent -Content $personalContent -Kind 'reusable-learning') }
            }
        }
        return $result
    } catch {
        throw $_
    }
}

function Get-EngineeringLearningSectionValue {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)][string] $Heading
    )

    $pattern = '(?ms)^## ' + [regex]::Escape($Heading) + '\r?\n(?<value>.*?)(?=\r?\n## |\z)'
    $match = [regex]::Match($Content, $pattern)
    if (-not $match.Success) { throw "Learning proposal section '$Heading' is missing." }
    return Assert-EngineeringLearningText -Value $match.Groups['value'].Value -Name "Learning proposal $Heading"
}

function Set-EngineeringLearningMetadataContent {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)][ValidateSet('learning-proposal', 'reusable-learning')][string] $Kind,
        [Parameter(Mandatory = $true)] $Metadata
    )

    $startMarker = "<!-- engineering-memory:$Kind`:start"
    $endMarker = "engineering-memory:$Kind`:end -->"
    $startIndex = $Content.IndexOf($startMarker, [System.StringComparison]::Ordinal)
    $endIndex = $Content.IndexOf($endMarker, [System.StringComparison]::Ordinal)
    if ($startIndex -lt 0 -or $endIndex -le $startIndex) { throw "$Kind metadata markers are invalid." }
    $jsonStart = $startIndex + $startMarker.Length
    $metadataJson = $Metadata | ConvertTo-Json -Depth 5
    return $Content.Substring(0, $jsonStart) + "`r`n" + $metadataJson + "`r`n" + $Content.Substring($endIndex)
}
