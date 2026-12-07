Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$script:EngineeringTaskSections = @(
    'metadata',
    'summary',
    'problem',
    'root-cause',
    'decisions',
    'fixes',
    'affected',
    'verification',
    'progress',
    'change-description'
)

$script:EngineeringTaskMetadataProperties = @(
    'schemaVersion',
    'companyId',
    'projectId',
    'taskId',
    'title',
    'status',
    'repositoryKey',
    'branch',
    'worktree',
    'claimId',
    'startedAt',
    'updatedAt',
    'completedAt',
    'fixCount',
    'relatedTaskIds',
    'overlapDecision',
    'changeRequest'
)

$script:EngineeringChangeRequestProperties = @(
    'provider',
    'id',
    'url',
    'state',
    'isDraft',
    'sourceBranch',
    'title',
    'updatedAt',
    'mergedAt',
    'closedAt'
)

$script:EngineeringIndexWriteFailureInjector = $null
$script:EngineeringTaskMoveFailureInjector = $null
$script:EngineeringRepairMoveFailureInjector = $null

function New-EngineeringTaskClaimConflictException {
    param([Parameter(Mandatory = $true)][string] $Message)

    $exception = New-Object System.InvalidOperationException($Message)
    $exception.Data['EngineeringTaskClaimConflict'] = 'exact-overlap'
    return $exception
}

function Test-EngineeringMarkerValue {
    param(
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Value,
        [Parameter(Mandatory = $true)][string] $Name
    )

    if ($Value -match 'engineering-memory:') {
        throw "$Name cannot contain engineering-memory marker text."
    }
}

function ConvertTo-EngineeringStoredChangeRequest {
    param(
        [Parameter(Mandatory = $true)][AllowNull()] $ChangeRequest,
        [Parameter(Mandatory = $true)][pscustomobject] $Project
    )

    if ($null -eq $ChangeRequest -or $ChangeRequest -is [string] -or $ChangeRequest -is [ValueType]) {
        throw 'A normalized provider change object is required.'
    }
    $expectedProperties = @($script:EngineeringChangeRequestProperties) + @('body')
    $actualProperties = @($ChangeRequest.PSObject.Properties.Name)
    foreach ($property in $expectedProperties) {
        if ($actualProperties -notcontains $property) { throw "Normalized provider change is missing '$property'." }
    }
    foreach ($property in $actualProperties) {
        if ($expectedProperties -notcontains $property) { throw "Normalized provider change contains unsupported property '$property'." }
    }

    $provider = [string]$ChangeRequest.provider
    if ([string]::IsNullOrWhiteSpace($provider) -or $provider -cne $provider.ToLowerInvariant()) {
        throw 'Normalized provider change has an invalid provider.'
    }
    if ($provider -cne [string]$Project.Project.provider) {
        throw 'Normalized provider change does not match the resolved project provider.'
    }
    $id = [string]$ChangeRequest.id
    if ([string]::IsNullOrWhiteSpace($id) -or $id -match '[\r\n]') { throw 'Normalized provider change has an invalid ID.' }
    $url = [string]$ChangeRequest.url
    $parsedUrl = $null
    if ([string]::IsNullOrWhiteSpace($url) -or -not [Uri]::TryCreate($url, [UriKind]::Absolute, [ref]$parsedUrl)) {
        throw 'Normalized provider change has an invalid URL.'
    }
    $state = [string]$ChangeRequest.state
    if (@('draft', 'open', 'merged', 'closed') -cnotcontains $state) {
        throw "Normalized provider change has unsupported state '$state'."
    }
    if (-not ($ChangeRequest.isDraft -is [bool])) { throw 'Normalized provider change isDraft must be a Boolean.' }
    $isDraft = [bool]$ChangeRequest.isDraft
    # A closed pull request keeps its draft flag, so isDraft may be true for draft or closed.
    if (($state -ceq 'draft' -and -not $isDraft) -or ($isDraft -and $state -cnotin @('draft', 'closed'))) { throw 'Normalized provider change draft state and isDraft disagree.' }
    $sourceBranch = ConvertTo-EngineeringTaskBranch -Branch ([string]$ChangeRequest.sourceBranch)
    $title = [string]$ChangeRequest.title
    if ([string]::IsNullOrWhiteSpace($title)) { throw 'Normalized provider change title is required.' }
    Test-EngineeringMarkerValue -Value $title -Name 'Normalized provider change title'

    $updatedAt = [string]$ChangeRequest.updatedAt
    $parsedTimestamp = [DateTimeOffset]::MinValue
    if ([string]::IsNullOrWhiteSpace($updatedAt) -or -not [DateTimeOffset]::TryParse($updatedAt, [ref]$parsedTimestamp)) {
        throw 'Normalized provider change has an invalid updatedAt timestamp.'
    }
    $mergedAt = if ($null -eq $ChangeRequest.mergedAt) { $null } else { [string]$ChangeRequest.mergedAt }
    $closedAt = if ($null -eq $ChangeRequest.closedAt) { $null } else { [string]$ChangeRequest.closedAt }
    foreach ($timestampProperty in @(
        [pscustomobject]@{ Name = 'mergedAt'; Value = $mergedAt },
        [pscustomobject]@{ Name = 'closedAt'; Value = $closedAt }
    )) {
        if ($null -eq $timestampProperty.Value) { continue }
        $parsedOptionalTimestamp = [DateTimeOffset]::MinValue
        if ([string]::IsNullOrWhiteSpace([string]$timestampProperty.Value) -or -not [DateTimeOffset]::TryParse([string]$timestampProperty.Value, [ref]$parsedOptionalTimestamp)) {
            throw "Normalized provider change has an invalid $($timestampProperty.Name) timestamp."
        }
    }
    if ($state -ceq 'merged' -and $null -eq $mergedAt) { throw 'A merged provider change requires mergedAt.' }
    if ($state -ceq 'closed' -and ($null -ne $mergedAt -or $null -eq $closedAt)) { throw 'A closed-unmerged provider change requires closedAt and no mergedAt.' }
    if ($state -in @('draft', 'open') -and ($null -ne $mergedAt -or $null -ne $closedAt)) { throw "An active provider change cannot contain mergedAt or closedAt." }

    $body = if ($null -eq $ChangeRequest.body) { '' } else { [string]$ChangeRequest.body }
    Test-EngineeringMarkerValue -Value $body -Name 'Normalized provider change body'
    $normalizedBody = (($body -replace "`r`n", "`n") -replace "`r", "`n")
    $normalizedBody = [regex]::Split($normalizedBody, "`n") -join "`r`n"
    $stored = [pscustomobject][ordered]@{
        provider = $provider
        id = $id
        url = $url
        state = $state
        isDraft = $isDraft
        sourceBranch = $sourceBranch
        title = $title
        updatedAt = $updatedAt
        mergedAt = $mergedAt
        closedAt = $closedAt
    }
    return [pscustomobject][ordered]@{ Metadata = $stored; Body = $normalizedBody }
}

function ConvertTo-EngineeringTaskId {
    param(
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [switch] $Generated
    )

    $canonical = $TaskId.Trim().ToUpperInvariant()
    if ($canonical -notmatch '^[A-Z0-9][A-Z0-9._-]{1,79}$') {
        throw "Task ID '$TaskId' must contain 2-80 letters, numbers, dots, underscores, or hyphens."
    }
    if (-not $Generated -and $Project.Project.PSObject.Properties.Name -contains 'taskIdPattern' -and $null -ne $Project.Project.taskIdPattern -and -not [string]::IsNullOrWhiteSpace([string]$Project.Project.taskIdPattern)) {
        $pattern = [string]$Project.Project.taskIdPattern
        $match = [regex]::Match($canonical, $pattern)
        if (-not $match.Success -or $match.Index -ne 0 -or $match.Length -ne $canonical.Length) {
            throw "Task ID '$canonical' does not match this project's taskIdPattern."
        }
    }
    return $canonical
}

function New-EngineeringGeneratedTaskId {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $timestamp = [DateTimeOffset]::Now.ToString('yyyyMMdd-HHmmss')
    $suffix = [guid]::NewGuid().ToString('N').Substring(0, 4).ToUpperInvariant()
    return ConvertTo-EngineeringTaskId -TaskId ("LOCAL-$timestamp-$suffix") -Project $Project -Generated
}

