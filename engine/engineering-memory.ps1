[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('init','register-company','register-project','resolve-project','ignore-repository','doctor','inventory','check','claim','start','goals','goals-review','resume','set','append','set-change','reconcile','refresh-change','close','commit','list','rebuild-index','propose-learning','approve-learning','archive-project','offboard-company','migrate','install-instructions','artifact-init','artifact-import','artifact-list','artifact-link','artifact-classify','artifact-verify','artifact-review-downloads','artifact-rebuild','artifact-preview','artifact-approve','artifact-export')]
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
    [string[]] $Values,
    [string] $ChangeId,
    [string[]] $RelatedTaskIds,
    [switch] $AllowPotentialOverlap,
    [string] $OverlapDecision,
    [switch] $SkipProvider,
    [string] $Goal,
    [switch] $NoResultLine,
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
    [switch] $AllowTestRoot,
    [string] $ArchiveRoot,
    [string] $SourcePath,
    [string] $ArtifactId,
    [ValidateSet('plan','rules')]
    [string] $ArtifactCategory,
    [ValidateSet('unknown','safe','sensitive')]
    [string] $Sensitivity,
    [string] $ApprovalHash
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$script:CliWarnings = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::Ordinal)
$script:CliResultFields = [ordered]@{}

function New-EngineeringCliException {
    param(
        [Parameter(Mandatory = $true)][string] $Message,
        [Parameter(Mandatory = $true)][int] $Category,
        [Parameter(Mandatory = $true)][string] $Reason
    )

    $exception = New-Object InvalidOperationException($Message)
    $exception.Data['ExitCategory'] = $Category
    $exception.Data['Reason'] = $Reason
    return $exception
}

function Add-EngineeringCliWarning {
    param([AllowNull()][string] $Warning)

    if ([string]::IsNullOrWhiteSpace($Warning)) { return }
    foreach ($value in @($Warning -split ',')) {
        $trimmed = $value.Trim()
        if ($trimmed -in @('index-stale','live-evidence-skipped','goals-invalid')) { [void]$script:CliWarnings.Add($trimmed) }
    }
}

function ConvertTo-EngineeringCliProcessArgument {
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string] $Value)

    if ($Value -ne '' -and $Value -notmatch '[\s"]') { return $Value }
    $escaped = $Value -replace '(\\*)"', '$1$1\"'
    $escaped = $escaped -replace '(\\+)$', '$1$1'
    return '"' + $escaped + '"'
}

function Invoke-EngineeringCliNativeCommand {
    param(
        [Parameter(Mandatory = $true)][string] $File,
        [string[]] $Arguments = @(),
        [Parameter(Mandatory = $true)][string] $WorkingDirectory,
        [hashtable] $EnvironmentVariables = @{}
    )

    $application = Get-Command -Name $File -CommandType Application -ErrorAction Stop | Select-Object -First 1
    $resolvedFile = [string]$application.Source
    $argumentText = (($Arguments | ForEach-Object { ConvertTo-EngineeringCliProcessArgument -Value ([string]$_) }) -join ' ')
    $start = New-Object Diagnostics.ProcessStartInfo
    if ([IO.Path]::GetExtension($resolvedFile) -in @('.cmd','.bat')) {
        $batchArgumentText = (($Arguments | ForEach-Object { '"' + ([string]$_).Replace('%','%%').Replace('"','""') + '"' }) -join ' ')
        $start.FileName = $env:ComSpec
        $start.Arguments = '/d /s /c ""' + $resolvedFile.Replace('"','""') + '"' + $(if ($batchArgumentText -eq '') { '' } else { ' ' + $batchArgumentText }) + '"'
    } else {
        $start.FileName = $resolvedFile
        $start.Arguments = $argumentText
    }
    $start.WorkingDirectory = $WorkingDirectory
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    foreach ($name in $EnvironmentVariables.Keys) { $start.EnvironmentVariables[$name] = [string]$EnvironmentVariables[$name] }
    $process = New-Object Diagnostics.Process
    $process.StartInfo = $start
    [void]$process.Start()
    try {
        $stderrTask = $process.StandardError.ReadToEndAsync()
        $stdout = $process.StandardOutput.ReadToEnd()
        $stderr = $stderrTask.Result
        $process.WaitForExit()
        return [pscustomobject]@{ ExitCode = $process.ExitCode; StdOut = $stdout; StdErr = $stderr }
    } finally {
        $process.Dispose()
    }
}

# Repositories under \\wsl.localhost or \\wsl$ are read with Linux git inside the distro. Windows git over
# the WSL file share takes 1-2 seconds per call, and one command makes about 20 calls. The read-only
# context queries are answered from one snapshot per path; other git commands run through wsl.exe.
# Set ENGINEERING_MEMORY_WSL_GIT=0 to fall back to Windows git.
$script:CliWslGitDisabled = ($env:ENGINEERING_MEMORY_WSL_GIT -eq '0')
$script:CliWslGitSnapshots = @{}
$script:CliProviderAuthCache = @{}
$script:CliWslSnapshotScript = @'
em() { n=$1; shift; o=$("$@" 2>&1); c=$?; printf '\036%s %s\n%s\n' "$n" "$c" "$o"; }
em toplevel git rev-parse --show-toplevel
em common git rev-parse --path-format=absolute --git-common-dir
em branch git branch --show-current
em worktrees git worktree list --porcelain
em refs git for-each-ref '--format=%(refname) %(refname:short)' refs/heads refs/remotes
for r in $(git remote 2>/dev/null); do em "remote:$r" git remote get-url "$r"; done
'@

