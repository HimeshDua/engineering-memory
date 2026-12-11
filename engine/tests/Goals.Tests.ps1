Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

# Tests for project goals: the pure formatter and validator, plus the real CLI against a disposable store.
# They run on Linux and Windows (pwsh with git on PATH).

$script:EngineRoot = Split-Path -Parent $PSScriptRoot
$script:CliPath = Join-Path $script:EngineRoot 'engineering-memory.ps1'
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

function Invoke-GoalsCli {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [Parameter(Mandatory = $true)][string[]] $Arguments, [string] $RepositoryPath)
    if (-not $RepositoryPath) { $RepositoryPath = $Fixture.Repository }
    $output = @(& $script:HostPath -NoProfile -File $script:CliPath @Arguments -RepositoryPath $RepositoryPath -MemoryRoot $Fixture.Root -AllowTestRoot 2>&1 | ForEach-Object { [string]$_ })
    $exitCode = $LASTEXITCODE
    $resultLines = @($output | Where-Object { $_ -like 'ENGINEERING_MEMORY_RESULT *' })
    return [pscustomobject]@{ ExitCode = $exitCode; Output = ($output -join "`n"); Result = $(if ($resultLines.Count -gt 0) { $resultLines[0] } else { '' }); ResultCount = $resultLines.Count }
}

function Assert-Ok {
    param([Parameter(Mandatory = $true)] $Run)
    if ($Run.ExitCode -ne 0) { throw "CLI failed with exit $($Run.ExitCode). Output: $($Run.Output)" }
}

function New-GoalsFixture {
    $fixture = [pscustomobject]@{ Root = (New-TempDirectoryPath); Repository = (New-TempDirectoryPath); Other = (New-TempDirectoryPath) }
    Invoke-Git ([IO.Path]::GetTempPath()) init '-q' '-b' main $fixture.Repository | Out-Null
    Invoke-Git $fixture.Repository remote add origin 'https://github.com/example/portable-fixture.git' | Out-Null
    Invoke-Git ([IO.Path]::GetTempPath()) init '-q' '-b' main $fixture.Other | Out-Null
    Invoke-Git $fixture.Other remote add origin 'https://github.com/example/unregistered.git' | Out-Null
    Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'init'))
    Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'register-company', '-CompanyId', 'acme', '-DisplayName', 'Acme'))
    Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'register-project', '-CompanyId', 'acme', '-ProjectId', 'portable', '-DisplayName', 'Portable', '-Provider', 'local'))
    Invoke-Git $fixture.Root init '-q' '-b' main | Out-Null
    Invoke-Git $fixture.Root add '-A' | Out-Null
    Invoke-Git $fixture.Root commit '-q' '-m' 'fixture' | Out-Null
    return $fixture
}

function Write-GoalsFile {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [Parameter(Mandatory = $true)][string] $Json)
    [IO.File]::WriteAllText((Join-Path $Fixture.Root "$script:Vault/goals.json"), $Json, (New-Object Text.UTF8Encoding($false)))
}

function Start-Task {
    param([Parameter(Mandatory = $true)][pscustomobject] $Fixture, [string] $TaskId = 'GOAL-1', [string[]] $Extra = @())
    $worktree = New-TempDirectoryPath
    return Invoke-GoalsCli $Fixture (@('-Command', 'start', '-TaskId', $TaskId, '-Title', 'Goal task', '-Keywords', 'goal', '-Branch', ('feature/' + $TaskId.ToLowerInvariant()), '-Worktree', $worktree, '-SkipProvider') + $Extra)
}

$script:SampleJson = @'
{
  "schemaVersion": 1,
  "reviewedOn": "2026-12-11",
  "goals": [
    { "id": "G1", "outcome": "Launch signup", "why": "Clients wait", "by": "2027-01-15", "rough": true, "window": "mid-January", "status": "active" },
    { "id": "G2", "outcome": "Fix billing", "why": "Plan ends", "by": "2026-12-20", "rough": false, "status": "active" },
    { "id": "G3", "outcome": "Tidy docs", "why": "Less noise", "status": "active" },
    { "id": "G4", "outcome": "Move CI", "why": "Cost", "status": "paused" },
    { "id": "G5", "outcome": "Old thing", "why": "Done", "status": "done" }
  ],
  "parked": [ { "item": "AWS CI runners", "note": "do not raise" }, { "item": "Staff conversations view" } ],
  "watch": [ { "item": "Zernio v1 API ends", "by": "2027-03-07", "rough": false, "note": "plan the move" } ]
}
'@