function ConvertTo-EngineeringTaskWorktree {
    param([Parameter(Mandatory = $true)][string] $Worktree)

    if ([string]::IsNullOrWhiteSpace($Worktree)) { throw 'Worktree is required.' }
    Test-EngineeringMarkerValue -Value $Worktree -Name 'Worktree'
    $platformWorktree = ConvertTo-EngineeringPlatformPath -Path $Worktree.Trim()
    if (-not [System.IO.Path]::IsPathRooted($platformWorktree)) { throw "Worktree '$Worktree' must be an absolute path." }
    try {
        $canonical = [System.IO.Path]::GetFullPath($platformWorktree).TrimEnd([char[]]@('\', '/'))
        if ([string]::IsNullOrEmpty($canonical)) { return '/' }
        return $canonical
    } catch {
        throw "Worktree '$Worktree' is not a valid absolute path."
    }
}

function ConvertTo-EngineeringTaskBranch {
    param([Parameter(Mandatory = $true)][string] $Branch)

    $normalized = $Branch.Trim()
    if ([string]::IsNullOrWhiteSpace($normalized)) { throw 'Branch is required.' }
    Test-EngineeringMarkerValue -Value $normalized -Name 'Branch'
    $components = @($normalized -split '/')
    if ($normalized -eq '@' -or $normalized.Contains('@{') -or $normalized -match '[\x00-\x20~^:?*\[\\]' -or $normalized.StartsWith('/') -or $normalized.EndsWith('/') -or $normalized.Contains('..') -or $normalized.Contains('//') -or $normalized.EndsWith('.') -or @($components | Where-Object { $_.StartsWith('.') -or $_.EndsWith('.lock', [System.StringComparison]::OrdinalIgnoreCase) }).Count -gt 0) {
        throw "Branch '$Branch' is not valid."
    }
    return $normalized
}

function Assert-EngineeringTaskPhysicalContainment {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][pscustomobject] $Project
    )

    if ($Project.PSObject.Properties.Name -notcontains 'MemoryRoot' -or [string]::IsNullOrWhiteSpace([string]$Project.MemoryRoot)) {
        throw 'Resolved project context is missing its canonical MemoryRoot.'
    }
    $memoryRoot = [System.IO.Path]::GetFullPath([string]$Project.MemoryRoot).TrimEnd([char[]]@('\', '/'))
    $vaultPath = [System.IO.Path]::GetFullPath([string]$Project.VaultPath).TrimEnd([char[]]@('\', '/'))
    $memoryPrefix = $memoryRoot + [System.IO.Path]::DirectorySeparatorChar
    if (-not $vaultPath.StartsWith($memoryPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Resolved project vault is outside the canonical engineering-memory root: $vaultPath"
    }
    $fullPath = [System.IO.Path]::GetFullPath($Path)
    $vaultPrefix = $vaultPath + [System.IO.Path]::DirectorySeparatorChar
    if (-not $fullPath.StartsWith($vaultPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Task path escapes the resolved project vault: $fullPath"
    }

    $relativePath = $fullPath.Substring($memoryPrefix.Length)
    $pathsToInspect = New-Object 'System.Collections.Generic.List[string]'
    $pathsToInspect.Add($memoryRoot)
    $currentPath = $memoryRoot
    foreach ($segment in @($relativePath -split '[\\/]' | Where-Object { $_ -ne '' })) {
        $currentPath = [System.IO.Path]::Combine($currentPath, $segment)
        $pathsToInspect.Add($currentPath)
    }
    # .NET calls instead of Test-Path/Get-Item: the same existence and reparse-point check, without the
    # per-cmdlet cost that made reading a project's records take seconds under PowerShell 7 on Linux.
    foreach ($candidatePath in $pathsToInspect) {
        if (-not ([System.IO.Directory]::Exists($candidatePath) -or [System.IO.File]::Exists($candidatePath))) { continue }
        $attributes = [System.IO.File]::GetAttributes($candidatePath)
        if (($attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw "Task path contains a reparse point and is not physically contained in the resolved project vault: $candidatePath"
        }
    }
    return $fullPath
}

function Get-EngineeringTaskPath {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $Lifecycle,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [string] $Year = $null
    )

    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    if (@('active', 'completed', 'closed') -notcontains $Lifecycle) { throw "Unsupported task lifecycle '$Lifecycle'." }
    if ($Lifecycle -eq 'active') {
        if (-not [string]::IsNullOrWhiteSpace($Year)) { throw 'Active task paths cannot contain a year.' }
        $relativePath = Join-Path 'active' ($canonicalTaskId + '.md')
    } else {
        if ([string]::IsNullOrWhiteSpace($Year) -or $Year -notmatch '^\d{4}$') { throw "Lifecycle '$Lifecycle' requires a four-digit year." }
        $relativePath = Join-Path (Join-Path $Lifecycle $Year) ($canonicalTaskId + '.md')
    }

    $vaultPath = [System.IO.Path]::GetFullPath([string]$Project.VaultPath).TrimEnd([char[]]@('\', '/'))
    return Assert-EngineeringTaskPhysicalContainment -Path (Join-Path $vaultPath $relativePath) -Project $Project
}

function ConvertFrom-EngineeringTaskJsonElement {
    param([Parameter(Mandatory = $true)][object] $Element)

    $valueKind = [string]$Element.ValueKind
    switch ($valueKind) {
        'Object' {
            $result = [ordered]@{}
            foreach ($property in $Element.EnumerateObject()) {
                $propertyElement = $property.Value
                $value = ConvertFrom-EngineeringTaskJsonElement -Element $propertyElement
                if ([string]$propertyElement.ValueKind -eq 'Array') { $value = @($value) }
                $result[[string]$property.Name] = $value
            }
            return [pscustomobject]$result
        }
        'Array' {
            $items = New-Object 'System.Collections.Generic.List[object]'
            foreach ($itemElement in $Element.EnumerateArray()) {
                $value = ConvertFrom-EngineeringTaskJsonElement -Element $itemElement
                if ([string]$itemElement.ValueKind -eq 'Array') { $value = @($value) }
                $items.Add($value)
            }
            return ,$items.ToArray()
        }
        'String' { return $Element.GetString() }
        'Number' {
            $rawNumber = $Element.GetRawText()
            $integer = [long]0
            if ([long]::TryParse($rawNumber, [Globalization.NumberStyles]::Integer, [Globalization.CultureInfo]::InvariantCulture, [ref]$integer)) {
                return $integer
            }
            return [double]::Parse($rawNumber, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture)
        }
        'True' { return $true }
        'False' { return $false }
        'Null' { return $null }
        default { throw "Unsupported task metadata JSON value kind '$valueKind'." }
    }
}

function ConvertFrom-EngineeringTaskJson {
    param([Parameter(Mandatory = $true)][string] $Json)

    if ((Get-Command ConvertFrom-Json).Parameters.ContainsKey('DateKind')) {
        return ConvertFrom-Json -InputObject $Json -DateKind String
    }
    if ($PSVersionTable.PSEdition -eq 'Core') {
        $document = [System.Text.Json.JsonDocument]::Parse($Json)
        try {
            return ConvertFrom-EngineeringTaskJsonElement -Element $document.RootElement
        } finally {
            $document.Dispose()
        }
    }
    return ConvertFrom-Json -InputObject $Json
}

function Copy-EngineeringTaskMetadata {
    param([Parameter(Mandatory = $true)] $Metadata)

    $json = $Metadata | ConvertTo-Json -Depth 10
    return ConvertFrom-EngineeringTaskJson -Json $json
}

function ConvertFrom-EngineeringTaskContent {
    param([Parameter(Mandatory = $true)][string] $Content)

    $startMarker = '<!-- engineering-memory:metadata:start'
    $endMarker = 'engineering-memory:metadata:end -->'
    $startMatches = [regex]::Matches($Content, '(?m)^' + [regex]::Escape($startMarker) + '\r?$')
    $endMatches = [regex]::Matches($Content, '(?m)^' + [regex]::Escape($endMarker) + '\r?$')
    if ($startMatches.Count -ne 1 -or $endMatches.Count -ne 1) {
        throw 'Task record must contain exactly one metadata start marker and one metadata end marker.'
    }
    $jsonStart = $startMatches[0].Index + $startMatches[0].Length
    $jsonEnd = $endMatches[0].Index
    if ($jsonEnd -le $jsonStart) { throw 'Task record metadata markers are out of order.' }
    $json = $Content.Substring($jsonStart, $jsonEnd - $jsonStart).Trim()
    try {
        return ConvertFrom-EngineeringTaskJson -Json $json
    } catch {
        throw "Task record metadata JSON is invalid: $($_.Exception.Message)"
    }
}

function Read-EngineeringTaskRecord {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][pscustomobject] $Project
    )

    $fullPath = Assert-EngineeringTaskPhysicalContainment -Path $Path -Project $Project
    $content = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $metadata = ConvertFrom-EngineeringTaskContent -Content $content
    return [pscustomobject]@{ Path = $fullPath; Content = $content; Metadata = $metadata }
}

function Get-EngineeringTaskSectionValue {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)][string] $Section,
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[string]] $Errors
    )

    $startMarker = if ($Section -eq 'metadata') { '<!-- engineering-memory:metadata:start' } else { "<!-- engineering-memory:$Section`:start -->" }
    $endMarker = if ($Section -eq 'metadata') { 'engineering-memory:metadata:end -->' } else { "<!-- engineering-memory:$Section`:end -->" }
    $startMatches = [regex]::Matches($Content, '(?m)^' + [regex]::Escape($startMarker) + '\r?$')
    $endMatches = [regex]::Matches($Content, '(?m)^' + [regex]::Escape($endMarker) + '\r?$')
    if ($startMatches.Count -ne 1) { $Errors.Add("Section '$Section' must contain exactly one start marker.") }
    if ($endMatches.Count -ne 1) { $Errors.Add("Section '$Section' must contain exactly one end marker.") }
    if ($startMatches.Count -ne 1 -or $endMatches.Count -ne 1) { return $null }
    $valueStart = $startMatches[0].Index + $startMatches[0].Length
    $valueEnd = $endMatches[0].Index
    if ($valueEnd -le $valueStart) {
        $Errors.Add("Section '$Section' markers are out of order.")
        return $null
    }
    $value = $Content.Substring($valueStart, $valueEnd - $valueStart).Trim()
    if ($value -match 'engineering-memory:') {
        $Errors.Add("Section '$Section' contains nested marker text.")
    }
    return $value
}

function Get-EngineeringTaskRecordFiles {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $files = New-Object 'System.Collections.Generic.List[System.IO.FileInfo]'
    foreach ($relativePath in @('active', 'completed', 'closed')) {
        $folder = Assert-EngineeringTaskPhysicalContainment -Path (Join-Path ([string]$Project.VaultPath) $relativePath) -Project $Project
        if (Test-Path -LiteralPath $folder -PathType Container) {
            $pendingDirectories = New-Object 'System.Collections.Generic.Stack[string]'
            $pendingDirectories.Push($folder)
            while ($pendingDirectories.Count -gt 0) {
                $currentDirectory = $pendingDirectories.Pop()
                [void](Assert-EngineeringTaskPhysicalContainment -Path $currentDirectory -Project $Project)
                foreach ($item in @(Get-ChildItem -LiteralPath $currentDirectory -Force)) {
                    if (($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
                        throw "Task lifecycle contains a reparse point and cannot be searched safely: $($item.FullName)"
                    }
                    if ($item.PSIsContainer) {
                        $pendingDirectories.Push($item.FullName)
                    } elseif ($item.Extension -ieq '.md') {
                        $files.Add($item)
                    }
                }
            }
        }
    }
    return @($files)
}

function Get-EngineeringValidatedTaskRecords {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [string] $ExcludedPath = $null
    )

    $records = New-Object 'System.Collections.Generic.List[object]'
    foreach ($file in @(Get-EngineeringTaskRecordFiles -Project $Project)) {
        if (-not [string]::IsNullOrWhiteSpace($ExcludedPath) -and [System.IO.Path]::GetFullPath($file.FullName) -ieq [System.IO.Path]::GetFullPath($ExcludedPath)) { continue }
        $record = Read-EngineeringTaskRecord -Path $file.FullName -Project $Project
        $errors = @(Test-EngineeringTaskRecord -Record $record -Project $Project -SkipProjectIdentityUsage)
        if ($errors.Count -gt 0) { throw "Task record '$($record.Path)' is invalid: $($errors -join '; ')" }
        $records.Add($record)
    }
    return $records.ToArray()
}

function Get-EngineeringTaskIdentityUsage {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [string] $ExcludedPath = $null,
        [object[]] $Records = $null
    )

    $used = New-Object 'System.Collections.Generic.Dictionary[string,string]' ([System.StringComparer]::OrdinalIgnoreCase)
    $recordsToSearch = if ($PSBoundParameters.ContainsKey('Records')) { @($Records) } else { @(Get-EngineeringValidatedTaskRecords -Project $Project -ExcludedPath $ExcludedPath) }
    foreach ($record in $recordsToSearch) {
        $identities = @([string]$record.Metadata.taskId) + @($record.Metadata.relatedTaskIds | ForEach-Object { [string]$_ })
        foreach ($identity in $identities) {
            if ([string]::IsNullOrWhiteSpace($identity)) { continue }
            if ($used.ContainsKey($identity)) {
                throw "Task identity '$identity' is already used by multiple records."
            }
            $used.Add($identity, $record.Path)
        }
    }
    return $used
}

function Test-EngineeringTaskLifecyclePath {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Record,
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[string]] $Errors
    )

    $relativePath = [System.IO.Path]::GetFullPath([string]$Record.Path).Substring([System.IO.Path]::GetFullPath([string]$Project.VaultPath).TrimEnd([char[]]@('\', '/')).Length).TrimStart([char[]]@('\', '/'))
    $segments = $relativePath -split '[\\/]'
    $status = [string]$Record.Metadata.status
    $expectedFileName = [string]$Record.Metadata.taskId + '.md'
    if ([System.IO.Path]::GetFileName([string]$Record.Path) -cne $expectedFileName) {
        $Errors.Add("Task filename must be '$expectedFileName'.")
    }
    if (@($Project.Settings.activeStatuses | Where-Object { [string]$_ -ieq $status }).Count -gt 0) {
        if ($segments.Count -ne 2 -or $segments[0] -ine 'active') { $Errors.Add("Active status '$status' must live directly under active.") }
        if ($Record.Metadata.PSObject.Properties.Name -contains 'completedAt' -and $null -ne $Record.Metadata.completedAt) { $Errors.Add("Active status '$status' cannot have completedAt metadata.") }
        return
    }
    if (@($Project.Settings.terminalStatuses | Where-Object { [string]$_ -ieq $status }).Count -eq 0) { return }
    $expectedFolder = if ($status -ieq 'completed') { 'completed' } else { 'closed' }
    if ($segments.Count -ne 3 -or $segments[0] -ine $expectedFolder -or $segments[1] -notmatch '^\d{4}$') {
        $Errors.Add("Terminal status '$status' must live under $expectedFolder/<YEAR>.")
        return
    }
    if ($Record.Metadata.PSObject.Properties.Name -notcontains 'completedAt' -or $null -eq $Record.Metadata.completedAt -or [string]::IsNullOrWhiteSpace([string]$Record.Metadata.completedAt)) {
        $Errors.Add("Terminal status '$status' requires completedAt metadata matching its lifecycle year.")
        return
    }
    $completedAt = [DateTimeOffset]::MinValue
    if (-not [DateTimeOffset]::TryParse([string]$Record.Metadata.completedAt, [ref]$completedAt)) {
        $Errors.Add("Terminal status '$status' has invalid completedAt metadata.")
    } elseif ($segments[1] -cne $completedAt.ToString('yyyy')) {
        $Errors.Add("Terminal lifecycle year '$($segments[1])' does not match completedAt year '$($completedAt.ToString('yyyy'))'.")
    }
}

function Test-EngineeringTaskRecord {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Record,
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [switch] $SkipProjectIdentityUsage
    )

    $errors = New-Object 'System.Collections.Generic.List[string]'
    if ($null -eq $Record.Metadata) {
        $errors.Add('Task metadata is required.')
        return @($errors)
    }
    $metadataNames = @($Record.Metadata.PSObject.Properties.Name)
    foreach ($property in $script:EngineeringTaskMetadataProperties) {
        if ($metadataNames -notcontains $property) { $errors.Add("Task metadata is missing '$property'.") }
    }
    if ($metadataNames -contains 'schemaVersion') {
        try {
            if ([int]$Record.Metadata.schemaVersion -ne 1) { $errors.Add('schemaVersion must equal 1.') }
        } catch { $errors.Add('schemaVersion must equal numeric value 1.') }
    }
    if ($metadataNames -contains 'companyId' -and [string]$Record.Metadata.companyId -cne [string]$Project.Company.companyId) { $errors.Add('Task company identity does not match the resolved company.') }
    if ($metadataNames -contains 'projectId' -and [string]$Record.Metadata.projectId -cne [string]$Project.Project.projectId) { $errors.Add('Task project identity does not match the resolved project.') }
    if ($metadataNames -contains 'repositoryKey' -and [string]$Record.Metadata.repositoryKey -cne [string]$Project.Project.repositoryKey) { $errors.Add('Task repository identity does not match the resolved project.') }

    if ($metadataNames -contains 'taskId') {
        try {
            $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId ([string]$Record.Metadata.taskId) -Project $Project -Generated
            if ([string]$Record.Metadata.taskId -cne $canonicalTaskId) { $errors.Add('Task ID must be canonical uppercase.') }
        } catch { $errors.Add($_.Exception.Message) }
    }
    if ($metadataNames -contains 'title') {
        if ([string]::IsNullOrWhiteSpace([string]$Record.Metadata.title)) { $errors.Add('Task title is required.') }
        elseif ([string]$Record.Metadata.title -match 'engineering-memory:') { $errors.Add('Task title contains marker text.') }
    }
    if ($metadataNames -contains 'branch') { try { [void](ConvertTo-EngineeringTaskBranch -Branch ([string]$Record.Metadata.branch)) } catch { $errors.Add($_.Exception.Message) } }
    if ($metadataNames -contains 'worktree') { try { [void](ConvertTo-EngineeringTaskWorktree -Worktree ([string]$Record.Metadata.worktree)) } catch { $errors.Add($_.Exception.Message) } }

    if ($metadataNames -contains 'status') {
        $statuses = @($Project.Settings.activeStatuses) + @($Project.Settings.terminalStatuses)
        if (@($statuses | Where-Object { [string]$_ -ieq [string]$Record.Metadata.status }).Count -eq 0) { $errors.Add("Task status '$($Record.Metadata.status)' is unsupported.") }
    }

    $sectionValues = @{}
    $previousSectionIndex = -1
    foreach ($section in $script:EngineeringTaskSections) {
        $sectionValues[$section] = Get-EngineeringTaskSectionValue -Content ([string]$Record.Content) -Section $section -Errors $errors
        $sectionStartMarker = if ($section -eq 'metadata') { '<!-- engineering-memory:metadata:start' } else { "<!-- engineering-memory:$section`:start -->" }
        $sectionIndex = ([string]$Record.Content).IndexOf($sectionStartMarker, [System.StringComparison]::Ordinal)
        if ($sectionIndex -ge 0) {
            if ($sectionIndex -le $previousSectionIndex) { $errors.Add("Section '$section' is out of canonical order.") }
            $previousSectionIndex = $sectionIndex
        }
    }
    if ($null -ne $sectionValues['fixes'] -and $metadataNames -contains 'fixCount') {
        $actualFixCount = @($sectionValues['fixes'] -split "\r?\n" | Where-Object { $_ -match '^\d+\. ' }).Count
        try {
            if ([int]$Record.Metadata.fixCount -ne $actualFixCount) { $errors.Add("fixCount must equal $actualFixCount.") }
        } catch { $errors.Add("fixCount must be the numeric value $actualFixCount.") }
    }

    if ($metadataNames -contains 'relatedTaskIds') {
        if ($null -eq $Record.Metadata.relatedTaskIds -or $Record.Metadata.relatedTaskIds -isnot [System.Array]) {
            $errors.Add('relatedTaskIds must be a canonical array.')
        }
        $related = @($Record.Metadata.relatedTaskIds)
        $seen = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
        foreach ($relatedTaskId in $related) {
            try {
                $canonicalRelated = ConvertTo-EngineeringTaskId -TaskId ([string]$relatedTaskId) -Project $Project -Generated
                if ([string]$relatedTaskId -cne $canonicalRelated) { $errors.Add("Related task ID '$relatedTaskId' must be canonical uppercase.") }
                if (-not $seen.Add($canonicalRelated)) { $errors.Add("Related task ID '$canonicalRelated' is duplicated.") }
                if ($metadataNames -contains 'taskId' -and $canonicalRelated -ieq [string]$Record.Metadata.taskId) { $errors.Add("Related task ID '$canonicalRelated' cannot equal the primary task ID.") }
            } catch { $errors.Add($_.Exception.Message) }
        }
        if (-not $SkipProjectIdentityUsage) {
            try {
                $usedIdentities = Get-EngineeringTaskIdentityUsage -Project $Project -ExcludedPath ([string]$Record.Path)
                $recordIdentities = @([string]$Record.Metadata.taskId) + @($related | ForEach-Object { [string]$_ })
                foreach ($identity in $recordIdentities) {
                    if ($usedIdentities.ContainsKey($identity)) { $errors.Add("Task identity '$identity' is already used by another record.") }
                }
            } catch { $errors.Add($_.Exception.Message) }
        }
    }

    if ($metadataNames -contains 'changeRequest' -and $null -ne $Record.Metadata.changeRequest) {
        $changeRequestNames = @($Record.Metadata.changeRequest.PSObject.Properties.Name)
        foreach ($property in $script:EngineeringChangeRequestProperties) {
            if ($changeRequestNames -notcontains $property) { $errors.Add("changeRequest is missing '$property'.") }
        }
        if ($changeRequestNames -contains 'body') { $errors.Add("changeRequest must not contain a body property; its single body belongs in change-description.") }
        if ($null -eq $sectionValues['change-description']) { $errors.Add('changeRequest requires one change-description section body.') }
    }

    if ($metadataNames -contains 'status' -and $metadataNames -contains 'taskId') {
        Test-EngineeringTaskLifecyclePath -Record $Record -Project $Project -Errors $errors
    }
    return @($errors)
}

function ConvertTo-EngineeringCanonicalMetadataValue {
    param([Parameter(Mandatory = $false)][AllowNull()] $Value)

    if ($null -eq $Value) { return $null }
    if ($Value -is [System.Collections.IDictionary]) {
        $normalizedDictionary = [ordered]@{}
        foreach ($key in @($Value.Keys | ForEach-Object { [string]$_ } | Sort-Object)) {
            $normalizedDictionary[$key] = ConvertTo-EngineeringCanonicalMetadataValue -Value $Value[$key]
        }
        return [pscustomobject]$normalizedDictionary
    }
    if ($Value -is [pscustomobject]) {
        $normalizedObject = [ordered]@{}
        foreach ($property in @($Value.PSObject.Properties | Sort-Object Name)) {
            $normalizedObject[$property.Name] = ConvertTo-EngineeringCanonicalMetadataValue -Value $property.Value
        }
        return [pscustomobject]$normalizedObject
    }
    if ($Value -is [System.Collections.IEnumerable] -and $Value -isnot [string]) {
        $normalizedItems = New-Object 'System.Collections.Generic.List[object]'
        foreach ($item in $Value) { $normalizedItems.Add((ConvertTo-EngineeringCanonicalMetadataValue -Value $item)) }
        return ,$normalizedItems.ToArray()
    }
    return $Value
}

function ConvertTo-EngineeringCanonicalMetadataJson {
    param([Parameter(Mandatory = $true)] $Metadata)

    $normalized = ConvertTo-EngineeringCanonicalMetadataValue -Value $Metadata
    return $normalized | ConvertTo-Json -Depth 10 -Compress
}

function Write-EngineeringTaskRecordUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Record,
        [Parameter(Mandatory = $true)][pscustomobject] $Project
    )

    $fullPath = Assert-EngineeringTaskPhysicalContainment -Path ([string]$Record.Path) -Project $Project
    $embeddedMetadata = ConvertFrom-EngineeringTaskContent -Content ([string]$Record.Content)
    $providedMetadataJson = ConvertTo-EngineeringCanonicalMetadataJson -Metadata $Record.Metadata
    $embeddedMetadataJson = ConvertTo-EngineeringCanonicalMetadataJson -Metadata $embeddedMetadata
    if ($providedMetadataJson -cne $embeddedMetadataJson) {
        throw 'Candidate Record.Metadata must exactly match the authoritative metadata embedded in Record.Content.'
    }
    $candidateRecord = [pscustomobject]@{ Path = $fullPath; Content = [string]$Record.Content; Metadata = $embeddedMetadata }
    $errors = @(Test-EngineeringTaskRecord -Record $candidateRecord -Project $Project)
    if ($errors.Count -gt 0) { throw ($errors -join '; ') }
    Write-EngineeringTextAtomic -Path $fullPath -Content ([string]$Record.Content)
    return Read-EngineeringTaskRecord -Path $fullPath -Project $Project
}

