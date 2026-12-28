Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

# Tests for the `commit` and `refresh-change` commands. They run the real CLI and real git against a disposable store with a
# local bare remote, so they run on Linux and on Windows (pwsh or Windows PowerShell with git on PATH).

$script:CliPath = Join-Path (Split-Path -Parent $PSScriptRoot) 'engineering-memory.ps1'
$script:HostPath = (Get-Process -Id $PID).Path
$script:Vault = 'companies/acme/projects/portable'
$script:TempDirectories = New-Object 'System.Collections.Generic.List[string]'
$script:SavedEnvironment = @{}

function New-TempDirectoryPath {
    $path = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
    $script:TempDirectories.Add($path)
    return $path
}

function Invoke-Git {
    param([Parameter(Mandatory = $true)][string] $Directory, [Parameter(ValueFromRemainingArguments = $true)][string[]] $Arguments)
    $output = & git -C $Directory @Arguments 2>&1
    if ($LASTEXITCODE -ne 0) { throw "git $($Arguments -join ' ') failed: $output" }
    return @($output | ForEach-Object { [string]$_ })
}

function Invoke-CommitCli {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [Parameter(Mandatory = $true)][string[]] $Arguments)
    $output = @(& $script:HostPath -NoProfile -File $script:CliPath @Arguments -MemoryRoot $Fixture.Root -AllowTestRoot 2>&1 | ForEach-Object { [string]$_ })
    $exitCode = $LASTEXITCODE
    $resultLines = @($output | Where-Object { $_ -like 'ENGINEERING_MEMORY_RESULT *' })
    if ($resultLines.Count -ne 1) { throw "CLI emitted $($resultLines.Count) result lines. Output: $($output -join "`n")" }
    return [pscustomobject]@{ ExitCode = $exitCode; Output = ($output -join "`n"); Result = $resultLines[0] }
}

function Assert-CliSucceeded {
    param([Parameter(Mandatory = $true)] $Run)
    if ($Run.ExitCode -ne 0) { throw "CLI failed with exit $($Run.ExitCode). Output: $($Run.Output)" }
}

