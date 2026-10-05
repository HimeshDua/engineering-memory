$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-LifecycleTestRoot {
    $root = Join-Path $env:TEMP ('engineering-lifecycle-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # Initialization only needs this marker; lifecycle tests inject every Git/provider call.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-LifecycleCommandInvoker {
    param(
        [string] $RepositoryRoot,
        [string] $RemoteUrl,
        [string] $KnownBranch = 'fix/known-work',
        [string] $KnownWorktree = 'C:\Worktrees\known-work',
        [switch] $FailGit,
        [switch] $FailProvider
    )

    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
        $command = $Arguments -join ' '
        if ($File -eq 'git') {
            if ($FailGit) { return [pscustomobject]@{ ExitCode = 128; StdOut = ''; StdErr = 'injected git failure' } }
            switch ($command) {
                'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
                'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot\.git`n"; StdErr = '' } }
                'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
                'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
                'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = "worktree $RepositoryRoot`nHEAD 111`nbranch refs/heads/main`n`nworktree $KnownWorktree`nHEAD 222`nbranch refs/heads/$KnownBranch`n`nworktree C:\Worktrees\unmatched-work`nHEAD 333`nbranch refs/heads/fix/unmatched-work`n"; StdErr = '' } }
                'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n$KnownBranch`nfix/unmatched-work`norigin/main`norigin/remote-unmatched`n"; StdErr = '' } }
                'ls-remote --heads origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "aaa refs/heads/$KnownBranch`nbbb refs/heads/remote-unmatched`n"; StdErr = '' } }
                default { throw "Unexpected fake Git command: $command" }
            }
        }
        if ($File -eq 'gh') {
            if ($FailProvider) { return [pscustomobject]@{ ExitCode = 1; StdOut = ''; StdErr = 'injected provider failure' } }
            if ($Arguments[0] -eq 'auth') { return [pscustomobject]@{ ExitCode = 0; StdOut = 'authenticated'; StdErr = '' } }
            if ($Arguments[0] -eq 'pr' -and $Arguments[1] -eq 'view') {
                $json = '{"number":41,"url":"https://github.test/acme/product/pull/41","state":"OPEN","isDraft":false,"headRefName":"fix/known-work","title":"Known work","body":"","updatedAt":"2026-08-16T10:00:00Z","mergedAt":null,"closedAt":null}'
                return [pscustomobject]@{ ExitCode = 0; StdOut = $json; StdErr = '' }
            }
            if ($Arguments[0] -eq 'api') {
                $json = '[[{"number":41,"html_url":"https://github.test/acme/product/pull/41","state":"open","draft":false,"head":{"ref":"fix/known-work"},"title":"Known work","body":"","updated_at":"2026-08-16T10:00:00Z","merged_at":null,"closed_at":null},{"number":42,"html_url":"https://github.test/acme/product/pull/42","state":"open","draft":false,"head":{"ref":"fix/unmatched-change"},"title":"Unmatched change","body":"","updated_at":"2026-08-16T10:00:00Z","merged_at":null,"closed_at":null}]]'
                return [pscustomobject]@{ ExitCode = 0; StdOut = $json; StdErr = '' }
            }
        }
        throw "Unexpected fake command: $File $command"
    }.GetNewClosure()
}

function New-LifecycleTestProject {
    param(
        [string] $MemoryRoot,
        [string] $CompanyId,
        [string] $ProjectId,
        [string] $RepositoryRoot,
        [string] $RemoteUrl
    )

    if (@((Get-EngineeringMemoryRegistry -MemoryRoot $MemoryRoot).companies | Where-Object { [string]$_.companyId -ieq $CompanyId }).Count -eq 0) {
        Register-EngineeringCompany -CompanyId $CompanyId -DisplayName $CompanyId -MemoryRoot $MemoryRoot | Out-Null
    }
    $invoker = New-LifecycleCommandInvoker -RepositoryRoot $RepositoryRoot -RemoteUrl $RemoteUrl
    Register-EngineeringProject -CompanyId $CompanyId -ProjectId $ProjectId -DisplayName $ProjectId -RepositoryPath $RepositoryRoot -Provider github -MemoryRoot $MemoryRoot -CommandInvoker $invoker | Out-Null
    return Resolve-EngineeringProject -RepositoryPath $RepositoryRoot -MemoryRoot $MemoryRoot -CommandInvoker $invoker
}

function Get-LifecycleTreeSnapshot {
    param([string] $Root, [string[]] $RelativePaths = @('config', 'companies', 'personal'))
    return @(
        foreach ($relativePath in $RelativePaths) {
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

function Invoke-LifecycleCapturingError {
    param([scriptblock] $Action)
    try { & $Action | Out-Null; return $null } catch { return $_.Exception }
}

function Set-LifecyclePrivateInjector {
    param([string] $Name, [scriptblock] $Value)
    & (Get-Module EngineeringMemory) { param($VariableName, $Injector) Set-Variable -Scope Script -Name $VariableName -Value $Injector } $Name $Value
}

function Get-LifecycleExportTempStages {
    return @(
        Get-ChildItem -LiteralPath ([IO.Path]::GetTempPath()) -Directory -Force -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -match '^engineering-memory-export-[0-9a-f]{32}$' } |
            Select-Object -ExpandProperty FullName |
            Sort-Object
    )
}

function Set-LifecycleJsonProperty {
    param([string] $Path, [string] $Name, [object] $Value)
    $value = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
    if ($value.PSObject.Properties.Name -contains $Name) { $value.$Name = $Value }
    else { $value | Add-Member -NotePropertyName $Name -NotePropertyValue $Value }
    [IO.File]::WriteAllText($Path, ($value | ConvertTo-Json -Depth 12), (New-Object Text.UTF8Encoding($false)))
}

function Assert-LifecycleMigrationRejectsRootJunction {
    param([string] $Name)
    $target = Join-Path $script:root $Name
    $original = Join-Path $script:root ('.junction-original-' + $Name)
    $external = Join-Path $env:TEMP ('engineering-lifecycle-external-' + [guid]::NewGuid().ToString('N'))
    $sentinelBytes = (New-Object Text.UTF8Encoding($false)).GetBytes('external-sentinel')
    $markerPath = Join-Path $script:root 'state\maintenance.json'
    $backupsBefore = @(Get-ChildItem -LiteralPath (Join-Path $script:root 'backups') -Directory -Force -ErrorAction SilentlyContinue).Count
    Move-Item -LiteralPath $target -Destination $original
    New-Item -ItemType Directory -Path $external | Out-Null
    [IO.File]::WriteAllBytes((Join-Path $external 'sentinel.txt'), $sentinelBytes)
    New-Item -ItemType Junction -Path $target -Target $external | Out-Null
    try {
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) } } }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        $error.Message | Should Match $Name
        $error.Message | Should Match 'reparse'
        $item = Get-Item -LiteralPath $target -Force
        (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) | Should Be $true
        [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $external 'sentinel.txt'))) | Should Be ([Convert]::ToBase64String($sentinelBytes))
        @([IO.Directory]::EnumerateFileSystemEntries($external) | ForEach-Object { [IO.Path]::GetFileName($_) }) -join '|' | Should Be 'sentinel.txt'
        (Test-Path -LiteralPath $markerPath) | Should Be $false
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'backups') -Directory -Force -ErrorAction SilentlyContinue).Count | Should Be $backupsBefore
        @(Get-ChildItem -LiteralPath $script:root -Force | Where-Object { $_.Name -match '^\.engineering-migration-(restore|displaced)-' }).Count | Should Be 0
    } finally {
        $item = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
        if ($null -ne $item) {
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { [IO.Directory]::Delete($target) }
            elseif ($item.PSIsContainer) { Remove-Item -LiteralPath $target -Recurse -Force }
            else { [IO.File]::Delete($target) }
        }
        if (Test-Path -LiteralPath $original) { Move-Item -LiteralPath $original -Destination $target }
        Remove-Item -LiteralPath $external -Recurse -Force
    }
}