function Get-EngineeringProjectTaskLockPath {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    return Assert-EngineeringTaskPhysicalContainment -Path (Join-EngineeringPath ([string]$Project.VaultPath) 'state\write.lock') -Project $Project
}

function Set-EngineeringControlledSection {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)][string] $Section,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Value
    )

    if ($script:EngineeringTaskSections -notcontains $Section) { throw "Unsupported controlled section '$Section'." }
    Test-EngineeringMarkerValue -Value $Value -Name "Section '$Section' value"
    $startMarker = if ($Section -eq 'metadata') { '<!-- engineering-memory:metadata:start' } else { "<!-- engineering-memory:$Section`:start -->" }
    $endMarker = if ($Section -eq 'metadata') { 'engineering-memory:metadata:end -->' } else { "<!-- engineering-memory:$Section`:end -->" }
    $startMatches = [regex]::Matches($Content, '(?m)^' + [regex]::Escape($startMarker) + '\r?$')
    $endMatches = [regex]::Matches($Content, '(?m)^' + [regex]::Escape($endMarker) + '\r?$')
    if ($startMatches.Count -ne 1 -or $endMatches.Count -ne 1) {
        throw "Section '$Section' must contain exactly one start marker and one end marker."
    }
    if ($endMatches[0].Index -le $startMatches[0].Index) { throw "Section '$Section' markers are out of order." }
    $normalizedValue = (($Value -replace "`r`n", "`n") -replace "`r", "`n")
    if ($Section -ne 'change-description') { $normalizedValue = $normalizedValue.Trim() }
    $normalizedValue = [regex]::Split($normalizedValue, "`n") -join "`r`n"
    return $Content.Substring(0, $startMatches[0].Index + $startMarker.Length) + "`r`n" + $normalizedValue + "`r`n" + $Content.Substring($endMatches[0].Index)
}