function Write-Proposal {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [string] $Name, [string] $SourceTaskId, [string] $Body = 'Body')
    $folder = Join-Path $Fixture.Root ($script:Vault + '/learning-proposals')
    [void][IO.Directory]::CreateDirectory($folder)
    $text = "<!-- engineering-memory:learning-proposal:start`n{`"sourceTaskId`": `"$SourceTaskId`", `"proposalId`": `"$Name`"}`nengineering-memory:learning-proposal:end -->`n`n$Body`n"
    [IO.File]::WriteAllText((Join-Path $folder ($Name + '.md')), $text, (New-Object Text.UTF8Encoding($false)))
}

function Get-HeadFiles {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture)
    return @(Invoke-Git $Fixture.Root show '--name-only' '--format=' HEAD | Where-Object { $_ })
}

function Get-StatusPaths {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture)
    return @(Invoke-Git $Fixture.Root status '--porcelain=v1' '--untracked-files=all' | Where-Object { $_ } | ForEach-Object { $_.Substring(3) })
}

# A registered project with two claimed tasks (CLI-12 and CLI-13), committed and, unless -NoRemote,
# pushed to a local bare remote that tracks main.
function New-CommitFixture {
    param([switch] $NoRemote, [string] $Provider = 'local')

    $fixture = [pscustomobject]@{ Root = (New-TempDirectoryPath); Repository = (New-TempDirectoryPath); Remote = (New-TempDirectoryPath) }
    Invoke-Git ([IO.Path]::GetTempPath()) init '-q' '-b' main $fixture.Repository | Out-Null
    Invoke-Git $fixture.Repository remote add origin 'https://github.com/example/portable-fixture.git' | Out-Null
    Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'init'))
    Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'register-company', '-CompanyId', 'acme', '-DisplayName', 'Acme'))
    Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'register-project', '-RepositoryPath', $fixture.Repository, '-CompanyId', 'acme', '-ProjectId', 'portable', '-DisplayName', 'Portable', '-Provider', $Provider))
    foreach ($task in @(@('CLI-12', 'Stable gateway', 'gateway'), @('CLI-13', 'Other cleanup', 'cleanup'))) {
        $worktree = New-TempDirectoryPath
        Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'start', '-RepositoryPath', $fixture.Repository, '-TaskId', $task[0], '-Title', $task[1], '-Keywords', $task[2], '-Branch', ('feature/' + $task[0].ToLowerInvariant()), '-Worktree', $worktree, '-SkipProvider'))
    }
    Invoke-Git $fixture.Root init '-q' '-b' main | Out-Null
    Invoke-Git $fixture.Root add '-A' | Out-Null
    Invoke-Git $fixture.Root commit '-q' '-m' 'fixture' | Out-Null
    Invoke-Git $fixture.Root branch '-M' main | Out-Null
    if (-not $NoRemote) {
        Invoke-Git ([IO.Path]::GetTempPath()) init '-q' '--bare' '-b' main $fixture.Remote | Out-Null
        Invoke-Git $fixture.Root remote add origin $fixture.Remote | Out-Null
        Invoke-Git $fixture.Root push '-q' '-u' origin main | Out-Null
    }
    return $fixture
}

function Set-TaskSummary {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [string] $TaskId, [string] $Value)
    Assert-CliSucceeded (Invoke-CommitCli $Fixture @('-Command', 'set', '-RepositoryPath', $Fixture.Repository, '-TaskId', $TaskId, '-Section', 'summary', '-Value', $Value))
}

function Push-FromOtherClone {
    # Another session pushes a commit that edits one file, so the local branch falls behind.
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [string] $RelativePath, [string] $Line)
    $clone = New-TempDirectoryPath
    Invoke-Git ([IO.Path]::GetTempPath()) clone '-q' $Fixture.Remote $clone | Out-Null
    [IO.File]::AppendAllText((Join-Path $clone $RelativePath), ($Line + "`n"))
    Invoke-Git $clone add '-A' | Out-Null
    Invoke-Git $clone commit '-q' '-m' 'other session' | Out-Null
    Invoke-Git $clone push '-q' | Out-Null
    return @(Invoke-Git $clone rev-parse HEAD)[0]
}

