Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

function ConvertTo-EngineeringRepositoryKey {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][string] $RemoteUrl)

    $candidate = $RemoteUrl.Trim().TrimEnd([char[]]@('/', '\'))
    $candidate = $candidate -replace '(?i)\.git$', ''
    if ([string]::IsNullOrWhiteSpace($candidate)) {
        throw 'Git remote URL must include a host and repository path.'
    }

    $repositoryHost = $null
    $repositoryPath = $null
    if ($candidate -notmatch '^[a-zA-Z][a-zA-Z0-9+.-]*://' -and $candidate -match '^(?:[^@]+@)?(?<host>[^:]+):(?<path>.+)$') {
        $repositoryHost = $Matches['host']
        $repositoryPath = $Matches['path']
    } else {
        try {
            $uri = New-Object System.Uri($candidate)
        } catch [System.UriFormatException] {
            throw "Git remote URL is invalid: '$RemoteUrl'."
        }
        if ($uri.Scheme -notin @('ssh', 'http', 'https')) {
            throw "Git remote URL uses an unsupported scheme: '$($uri.Scheme)'."
        }
        $repositoryHost = $uri.Host
        $repositoryPath = $uri.AbsolutePath
    }

    $repositoryPath = $repositoryPath.Trim().Trim([char[]]@('/', '\')) -replace '\\', '/'
    if ([string]::IsNullOrWhiteSpace($repositoryHost) -or [string]::IsNullOrWhiteSpace($repositoryPath)) {
        throw "Git remote URL must include a host and repository path: '$RemoteUrl'."
    }
    return ($repositoryHost.Trim().ToLowerInvariant() + '/' + $repositoryPath.ToLowerInvariant())
}

function ConvertFrom-EngineeringWorktreePorcelain {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string] $Text)

    $worktrees = @()
    foreach ($record in ($Text -split '(?:\r?\n){2,}')) {
        if ([string]::IsNullOrWhiteSpace($record)) {
            continue
        }
        $fields = @{}
        foreach ($line in ($record -split '\r?\n')) {
            if ([string]::IsNullOrWhiteSpace($line)) {
                continue
            }
            $parts = $line -split ' ', 2
            $fields[$parts[0]] = if ($parts.Count -gt 1) { $parts[1] } else { $null }
        }
        if (-not $fields.ContainsKey('worktree') -or [string]::IsNullOrWhiteSpace($fields['worktree'])) {
            throw 'Git worktree porcelain record is missing its worktree path.'
        }

        $branch = if ($fields.ContainsKey('branch')) { [string] $fields['branch'] } else { $null }
        if ($null -ne $branch -and $branch.StartsWith('refs/heads/', [System.StringComparison]::Ordinal)) {
            $branch = $branch.Substring('refs/heads/'.Length)
        }
        $worktrees += [pscustomobject]@{
            Worktree = [System.IO.Path]::GetFullPath([string] $fields['worktree'])
            Head = if ($fields.ContainsKey('HEAD')) { $fields['HEAD'] } else { $null }
            Branch = $branch
            Detached = $fields.ContainsKey('detached')
            Prunable = if ($fields.ContainsKey('prunable')) { $fields['prunable'] } else { $null }
        }
    }
    return ,$worktrees
}

function Get-EngineeringOrdinalUniqueStrings {
    [CmdletBinding()]
    param([string[]] $Values)

    $unique = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::Ordinal)
    foreach ($value in $Values) {
        if (-not [string]::IsNullOrWhiteSpace($value)) {
            [void]$unique.Add($value.Trim())
        }
    }
    $result = [string[]]@($unique)
    [array]::Sort($result, [System.StringComparer]::Ordinal)
    return ,$result
}

function Invoke-EngineeringGitCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string[]] $Arguments,
        [Parameter(Mandatory = $true)][string] $WorkingDirectory,
        [scriptblock] $CommandInvoker,
        [hashtable] $EnvironmentVariables = @{}
    )

    $result = if ($null -eq $CommandInvoker) {
        Invoke-EngineeringNativeCommand -File 'git' -Arguments $Arguments -WorkingDirectory $WorkingDirectory -EnvironmentVariables $EnvironmentVariables
    } else {
        & $CommandInvoker -File 'git' -Arguments $Arguments -WorkingDirectory $WorkingDirectory -EnvironmentVariables $EnvironmentVariables
    }
    if ($null -eq $result) {
        throw "Git command returned no result: git $($Arguments -join ' ')."
    }
    if ([int]$result.ExitCode -ne 0) {
        $stderr = ([string] $result.StdErr).Trim()
        throw "Git command failed: git $($Arguments -join ' ') (exit $($result.ExitCode)): $stderr"
    }
    return $result
}

