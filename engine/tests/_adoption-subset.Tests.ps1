Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$script:CliPath = Join-Path (Split-Path -Parent $PSScriptRoot) 'engineering-memory.ps1'
$script:EngineRoot = Split-Path -Parent $script:CliPath
$script:CliFixtures = New-Object 'System.Collections.Generic.List[object]'
$script:GitPath = (Get-Command git.exe -ErrorAction Stop).Source
$script:GitDirectory = Split-Path -Parent $script:GitPath
$script:WindowsPowerShell = (Get-Command powershell.exe -ErrorAction Stop).Source

function Quote-CliArgument {
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string] $Value)
    return '"' + ($Value -replace '(\\*)"', '$1$1\"' -replace '(\\+)$', '$1$1') + '"'
}

function New-CliFixture {
    param([switch] $CopyEngine)

    $root = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
    $repository = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
    $fakeBin = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
    New-Item -ItemType Directory -Path $root, $repository, $fakeBin | Out-Null
    if ($CopyEngine) { Copy-Item -LiteralPath $script:EngineRoot -Destination (Join-Path $root 'engine') -Recurse }
    & git.exe -C $repository init -b main | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Disposable repository initialization failed.' }
    & git.exe -C $repository remote add origin 'https://github.com/example/portable-memory-fixture.git'
    if ($LASTEXITCODE -ne 0) { throw 'Disposable repository remote setup failed.' }

    $statePath = Join-Path ([IO.Path]::GetTempPath()) (([guid]::NewGuid().ToString()) + '.state')
    $branchPath = Join-Path ([IO.Path]::GetTempPath()) (([guid]::NewGuid().ToString()) + '.branch')
    $logPath = Join-Path ([IO.Path]::GetTempPath()) (([guid]::NewGuid().ToString()) + '.args')
    [IO.File]::WriteAllText($statePath, 'open', (New-Object Text.UTF8Encoding($false)))
    [IO.File]::WriteAllText($branchPath, 'main', (New-Object Text.UTF8Encoding($false)))
$fakeScript = @'
param([Parameter(ValueFromRemainingArguments = $true)][string[]] $Received)
[IO.File]::AppendAllText($env:FAKE_GH_LOG, (($Received -join ' ') + [Environment]::NewLine), (New-Object Text.UTF8Encoding($false)))
$joined = $Received -join ' '
$state = [IO.File]::ReadAllText($env:FAKE_GH_STATE).Trim()
if ($joined -like 'auth status --hostname *') { exit 0 }
if ($joined -like 'api --hostname * --paginate --slurp *') {
    if ($state -eq 'race') {
        [void][IO.Directory]::CreateDirectory($env:FAKE_GH_BARRIER)
        [IO.File]::WriteAllText((Join-Path $env:FAKE_GH_BARRIER ($PID.ToString() + '.ready')), 'ready', (New-Object Text.UTF8Encoding($false)))
        $stopwatch = [Diagnostics.Stopwatch]::StartNew()
        while (@(Get-ChildItem -LiteralPath $env:FAKE_GH_BARRIER -Filter '*.ready').Count -lt 2 -and $stopwatch.Elapsed.TotalSeconds -lt 20) {
            Start-Sleep -Milliseconds 25
        }
        if (@(Get-ChildItem -LiteralPath $env:FAKE_GH_BARRIER -Filter '*.ready').Count -lt 2) {
            [Console]::Error.Write('fake gh concurrency barrier timed out')
            exit 92
        }
        if (-not [string]::IsNullOrWhiteSpace($env:FAKE_GH_RELEASE)) {
            $releaseWatch = [Diagnostics.Stopwatch]::StartNew()
            while (-not (Test-Path -LiteralPath $env:FAKE_GH_RELEASE -PathType Leaf) -and $releaseWatch.Elapsed.TotalSeconds -lt 20) {
                Start-Sleep -Milliseconds 25
            }
            if (-not (Test-Path -LiteralPath $env:FAKE_GH_RELEASE -PathType Leaf)) {
                [Console]::Error.Write('fake gh controlled release timed out')
                exit 93
            }
        }
    }
    if ($state -eq 'listed') {
        [Console]::Out.Write('[[{"number":381,"html_url":"https://github.com/example/portable-memory-fixture/pull/381","state":"open","draft":false,"head":{"ref":"feature/cli-12"},"title":"CLI lifecycle","body":"Exact provider body.","updated_at":"2026-08-17T11:00:00Z","merged_at":null,"closed_at":null}]]')
    } else {
        [Console]::Out.Write('[[]]')
    }
    exit 0
}
if ($joined -like 'pr view * --repo * --json *') {
    $branch = [IO.File]::ReadAllText($env:FAKE_GH_BRANCH).Trim()
    if ($state -eq 'merged') {
        [Console]::Out.Write('{"number":381,"url":"https://github.com/example/portable-memory-fixture/pull/381","state":"MERGED","isDraft":false,"headRefName":"__BRANCH__","title":"CLI lifecycle","body":"Exact provider body.","updatedAt":"2026-08-17T12:00:00Z","mergedAt":"2026-08-17T12:00:00Z","closedAt":"2026-08-17T12:00:00Z"}'.Replace('__BRANCH__', $branch))
    } else {
        [Console]::Out.Write('{"number":381,"url":"https://github.com/example/portable-memory-fixture/pull/381","state":"OPEN","isDraft":false,"headRefName":"__BRANCH__","title":"CLI lifecycle","body":"Exact provider body.","updatedAt":"2026-08-17T11:00:00Z","mergedAt":null,"closedAt":null}'.Replace('__BRANCH__', $branch))
    }
    exit 0
}
[Console]::Error.Write('unrecognized fake gh invocation: ' + $joined)
exit 91
'@
    [IO.File]::WriteAllText((Join-Path $fakeBin 'fake-gh.ps1'), $fakeScript, (New-Object Text.UTF8Encoding($false)))
    [IO.File]::WriteAllText((Join-Path $fakeBin 'gh.cmd'), "@echo off`r`n`"$($script:WindowsPowerShell)`" -NoProfile -ExecutionPolicy Bypass -File `"%~dp0fake-gh.ps1`" %*`r`n", (New-Object Text.ASCIIEncoding))
    $fakeGitScript = @'
param([Parameter(ValueFromRemainingArguments = $true)][string[]] $Received)
[IO.File]::AppendAllText($env:FAKE_GIT_LOG, (($Received -join ' ') + [Environment]::NewLine), (New-Object Text.UTF8Encoding($false)))
if ($Received.Count -ge 2 -and $Received[0] -eq 'ls-remote' -and $Received[1] -eq '--heads') {
    if (Test-Path -LiteralPath $env:FAKE_GIT_HEADS -PathType Leaf) {
        [Console]::Out.Write([IO.File]::ReadAllText($env:FAKE_GIT_HEADS, [Text.Encoding]::UTF8))
    }
    exit 0
}
if ($Received.Count -ge 1 -and $Received[0] -eq 'for-each-ref' -and (Test-Path -LiteralPath $env:FAKE_GIT_BRANCHES -PathType Leaf)) {
    [Console]::Out.Write([IO.File]::ReadAllText($env:FAKE_GIT_BRANCHES, [Text.Encoding]::UTF8))
    exit 0
}
& $env:REAL_GIT_PATH @Received
exit $LASTEXITCODE
'@
    [IO.File]::WriteAllText((Join-Path $fakeBin 'fake-git.ps1'), $fakeGitScript, (New-Object Text.UTF8Encoding($false)))
    [IO.File]::WriteAllText((Join-Path $fakeBin 'git.cmd'), "@echo off`r`n`"$($script:WindowsPowerShell)`" -NoProfile -ExecutionPolicy Bypass -File `"%~dp0fake-git.ps1`" %*`r`n", (New-Object Text.ASCIIEncoding))

    $fixture = [pscustomobject]@{
        Root = $root
        Repository = $repository
        FakeBin = $fakeBin
        GhState = $statePath
        GhBranch = $branchPath
        GhLog = $logPath
        GhBarrier = Join-Path $fakeBin 'barrier'
        GitHeads = Join-Path $fakeBin 'remote-heads.txt'
        GitBranches = Join-Path $fakeBin 'branches.txt'
        GitLog = Join-Path $fakeBin 'git.args'
        CodexPath = Join-Path $fakeBin 'codex\AGENTS.md'
        ClaudePath = Join-Path $fakeBin 'claude\CLAUDE.md'
    }
    $script:CliFixtures.Add($fixture)
    return $fixture
}

function Start-CliProcess {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Fixture,
        [Parameter(Mandatory = $true)][string[]] $Arguments,
        [switch] $WithoutGh,
        [hashtable] $EnvironmentVariables = @{}
    )

    $allArguments = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $script:CliPath) + $Arguments
    $start = New-Object Diagnostics.ProcessStartInfo
    $start.FileName = $script:WindowsPowerShell
    $start.Arguments = (($allArguments | ForEach-Object { Quote-CliArgument -Value ([string]$_) }) -join ' ')
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $basePath = $script:GitDirectory + ';' + (Join-Path $env:SystemRoot 'System32')
    $start.EnvironmentVariables['PATH'] = if ($WithoutGh) { $basePath } else { $Fixture.FakeBin + ';' + $basePath }
    $start.EnvironmentVariables['FAKE_GH_STATE'] = $Fixture.GhState
    $start.EnvironmentVariables['FAKE_GH_BRANCH'] = $Fixture.GhBranch
    $start.EnvironmentVariables['FAKE_GH_LOG'] = $Fixture.GhLog
    $start.EnvironmentVariables['FAKE_GH_BARRIER'] = $Fixture.GhBarrier
    $start.EnvironmentVariables['REAL_GIT_PATH'] = $script:GitPath
    $start.EnvironmentVariables['FAKE_GIT_HEADS'] = $Fixture.GitHeads
    $start.EnvironmentVariables['FAKE_GIT_BRANCHES'] = $Fixture.GitBranches
    $start.EnvironmentVariables['FAKE_GIT_LOG'] = $Fixture.GitLog
    foreach ($name in $EnvironmentVariables.Keys) { $start.EnvironmentVariables[$name] = [string]$EnvironmentVariables[$name] }
    $process = New-Object Diagnostics.Process
    $process.StartInfo = $start
    [void]$process.Start()
    return $process
}