# A fake gh that answers `auth` and `pr view <id>` from <folder>/<id>.json, and fails when that file is missing.
function New-FakeGh {
    $folder = New-TempDirectoryPath
    [void][IO.Directory]::CreateDirectory($folder)
    $encoding = New-Object Text.UTF8Encoding($false)
    $script = Join-Path $folder 'fake-gh.ps1'
    [IO.File]::WriteAllText($script, @'
if ($args[0] -eq 'auth') { exit 0 }
$answer = Join-Path $PSScriptRoot ([string]$args[2] + '.json')
if ($args[0] -eq 'pr' -and (Test-Path -LiteralPath $answer)) { [Console]::Out.Write([IO.File]::ReadAllText($answer)); exit 0 }
[Console]::Error.Write('private provider detail')
exit 1
'@, $encoding)
    if ([IO.Path]::DirectorySeparatorChar -eq '/') {
        $wrapper = Join-Path $folder 'gh'
        [IO.File]::WriteAllText($wrapper, "#!/bin/sh`nexec '$script:HostPath' -NoProfile -File '$script' `"`$@`"`n", $encoding)
        & chmod '+x' $wrapper
    } else {
        [IO.File]::WriteAllText((Join-Path $folder 'gh.cmd'), "@echo off`r`n`"$script:HostPath`" -NoProfile -ExecutionPolicy Bypass -File `"$script`" %*`r`n", $encoding)
    }
    return $folder
}

function Set-FakeChange {
    param([string] $Folder, [string] $Id, [ValidateSet('OPEN', 'MERGED', 'CLOSED')][string] $State)
    $ended = if ($State -eq 'OPEN') { $null } else { '2026-08-17T12:00:00Z' }
    $change = [ordered]@{
        number = [int]$Id; url = "https://github.com/example/portable-fixture/pull/$Id"; state = $State; isDraft = $false
        headRefName = "feature/cli-$Id"; title = "Change $Id"; body = 'Body'; updatedAt = '2026-08-17T12:00:00Z'
        mergedAt = $(if ($State -eq 'MERGED') { $ended } else { $null }); closedAt = $ended
    }
    [IO.File]::WriteAllText((Join-Path $Folder ($Id + '.json')), ($change | ConvertTo-Json -Compress), (New-Object Text.UTF8Encoding($false)))
}

Describe 'engineering-memory commit command' {
    BeforeAll {
        # Isolate git from the person's own config (hooks, signing) and give it a fixed identity.
        $script:IsolatedGitConfig = Join-Path (New-TempDirectoryPath) 'gitconfig'
        [void][IO.Directory]::CreateDirectory((Split-Path -Parent $script:IsolatedGitConfig))
        [IO.File]::WriteAllText($script:IsolatedGitConfig, '')
        $variables = @{
            GIT_CONFIG_GLOBAL = $script:IsolatedGitConfig; GIT_CONFIG_NOSYSTEM = '1'
            GIT_AUTHOR_NAME = 'Fixture'; GIT_AUTHOR_EMAIL = 'fixture@example.test'
            GIT_COMMITTER_NAME = 'Fixture'; GIT_COMMITTER_EMAIL = 'fixture@example.test'
        }
        # On WSL, PATH carries the Windows folders (/mnt/...), and every git lookup scans them. The engine drops
        # them for itself; the test process does the same.
        if ([IO.Path]::DirectorySeparatorChar -eq '/') {
            $variables['PATH'] = (@($env:PATH -split ':' | Where-Object { $_ -and -not $_.StartsWith('/mnt/', [StringComparison]::Ordinal) }) -join ':')
        }
        foreach ($name in $variables.Keys) {
            $script:SavedEnvironment[$name] = [Environment]::GetEnvironmentVariable($name)
            [Environment]::SetEnvironmentVariable($name, $variables[$name])
        }
    }

    AfterAll {
        foreach ($name in $script:SavedEnvironment.Keys) { [Environment]::SetEnvironmentVariable($name, $script:SavedEnvironment[$name]) }
        $temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd([char[]]@('\', '/'))
        foreach ($path in $script:TempDirectories.ToArray()) {
            $full = [IO.Path]::GetFullPath($path)
            if ((Split-Path -Parent $full) -ne $temp -or (Split-Path -Leaf $full) -notmatch '^[0-9a-f-]{36}$') { throw "Refusing unsafe fixture cleanup: $full" }
            if (Test-Path -LiteralPath $full) { Remove-Item -LiteralPath $full -Recurse -Force }
        }
    }

    It 'commits only this task''s record and proposals, leaves other sessions'' changes, and pushes' {
        $fixture = New-CommitFixture
        Set-TaskSummary $fixture 'CLI-12' 'Gateway summary'
        Set-TaskSummary $fixture 'CLI-13' 'Cleanup summary'
        Write-Proposal $fixture 'P1' 'CLI-13' 'Example text: "sourceTaskId": "CLI-12"'
        Write-Proposal $fixture 'P2' 'CLI-12'
        # Another session has already staged its own work. It must stay staged and untouched.
        Invoke-Git $fixture.Root add '--' "$script:Vault/active/CLI-13.md" "$script:Vault/learning-proposals/P1.md" | Out-Null
        $otherRecord = [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/CLI-13.md"))

        $run = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'gateway done')

        Assert-CliSucceeded $run
        $run.Result | Should Match 'committed=\d+ pushed=yes exit=0'
        @(Invoke-Git $fixture.Root log '-1' '--format=%s')[0] | Should Be 'CLI-12: gateway done'
        $head = Get-HeadFiles $fixture
        $head -contains "$script:Vault/active/CLI-12.md" | Should Be $true
        $head -contains "$script:Vault/learning-proposals/P2.md" | Should Be $true
        $head -contains "$script:Vault/active/CLI-13.md" | Should Be $false
        $head -contains "$script:Vault/learning-proposals/P1.md" | Should Be $false
        $staged = @(Invoke-Git $fixture.Root diff '--cached' '--name-only')
        $staged -contains "$script:Vault/active/CLI-13.md" | Should Be $true
        $staged -contains "$script:Vault/learning-proposals/P1.md" | Should Be $true
        [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/CLI-13.md")) | Should Be $otherRecord
        @(Invoke-Git $fixture.Remote rev-parse main)[0] | Should Be @(Invoke-Git $fixture.Root rev-parse HEAD)[0]
    }

    It 'keeps both sides of a staged rename when the record moves to closed' {
        $fixture = New-CommitFixture
        Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'close', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Outcome', 'cancelled', '-Reason', 'Fixture move'))
        Invoke-Git $fixture.Root add '-A' '--' "$script:Vault/active/CLI-12.md" "$script:Vault/closed" | Out-Null

        $run = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'closed')

        Assert-CliSucceeded $run
        $tree = @(Invoke-Git $fixture.Root ls-tree '-r' '--name-only' HEAD)
        $tree -contains "$script:Vault/active/CLI-12.md" | Should Be $false
        @($tree | Where-Object { $_ -match ('^' + [regex]::Escape($script:Vault) + '/closed/\d{4}/CLI-12\.md$') }).Count | Should Be 1
        $tree -contains "$script:Vault/active/CLI-13.md" | Should Be $true
        @(Get-StatusPaths $fixture | Where-Object { $_ -like '*CLI-12*' }).Count | Should Be 0
    }

    It 'leaves the commit local when the store has no upstream' {
        $fixture = New-CommitFixture -NoRemote
        Set-TaskSummary $fixture 'CLI-12' 'Gateway summary'

        $run = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'local only')

        Assert-CliSucceeded $run
        $run.Result | Should Match 'committed=\d+ pushed=no exit=0'
        $run.Output | Should Match 'No upstream branch'
        @(Invoke-Git $fixture.Root log '-1' '--format=%s')[0] | Should Be 'CLI-12: local only'
    }

    It 'reports nothing to commit when this task has no changes' {
        $fixture = New-CommitFixture
        Set-TaskSummary $fixture 'CLI-13' 'Cleanup summary'
        # set also regenerates active-work.md, which belongs to every task; commit it out of the way first.
        Invoke-Git $fixture.Root add '-A' '--' "$script:Vault/active-work.md" | Out-Null
        if (@(Invoke-Git $fixture.Root diff '--cached' '--name-only').Count -gt 0) { Invoke-Git $fixture.Root commit '-q' '-m' 'index' | Out-Null; Invoke-Git $fixture.Root push '-q' | Out-Null }
        $before = @(Invoke-Git $fixture.Root rev-parse HEAD)[0]

        $run = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12')

        Assert-CliSucceeded $run
        $run.Result | Should Not Match 'committed='
        $run.Result | Should Match 'pushed=no exit=0'
        $run.Output | Should Match 'Nothing to commit for CLI-12'
        @(Invoke-Git $fixture.Root rev-parse HEAD)[0] | Should Be $before
        Get-StatusPaths $fixture | Should Be "$script:Vault/active/CLI-13.md"
    }

    It 'reports a failed push and pushes the waiting commit on the next run' {
        $fixture = New-CommitFixture
        Invoke-Git $fixture.Root remote set-url origin (Join-Path (New-TempDirectoryPath) 'missing.git') | Out-Null
        Set-TaskSummary $fixture 'CLI-12' 'Gateway summary'

        $failed = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'waiting')

        $failed.ExitCode | Should Not Be 0
        $failed.Result | Should Match 'reason=store-push-failed'
        @(Invoke-Git $fixture.Root log '-1' '--format=%s')[0] | Should Be 'CLI-12: waiting'

        Invoke-Git $fixture.Root remote set-url origin $fixture.Remote | Out-Null
        $retry = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12')

        Assert-CliSucceeded $retry
        $retry.Result | Should Match 'pushed=yes exit=0'
        @(Invoke-Git $fixture.Remote rev-parse main)[0] | Should Be @(Invoke-Git $fixture.Root rev-parse HEAD)[0]
    }

    It 'rebases onto a moved remote and pushes, keeping other sessions'' edits uncommitted' {
        $fixture = New-CommitFixture
        $otherCommit = Push-FromOtherClone $fixture 'README.md' 'Another session wrote this.'
        Set-TaskSummary $fixture 'CLI-12' 'Gateway summary'
        Set-TaskSummary $fixture 'CLI-13' 'Cleanup summary'
        $otherRecord = [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/CLI-13.md"))

        $run = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'after rebase')

        Assert-CliSucceeded $run
        $run.Result | Should Match 'pushed=yes exit=0'
        @(Invoke-Git $fixture.Remote rev-parse main)[0] | Should Be @(Invoke-Git $fixture.Root rev-parse HEAD)[0]
        @(Invoke-Git $fixture.Root rev-parse HEAD~1)[0] | Should Be $otherCommit
        Get-StatusPaths $fixture | Should Be "$script:Vault/active/CLI-13.md"
        [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/CLI-13.md")) | Should Be $otherRecord
    }

    It 'stops before pushing when putting back other sessions'' edits conflicts' {
        $fixture = New-CommitFixture
        $otherCommit = Push-FromOtherClone $fixture "$script:Vault/active/CLI-13.md" 'Remote line.'
        [IO.File]::AppendAllText((Join-Path $fixture.Root "$script:Vault/active/CLI-13.md"), "Local uncommitted line.`n")
        Set-TaskSummary $fixture 'CLI-12' 'Gateway summary'

        $run = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'conflict')

        $run.ExitCode | Should Not Be 0
        $run.Result | Should Match 'reason=store-autostash-conflict'
        @(Invoke-Git $fixture.Remote rev-parse main)[0] | Should Be $otherCommit
        @(Invoke-Git $fixture.Root stash list).Count | Should BeGreaterThan 0
        (Get-Content -Raw -LiteralPath (Join-Path $fixture.Root "$script:Vault/active/CLI-13.md")) | Should Match 'Local uncommitted line'
    }

    It 'refresh-change names each finished record it saved, so commit can push it, and exits 4 when one is left' {
        $fixture = New-CommitFixture -Provider 'github'
        $gh = New-FakeGh
        $savedPath = $env:PATH
        $env:PATH = $gh + [IO.Path]::PathSeparator + $env:PATH
        try {
            foreach ($id in @('12', '13')) {
                Set-FakeChange $gh $id 'OPEN'
                Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'set-change', '-RepositoryPath', $fixture.Repository, '-TaskId', "CLI-$id", '-ChangeId', $id))
                Assert-CliSucceeded (Invoke-CommitCli $fixture @('-Command', 'close', '-RepositoryPath', $fixture.Repository, '-TaskId', "CLI-$id", '-Outcome', 'completed', '-Reason', 'Finished early'))
            }
            Set-FakeChange $gh '12' 'MERGED'
            [IO.File]::Delete((Join-Path $gh '13.json'))

            $partial = Invoke-CommitCli $fixture @('-Command', 'refresh-change', '-RepositoryPath', $fixture.Repository)
            $commit = Invoke-CommitCli $fixture @('-Command', 'commit', '-RepositoryPath', $fixture.Repository, '-TaskId', 'CLI-12', '-Value', 'refreshed')
            Set-FakeChange $gh '13' 'CLOSED'
            $rest = Invoke-CommitCli $fixture @('-Command', 'refresh-change', '-RepositoryPath', $fixture.Repository)
        } finally { $env:PATH = $savedPath }

        $partial.ExitCode | Should Be 4
        $partial.Result | Should Match 'reason=refresh-incomplete'
        $partial.Output | Should Match '(?m)^CLI-12: open to merged$'
        $partial.Output | Should Match 'Could not refresh: CLI-13\.'
        $partial.Output | Should Not Match 'private provider detail'
        $commit.Result | Should Match 'pushed=yes exit=0'
        @(Get-HeadFiles $fixture | Where-Object { $_ -match '/completed/\d{4}/CLI-12\.md$' }).Count | Should Be 1
        $rest.ExitCode | Should Be 0
        $rest.Output | Should Match '(?m)^CLI-13: open to closed$'
    }
}
