Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$script:EngineeringInstructionsWriteFailureInjector = $null
$script:EngineeringHealthProjectRecordValidationInjector = $null

function Get-EngineeringInstructionFileSnapshot {
    param([Parameter(Mandatory = $true)][string] $Path)

    $fullPath = [IO.Path]::GetFullPath($Path)
    if (-not (Test-Path -LiteralPath $fullPath)) { return [pscustomobject]@{ Path = $fullPath; Exists = $false; Bytes = [byte[]]@() } }
    if (-not (Test-Path -LiteralPath $fullPath -PathType Leaf)) { throw "Instruction path is not a regular file: $fullPath" }
    return [pscustomobject]@{ Path = $fullPath; Exists = $true; Bytes = [IO.File]::ReadAllBytes($fullPath) }
}

function ConvertFrom-EngineeringInstructionBytes {
    param([Parameter(Mandatory = $true)][AllowEmptyCollection()][byte[]] $Bytes)

    $offset = 0
    if ($Bytes.Length -ge 3 -and $Bytes[0] -eq 0xEF -and $Bytes[1] -eq 0xBB -and $Bytes[2] -eq 0xBF) { $offset = 3 }
    $encoding = New-Object Text.UTF8Encoding($false, $true)
    try { return [pscustomobject]@{ HasBom = ($offset -eq 3); Text = $encoding.GetString($Bytes, $offset, $Bytes.Length - $offset) } }
    catch { throw 'Instruction files must be valid UTF-8 text.' }
}

function ConvertTo-EngineeringInstructionBytes {
    param([Parameter(Mandatory = $true)][string] $Text, [Parameter(Mandatory = $true)][bool] $HasBom)

    $body = (New-Object Text.UTF8Encoding($false)).GetBytes($Text)
    if (-not $HasBom) { return $body }
    $bytes = New-Object byte[] ($body.Length + 3)
    $bytes[0] = 0xEF; $bytes[1] = 0xBB; $bytes[2] = 0xBF
    [Array]::Copy($body, 0, $bytes, 3, $body.Length)
    return $bytes
}

function Get-EngineeringManagedInstructionBytes {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Snapshot,
        [Parameter(Mandatory = $true)][string] $StartMarker,
        [Parameter(Mandatory = $true)][string] $EndMarker,
        [Parameter(Mandatory = $true)][string] $Content
    )

    $decoded = ConvertFrom-EngineeringInstructionBytes -Bytes $Snapshot.Bytes
    $text = [string]$decoded.Text
    # Look ahead to the line ending without consuming it.  The raw bytes before
    # and after the managed span are later copied untouched, including mixed EOL.
    $startMatches = [regex]::Matches($text, '(?m)^' + [regex]::Escape($StartMarker) + '(?=\r?$)')
    $endMatches = [regex]::Matches($text, '(?m)^' + [regex]::Escape($EndMarker) + '(?=\r?$)')
    if ($startMatches.Count -eq 0 -and $endMatches.Count -eq 0) {
        $separator = if ($text.Length -eq 0) { '' } elseif ($text.EndsWith("`n")) { "`r`n" } else { "`r`n`r`n" }
        $replacement = $StartMarker + "`r`n" + $Content.Trim() + "`r`n" + $EndMarker + "`r`n"
        return ConvertTo-EngineeringInstructionBytes -Text ($text + $separator + $replacement) -HasBom $decoded.HasBom
    }
    if ($startMatches.Count -ne 1 -or $endMatches.Count -ne 1 -or $endMatches[0].Index -le $startMatches[0].Index) {
        throw "Managed instruction markers are malformed in '$($Snapshot.Path)'."
    }
    $encoding = New-Object Text.UTF8Encoding($false, $true)
    $bomLength = if ($decoded.HasBom) { 3 } else { 0 }
    $startByte = $bomLength + $encoding.GetByteCount($text.Substring(0, $startMatches[0].Index))
    $endByte = $bomLength + $encoding.GetByteCount($text.Substring(0, $endMatches[0].Index + $endMatches[0].Length))
    $replacementBytes = (New-Object Text.UTF8Encoding($false)).GetBytes($StartMarker + "`r`n" + $Content.Trim() + "`r`n" + $EndMarker)
    $result = New-Object byte[] ($startByte + $replacementBytes.Length + ($Snapshot.Bytes.Length - $endByte))
    [Array]::Copy($Snapshot.Bytes, 0, $result, 0, $startByte)
    [Array]::Copy($replacementBytes, 0, $result, $startByte, $replacementBytes.Length)
    [Array]::Copy($Snapshot.Bytes, $endByte, $result, $startByte + $replacementBytes.Length, $Snapshot.Bytes.Length - $endByte)
    return $result
}