Describe 'Engineering lifecycle operations' {
    BeforeAll { Import-Module $modulePath -Force }

    BeforeEach {
        $script:root = New-LifecycleTestRoot
        Initialize-EngineeringMemory -MemoryRoot $script:root | Out-Null
        $script:projectA = New-LifecycleTestProject -MemoryRoot $script:root -CompanyId acme -ProjectId product -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git'
        $script:projectB = New-LifecycleTestProject -MemoryRoot $script:root -CompanyId other -ProjectId product -RepositoryRoot 'C:\Clones\OtherProduct' -RemoteUrl 'git@github.test:other/product.git'
    }

    AfterEach { Remove-Item -LiteralPath $script:root -Recurse -Force }

    It 'reports only the resolved project and identifies unmatched live work without writing records' {
        New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-10' -Title 'Known lifecycle work' -Branch 'fix/known-work' -Worktree 'C:\Worktrees\known-work' | Out-Null
        $before = @(Get-ChildItem -LiteralPath $script:projectA.VaultPath -Filter '*.md' -File -Recurse).Count
        $inventory = Get-EngineeringInventory -Project $script:projectA -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git')

        $inventory.CompanyId | Should Be 'acme'
        $inventory.ProjectId | Should Be 'product'
        $inventory.ActiveTasks.Count | Should Be 1
        $inventory.Worktrees.Count | Should Be 3
        ($inventory.Branches -join '|') | Should Match '(^|\|)remote-unmatched($|\|)'
        $inventory.OpenChanges.Count | Should Be 2
        $inventory.UnmatchedWorktrees.Count | Should BeGreaterThan 0
        (($inventory.UnmatchedWorktrees | ForEach-Object { $_.Worktree }) -join '|') | Should Not Match 'known-work'
        ($inventory.UnmatchedBranches -join '|') | Should Match '(^|\|)remote-unmatched($|\|)'
        $inventory.UnmatchedChanges.Count | Should Be 1
        @(Get-ChildItem -LiteralPath $script:projectA.VaultPath -Filter '*.md' -File -Recurse).Count | Should Be $before
        @(Get-ChildItem -LiteralPath $script:projectB.VaultPath -Filter '*.md' -File -Recurse | Where-Object { $_.Name -ne 'active-work.md' }).Count | Should Be 0
    }

    It 'archives a project without deleting records only after active-task acknowledgement and a reason' {
        $record = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-11' -Title 'Archive safely' -Branch 'fix/archive-safe' -Worktree 'C:\Worktrees\archive-safe'
        (Invoke-LifecycleCapturingError { Disable-EngineeringProject -CompanyId acme -ProjectId product -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
        (Invoke-LifecycleCapturingError { Disable-EngineeringProject -CompanyId acme -ProjectId product -AcknowledgeActiveTasks:$true -MemoryRoot $script:root }) | Should Not BeNullOrEmpty

        $result = Disable-EngineeringProject -CompanyId acme -ProjectId product -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Contract ended after review.' -MemoryRoot $script:root
        $result.Status | Should Be 'archived'
        (Test-Path -LiteralPath $record.Path) | Should Be $true
        (Test-Path -LiteralPath (Join-Path $script:projectA.VaultPath 'archive-reason.md')) | Should Be $true
        (Invoke-LifecycleCapturingError { Resolve-EngineeringProject -RepositoryPath 'C:\Clones\AcmeProduct' -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }) | Should Not BeNullOrEmpty
        (Get-EngineeringMemoryRegistry -MemoryRoot $script:root).projects | Where-Object { $_.companyId -eq 'acme' } | Select-Object -ExpandProperty status | Should Be 'archived'
    }

    It 'audits all company projects before atomically disabling them' {
        New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-12' -Title 'Blocking active work' -Branch 'fix/blocking-work' -Worktree 'C:\Worktrees\blocking-work' | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId api -DisplayName api -RepositoryPath 'C:\Clones\AcmeApi' -Provider github -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeApi' -RemoteUrl 'git@github.test:acme/api.git') | Out-Null

        (Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
        $registry = Get-EngineeringMemoryRegistry -MemoryRoot $script:root
        @($registry.projects | Where-Object { $_.companyId -eq 'acme' -and $_.status -eq 'active' }).Count | Should Be 2
        (@($registry.companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'

        $result = Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Reviewed every active project.' -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git')
        $result.Status | Should Be 'archived'
        $after = Get-EngineeringMemoryRegistry -MemoryRoot $script:root
        @($after.projects | Where-Object { $_.companyId -eq 'acme' -and $_.status -eq 'archived' }).Count | Should Be 2
        (@($after.companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'archived'
    }

    It 'exports only the target company and manifest before disabling' {
        New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-13' -Title 'Export safely' -Branch 'fix/export-safe' -Worktree 'C:\Worktrees\export-safe' | Out-Null
        [IO.File]::WriteAllText((Join-Path $script:root 'companies\other\private.txt'), 'other-company', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path $script:root 'personal\secret.txt'), 'personal', (New-Object Text.UTF8Encoding($false)))
        $zipPath = Join-Path $script:root 'exports\acme-export.zip'

        $result = Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $zipPath -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Legal export approved.' -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git')
        $result.ExportPath | Should Be $zipPath
        (Test-Path -LiteralPath $zipPath) | Should Be $true
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $archive = [IO.Compression.ZipFile]::OpenRead($zipPath)
        try {
            $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\', '/') })
            ($names -join '|') | Should Match '(^|\|)manifest\.json($|\|)'
            @($names | Where-Object { $_ -match '(^|/)companies/acme/' }).Count | Should BeGreaterThan 0
            @($names | Where-Object { $_ -match 'other|personal|engine|config|credential' }).Count | Should Be 0
        } finally { $archive.Dispose() }
    }

    It 'leaves the company active when export fails' {
        $blockedPath = Join-Path $script:root 'blocked-export'
        New-Item -ItemType Directory -Path $blockedPath | Out-Null
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $blockedPath -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        $registry = Get-EngineeringMemoryRegistry -MemoryRoot $script:root
        (@($registry.companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'
        (@($registry.projects | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'
    }

    It 'backs up before ordered migrations and keeps the backup after successful validation' {
        $calls = New-Object Collections.ArrayList
        $steps = @{
            2 = { param($context) [void]$calls.Add("$($context.FromVersion)->$($context.ToVersion)"); [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'config\migration-2.json'), '{"step":2}', (New-Object Text.UTF8Encoding($false))) }
            3 = { param($context) [void]$calls.Add("$($context.FromVersion)->$($context.ToVersion)"); [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'companies\acme\migration-3.txt'), 'step 3', (New-Object Text.UTF8Encoding($false))) }
        }
        $result = Invoke-EngineeringStoreMigration -TargetSchemaVersion 3 -MemoryRoot $script:root -MigrationSteps $steps

        $result.SchemaVersion | Should Be 3
        $calls | Should Be @('1->2', '2->3')
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'backups') -Directory).Count | Should Be 1
        ((Get-Content -Raw -LiteralPath (Join-Path $script:root 'config\settings.json') | ConvertFrom-Json).schemaVersion) | Should Be 3
        ((Get-Content -Raw -LiteralPath (Join-Path $script:root 'config\registry.json') | ConvertFrom-Json).schemaVersion) | Should Be 3
    }

    It 'restores config companies and personal byte-for-byte after a migration failure while retaining the backup' {
        New-Item -ItemType Directory -Path (Join-Path $script:root 'personal') -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path $script:root 'personal\original.txt'), 'portable original', (New-Object Text.UTF8Encoding($false)))
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $steps = @{
            2 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'config\new-file.json'), '{"new":true}', (New-Object Text.UTF8Encoding($false))); [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'companies\acme\changed.txt'), 'changed', (New-Object Text.UTF8Encoding($false))); throw 'injected migration failure' }
        }
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps $steps }

        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'backups') -Directory).Count | Should Be 1
    }

    It 'does nothing when the target schema version is already current' {
        $settingsPath = Join-Path $script:root 'config\settings.json'
        $settings = Get-Content -Raw -LiteralPath $settingsPath | ConvertFrom-Json
        $settings.schemaVersion = 2
        [IO.File]::WriteAllText($settingsPath, ($settings | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
        $registryPath = Join-Path $script:root 'config\registry.json'
        $registry = Get-Content -Raw -LiteralPath $registryPath | ConvertFrom-Json
        $registry.schemaVersion = 2
        [IO.File]::WriteAllText($registryPath, ($registry | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))
        $before = Get-LifecycleTreeSnapshot -Root $script:root

        $result = Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{}
        $result.Idempotent | Should Be $true
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'does not mutate live trees when the pre-mutation backup is incomplete' {
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $script:migrationStepExecuted = $false
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleCopyFailureInjector -Value { param($name) if ($name -eq 'companies') { throw 'injected backup copy failure' } }
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) $script:migrationStepExecuted = $true } } }
            $error | Should Not BeNullOrEmpty
            $error | Should Not BeNullOrEmpty
            $script:migrationStepExecuted | Should Be $false
            (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
        } finally { Set-LifecyclePrivateInjector -Name EngineeringLifecycleCopyFailureInjector -Value $null }
    }

    It 'fails closed when task membership changes after project archival preflight' {
        $script:interleaved = $false
        Set-LifecyclePrivateInjector -Name EngineeringLifecyclePreflightInjector -Value {
            param($point, $project)
            if ($point -eq 'after-project-preflight') {
                New-EngineeringTaskClaim -Project $project -TaskId 'ACME-INTERLEAVED' -Title 'Interleaved task' -Branch 'fix/interleaved' -Worktree 'C:\Worktrees\interleaved' | Out-Null
                $script:interleaved = $true
            }
        }
        try {
            $error = Invoke-LifecycleCapturingError { Disable-EngineeringProject -CompanyId acme -ProjectId product -MemoryRoot $script:root }
            $error | Should Not BeNullOrEmpty
            $script:interleaved | Should Be $true
            (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).projects | Where-Object { $_.companyId -eq 'acme' -and $_.projectId -eq 'product' })[0]).status | Should Be 'active'
        } finally { Set-LifecyclePrivateInjector -Name EngineeringLifecyclePreflightInjector -Value $null }
    }

    It 'treats unmatched live work as offboarding evidence requiring acknowledgement' {
        $repositoryRoot = Join-Path $script:root 'checkout'
        New-Item -ItemType Directory -Path $repositoryRoot | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId checkout -DisplayName checkout -RepositoryPath $repositoryRoot -Provider github -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot $repositoryRoot -RemoteUrl 'git@github.test:acme/checkout.git') | Out-Null

        (Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot $repositoryRoot -RemoteUrl 'git@github.test:acme/checkout.git') }) | Should Not BeNullOrEmpty
        $result = Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Reviewed unmatched checkout work.' -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot $repositoryRoot -RemoteUrl 'git@github.test:acme/checkout.git')
        @($result.Audit | Where-Object { $_.UnmatchedWorktrees -gt 0 -or $_.UnmatchedBranches -gt 0 -or $_.UnmatchedChanges -gt 0 }).Count | Should BeGreaterThan 0
    }

    It 'recognizes completed task identities when inventory classifies live work' {
        $record = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-OLD' -Title 'Historical work' -Branch 'fix/known-work' -Worktree 'C:\Worktrees\known-work'
        Close-EngineeringTask -Project $script:projectA -TaskId $record.Metadata.taskId -Outcome completed -Reason 'Completed historically.' | Out-Null
        $inventory = Get-EngineeringInventory -Project $script:projectA -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git')
        (($inventory.UnmatchedWorktrees | ForEach-Object { $_.Worktree }) -join '|') | Should Not Match 'known-work'
        ($inventory.UnmatchedBranches -join '|') | Should Not Match 'known-work'
    }

    It 'allows clean project and company archival with a neutral administrative reason' {
        $projectResult = Disable-EngineeringProject -CompanyId other -ProjectId product -MemoryRoot $script:root
        $projectResult.Status | Should Be 'archived'
        (Get-Content -Raw -LiteralPath (Join-Path $script:projectB.VaultPath 'archive-reason.md')) | Should Match 'Administrative archive'

        $companyResult = Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git')
        $companyResult.Status | Should Be 'archived'
    }

    It 'rolls migration back for corrupt mirrors proposals and personal learnings' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId (New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-LEARN' -Title 'Learning source' -Branch 'fix/learn-source' -Worktree 'C:\Worktrees\learn-source').Metadata.taskId -Title 'Generic validation' -Principle 'Keep boundaries explicit.' -WhyItGeneralizes 'This remains useful broadly.'
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $steps = @{ 2 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'companies\acme\company.json'), '{"invalid":true}', (New-Object Text.UTF8Encoding($false))) } }
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps $steps }
        $error | Should Not BeNullOrEmpty
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before

        $steps = @{ 2 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'companies\acme\projects\product\learning-proposals\' + $proposal.Metadata.proposalId + '.md'), 'corrupt', (New-Object Text.UTF8Encoding($false))) } }
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps $steps }
        $error | Should Not BeNullOrEmpty
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before

        New-Item -ItemType Directory -Path (Join-Path $script:root 'personal\reusable-learnings') -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path $script:root 'personal\reusable-learnings\portable.md'), 'corrupt personal record', (New-Object Text.UTF8Encoding($false)))
        $personalBefore = Get-LifecycleTreeSnapshot -Root $script:root
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'config\touch.txt'), 'touch', (New-Object Text.UTF8Encoding($false))) } } }
        $error | Should Not BeNullOrEmpty
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $personalBefore
    }

    It 'keeps registry active and preserves an existing export target when publication cannot commit' {
        $target = Join-Path $script:root 'exports\existing.zip'
        New-Item -ItemType Directory -Path (Split-Path -Parent $target) -Force | Out-Null
        [IO.File]::WriteAllBytes($target, [byte[]](1,2,3,4))
        $before = [Convert]::ToBase64String([IO.File]::ReadAllBytes($target))
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $target -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
        $error | Should Not BeNullOrEmpty
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($target)) | Should Be $before
        (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'
    }

    It 'rolls archival back when staged export publication fails' {
        $target = Join-Path $script:root 'exports\publish-fails.zip'
        $stagesBefore = @(Get-LifecycleExportTempStages)
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleArchiveFailureInjector -Value { param($point) if ($point -eq 'before-export-publish') { throw 'injected publish failure' } }
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $target -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
            $error | Should Not BeNullOrEmpty
            (Test-Path -LiteralPath $target) | Should Be $false
            (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'
            ((Get-LifecycleExportTempStages) -join '|') | Should Be ($stagesBefore -join '|')
        } finally { Set-LifecyclePrivateInjector -Name EngineeringLifecycleArchiveFailureInjector -Value $null }
    }

    It 'rejects a company junction before export can read its external sentinel' {
        $external = Join-Path $env:TEMP ('lifecycle-export-sentinel-' + [guid]::NewGuid().ToString('N'))
        $junction = Join-Path $script:projectA.VaultPath 'external-link'
        New-Item -ItemType Directory -Path $external | Out-Null
        $sentinel = Join-Path $external 'sentinel.txt'; [IO.File]::WriteAllText($sentinel, 'unchanged', (New-Object Text.UTF8Encoding($false)))
        New-Item -ItemType Junction -Path $junction -Target $external | Out-Null
        try {
            $target = Join-Path $script:root 'exports\junction.zip'
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $target -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            [IO.File]::ReadAllText($sentinel) | Should Be 'unchanged'
            (Test-Path -LiteralPath $target) | Should Be $false
            (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'
            (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).projects | Where-Object { $_.companyId -eq 'acme' -and $_.projectId -eq 'product' })[0]).status | Should Be 'active'
        } finally {
            # Directory.Delete removes the junction itself; never recurse through it into the
            # external sentinel tree under test.
            if ([IO.Directory]::Exists($junction)) { [IO.Directory]::Delete($junction) }
            if (Test-Path -LiteralPath $external) { Remove-Item -LiteralPath $external -Recurse -Force }
        }
    }

    It 'rejects an allowed-prefix staged ZIP entry absent from the manifest without offboarding' {
        $target = Join-Path $script:root 'exports\extra-entry.zip'
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleExportArchiveInjector -Value {
            param($zipPath)
            Add-Type -AssemblyName System.IO.Compression.FileSystem
            $archive = [IO.Compression.ZipFile]::Open($zipPath, 'Update')
            try {
                $writer = New-Object IO.StreamWriter($archive.CreateEntry('companies/acme/extra.txt').Open())
                try { $writer.Write('extra') } finally { $writer.Dispose() }
            } finally { $archive.Dispose() }
        }
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $target -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            (Test-Path -LiteralPath $target) | Should Be $false
            (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).companies | Where-Object { $_.companyId -eq 'acme' })[0]).status | Should Be 'active'
            (@((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).projects | Where-Object { $_.companyId -eq 'acme' -and $_.projectId -eq 'product' })[0]).status | Should Be 'active'
        } finally { Set-LifecyclePrivateInjector -Name EngineeringLifecycleExportArchiveInjector -Value $null }
    }

    It 'surfaces atomic compensation failure without truncating the project mirror' {
        $before = [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $script:projectA.VaultPath 'project.json')))
        $stagesBefore = @(Get-LifecycleExportTempStages)
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleArchiveFailureInjector -Value { throw 'force compensation' }
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleRestoreFailureInjector -Value { throw 'controlled atomic restore failure' }
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath (Join-Path $script:root 'exports\comp.zip') -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Match 'rollback also failed'
            ([IO.File]::ReadAllBytes((Join-Path $script:projectA.VaultPath 'project.json'))).Length | Should BeGreaterThan 0
            ((Get-LifecycleExportTempStages) -join '|') | Should Be ($stagesBefore -join '|')
        } finally { Set-LifecyclePrivateInjector -Name EngineeringLifecycleArchiveFailureInjector -Value $null; Set-LifecyclePrivateInjector -Name EngineeringLifecycleRestoreFailureInjector -Value $null }
    }

    It 'rejects every stale resolved-project task write after archival' {
        $staleProject = $script:projectA
        Disable-EngineeringProject -CompanyId acme -ProjectId product -MemoryRoot $script:root | Out-Null

        $claimError = Invoke-LifecycleCapturingError { New-EngineeringTaskClaim -Project $staleProject -TaskId 'ACME-STALE' -Title 'Must not write' -Branch 'fix/stale' -Worktree 'C:\Worktrees\stale' }
        $claimError | Should Not BeNullOrEmpty
        $claimError.Data['ExitCategory'] | Should Be 5
        @(Get-EngineeringTasks -Project $staleProject -Location all).Count | Should Be 0
    }

    It 'rejects every stale resolved-project mutation through the categorized lifecycle gate' {
        $staleProject = $script:projectA
        $task = New-EngineeringTaskClaim -Project $staleProject -TaskId 'ACME-MUTATE' -Title 'Mutation gate' -Branch 'fix/known-work' -Worktree 'C:\Worktrees\known-work'
        Set-EngineeringChangeRequest -Project $staleProject -TaskId $task.Metadata.taskId -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') | Out-Null
        $proposal = New-EngineeringLearningProposal -Project $staleProject -TaskId $task.Metadata.taskId -Title 'Generic boundary' -Principle 'Keep state transitions explicit.' -WhyItGeneralizes 'This applies across systems.'
        Disable-EngineeringProject -CompanyId acme -ProjectId product -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Mutation gate review.' -MemoryRoot $script:root | Out-Null
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $invoker = New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git'
        $actions = @(
            { New-EngineeringTaskClaim -Project $staleProject -TaskId 'ACME-NEW' -Title 'Blocked claim' -Branch 'fix/new' -Worktree 'C:\Worktrees\new' },
            { Resume-EngineeringTask -Project $staleProject -TaskId $task.Metadata.taskId -RepositoryPath 'C:\Clones\AcmeProduct' -AllowRebind:$true -RebindReason 'Blocked.' -CommandInvoker $invoker },
            { Set-EngineeringTaskSection -Project $staleProject -TaskId $task.Metadata.taskId -Section summary -Value 'Blocked.' },
            { Add-EngineeringTaskItem -Project $staleProject -TaskId $task.Metadata.taskId -Section fixes -Value 'Blocked.' },
            { Set-EngineeringChangeRequest -Project $staleProject -TaskId $task.Metadata.taskId -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker $invoker },
            { Invoke-EngineeringReconciliation -Project $staleProject -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker $invoker },
            { Write-EngineeringActiveIndex -Project $staleProject },
            { New-EngineeringLearningProposal -Project $staleProject -TaskId $task.Metadata.taskId -Title 'Blocked proposal' -Principle 'Keep state explicit.' -WhyItGeneralizes 'This applies broadly.' },
            { Approve-EngineeringLearning -Project $staleProject -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state changes.' -TradeOffs 'Requires explicit checks.' -MemoryRoot $script:root },
            { Close-EngineeringTask -Project $staleProject -TaskId $task.Metadata.taskId -Outcome cancelled -Reason $null }
        )
        foreach ($action in $actions) {
            $error = Invoke-LifecycleCapturingError $action
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Not Match 'NullReference|null-valued expression'
        }
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'rejects a companies ancestor junction during a zero-project export before copying external data' {
        Register-EngineeringCompany -CompanyId empty -DisplayName 'Empty company' -MemoryRoot $script:root | Out-Null
        $companiesPath = Join-Path $script:root 'companies'
        $external = Join-Path $env:TEMP ('lifecycle-companies-' + [guid]::NewGuid().ToString('N'))
        [IO.Directory]::Move($companiesPath, $external)
        New-Item -ItemType Junction -Path $companiesPath -Target $external | Out-Null
        try {
            $target = Join-Path $script:root 'exports\ancestor-junction.zip'
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId empty -Mode export-and-disable -ExportPath $target -MemoryRoot $script:root }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Match 'reparse-point ancestor'
            (Test-Path -LiteralPath $target) | Should Be $false
        } finally {
            if ([IO.Directory]::Exists($companiesPath)) { [IO.Directory]::Delete($companiesPath) }
            [IO.Directory]::Move($external, $companiesPath)
        }
    }

    It 'rejects a duplicate manifest entry and cleans the exact export stage' {
        $target = Join-Path $script:root 'exports\duplicate-manifest.zip'
        $stagesBefore = @(Get-LifecycleExportTempStages)
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleExportArchiveInjector -Value {
            param($zipPath)
            Add-Type -AssemblyName System.IO.Compression.FileSystem
            $archive = [IO.Compression.ZipFile]::Open($zipPath, 'Update')
            try {
                $writer = New-Object IO.StreamWriter($archive.CreateEntry('manifest.json').Open())
                try { $writer.Write('{"companyId":"acme","fileCount":0,"files":[]}') } finally { $writer.Dispose() }
            } finally { $archive.Dispose() }
        }
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode export-and-disable -ExportPath $target -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            (Test-Path -LiteralPath $target) | Should Be $false
            ((Get-LifecycleExportTempStages) -join '|') | Should Be ($stagesBefore -join '|')
        } finally { Set-LifecyclePrivateInjector -Name EngineeringLifecycleExportArchiveInjector -Value $null }
    }

    It 'rejects well-formed semantic migration corruption across every persisted record family' {
        $task = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-SEMANTIC' -Title 'Semantic validation' -Branch 'fix/semantic' -Worktree 'C:\Worktrees\semantic'
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId $task.Metadata.taskId -Title 'Portable boundary' -Principle 'Keep boundaries explicit.' -WhyItGeneralizes 'This applies broadly.'
        $cases = @(
            { param($context) Set-LifecycleJsonProperty -Path (Join-Path $context.MemoryRoot 'config\settings.json') -Name unexpected -Value 'accepted-too-broadly' },
            { param($context) Set-LifecycleJsonProperty -Path (Join-Path $context.MemoryRoot 'config\registry.json') -Name unexpected -Value 'accepted-too-broadly' },
            {
                param($context)
                $registryPath = Join-Path $context.MemoryRoot 'config\registry.json'; $registry = Get-Content -Raw -LiteralPath $registryPath | ConvertFrom-Json
                $company = @($registry.companies | Where-Object { $_.companyId -eq 'acme' })[0]; $company | Add-Member -NotePropertyName unexpected -NotePropertyValue 'accepted-too-broadly'
                [IO.File]::WriteAllText($registryPath, ($registry | ConvertTo-Json -Depth 12), (New-Object Text.UTF8Encoding($false)))
                Set-LifecycleJsonProperty -Path (Join-Path $context.MemoryRoot 'companies\acme\company.json') -Name unexpected -Value 'accepted-too-broadly'
            },
            { param($context) $path = Join-Path $context.MemoryRoot 'companies\acme\projects\product\active\ACME-SEMANTIC.md'; $content = [IO.File]::ReadAllText($path); [IO.File]::WriteAllText($path, ($content -replace '"schemaVersion"\s*:\s*1\s*,', '"schemaVersion": 1,"unexpected": true,'), (New-Object Text.UTF8Encoding($false))) },
            { param($context) $path = Join-Path $context.MemoryRoot ('companies\acme\projects\product\learning-proposals\' + $proposal.Metadata.proposalId + '.md'); $content = [IO.File]::ReadAllText($path); [IO.File]::WriteAllText($path, ($content -replace '"sourceTaskId"\s*:\s*"ACME-SEMANTIC"', '"sourceTaskId": "MISSING-999"'), (New-Object Text.UTF8Encoding($false))) },
            { param($context) $path = Join-Path $context.MemoryRoot ('companies\acme\projects\product\learning-proposals\' + $proposal.Metadata.proposalId + '.md'); $content = [IO.File]::ReadAllText($path); [IO.File]::WriteAllText($path, ($content -replace '"status"\s*:\s*"pending"', '"status": "approved"'), (New-Object Text.UTF8Encoding($false))) }
        )
        foreach ($case in $cases) {
            $before = Get-LifecycleTreeSnapshot -Root $script:root
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = $case } }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
        }
    }

    It 'rejects approved-linkage and portable-learning semantic corruption during migration' {
        $task = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-PORTABLE' -Title 'Portable validation' -Branch 'fix/portable' -Worktree 'C:\Worktrees\portable'
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId $task.Metadata.taskId -Title 'Portable rule' -Principle 'Keep boundaries explicit.' -WhyItGeneralizes 'This applies broadly.'
        $proposalPath = $proposal.Path
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $steps = @{ 2 = {
            param($context)
            $learningId = 'LEARN-20260817-BEEF'; $learningPath = Join-Path $context.MemoryRoot ('personal\reusable-learnings\' + $learningId + '.md')
            $content = [IO.File]::ReadAllText($proposalPath) -replace '"status"\s*:\s*"pending"', ('"status": "approved",' + "`r`n" + '  "learningId": "' + $learningId + '"')
            [IO.File]::WriteAllText($proposalPath, $content, (New-Object Text.UTF8Encoding($false)))
            $portable = "<!-- engineering-memory:reusable-learning:start`r`n{`r`n  `"schemaVersion`": 1,`r`n  `"learningId`": `"$learningId`",`r`n  `"title`": `"Portable rule`",`r`n  `"createdAt`": `"2026-08-17T10:00:00+05:00`",`r`n  `"updatedAt`": `"2026-08-17T10:00:00+05:00`"`r`n}`r`nengineering-memory:reusable-learning:end -->`r`n`r`n# ${learningId}: Portable rule`r`n`r`n## Principle`r`nUse https://example.test as a boundary.`r`n`r`n## When to apply`r`nWhen state changes.`r`n`r`n## Trade-offs`r`nRequires validation.`r`n"
            [IO.File]::WriteAllText($learningPath, $portable, (New-Object Text.UTF8Encoding($false)))
        } }
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps $steps }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'recovers byte-identically from injected migration restoration preparation and swap failures' {
        foreach ($injectorName in @('EngineeringLifecycleMigrationPrepareFailureInjector', 'EngineeringLifecycleMigrationSwapFailureInjector')) {
            $before = Get-LifecycleTreeSnapshot -Root $script:root
            $global:LifecycleRestoreInjectionObserved = $false
            Set-LifecyclePrivateInjector -Name $injectorName -Value { param($point, $name, $target, $prepared, $displaced) $global:LifecycleRestoreInjectionObserved = $true; throw "injected restoration $point failure" }
            try {
                $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) [IO.File]::WriteAllText((Join-Path $context.MemoryRoot 'config\mutation.txt'), 'mutated', (New-Object Text.UTF8Encoding($false))); throw 'force rollback' } } }
                $error | Should Not BeNullOrEmpty
                $error.Data['ExitCategory'] | Should Be 5
                $global:LifecycleRestoreInjectionObserved | Should Be $true
                (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
            } finally {
                Set-LifecyclePrivateInjector -Name $injectorName -Value $null
                Remove-Variable -Name LifecycleRestoreInjectionObserved -Scope Global -ErrorAction SilentlyContinue
            }
        }
    }

    It 'blocks every store mutator while a foreign maintenance owner is active' {
        $task = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-MAINT' -Title 'Maintenance gate' -Branch 'fix/known-work' -Worktree 'C:\Worktrees\known-work'
        Set-EngineeringChangeRequest -Project $script:projectA -TaskId $task.Metadata.taskId -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git') | Out-Null
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId $task.Metadata.taskId -Title 'Portable maintenance rule' -Principle 'Drain writers before snapshots.' -WhyItGeneralizes 'Concurrent stores need one maintenance boundary.'
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        [IO.File]::WriteAllText($markerPath, '{"schemaVersion":1,"ownerId":"foreign-owner","operation":"migration","createdAt":"2026-08-17T10:00:00Z"}', (New-Object Text.UTF8Encoding($false)))
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $invokerA = New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git'
        $invokerBlocked = New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\Blocked' -RemoteUrl 'git@github.test:blocked/project.git'
        $actions = @(
            { Register-EngineeringCompany -CompanyId blocked -DisplayName 'Blocked' -MemoryRoot $script:root },
            { Register-EngineeringProject -CompanyId acme -ProjectId blocked -DisplayName 'Blocked' -RepositoryPath 'C:\Clones\Blocked' -Provider github -MemoryRoot $script:root -CommandInvoker $invokerBlocked },
            { Add-EngineeringIgnoredRepository -RepositoryPath 'C:\Clones\Ignored' -MemoryRoot $script:root -CommandInvoker (New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\Ignored' -RemoteUrl 'git@github.test:ignored/project.git') },
            { New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-BLOCKED' -Title 'Blocked claim' -Branch 'fix/blocked' -Worktree 'C:\Worktrees\blocked' },
            { Resume-EngineeringTask -Project $script:projectA -TaskId $task.Metadata.taskId -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker $invokerA },
            { Set-EngineeringTaskSection -Project $script:projectA -TaskId $task.Metadata.taskId -Section summary -Value 'Blocked.' },
            { Add-EngineeringTaskItem -Project $script:projectA -TaskId $task.Metadata.taskId -Section progress -Value 'Blocked.' },
            { Set-EngineeringChangeRequest -Project $script:projectA -TaskId $task.Metadata.taskId -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker $invokerA },
            { Invoke-EngineeringReconciliation -Project $script:projectA -RepositoryPath 'C:\Clones\AcmeProduct' -CommandInvoker $invokerA },
            { Write-EngineeringActiveIndex -Project $script:projectA },
            { New-EngineeringLearningProposal -Project $script:projectA -TaskId $task.Metadata.taskId -Title 'Blocked proposal' -Principle 'Keep state explicit.' -WhyItGeneralizes 'This applies broadly.' },
            { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'During maintenance.' -TradeOffs 'Requires serialization.' -MemoryRoot $script:root },
            { Close-EngineeringTask -Project $script:projectA -TaskId $task.Metadata.taskId -Outcome cancelled -Reason 'Blocked.' },
            { Disable-EngineeringProject -CompanyId acme -ProjectId product -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Blocked.' -MemoryRoot $script:root },
            { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Blocked.' -MemoryRoot $script:root -CommandInvoker $invokerA }
        )
        try {
            $errors = New-Object 'object[]' $actions.Count
            for ($index = 0; $index -lt $actions.Count; $index++) { $errors[$index] = Invoke-LifecycleCapturingError $actions[$index] }
            $errors.Count | Should Be $actions.Count
            foreach ($error in $errors) {
                $error | Should Not BeNullOrEmpty
                $error.Data['ExitCategory'] | Should Be 5
                $error.Message | Should Match 'maintenance'
            }
            (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
        } finally {
            if (Test-Path -LiteralPath $markerPath -PathType Leaf) { [IO.File]::Delete($markerPath) }
        }
    }

    It 'drains an in-flight project mutation before backup and rejects a mutation after gate publication' {
        $enteredPath = Join-Path $script:root 'state\inflight-entered.signal'
        $releasePath = Join-Path $script:root 'state\inflight-release.signal'
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        $job = Start-Job -ScriptBlock {
            param($modulePath, $project, $enteredPath, $releasePath)
            Import-Module $modulePath -Force
            $injector = {
                [IO.File]::WriteAllText($enteredPath, 'entered', (New-Object Text.UTF8Encoding($false)))
                $deadline = [DateTime]::UtcNow.AddSeconds(20)
                while (-not (Test-Path -LiteralPath $releasePath -PathType Leaf) -and [DateTime]::UtcNow -lt $deadline) { Start-Sleep -Milliseconds 50 }
                if (-not (Test-Path -LiteralPath $releasePath -PathType Leaf)) { throw 'Timed out waiting for migration drain release.' }
            }.GetNewClosure()
            & (Get-Module EngineeringMemory) { param($value) $script:EngineeringIndexWriteFailureInjector = $value } $injector
            New-EngineeringTaskClaim -Project $project -TaskId 'ACME-INFLIGHT' -Title 'In-flight claim' -Branch 'fix/inflight' -Worktree 'C:\Worktrees\inflight' | Out-Null
        } -ArgumentList $modulePath, $script:projectA, $enteredPath, $releasePath
        $global:LifecycleMaintenanceGateObserved = $false
        $global:LifecycleMaintenanceMutationError = $null
        $global:LifecycleMaintenanceProject = $script:projectB
        $global:LifecycleMaintenanceReleasePath = $releasePath
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleMaintenanceGateInjector -Value {
            param($point, $ownerId, $publishedMarkerPath)
            if ($point -ne 'after-publish') { return }
            $global:LifecycleMaintenanceGateObserved = (Test-Path -LiteralPath $publishedMarkerPath -PathType Leaf)
            $global:LifecycleMaintenanceMutationError = Invoke-LifecycleCapturingError { New-EngineeringTaskClaim -Project $global:LifecycleMaintenanceProject -TaskId 'OTHER-BLOCKED' -Title 'Blocked after gate' -Branch 'fix/blocked-after-gate' -Worktree 'C:\Worktrees\blocked-after-gate' }
            [IO.File]::WriteAllText($global:LifecycleMaintenanceReleasePath, 'release', (New-Object Text.UTF8Encoding($false)))
        }
        try {
            $deadline = [DateTime]::UtcNow.AddSeconds(15)
            while (-not (Test-Path -LiteralPath $enteredPath -PathType Leaf) -and $job.State -eq 'Running' -and [DateTime]::UtcNow -lt $deadline) { Start-Sleep -Milliseconds 50 }
            (Test-Path -LiteralPath $enteredPath -PathType Leaf) | Should Be $true
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) throw 'force rollback after drain' } } }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
        } finally {
            if (-not (Test-Path -LiteralPath $releasePath -PathType Leaf)) { [IO.File]::WriteAllText($releasePath, 'release', (New-Object Text.UTF8Encoding($false))) }
            Wait-Job -Job $job -Timeout 20 | Out-Null
            $jobOutput = Receive-Job -Job $job -ErrorAction SilentlyContinue
            $jobState = $job.State
            Remove-Job -Job $job -Force
            Set-LifecyclePrivateInjector -Name EngineeringLifecycleMaintenanceGateInjector -Value $null
        }
        $jobState | Should Be 'Completed'
        $global:LifecycleMaintenanceGateObserved | Should Be $true
        $global:LifecycleMaintenanceMutationError | Should Not BeNullOrEmpty
        $global:LifecycleMaintenanceMutationError.Data['ExitCategory'] | Should Be 5
        (Test-Path -LiteralPath $markerPath) | Should Be $false
        @(Get-EngineeringTasks -Project $script:projectA -Location active | Where-Object { $_.Metadata.taskId -eq 'ACME-INFLIGHT' }).Count | Should Be 1
        $backup = @(Get-ChildItem -LiteralPath (Join-Path $script:root 'backups') -Directory | Sort-Object Name -Descending)[0]
        [IO.File]::ReadAllText((Join-Path $backup.FullName 'companies\acme\projects\product\active-work.md')) | Should Match 'ACME-INFLIGHT'
        foreach ($name in @('LifecycleMaintenanceGateObserved','LifecycleMaintenanceMutationError','LifecycleMaintenanceProject','LifecycleMaintenanceReleasePath')) { Remove-Variable -Name $name -Scope Global -ErrorAction SilentlyContinue }
    }

    It 'cleans its owned maintenance marker on success and failure without deleting a collision owner' {
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) } } | Out-Null
        (Test-Path -LiteralPath $markerPath) | Should Be $false

        $failure = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 3 -MemoryRoot $script:root -MigrationSteps @{ 3 = { param($context) throw 'owned failure' } } }
        $failure | Should Not BeNullOrEmpty
        $failure.Data['ExitCategory'] | Should Be 5
        (Test-Path -LiteralPath $markerPath) | Should Be $false

        $foreign = '{"schemaVersion":1,"ownerId":"do-not-delete","operation":"migration","createdAt":"2026-08-17T10:00:00Z"}'
        [IO.File]::WriteAllText($markerPath, $foreign, (New-Object Text.UTF8Encoding($false)))
        try {
            $collision = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 3 -MemoryRoot $script:root -MigrationSteps @{ 3 = { param($context) } } }
            $collision | Should Not BeNullOrEmpty
            $collision.Data['ExitCategory'] | Should Be 5
            $collision.Message | Should Match 'maintenance'
            [IO.File]::ReadAllText($markerPath) | Should Be $foreign
        } finally { if (Test-Path -LiteralPath $markerPath -PathType Leaf) { [IO.File]::Delete($markerPath) } }
    }

    It 'surfaces owned maintenance-marker cleanup failure' {
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleMaintenanceGateInjector -Value { param($point) if ($point -eq 'before-clear') { throw 'injected maintenance cleanup failure' } }
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) } } }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Match 'cleanup failure'
            (Test-Path -LiteralPath $markerPath -PathType Leaf) | Should Be $true
        } finally {
            Set-LifecyclePrivateInjector -Name EngineeringLifecycleMaintenanceGateInjector -Value $null
            if (Test-Path -LiteralPath $markerPath -PathType Leaf) { [IO.File]::Delete($markerPath) }
        }
    }

    It 'restores exact directory trees when a failing migration replaces each tree with a file' {
        $cases = @(
            [pscustomobject]@{ Name = 'config'; Step = { param($context) $target = Join-Path $context.MemoryRoot 'config'; [IO.Directory]::Delete($target, $true); [IO.File]::WriteAllText($target, 'replacement-config', (New-Object Text.UTF8Encoding($false))); throw 'replace-config' } },
            [pscustomobject]@{ Name = 'companies'; Step = { param($context) $target = Join-Path $context.MemoryRoot 'companies'; [IO.Directory]::Delete($target, $true); [IO.File]::WriteAllText($target, 'replacement-companies', (New-Object Text.UTF8Encoding($false))); throw 'replace-companies' } },
            [pscustomobject]@{ Name = 'personal'; Step = { param($context) $target = Join-Path $context.MemoryRoot 'personal'; [IO.Directory]::Delete($target, $true); [IO.File]::WriteAllText($target, 'replacement-personal', (New-Object Text.UTF8Encoding($false))); throw 'replace-personal' } }
        )
        foreach ($case in $cases) {
            $before = Get-LifecycleTreeSnapshot -Root $script:root
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = $case.Step } }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            (Get-Item -LiteralPath (Join-Path $script:root $case.Name) -Force).PSIsContainer | Should Be $true
            (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
        }
    }

    It 'rejects a migration step that advances settings and registry schema versions before final publication' {
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = {
            param($context)
            foreach ($relative in @('config\settings.json','config\registry.json')) {
                $path = Join-Path $context.MemoryRoot $relative
                $value = [IO.File]::ReadAllText($path) | ConvertFrom-Json
                $value.schemaVersion = 2
                [IO.File]::WriteAllText($path, ($value | ConvertTo-Json -Depth 12), (New-Object Text.UTF8Encoding($false)))
            }
        } } }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        $error.Message | Should Match 'schema version'
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'rejects a well-formed proposal whose metadata and header use a blank title' {
        $task = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-BLANK' -Title 'Blank title source' -Branch 'fix/blank-title' -Worktree 'C:\Worktrees\blank-title'
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId $task.Metadata.taskId -Title 'Nonblank title' -Principle 'Keep titles explicit.' -WhyItGeneralizes 'Readable records need stable labels.'
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = {
            param($context)
            $proposalFile = @(Get-ChildItem -LiteralPath (Join-Path $context.MemoryRoot 'companies\acme\projects\product\learning-proposals') -File -Filter '*.md')[0]
            $proposalPath = $proposalFile.FullName
            $proposalId = [IO.Path]::GetFileNameWithoutExtension($proposalFile.Name)
            $content = [IO.File]::ReadAllText($proposalPath)
            $content = $content -replace '"title"\s*:\s*"Nonblank title"', '"title": "   "'
            $content = $content -replace ('# ' + [regex]::Escape($proposalId) + ': Nonblank title'), ('# ' + $proposalId + ':    ')
            [IO.File]::WriteAllText($proposalPath, $content, (New-Object Text.UTF8Encoding($false)))
        } } }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        $error.Message | Should Match 'title is required'
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'drains an in-flight personal learning approval before backup and rollback' {
        $task = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-PERSONAL' -Title 'Personal drain source' -Branch 'fix/personal-drain' -Worktree 'C:\Worktrees\personal-drain'
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId $task.Metadata.taskId -Title 'Personal drain rule' -Principle 'Drain personal writers before backup.' -WhyItGeneralizes 'Global stores need explicit serialization.'
        $enteredPath = Join-Path $script:root 'state\personal-entered.signal'
        $releasePath = Join-Path $script:root 'state\personal-release.signal'
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        $job = Start-Job -ScriptBlock {
            param($modulePath, $project, $proposalId, $memoryRoot, $enteredPath, $releasePath)
            Import-Module $modulePath -Force
            $injector = {
                [IO.File]::WriteAllText($enteredPath, 'entered', (New-Object Text.UTF8Encoding($false)))
                $deadline = [DateTime]::UtcNow.AddSeconds(20)
                while (-not (Test-Path -LiteralPath $releasePath -PathType Leaf) -and [DateTime]::UtcNow -lt $deadline) { Start-Sleep -Milliseconds 50 }
                if (-not (Test-Path -LiteralPath $releasePath -PathType Leaf)) { throw 'Timed out waiting for personal maintenance drain release.' }
            }.GetNewClosure()
            & (Get-Module EngineeringMemory) { param($value) $script:EngineeringPersonalLearningMutationInjector = $value } $injector
            Approve-EngineeringLearning -Project $project -ProposalId $proposalId -Approved:$true -WhenToApply 'Before global snapshots.' -TradeOffs 'Requires a short maintenance pause.' -MemoryRoot $memoryRoot | Out-Null
        } -ArgumentList $modulePath, $script:projectA, ([string]$proposal.Metadata.proposalId), $script:root, $enteredPath, $releasePath
        $global:LifecyclePersonalGateObserved = $false
        $global:LifecyclePersonalReleasePath = $releasePath
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleMaintenanceGateInjector -Value {
            param($point, $ownerId, $publishedMarkerPath)
            if ($point -eq 'after-publish') {
                $global:LifecyclePersonalGateObserved = (Test-Path -LiteralPath $publishedMarkerPath -PathType Leaf)
                [IO.File]::WriteAllText($global:LifecyclePersonalReleasePath, 'release', (New-Object Text.UTF8Encoding($false)))
            }
        }
        try {
            $deadline = [DateTime]::UtcNow.AddSeconds(15)
            while (-not (Test-Path -LiteralPath $enteredPath -PathType Leaf) -and $job.State -eq 'Running' -and [DateTime]::UtcNow -lt $deadline) { Start-Sleep -Milliseconds 50 }
            (Test-Path -LiteralPath $enteredPath -PathType Leaf) | Should Be $true
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) throw 'force rollback after personal drain' } } }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
        } finally {
            if (-not (Test-Path -LiteralPath $releasePath -PathType Leaf)) { [IO.File]::WriteAllText($releasePath, 'release', (New-Object Text.UTF8Encoding($false))) }
            Wait-Job -Job $job -Timeout 20 | Out-Null
            $jobState = $job.State
            Receive-Job -Job $job -ErrorAction SilentlyContinue | Out-Null
            Remove-Job -Job $job -Force
            Set-LifecyclePrivateInjector -Name EngineeringLifecycleMaintenanceGateInjector -Value $null
        }
        $jobState | Should Be 'Completed'
        $global:LifecyclePersonalGateObserved | Should Be $true
        (Test-Path -LiteralPath $markerPath) | Should Be $false
        [IO.File]::ReadAllText([string]$proposal.Path) | Should Match '"status"\s*:\s*"approved"'
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File -Filter '*.md').Count | Should Be 1
        $backup = @(Get-ChildItem -LiteralPath (Join-Path $script:root 'backups') -Directory | Sort-Object Name -Descending)[0]
        [IO.File]::ReadAllText((Join-Path $backup.FullName ('companies\acme\projects\product\learning-proposals\' + $proposal.Metadata.proposalId + '.md'))) | Should Match '"status"\s*:\s*"approved"'
        @(Get-ChildItem -LiteralPath (Join-Path $backup.FullName 'personal\reusable-learnings') -File -Filter '*.md').Count | Should Be 1
        foreach ($name in @('LifecyclePersonalGateObserved','LifecyclePersonalReleasePath')) { Remove-Variable -Name $name -Scope Global -ErrorAction SilentlyContinue }
    }

    It 'rejects a config root junction before publishing maintenance or reading external data' {
        Assert-LifecycleMigrationRejectsRootJunction -Name config
    }

    It 'rejects a companies root junction before publishing maintenance or reading external data' {
        Assert-LifecycleMigrationRejectsRootJunction -Name companies
    }

    It 'rejects a personal root junction before publishing maintenance or reading external data' {
        Assert-LifecycleMigrationRejectsRootJunction -Name personal
    }

    It 'compensates a project gate when maintenance begins before the registry commit lock' {
        $registryPath = Join-Path $script:root 'config\registry.json'
        $projectMirror = Join-Path $script:projectA.VaultPath 'project.json'
        $reasonPath = Join-Path $script:projectA.VaultPath 'archive-reason.md'
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        $beforeRegistry = [IO.File]::ReadAllBytes($registryPath)
        $beforeProject = [IO.File]::ReadAllBytes($projectMirror)
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleRegistryCommitInjector -Value {
            param($operation)
            if ($operation -eq 'project') { [IO.File]::WriteAllText($markerPath, '{"schemaVersion":1,"ownerId":"migration-wins","operation":"migration","createdAt":"2026-08-17T10:00:00Z"}', (New-Object Text.UTF8Encoding($false))) }
        }.GetNewClosure()
        try { $error = Invoke-LifecycleCapturingError { Disable-EngineeringProject -CompanyId acme -ProjectId product -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Maintenance race.' -MemoryRoot $script:root } }
        finally {
            Set-LifecyclePrivateInjector -Name EngineeringLifecycleRegistryCommitInjector -Value $null
            if (Test-Path -LiteralPath $markerPath -PathType Leaf) { [IO.File]::Delete($markerPath) }
        }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($registryPath)) | Should Be ([Convert]::ToBase64String($beforeRegistry))
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($projectMirror)) | Should Be ([Convert]::ToBase64String($beforeProject))
        (Test-Path -LiteralPath $reasonPath) | Should Be $false
    }

    It 'compensates every company project gate when maintenance begins before the registry commit lock' {
        $registryPath = Join-Path $script:root 'config\registry.json'
        $companyMirror = Join-Path $script:root 'companies\acme\company.json'
        $projectMirror = Join-Path $script:projectA.VaultPath 'project.json'
        $reasonPath = Join-Path $script:projectA.VaultPath 'archive-reason.md'
        $markerPath = Join-Path $script:root 'state\maintenance.json'
        $beforeRegistry = [IO.File]::ReadAllBytes($registryPath)
        $beforeCompany = [IO.File]::ReadAllBytes($companyMirror)
        $beforeProject = [IO.File]::ReadAllBytes($projectMirror)
        Set-LifecyclePrivateInjector -Name EngineeringLifecycleRegistryCommitInjector -Value {
            param($operation)
            if ($operation -eq 'company') { [IO.File]::WriteAllText($markerPath, '{"schemaVersion":1,"ownerId":"migration-wins","operation":"migration","createdAt":"2026-08-17T10:00:00Z"}', (New-Object Text.UTF8Encoding($false))) }
        }.GetNewClosure()
        $invoker = New-LifecycleCommandInvoker -RepositoryRoot 'C:\Clones\AcmeProduct' -RemoteUrl 'git@github.test:acme/product.git'
        try { $error = Invoke-LifecycleCapturingError { Invoke-EngineeringCompanyOffboarding -CompanyId acme -Mode disable -AcknowledgeActiveTasks:$true -AcknowledgementReason 'Maintenance race.' -MemoryRoot $script:root -CommandInvoker $invoker } }
        finally {
            Set-LifecyclePrivateInjector -Name EngineeringLifecycleRegistryCommitInjector -Value $null
            if (Test-Path -LiteralPath $markerPath -PathType Leaf) { [IO.File]::Delete($markerPath) }
        }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($registryPath)) | Should Be ([Convert]::ToBase64String($beforeRegistry))
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($companyMirror)) | Should Be ([Convert]::ToBase64String($beforeCompany))
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($projectMirror)) | Should Be ([Convert]::ToBase64String($beforeProject))
        (Test-Path -LiteralPath $reasonPath) | Should Be $false
    }

    It 'rejects a nested proposal directory and rolls it back' {
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = { param($context) New-Item -ItemType Directory -Path (Join-Path $context.MemoryRoot 'companies\acme\projects\product\learning-proposals\nested') | Out-Null } } }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        $error.Message | Should Match 'proposal'
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'rejects a malformed learning record hidden in a nested personal directory and rolls it back' {
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = {
            param($context)
            $nested = Join-Path $context.MemoryRoot 'personal\reusable-learnings\nested'
            New-Item -ItemType Directory -Path $nested | Out-Null
            [IO.File]::WriteAllText((Join-Path $nested 'malformed.md'), 'not a canonical learning', (New-Object Text.UTF8Encoding($false)))
        } } }
        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 5
        $error.Message | Should Match 'personal'
        (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
    }

    It 'rejects an empty reparse directory in the flat proposal layout without touching its target' {
        $external = Join-Path $env:TEMP ('engineering-lifecycle-empty-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $external | Out-Null
        $before = Get-LifecycleTreeSnapshot -Root $script:root
        $junctionPath = Join-Path $script:projectA.VaultPath 'learning-proposals\external-empty'
        $step = { param($context) New-Item -ItemType Junction -Path $junctionPath -Target $external | Out-Null }.GetNewClosure()
        try {
            $error = Invoke-LifecycleCapturingError { Invoke-EngineeringStoreMigration -TargetSchemaVersion 2 -MemoryRoot $script:root -MigrationSteps @{ 2 = $step } }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Match 'reparse'
            @([IO.Directory]::EnumerateFileSystemEntries($external)).Count | Should Be 0
            (Get-LifecycleTreeSnapshot -Root $script:root) | Should Be $before
        } finally {
            $item = Get-Item -LiteralPath $junctionPath -Force -ErrorAction SilentlyContinue
            if ($null -ne $item -and ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { [IO.Directory]::Delete($junctionPath) }
            Remove-Item -LiteralPath $external -Recurse -Force
        }
    }
}
