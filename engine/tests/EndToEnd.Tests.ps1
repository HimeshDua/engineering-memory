$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-EndToEndRoot {
    $root = Join-Path $env:TEMP ('engineering-e2e-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # The disposable test injects Git/provider operations and must not create a repository.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-EndToEndChange {
    param(
        [ValidateSet('open', 'merged')][string] $State,
        [string] $Branch = 'fix/work-101'
    )

    return [pscustomobject][ordered]@{
        number = 101
        url = 'https://github.test/company-a/product-one/pull/101'
        state = if ($State -eq 'merged') { 'MERGED' } else { 'OPEN' }
        isDraft = $false
        headRefName = $Branch
        title = 'Complete isolated lifecycle'
        body = "Exact provider description`nwith two lines."
        updatedAt = '2026-08-18T10:00:00Z'
        mergedAt = if ($State -eq 'merged') { '2026-08-18T10:30:00Z' } else { $null }
        closedAt = $null
    }
}

function New-EndToEndInvoker {
    param(
        [string] $RepositoryRoot,
        [string] $RemoteUrl,
        [hashtable] $ProviderState,
        [string[]] $Worktrees = @(),
        [string] $CurrentBranch = 'main'
    )

    $openChangeJson = New-EndToEndChange -State open | ConvertTo-Json -Depth 8 -Compress
    $mergedChangeJson = New-EndToEndChange -State merged | ConvertTo-Json -Depth 8 -Compress
    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)

        $command = $Arguments -join ' '
        if ($File -eq 'git') {
            switch ($command) {
                'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
                'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot\.git`n"; StdErr = '' } }
                'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$CurrentBranch`n"; StdErr = '' } }
                'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
                'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$CurrentBranch`norigin/$CurrentBranch`n"; StdErr = '' } }
                'ls-remote --heads origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = ''; StdErr = '' } }
                'worktree list --porcelain' {
                    $paths = @($RepositoryRoot) + @($Worktrees)
                    $blocks = @($paths | ForEach-Object { "worktree $_`nHEAD 111`nbranch refs/heads/$CurrentBranch`n" })
                    return [pscustomobject]@{ ExitCode = 0; StdOut = ($blocks -join "`n"); StdErr = '' }
                }
                default { throw "Unexpected fake Git command: $command" }
            }
        }

        if ($File -eq 'gh' -and $Arguments[0] -eq 'auth') {
            return [pscustomobject]@{ ExitCode = 0; StdOut = 'authenticated'; StdErr = '' }
        }
        if ($File -eq 'gh' -and $Arguments[0] -eq 'pr' -and $Arguments[1] -eq 'view') {
            $changeJson = if ([string]$ProviderState.State -eq 'merged') { $mergedChangeJson } else { $openChangeJson }
            return [pscustomobject]@{ ExitCode = 0; StdOut = $changeJson; StdErr = '' }
        }
        if ($File -eq 'gh' -and $Arguments[0] -eq 'api') {
            return [pscustomobject]@{ ExitCode = 0; StdOut = '[[]]'; StdErr = '' }
        }
        throw "Unexpected fake command: $File $command"
    }.GetNewClosure()
}