function ConvertTo-EngineeringGitAbsolutePath {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][string] $BasePath
    )

    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }
    return [System.IO.Path]::GetFullPath((Join-Path $BasePath $Path))
}

function Get-GitRepositoryContext {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [string] $RemoteName = 'origin',
        [scriptblock] $CommandInvoker = $null
    )

    if ([string]::IsNullOrWhiteSpace($RepositoryPath)) {
        throw 'RepositoryPath is required.'
    }
    if ([string]::IsNullOrWhiteSpace($RemoteName)) {
        throw 'RemoteName is required.'
    }
    $workingDirectory = [System.IO.Path]::GetFullPath($RepositoryPath)
    $repositoryRootResult = Invoke-EngineeringGitCommand -Arguments @('rev-parse', '--show-toplevel') -WorkingDirectory $workingDirectory -CommandInvoker $CommandInvoker
    $repositoryRoot = ConvertTo-EngineeringGitAbsolutePath -Path ([string] $repositoryRootResult.StdOut).Trim() -BasePath $workingDirectory

    $commonDirectoryResult = Invoke-EngineeringGitCommand -Arguments @('rev-parse', '--git-common-dir') -WorkingDirectory $workingDirectory -CommandInvoker $CommandInvoker
    $gitCommonDirectory = ConvertTo-EngineeringGitAbsolutePath -Path ([string] $commonDirectoryResult.StdOut).Trim() -BasePath $repositoryRoot

    $branchResult = Invoke-EngineeringGitCommand -Arguments @('branch', '--show-current') -WorkingDirectory $workingDirectory -CommandInvoker $CommandInvoker
    $currentBranch = ([string] $branchResult.StdOut).Trim()
    if ([string]::IsNullOrWhiteSpace($currentBranch)) {
        throw 'Git repository is on a detached HEAD; a branch is required for claim or resume.'
    }

    $remoteResult = Invoke-EngineeringGitCommand -Arguments @('remote', 'get-url', $RemoteName) -WorkingDirectory $workingDirectory -CommandInvoker $CommandInvoker
    $remoteUrl = ([string] $remoteResult.StdOut).Trim()
    if ([string]::IsNullOrWhiteSpace($remoteUrl)) {
        throw "Git remote '$RemoteName' has no URL."
    }

    $worktreeResult = Invoke-EngineeringGitCommand -Arguments @('worktree', 'list', '--porcelain') -WorkingDirectory $workingDirectory -CommandInvoker $CommandInvoker
    $branchResult = Invoke-EngineeringGitCommand -Arguments @('for-each-ref', '--format=%(refname:short)', 'refs/heads', "refs/remotes/$RemoteName") -WorkingDirectory $workingDirectory -CommandInvoker $CommandInvoker
    $branches = Get-EngineeringOrdinalUniqueStrings -Values (([string] $branchResult.StdOut) -split '\r?\n')

    return [pscustomobject]@{
        RepositoryRoot = $repositoryRoot
        GitCommonDirectory = $gitCommonDirectory
        CurrentWorktree = $repositoryRoot
        CurrentBranch = $currentBranch
        RemoteName = $RemoteName
        RemoteUrl = $remoteUrl
        RepositoryKey = ConvertTo-EngineeringRepositoryKey -RemoteUrl $remoteUrl
        Worktrees = @(ConvertFrom-EngineeringWorktreePorcelain -Text ([string] $worktreeResult.StdOut))
        Branches = $branches
    }
}

function Get-EngineeringRemoteHeads {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Context,
        [scriptblock] $CommandInvoker = $null
    )

    $result = Invoke-EngineeringGitCommand -Arguments @('ls-remote', '--heads', $Context.RemoteName) -WorkingDirectory $Context.CurrentWorktree -CommandInvoker $CommandInvoker -EnvironmentVariables @{ GIT_TERMINAL_PROMPT = '0' }
    $heads = @()
    foreach ($line in (([string] $result.StdOut) -split '\r?\n')) {
        if ([string]::IsNullOrWhiteSpace($line)) {
            continue
        }
        if ($line -notmatch '^[0-9a-fA-F]+\s+refs/heads/(?<branch>.+)$') {
            throw "Git remote-head output is invalid: '$line'."
        }
        $heads += $Matches['branch']
    }
    return (Get-EngineeringOrdinalUniqueStrings -Values $heads)
}