function Set-EngineeringRecordMetadataContent {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)] $Metadata
    )

    return Set-EngineeringControlledSection -Content $Content -Section metadata -Value ($Metadata | ConvertTo-Json -Depth 10)
}

function Get-EngineeringTaskFilesForLocationUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][ValidateSet('active', 'completed', 'closed')][string] $Location
    )

    $folder = Assert-EngineeringTaskPhysicalContainment -Path (Join-Path ([string]$Project.VaultPath) $Location) -Project $Project
    if (-not (Test-Path -LiteralPath $folder -PathType Container)) { return @() }
    if ($Location -eq 'active') {
        return @(
            Get-ChildItem -LiteralPath $folder -Force |
                Where-Object {
                    if (($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Task lifecycle contains a reparse point and cannot be listed safely: $($_.FullName)" }
                    -not $_.PSIsContainer -and $_.Extension -ieq '.md'
                }
        )
    }

    $files = New-Object 'System.Collections.Generic.List[System.IO.FileInfo]'
    $pendingDirectories = New-Object 'System.Collections.Generic.Stack[string]'
    $pendingDirectories.Push($folder)
    while ($pendingDirectories.Count -gt 0) {
        $currentDirectory = $pendingDirectories.Pop()
        [void](Assert-EngineeringTaskPhysicalContainment -Path $currentDirectory -Project $Project)
        foreach ($item in @(Get-ChildItem -LiteralPath $currentDirectory -Force)) {
            if (($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
                throw "Task lifecycle contains a reparse point and cannot be listed safely: $($item.FullName)"
            }
            if ($item.PSIsContainer) { $pendingDirectories.Push($item.FullName) }
            elseif ($item.Extension -ieq '.md') { $files.Add($item) }
        }
    }
    return @($files)
}

function Get-EngineeringTasksUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][ValidateSet('active', 'completed', 'closed', 'all')][string] $Location
    )

    $locations = if ($Location -eq 'all') { @('active', 'completed', 'closed') } else { @($Location) }
    $records = New-Object 'System.Collections.Generic.List[object]'
    foreach ($selectedLocation in $locations) {
        foreach ($file in @(Get-EngineeringTaskFilesForLocationUnlocked -Project $Project -Location $selectedLocation)) {
            $record = Read-EngineeringTaskRecord -Path $file.FullName -Project $Project
            $errors = @(Test-EngineeringTaskRecord -Record $record -Project $Project -SkipProjectIdentityUsage)
            if ($errors.Count -gt 0) { throw "Task record '$($record.Path)' is invalid: $($errors -join '; ')" }
            $updatedAt = [DateTimeOffset]::MinValue
            if (-not [DateTimeOffset]::TryParse([string]$record.Metadata.updatedAt, [ref]$updatedAt)) {
                throw "Task record '$($record.Path)' has invalid updatedAt metadata."
            }
            $records.Add($record)
        }
    }
    $identityUsage = Get-EngineeringTaskIdentityUsage -Project $Project -Records $records.ToArray()
    [void]$identityUsage
    return @(
        $records | Sort-Object `
            @{ Expression = { [DateTimeOffset]::Parse([string]$_.Metadata.updatedAt) }; Descending = $true }, `
            @{ Expression = { [string]$_.Metadata.taskId }; Ascending = $true }
    )
}