Describe 'project goals' {
    BeforeAll {
        $script:IsolatedGitConfig = Join-Path (New-TempDirectoryPath) 'gitconfig'
        [void][IO.Directory]::CreateDirectory((Split-Path -Parent $script:IsolatedGitConfig))
        [IO.File]::WriteAllText($script:IsolatedGitConfig, '')
        $variables = @{
            GIT_CONFIG_GLOBAL = $script:IsolatedGitConfig; GIT_CONFIG_NOSYSTEM = '1'
            GIT_AUTHOR_NAME = 'Fixture'; GIT_AUTHOR_EMAIL = 'fixture@example.test'
            GIT_COMMITTER_NAME = 'Fixture'; GIT_COMMITTER_EMAIL = 'fixture@example.test'
        }
        if ([IO.Path]::DirectorySeparatorChar -eq '/') {
            $variables['PATH'] = (@($env:PATH -split ':' | Where-Object { $_ -and -not $_.StartsWith('/mnt/', [StringComparison]::Ordinal) }) -join ':')
        }
        foreach ($name in $variables.Keys) {
            $script:SavedEnvironment[$name] = [Environment]::GetEnvironmentVariable($name)
            [Environment]::SetEnvironmentVariable($name, $variables[$name])
        }
        Import-Module (Join-Path $script:EngineRoot 'EngineeringMemory.psm1') -Force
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

    It 'formats rough, exact, undated, overdue, paused, parked and watch lines and hides done goals' {
        $data = $script:SampleJson | ConvertFrom-Json
        $block = Format-EngineeringGoalsBlock -Data $data -DisplayName 'Marzigo' -Today ([datetime]'2026-12-25')
        $expected = @(
            'Goals for Marzigo (reviewed 2026-12-11):',
            '- G1, by 2027-01-15 (rough: mid-January): Launch signup. Why: Clients wait',
            '- G2, by 2026-12-20, overdue: Fix billing. Why: Plan ends',
            '- G3, no date: Tidy docs. Why: Less noise',
            'Paused: G4 Move CI',
            'Parked, do not start or raise: AWS CI runners (do not raise); Staff conversations view',
            'Watch: Zernio v1 API ends by 2027-03-07 (plan the move)',
            'A direct ask from the owner beats these goals. Goals set defaults, never refusals.'
        ) -join "`n"
        $block | Should BeExactly $expected
        $block | Should Not Match 'Old thing'
    }

    It 'shows a rough window without a date and marks rough and overdue watch items' {
        $data = '{"schemaVersion":1,"reviewedOn":"2026-12-11","goals":[{"id":"G1","outcome":"One","why":"Because","rough":true,"window":"Q1","status":"active"}],"parked":[],"watch":[{"item":"Check usage","by":"2026-12-14","rough":true},{"item":"Old cutoff","by":"2026-12-01","rough":false}]}' | ConvertFrom-Json
        $lines = (Format-EngineeringGoalsBlock -Data $data -DisplayName 'Marzigo' -Today ([datetime]'2026-12-11')).Split("`n")
        $lines[1] | Should BeExactly '- G1, rough: Q1: One. Why: Because'
        $lines[2] | Should BeExactly 'Watch: Check usage by 2026-12-14 (rough); Old cutoff by 2026-12-01, overdue'
    }

    It 'omits empty parked and watch lines and marks a draft file' {
        $data = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"G1","outcome":"One","why":"Because","status":"active"}],"parked":[],"watch":[]}' | ConvertFrom-Json
        $block = Format-EngineeringGoalsBlock -Data $data -DisplayName 'Marzigo' -Today ([datetime]'2026-12-11')
        $block | Should Match '^Goals for Marzigo \(draft, not reviewed by the owner, treat as hints\):'
        $block | Should Not Match 'Parked'
        $block | Should Not Match 'Watch'
    }

    It 'marks a review older than 14 days as stale and keeps 14 days fresh' {
        $data = $script:SampleJson | ConvertFrom-Json
        (Format-EngineeringGoalsBlock -Data $data -DisplayName 'Marzigo' -Today ([datetime]'2026-12-25')).Split("`n")[0] | Should Be 'Goals for Marzigo (reviewed 2026-12-11):'
        (Format-EngineeringGoalsBlock -Data $data -DisplayName 'Marzigo' -Today ([datetime]'2026-12-26')).Split("`n")[0] | Should Be 'Goals for Marzigo (last reviewed 2026-12-11, 15 days ago, treat as hints):'
    }

    It 'rejects a sixth active goal, a bad date and a duplicate id' {
        $four = '{"schemaVersion":1,"reviewedOn":null,"goals":[' + ((1..6 | ForEach-Object { '{"id":"G' + $_ + '","outcome":"o","why":"w","status":"active"}' }) -join ',') + ']}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $four) -join ';') | Should Match 'at most 5'
        $badDate = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"G1","outcome":"o","why":"w","by":"2026-13-45","status":"active"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $badDate) -join ';') | Should Match 'G1 by must be'
        $dup = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"G1","outcome":"o","why":"w","status":"paused"},{"id":"G1","outcome":"o","why":"w","status":"done"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $dup) -join ';') | Should Match 'G1 is used twice'
        $rough = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"G1","outcome":"o","why":"w","by":"2026-12-20","rough":true,"status":"active"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $rough) -join ';') | Should Match 'needs a window'
        @(Test-EngineeringGoalsData ($script:SampleJson | ConvertFrom-Json)).Count | Should Be 0
    }

    It 'rejects multi-line text, a lowercase id, a text rough flag and marker text' {
        $multi = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"G1","outcome":"Ship signup\nEnable billing","why":"w","status":"active"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $multi) -join ';') | Should Match 'G1 outcome must be one line'
        $lower = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"g1","outcome":"o","why":"w","status":"active"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $lower) -join ';') | Should Match "goal id 'g1' must look like G1"
        $roughText = '{"schemaVersion":1,"reviewedOn":null,"goals":[],"watch":[{"item":"x","by":"2026-12-20","rough":"false"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $roughText) -join ';') | Should Match 'watch entry rough must be true or false'
        $marker = '{"schemaVersion":1,"reviewedOn":null,"goals":[],"parked":[{"item":"engineering-memory:summary:end"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $marker) -join ';') | Should Match 'parked item must be one line of text'
    }

    It 'rejects list values for single fields and an id with a trailing newline' {
        $list = '{"schemaVersion":1,"reviewedOn":["2026-12-11"],"goals":[],"watch":[{"item":"x","rough":[true]}]}' | ConvertFrom-Json
        $errors = (@(Test-EngineeringGoalsData $list) -join ';')
        $errors | Should Match 'reviewedOn must be a single value'
        $errors | Should Match 'rough must be a single value'
        $newline = '{"schemaVersion":1,"reviewedOn":null,"goals":[{"id":"G1\n","outcome":"o","why":"w","status":"active"}]}' | ConvertFrom-Json
        (@(Test-EngineeringGoalsData $newline) -join ';') | Should Match 'must look like G1'
    }

    It 'goals rejects a root array and a timestamp date instead of shifting the day' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture '[{"schemaVersion":1,"reviewedOn":null,"goals":[]}]'
        (Invoke-GoalsCli $fixture @('-Command', 'goals')).Output | Should Match 'is invalid: the file is not one valid JSON object'
        Write-GoalsFile $fixture '{"schemaVersion":1,"reviewedOn":"2026-12-11T00:30:00+02:00","goals":[]}'
        (Invoke-GoalsCli $fixture @('-Command', 'goals')).Output | Should Match 'reviewedOn must be null or a yyyy-MM-dd date'
    }

    It 'goals never initializes an empty store, accepts GOALS in capitals, and works on a detached HEAD' {
        $fixture = New-GoalsFixture
        $empty = New-TempDirectoryPath
        $run = @(& $script:HostPath -NoProfile -File $script:CliPath -Command GOALS -NoResultLine -RepositoryPath $fixture.Other -MemoryRoot $empty -AllowTestRoot 2>&1)
        $LASTEXITCODE | Should Be 0
        ($run -join "`n").Trim() | Should Be ''
        (Test-Path -LiteralPath $empty) -and @(Get-ChildItem -LiteralPath $empty -Force).Count -gt 0 | Should Be $false
        Write-GoalsFile $fixture $script:SampleJson
        Invoke-Git $fixture.Repository -c user.name=t -c user.email=t@example.com commit '-q' '--allow-empty' '-m' 'one' | Out-Null
        Invoke-Git $fixture.Repository checkout '-q' '--detach' | Out-Null
        (Invoke-GoalsCli $fixture @('-Command', 'goals')).Output | Should Match 'Goals for Portable'
    }

    It 'goals prints nothing but the result line for a missing file and an unregistered repo, with exit 0' {
        $fixture = New-GoalsFixture
        $run = Invoke-GoalsCli $fixture @('-Command', 'goals')
        $run.ExitCode | Should Be 0
        $run.Output | Should Not Match 'Goals for'
        $run.Result | Should Match 'status=ok'
        $other = Invoke-GoalsCli $fixture @('-Command', 'goals') -RepositoryPath $fixture.Other
        $other.ExitCode | Should Be 0
        $other.Result | Should Match 'command=goals status=ok'
        $other.Output | Should Not Match 'blocked'
    }

    It 'goals prints the block, and -NoResultLine drops the result line' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture $script:SampleJson
        $run = Invoke-GoalsCli $fixture @('-Command', 'goals')
        $run.ExitCode | Should Be 0
        $run.Output | Should Match 'Goals for Portable \('
        $run.Output | Should Match '- G1, by 2027-01-15 \(rough: mid-January\): Launch signup'
        $quiet = Invoke-GoalsCli $fixture @('-Command', 'goals', '-NoResultLine')
        $quiet.ResultCount | Should Be 0
        $quiet.Output | Should Match 'Goals for Portable'
    }

    It 'goals reports an invalid file in one line with exit 0 and a warning' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture '{ not json'
        $run = Invoke-GoalsCli $fixture @('-Command', 'goals')
        $run.ExitCode | Should Be 0
        $run.Output | Should Match 'Goals file for Portable is invalid: the file is not one valid JSON object\. Ask the owner to fix it\.'
        $run.Result | Should Match 'warning=goals-invalid'
    }

    It 'goals-review commits only goals.json and refuses a nested reviewedOn' {
        $fixture = New-GoalsFixture
        Assert-Ok (Start-Task $fixture 'GOAL-1')
        Write-GoalsFile $fixture ($script:SampleJson -replace '"reviewedOn": "2026-12-11"', '"reviewedOn": null')
        Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'goals-review'))
        $head = @(Invoke-Git $fixture.Root show '--name-only' '--format=%s' HEAD | Where-Object { $_ })
        $head[0] | Should Match '^GOALS: Goals reviewed '
        $head -contains "$script:Vault/goals.json" | Should Be $true
        $head -contains "$script:Vault/active/GOAL-1.md" | Should Be $false
        Write-GoalsFile $fixture '{"schemaVersion":1,"meta":{"reviewedOn":null},"reviewedOn":null,"goals":[]}'
        (Invoke-GoalsCli $fixture @('-Command', 'goals-review')).ExitCode | Should Not Be 0
        [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/goals.json")) | Should Match '"meta":\{"reviewedOn":null\}'
        $today = (Get-Date).ToString('yyyy-MM-dd')
        Write-GoalsFile $fixture ('{"schemaVersion":1,"reviewed\u004fn":"' + $today + '","goals":[],"meta":{"reviewedOn":null}}')
        (Invoke-GoalsCli $fixture @('-Command', 'goals-review')).ExitCode | Should Not Be 0
        [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/goals.json")) | Should Match '"meta":\{"reviewedOn":null\}'
    }

    It 'goals-review stamps today, keeps the rest of the file, and fails on a missing file' {
        $fixture = New-GoalsFixture
        $missing = Invoke-GoalsCli $fixture @('-Command', 'goals-review')
        $missing.ExitCode | Should Not Be 0
        Write-GoalsFile $fixture ($script:SampleJson -replace '"reviewedOn": "2026-12-11"', '"reviewedOn": null')
        Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'goals-review'))
        $text = [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/goals.json"))
        $text | Should Match ('"reviewedOn": "' + (Get-Date).ToString('yyyy-MM-dd') + '"')
        $text | Should Match '"outcome": "Launch signup"'
        Write-GoalsFile $fixture '{ not json'
        (Invoke-GoalsCli $fixture @('-Command', 'goals-review')).ExitCode | Should Not Be 0
    }

    It 'start prints the goals block before the result line and survives a missing or invalid file' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture $script:SampleJson
        $run = Start-Task $fixture 'GOAL-1'
        Assert-Ok $run
        $run.Output | Should Match 'Goals for Portable'
        $run.Output.IndexOf('Goals for Portable') | Should BeLessThan $run.Output.IndexOf('ENGINEERING_MEMORY_RESULT')
        Write-GoalsFile $fixture '{ not json'
        $bad = Start-Task $fixture 'GOAL-2'
        Assert-Ok $bad
        $bad.Result | Should Match 'warning=goals-invalid'
        Remove-Item -LiteralPath (Join-Path $fixture.Root "$script:Vault/goals.json")
        Assert-Ok (Start-Task $fixture 'GOAL-3')
    }

    It 'start -Goal with a bad id fails before the claim' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture $script:SampleJson
        $run = Start-Task $fixture 'GOAL-1' @('-Goal', 'G9')
        $run.ExitCode | Should Be 5
        $run.Result | Should Match 'reason=validation-failure'
        Test-Path -LiteralPath (Join-Path $fixture.Root "$script:Vault/active/GOAL-1.md") | Should Be $false
        # A done goal is not open either.
        (Start-Task $fixture 'GOAL-1' @('-Goal', 'G5')).ExitCode | Should Be 5
        Test-Path -LiteralPath (Join-Path $fixture.Root "$script:Vault/active/GOAL-1.md") | Should Be $false
    }

    It 'start -Goal adds one progress line for a goal and for unplanned' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture $script:SampleJson
        Assert-Ok (Start-Task $fixture 'GOAL-1' @('-Goal', 'G2'))
        Assert-Ok (Start-Task $fixture 'GOAL-2' @('-Goal', 'unplanned'))
        ([IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/GOAL-1.md"))) | Should Match 'Serves goal G2: Fix billing'
        ([IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/GOAL-2.md"))) | Should Match 'Unplanned: not tied to a project goal'
    }

    It 'start -Goal on a resumed task does not log the same goal twice' {
        $fixture = New-GoalsFixture
        Write-GoalsFile $fixture $script:SampleJson
        Assert-Ok (Start-Task $fixture 'GOAL-1' @('-Goal', 'G2'))
        # The planned worktree was never created, so the resume rebinds to the fixture repository.
        Assert-Ok (Start-Task $fixture 'GOAL-1' @('-Goal', 'G2', '-AllowRebind', '-RebindReason', 'resume in test'))
        $text = [IO.File]::ReadAllText((Join-Path $fixture.Root "$script:Vault/active/GOAL-1.md"))
        ([regex]::Matches($text, 'Serves goal G2')).Count | Should Be 1
    }

    It 'a task commit never includes goals.json' {
        $fixture = New-GoalsFixture
        Assert-Ok (Start-Task $fixture 'GOAL-1')
        Write-GoalsFile $fixture $script:SampleJson
        Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'commit', '-TaskId', 'GOAL-1', '-Value', 'with goals'))
        $head = @(Invoke-Git $fixture.Root show '--name-only' '--format=' HEAD | Where-Object { $_ })
        $head -contains "$script:Vault/goals.json" | Should Be $false
        $head -contains "$script:Vault/active/GOAL-1.md" | Should Be $true
        # A staged rename that touches goals.json stays out of a task commit too.
        Invoke-Git $fixture.Root add '--' "$script:Vault/goals.json" | Out-Null
        Invoke-Git $fixture.Root -c user.name=t -c user.email=t@example.com commit '-q' '-m' 'goals' '--' "$script:Vault/goals.json" | Out-Null
        Invoke-Git $fixture.Root mv "$script:Vault/goals.json" "$script:Vault/goals-old.json" | Out-Null
        Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'append', '-TaskId', 'GOAL-1', '-Section', 'progress', '-Value', 'more'))
        Assert-Ok (Invoke-GoalsCli $fixture @('-Command', 'commit', '-TaskId', 'GOAL-1', '-Value', 'after rename'))
        $last = @(Invoke-Git $fixture.Root show '--name-only' '--format=' HEAD | Where-Object { $_ })
        $last -contains "$script:Vault/goals.json" | Should Be $false
        $last -contains "$script:Vault/goals-old.json" | Should Be $false
    }
}
