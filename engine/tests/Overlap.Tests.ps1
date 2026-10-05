$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-OverlapTestRoot {
    $root = Join-Path $env:TEMP ('engineering-overlap-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # Initialization only needs the marker; tests must never invoke real Git.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-OverlapRestChange {
    param(
        [string] $Id,
        [string] $Branch,
        [string] $Title,
        [string] $Body = ''
    )

    return [pscustomobject][ordered]@{
        number = [int]$Id
        html_url = "https://github.test/example/product/pull/$Id"
        state = 'open'
        draft = $false
        head = [pscustomobject]@{ ref = $Branch }
        title = $Title
        body = $Body
        updated_at = '2026-08-15T10:00:00Z'
        merged_at = $null
        closed_at = $null
    }
}

function New-OverlapCommandInvoker {
    param(
        [string] $RepositoryRoot = 'C:\Clones\Product',
        [string] $RemoteUrl = 'git@github.test:example/product.git',
        [object[]] $Worktrees = @(),
        [string[]] $Branches = @('main'),
        [string[]] $RemoteHeads = @(),
        [object[]] $Changes = @(),
        [switch] $AuthenticationFails,
        [switch] $ListingFails,
        [switch] $RemoteHeadsFail
    )

    $porcelainRecords = New-Object System.Collections.Generic.List[string]
    $porcelainRecords.Add("worktree $RepositoryRoot`nHEAD 111`nbranch refs/heads/main")
    foreach ($worktree in @($Worktrees)) {
        $porcelainRecords.Add("worktree $([string]$worktree.Path)`nHEAD 222`nbranch refs/heads/$([string]$worktree.Branch)")
    }
    $worktreeOutput = ($porcelainRecords -join "`n`n") + "`n"
    $branchOutput = ((@($Branches) | Sort-Object -Unique) -join "`n") + "`n"
    $remoteOutput = (@($RemoteHeads | Sort-Object -Unique | ForEach-Object { "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa`trefs/heads/$_" }) -join "`n")
    if (-not [string]::IsNullOrWhiteSpace($remoteOutput)) { $remoteOutput += "`n" }
    $pagesJson = ConvertTo-Json -InputObject (, @($Changes)) -Depth 8 -Compress

    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)

        $command = $Arguments -join ' '
        if ($File -eq 'git') {
            switch ($command) {
                'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
                'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot\.git`n"; StdErr = '' } }
                'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
                'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
                'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = $worktreeOutput; StdErr = '' } }
                'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = $branchOutput; StdErr = '' } }
                'ls-remote --heads origin' {
                    if ($RemoteHeadsFail) { return [pscustomobject]@{ ExitCode = 1; StdOut = ''; StdErr = 'private remote unavailable' } }
                    return [pscustomobject]@{ ExitCode = 0; StdOut = $remoteOutput; StdErr = '' }
                }
                default { throw "Unexpected Git command: $command" }
            }
        }
        if ($File -eq 'gh' -and $Arguments[0] -eq 'auth') {
            if ($AuthenticationFails) { return [pscustomobject]@{ ExitCode = 1; StdOut = 'secret'; StdErr = 'private auth failure' } }
            return [pscustomobject]@{ ExitCode = 0; StdOut = 'authenticated'; StdErr = '' }
        }
        if ($File -eq 'gh' -and $Arguments[0] -eq 'api') {
            if ($ListingFails) { return [pscustomobject]@{ ExitCode = 1; StdOut = 'private body'; StdErr = 'private list failure' } }
            return [pscustomobject]@{ ExitCode = 0; StdOut = $pagesJson; StdErr = '' }
        }
        throw "Unexpected command: $File $command"
    }.GetNewClosure()
}

function New-OverlapTestProject {
    param(
        [string] $MemoryRoot,
        [string] $CompanyId = 'company-a',
        [string] $ProjectId = 'product',
        [string] $RepositoryRoot = 'C:\Clones\Product',
        [string] $Provider = 'github'
    )

    if (@((Get-EngineeringMemoryRegistry -MemoryRoot $MemoryRoot).companies | Where-Object { $_.companyId -ieq $CompanyId }).Count -eq 0) {
        Register-EngineeringCompany -CompanyId $CompanyId -DisplayName $CompanyId -MemoryRoot $MemoryRoot | Out-Null
    }
    $invoker = New-OverlapCommandInvoker -RepositoryRoot $RepositoryRoot -RemoteUrl ("git@github.test:example/{0}.git" -f $ProjectId)
    Register-EngineeringProject -CompanyId $CompanyId -ProjectId $ProjectId -DisplayName $ProjectId -RepositoryPath $RepositoryRoot -Provider $Provider -MemoryRoot $MemoryRoot -CommandInvoker $invoker | Out-Null
    return Resolve-EngineeringProject -RepositoryPath $RepositoryRoot -MemoryRoot $MemoryRoot -CommandInvoker $invoker
}