function Complete-CliProcess {
    param([Parameter(Mandatory = $true)][Diagnostics.Process] $Process)

    try {
        $stdout = $Process.StandardOutput.ReadToEnd()
        $stderr = $Process.StandardError.ReadToEnd()
        $Process.WaitForExit()
        $exitCode = $Process.ExitCode
    } finally {
        $Process.Dispose()
    }
    $combined = $stdout + $stderr
    $lines = @($combined -split '\r?\n' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
    $resultLines = @($lines | Where-Object { $_ -like 'ENGINEERING_MEMORY_RESULT *' })
    if ($resultLines.Count -ne 1) { throw "CLI emitted $($resultLines.Count) result lines. Output: $combined" }
    if ($lines[-1] -cne $resultLines[0]) { throw "CLI result line was not the final output line. Output: $combined" }
    return [pscustomobject]@{ ExitCode = $exitCode; Output = $combined; Result = $resultLines[0] }
}

function Invoke-Cli {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Fixture,
        [Parameter(Mandatory = $true)][string[]] $Arguments,
        [switch] $WithoutGh,
        [hashtable] $EnvironmentVariables = @{}
    )

    $process = Start-CliProcess -Fixture $Fixture -Arguments $Arguments -WithoutGh:$WithoutGh -EnvironmentVariables $EnvironmentVariables
    return Complete-CliProcess -Process $process
}

