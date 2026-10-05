Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$script:EngineeringMaintenanceMarkerFailureInjector = $null

# The engine runs on Windows PowerShell and on PowerShell 7 inside WSL. Relative paths in the code are
# written with backslashes; Join-EngineeringPath converts them to the platform separator.
function Join-EngineeringPath {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string] $ChildPath
    )

    return Join-Path $Path ($ChildPath -replace '[\\/]', [string][System.IO.Path]::DirectorySeparatorChar)
}

function Get-EngineeringHomeDirectory {
    if (-not [string]::IsNullOrWhiteSpace($env:USERPROFILE)) { return $env:USERPROFILE }
    return $HOME
}

# Records written on Windows store WSL worktrees as \\wsl.localhost\<distro>\... or \\wsl$\<distro>\...
# and Windows drives as C:\...; on Linux those map to /... and /mnt/c/... so old and new records compare.
function ConvertTo-EngineeringPlatformPath {
    param([AllowNull()][string] $Path)

    if ([string]::IsNullOrWhiteSpace($Path) -or [System.IO.Path]::DirectorySeparatorChar -ne '/') { return $Path }
    $value = $Path.Trim()
    if ($value -match '^\\\\(?:wsl\.localhost|wsl\$)\\[^\\]+(?<rest>\\.*)?$') {
        $rest = ([string]$Matches['rest']) -replace '\\', '/'
        if ([string]::IsNullOrEmpty($rest)) { return '/' }
        return $rest
    }
    if ($value -match '^(?<drive>[A-Za-z]):[\\/](?<rest>.*)$') {
        return '/mnt/' + ([string]$Matches['drive']).ToLowerInvariant() + '/' + (([string]$Matches['rest']) -replace '\\', '/')
    }
    return $value
}

function Get-EngineeringMemoryRoot {
    [CmdletBinding()]
    param([string] $OverrideRoot)

    $candidate = $OverrideRoot
    if ([string]::IsNullOrWhiteSpace($candidate)) {
        $candidate = $env:ENGINEERING_MEMORY_ROOT
    }
    if ([string]::IsNullOrWhiteSpace($candidate)) {
        $candidate = Join-Path (Get-EngineeringHomeDirectory) '.engineering-memory'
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

function New-EngineeringMaintenanceException {
    param([Parameter(Mandatory = $true)][string] $Message)

    $exception = New-Object System.InvalidOperationException($Message)
    $exception.Data['ExitCategory'] = 5
    return $exception
}

function Get-EngineeringMaintenanceMarkerPath {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot)

    return (Join-EngineeringPath ([IO.Path]::GetFullPath($MemoryRoot)) 'state\maintenance.json')
}

function Get-EngineeringMaintenanceMarkerUnlocked {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot)

    $path = Get-EngineeringMaintenanceMarkerPath -MemoryRoot $MemoryRoot
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw (New-EngineeringMaintenanceException -Message 'Engineering-memory maintenance marker is not a regular file.') }
    try {
        $marker = [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8) | ConvertFrom-Json
    } catch {
        throw (New-EngineeringMaintenanceException -Message "Engineering-memory maintenance marker is invalid: $($_.Exception.Message)")
    }
    foreach ($property in @('schemaVersion','ownerId','operation','createdAt')) {
        if ($marker.PSObject.Properties.Name -notcontains $property) { throw (New-EngineeringMaintenanceException -Message "Engineering-memory maintenance marker is missing '$property'.") }
    }
    if ([int]$marker.schemaVersion -ne 1 -or [string]::IsNullOrWhiteSpace([string]$marker.ownerId) -or [string]$marker.operation -cne 'migration') {
        throw (New-EngineeringMaintenanceException -Message 'Engineering-memory maintenance marker metadata is invalid.')
    }
    $timestamp = [DateTimeOffset]::MinValue
    if (-not [DateTimeOffset]::TryParse([string]$marker.createdAt, [ref]$timestamp)) { throw (New-EngineeringMaintenanceException -Message 'Engineering-memory maintenance marker timestamp is invalid.') }
    return [pscustomobject]@{ Path = $path; Metadata = $marker }
}

function Assert-EngineeringMaintenanceAvailableUnlocked {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot)

    $marker = Get-EngineeringMaintenanceMarkerUnlocked -MemoryRoot $MemoryRoot
    if ($null -ne $marker) { throw (New-EngineeringMaintenanceException -Message "Engineering-memory maintenance is active under owner '$([string]$marker.Metadata.ownerId)'; mutations are temporarily unavailable.") }
}

function Assert-EngineeringMaintenanceOwnerUnlocked {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $OwnerId
    )

    $marker = Get-EngineeringMaintenanceMarkerUnlocked -MemoryRoot $MemoryRoot
    if ($null -eq $marker -or [string]$marker.Metadata.ownerId -cne $OwnerId) { throw (New-EngineeringMaintenanceException -Message 'Engineering-memory maintenance ownership changed unexpectedly.') }
    return $marker
}