function Set-OverlapFixtureChange {
    param([pscustomobject] $Project, [pscustomobject] $Record, [string] $Id)

    return & (Get-Module EngineeringMemory) {
        param($ResolvedProject, $TaskRecord, $ChangeId)
        $metadata = $TaskRecord.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $metadata.changeRequest = [pscustomobject][ordered]@{
            provider = 'github'; id = $ChangeId; url = "https://github.test/example/product/pull/$ChangeId"; state = 'open'; isDraft = $false
            sourceBranch = [string]$metadata.branch; title = [string]$metadata.title; updatedAt = '2026-08-15T10:00:00Z'; mergedAt = $null; closedAt = $null
        }
        $content = Set-EngineeringRecordMetadataContent -Content ([string]$TaskRecord.Content) -Metadata $metadata
        Write-EngineeringTaskRecordUnlocked -Record ([pscustomobject]@{ Path = $TaskRecord.Path; Content = $content; Metadata = $metadata }) -Project $ResolvedProject
    } $Project $Record $Id
}

function Assert-OverlapShape {
    param([object[]] $Evidence)
    foreach ($item in @($Evidence)) {
        @($item.PSObject.Properties.Name) | Should Be @('Kind', 'Source', 'Location', 'TaskId', 'ChangeId', 'Score', 'Reason')
    }
}