function Get-EndToEndTreeSnapshot {
    param([string] $Root)

    return @(
        foreach ($relativePath in @('config', 'companies', 'personal')) {
            $path = Join-Path $Root $relativePath
            if (-not (Test-Path -LiteralPath $path)) { continue }
            Get-ChildItem -LiteralPath $path -Force -Recurse | Sort-Object FullName | ForEach-Object {
                $relative = $_.FullName.Substring($Root.Length).TrimStart([char[]]@('\', '/'))
                if ($_.PSIsContainer) { "D|$relative" }
                else { "F|$relative|$([Convert]::ToBase64String([IO.File]::ReadAllBytes($_.FullName)))" }
            }
        }
    )
}

function Invoke-EndToEndCapturingError {
    param([scriptblock] $Action)

    try { & $Action | Out-Null; return $null } catch { return $_.Exception }
}

Describe 'Portable engineering memory end to end' {
    BeforeAll { Import-Module $modulePath -Force }

    It 'keeps two companies isolated through records learnings offboarding and migrations' {
        $root = New-EndToEndRoot
        try {
            Initialize-EngineeringMemory -MemoryRoot $root | Out-Null
            (Test-Path -LiteralPath (Join-Path $root 'plans') -PathType Container) | Should Be $true
            (Test-Path -LiteralPath (Join-Path $root 'designs') -PathType Container) | Should Be $true
            $previousEnvironmentRoot = $env:ENGINEERING_MEMORY_ROOT
            try {
                $env:ENGINEERING_MEMORY_ROOT = $root
                (Get-EngineeringMemoryRegistry).schemaVersion | Should Be 1
            } finally {
                $env:ENGINEERING_MEMORY_ROOT = $previousEnvironmentRoot
            }
            Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $root | Out-Null
            Register-EngineeringCompany -CompanyId 'company-b' -DisplayName 'Company B' -MemoryRoot $root | Out-Null

            $state = @{ State = 'open' }
            $base = 'C:\FakeRepos\CompanyA\ProductOne'
            $linkedOne = 'C:\FakeWorktrees\ProductOne-A'
            $linkedTwo = 'C:\FakeWorktrees\ProductOne-B'
            $invokerA1 = New-EndToEndInvoker -RepositoryRoot $base -RemoteUrl 'git@github.test:company-a/product-one.git' -ProviderState $state -Worktrees @($linkedOne, $linkedTwo) -CurrentBranch 'fix/work-101'
            $invokerA2 = New-EndToEndInvoker -RepositoryRoot 'C:\FakeRepos\CompanyA\ProductTwo' -RemoteUrl 'git@github.test:company-a/product-two.git' -ProviderState @{ State = 'open' }
            $invokerB1 = New-EndToEndInvoker -RepositoryRoot 'C:\FakeRepos\CompanyB\ProductOne' -RemoteUrl 'git@github.test:company-b/product-one.git' -ProviderState @{ State = 'open' }

            Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product-one' -DisplayName 'Product One' -RepositoryPath $base -Provider github -MemoryRoot $root -CommandInvoker $invokerA1 | Out-Null
            Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product-two' -DisplayName 'Product Two' -RepositoryPath 'C:\FakeRepos\CompanyA\ProductTwo' -Provider github -MemoryRoot $root -CommandInvoker $invokerA2 | Out-Null
            Register-EngineeringProject -CompanyId 'company-b' -ProjectId 'product-one' -DisplayName 'Product One' -RepositoryPath 'C:\FakeRepos\CompanyB\ProductOne' -Provider github -MemoryRoot $root -CommandInvoker $invokerB1 | Out-Null

            $projectA1 = Resolve-EngineeringProject -RepositoryPath $base -MemoryRoot $root -CommandInvoker $invokerA1
            $resolvedLinkedOne = Resolve-EngineeringProject -RepositoryPath $linkedOne -MemoryRoot $root -CommandInvoker $invokerA1
            $resolvedLinkedTwo = Resolve-EngineeringProject -RepositoryPath $linkedTwo -MemoryRoot $root -CommandInvoker $invokerA1
            $projectA2 = Resolve-EngineeringProject -RepositoryPath 'C:\FakeRepos\CompanyA\ProductTwo' -MemoryRoot $root -CommandInvoker $invokerA2
            $projectB1 = Resolve-EngineeringProject -RepositoryPath 'C:\FakeRepos\CompanyB\ProductOne' -MemoryRoot $root -CommandInvoker $invokerB1
            $resolvedLinkedOne.VaultPath | Should Be $projectA1.VaultPath
            $resolvedLinkedTwo.VaultPath | Should Be $projectA1.VaultPath

            New-EngineeringTaskClaim -Project $projectA1 -TaskId 'WORK-101' -Title 'Complete isolated lifecycle' -Branch 'fix/work-101' -Worktree $linkedOne | Out-Null
            Set-EngineeringTaskSection -Project $projectA1 -TaskId 'WORK-101' -Section root-cause -Value 'A lifecycle transition lacked one authoritative boundary.' | Out-Null
            Add-EngineeringTaskItem -Project $projectA1 -TaskId 'WORK-101' -Section fixes -Value 'Centralize the lifecycle transition.' | Out-Null
            Add-EngineeringTaskItem -Project $projectA1 -TaskId 'WORK-101' -Section fixes -Value 'Persist the canonical result atomically.' | Out-Null
            Add-EngineeringTaskItem -Project $projectA1 -TaskId 'WORK-101' -Section affected -Value 'engine/lib/Lifecycle.ps1' | Out-Null
            Add-EngineeringTaskItem -Project $projectA1 -TaskId 'WORK-101' -Section verification -Value 'Disposable lifecycle passed.' | Out-Null
            Add-EngineeringTaskItem -Project $projectA1 -TaskId 'WORK-101' -Section decisions -Value 'Keep provider evidence outside canonical metadata bodies.' | Out-Null
            Set-EngineeringChangeRequest -Project $projectA1 -TaskId 'WORK-101' -ChangeId '101' -RepositoryPath $base -CommandInvoker $invokerA1 | Out-Null
            $state.State = 'merged'
            (Invoke-EngineeringReconciliation -Project $projectA1 -RepositoryPath $base -CommandInvoker $invokerA1).TransitionCount | Should Be 1

            @(Get-EngineeringTasks -Project $projectA1 -Location active).Count | Should Be 0
            $completed = @(Get-EngineeringTasks -Project $projectA1 -Location completed)
            $completed.Count | Should Be 1
            $completed[0].Metadata.taskId | Should Be 'WORK-101'
            $completed[0].Metadata.fixCount | Should Be 2
            @(Get-EngineeringTasks -Project $projectA2 -Location all).Count | Should Be 0
            @(Get-EngineeringTasks -Project $projectB1 -Location all).Count | Should Be 0
            (Test-Path -LiteralPath (Join-Path $projectA2.VaultPath 'active\WORK-101.md')) | Should Be $false
            (Test-Path -LiteralPath (Join-Path $projectB1.VaultPath 'active\WORK-101.md')) | Should Be $false

            $proposal = New-EngineeringLearningProposal -Project $projectA1 -TaskId 'WORK-101' -Title 'Authoritative lifecycle boundary' -Principle 'Apply state transitions at one authoritative boundary.' -WhyItGeneralizes 'The rule applies to durable workflows.'
            $unsanitized = Invoke-EndToEndCapturingError { Approve-EngineeringLearning -Project $projectA1 -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'Use for company-a WORK-101.' -TradeOffs 'Requires explicit interfaces.' -MemoryRoot $root }
            $unsanitized | Should Not BeNullOrEmpty
            @(Get-ChildItem -LiteralPath (Join-Path $root 'personal\reusable-learnings') -File).Count | Should Be 0
            Approve-EngineeringLearning -Project $projectA1 -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'Use when durable state has multiple callers.' -TradeOffs 'Requires an explicit transition interface.' -MemoryRoot $root | Out-Null
            $personalFiles = @(Get-ChildItem -LiteralPath (Join-Path $root 'personal\reusable-learnings') -File)
            $personalFiles.Count | Should Be 1
            $personalText = Get-Content -Raw -LiteralPath $personalFiles[0].FullName
            $personalText | Should Not Match 'company-a|product-one|WORK-101|github\.test'

            foreach ($project in @($projectA1, $projectA2, $projectB1)) {
                $indexPath = Join-Path $project.VaultPath 'active-work.md'
                Write-EngineeringActiveIndex -Project $project | Out-Null
                $firstHash = (Get-FileHash -LiteralPath $indexPath -Algorithm SHA256).Hash
                Write-EngineeringActiveIndex -Project $project | Out-Null
                (Get-FileHash -LiteralPath $indexPath -Algorithm SHA256).Hash | Should Be $firstHash
            }

            $inventoryA1 = Get-EngineeringInventory -Project $projectA1 -RepositoryPath $base -CommandInvoker $invokerA1
            $inventoryA2 = Get-EngineeringInventory -Project $projectA2 -RepositoryPath 'C:\FakeRepos\CompanyA\ProductTwo' -CommandInvoker $invokerA2
            $inventoryB1 = Get-EngineeringInventory -Project $projectB1 -RepositoryPath 'C:\FakeRepos\CompanyB\ProductOne' -CommandInvoker $invokerB1
            $inventoryA1.ProjectId | Should Be 'product-one'
            $inventoryA2.ProjectId | Should Be 'product-two'
            $inventoryB1.CompanyId | Should Be 'company-b'
            $inventoryA2.ActiveTasks.Count | Should Be 0
            $inventoryB1.ActiveTasks.Count | Should Be 0
            ($inventoryA2 | ConvertTo-Json -Depth 10) | Should Not Match 'WORK-101'
            ($inventoryB1 | ConvertTo-Json -Depth 10) | Should Not Match 'WORK-101'

            $zipPath = Join-Path $root 'exports\company-a.zip'
            Invoke-EngineeringCompanyOffboarding -CompanyId 'company-a' -Mode export-and-disable -ExportPath $zipPath -MemoryRoot $root -CommandInvoker $invokerA1 | Out-Null
            $stillResolved = Resolve-EngineeringProject -RepositoryPath 'C:\FakeRepos\CompanyB\ProductOne' -MemoryRoot $root -CommandInvoker $invokerB1
            $stillResolved.Company.companyId | Should Be 'company-b'
            Add-Type -AssemblyName System.IO.Compression.FileSystem
            $archive = [IO.Compression.ZipFile]::OpenRead($zipPath)
            try {
                $entryNames = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\', '/') })
                ($entryNames -join '|') | Should Match 'companies/company-a/'
                ($entryNames -join '|') | Should Not Match 'companies/company-b/|personal/'
            } finally { $archive.Dispose() }

            $success = Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $root -MigrationSteps @{ 2 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'config\e2e-migration.json'), '{"verified":true}', (New-Object Text.UTF8Encoding($false))) } }
            $success.SchemaVersion | Should Be 2
            $beforeFailure = Get-EndToEndTreeSnapshot -Root $root
            $failure = Invoke-EndToEndCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 3 -MemoryRoot $root -MigrationSteps @{ 3 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'config\must-roll-back.json'), '{}', (New-Object Text.UTF8Encoding($false))); throw 'injected end-to-end migration failure' } } }
            $failure | Should Not BeNullOrEmpty
            $failure.Data['ExitCategory'] | Should Be 5
            (Get-EndToEndTreeSnapshot -Root $root) | Should Be $beforeFailure
            @(Get-ChildItem -LiteralPath (Join-Path $root 'backups') -Directory).Count | Should Be 2
        } finally {
            $resolvedRoot = [IO.Path]::GetFullPath($root).TrimEnd([IO.Path]::DirectorySeparatorChar)
            $tempRoot = [IO.Path]::GetFullPath($env:TEMP).TrimEnd([IO.Path]::DirectorySeparatorChar)
            if ($resolvedRoot.StartsWith($tempRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) -and (Split-Path -Leaf $resolvedRoot) -match '^engineering-e2e-[0-9a-f]{32}$') {
                Remove-Item -LiteralPath $resolvedRoot -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}