function New-EngineeringMaintenanceMarker {
    param([Parameter(Mandatory = $true)][string] $MemoryRoot)

    $path = Get-EngineeringMaintenanceMarkerPath -MemoryRoot $MemoryRoot
    $parent = Split-Path -Parent $path
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    $ownerId = [guid]::NewGuid().ToString('N')
    $metadata = [pscustomobject][ordered]@{ schemaVersion = 1; ownerId = $ownerId; operation = 'migration'; createdAt = (Get-EngineeringTimestamp) }
    $bytes = (New-Object Text.UTF8Encoding($false)).GetBytes(($metadata | ConvertTo-Json -Depth 4))
    $stream = $null
    $created = $false
    $ownedLength = [long]0
    $primaryFailure = $null
    $cleanupFailures = New-Object Collections.Generic.List[string]
    try {
        try {
            $stream = New-Object IO.FileStream($path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
            $created = $true
        } catch [IO.IOException] {
            throw (New-EngineeringMaintenanceException -Message 'Engineering-memory maintenance is already active; marker ownership was not acquired.')
        }
        if ($null -ne $script:EngineeringMaintenanceMarkerFailureInjector) { & $script:EngineeringMaintenanceMarkerFailureInjector 'write' }
        $stream.Write($bytes, 0, $bytes.Length)
        # A successful FileStream.Write writes the requested marker payload in full.
        # Retain that ownership proof before Flush/Dispose can make the stream unreadable.
        $ownedLength = [long]$bytes.LongLength
        if ($null -ne $script:EngineeringMaintenanceMarkerFailureInjector) { & $script:EngineeringMaintenanceMarkerFailureInjector 'flush' }
        $stream.Flush()
        $ownedLength = [long]$bytes.LongLength
        if ($null -ne $script:EngineeringMaintenanceMarkerFailureInjector) { & $script:EngineeringMaintenanceMarkerFailureInjector 'close' }
        $stream.Dispose()
        $stream = $null
    } catch {
        $primaryFailure = $_
        if ($created -and $ownedLength -eq 0 -and $null -ne $stream) {
            try { $ownedLength = [long]$stream.Position } catch { $cleanupFailures.Add("Marker stream position could not be read: $($_.Exception.Message)") }
        }
    } finally {
        if ($null -ne $stream) {
            try { $stream.Dispose() } catch { $cleanupFailures.Add("Marker stream cleanup failed: $($_.Exception.Message)") }
        }
        if ($null -ne $primaryFailure -and $created) {
            try {
                if ($null -ne $script:EngineeringMaintenanceMarkerFailureInjector) { & $script:EngineeringMaintenanceMarkerFailureInjector 'cleanup' }
                if (Test-Path -LiteralPath $path) {
                    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'The owned marker path changed to a non-file object.' }
                    $publishedBytes = [IO.File]::ReadAllBytes($path)
                    if ($publishedBytes.LongLength -ne $ownedLength -or $ownedLength -gt $bytes.LongLength) { throw 'The owned marker bytes changed before compensation.' }
                    for ($index = 0; $index -lt $publishedBytes.Length; $index++) {
                        if ($publishedBytes[$index] -ne $bytes[$index]) { throw 'The owned marker bytes changed before compensation.' }
                    }
                    [IO.File]::Delete($path)
                    if (Test-Path -LiteralPath $path) { throw 'The owned marker could not be deleted.' }
                }
            } catch { $cleanupFailures.Add($_.Exception.Message) }
        }
    }
    if ($null -ne $primaryFailure) {
        if (-not $created -and $primaryFailure.Exception.Data['ExitCategory'] -eq 5) { throw $primaryFailure }
        $message = "Engineering-memory maintenance marker could not be published: $($primaryFailure.Exception.Message)"
        if ($cleanupFailures.Count -gt 0) { $message += " Marker compensation also failed: $($cleanupFailures -join '; ')" }
        throw (New-EngineeringMaintenanceException -Message $message)
    }
    return [pscustomobject]@{ Path = $path; OwnerId = $ownerId; Metadata = $metadata }
}

function Remove-EngineeringMaintenanceMarker {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][string] $OwnerId
    )

    $marker = Assert-EngineeringMaintenanceOwnerUnlocked -MemoryRoot $MemoryRoot -OwnerId $OwnerId
    [IO.File]::Delete([string]$marker.Path)
    if (Test-Path -LiteralPath ([string]$marker.Path)) { throw (New-EngineeringMaintenanceException -Message 'Engineering-memory maintenance marker cleanup did not remove the owned marker.') }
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
    $backup = Join-Path $parent ('.' + [System.IO.Path]::GetFileName($fullPath) + '.' + [guid]::NewGuid().ToString('N') + '.bak')
    $encoding = New-Object System.Text.UTF8Encoding($false)
    try {
        [System.IO.File]::WriteAllText($temporary, $Content, $encoding)
        if (Test-Path -LiteralPath $fullPath -PathType Leaf) {
            [System.IO.File]::Replace($temporary, $fullPath, $backup)
        } else {
            [System.IO.File]::Move($temporary, $fullPath)
        }
    } finally {
        if (Test-Path -LiteralPath $temporary) {
            Remove-Item -LiteralPath $temporary -Force
        }
        if (Test-Path -LiteralPath $backup) {
            Remove-Item -LiteralPath $backup -Force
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
