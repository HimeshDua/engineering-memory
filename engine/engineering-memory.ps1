[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('init','register-company','register-project','resolve-project','ignore-repository','doctor','inventory','check','claim','start','resume','set','append','set-change','reconcile','close','list','rebuild-index','propose-learning','approve-learning','archive-project','offboard-company','migrate','install-instructions','artifact-init','artifact-import','artifact-list','artifact-link','artifact-classify','artifact-verify','artifact-review-downloads','artifact-rebuild','artifact-preview','artifact-approve','artifact-export')]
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
        if ($trimmed -in @('index-stale','live-evidence-skipped')) { [void]$script:CliWarnings.Add($trimmed) }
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
    foreach ($name in @('company','project','task','action','proposal','learning')) {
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
        'close' {
            $project = Resolve-EngineeringCliProject -Root $root
            $record = Invoke-EngineeringCliOperation -Action { Close-EngineeringTask -Project $project -TaskId $TaskId -Outcome $Outcome -Reason $Reason }
            $script:CliResultFields['task'] = [string]$record.Metadata.taskId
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

Write-EngineeringCliResult -Status $status -ExitCode $exitCode -ReasonValue $resultReason
exit $exitCode