function Invoke-TestInit {
    param([pscustomobject] $Fixture)
    return Invoke-Cli -Fixture $Fixture -Arguments @('-Command','init','-MemoryRoot',$Fixture.Root,'-AllowTestRoot')
}

function Register-TestProject {
    param([pscustomobject] $Fixture, [string] $Provider = 'github')
    $companyResult = Invoke-Cli -Fixture $Fixture -Arguments @('-Command','register-company','-MemoryRoot',$Fixture.Root,'-AllowTestRoot','-CompanyId','acme','-DisplayName','Acme')
    if ($companyResult.ExitCode -ne 0) { throw "Test company registration failed: $($companyResult.Output)" }
    return Invoke-Cli -Fixture $Fixture -Arguments @('-Command','register-project','-MemoryRoot',$Fixture.Root,'-AllowTestRoot','-RepositoryPath',$Fixture.Repository,'-CompanyId','acme','-ProjectId','portable','-DisplayName','Portable','-Provider',$Provider)
}

function Disable-CliRemoteHeadQueries {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture)

    $settingsPath = Join-Path $Fixture.Root 'config\settings.json'
    $settings = Get-Content -LiteralPath $settingsPath -Raw | ConvertFrom-Json
    $settings.queryRemoteHeadsBeforeCheck = $false
    [IO.File]::WriteAllText($settingsPath, ($settings | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
}

function Get-CliTaskMetadata {
    param([Parameter(Mandatory = $true)][string] $Path)

    $content = [IO.File]::ReadAllText($Path, [Text.Encoding]::UTF8)
    $match = [regex]::Match($content, '(?s)<!-- engineering-memory:metadata:start\r?\n(?<json>.*?)\r?\nengineering-memory:metadata:end -->')
    if (-not $match.Success) { throw "Task metadata markers were not found in '$Path'." }
    return $match.Groups['json'].Value | ConvertFrom-Json
}

function Assert-CliVaultHasNoCommits {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture)

    $start = New-Object Diagnostics.ProcessStartInfo
    $start.FileName = (Get-Command git.exe -ErrorAction Stop).Source
    $start.Arguments = '-C ' + (Quote-CliArgument -Value ([string]$Fixture.Root)) + ' log'
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $process = New-Object Diagnostics.Process
    $process.StartInfo = $start
    [void]$process.Start()
    $stdout = $process.StandardOutput.ReadToEnd()
    $stderr = $process.StandardError.ReadToEnd()
    $process.WaitForExit()
    try {
        $process.ExitCode | Should Not Be 0
        ($stdout + $stderr) | Should Match 'does not have any commits|unknown revision|bad default revision|ambiguous argument'
    } finally {
        $process.Dispose()
    }
}