function Write-EngineeringInstructionBytesAtomic {
    param([Parameter(Mandatory = $true)][string] $Path, [Parameter(Mandatory = $true)][byte[]] $Bytes)

    if ($null -ne $script:EngineeringInstructionsWriteFailureInjector) { & $script:EngineeringInstructionsWriteFailureInjector $Path }
    $parent = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    $temporary = Join-Path $parent ('.' + [IO.Path]::GetFileName($Path) + '.' + [guid]::NewGuid().ToString('N') + '.tmp')
    $backup = Join-Path $parent ('.' + [IO.Path]::GetFileName($Path) + '.' + [guid]::NewGuid().ToString('N') + '.bak')
    try {
        [IO.File]::WriteAllBytes($temporary, $Bytes)
        if (Test-Path -LiteralPath $Path -PathType Leaf) { [IO.File]::Replace($temporary, $Path, $backup) }
        else { [IO.File]::Move($temporary, $Path) }
    } finally {
        if (Test-Path -LiteralPath $temporary -PathType Leaf) { [IO.File]::Delete($temporary) }
        if (Test-Path -LiteralPath $backup -PathType Leaf) { [IO.File]::Delete($backup) }
    }
}

function Restore-EngineeringInstructionFileSnapshot {
    param([Parameter(Mandatory = $true)][pscustomobject] $Snapshot)

    if ($Snapshot.Exists) { Write-EngineeringInstructionBytesAtomic -Path $Snapshot.Path -Bytes $Snapshot.Bytes; return }
    if (Test-Path -LiteralPath $Snapshot.Path -PathType Leaf) { [IO.File]::Delete($Snapshot.Path) }
}

function Set-EngineeringManagedBlock {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][string] $StartMarker,
        [Parameter(Mandatory = $true)][string] $EndMarker,
        [Parameter(Mandatory = $true)][string] $Content
    )

    $snapshot = Get-EngineeringInstructionFileSnapshot -Path $Path
    $bytes = Get-EngineeringManagedInstructionBytes -Snapshot $snapshot -StartMarker $StartMarker -EndMarker $EndMarker -Content $Content
    Write-EngineeringInstructionBytesAtomic -Path $snapshot.Path -Bytes $bytes
}

function Install-EngineeringMemoryInstructions {
    [CmdletBinding()]
    param([string] $MemoryRoot = $null, [string] $CodexPath = $null, [string] $ClaudePath = $null)

    $root = Get-EngineeringMemoryRoot -OverrideRoot $MemoryRoot
    if ([string]::IsNullOrWhiteSpace($CodexPath)) { $CodexPath = Join-EngineeringPath (Get-EngineeringHomeDirectory) '.codex\AGENTS.md' }
    if ([string]::IsNullOrWhiteSpace($ClaudePath)) { $ClaudePath = Join-EngineeringPath (Get-EngineeringHomeDirectory) '.claude\CLAUDE.md' }
    $workflowPath = Join-EngineeringPath $root 'engine\agent-workflow.md'
    $startMarker = '<!-- portable-engineering-memory:start -->'
    $endMarker = '<!-- portable-engineering-memory:end -->'
    $codexContent = "## Portable local engineering memory`r`n`r`nIn every Git repository, read and strictly follow ``$workflowPath`` before modifying code. That workflow resolves registered projects and handles one-time onboarding without crossing company boundaries."
    $claudeContent = '@' + ($workflowPath -replace '\\', '/')
    $codexSnapshot = Get-EngineeringInstructionFileSnapshot -Path $CodexPath
    $claudeSnapshot = Get-EngineeringInstructionFileSnapshot -Path $ClaudePath
    # Validate every target before the first write so malformed state is never partially installed.
    $codexBytes = Get-EngineeringManagedInstructionBytes -Snapshot $codexSnapshot -StartMarker $startMarker -EndMarker $endMarker -Content $codexContent
    $claudeBytes = Get-EngineeringManagedInstructionBytes -Snapshot $claudeSnapshot -StartMarker $startMarker -EndMarker $endMarker -Content $claudeContent
    $codexWritten = $false
    $claudeAttempted = $false
    try {
        Write-EngineeringInstructionBytesAtomic -Path $codexSnapshot.Path -Bytes $codexBytes
        $codexWritten = $true
        $claudeAttempted = $true
        Write-EngineeringInstructionBytesAtomic -Path $claudeSnapshot.Path -Bytes $claudeBytes
    } catch {
        $failure = $_
        $rollbackFailures = New-Object 'System.Collections.Generic.List[string]'
        if ($claudeAttempted) {
            try { Restore-EngineeringInstructionFileSnapshot -Snapshot $claudeSnapshot }
            catch { $rollbackFailures.Add("Claude instruction rollback failed: $($_.Exception.Message)") }
        }
        if ($codexWritten) {
            try { Restore-EngineeringInstructionFileSnapshot -Snapshot $codexSnapshot }
            catch { $rollbackFailures.Add("Codex instruction rollback failed: $($_.Exception.Message)") }
        }
        if ($rollbackFailures.Count -gt 0) { throw (New-Object InvalidOperationException(('Instruction installation failed and rollback also failed. ' + ($rollbackFailures -join ' ')), $failure.Exception)) }
        throw $failure
    }
    return [pscustomobject]@{ Success = $true; MemoryRoot = $root; CodexPath = $codexSnapshot.Path; ClaudePath = $claudeSnapshot.Path }
}