function Get-EngineeringCliWslLocation {
    param([AllowNull()][string] $Path)

    if ($script:CliWslGitDisabled -or [string]::IsNullOrWhiteSpace($Path)) { return $null }
    try { $full = [IO.Path]::GetFullPath($Path).TrimEnd('\') } catch { return $null }
    if ($full -notmatch '^(?<prefix>\\\\(?:wsl\.localhost|wsl\$)\\(?<distro>[^\\]+))(?<rest>\\.*)?$') { return $null }
    $linuxPath = ([string]$Matches['rest']) -replace '\\', '/'
    if ([string]::IsNullOrEmpty($linuxPath)) { $linuxPath = '/' }
    return [pscustomobject]@{ Prefix = [string]$Matches['prefix']; Distro = [string]$Matches['distro']; LinuxPath = $linuxPath; FullPath = $full }
}

function ConvertFrom-EngineeringCliWslPath {
    param([Parameter(Mandatory = $true)][string] $Path, [Parameter(Mandatory = $true)][pscustomobject] $Location)

    $value = $Path.Trim()
    if ($value -match '^/mnt/(?<drive>[a-zA-Z])(?<rest>/.*)?$') {
        $rest = if ([string]::IsNullOrEmpty([string]$Matches['rest'])) { '/' } else { [string]$Matches['rest'] }
        return ([string]$Matches['drive']).ToUpperInvariant() + ':' + ($rest -replace '/', '\')
    }
    if ($value.StartsWith('/')) { return $Location.Prefix + ($value -replace '/', '\') }
    return $value
}

function Invoke-EngineeringCliWsl {
    param([Parameter(Mandatory = $true)][pscustomobject] $Location, [Parameter(Mandatory = $true)][string[]] $Arguments)

    $wsl = Get-Command -Name 'wsl.exe' -CommandType Application -ErrorAction Stop | Select-Object -First 1
    $allArguments = @('-d', $Location.Distro, '--cd', $Location.LinuxPath, '-e') + $Arguments
    $start = New-Object Diagnostics.ProcessStartInfo
    $start.FileName = [string]$wsl.Source
    $start.Arguments = (($allArguments | ForEach-Object { ConvertTo-EngineeringCliProcessArgument -Value ([string]$_) }) -join ' ')
    $start.WorkingDirectory = $env:SystemRoot
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $start.StandardOutputEncoding = [Text.Encoding]::UTF8
    $start.StandardErrorEncoding = [Text.Encoding]::UTF8
    $process = New-Object Diagnostics.Process
    $process.StartInfo = $start
    [void]$process.Start()
    try {
        $stderrTask = $process.StandardError.ReadToEndAsync()
        $stdout = $process.StandardOutput.ReadToEnd()
        $stderr = $stderrTask.Result
        $process.WaitForExit()
        return [pscustomobject]@{ ExitCode = $process.ExitCode; StdOut = $stdout; StdErr = $stderr }
    } finally {
        $process.Dispose()
    }
}

function Get-EngineeringCliWslGitSnapshot {
    param([Parameter(Mandatory = $true)][pscustomobject] $Location)

    $key = $Location.FullPath.ToLowerInvariant()
    if ($script:CliWslGitSnapshots.ContainsKey($key)) { return $script:CliWslGitSnapshots[$key] }
    $encoded = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($script:CliWslSnapshotScript -replace "`r", '')))
    $result = Invoke-EngineeringCliWsl -Location $Location -Arguments @('sh', '-c', "echo $encoded | base64 -d | sh")
    $separator = [string][char]0x1E
    if ($result.ExitCode -ne 0 -or ([string]$result.StdOut).IndexOf($separator) -lt 0) { return $null }
    $sections = @{}
    foreach ($chunk in (([string]$result.StdOut) -split $separator)) {
        if ([string]::IsNullOrEmpty($chunk)) { continue }
        $newline = $chunk.IndexOf("`n")
        $header = if ($newline -ge 0) { $chunk.Substring(0, $newline) } else { $chunk }
        $body = if ($newline -ge 0) { $chunk.Substring($newline + 1) } else { '' }
        if ($body.EndsWith("`n")) { $body = $body.Substring(0, $body.Length - 1) }
        $space = $header.LastIndexOf(' ')
        if ($space -lt 1) { return $null }
        $sections[$header.Substring(0, $space)] = [pscustomobject]@{ Code = [int]$header.Substring($space + 1); Output = $body }
    }
    $script:CliWslGitSnapshots[$key] = $sections
    return $sections
}

function New-EngineeringCliGitResult {
    param([int] $ExitCode, [AllowEmptyString()][string] $StdOut = '', [AllowEmptyString()][string] $StdErr = '')
    return [pscustomobject]@{ ExitCode = $ExitCode; StdOut = $StdOut; StdErr = $StdErr }
}

function Invoke-EngineeringCliWslGit {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Location,
        [string[]] $Arguments = @(),
        [hashtable] $EnvironmentVariables = @{}
    )

    $snapshot = Get-EngineeringCliWslGitSnapshot -Location $Location
    if ($null -eq $snapshot) { return $null }
    $sectionName = $null
    $joined = $Arguments -join "`n"
    if ($joined -ceq "rev-parse`n--show-toplevel") { $sectionName = 'toplevel' }
    elseif ($joined -ceq "rev-parse`n--git-common-dir") { $sectionName = 'common' }
    elseif ($joined -ceq "branch`n--show-current") { $sectionName = 'branch' }
    elseif ($joined -ceq "worktree`nlist`n--porcelain") { $sectionName = 'worktrees' }
    elseif ($Arguments.Count -eq 3 -and $Arguments[0] -ceq 'remote' -and $Arguments[1] -ceq 'get-url') { $sectionName = 'remote:' + $Arguments[2] }
    elseif ($Arguments.Count -eq 4 -and $Arguments[0] -ceq 'for-each-ref' -and $Arguments[1] -ceq '--format=%(refname:short)' -and $Arguments[2] -ceq 'refs/heads' -and $Arguments[3].StartsWith('refs/remotes/', [StringComparison]::Ordinal)) { $sectionName = 'refs' }

    if ($null -ne $sectionName) {
        if (-not $snapshot.ContainsKey($sectionName)) {
            if ($sectionName.StartsWith('remote:', [StringComparison]::Ordinal)) { return New-EngineeringCliGitResult -ExitCode 2 -StdErr ("error: No such remote '{0}'" -f $Arguments[2]) }
            return $null
        }
        $section = $snapshot[$sectionName]
        if ($section.Code -ne 0) { return New-EngineeringCliGitResult -ExitCode $section.Code -StdErr $section.Output }
        $output = [string]$section.Output
        switch ($sectionName) {
            'toplevel' { $output = ConvertFrom-EngineeringCliWslPath -Path $output -Location $Location }
            'common' { $output = ConvertFrom-EngineeringCliWslPath -Path $output -Location $Location }
            'worktrees' {
                $output = (($output -split "`n") | ForEach-Object {
                    if ($_.StartsWith('worktree ', [StringComparison]::Ordinal)) { 'worktree ' + (ConvertFrom-EngineeringCliWslPath -Path $_.Substring(9) -Location $Location) } else { $_ }
                }) -join "`n"
            }
            'refs' {
                $remotePrefix = 'refs/remotes/' + $Arguments[3].Substring('refs/remotes/'.Length).TrimEnd('/') + '/'
                $output = (($output -split "`n") | ForEach-Object {
                    $space = $_.IndexOf(' ')
                    if ($space -gt 0) {
                        $fullName = $_.Substring(0, $space)
                        if ($fullName.StartsWith('refs/heads/', [StringComparison]::Ordinal) -or $fullName.StartsWith($remotePrefix, [StringComparison]::Ordinal)) { $_.Substring($space + 1) }
                    }
                }) -join "`n"
            }
        }
        return New-EngineeringCliGitResult -ExitCode 0 -StdOut ($output + "`n")
    }

    $command = @()
    if ($null -ne $EnvironmentVariables -and $EnvironmentVariables.Count -gt 0) {
        $command += 'env'
        foreach ($name in $EnvironmentVariables.Keys) { $command += ('{0}={1}' -f $name, [string]$EnvironmentVariables[$name]) }
    }
    $command += 'git'
    $command += $Arguments
    return Invoke-EngineeringCliWsl -Location $Location -Arguments $command
}

$script:CliCommandInvoker = {
    param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
    if ($File -ceq 'git') {
        $location = Get-EngineeringCliWslLocation -Path $WorkingDirectory
        if ($null -ne $location) {
            $wslResult = $null
            try { $wslResult = Invoke-EngineeringCliWslGit -Location $location -Arguments $Arguments -EnvironmentVariables $EnvironmentVariables } catch { $wslResult = $null }
            if ($null -ne $wslResult) { return $wslResult }
            $script:CliWslGitDisabled = $true
        }
    }
    if ($File -ceq 'gh' -and @($Arguments).Count -ge 2 -and $Arguments[0] -ceq 'auth' -and $Arguments[1] -ceq 'status') {
        $cacheKey = $Arguments -join ' '
        if ($script:CliProviderAuthCache.ContainsKey($cacheKey)) { return $script:CliProviderAuthCache[$cacheKey] }
        $authResult = Invoke-EngineeringCliNativeCommand -File $File -Arguments $Arguments -WorkingDirectory $WorkingDirectory -EnvironmentVariables $EnvironmentVariables
        if ($null -ne $authResult -and $authResult.ExitCode -eq 0) { $script:CliProviderAuthCache[$cacheKey] = $authResult }
        return $authResult
    }
    Invoke-EngineeringCliNativeCommand -File $File -Arguments $Arguments -WorkingDirectory $WorkingDirectory -EnvironmentVariables $EnvironmentVariables
}

function Invoke-EngineeringCliOperation {
    param([Parameter(Mandatory = $true)][scriptblock] $Action)

    $values = New-Object 'System.Collections.Generic.List[object]'
    foreach ($item in @(& $Action 3>&1)) {
        if ($item -is [System.Management.Automation.WarningRecord]) {
            Add-EngineeringCliWarning -Warning ([string]$item.Message)
        } else {
            [void]$values.Add($item)
        }
    }
    if ($values.Count -eq 0) { return $null }
    if ($values.Count -eq 1) { return $values[0] }
    return $values.ToArray()
}

function Get-EngineeringCliRoot {
    $candidate = $MemoryRoot
    if ([string]::IsNullOrWhiteSpace($candidate)) { $candidate = $env:ENGINEERING_MEMORY_ROOT }
    if ([string]::IsNullOrWhiteSpace($candidate)) { $candidate = Join-Path $(if ([string]::IsNullOrWhiteSpace($env:USERPROFILE)) { $HOME } else { $env:USERPROFILE }) '.engineering-memory' }
    try { return [IO.Path]::GetFullPath($candidate) }
    catch { throw (New-EngineeringCliException -Message 'The engineering-memory root is not a valid absolute path.' -Category 5 -Reason 'unsafe-memory-root') }
}

function Test-EngineeringCliPathWithin {
    param([Parameter(Mandatory = $true)][string] $Candidate, [Parameter(Mandatory = $true)][string] $Container)

    $candidatePath = [IO.Path]::GetFullPath($Candidate).TrimEnd([char[]]@('\','/'))
    $containerPath = [IO.Path]::GetFullPath($Container).TrimEnd([char[]]@('\','/'))
    if ($candidatePath -ieq $containerPath) { return $true }
    return $candidatePath.StartsWith(($containerPath + [IO.Path]::DirectorySeparatorChar), [StringComparison]::OrdinalIgnoreCase)
}

function Get-EngineeringCliRepositoryRoot {
    param([AllowNull()][string] $Path)

    if ([string]::IsNullOrWhiteSpace($Path)) { return $null }
    try { $absolute = [IO.Path]::GetFullPath($Path) } catch { return $null }
    $probe = $absolute
    while (-not (Test-Path -LiteralPath $probe -PathType Container)) {
        $parent = Split-Path -Parent $probe
        if ([string]::IsNullOrWhiteSpace($parent) -or $parent -ieq $probe) { return $null }
        $probe = $parent
    }
    $wslLocation = Get-EngineeringCliWslLocation -Path $probe
    if ($null -ne $wslLocation) {
        $wslResult = $null
        try { $wslResult = Invoke-EngineeringCliWslGit -Location $wslLocation -Arguments @('rev-parse', '--show-toplevel') } catch { $wslResult = $null }
        if ($null -ne $wslResult) {
            if ($wslResult.ExitCode -ne 0 -or [string]::IsNullOrWhiteSpace([string]$wslResult.StdOut)) { return $null }
            return [IO.Path]::GetFullPath(([string]$wslResult.StdOut).Trim())
        }
    }
    try {
        $start = New-Object Diagnostics.ProcessStartInfo
        $start.FileName = 'git'
        $start.Arguments = '-C "' + ($probe -replace '"','\"') + '" rev-parse --show-toplevel'
        $start.UseShellExecute = $false
        $start.CreateNoWindow = $true
        $start.RedirectStandardOutput = $true
        $start.RedirectStandardError = $true
        $process = New-Object Diagnostics.Process
        $process.StartInfo = $start
        [void]$process.Start()
        $stdout = $process.StandardOutput.ReadToEnd()
        [void]$process.StandardError.ReadToEnd()
        $process.WaitForExit()
        if ($process.ExitCode -ne 0 -or [string]::IsNullOrWhiteSpace($stdout)) { return $null }
        return [IO.Path]::GetFullPath($stdout.Trim())
    } catch { return $null }
}

function Assert-EngineeringCliRootSafety {
    param([Parameter(Mandatory = $true)][string] $Root)

    if ($AllowTestRoot) {
        $temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd([char[]]@('\','/'))
        $parent = Split-Path -Parent $Root
        $leaf = Split-Path -Leaf $Root
        $parsed = [guid]::Empty
        if ($parent -ine $temp -or -not [guid]::TryParseExact($leaf, 'D', [ref]$parsed)) {
            throw (New-EngineeringCliException -Message 'AllowTestRoot requires a GUID-named directory directly beneath the temporary directory.' -Category 5 -Reason 'unsafe-test-root')
        }
    }

    $probe = $Root
    while (-not [string]::IsNullOrWhiteSpace($probe)) {
        if (Test-Path -LiteralPath $probe) {
            $item = Get-Item -LiteralPath $probe -Force -ErrorAction Stop
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
                throw (New-EngineeringCliException -Message 'The engineering-memory root cannot traverse a reparse point.' -Category 5 -Reason 'unsafe-memory-root')
            }
        }
        $parent = Split-Path -Parent $probe
        if ([string]::IsNullOrWhiteSpace($parent) -or $parent -ieq $probe) { break }
        $probe = $parent
    }

    $repositoryRoot = Get-EngineeringCliRepositoryRoot -Path $RepositoryPath
    if ($null -ne $repositoryRoot -and (Test-EngineeringCliPathWithin -Candidate $Root -Container $repositoryRoot)) {
        throw (New-EngineeringCliException -Message 'The engineering-memory root cannot be inside the supplied product repository.' -Category 5 -Reason 'memory-root-inside-repository')
    }
    $targetRepositoryRoot = Get-EngineeringCliRepositoryRoot -Path $Root
    if ($null -ne $targetRepositoryRoot -and (Test-EngineeringCliPathWithin -Candidate $Root -Container $targetRepositoryRoot)) {
        $isInitializedVaultRoot = $Root -ieq $targetRepositoryRoot -and
            (Test-Path -LiteralPath (Join-Path (Join-Path $Root 'config') 'settings.json') -PathType Leaf) -and
            (Test-Path -LiteralPath (Join-Path (Join-Path $Root 'config') 'registry.json') -PathType Leaf)
        if (-not $isInitializedVaultRoot) {
            throw (New-EngineeringCliException -Message 'The engineering-memory root cannot be inside a product repository.' -Category 5 -Reason 'memory-root-inside-repository')
        }
    }
}

function Resolve-EngineeringCliProject {
    param([Parameter(Mandatory = $true)][string] $Root)

    $resolved = Invoke-EngineeringCliOperation -Action { Resolve-EngineeringProject -RepositoryPath $RepositoryPath -MemoryRoot $Root -CommandInvoker $script:CliCommandInvoker }
    $script:CliResultFields['company'] = [string]$resolved.Company.companyId
    $script:CliResultFields['project'] = [string]$resolved.Project.projectId
    return $resolved
}

function Invoke-EngineeringCliStoreGit {
    param([Parameter(Mandatory = $true)][string] $Root, [Parameter(Mandatory = $true)][string[]] $Arguments)
    $result = & $script:CliCommandInvoker -File 'git' -Arguments $Arguments -WorkingDirectory $Root -EnvironmentVariables @{}
    if ($null -eq $result) { throw "Git command returned no result: git $($Arguments -join ' ')." }
    return $result
}

function Invoke-EngineeringCliTaskCommit {
    # Commit only this task's files: its record in any lifecycle folder (a move shows as a delete plus an add),
    # its learning proposals, and the project's generated active-work.md. Other sessions' changes stay
    # uncommitted. Then push, rebasing with autostash when the remote moved.
    # With -GoalsOnly it commits only the project's goals.json (goals-review); a task commit never includes it.
    param([Parameter(Mandatory = $true)][string] $Root, [Parameter(Mandatory = $true)][pscustomobject] $Project, [Parameter(Mandatory = $true)][string] $CanonicalTaskId, [string] $Message, [switch] $GoalsOnly)

    $rootFull = [IO.Path]::GetFullPath($Root).TrimEnd([char[]]@('\', '/'))
    $vaultFull = [IO.Path]::GetFullPath([string]$Project.VaultPath).TrimEnd([char[]]@('\', '/'))
    if (-not $vaultFull.StartsWith($rootFull, [StringComparison]::Ordinal)) { throw (New-EngineeringCliException -Message 'The project vault is outside the memory root.' -Category 5 -Reason 'validation-failure') }
    $vaultRelative = $vaultFull.Substring($rootFull.Length).TrimStart([char[]]@('\', '/')) -replace '\\', '/'
    $vaultPrefix = if ($vaultRelative -eq '') { '' } else { $vaultRelative + '/' }
    $statusScope = if ($vaultRelative -eq '') { '.' } else { $vaultRelative }

    # -z output is unquoted and NUL-separated. A rename or copy entry is followed by its source path.
    $status = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('status', '--porcelain=v1', '-z', '--untracked-files=all', '--', $statusScope)
    if ([int]$status.ExitCode -ne 0) { throw (New-EngineeringCliException -Message ('git status failed: ' + ([string]$status.StdErr).Trim()) -Category 5 -Reason 'store-git-failed') }
    $taskFile = $CanonicalTaskId + '.md'
    $tokens = @(([string]$status.StdOut) -split "`0")
    $paths = New-Object 'System.Collections.Generic.List[string]'
    for ($i = 0; $i -lt $tokens.Count; $i++) {
        $entry = $tokens[$i]
        if ($entry.Length -lt 4) { continue }
        $code = $entry.Substring(0, 2)
        $entryPaths = @($entry.Substring(3))
        if ($code -match '[RC]' -and ($i + 1) -lt $tokens.Count) { $i++; $entryPaths += $tokens[$i] }
        $include = $false
        foreach ($path in $entryPaths) {
            if (-not $path.StartsWith($vaultPrefix, [StringComparison]::Ordinal)) { continue }
            $relativeInVault = $path.Substring($vaultPrefix.Length)
            $leaf = ($path -split '/')[-1]
            # goals.json moves only on its own: a rename or copy that touches it is left out of both kinds of commit.
            if ($entryPaths.Count -gt 1 -and @($entryPaths | Where-Object { $_ -ceq ($vaultPrefix + 'goals.json') }).Count -gt 0) { $include = $false; break }
            if ($GoalsOnly) { if ($relativeInVault -ceq 'goals.json') { $include = $true }; continue }
            if ($leaf -ceq $taskFile -and $relativeInVault -match '^(active|completed|closed)/') { $include = $true }
            elseif ($relativeInVault -ceq 'active-work.md') { $include = $true }
            elseif ($relativeInVault -match '^learning-proposals/[^/]+\.md$') {
                $full = Join-Path $rootFull $path
                if (Test-Path -LiteralPath $full -PathType Leaf) {
                    $match = [regex]::Match([IO.File]::ReadAllText($full), '^\s*<!--\s*engineering-memory:[a-z-]+:start\s*(\{.*?\})\s*engineering-memory:[a-z-]+:end\s*-->', [Text.RegularExpressions.RegexOptions]::Singleline)
                    if ($match.Success) {
                        $metadata = $null
                        try { $metadata = $match.Groups[1].Value | ConvertFrom-Json } catch { $metadata = $null }
                        if ($null -ne $metadata -and $metadata.PSObject.Properties.Name -contains 'sourceTaskId' -and [string]$metadata.sourceTaskId -ceq $CanonicalTaskId) { $include = $true }
                    }
                }
            }
        }
        # Keep both sides of a rename, so the source's delete lands in the same commit.
        if ($include) { foreach ($path in $entryPaths) { if (-not $paths.Contains($path)) { $paths.Add($path) } } }
    }

    if ($paths.Count -gt 0) {
        # git add rejects a path whose delete is already staged, so stage deletes with rm --cached instead.
        $present = @($paths | Where-Object { Test-Path -LiteralPath (Join-Path $rootFull $_) })
        $missing = @($paths | Where-Object { -not (Test-Path -LiteralPath (Join-Path $rootFull $_)) })
        if ($present.Count -gt 0) {
            $add = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments (@('add', '-A', '--') + $present)
            if ([int]$add.ExitCode -ne 0) { throw (New-EngineeringCliException -Message ('git add failed: ' + ([string]$add.StdErr).Trim()) -Category 5 -Reason 'store-git-failed') }
        }
        if ($missing.Count -gt 0) {
            $remove = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments (@('rm', '-q', '--cached', '--ignore-unmatch', '--') + $missing)
            if ([int]$remove.ExitCode -ne 0) { throw (New-EngineeringCliException -Message ('git rm failed: ' + ([string]$remove.StdErr).Trim()) -Category 5 -Reason 'store-git-failed') }
        }
        $text = if ([string]::IsNullOrWhiteSpace($Message)) { 'update record' } else { $Message.Trim() }
        $commit = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments (@('commit', '-q', '-m', ($CanonicalTaskId + ': ' + $text), '--') + $paths.ToArray())
        if ([int]$commit.ExitCode -ne 0) { throw (New-EngineeringCliException -Message ('git commit failed: ' + (([string]$commit.StdErr) + ([string]$commit.StdOut)).Trim()) -Category 5 -Reason 'store-git-failed') }
        Write-Output ("Committed {0} file(s) for {1}." -f $paths.Count, $CanonicalTaskId)
        $script:CliResultFields['committed'] = [string]$paths.Count
    }

    $upstream = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')
    if ([int]$upstream.ExitCode -ne 0) {
        Write-Output $(if ($paths.Count -gt 0) { 'No upstream branch; the commit stays local.' } else { "Nothing to commit for $CanonicalTaskId." })
        $script:CliResultFields['pushed'] = 'no'
        return
    }
    # Push whenever the branch is ahead, so a retry after a failed push still pushes.
    $ahead = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('rev-list', '--count', '@{u}..HEAD')
    if ([int]$ahead.ExitCode -eq 0 -and [int](([string]$ahead.StdOut).Trim()) -eq 0) {
        if ($paths.Count -eq 0) { Write-Output ("Nothing to commit for {0}." -f $CanonicalTaskId) }
        $script:CliResultFields['pushed'] = 'no'
        return
    }
    $push = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('push', '-q')
    if ([int]$push.ExitCode -ne 0) {
        $pull = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('pull', '--rebase', '--autostash', '-q')
        if ([int]$pull.ExitCode -ne 0) { throw (New-EngineeringCliException -Message ('Push was rejected and the rebase failed: ' + ([string]$pull.StdErr).Trim()) -Category 5 -Reason 'store-push-failed') }
        # A rebase can succeed while putting back other sessions' edits conflicts. Git keeps those edits in the
        # stash and exits 0, so look for unmerged files and stop before pushing.
        $unmerged = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('diff', '--name-only', '--diff-filter=U')
        $autostashText = ([string]$pull.StdErr) + ([string]$pull.StdOut)
        if (-not [string]::IsNullOrWhiteSpace([string]$unmerged.StdOut) -or $autostashText -match '(?i)autostash.*conflict') {
            throw (New-EngineeringCliException -Message 'The rebase put back other sessions'' uncommitted edits with conflicts. Their edits are safe in git stash. Resolve the conflicts, then run commit again to push.' -Category 5 -Reason 'store-autostash-conflict')
        }
        $push = Invoke-EngineeringCliStoreGit -Root $rootFull -Arguments @('push', '-q')
        if ([int]$push.ExitCode -ne 0) { throw (New-EngineeringCliException -Message ('Push failed after the rebase: ' + ([string]$push.StdErr).Trim()) -Category 5 -Reason 'store-push-failed') }
    }
    $script:CliResultFields['pushed'] = 'yes'
}

function Invoke-EngineeringCliCheck {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [bool] $VerifyAdoptedChange = $false,
        [bool] $SkipReconciliation = $false
    )

    [void](Invoke-EngineeringCliOperation -Action { Write-EngineeringActiveIndex -Project $Project })
    if (-not $SkipReconciliation) {
        $reconciliation = Invoke-EngineeringCliOperation -Action { Invoke-EngineeringReconciliation -Project $Project -RepositoryPath $RepositoryPath -SkipProvider ([bool]$SkipProvider) -CommandInvoker $script:CliCommandInvoker }
        if ($null -ne $reconciliation) { Add-EngineeringCliWarning -Warning ([string]$reconciliation.Warning) }
    }
    $adoptedChange = if ($VerifyAdoptedChange) { Get-EngineeringCliAdoptedChange -Project $Project } else { $null }
    $excludedProviderChangeId = if ($null -eq $adoptedChange) { $null } else { [string]$adoptedChange.id }
    $excludedAdoptedBranch = if ($null -eq $adoptedChange) { $null } else { [string]$adoptedChange.sourceBranch }
    $evidence = @(Invoke-EngineeringCliOperation -Action {
        Find-EngineeringOverlap -Project $Project -TaskId $TaskId -Title $Title -Keywords @($Keywords) -Branch $Branch -Worktree $Worktree -ChangeId $ChangeId -RepositoryPath $RepositoryPath -SkipProvider ([bool]$SkipProvider) -CommandInvoker $script:CliCommandInvoker
    })
    $evaluatedEvidence = New-Object 'System.Collections.Generic.List[object]'
    foreach ($item in @($evidence)) {
        if ([string]$item.Kind -eq 'warning') { Add-EngineeringCliWarning -Warning ([string]$item.Reason); continue }
        if (-not [string]::IsNullOrWhiteSpace($ExcludedProviderChangeId) -and
            [string]$item.Source -ceq 'provider-change' -and
            [string]$item.ChangeId -ieq $ExcludedProviderChangeId.Trim()) {
            continue
        }
        if (-not [string]::IsNullOrWhiteSpace($excludedAdoptedBranch) -and
            [string]$item.Source -ceq 'remote-head' -and
            [string]$item.Location -ieq $excludedAdoptedBranch.Trim()) {
            continue
        }
        if (-not [string]::IsNullOrWhiteSpace($excludedAdoptedBranch) -and
            [string]$item.Source -ceq 'git-branch' -and
            [string]$item.Location -ieq $excludedAdoptedBranch.Trim()) {
            continue
        }
        # A successor may take over the worktree of the superseded record that held this change.
        if ($null -ne $adoptedChange -and -not [string]::IsNullOrWhiteSpace($Worktree) -and
            [string]$item.Source -ceq 'git-worktree' -and
            (Invoke-EngineeringCliOperation -Action { Test-EngineeringSupersededWorktreeTakeover -Project $Project -ChangeId ([string]$adoptedChange.id) -RequestedWorktree $Worktree -EvidenceWorktree ([string]$item.Location) })) {
            continue
        }
        [void]$evaluatedEvidence.Add($item)
        $identity = if (-not [string]::IsNullOrWhiteSpace([string]$item.TaskId)) { " task=$([string]$item.TaskId)" } elseif (-not [string]::IsNullOrWhiteSpace([string]$item.ChangeId)) { " change=$([string]$item.ChangeId)" } else { '' }
        [Console]::Out.WriteLine(("Overlap {0} from {1}{2}." -f [string]$item.Kind, [string]$item.Source, $identity))
    }
    $evaluated = @($evaluatedEvidence.ToArray())
    $exact = @($evaluated | Where-Object { [string]$_.Kind -eq 'exact' })
    $possible = @($evaluated | Where-Object { [string]$_.Kind -eq 'possible' })
    return [pscustomobject]@{ Evidence = $evaluated; Exact = $exact; Possible = $possible; AdoptedChange = $adoptedChange }
}

function Get-EngineeringCliAdoptedChange {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    if ($SkipProvider -or [string]$Project.Project.provider -ieq 'local') {
        throw (New-EngineeringCliException -Message 'Change-request adoption requires live provider verification.' -Category 5 -Reason 'adoption-requires-provider')
    }
    if ([string]::IsNullOrWhiteSpace($ChangeId)) {
        throw (New-EngineeringCliException -Message 'ChangeId is required when adopting an existing change request.' -Category 5 -Reason 'change-id-required')
    }
    try {
        $adapter = Get-ProviderAdapter -Provider ([string]$Project.Project.provider) -CommandInvoker $script:CliCommandInvoker
        $authentication = & $adapter.VerifyAuthentication ([string]$Project.Project.repositoryKey)
        if ($null -eq $authentication -or -not [bool]$authentication.Success) { throw 'authentication unavailable' }
        $change = & $adapter.GetChangeById ([string]$Project.Project.repositoryKey) $ChangeId
    } catch {
        throw (New-EngineeringCliException -Message 'The requested change request could not be verified live.' -Category 4 -Reason 'provider-unavailable')
    }
    if ($null -eq $change -or [string]$change.id -cne $ChangeId.Trim()) {
        throw (New-EngineeringCliException -Message 'The provider returned a different change-request identity.' -Category 4 -Reason 'provider-identity-mismatch')
    }
    return $change
}

function Invoke-EngineeringCliClaim {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Project,
        [bool] $SkipReconciliation = $false
    )

    $check = Invoke-EngineeringCliCheck -Project $Project -VerifyAdoptedChange ([bool]$AdoptExistingChange) -SkipReconciliation $SkipReconciliation
    if ($check.Exact.Count -gt 0) { return [pscustomobject]@{ ExitCode = 2; Status = 'blocked'; Reason = 'exact-overlap' } }
    if ($check.Possible.Count -gt 0 -and (-not $AllowPotentialOverlap -or [string]::IsNullOrWhiteSpace($OverlapDecision))) {
        return [pscustomobject]@{ ExitCode = 3; Status = 'blocked'; Reason = 'possible-overlap' }
    }
    $adopted = $check.AdoptedChange
    $claimParameters = @{ Project = $Project; TaskId = $TaskId; Title = $Title; Branch = $Branch; Worktree = $Worktree }
    if ($script:CliBoundParameters.ContainsKey('RelatedTaskIds')) { $claimParameters['RelatedTaskIds'] = @($RelatedTaskIds) }
    if ($script:CliBoundParameters.ContainsKey('OverlapDecision')) { $claimParameters['OverlapDecision'] = $OverlapDecision }
    if ($null -ne $adopted) { $claimParameters['AdoptedChangeRequest'] = $adopted }
    try {
        $record = Invoke-EngineeringCliOperation -Action {
            New-EngineeringTaskClaim @claimParameters
        }
    } catch {
        if ([string]$_.Exception.Data['EngineeringTaskClaimConflict'] -ceq 'exact-overlap') {
            throw (New-EngineeringCliException -Message 'The task claim collided with work claimed after the precheck.' -Category 2 -Reason 'exact-overlap')
        }
        throw
    }
    $script:CliResultFields['task'] = [string]$record.Metadata.taskId
    return [pscustomobject]@{ ExitCode = 0; Status = 'ok'; Reason = $null }
}

function Write-EngineeringCliGoals {
    # Print the goals block (or the "invalid" line). Never throws and never changes the exit code.
    param([Parameter(Mandatory = $true)] $Project)

    try {
        $goalsText = Get-EngineeringGoalsText -Project $Project
        if ($null -eq $goalsText) { return }
        Write-Output ([string]$goalsText.Text)
        if ([bool]$goalsText.Invalid) { Add-EngineeringCliWarning -Warning 'goals-invalid' }
    } catch { return }
}

function Assert-EngineeringCliGoalChoice {
    # -Goal must be 'unplanned' or the id of an existing goal that is not done. Returns the progress text.
    param([Parameter(Mandatory = $true)] $Project, [Parameter(Mandatory = $true)][string] $GoalValue)

    $wanted = $GoalValue.Trim()
    if ($wanted -ieq 'unplanned') { return 'Unplanned: not tied to a project goal' }
    $read = Read-EngineeringGoals -Project $Project
    if ($read.Exists -and $read.Valid) {
        foreach ($item in @($read.Data.goals)) {
            if ($null -ne $item -and [string]$item.id -ieq $wanted -and [string]$item.status -ne 'done') {
                return ('Serves goal {0}: {1}' -f [string]$item.id, [string]$item.outcome)
            }
        }
    }
    throw (New-EngineeringCliException -Message "Goal '$wanted' is not an open goal of this project. Use a goal id from the goals block, or unplanned." -Category 5 -Reason 'validation-failure')
}

function ConvertTo-EngineeringCliResultValue {
    param([AllowNull()] $Value)

    if ($null -eq $Value) { return '' }
    return (([string]$Value).Replace('%','%25').Replace("`r",'%0D').Replace("`n",'%0A').Replace(' ','%20'))
}

function Write-EngineeringCliResult {
    param(
        [Parameter(Mandatory = $true)][string] $Status,
        [Parameter(Mandatory = $true)][int] $ExitCode,
        [AllowNull()][string] $ReasonValue
    )

    $parts = New-Object 'System.Collections.Generic.List[string]'
    $parts.Add('ENGINEERING_MEMORY_RESULT')
    $parts.Add('command=' + (ConvertTo-EngineeringCliResultValue $Command))
    $parts.Add('status=' + $Status)
    foreach ($name in @('company','project','task','action','proposal','learning','committed','pushed')) {
        if ($script:CliResultFields.Contains($name) -and -not [string]::IsNullOrWhiteSpace([string]$script:CliResultFields[$name])) {
            $parts.Add($name + '=' + (ConvertTo-EngineeringCliResultValue $script:CliResultFields[$name]))
        }
    }
    $parts.Add('exit=' + $ExitCode)
    if (-not [string]::IsNullOrWhiteSpace($ReasonValue)) { $parts.Add('reason=' + (ConvertTo-EngineeringCliResultValue $ReasonValue)) }
    if ($script:CliWarnings.Count -gt 0) {
        $warningValues = @($script:CliWarnings | Sort-Object)
        $parts.Add('warning=' + (ConvertTo-EngineeringCliResultValue ($warningValues -join ',')))
    }
    [Console]::Out.WriteLine(($parts -join ' '))
}

$script:CliBoundParameters = $PSBoundParameters
# WSL appends the Windows PATH (/mnt/c/...), and every command lookup then scans those slow mounts:
# about 2 seconds per git or gh call. The engine never needs Windows programs on Linux, so this process drops them.
if ([IO.Path]::DirectorySeparatorChar -eq '/' -and -not [string]::IsNullOrWhiteSpace($env:PATH)) {
    $env:PATH = (@($env:PATH -split ':' | Where-Object { $_ -and -not $_.StartsWith('/mnt/', [StringComparison]::Ordinal) }) -join ':')
}
# On Linux, accept the Windows spellings agents used before the store moved into WSL.
if ([IO.Path]::DirectorySeparatorChar -eq '/' -and -not [string]::IsNullOrWhiteSpace($RepositoryPath)) {
    if ($RepositoryPath -match '^\\\\(?:wsl\.localhost|wsl\$)\\[^\\]+(?<rest>\\.*)?$') {
        $RepositoryPath = if ([string]::IsNullOrEmpty([string]$Matches['rest'])) { '/' } else { ([string]$Matches['rest']) -replace '\\', '/' }
    } elseif ($RepositoryPath -match '^(?<drive>[A-Za-z]):[\\/](?<rest>.*)$') {
        $RepositoryPath = '/mnt/' + ([string]$Matches['drive']).ToLowerInvariant() + '/' + (([string]$Matches['rest']) -replace '\\', '/')
    }
}
$exitCode = 0
$status = 'ok'
$resultReason = $null
$root = $null

try {
    $root = Get-EngineeringCliRoot
    Assert-EngineeringCliRootSafety -Root $root
    Import-Module (Join-Path $PSScriptRoot 'EngineeringMemory.psm1') -Force -ErrorAction Stop

    switch ($Command) {
        'init' {
            $result = Invoke-EngineeringCliOperation -Action { Initialize-EngineeringMemory -MemoryRoot $root }
            foreach ($warning in @($result.Warnings)) { Add-EngineeringCliWarning -Warning ([string]$warning) }
        }
        'register-company' {
            $result = Invoke-EngineeringCliOperation -Action { Register-EngineeringCompany -CompanyId $CompanyId -DisplayName $DisplayName -MemoryRoot $root }
            $script:CliResultFields['company'] = [string]$result.companyId
        }
        'register-project' {
            $parameters = @{ CompanyId = $CompanyId; ProjectId = $ProjectId; DisplayName = $DisplayName; RepositoryPath = $RepositoryPath; Provider = $Provider; RemoteName = $RemoteName; MemoryRoot = $root }
            if ($PSBoundParameters.ContainsKey('TaskIdPattern')) { $parameters['TaskIdPattern'] = $TaskIdPattern }
            $parameters['CommandInvoker'] = $script:CliCommandInvoker
            $result = Invoke-EngineeringCliOperation -Action { Register-EngineeringProject @parameters }
            $script:CliResultFields['company'] = [string]$result.companyId
            $script:CliResultFields['project'] = [string]$result.projectId
        }
        'resolve-project' { [void](Resolve-EngineeringCliProject -Root $root) }
        'ignore-repository' {
            $result = Invoke-EngineeringCliOperation -Action { Add-EngineeringIgnoredRepository -RepositoryPath $RepositoryPath -MemoryRoot $root -CommandInvoker $script:CliCommandInvoker }
        }
        'doctor' {
            $healthRepository = if ($PSBoundParameters.ContainsKey('RepositoryPath')) { $RepositoryPath } else { $null }
            $health = Invoke-EngineeringCliOperation -Action { Test-EngineeringMemoryHealth -RepositoryPath $healthRepository -MemoryRoot $root -RequireProvider ([bool]$RequireProvider) -CommandInvoker $script:CliCommandInvoker }
            Write-Output ("Health checked {0} project(s): {1} error(s), {2} warning(s)." -f [int]$health.CheckedProjects, @($health.Errors).Count, @($health.Warnings).Count)
            if (-not [bool]$health.Success) {
                $providerFailure = $RequireProvider -and ((@($health.Errors) -join ' ') -match '(?i)provider|authentication')
                $category = if ($providerFailure) { 4 } else { 5 }
                $reason = if ($providerFailure) { 'provider-unavailable' } else { 'health-check-failed' }
                throw (New-EngineeringCliException -Message 'Engineering-memory health checks reported blocking errors.' -Category $category -Reason $reason)
            }
        }
        'inventory' {
            $project = Resolve-EngineeringCliProject -Root $root
            $inventory = Invoke-EngineeringCliOperation -Action { Get-EngineeringInventory -Project $project -RepositoryPath $RepositoryPath -CommandInvoker $script:CliCommandInvoker }
            Write-Output ("Inventory: {0} active, {1} completed, {2} closed." -f @($inventory.ActiveTasks).Count, [int]$inventory.CompletedCount, [int]$inventory.ClosedCount)
        }
        'check' {
            $project = Resolve-EngineeringCliProject -Root $root
            if (-not [string]::IsNullOrWhiteSpace($TaskId)) { $script:CliResultFields['task'] = $TaskId.Trim().ToUpperInvariant() }
            $check = Invoke-EngineeringCliCheck -Project $project
            if ($check.Exact.Count -gt 0) { $exitCode = 2; $status = 'blocked'; $resultReason = 'exact-overlap' }
            elseif ($check.Possible.Count -gt 0) { $exitCode = 3; $status = 'blocked'; $resultReason = 'possible-overlap' }
        }
        'claim' {
            $project = Resolve-EngineeringCliProject -Root $root
            if (-not [string]::IsNullOrWhiteSpace($TaskId)) { $script:CliResultFields['task'] = $TaskId.Trim().ToUpperInvariant() }
            $claimResult = Invoke-EngineeringCliClaim -Project $project
            $exitCode = $claimResult.ExitCode; $status = $claimResult.Status; $resultReason = $claimResult.Reason
        }
        'start' {
            # One call for the start of a task: resolve and reconcile once, then resume the task when it is
            # already active, or run the overlap check and claim it. Overlaps still block, as with claim.
            if ([string]::IsNullOrWhiteSpace($TaskId)) { throw (New-EngineeringCliException -Message 'TaskId is required.' -Category 5 -Reason 'validation-failure') }
            $project = Resolve-EngineeringCliProject -Root $root
            $script:CliResultFields['task'] = $TaskId.Trim().ToUpperInvariant()
            $goalProgress = $null
            if (-not [string]::IsNullOrWhiteSpace($Goal)) { $goalProgress = Assert-EngineeringCliGoalChoice -Project $project -GoalValue $Goal }
            $reconciliation = Invoke-EngineeringCliOperation -Action { Invoke-EngineeringReconciliation -Project $project -RepositoryPath $RepositoryPath -SkipProvider ([bool]$SkipProvider) -CommandInvoker $script:CliCommandInvoker }
            if ($null -ne $reconciliation) {
                Add-EngineeringCliWarning -Warning ([string]$reconciliation.Warning)
                Write-Output ("Reconciliation applied {0} transition(s)." -f [int]$reconciliation.TransitionCount)
            }
            $activeRecords = @(Invoke-EngineeringCliOperation -Action { Get-EngineeringTasks -Project $project -Location active })
            $existing = @($activeRecords | Where-Object { $null -ne $_ -and [string]$_.Metadata.taskId -ieq $TaskId.Trim() })
            if ($existing.Count -gt 0) {
                $record = Invoke-EngineeringCliOperation -Action { Resume-EngineeringTask -Project $project -TaskId $TaskId -RepositoryPath $RepositoryPath -AllowRebind ([bool]$AllowRebind) -RebindReason $RebindReason -CommandInvoker $script:CliCommandInvoker }
                $script:CliResultFields['task'] = [string]$record.Metadata.taskId
                $script:CliResultFields['action'] = 'resumed'
            } else {
                if ([string]::IsNullOrWhiteSpace($Branch) -or [string]::IsNullOrWhiteSpace($Worktree)) {
                    throw (New-EngineeringCliException -Message 'A new task needs -Branch and -Worktree: the planned branch and worktree, created after the claim.' -Category 5 -Reason 'validation-failure')
                }
                $claimResult = Invoke-EngineeringCliClaim -Project $project -SkipReconciliation $true
                $exitCode = $claimResult.ExitCode; $status = $claimResult.Status; $resultReason = $claimResult.Reason
                if ($claimResult.ExitCode -eq 0) { $script:CliResultFields['action'] = 'claimed' }
            }
            if ($exitCode -eq 0) {
                # The progress writer skips an entry that is already logged, so a resume does not repeat it.
                if ($null -ne $goalProgress) {
                    [void](Invoke-EngineeringCliOperation -Action { Add-EngineeringTaskItem -Project $project -TaskId $TaskId -Section progress -Value $goalProgress })
                }
                Write-EngineeringCliGoals -Project $project
            }
        }
        'goals' {
            # Read-only and never fatal: it never initializes the store, takes no lock, and prints nothing for an
            # unregistered or ignored repository or a missing file. Session hooks run it in every repository.
            $project = Resolve-EngineeringGoalsProject -MemoryRoot $root -RepositoryPath $RepositoryPath -CommandInvoker $script:CliCommandInvoker
            if ($null -ne $project) {
                $script:CliResultFields['company'] = $project.CompanyId
                $script:CliResultFields['project'] = $project.ProjectId
                Write-EngineeringCliGoals -Project $project
            }
        }
        'goals-review' {
            $project = Resolve-EngineeringCliProject -Root $root
            $stamp = Invoke-EngineeringCliOperation -Action { Set-EngineeringGoalsReviewed -Project $project }
            Write-Output ("Goals reviewed on {0}." -f [string]$stamp)
            Invoke-EngineeringCliTaskCommit -Root $root -Project $project -CanonicalTaskId 'GOALS' -Message ("Goals reviewed " + [string]$stamp) -GoalsOnly
        }
        'resume' {
            $project = Resolve-EngineeringCliProject -Root $root
            $record = Invoke-EngineeringCliOperation -Action { Resume-EngineeringTask -Project $project -TaskId $TaskId -RepositoryPath $RepositoryPath -AllowRebind ([bool]$AllowRebind) -RebindReason $RebindReason -CommandInvoker $script:CliCommandInvoker }
            $script:CliResultFields['task'] = [string]$record.Metadata.taskId
        }
        'set' {
            $project = Resolve-EngineeringCliProject -Root $root
            $record = Invoke-EngineeringCliOperation -Action { Set-EngineeringTaskSection -Project $project -TaskId $TaskId -Section $Section -Value $Value }
            $script:CliResultFields['task'] = [string]$record.Metadata.taskId
        }
        'append' {
            $project = Resolve-EngineeringCliProject -Root $root
            $items = if ($script:CliBoundParameters.ContainsKey('Values')) { @($Values) } else { @($Value) }
            $record = $null
            foreach ($item in $items) {
                $record = Invoke-EngineeringCliOperation -Action { Add-EngineeringTaskItem -Project $project -TaskId $TaskId -Section $Section -Value $item }
            }
            $script:CliResultFields['task'] = [string]$record.Metadata.taskId
        }
        'set-change' {
            $project = Resolve-EngineeringCliProject -Root $root
            $record = Invoke-EngineeringCliOperation -Action { Set-EngineeringChangeRequest -Project $project -TaskId $TaskId -ChangeId $ChangeId -RepositoryPath $RepositoryPath -AllowBranchMismatch ([bool]$AllowBranchMismatch) -BranchMismatchReason $BranchMismatchReason -CommandInvoker $script:CliCommandInvoker }
            $script:CliResultFields['task'] = [string]$record.Metadata.taskId
        }
        'reconcile' {
            $project = Resolve-EngineeringCliProject -Root $root
            $result = Invoke-EngineeringCliOperation -Action { Invoke-EngineeringReconciliation -Project $project -RepositoryPath $RepositoryPath -SkipProvider ([bool]$SkipProvider) -CommandInvoker $script:CliCommandInvoker }
            Add-EngineeringCliWarning -Warning ([string]$result.Warning)
            Write-Output ("Reconciliation applied {0} transition(s)." -f [int]$result.TransitionCount)
        }
        'refresh-change' {
            $project = Resolve-EngineeringCliProject -Root $root
            $result = Invoke-EngineeringCliOperation -Action { Update-EngineeringFinishedChangeRequest -Project $project -TaskId $TaskId -RepositoryPath $RepositoryPath -CommandInvoker $script:CliCommandInvoker }
            Add-EngineeringCliWarning -Warning ([string]$result.Warning)
            foreach ($item in @($result.Refreshed)) { Write-Output ("{0}: {1} to {2}" -f $item.TaskId, $item.From, $item.To) }
            Write-Output ("Refreshed {0} finished record(s)." -f @($result.Refreshed).Count)
            if (@($result.Failed).Count -gt 0) {
                Write-Output ("Could not refresh: {0}. Run refresh-change again. If one keeps failing, set ENGINEERING_MEMORY_DEBUG=1 to see why." -f (@($result.Failed | ForEach-Object { $_.TaskId }) -join ', '))
                throw (New-EngineeringCliException -Message (@($result.Failed | ForEach-Object { "$($_.TaskId): $($_.Reason)" }) -join ' ') -Category 4 -Reason 'refresh-incomplete')
            }
        }
        'close' {
            $project = Resolve-EngineeringCliProject -Root $root
            $record = Invoke-EngineeringCliOperation -Action { Close-EngineeringTask -Project $project -TaskId $TaskId -Outcome $Outcome -Reason $Reason }
            $script:CliResultFields['task'] = [string]$record.Metadata.taskId
        }
        'commit' {
            if ([string]::IsNullOrWhiteSpace($TaskId)) { throw (New-EngineeringCliException -Message 'TaskId is required.' -Category 5 -Reason 'validation-failure') }
            $project = Resolve-EngineeringCliProject -Root $root
            $canonicalTaskId = $TaskId.Trim().ToUpperInvariant()
            $script:CliResultFields['task'] = $canonicalTaskId
            Invoke-EngineeringCliTaskCommit -Root $root -Project $project -CanonicalTaskId $canonicalTaskId -Message $Value
        }
        'list' {
            $project = Resolve-EngineeringCliProject -Root $root
            $records = @(Invoke-EngineeringCliOperation -Action { Get-EngineeringTasks -Project $project -Location $Location })
            foreach ($record in $records) { Write-Output ("{0} {1} {2}" -f [string]$record.Metadata.taskId, [string]$record.Metadata.status, [string]$record.Metadata.title) }
        }
        'rebuild-index' {
            $project = Resolve-EngineeringCliProject -Root $root
            [void](Invoke-EngineeringCliOperation -Action { Write-EngineeringActiveIndex -Project $project })
        }
        'propose-learning' {
            $project = Resolve-EngineeringCliProject -Root $root
            $proposal = Invoke-EngineeringCliOperation -Action { New-EngineeringLearningProposal -Project $project -TaskId $TaskId -Title $Title -Principle $Principle -WhyItGeneralizes $WhyItGeneralizes }
            $script:CliResultFields['task'] = [string]$proposal.Metadata.sourceTaskId
            $script:CliResultFields['proposal'] = [string]$proposal.Metadata.proposalId
        }
        'approve-learning' {
            $project = Resolve-EngineeringCliProject -Root $root
            $learning = Invoke-EngineeringCliOperation -Action { Approve-EngineeringLearning -Project $project -ProposalId $ProposalId -Approved ([bool]$Approve) -WhenToApply $WhenToApply -TradeOffs $TradeOffs -MemoryRoot $root }
            $script:CliResultFields['proposal'] = $ProposalId.Trim().ToUpperInvariant()
            $script:CliResultFields['learning'] = [string]$learning.Metadata.learningId
        }
        'archive-project' {
            if ([string]::IsNullOrWhiteSpace($CompanyId) -or [string]::IsNullOrWhiteSpace($ProjectId)) { throw (New-EngineeringCliException -Message 'CompanyId and ProjectId are required.' -Category 5 -Reason 'explicit-project-required') }
            $result = Invoke-EngineeringCliOperation -Action { Disable-EngineeringProject -CompanyId $CompanyId -ProjectId $ProjectId -AcknowledgeActiveTasks ([bool]$AcknowledgeActiveTasks) -AcknowledgementReason $AcknowledgementReason -MemoryRoot $root }
            $script:CliResultFields['company'] = [string]$result.CompanyId
            $script:CliResultFields['project'] = [string]$result.ProjectId
        }
        'offboard-company' {
            if ([string]::IsNullOrWhiteSpace($CompanyId)) { throw (New-EngineeringCliException -Message 'CompanyId is required.' -Category 5 -Reason 'explicit-company-required') }
            $result = Invoke-EngineeringCliOperation -Action { Invoke-EngineeringCompanyOffboarding -CompanyId $CompanyId -Mode $OffboardingMode -ExportPath $ExportPath -AcknowledgeActiveTasks ([bool]$AcknowledgeActiveTasks) -AcknowledgementReason $AcknowledgementReason -MemoryRoot $root -CommandInvoker $script:CliCommandInvoker }
            $script:CliResultFields['company'] = [string]$result.CompanyId
        }
        'migrate' { [void](Invoke-EngineeringCliOperation -Action { Invoke-EngineeringStoreMigration -TargetSchemaVersion $TargetSchemaVersion -MemoryRoot $root }) }
        'install-instructions' {
            $parameters = @{ MemoryRoot = $root }
            if ($PSBoundParameters.ContainsKey('CodexPath')) { $parameters['CodexPath'] = $CodexPath }
            if ($PSBoundParameters.ContainsKey('ClaudePath')) { $parameters['ClaudePath'] = $ClaudePath }
            [void](Invoke-EngineeringCliOperation -Action { Install-EngineeringMemoryInstructions @parameters })
        }
        default {
            if ($Command.StartsWith('artifact-', [StringComparison]::Ordinal)) {
                . (Join-Path $PSScriptRoot 'lib/ArtifactsCli.ps1')
                Invoke-EngineeringArtifactCli -Root $root
            }
        }
    }
} catch {
    if ($Command -ieq 'goals') {
        # The goals verb runs in session hooks, so it never fails a session.
        $status = 'ok'; $exitCode = 0; $resultReason = $null
    } else {
        $status = 'blocked'
        $category = $_.Exception.Data['ExitCategory']
        $exitCode = if ($null -ne $category -and [int]$category -in @(2,3,4,5,6,7)) { [int]$category } else { 5 }
        $exceptionReason = $_.Exception.Data['Reason']
        if (-not [string]::IsNullOrWhiteSpace([string]$exceptionReason)) { $resultReason = [string]$exceptionReason }
        elseif ($exitCode -eq 4) { $resultReason = 'provider-unavailable' }
        elseif ($exitCode -eq 6) { $resultReason = 'project-resolution-failed' }
        elseif ($exitCode -eq 7) { $resultReason = 'approval-required' }
        else { $resultReason = 'validation-failure' }
        Write-Output ("Engineering-memory command '{0}' was blocked ({1})." -f $Command, $resultReason)
        if ($env:ENGINEERING_MEMORY_DEBUG -eq '1') {
            Write-Output ('Detail: ' + $_.Exception.Message)
            Write-Output ('At: ' + (($_.ScriptStackTrace -split "`r?`n") | Select-Object -First 4) -join ' <- ')
        }
    }
}

if (-not $NoResultLine) { Write-EngineeringCliResult -Status $status -ExitCode $exitCode -ReasonValue $resultReason }
exit $exitCode