function Get-CliFakeGhLog {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture)
    if (-not (Test-Path -LiteralPath $Fixture.GhLog -PathType Leaf)) { return '<no-gh-invocation>' }
    return [IO.File]::ReadAllText($Fixture.GhLog, [Text.Encoding]::UTF8)
}

Describe 'Portable engineering-memory CLI' {
    AfterAll {
        foreach ($fixture in $script:CliFixtures.ToArray()) {
            foreach ($path in @($fixture.Root, $fixture.Repository, $fixture.FakeBin)) {
                $full = [IO.Path]::GetFullPath([string]$path)
                $temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\') + '\'
                if (-not $full.StartsWith($temp, [StringComparison]::OrdinalIgnoreCase) -or (Split-Path -Leaf $full) -notmatch '^[0-9a-f-]{36}$') { throw "Refusing unsafe CLI fixture cleanup: $full" }
                if (Test-Path -LiteralPath $full) {
                    $item = Get-Item -LiteralPath $full -Force
                    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { [IO.Directory]::Delete($full, $false) }
                    else { Remove-Item -LiteralPath $full -Recurse -Force }
                }
            }
            foreach ($path in @($fixture.GhState, $fixture.GhBranch, $fixture.GhLog)) {
                if ((Split-Path -Leaf $path) -match '^[0-9a-f-]{36}\.(state|branch|args)$' -and (Test-Path -LiteralPath $path)) { Remove-Item -LiteralPath $path -Force }
            }
        }
    }

    It 'supports local and explicit skipped live evidence without gh and rejects skipped adoption' {
        $fixture = New-CliFixture
        (Invoke-TestInit $fixture).ExitCode | Should Be 0
        (Register-TestProject $fixture -Provider local).ExitCode | Should Be 0
        $worktree = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
        (Invoke-Cli -Fixture $fixture -WithoutGh -Arguments @('-Command','check','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-50','-Title','Offline command','-Branch','feature/cli-50','-Worktree',$worktree)).Result | Should Match 'warning=live-evidence-skipped'
        (Invoke-Cli -Fixture $fixture -WithoutGh -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-50','-Title','Offline command','-Branch','feature/cli-50','-Worktree',$worktree)).ExitCode | Should Be 0
        (Invoke-Cli -Fixture $fixture -WithoutGh -Arguments @('-Command','reconcile','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository)).Result | Should Match 'warning=live-evidence-skipped'
        $adoption = Invoke-Cli -Fixture $fixture -WithoutGh -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-51','-Title','Invalid adoption','-Branch','feature/cli-51','-Worktree',(Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())),'-SkipProvider','-AdoptExistingChange','-ChangeId','381')
        $adoption.ExitCode | Should Be 5

        $githubFixture = New-CliFixture
        (Invoke-TestInit $githubFixture).ExitCode | Should Be 0
        (Register-TestProject $githubFixture).ExitCode | Should Be 0
        $githubWorktree = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
        $githubCheck = Invoke-Cli -Fixture $githubFixture -WithoutGh -Arguments @('-Command','check','-MemoryRoot',$githubFixture.Root,'-AllowTestRoot','-RepositoryPath',$githubFixture.Repository,'-TaskId','CLI-52','-Title','Skipped provider command','-Branch','feature/cli-52','-Worktree',$githubWorktree,'-SkipProvider')
        $githubCheck.ExitCode | Should Be 0
        $githubCheck.Result | Should Match 'warning=live-evidence-skipped'
        (Invoke-Cli -Fixture $githubFixture -WithoutGh -Arguments @('-Command','claim','-MemoryRoot',$githubFixture.Root,'-AllowTestRoot','-RepositoryPath',$githubFixture.Repository,'-TaskId','CLI-52','-Title','Skipped provider command','-Branch','feature/cli-52','-Worktree',$githubWorktree,'-SkipProvider')).ExitCode | Should Be 0
    }

    It 'adopts its listed target change without suppressing unrelated overlap safety or leaking its body' {
        $fixture = New-CliFixture
        (Invoke-TestInit $fixture).ExitCode | Should Be 0
        (Register-TestProject $fixture).ExitCode | Should Be 0
        $worktree = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
        [IO.File]::WriteAllText($fixture.GhState, 'listed', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GhBranch, 'feature/cli-12', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GitHeads, ("1111111111111111111111111111111111111111`trefs/heads/feature/cli-12`r`n2222222222222222222222222222222222222222`trefs/heads/feature/unrelated`r`n"), (New-Object Text.UTF8Encoding($false)))

        $unrelatedRemote = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-59','-Title','Unrelated remote collision','-Branch','feature/unrelated','-Worktree',(Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())),'-AdoptExistingChange','-ChangeId','381')
        $unrelatedRemote.ExitCode | Should Be 2
        $unrelatedRemote.Result | Should Match 'reason=exact-overlap$'

        $adopted = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-60','-Title','Adopt existing change','-Branch','feature/cli-12','-Worktree',$worktree,'-AdoptExistingChange','-ChangeId','381')

        if ($adopted.ExitCode -ne 0) { throw "adoption failed: $($adopted.Output) gh=$(Get-CliFakeGhLog -Fixture $fixture)" }
        $adopted.ExitCode | Should Be 0
        $adopted.Output | Should Not Match 'Exact provider body'
        $path = Join-Path $fixture.Root 'companies\acme\projects\portable\active\CLI-60.md'
        $metadata = Get-CliTaskMetadata -Path $path
        $metadata.status | Should Be 'change_open'
        $metadata.changeRequest.id | Should Be '381'
        @($metadata.changeRequest.PSObject.Properties.Name) -contains 'body' | Should Be $false
        ([regex]::Matches([IO.File]::ReadAllText($path, [Text.Encoding]::UTF8), [regex]::Escape('Exact provider body.'))).Count | Should Be 1

        $recordCollision = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-61','-Title','Second adoption attempt','-Branch','feature/cli-12','-Worktree',(Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())),'-AdoptExistingChange','-ChangeId','381')
        $recordCollision.ExitCode | Should Be 2
        $recordCollision.Result | Should Match 'reason=exact-overlap$'
        @(Get-ChildItem -LiteralPath (Join-Path $fixture.Root 'companies\acme\projects\portable\active') -Filter '*.md').Count | Should Be 1
    }

    It 'adopts its provider-verified Git branch without suppressing unrelated branch worktree or record conflicts' {
        $fixture = New-CliFixture
        (Invoke-TestInit $fixture).ExitCode | Should Be 0
        (Register-TestProject $fixture).ExitCode | Should Be 0
        [IO.File]::WriteAllText($fixture.GhState, 'listed', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GhBranch, 'feature/cli-12', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GitHeads, "1111111111111111111111111111111111111111`trefs/heads/feature/cli-12`r`n", (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GitBranches, "origin/feature/cli-12`r`nfeature/unrelated`r`n", (New-Object Text.UTF8Encoding($false)))

        $unrelatedBranch = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-62','-Title','Unrelated local branch collision','-Branch','feature/unrelated','-Worktree',(Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())),'-AdoptExistingChange','-ChangeId','381')
        $unrelatedBranch.ExitCode | Should Be 2
        $unrelatedBranch.Output | Should Match 'Overlap exact from git-branch'

        $worktreeCollision = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-63','-Title','Existing worktree collision','-Branch','feature/cli-12','-Worktree',$fixture.Repository,'-AdoptExistingChange','-ChangeId','381')
        $worktreeCollision.ExitCode | Should Be 2
        $worktreeCollision.Output | Should Match 'Overlap exact from git-worktree'

        $worktree = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
        $adopted = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-64','-Title','Adopt provider verified Git branch','-Branch','feature/cli-12','-Worktree',$worktree,'-AdoptExistingChange','-ChangeId','381')
        $adopted.ExitCode | Should Be 0

        $recordCollision = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-64B','-Title','Existing record collision','-Branch','feature/cli-12','-Worktree',(Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())),'-AdoptExistingChange','-ChangeId','381')
        $recordCollision.ExitCode | Should Be 2
        $recordCollision.Output | Should Match 'Overlap exact from active-record'
        @(Get-ChildItem -LiteralPath (Join-Path $fixture.Root 'companies\acme\projects\portable\active') -Filter '*.md').Count | Should Be 1
    }

    It 'lets a successor adopt the change and worktree of a superseded record and nothing more' {
        $fixture = New-CliFixture
        (Invoke-TestInit $fixture).ExitCode | Should Be 0
        (Register-TestProject $fixture).ExitCode | Should Be 0
        [IO.File]::WriteAllText($fixture.GhState, 'listed', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GhBranch, 'feature/cli-12', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GitHeads, "1111111111111111111111111111111111111111`trefs/heads/feature/cli-12`r`n", (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($fixture.GitBranches, "origin/feature/cli-12`r`n", (New-Object Text.UTF8Encoding($false)))

        $worktree = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
        $original = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-70','-Title','Original record','-Branch','feature/cli-12','-Worktree',$worktree,'-AdoptExistingChange','-ChangeId','381')
        $original.ExitCode | Should Be 0
        (Invoke-Cli -Fixture $fixture -Arguments @('-Command','close','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-70','-Outcome','superseded','-Reason','Renamed to CLI-71')).ExitCode | Should Be 0

        & git.exe -C $fixture.Repository -c user.name=Fixture -c user.email=fixture@example.com commit --quiet --allow-empty -m init | Out-Null
        $LASTEXITCODE | Should Be 0
        & git.exe -C $fixture.Repository worktree add --quiet -b feature/cli-12 $worktree | Out-Null
        $LASTEXITCODE | Should Be 0

        $otherWorktree = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-72','-Title','Different worktree','-Branch','feature/cli-12','-Worktree',(Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())),'-AdoptExistingChange','-ChangeId','381')
        $otherWorktree.ExitCode | Should Be 2
        $otherWorktree.Output | Should Match 'Overlap exact from git-worktree'

        $successor = Invoke-Cli -Fixture $fixture -Arguments @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-71','-Title','Successor record','-Branch','feature/cli-12','-Worktree',$worktree,'-AdoptExistingChange','-ChangeId','381')
        if ($successor.ExitCode -ne 0) { throw "successor adoption failed: $($successor.Output)" }
        $successor.ExitCode | Should Be 0
        @(Get-ChildItem -LiteralPath (Join-Path $fixture.Root 'companies\acme\projects\portable\active') -Filter '*.md').Count | Should Be 1
    }

    It 'maps an atomic claim collision after precheck to exact-overlap exit two' {
        $fixture = New-CliFixture
        (Invoke-TestInit $fixture).ExitCode | Should Be 0
        (Register-TestProject $fixture).ExitCode | Should Be 0
        Disable-CliRemoteHeadQueries -Fixture $fixture
        [IO.File]::WriteAllText($fixture.GhState, 'race', (New-Object Text.UTF8Encoding($false)))
        $worktree = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
        $arguments = @('-Command','claim','-MemoryRoot',$fixture.Root,'-AllowTestRoot','-RepositoryPath',$fixture.Repository,'-TaskId','CLI-65','-Title','Concurrent atomic claim','-Branch','feature/cli-65','-Worktree',$worktree)

        $firstProcess = Start-CliProcess -Fixture $fixture -Arguments $arguments
        $secondProcess = Start-CliProcess -Fixture $fixture -Arguments $arguments
        $first = Complete-CliProcess -Process $firstProcess
        $second = Complete-CliProcess -Process $secondProcess

        $exitCodes = @($first.ExitCode, $second.ExitCode) | Sort-Object
        $exitCodes.Count | Should Be 2
        $exitCodes[0] | Should Be 0
        $exitCodes[1] | Should Be 2
        $blocked = @(@($first, $second) | Where-Object { $_.ExitCode -ne 0 })[0]
        $blocked.Result | Should Match 'status=blocked.*exit=2 reason=exact-overlap$'
        @(Get-ChildItem -LiteralPath (Join-Path $fixture.Root 'companies\acme\projects\portable\active') -Filter '*.md').Count | Should Be 1
    }

}