function Add-EngineeringHealthError { param([System.Collections.Generic.List[string]] $Errors, [string] $Message) $Errors.Add($Message) }
function Add-EngineeringHealthWarning { param([System.Collections.Generic.List[string]] $Warnings, [string] $Message) $Warnings.Add($Message) }

function Get-EngineeringHealthRequiredNowFiles {
    return @(
        'engine\EngineeringMemory.psm1', 'engine\agent-workflow.md',
        'engine\lib\Core.ps1', 'engine\lib\GitContext.ps1', 'engine\lib\Providers.ps1', 'engine\lib\Registry.ps1', 'engine\lib\Records.ps1', 'engine\lib\Overlap.ps1', 'engine\lib\Reconciliation.ps1', 'engine\lib\Learnings.ps1', 'engine\lib\Lifecycle.ps1', 'engine\lib\Instructions.ps1',
        'engine\providers\GitHubProvider.ps1', 'engine\providers\LocalProvider.ps1',
        'engine\templates\task.md', 'engine\templates\learning-proposal.md', 'engine\templates\reusable-learning.md'
    )
}

function Assert-EngineeringHealthPhysicalPath {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot, [Parameter(Mandatory = $true)][string] $Path, [switch] $Leaf, [switch] $Container)

    $root = [IO.Path]::GetFullPath($MemoryRoot).TrimEnd([char[]]@('\', '/'))
    $fullPath = [IO.Path]::GetFullPath($Path)
    if ($fullPath -ne $root -and -not $fullPath.StartsWith($root + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw "Health path escapes memory root: $fullPath" }
    $relative = if ($fullPath.Length -eq $root.Length) { @() } else { @($fullPath.Substring($root.Length).TrimStart([char[]]@('\', '/')) -split '[\\/]' | Where-Object { $_ -ne '' }) }
    $current = $root
    foreach ($segment in $relative) {
        if (-not ([IO.Directory]::Exists($current) -or [IO.File]::Exists($current))) { throw "Health path ancestor is missing: $current" }
        if (([IO.File]::GetAttributes($current) -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Health path contains a reparse point: $current" }
        $current = [IO.Path]::Combine($current, $segment)
    }
    try { $attributes = [IO.File]::GetAttributes($fullPath) }
    catch { throw "Health path is missing: $fullPath" }
    if (($attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Health path contains a reparse point: $fullPath" }
    $isDirectory = [IO.Directory]::Exists($fullPath)
    if (-not $isDirectory -and -not [IO.File]::Exists($fullPath)) { throw "Health path is missing: $fullPath" }
    if ($Leaf -and $isDirectory) { throw "Health path is not a regular file: $fullPath" }
    if ($Container -and -not $isDirectory) { throw "Health path is not a physical directory: $fullPath" }
    return $fullPath
}

function Test-EngineeringHealthLockDirectory {
    param([Parameter(Mandatory = $true)][string] $LockPath, [Parameter(Mandatory = $true)][string] $MemoryRoot)

    $parent = Split-Path -Parent $LockPath
    Assert-EngineeringHealthPhysicalPath -MemoryRoot $MemoryRoot -Path $parent -Container | Out-Null
    if (Test-Path -LiteralPath $LockPath) {
        if (Test-Path -LiteralPath $LockPath -PathType Container) { throw "Lock path is not a regular file: $LockPath" }
        Assert-EngineeringHealthPhysicalPath -MemoryRoot $MemoryRoot -Path $LockPath -Leaf | Out-Null
    }
    $probe = Join-Path $parent ('.engineering-memory-health-' + [guid]::NewGuid().ToString('N') + '.probe')
    $stream = $null
    try {
        $stream = [IO.File]::Open($probe, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
        $stream.Flush()
    } finally {
        if ($null -ne $stream) { $stream.Dispose() }
        if (Test-Path -LiteralPath $probe -PathType Leaf) { [IO.File]::Delete($probe) }
    }
}

function Get-EngineeringHealthActiveIndexContent {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $records = @(Get-EngineeringTasksUnlocked -Project $Project -Location active)
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add("# Active Work $([char]0x2014) $([string]$Project.Project.displayName)"); $lines.Add(''); $lines.Add('> Generated by Engineering Memory. Do not edit manually.'); $lines.Add('')
    if ($records.Count -eq 0) { $lines.Add('No active tasks.') }
    else {
        foreach ($record in $records) {
            $metadata = $record.Metadata
            $relatedTasks = if (@($metadata.relatedTaskIds).Count -eq 0) { 'None' } else { @($metadata.relatedTaskIds) -join ', ' }
            $changeRequest = if ($null -eq $metadata.changeRequest) { 'Not opened' } else { "$([string]$metadata.changeRequest.provider) #$([string]$metadata.changeRequest.id) ($([string]$metadata.changeRequest.state)): $([string]$metadata.changeRequest.url)" }
            $lines.Add("## $([string]$metadata.taskId): $([string]$metadata.title)"); $lines.Add('')
            $lines.Add("- Status: $(ConvertTo-EngineeringStatusDisplay -Status ([string]$metadata.status))"); $lines.Add("- Related tasks: $relatedTasks"); $lines.Add("- Branch: ``$([string]$metadata.branch)``"); $lines.Add("- Worktree: ``$([string]$metadata.worktree)``"); $lines.Add("- Change request: $changeRequest"); $lines.Add("- Fixes recorded: $([int]$metadata.fixCount)"); $lines.Add("- Updated: $([string]$metadata.updatedAt)"); $lines.Add('')
        }
    }
    return (($lines -join "`r`n").TrimEnd() + "`r`n")
}

function Get-EngineeringHealthBytesSha256 {
    param([Parameter(Mandatory = $true)][byte[]] $Bytes)
    $algorithm = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($algorithm.ComputeHash($Bytes))).Replace('-', '').ToLowerInvariant() }
    finally { $algorithm.Dispose() }
}

function Invoke-EngineeringHealthProjectRecordValidation {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project, [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[string]] $Errors, [System.Collections.ArrayList] $ApprovedLinks = $null)

    if ($null -ne $script:EngineeringHealthProjectRecordValidationInjector) { & $script:EngineeringHealthProjectRecordValidationInjector $Project }

    try {
        # Task-identity uniqueness is checked once for the whole project below. Checking it per record
        # re-read every other record each time, so the health check grew with the square of the record count.
        $formatValidRecords = New-Object 'System.Collections.Generic.List[object]'
        foreach ($file in @(Get-EngineeringTaskRecordFiles -Project $Project)) {
            try {
                $record = Read-EngineeringTaskRecord -Path $file.FullName -Project $Project
                $recordErrors = @(Test-EngineeringTaskRecord -Record $record -Project $Project -SkipProjectIdentityUsage)
                if ($recordErrors.Count -gt 0) { throw ($recordErrors -join '; ') }
                $formatValidRecords.Add($record)
                Assert-EngineeringLifecycleTaskSemantics -Record $record -Project $Project
            } catch { Add-EngineeringHealthError -Errors $Errors -Message "task $($file.Name): $($_.Exception.Message)" }
        }
        try { [void](Get-EngineeringTaskIdentityUsage -Project $Project -Records $formatValidRecords.ToArray()) }
        catch { Add-EngineeringHealthError -Errors $Errors -Message "task identities $([string]$Project.Project.projectId): $($_.Exception.Message)" }
    } catch { Add-EngineeringHealthError -Errors $Errors -Message "task layout $([string]$Project.Project.projectId): $($_.Exception.Message)" }
    try {
        $proposalLayout = Get-EngineeringLifecycleFlatMarkdownLayout -Path (Join-Path $Project.VaultPath 'learning-proposals') -Description "Learning proposal directory for '$([string]$Project.Project.projectId)'"
        foreach ($file in @($proposalLayout.Files)) {
            try {
                $content = [IO.File]::ReadAllText((Assert-EngineeringHealthPhysicalPath -MemoryRoot ([string]$Project.MemoryRoot) -Path $file.FullName -Leaf), [Text.Encoding]::UTF8)
                $proposal = [pscustomobject]@{ Path = $file.FullName; Content = $content; Metadata = ConvertFrom-EngineeringLearningContent -Content $content -Kind 'learning-proposal' }
                $sourceTask = Assert-EngineeringLifecycleProposalSemantics -Proposal $proposal -Project $Project
                if ($null -ne $ApprovedLinks -and [string]$proposal.Metadata.status -ceq 'approved') {
                    [void]$ApprovedLinks.Add([pscustomobject]@{ LearningId = [string]$proposal.Metadata.learningId; Project = $Project; Proposal = $proposal; SourceTask = $sourceTask })
                }
            } catch { Add-EngineeringHealthError -Errors $Errors -Message "proposal $($file.Name): $($_.Exception.Message)" }
        }
    } catch { Add-EngineeringHealthError -Errors $Errors -Message "proposal layout $([string]$Project.Project.projectId): $($_.Exception.Message)" }
}

function Invoke-EngineeringHealthPersonalLearningValidation {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot, [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[string]] $Errors, [pscustomobject] $Project = $null, [System.Collections.ArrayList] $ApprovedLinks = $null)

    try {
        $layout = Get-EngineeringLifecycleFlatMarkdownLayout -Path (Join-EngineeringPath $MemoryRoot 'personal\reusable-learnings') -Description 'Personal learning directory'
        foreach ($file in @($layout.Files)) {
            try {
                $content = [IO.File]::ReadAllText((Assert-EngineeringHealthPhysicalPath -MemoryRoot $MemoryRoot -Path $file.FullName -Leaf), [Text.Encoding]::UTF8)
                $metadata = ConvertFrom-EngineeringLearningContent -Content $content -Kind 'reusable-learning'
                Assert-EngineeringLifecycleExactProperties -Value $metadata -Expected @('schemaVersion','learningId','title','createdAt','updatedAt') -Description "Reusable learning '$($file.Name)' metadata"
                if ([int]$metadata.schemaVersion -ne 1 -or [string]$metadata.learningId -notmatch '^LEARN-\d{8}-[A-F0-9]{4}$' -or [string]$metadata.learningId -cne [IO.Path]::GetFileNameWithoutExtension($file.Name)) { throw 'Reusable learning identity is invalid.' }
                foreach ($name in @('createdAt','updatedAt')) { Assert-EngineeringLifecycleTimestamp -Value $metadata.$name -Description "Reusable learning '$($file.Name)' $name" }
                $principle = Get-EngineeringLearningSectionValue -Content $content -Heading 'Principle'; $when = Get-EngineeringLearningSectionValue -Content $content -Heading 'When to apply'; $tradeOffs = Get-EngineeringLearningSectionValue -Content $content -Heading 'Trade-offs'
                if ($content -notmatch ('(?m)^# ' + [regex]::Escape([string]$metadata.learningId) + ': ' + [regex]::Escape([string]$metadata.title) + '\r?$')) { throw 'Reusable learning header does not match metadata.' }
                if ($null -ne $ApprovedLinks) {
                    $links = @($ApprovedLinks | Where-Object { [string]$_.LearningId -ceq [string]$metadata.learningId })
                    if ($links.Count -ne 1) { throw "Reusable learning '$([string]$metadata.learningId)' must have exactly one approved proposal linkage." }
                    [void](Assert-EngineeringReusableLearningRecord -Path $file.FullName -Project $links[0].Project -Proposal $links[0].Proposal -SourceTask $links[0].SourceTask)
                } elseif ($null -ne $Project) { $violations = @(Test-EngineeringReusableLearningText -Project $Project -Values @([string]$metadata.title, $principle, $when, $tradeOffs)); if ($violations.Count -gt 0) { throw ('Reusable learning is blocked by sanitization: ' + ($violations -join ' ')) } }
            } catch { Add-EngineeringHealthError -Errors $Errors -Message "personal learning $($file.Name): $($_.Exception.Message)" }
        }
    } catch { Add-EngineeringHealthError -Errors $Errors -Message "personal learning layout: $($_.Exception.Message)" }
}

function Test-EngineeringMemoryHealth {
    [CmdletBinding()]
    param([string] $RepositoryPath = $null, [string] $MemoryRoot = $null, [bool] $RequireProvider = $false, [scriptblock] $CommandInvoker = $null)

    $errors = New-Object 'System.Collections.Generic.List[string]'
    $warnings = New-Object 'System.Collections.Generic.List[string]'
    $checkedProjects = 0
    $root = Get-EngineeringMemoryRoot -OverrideRoot $MemoryRoot
    $rootSafe = $true
    try { Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path $root -Container | Out-Null }
    catch { $rootSafe = $false; Add-EngineeringHealthError -Errors $errors -Message "memory root: $($_.Exception.Message)" }
    foreach ($relative in @('engine', 'config', 'state', 'companies', 'personal\reusable-learnings')) {
        try { Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path (Join-EngineeringPath $root $relative) -Container | Out-Null }
        catch { Add-EngineeringHealthError -Errors $errors -Message "directory ${relative}: $($_.Exception.Message)" }
    }
    foreach ($relative in @(Get-EngineeringHealthRequiredNowFiles)) {
        try { Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path (Join-EngineeringPath $root $relative) -Leaf | Out-Null }
        catch { Add-EngineeringHealthError -Errors $errors -Message "engine manifest ${relative}: $($_.Exception.Message)" }
    }
    if (-not (Test-Path -LiteralPath (Join-EngineeringPath $root 'engine\engineering-memory.ps1') -PathType Leaf)) { Add-EngineeringHealthWarning -Warnings $warnings -Message 'cli-missing: Task 12 will provide engine\\engineering-memory.ps1 for complete operational readiness.' }
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $root
    $settings = $null; $registry = $null
    if ($rootSafe) {
        try { Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path $paths.Settings -Leaf | Out-Null; $settings = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'; foreach ($error in @(Test-EngineeringSettings -Settings $settings)) { Add-EngineeringHealthError -Errors $errors -Message "settings: $error" } }
        catch { Add-EngineeringHealthError -Errors $errors -Message "settings: $($_.Exception.Message)" }
        try { Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path $paths.Registry -Leaf | Out-Null; $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry' }
        catch { Add-EngineeringHealthError -Errors $errors -Message "registry: $($_.Exception.Message)" }
    }
    $registryCompanies = @()
    if ($null -ne $registry) {
        try { if ($null -ne $registry.PSObject.Properties['companies'] -and $registry.companies -is [System.Collections.IEnumerable] -and $registry.companies -isnot [string]) { $registryCompanies = @($registry.companies) } else { throw 'companies must be an array.' } }
        catch { Add-EngineeringHealthError -Errors $errors -Message "registry: $($_.Exception.Message)" }
    }
    # Ignored repositories are a universal no-memory outcome. Resolve them from
    # the safely read registry before any company or personal namespace traversal.
    if (-not [string]::IsNullOrWhiteSpace($RepositoryPath) -and $null -ne $settings -and $null -ne $registry) {
        try {
            $earlyDiscovery = Get-EngineeringRepositoryResolutionContext -RepositoryPath $RepositoryPath -Settings $settings -CommandInvoker $CommandInvoker
            $earlyIdentity = if ($earlyDiscovery.RemoteAvailable) { ConvertTo-EngineeringIgnoredRepositoryIdentity -Identity ([string]$earlyDiscovery.Context.RepositoryKey) } else { ConvertTo-EngineeringIgnoredRepositoryIdentity -Identity ([string]$earlyDiscovery.Context.RepositoryRoot) }
            if (@($registry.ignoredRepositories | Where-Object { [string]$_ -ieq $earlyIdentity }).Count -gt 0) {
                Add-EngineeringHealthWarning -Warnings $warnings -Message 'repository: ignored; engineering memory is inactive for the supplied repository.'
                return [pscustomobject]@{ Success = ($errors.Count -eq 0); Errors = @($errors); Warnings = @($warnings); CheckedProjects = 0 }
            }
        } catch { Add-EngineeringHealthError -Errors $errors -Message "repository: $($_.Exception.Message)" }
    }
    if ($null -ne $registry) {
        # A malformed settings file is itself an error, but it must not hide
        # independently readable records behind it.  The defaults are only a
        # validation shape; this read-only command never persists them.
        $effectiveSettings = $settings
        if ($null -eq $effectiveSettings) { $effectiveSettings = (Get-EngineeringDefaultSettingsJson | ConvertFrom-Json) }
        try {
            foreach ($error in @(Test-EngineeringRegistry -Registry $registry -Settings $effectiveSettings)) { Add-EngineeringHealthError -Errors $errors -Message "registry: $error" }
        } catch { Add-EngineeringHealthError -Errors $errors -Message "registry: validation failed safely: $($_.Exception.Message)" }
        $mirrorsSafe = $true
        $registryProjects = @()
        try { if ($null -ne $registry.PSObject.Properties['projects'] -and $registry.projects -is [System.Collections.IEnumerable] -and $registry.projects -isnot [string]) { $registryProjects = @($registry.projects) } else { throw 'projects must be an array.' } }
        catch { $mirrorsSafe = $false; Add-EngineeringHealthError -Errors $errors -Message "registry: $($_.Exception.Message)" }
        $approvedLinks = New-Object System.Collections.ArrayList
        foreach ($companyEntry in $registryCompanies) {
            try {
                $companyId = [string]$companyEntry.companyId
                if ([string]::IsNullOrWhiteSpace($companyId)) { throw 'companyId is missing.' }
                $companyDirectory = Join-EngineeringPath $root ('companies\' + $companyId)
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path $companyDirectory -Container | Out-Null
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path (Join-Path $companyDirectory 'company.json') -Leaf | Out-Null
            } catch { $mirrorsSafe = $false; Add-EngineeringHealthError -Errors $errors -Message "company $([string]$companyEntry.companyId): $($_.Exception.Message)" }
        }
        foreach ($entry in $registryProjects) {
            try {
                $companyDirectory = Join-EngineeringPath $root ('companies\' + [string]$entry.companyId)
                $vault = Join-Path $root ([string]$entry.vaultRelativePath)
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path $vault -Container | Out-Null
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path (Join-Path $vault 'project.json') -Leaf | Out-Null
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path (Join-Path $vault 'state') -Container | Out-Null
            } catch { $mirrorsSafe = $false; Add-EngineeringHealthError -Errors $errors -Message "mirror $([string]$entry.companyId)/$([string]$entry.projectId): $($_.Exception.Message)" }
        }
        try { if ($mirrorsSafe) { Test-EngineeringMigrationState -MemoryRoot $root -ExpectedSchemaVersion ([int]$effectiveSettings.schemaVersion) } }
        catch { Add-EngineeringHealthError -Errors $errors -Message "records: $($_.Exception.Message)" }
        foreach ($entry in $registryProjects) {
            try {
                $company = @($registryCompanies | Where-Object { [string]$_.companyId -ieq [string]$entry.companyId }) | Select-Object -First 1
                if ($null -eq $company) { throw 'project company is missing.' }
                $project = New-EngineeringLifecycleProject -Company $company -ProjectEntry $entry -MemoryRoot $root -Settings $effectiveSettings
                $checkedProjects++
                Invoke-EngineeringHealthProjectRecordValidation -Project $project -Errors $errors -ApprovedLinks $approvedLinks
                $indexPath = Assert-EngineeringTaskPhysicalContainment -Path (Join-Path $project.VaultPath 'active-work.md') -Project $project
                $expectedIndex = Get-EngineeringHealthActiveIndexContent -Project $project
                $expectedIndexHash = Get-EngineeringHealthBytesSha256 -Bytes ((New-Object Text.UTF8Encoding($false)).GetBytes($expectedIndex))
                if (-not (Test-Path -LiteralPath $indexPath -PathType Leaf) -or (Get-EngineeringLifecycleSha256 -Path $indexPath) -cne $expectedIndexHash) {
                    Add-EngineeringHealthWarning -Warnings $warnings -Message "stale active index for $([string]$entry.companyId)/$([string]$entry.projectId); repair with: pwsh ~/.engineering-memory/engine/engineering-memory.ps1 -Command rebuild-index"
                }
                Test-EngineeringHealthLockDirectory -LockPath (Get-EngineeringProjectTaskLockPath -Project $project) -MemoryRoot $root
            } catch { Add-EngineeringHealthError -Errors $errors -Message "project $([string]$entry.companyId)/$([string]$entry.projectId): $($_.Exception.Message)" }
        }
        $portableProject = $null
        if ($registryProjects.Count -gt 0) { $firstEntry = $registryProjects[0]; $firstCompany = @($registryCompanies | Where-Object { [string]$_.companyId -ieq [string]$firstEntry.companyId }) | Select-Object -First 1; if ($null -ne $firstCompany) { $portableProject = New-EngineeringLifecycleProject -Company $firstCompany -ProjectEntry $firstEntry -MemoryRoot $root -Settings $effectiveSettings } }
        Invoke-EngineeringHealthPersonalLearningValidation -MemoryRoot $root -Errors $errors -Project $portableProject -ApprovedLinks $approvedLinks
        foreach ($link in @($approvedLinks)) {
            $learningPath = Join-EngineeringPath $root ('personal\reusable-learnings\' + [string]$link.LearningId + '.md')
            if (-not (Test-Path -LiteralPath $learningPath -PathType Leaf)) { Add-EngineeringHealthError -Errors $errors -Message "approved proposal $([IO.Path]::GetFileName([string]$link.Proposal.Path)): missing personal learning '$([string]$link.LearningId)'." }
        }
    }
    try { Test-EngineeringHealthLockDirectory -LockPath $paths.RegistryLock -MemoryRoot $root }
    catch { Add-EngineeringHealthError -Errors $errors -Message "registry lock: $($_.Exception.Message)" }
    try {
        if ($rootSafe) {
            $maintenancePath = Join-EngineeringPath $root 'state\maintenance.json'
            if (Test-Path -LiteralPath $maintenancePath) {
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path $maintenancePath -Leaf | Out-Null
                $marker = Get-EngineeringMaintenanceMarkerUnlocked -MemoryRoot $root
                if ($null -ne $marker) { Add-EngineeringHealthWarning -Warnings $warnings -Message 'maintenance migration is active; mutations are temporarily unavailable.' }
            } else {
                Assert-EngineeringHealthPhysicalPath -MemoryRoot $root -Path (Join-Path $root 'state') -Container | Out-Null
            }
        }
    }
    catch { Add-EngineeringHealthError -Errors $errors -Message "maintenance marker: $($_.Exception.Message)" }
    if (-not [string]::IsNullOrWhiteSpace($RepositoryPath) -and $null -ne $settings -and $null -ne $registry) {
        try {
            $discovery = Get-EngineeringRepositoryResolutionContext -RepositoryPath $RepositoryPath -Settings $settings -CommandInvoker $CommandInvoker
            $identity = if ($discovery.RemoteAvailable) { ConvertTo-EngineeringIgnoredRepositoryIdentity -Identity ([string]$discovery.Context.RepositoryKey) } else { ConvertTo-EngineeringIgnoredRepositoryIdentity -Identity ([string]$discovery.Context.RepositoryRoot) }
            if (@($registry.ignoredRepositories | Where-Object { [string]$_ -ieq $identity }).Count -gt 0) {
                Add-EngineeringHealthWarning -Warnings $warnings -Message 'repository: ignored; engineering memory is inactive for the supplied repository.'
                return [pscustomobject]@{ Success = ($errors.Count -eq 0); Errors = @($errors); Warnings = @($warnings); CheckedProjects = $checkedProjects }
            }
            $matches = @(if ($discovery.RemoteAvailable) { @($registry.projects | Where-Object { [string]$_.status -ieq 'active' -and [string]$_.repositoryKey -ieq [string]$discovery.Context.RepositoryKey }) } else { @($registry.projects | Where-Object { [string]$_.status -ieq 'active' -and @($_.localAliases | Where-Object { [string]$_ -ieq [string]$discovery.Context.RepositoryRoot }).Count -gt 0 }) })
            if ($matches.Count -eq 0) { throw 'repository resolution is unregistered.' }
            if ($matches.Count -gt 1) { throw 'repository resolution is ambiguous.' }
            if ($RequireProvider) {
                $adapter = Get-ProviderAdapter -Provider ([string]$matches[0].provider) -CommandInvoker $CommandInvoker
                $authentication = & $adapter.VerifyAuthentication ([string]$matches[0].repositoryKey)
                if ($null -eq $authentication -or -not [bool]$authentication.Success) { throw "required provider is unavailable: $([string]$authentication.Error)" }
            }
        } catch { Add-EngineeringHealthError -Errors $errors -Message "repository: $($_.Exception.Message)" }
    }
    return [pscustomobject]@{ Success = ($errors.Count -eq 0); Errors = @($errors); Warnings = @($warnings); CheckedProjects = $checkedProjects }
}