function Get-EngineeringTasks {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [ValidateSet('active', 'completed', 'closed', 'all')][string] $Location = 'active'
    )

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        return @(Get-EngineeringTasksUnlocked -Project $Project -Location $Location)
    }
}

function Test-EngineeringSupersededWorktreeTakeover {
    # True when a successor that adopts ChangeId may take over EvidenceWorktree:
    # it is the requested worktree and a superseded record that held the same
    # change recorded it. Any other existing worktree still blocks the claim.
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $ChangeId,
        [Parameter(Mandatory = $true)][string] $RequestedWorktree,
        [Parameter(Mandatory = $true)][string] $EvidenceWorktree
    )

    try {
        $requested = ConvertTo-EngineeringTaskWorktree -Worktree $RequestedWorktree
        $evidence = ConvertTo-EngineeringTaskWorktree -Worktree $EvidenceWorktree
    } catch {
        return $false
    }
    if ($requested -ine $evidence) { return $false }
    foreach ($record in @(Get-EngineeringTasks -Project $Project -Location closed)) {
        if ($null -eq $record -or [string]$record.Metadata.status -ine 'superseded') { continue }
        if ($null -eq $record.Metadata.changeRequest -or [string]$record.Metadata.changeRequest.id -ine $ChangeId.Trim()) { continue }
        try { $recorded = ConvertTo-EngineeringTaskWorktree -Worktree ([string]$record.Metadata.worktree) } catch { continue }
        if ($recorded -ieq $requested) { return $true }
    }
    return $false
}

function ConvertTo-EngineeringStatusDisplay {
    param([Parameter(Mandatory = $true)][string] $Status)

    return (Get-Culture).TextInfo.ToTitleCase(($Status -replace '_', ' ').ToLowerInvariant())
}

function Write-EngineeringActiveIndexUnlocked {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $records = @(Get-EngineeringTasksUnlocked -Project $Project -Location active)
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add("# Active Work $([char]0x2014) $([string]$Project.Project.displayName)")
    $lines.Add('')
    $lines.Add('> Generated by Engineering Memory. Do not edit manually.')
    $lines.Add('')
    if ($records.Count -eq 0) {
        $lines.Add('No active tasks.')
    } else {
        foreach ($record in $records) {
            $metadata = $record.Metadata
            $relatedTasks = if (@($metadata.relatedTaskIds).Count -eq 0) { 'None' } else { @($metadata.relatedTaskIds) -join ', ' }
            $changeRequest = if ($null -eq $metadata.changeRequest) {
                'Not opened'
            } else {
                "$([string]$metadata.changeRequest.provider) #$([string]$metadata.changeRequest.id) ($([string]$metadata.changeRequest.state)): $([string]$metadata.changeRequest.url)"
            }
            $lines.Add("## $([string]$metadata.taskId): $([string]$metadata.title)")
            $lines.Add('')
            $lines.Add("- Status: $(ConvertTo-EngineeringStatusDisplay -Status ([string]$metadata.status))")
            $lines.Add("- Related tasks: $relatedTasks")
            $lines.Add("- Branch: ``$([string]$metadata.branch)``")
            $lines.Add("- Worktree: ``$([string]$metadata.worktree)``")
            $lines.Add("- Change request: $changeRequest")
            $lines.Add("- Fixes recorded: $([int]$metadata.fixCount)")
            $lines.Add("- Updated: $([string]$metadata.updatedAt)")
            $lines.Add('')
        }
    }
    $content = ($lines -join "`r`n").TrimEnd() + "`r`n"
    $indexPath = Assert-EngineeringTaskPhysicalContainment -Path (Join-Path ([string]$Project.VaultPath) 'active-work.md') -Project $Project
    if (Test-Path -LiteralPath $indexPath -PathType Leaf) {
        $existing = [System.IO.File]::ReadAllText($indexPath, [System.Text.Encoding]::UTF8)
        if ($existing -ceq $content) { return }
    }
    if ($null -ne $script:EngineeringIndexWriteFailureInjector) { & $script:EngineeringIndexWriteFailureInjector }
    Write-EngineeringTextAtomic -Path $indexPath -Content $content
}

function Assert-EngineeringProjectLifecycleWritableUnlocked {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    # This runs beneath the project task lock only.  Lifecycle archival writes the
    # project mirror before the registry, so a stale resolved Project cannot create
    # or alter canonical task data once archival has won its transaction.
    Assert-EngineeringMaintenanceAvailableUnlocked -MemoryRoot ([string]$Project.MemoryRoot)
    $mirrorPath = Assert-EngineeringTaskPhysicalContainment -Path (Join-Path ([string]$Project.VaultPath) 'project.json') -Project $Project
    if (-not (Test-Path -LiteralPath $mirrorPath -PathType Leaf)) { throw (New-EngineeringLifecycleException -Message 'Project lifecycle mirror is unavailable for task mutation.') }
    try { $mirror = Get-Content -LiteralPath $mirrorPath -Raw | ConvertFrom-Json } catch { throw (New-EngineeringLifecycleException -Message 'Project lifecycle mirror is invalid for task mutation.') }
    if ([string]$mirror.companyId -ine [string]$Project.Company.companyId -or [string]$mirror.projectId -ine [string]$Project.Project.projectId -or [string]$mirror.status -ne 'active') {
        throw (New-EngineeringLifecycleException -Message 'Project is archived and cannot accept task mutations.')
    }
}

function Invoke-EngineeringActiveIndexAfterMutationUnlocked {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    for ($attempt = 1; $attempt -le 2; $attempt++) {
        try {
            Write-EngineeringActiveIndexUnlocked -Project $Project
            return
        } catch {
            if ($attempt -eq 2) { Write-Warning 'index-stale' }
        }
    }
}

function Write-EngineeringActiveIndex {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Write-EngineeringActiveIndexUnlocked -Project $Project
    }
}