Describe 'Engineering overlap detection' {
    BeforeAll {
        Import-Module $modulePath -Force
    }

    BeforeEach {
        $script:memoryRoot = New-OverlapTestRoot
        $script:project = New-OverlapTestProject -MemoryRoot $script:memoryRoot
        Mock -CommandName Get-EngineeringTimestamp -ModuleName EngineeringMemory -MockWith { return '2026-08-15T10:00:00.1234567+05:00' }
    }

    AfterEach {
        Remove-Item -LiteralPath $script:memoryRoot -Recurse -Force
    }

    It 'returns a non-null System.Array directly when no evidence exists' {
        $empty = Find-EngineeringOverlap -Project $script:project -TaskId 'OTHER-001' -Title 'Entirely unrelated vocabulary' -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-OverlapCommandInvoker)

        ($null -ne $empty) | Should Be $true
        $empty.GetType().FullName | Should Be 'System.Object[]'
        $empty.Count | Should Be 0
    }

    It 'returns exact active record evidence for primary or related identity, branch, worktree, and change ID' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-100' -Title 'Prevent stale portal data' -Branch 'fix/work-100' -Worktree 'C:\Worktrees\work-100' -RelatedTaskIds @('WORK-101')
        Set-OverlapFixtureChange -Project $script:project -Record $record -Id '381' | Out-Null
        $invoker = New-OverlapCommandInvoker

        $cases = @(
            @{ TaskId = 'work-100' },
            @{ TaskId = 'work-101' },
            @{ Branch = 'FIX/WORK-100' },
            @{ Worktree = 'c:\worktrees\work-100\.' },
            @{ ChangeId = '381' }
        )
        foreach ($case in $cases) {
            $parameters = @{ Project = $script:project; RepositoryPath = 'C:\Clones\Product'; CommandInvoker = $invoker }
            foreach ($key in $case.Keys) { $parameters[$key] = $case[$key] }
            $evidence = @(Find-EngineeringOverlap @parameters)
            $exact = @($evidence | Where-Object { $_.Source -eq 'active-record' -and $_.Kind -eq 'exact' })
            $exact.Count | Should Be 1
            $exact[0].Score | Should Be 100
            Assert-OverlapShape -Evidence $evidence
        }
    }

    It 'blocks reuse of completed and closed primary or related task identities as exact historical evidence' {
        $completed = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-200' -Title 'Completed portal repair' -Branch 'fix/work-200' -Worktree 'C:\Worktrees\work-200' -RelatedTaskIds @('WORK-201')
        Close-EngineeringTask -Project $script:project -TaskId $completed.Metadata.taskId -Outcome completed -Reason 'Fixture complete.' -CompletedAt ([DateTimeOffset]'2026-08-15T10:00:00Z') | Out-Null
        $closed = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-300' -Title 'Cancelled portal repair' -Branch 'fix/work-300' -Worktree 'C:\Worktrees\work-300' -RelatedTaskIds @('WORK-301')
        Close-EngineeringTask -Project $script:project -TaskId $closed.Metadata.taskId -Outcome cancelled -Reason 'Fixture cancelled.' -CompletedAt ([DateTimeOffset]'2026-08-15T10:00:00Z') | Out-Null
        $invoker = New-OverlapCommandInvoker

        foreach ($taskId in @('WORK-200', 'WORK-201', 'WORK-300', 'WORK-301')) {
            $evidence = @(Find-EngineeringOverlap -Project $script:project -TaskId $taskId -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker)
            $match = @($evidence | Where-Object { $_.Source -eq 'historical-record' -and $_.Kind -eq 'exact' })
            $match.Count | Should Be 1
            $match[0].Score | Should Be 100
        }
    }

    It 'returns possible active evidence only when at least two meaningful non-stopword tokens intersect' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-400' -Title 'Fix this patient portal cache issue' -Branch 'fix/work-400' -Worktree 'C:\Worktrees\work-400'
        Set-EngineeringTaskSection -Project $script:project -TaskId $record.Metadata.taskId -Section summary -Value 'Prevents delayed patient portal refresh behavior.' | Out-Null

        $evidence = @(Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-401' -Title 'Update portal cache task' -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-OverlapCommandInvoker))
        $possible = @($evidence | Where-Object { $_.Source -eq 'active-record' -and $_.Kind -eq 'possible' })

        $possible.Count | Should Be 1
        $possible[0].Score | Should Be 20
    }

    It 'returns exact local Git worktree and branch evidence even when no task record exists' {
        $worktrees = @([pscustomobject]@{ Path = 'C:\Worktrees\orphan'; Branch = 'fix/orphan-branch' })
        $invoker = New-OverlapCommandInvoker -Worktrees $worktrees -Branches @('main', 'fix/orphan-branch')

        $evidence = @(Find-EngineeringOverlap -Project $script:project -Branch 'FIX/ORPHAN-BRANCH' -Worktree 'c:\worktrees\orphan\.' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker)

        @($evidence | Where-Object { $_.Source -eq 'git-worktree' -and $_.Kind -eq 'exact' -and $_.Score -eq 100 }).Count | Should Be 1
        @($evidence | Where-Object { $_.Source -eq 'git-branch' -and $_.Kind -eq 'exact' -and $_.Score -eq 100 }).Count | Should Be 1
    }

    It 'returns exact live-provider evidence for a source branch or bounded task ID in the title without exposing the body' {
        $changes = @(
            (New-OverlapRestChange -Id '501' -Branch 'fix/live-branch' -Title 'Unrelated title' -Body 'private provider body'),
            (New-OverlapRestChange -Id '502' -Branch 'fix/other' -Title 'fix: WORK-502 portal issue' -Body 'another private body')
        )
        $invoker = New-OverlapCommandInvoker -Changes $changes

        $byBranch = @(Find-EngineeringOverlap -Project $script:project -Branch 'FIX/LIVE-BRANCH' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker)
        $byTask = @(Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-502' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker)

        @($byBranch | Where-Object { $_.Source -eq 'provider-change' -and $_.ChangeId -eq '501' -and $_.Kind -eq 'exact' }).Count | Should Be 1
        @($byTask | Where-Object { $_.Source -eq 'provider-change' -and $_.ChangeId -eq '502' -and $_.Kind -eq 'exact' }).Count | Should Be 1
        (($byBranch + $byTask | ForEach-Object { $_ | ConvertTo-Json -Compress }) -join '') | Should Not Match 'private provider body'
    }

    It 'returns nonblocking historical text evidence for a distinct task identity' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-600' -Title 'Patient appointment reminder delivery' -Branch 'fix/work-600' -Worktree 'C:\Worktrees\work-600'
        Add-EngineeringTaskItem -Project $script:project -TaskId $record.Metadata.taskId -Section affected -Value 'Reminder delivery service' | Out-Null
        Close-EngineeringTask -Project $script:project -TaskId $record.Metadata.taskId -Outcome completed -Reason 'Fixture complete.' -CompletedAt ([DateTimeOffset]'2026-08-15T10:00:00Z') | Out-Null

        $evidence = @(Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-601' -Title 'Appointment reminder reliability' -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-OverlapCommandInvoker))
        $historical = @($evidence | Where-Object { $_.Source -eq 'historical-record' -and $_.Kind -eq 'historical' })

        $historical.Count | Should Be 1
        $historical[0].Score | Should Be 20
    }

    It 'never searches task records from another project or company' {
        $otherProject = New-OverlapTestProject -MemoryRoot $script:memoryRoot -CompanyId 'company-b' -ProjectId 'secret' -RepositoryRoot 'C:\Clones\Secret'
        New-EngineeringTaskClaim -Project $otherProject -TaskId 'SECRET-700' -Title 'Distinct proprietary billing synchronization' -Branch 'fix/secret-700' -Worktree 'C:\Worktrees\secret-700' | Out-Null

        $evidence = Find-EngineeringOverlap -Project $script:project -TaskId 'SECRET-700' -Title 'Proprietary billing synchronization' -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-OverlapCommandInvoker)

        $evidence.Count | Should Be 0
    }

    It 'fails closed with environment category 4 for provider authentication or listing failures' {
        $cases = @(
            (New-OverlapCommandInvoker -AuthenticationFails),
            (New-OverlapCommandInvoker -ListingFails)
        )
        foreach ($invoker in $cases) {
            $caught = $null
            try {
                Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-800' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker | Out-Null
            } catch { $caught = $_.Exception }
            $caught | Should Not Be $null
            $caught.Data['ExitCategory'] | Should Be 4
            $caught.Message | Should Not Match 'private|secret'
        }
    }

    It 'fails closed for configured remote-head errors but skip mode avoids every live command and emits one warning' {
        $caught = $null
        try {
            Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-900' -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-OverlapCommandInvoker -RemoteHeadsFail) | Out-Null
        } catch { $caught = $_.Exception }
        $caught | Should Not Be $null
        $caught.Data['ExitCategory'] | Should Be 4

        $skipInvoker = New-OverlapCommandInvoker -RemoteHeadsFail -AuthenticationFails -ListingFails
        $skipped = @(Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-900' -RepositoryPath 'C:\Clones\Product' -SkipProvider $true -CommandInvoker $skipInvoker)
        @($skipped | Where-Object { $_.Kind -eq 'warning' -and $_.Reason -eq 'live-evidence-skipped' }).Count | Should Be 1
    }

    It 'uses the same visible warning for local providers while preserving exact record and local Git conflicts' {
        $script:project.Project.provider = 'local'
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-950' -Title 'Local provider record' -Branch 'fix/work-950' -Worktree 'C:\Worktrees\work-950'
        $worktrees = @([pscustomobject]@{ Path = 'C:\Worktrees\work-950'; Branch = 'fix/work-950' })
        $invoker = New-OverlapCommandInvoker -Worktrees $worktrees -Branches @('main', 'fix/work-950') -RemoteHeadsFail -AuthenticationFails -ListingFails

        $evidence = @(Find-EngineeringOverlap -Project $script:project -TaskId $record.Metadata.taskId -Branch 'fix/work-950' -Worktree 'C:\Worktrees\work-950' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker)

        @($evidence | Where-Object { $_.Kind -eq 'exact' }).Count | Should Be 3
        @($evidence | Where-Object { $_.Kind -eq 'warning' -and $_.Reason -eq 'live-evidence-skipped' }).Count | Should Be 1
        $evidence[-1].Kind | Should Be 'warning'
    }

    It 'sorts and deduplicates deterministically and returns a real empty array for unrelated input' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-990' -Title 'Portal cache refresh repair' -Branch 'fix/work-990' -Worktree 'C:\Worktrees\work-990' | Out-Null
        $worktrees = @([pscustomobject]@{ Path = 'C:\Worktrees\duplicate'; Branch = 'fix/duplicate' })
        $invoker = New-OverlapCommandInvoker -Worktrees $worktrees -Branches @('fix/duplicate', 'main', 'fix/duplicate')

        $ordered = @(Find-EngineeringOverlap -Project $script:project -TaskId 'WORK-990' -Title 'Portal cache refresh' -Branch 'fix/duplicate' -RepositoryPath 'C:\Clones\Product' -CommandInvoker $invoker)
        $empty = Find-EngineeringOverlap -Project $script:project -TaskId 'OTHER-999' -Title 'Completely unrelated words' -RepositoryPath 'C:\Clones\Product' -CommandInvoker (New-OverlapCommandInvoker)

        $ordered[0].Kind | Should Be 'exact'
        @($ordered | Where-Object { $_.Source -eq 'git-branch' }).Count | Should Be 1
        ($null -ne $empty) | Should Be $true
        $empty.GetType().FullName | Should Be 'System.Object[]'
        $empty.Count | Should Be 0
    }
}