function Get-EngineeringListItems {
    param(
        [Parameter(Mandatory = $true)][string] $Content,
        [Parameter(Mandatory = $true)][ValidateSet('decisions', 'fixes', 'affected', 'verification', 'progress')][string] $Section
    )

    $errors = New-Object 'System.Collections.Generic.List[string]'
    $sectionValue = Get-EngineeringTaskSectionValue -Content $Content -Section $Section -Errors $errors
    if ($errors.Count -gt 0) { throw ($errors -join '; ') }
    $items = New-Object 'System.Collections.Generic.List[string]'
    foreach ($line in @($sectionValue -split '\r?\n')) {
        if ($Section -eq 'fixes' -and $line -match '^\d+\. (?<value>.+)$') { $items.Add($Matches['value']) }
        elseif ($Section -ne 'fixes' -and $line -match '^- (?<value>.+)$') {
            $candidate = [string]$Matches['value']
            $isPlaceholder = ($Section -in @('decisions', 'affected') -and $candidate -ceq 'None recorded.') -or ($Section -eq 'verification' -and $candidate -ceq 'None performed yet.')
            if (-not $isPlaceholder) { $items.Add($candidate) }
        }
    }
    return @($items)
}

function Add-EngineeringTaskItemToRecord {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Record,
        [Parameter(Mandatory = $true)][ValidateSet('decisions', 'fixes', 'affected', 'verification', 'progress')][string] $Section,
        [Parameter(Mandatory = $true)][string] $Value,
        [Parameter(Mandatory = $true)][string] $Timestamp
    )

    $items = New-Object 'System.Collections.Generic.List[string]'
    foreach ($item in @(Get-EngineeringListItems -Content ([string]$Record.Content) -Section $Section)) { $items.Add([string]$item) }
    $isDuplicate = if ($Section -eq 'progress') {
        $separator = " $([char]0x2014) "
        @($items | Where-Object {
            $existingValue = [string]$_
            $separatorIndex = $existingValue.IndexOf($separator, [System.StringComparison]::Ordinal)
            if ($separatorIndex -gt 0) {
                $timestampPrefix = $existingValue.Substring(0, $separatorIndex)
                $parsedTimestamp = [DateTimeOffset]::MinValue
                if ([DateTimeOffset]::TryParse($timestampPrefix, [ref]$parsedTimestamp)) {
                    $existingValue = $existingValue.Substring($separatorIndex + $separator.Length)
                }
            }
            $existingValue -ceq $Value
        }).Count -gt 0
    } else {
        @($items | Where-Object { [string]$_ -ceq $Value }).Count -gt 0
    }
    if ($isDuplicate) { return $null }
    $storedValue = if ($Section -eq 'progress') { "$Timestamp $([char]0x2014) $Value" } else { $Value }
    $items.Add($storedValue)
    $rendered = New-Object 'System.Collections.Generic.List[string]'
    for ($index = 0; $index -lt $items.Count; $index++) {
        if ($Section -eq 'fixes') { $rendered.Add("$($index + 1). $($items[$index])") }
        else { $rendered.Add("- $($items[$index])") }
    }
    $metadata = Copy-EngineeringTaskMetadata -Metadata $Record.Metadata
    $metadata.updatedAt = $Timestamp
    if ($Section -eq 'fixes') { $metadata.fixCount = $items.Count }
    $content = Set-EngineeringControlledSection -Content ([string]$Record.Content) -Section $Section -Value ($rendered -join "`r`n")
    $content = Set-EngineeringRecordMetadataContent -Content $content -Metadata $metadata
    return [pscustomobject]@{ Path = $Record.Path; Content = $content; Metadata = $metadata }
}

function Repair-EngineeringInterruptedTaskMovesUnlocked {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $plannedMoves = New-Object 'System.Collections.Generic.List[object]'
    $plannedDestinations = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($file in @(Get-EngineeringTaskFilesForLocationUnlocked -Project $Project -Location active)) {
        $record = Read-EngineeringTaskRecord -Path $file.FullName -Project $Project
        $status = [string]$record.Metadata.status
        if (@($Project.Settings.terminalStatuses | Where-Object { [string]$_ -ieq $status }).Count -eq 0) { continue }
        $errors = @(Test-EngineeringTaskRecord -Record $record -Project $Project -SkipProjectIdentityUsage)
        $expectedError = "Terminal status '$status' must live under $(if ($status -ieq 'completed') { 'completed' } else { 'closed' })/<YEAR>."
        if ($errors.Count -ne 1 -or [string]$errors[0] -cne $expectedError) {
            throw "Interrupted terminal task '$($record.Path)' is not safely repairable: $($errors -join '; ')"
        }
        $completedAt = [DateTimeOffset]::MinValue
        if (-not [DateTimeOffset]::TryParse([string]$record.Metadata.completedAt, [ref]$completedAt)) {
            throw "Interrupted terminal task '$($record.Path)' has invalid completedAt metadata."
        }
        $lifecycle = if ($status -ieq 'completed') { 'completed' } else { 'closed' }
        $destination = Get-EngineeringTaskPath -Project $Project -Lifecycle $lifecycle -TaskId ([string]$record.Metadata.taskId) -Year $completedAt.ToString('yyyy')
        $candidate = [pscustomobject]@{ Path = $destination; Content = $record.Content; Metadata = $record.Metadata }
        $candidateErrors = @(Test-EngineeringTaskRecord -Record $candidate -Project $Project -SkipProjectIdentityUsage)
        if ($candidateErrors.Count -gt 0) { throw "Interrupted terminal task '$($record.Path)' is not safely repairable: $($candidateErrors -join '; ')" }
        if (Test-Path -LiteralPath $destination) { throw "Interrupted terminal task destination already exists: $destination" }
        if (-not $plannedDestinations.Add($destination)) { throw "Interrupted terminal tasks resolve to the same destination: $destination" }
        if ([System.IO.Path]::GetPathRoot($record.Path) -ine [System.IO.Path]::GetPathRoot($destination)) { throw 'Interrupted task repair requires a same-volume move.' }
        $plannedMoves.Add([pscustomobject]@{
            Source = [string]$record.Path
            Destination = $destination
            DestinationDirectory = Split-Path -Parent $destination
        })
    }

    $appliedMoves = New-Object 'System.Collections.Generic.List[object]'
    $createdDirectories = New-Object 'System.Collections.Generic.List[string]'
    try {
        foreach ($move in $plannedMoves) {
            if (-not (Test-Path -LiteralPath $move.DestinationDirectory -PathType Container)) {
                New-Item -ItemType Directory -Path $move.DestinationDirectory -Force | Out-Null
                $createdDirectories.Add([string]$move.DestinationDirectory)
            }
            if ($null -ne $script:EngineeringRepairMoveFailureInjector) { & $script:EngineeringRepairMoveFailureInjector }
            [System.IO.File]::Move([string]$move.Source, [string]$move.Destination)
            $appliedMoves.Add($move)
        }
    } catch {
        $applyError = $_
        $rollbackErrors = New-Object 'System.Collections.Generic.List[string]'
        for ($index = $appliedMoves.Count - 1; $index -ge 0; $index--) {
            $move = $appliedMoves[$index]
            try {
                if (-not (Test-Path -LiteralPath $move.Destination -PathType Leaf)) { throw "Moved destination is missing: $($move.Destination)" }
                if (Test-Path -LiteralPath $move.Source) { throw "Original source was recreated during rollback: $($move.Source)" }
                [System.IO.File]::Move([string]$move.Destination, [string]$move.Source)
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
            throw "Interrupted task repair failed: $($applyError.Exception.Message) Rollback also failed: $($rollbackErrors -join '; ')"
        }
        throw $applyError
    }
}

function Set-EngineeringTaskSection {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][ValidateSet('summary', 'problem', 'root-cause', 'change-description')][string] $Section,
        [Parameter(Mandatory = $true)][string] $Value
    )

    if ([string]::IsNullOrWhiteSpace($Value)) { throw "Section '$Section' value is required." }
    Test-EngineeringMarkerValue -Value $Value -Name "Section '$Section' value"
    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Repair-EngineeringInterruptedTaskMovesUnlocked -Project $Project
        $path = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Active task '$canonicalTaskId' was not found." }
        $record = Read-EngineeringTaskRecord -Path $path -Project $Project
        $timestamp = Get-EngineeringTimestamp
        $metadata = Copy-EngineeringTaskMetadata -Metadata $record.Metadata
        $metadata.updatedAt = $timestamp
        $content = Set-EngineeringControlledSection -Content $record.Content -Section $Section -Value $Value
        $content = Set-EngineeringRecordMetadataContent -Content $content -Metadata $metadata
        $updated = Write-EngineeringTaskRecordUnlocked -Record ([pscustomobject]@{ Path = $path; Content = $content; Metadata = $metadata }) -Project $Project
        Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
        return $updated
    }
}

function Add-EngineeringTaskItem {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][ValidateSet('decisions', 'fixes', 'affected', 'verification', 'progress')][string] $Section,
        [Parameter(Mandatory = $true)][string] $Value
    )

    if ([string]::IsNullOrWhiteSpace($Value)) { throw "Section '$Section' item is required." }
    if ($Value.IndexOf("`r", [System.StringComparison]::Ordinal) -ge 0 -or $Value.IndexOf("`n", [System.StringComparison]::Ordinal) -ge 0) {
        throw "Section '$Section' items must be single-line values."
    }
    $normalizedValue = $Value.Trim()
    Test-EngineeringMarkerValue -Value $normalizedValue -Name "Section '$Section' item"
    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Repair-EngineeringInterruptedTaskMovesUnlocked -Project $Project
        $path = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Active task '$canonicalTaskId' was not found." }
        $record = Read-EngineeringTaskRecord -Path $path -Project $Project
        $candidate = Add-EngineeringTaskItemToRecord -Record $record -Section $Section -Value $normalizedValue -Timestamp (Get-EngineeringTimestamp)
        if ($null -eq $candidate) { return $record }
        $updated = Write-EngineeringTaskRecordUnlocked -Record $candidate -Project $Project
        Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
        return $updated
    }
}

function New-EngineeringTaskClaim {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $TaskId,
        [Parameter(Mandatory = $true)][string] $Title,
        [Parameter(Mandatory = $true)][string] $Branch,
        [Parameter(Mandatory = $true)][string] $Worktree,
        [string[]] $RelatedTaskIds = @(),
        [string] $OverlapDecision = $null,
        [pscustomobject] $AdoptedChangeRequest = $null
    )

    if ([string]::IsNullOrWhiteSpace($Title)) { throw 'Task title is required.' }
    Test-EngineeringMarkerValue -Value $Title -Name 'Task title'
    if ($null -ne $OverlapDecision) { Test-EngineeringMarkerValue -Value $OverlapDecision -Name 'OverlapDecision' }
    $canonicalTaskId = if ([string]::IsNullOrWhiteSpace($TaskId)) { New-EngineeringGeneratedTaskId -Project $Project } else { ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project }
    $canonicalBranch = ConvertTo-EngineeringTaskBranch -Branch $Branch
    $canonicalWorktree = ConvertTo-EngineeringTaskWorktree -Worktree $Worktree
    $adoptedChange = $null
    if ($null -ne $AdoptedChangeRequest) {
        $adoptedChange = ConvertTo-EngineeringStoredChangeRequest -ChangeRequest $AdoptedChangeRequest -Project $Project
        if ([string]$adoptedChange.Metadata.state -notin @('draft', 'open')) {
            throw 'Only an open or draft change request can be adopted into a new task claim.'
        }
        if ([string]$adoptedChange.Metadata.sourceBranch -cne $canonicalBranch) {
            throw "The adopted change source branch '$([string]$adoptedChange.Metadata.sourceBranch)' does not equal claim branch '$canonicalBranch'."
        }
    }
    $canonicalRelated = New-Object 'System.Collections.Generic.List[string]'
    $relatedSet = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($relatedTaskId in @($RelatedTaskIds)) {
        $relatedCanonical = ConvertTo-EngineeringTaskId -TaskId ([string]$relatedTaskId) -Project $Project
        if ($relatedCanonical -ieq $canonicalTaskId) { throw "Related task ID '$relatedCanonical' cannot equal the primary task ID." }
        if (-not $relatedSet.Add($relatedCanonical)) { throw "Related task ID '$relatedCanonical' is duplicated." }
        $canonicalRelated.Add($relatedCanonical)
    }

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Repair-EngineeringInterruptedTaskMovesUnlocked -Project $Project
        $existingRecords = @(Get-EngineeringValidatedTaskRecords -Project $Project)
        $usedIdentities = Get-EngineeringTaskIdentityUsage -Project $Project -Records $existingRecords
        foreach ($identity in @($canonicalTaskId) + @($canonicalRelated)) {
            if ($usedIdentities.ContainsKey($identity)) { throw (New-EngineeringTaskClaimConflictException -Message "Task identity '$identity' is already used by another record.") }
        }
        foreach ($activeRecord in @($existingRecords | Where-Object {
            $recordStatus = [string]$_.Metadata.status
            @($Project.Settings.activeStatuses | Where-Object { [string]$_ -ieq $recordStatus }).Count -gt 0
        })) {
            if ([string]$activeRecord.Metadata.branch -ieq $canonicalBranch) { throw (New-EngineeringTaskClaimConflictException -Message "Active branch '$canonicalBranch' is already claimed.") }
            $activeWorktree = ConvertTo-EngineeringTaskWorktree -Worktree ([string]$activeRecord.Metadata.worktree)
            if ($activeWorktree -ieq $canonicalWorktree) { throw (New-EngineeringTaskClaimConflictException -Message "Active worktree '$canonicalWorktree' is already claimed.") }
        }
        if ($null -ne $adoptedChange) {
            foreach ($existingRecord in $existingRecords) {
                if ($null -ne $existingRecord.Metadata.changeRequest -and [string]$existingRecord.Metadata.changeRequest.id -ieq [string]$adoptedChange.Metadata.id -and
                    [string]$existingRecord.Metadata.status -ine 'superseded') {
                    throw (New-EngineeringTaskClaimConflictException -Message "Change request '$([string]$adoptedChange.Metadata.id)' is already bound to task '$([string]$existingRecord.Metadata.taskId)'.")
                }
            }
        }

        $timestamp = Get-EngineeringTimestamp
        $metadata = [ordered]@{
            schemaVersion = 1
            companyId = [string]$Project.Company.companyId
            projectId = [string]$Project.Project.projectId
            taskId = $canonicalTaskId
            title = $Title.Trim()
            status = if ($null -eq $adoptedChange) { 'in_progress' } else { 'change_open' }
            repositoryKey = [string]$Project.Project.repositoryKey
            branch = $canonicalBranch
            worktree = $canonicalWorktree
            claimId = [guid]::NewGuid().ToString()
            startedAt = $timestamp
            updatedAt = $timestamp
            completedAt = $null
            fixCount = 0
            relatedTaskIds = @($canonicalRelated)
            overlapDecision = $OverlapDecision
            changeRequest = if ($null -eq $adoptedChange) { $null } else { $adoptedChange.Metadata }
        }
        $templatePath = Join-EngineeringPath (Split-Path -Parent $PSScriptRoot) 'templates\task.md'
        $template = [System.IO.File]::ReadAllText($templatePath, [System.Text.Encoding]::UTF8)
        $metadataJson = $metadata | ConvertTo-Json -Depth 10
        $normalizedTitle = $Title.Trim()
        $tokenEvaluator = [System.Text.RegularExpressions.MatchEvaluator]{
            param($match)
            switch ($match.Value) {
                '{{METADATA_JSON}}' { return $metadataJson }
                '{{TASK_ID}}' { return $canonicalTaskId }
                '{{TITLE}}' { return $normalizedTitle }
                '{{STARTED_AT}}' { return $timestamp }
                default { throw "Unknown task template token '$($match.Value)'." }
            }
        }
        $content = [regex]::Replace($template, '\{\{(?:METADATA_JSON|TASK_ID|TITLE|STARTED_AT)\}\}', $tokenEvaluator)
        $content = (($content -replace "`r`n", "`n") -replace "`r", "`n")
        $content = [regex]::Split($content, "`n") -join "`r`n"
        if ($null -ne $adoptedChange) {
            $content = Set-EngineeringControlledSection -Content $content -Section change-description -Value ([string]$adoptedChange.Body)
        }
        $path = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId
        if (Test-Path -LiteralPath $path) { throw (New-EngineeringTaskClaimConflictException -Message "Canonical task record already exists: $path") }
        $record = [pscustomobject]@{
            Path = $path
            Content = $content
            Metadata = ConvertFrom-EngineeringTaskContent -Content $content
        }
        $created = Write-EngineeringTaskRecordUnlocked -Record $record -Project $Project
        Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
        return $created
    }
}

function Resume-EngineeringTask {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [bool] $AllowRebind = $false,
        [string] $RebindReason = $null,
        [scriptblock] $CommandInvoker = $null
    )

    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    if ($AllowRebind -and [string]::IsNullOrWhiteSpace($RebindReason)) { throw 'RebindReason is required when AllowRebind is enabled.' }
    if ($null -ne $RebindReason) { Test-EngineeringMarkerValue -Value $RebindReason -Name 'RebindReason' }
    $remoteName = if ($Project.Project.PSObject.Properties.Name -contains 'remoteName' -and -not [string]::IsNullOrWhiteSpace([string]$Project.Project.remoteName)) { [string]$Project.Project.remoteName } else { 'origin' }
    $context = Get-GitRepositoryContext -RepositoryPath $RepositoryPath -RemoteName $remoteName -CommandInvoker $CommandInvoker
    if ([string]$context.RepositoryKey -cne [string]$Project.Project.repositoryKey) { throw 'The current repository does not match the resolved engineering-memory project.' }
    $currentBranch = ConvertTo-EngineeringTaskBranch -Branch ([string]$context.CurrentBranch)
    $currentWorktree = ConvertTo-EngineeringTaskWorktree -Worktree ([string]$context.CurrentWorktree)

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Repair-EngineeringInterruptedTaskMovesUnlocked -Project $Project
        $path = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            $terminal = @(Get-EngineeringTasksUnlocked -Project $Project -Location all | Where-Object { [string]$_.Metadata.taskId -ieq $canonicalTaskId -and [string]$_.Metadata.status -in @($Project.Settings.terminalStatuses) })
            if ($terminal.Count -gt 0) { return $terminal[0] }
            throw "Active task '$canonicalTaskId' was not found."
        }
        $record = Read-EngineeringTaskRecord -Path $path -Project $Project
        $recordedBranch = [string]$record.Metadata.branch
        $recordedWorktree = ConvertTo-EngineeringTaskWorktree -Worktree ([string]$record.Metadata.worktree)
        $sameBranch = $recordedBranch -ieq $currentBranch
        $sameWorktree = $recordedWorktree -ieq $currentWorktree
        $contextWorktrees = @($context.Worktrees | ForEach-Object { $_ })
        $recordedWorktreePresent = @($contextWorktrees | Where-Object { (ConvertTo-EngineeringTaskWorktree -Worktree ([string]$_.Worktree)) -ieq $recordedWorktree }).Count -gt 0
        if ($sameBranch -and $sameWorktree) {
            $candidate = Add-EngineeringTaskItemToRecord -Record $record -Section progress -Value 'Task resumed.' -Timestamp (Get-EngineeringTimestamp)
            if ($null -eq $candidate) { return $record }
            $updated = Write-EngineeringTaskRecordUnlocked -Record $candidate -Project $Project
            Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
            return $updated
        }
        if ($recordedWorktreePresent) { throw "Task '$canonicalTaskId' remains bound to active worktree '$recordedWorktree'." }
        if (-not $AllowRebind -or [string]::IsNullOrWhiteSpace($RebindReason)) { throw "Task '$canonicalTaskId' requires explicit rebind approval and a reason." }
        if (-not $sameBranch) {
            $oldBranchPresent = @($contextWorktrees | Where-Object { $null -ne $_.Branch -and [string]$_.Branch -ieq $recordedBranch }).Count -gt 0
            if ($oldBranchPresent) { throw "Recorded branch '$recordedBranch' is still checked out in another worktree." }
        }
        $timestamp = Get-EngineeringTimestamp
        $metadata = Copy-EngineeringTaskMetadata -Metadata $record.Metadata
        $metadata.branch = $currentBranch
        $metadata.worktree = $currentWorktree
        $metadata.updatedAt = $timestamp
        $content = Set-EngineeringRecordMetadataContent -Content $record.Content -Metadata $metadata
        $withMetadata = [pscustomobject]@{ Path = $record.Path; Content = $content; Metadata = $metadata }
        $candidate = Add-EngineeringTaskItemToRecord -Record $withMetadata -Section progress -Value ("Task rebound: " + $RebindReason.Trim()) -Timestamp $timestamp
        $updated = Write-EngineeringTaskRecordUnlocked -Record $candidate -Project $Project
        Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project
        return $updated
    }
}

function Close-EngineeringTaskUnlocked {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][ValidateSet('completed', 'cancelled', 'superseded')][string] $Outcome,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Reason,
        [AllowNull()][string] $CompletedAtTimestamp = $null,
        [pscustomobject] $Record = $null,
        [switch] $SkipIndex
    )

    $canonicalTaskId = ConvertTo-EngineeringTaskId -TaskId $TaskId -Project $Project -Generated
    $activePath = Get-EngineeringTaskPath -Project $Project -Lifecycle active -TaskId $canonicalTaskId
    if ($null -eq $Record) {
        if (-not (Test-Path -LiteralPath $activePath -PathType Leaf)) {
            $existing = @(Get-EngineeringTasksUnlocked -Project $Project -Location all | Where-Object { [string]$_.Metadata.taskId -ieq $canonicalTaskId })
            if ($existing.Count -eq 1 -and [string]$existing[0].Metadata.status -ieq $Outcome) { return $existing[0] }
            if ($existing.Count -gt 0) { throw "Task '$canonicalTaskId' is already stored with outcome '$([string]$existing[0].Metadata.status)'." }
            throw "Active task '$canonicalTaskId' was not found."
        }
        $Record = Read-EngineeringTaskRecord -Path $activePath -Project $Project
    } else {
        if ([string]$Record.Metadata.taskId -cne $canonicalTaskId -or [string]$Record.Path -ine $activePath) {
            throw "The supplied task record does not match active task '$canonicalTaskId'."
        }
    }
    $isMerged = $null -ne $Record.Metadata.changeRequest -and [string]$Record.Metadata.changeRequest.state -ieq 'merged'
    if (-not $isMerged -and [string]::IsNullOrWhiteSpace($Reason)) { throw 'A reason is required when closing a task that is not merged.' }
    if ([string]::IsNullOrWhiteSpace($CompletedAtTimestamp)) {
        $completion = [DateTimeOffset]::Now
        $completionTimestamp = $completion.ToString('o')
    } else {
        $completion = [DateTimeOffset]::MinValue
        if (-not [DateTimeOffset]::TryParse($CompletedAtTimestamp, [ref]$completion)) { throw 'CompletedAt is not a valid timestamp.' }
        $completionTimestamp = $CompletedAtTimestamp
    }
    $metadata = Copy-EngineeringTaskMetadata -Metadata $Record.Metadata
    $metadata.status = $Outcome
    $metadata.completedAt = $completionTimestamp
    $metadata.updatedAt = $completionTimestamp
    $content = Set-EngineeringRecordMetadataContent -Content $Record.Content -Metadata $metadata
    $terminalRecord = [pscustomobject]@{ Path = $Record.Path; Content = $content; Metadata = $metadata }
    if (-not [string]::IsNullOrWhiteSpace($Reason)) {
        $terminalRecord = Add-EngineeringTaskItemToRecord -Record $terminalRecord -Section progress -Value ("Task closed as $Outcome`: " + $Reason.Trim()) -Timestamp $completionTimestamp
    }
    $lifecycle = if ($Outcome -eq 'completed') { 'completed' } else { 'closed' }
    $destination = Get-EngineeringTaskPath -Project $Project -Lifecycle $lifecycle -TaskId $canonicalTaskId -Year $completion.ToString('yyyy')
    if (Test-Path -LiteralPath $destination) { throw "Terminal task destination already exists: $destination" }
    if ([System.IO.Path]::GetPathRoot($activePath) -ine [System.IO.Path]::GetPathRoot($destination)) { throw 'Terminal task archival requires a same-volume move.' }
    $candidate = [pscustomobject]@{ Path = $destination; Content = $terminalRecord.Content; Metadata = $terminalRecord.Metadata }
    $errors = @(Test-EngineeringTaskRecord -Record $candidate -Project $Project -SkipProjectIdentityUsage)
    if ($errors.Count -gt 0) { throw "Terminal task record is invalid: $($errors -join '; ')" }
    $destinationDirectory = Split-Path -Parent $destination
    if (-not (Test-Path -LiteralPath $destinationDirectory -PathType Container)) { New-Item -ItemType Directory -Path $destinationDirectory -Force | Out-Null }
    $originalContent = $Record.Content
    Write-EngineeringTextAtomic -Path $activePath -Content ([string]$terminalRecord.Content)
    try {
        if ($null -ne $script:EngineeringTaskMoveFailureInjector) { & $script:EngineeringTaskMoveFailureInjector }
        [System.IO.File]::Move($activePath, $destination)
    } catch {
        $moveError = $_
        Write-EngineeringTextAtomic -Path $activePath -Content $originalContent
        throw $moveError
    }
    $archived = Read-EngineeringTaskRecord -Path $destination -Project $Project
    if (-not $SkipIndex) { Invoke-EngineeringActiveIndexAfterMutationUnlocked -Project $Project }
    return $archived
}

function Close-EngineeringTask {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [Parameter(Mandatory = $true)][string] $TaskId,
        [Parameter(Mandatory = $true)][ValidateSet('completed', 'cancelled', 'superseded')][string] $Outcome,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $Reason,
        [Nullable[DateTimeOffset]] $CompletedAt = $null
    )

    if ($null -ne $Reason) { Test-EngineeringMarkerValue -Value $Reason -Name 'Close reason' }
    $completedAtTimestamp = if ($null -eq $CompletedAt) { $null } else { ([DateTimeOffset]$CompletedAt).ToString('o') }
    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringProjectLifecycleWritableUnlocked -Project $Project
        Repair-EngineeringInterruptedTaskMovesUnlocked -Project $Project
        return Close-EngineeringTaskUnlocked -Project $Project -TaskId $TaskId -Outcome $Outcome -Reason $Reason -CompletedAtTimestamp $completedAtTimestamp
    }
}
