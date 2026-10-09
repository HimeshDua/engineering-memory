$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-InstructionsTestRoot {
    $root = Join-Path $env:TEMP ('engineering-instructions-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-InstructionsCommandInvoker {
    param([string] $RepositoryRoot = 'C:\Scratch\unregistered', [string] $RemoteUrl = 'git@github.test:scratch/repo.git', [switch] $FailGit, [switch] $FailProvider)
    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
        $command = $Arguments -join ' '
        if ($File -eq 'git') {
            if ($FailGit) { return [pscustomobject]@{ ExitCode = 128; StdOut = ''; StdErr = 'missing git' } }
            switch ($command) {
                'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
                'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot\.git`n"; StdErr = '' } }
                'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
                'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
                'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = "worktree $RepositoryRoot`nHEAD 111`nbranch refs/heads/main`n"; StdErr = '' } }
                'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
                default { throw "Unexpected fake git command: $command" }
            }
        }
        if ($File -eq 'gh') {
            if ($FailProvider) { return [pscustomobject]@{ ExitCode = 1; StdOut = ''; StdErr = 'provider unavailable' } }
            if ($Arguments[0] -eq 'auth') { return [pscustomobject]@{ ExitCode = 0; StdOut = 'authenticated'; StdErr = '' } }
        }
        throw "Unexpected fake command: $File $command"
    }.GetNewClosure()
}

function Get-InstructionsError {
    param([scriptblock] $Action)
    try { & $Action | Out-Null; return $null } catch { return $_.Exception }
}

function Get-InstructionsBytes {
    param([string] $Path)
    return [Convert]::ToBase64String([IO.File]::ReadAllBytes($Path))
}

Describe 'Portable engineering-memory instructions and health' {
    BeforeAll { Import-Module $modulePath -Force }

    BeforeEach {
        $script:root = New-InstructionsTestRoot
        Initialize-EngineeringMemory -MemoryRoot $script:root | Out-Null
        $script:codexPath = Join-Path $script:root 'fake-profile\codex\AGENTS.md'
        $script:claudePath = Join-Path $script:root 'fake-profile\claude\CLAUDE.md'
        New-Item -ItemType Directory -Path (Split-Path -Parent $script:codexPath) -Force | Out-Null
        New-Item -ItemType Directory -Path (Split-Path -Parent $script:claudePath) -Force | Out-Null
        foreach ($relative in @(
            'EngineeringMemory.psm1', 'agent-workflow.md',
            'lib\Core.ps1', 'lib\GitContext.ps1', 'lib\Providers.ps1', 'lib\Registry.ps1', 'lib\Records.ps1', 'lib\Overlap.ps1', 'lib\Reconciliation.ps1', 'lib\Learnings.ps1', 'lib\Lifecycle.ps1', 'lib\Instructions.ps1',
            'providers\GitHubProvider.ps1', 'providers\LocalProvider.ps1',
            'templates\task.md', 'templates\learning-proposal.md', 'templates\reusable-learning.md'
        )) {
            $destination = Join-Path $script:root ('engine\' + $relative)
            New-Item -ItemType Directory -Path (Split-Path -Parent $destination) -Force | Out-Null
            [IO.File]::Copy((Join-Path $engineRoot $relative), $destination, $true)
        }
    }

    AfterEach { if (Test-Path -LiteralPath $script:root) { Remove-Item -LiteralPath $script:root -Recurse -Force } }

    It 'preserves unrelated bytes, creates missing Claude instructions, and is idempotent' {
        $prefix = [Text.Encoding]::UTF8.GetBytes("# Existing`r`n`r`nKeep these bytes.`r`n")
        [IO.File]::WriteAllBytes($script:codexPath, $prefix)
        $beforePrefix = Get-InstructionsBytes -Path $script:codexPath

        Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath | Out-Null
        $firstCodex = Get-InstructionsBytes -Path $script:codexPath
        $firstClaude = Get-InstructionsBytes -Path $script:claudePath
        Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath | Out-Null

        [Convert]::ToBase64String(([IO.File]::ReadAllBytes($script:codexPath)[0..($prefix.Length - 1)])) | Should Be $beforePrefix
        ([regex]::Matches((Get-Content -LiteralPath $script:codexPath -Raw), 'portable-engineering-memory:start')).Count | Should Be 1
        ([regex]::Matches((Get-Content -LiteralPath $script:claudePath -Raw), 'portable-engineering-memory:start')).Count | Should Be 1
        (Test-Path -LiteralPath $script:claudePath -PathType Leaf) | Should Be $true
        (Get-InstructionsBytes -Path $script:codexPath) | Should Be $firstCodex
        (Get-InstructionsBytes -Path $script:claudePath) | Should Be $firstClaude
    }

    It 'rejects malformed or duplicate markers without rewriting either instruction file' {
        [IO.File]::WriteAllText($script:codexPath, "before`r`n<!-- portable-engineering-memory:start -->`r`nafter`r`n", (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($script:claudePath, "claude before`r`n", (New-Object Text.UTF8Encoding($false)))
        $codexBefore = Get-InstructionsBytes -Path $script:codexPath
        $claudeBefore = Get-InstructionsBytes -Path $script:claudePath

        (Get-InstructionsError { Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath }) | Should Not BeNullOrEmpty
        (Get-InstructionsBytes -Path $script:codexPath) | Should Be $codexBefore
        (Get-InstructionsBytes -Path $script:claudePath) | Should Be $claudeBefore

        [IO.File]::WriteAllText($script:codexPath, "<!-- portable-engineering-memory:start -->`r`nx`r`n<!-- portable-engineering-memory:end -->`r`n<!-- portable-engineering-memory:start -->`r`ny`r`n<!-- portable-engineering-memory:end -->", (New-Object Text.UTF8Encoding($false)))
        $duplicateBefore = Get-InstructionsBytes -Path $script:codexPath
        (Get-InstructionsError { Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath }) | Should Not BeNullOrEmpty
        (Get-InstructionsBytes -Path $script:codexPath) | Should Be $duplicateBefore
    }

    It 'rejects out-of-order markers without rewriting either instruction file' {
        [IO.File]::WriteAllText($script:codexPath, "prefix`n<!-- portable-engineering-memory:end -->`nbody`n<!-- portable-engineering-memory:start -->`nsuffix", (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($script:claudePath, 'claude original', (New-Object Text.UTF8Encoding($false)))
        $codexBefore = Get-InstructionsBytes -Path $script:codexPath
        $claudeBefore = Get-InstructionsBytes -Path $script:claudePath

        (Get-InstructionsError { Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath }) | Should Not BeNullOrEmpty
        (Get-InstructionsBytes -Path $script:codexPath) | Should Be $codexBefore
        (Get-InstructionsBytes -Path $script:claudePath) | Should Be $claudeBefore
    }

    It 'replaces only the managed byte span for LF CRLF mixed and no-final-newline files' {
        $start = '<!-- portable-engineering-memory:start -->'
        $end = '<!-- portable-engineering-memory:end -->'
        $cases = @(
            [pscustomobject]@{ Name = 'lf'; Prefix = [Text.Encoding]::UTF8.GetBytes("prefix-lf`n"); Managed = "$start`nold`n$end"; Suffix = [Text.Encoding]::UTF8.GetBytes("`nsuffix-lf`n") },
            [pscustomobject]@{ Name = 'crlf'; Prefix = [Text.Encoding]::UTF8.GetBytes("prefix-crlf`r`n"); Managed = "$start`r`nold`r`n$end"; Suffix = [Text.Encoding]::UTF8.GetBytes("`r`nsuffix-crlf`r`n") },
            [pscustomobject]@{ Name = 'mixed'; Prefix = [Text.Encoding]::UTF8.GetBytes("prefix-mixed`r`n"); Managed = "$start`nold`r`n$end"; Suffix = [Text.Encoding]::UTF8.GetBytes("`r`nsuffix-mixed`n") },
            [pscustomobject]@{ Name = 'no-final-newline'; Prefix = [Text.Encoding]::UTF8.GetBytes("prefix-final`n"); Managed = "$start`nold`n$end"; Suffix = [byte[]]@() }
        )
        foreach ($case in $cases) {
            $codex = Join-Path $script:root ('fake-profile\' + $case.Name + '-AGENTS.md')
            $claude = Join-Path $script:root ('fake-profile\' + $case.Name + '-CLAUDE.md')
            $managedBytes = [Text.Encoding]::UTF8.GetBytes($case.Managed)
            $bytes = New-Object byte[] ($case.Prefix.Length + $managedBytes.Length + $case.Suffix.Length)
            [Array]::Copy($case.Prefix, 0, $bytes, 0, $case.Prefix.Length)
            [Array]::Copy($managedBytes, 0, $bytes, $case.Prefix.Length, $managedBytes.Length)
            [Array]::Copy($case.Suffix, 0, $bytes, $case.Prefix.Length + $managedBytes.Length, $case.Suffix.Length)
            [IO.File]::WriteAllBytes($codex, $bytes)
            [IO.File]::WriteAllText($claude, 'claude', (New-Object Text.UTF8Encoding($false)))

            Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $codex -ClaudePath $claude | Out-Null
            $after = [IO.File]::ReadAllBytes($codex)
            [Convert]::ToBase64String($after[0..($case.Prefix.Length - 1)]) | Should Be ([Convert]::ToBase64String($case.Prefix))
            if ($case.Suffix.Length -gt 0) { [Convert]::ToBase64String($after[($after.Length - $case.Suffix.Length)..($after.Length - 1)]) | Should Be ([Convert]::ToBase64String($case.Suffix)) }
            if ($case.Name -eq 'no-final-newline') { ([Text.Encoding]::UTF8.GetString($after)).EndsWith($end) | Should Be $true }
        }
    }

    It 'compensates the first instruction file when the later instruction write fails' {
        [IO.File]::WriteAllText($script:codexPath, "codex original`r`n", (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($script:claudePath, "claude original`r`n", (New-Object Text.UTF8Encoding($false)))
        $codexBefore = Get-InstructionsBytes -Path $script:codexPath
        $claudeBefore = Get-InstructionsBytes -Path $script:claudePath
        $global:Task11InstructionWriteCount = 0
        $injector = {
            param($Path)
            $global:Task11InstructionWriteCount++
            if ($global:Task11InstructionWriteCount -eq 2) { throw 'injected later instruction write failure' }
        }
        & (Get-Module EngineeringMemory) { param($Value) Set-Variable -Scope Script -Name EngineeringInstructionsWriteFailureInjector -Value $Value } $injector
        try {
            (Get-InstructionsError { Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath }) | Should Not BeNullOrEmpty
            (Get-InstructionsBytes -Path $script:codexPath) | Should Be $codexBefore
            (Get-InstructionsBytes -Path $script:claudePath) | Should Be $claudeBefore
        } finally {
            & (Get-Module EngineeringMemory) { Set-Variable -Scope Script -Name EngineeringInstructionsWriteFailureInjector -Value $null }
            Remove-Variable -Name Task11InstructionWriteCount -Scope Global -ErrorAction SilentlyContinue
        }
    }

    It 'renders universal wording without company, repository, or ticket assumptions' {
        Install-EngineeringMemoryInstructions -MemoryRoot $script:root -CodexPath $script:codexPath -ClaudePath $script:claudePath | Out-Null
        $workflow = [IO.File]::ReadAllText((Join-Path $script:root 'engine\agent-workflow.md'), [Text.Encoding]::UTF8)
        $codex = [IO.File]::ReadAllText($script:codexPath, [Text.Encoding]::UTF8)

        $workflow | Should Match ([regex]::Escape('ignored or unregistered repository (scratch, experiment, third-party)'))
        $workflow | Should Match ([regex]::Escape("Never guess the employer, and never inspect another company's records"))
        $workflow | Should Not Match 'SDEV|ACME|z360|ZScribe'
        $codex | Should Not Match 'SDEV|ACME|z360|ZScribe'
        $codex | Should Match ([regex]::Escape((Join-Path $script:root 'engine\agent-workflow.md')))
    }

    It 'keeps unregistered and ignored repository resolution bounded to the supplied repository' {
        $repository = 'C:\Scratch\unregistered'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        $unregistered = Get-InstructionsError { Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker }
        $unregistered.Data['Reason'] | Should Be 'unregistered'
        Add-EngineeringIgnoredRepository -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $ignored = Get-InstructionsError { Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker }
        $ignored.Data['Reason'] | Should Be 'ignored'
        @((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).companies).Count | Should Be 0
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'companies') -Force).Count | Should Be 0
    }

    It 'reports supplied ignored remote and local-path repositories distinctly without registration inference' {
        $remoteRepository = 'C:\Scratch\ignored-remote'
        $remoteInvoker = New-InstructionsCommandInvoker -RepositoryRoot $remoteRepository -RemoteUrl 'git@github.test:ignored/remote.git'
        Add-EngineeringIgnoredRepository -RepositoryPath $remoteRepository -MemoryRoot $script:root -CommandInvoker $remoteInvoker | Out-Null
        $remoteHealth = Test-EngineeringMemoryHealth -MemoryRoot $script:root -RepositoryPath $remoteRepository -CommandInvoker $remoteInvoker
        ($remoteHealth.Warnings -join "`n") | Should Match 'repository: ignored'
        ($remoteHealth.Errors -join "`n") | Should Not Match 'unregistered'

        $pathRepository = 'C:\Scratch\ignored-path'
        $pathInvoker = New-InstructionsCommandInvoker -RepositoryRoot $pathRepository -RemoteUrl ''
        $pathInvoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            if ($File -eq 'git' -and (($Arguments -join ' ') -eq 'rev-parse --show-toplevel')) { return [pscustomobject]@{ ExitCode = 0; StdOut = "C:\Scratch\ignored-path`n"; StdErr = '' } }
            if ($File -eq 'git' -and (($Arguments -join ' ') -eq 'remote get-url origin')) { return [pscustomobject]@{ ExitCode = 128; StdOut = ''; StdErr = 'no remote' } }
            throw 'Unexpected fake command.'
        }
        Add-EngineeringIgnoredRepository -RepositoryPath $pathRepository -MemoryRoot $script:root -CommandInvoker $pathInvoker | Out-Null
        $pathHealth = Test-EngineeringMemoryHealth -MemoryRoot $script:root -RepositoryPath $pathRepository -CommandInvoker $pathInvoker
        ($pathHealth.Warnings -join "`n") | Should Match 'repository: ignored'
        @((Get-EngineeringMemoryRegistry -MemoryRoot $script:root).companies).Count | Should Be 0
    }

    It 'checks a healthy engine without a repository or provider and never rewrites canonical records' {
        $settingsBefore = Get-InstructionsBytes -Path (Join-Path $script:root 'config\settings.json')
        $registryBefore = Get-InstructionsBytes -Path (Join-Path $script:root 'config\registry.json')
        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        $health.Success | Should Be $true
        @($health.Errors).Count | Should Be 0
        $health.CheckedProjects | Should Be 0
        (Get-InstructionsBytes -Path (Join-Path $script:root 'config\settings.json')) | Should Be $settingsBefore
        (Get-InstructionsBytes -Path (Join-Path $script:root 'config\registry.json')) | Should Be $registryBefore
    }

    It 'reports malformed schemas, records, stale indexes, locks, repository resolution, git, and required provider failures without repair' {
        $repository = 'C:\Scratch\registered'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $project = Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker
        New-EngineeringTaskClaim -Project $project -TaskId 'ACME-11' -Title 'Health record' -Branch 'fix/health' -Worktree 'C:\Scratch\worktree' | Out-Null
        [IO.File]::WriteAllText((Join-Path $project.VaultPath 'active-work.md'), 'stale index', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path $project.VaultPath 'active\ACME-11.md'), 'malformed task', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path $project.VaultPath 'learning-proposals\bad.md'), 'malformed proposal', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path $script:root 'personal\reusable-learnings\bad.md'), 'malformed learning', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path $script:root 'config\settings.json'), '{', (New-Object Text.UTF8Encoding($false)))
        $indexBefore = Get-InstructionsBytes -Path (Join-Path $project.VaultPath 'active-work.md')

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root -RepositoryPath $repository -RequireProvider:$true -CommandInvoker (New-InstructionsCommandInvoker -RepositoryRoot $repository -FailGit -FailProvider)

        $health.Success | Should Be $false
        ($health.Errors -join "`n") | Should Match 'settings|task|proposal|learning|stale|Git|provider'
        (Get-InstructionsBytes -Path (Join-Path $project.VaultPath 'active-work.md')) | Should Be $indexBefore
    }

    It 'reports a stale active index with its explicit non-mutating repair command' {
        $repository = 'C:\Scratch\stale-index'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $project = Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker
        [IO.File]::WriteAllText((Join-Path $project.VaultPath 'active-work.md'), 'stale index', (New-Object Text.UTF8Encoding($false)))
        $before = Get-InstructionsBytes -Path (Join-Path $project.VaultPath 'active-work.md')

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        ($health.Warnings -join "`n") | Should Match 'rebuild-index'
        (Get-InstructionsBytes -Path (Join-Path $project.VaultPath 'active-work.md')) | Should Be $before
    }

    It 'reports an unusable lock path after removing only a temporary health probe' {
        $repository = 'C:\Scratch\bad-lock'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $project = Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker
        $lockPath = Join-Path $project.VaultPath 'state\write.lock'
        New-Item -ItemType Directory -Path $lockPath | Out-Null

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        $health.Success | Should Be $false
        ($health.Errors -join "`n") | Should Match 'Lock path is not a regular file'
        (Test-Path -LiteralPath $lockPath -PathType Container) | Should Be $true
        @((Get-ChildItem -LiteralPath (Join-Path $project.VaultPath 'state') -Filter '*.probe' -Force)).Count | Should Be 0
    }

    It 'reports every corrupt task proposal and personal-learning path without rewriting any canonical bytes' {
        $repository = 'C:\Scratch\many-corrupt'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $project = Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker
        $corruptPaths = @(
            (Join-Path $project.VaultPath 'active\BAD-ONE.md'), (Join-Path $project.VaultPath 'active\BAD-TWO.md'),
            (Join-Path $project.VaultPath 'learning-proposals\BAD-ONE.md'), (Join-Path $project.VaultPath 'learning-proposals\BAD-TWO.md'),
            (Join-Path $script:root 'personal\reusable-learnings\BAD-ONE.md'), (Join-Path $script:root 'personal\reusable-learnings\BAD-TWO.md')
        )
        foreach ($path in $corruptPaths) { [IO.File]::WriteAllText($path, 'corrupt', (New-Object Text.UTF8Encoding($false))) }
        $before = @{}; foreach ($path in $corruptPaths) { $before[$path] = Get-InstructionsBytes -Path $path }

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        $health.Success | Should Be $false
        foreach ($path in $corruptPaths) { ($health.Errors -join "`n") | Should Match ([regex]::Escape([IO.Path]::GetFileName($path))); (Get-InstructionsBytes -Path $path) | Should Be $before[$path] }
    }

    It 'reports missing required engine files and registry alias ignored conflicts deterministically' {
        Remove-Item -LiteralPath (Join-Path $script:root 'engine\providers\LocalProvider.ps1') -Force
        $registryPath = Join-Path $script:root 'config\registry.json'
        $registry = Get-Content -LiteralPath $registryPath -Raw | ConvertFrom-Json
        $company = [pscustomobject]@{ companyId = 'acme'; displayName = 'Acme'; status = 'active'; createdAt = '2026-08-17T00:00:00Z'; updatedAt = '2026-08-17T00:00:00Z' }
        $projectA = [pscustomobject]@{ companyId = 'acme'; projectId = 'one'; displayName = 'One'; status = 'active'; provider = 'local'; remoteName = 'origin'; repositoryKey = 'github.test/acme/one'; localAliases = @('C:\Clones\Shared'); taskIdPattern = $null; vaultRelativePath = 'companies/acme/projects/one'; createdAt = '2026-08-17T00:00:00Z'; updatedAt = '2026-08-17T00:00:00Z' }
        $projectB = $projectA | ConvertTo-Json -Depth 8 | ConvertFrom-Json; $projectB.projectId = 'two'; $projectB.repositoryKey = 'github.test/acme/two'; $projectB.vaultRelativePath = 'companies/acme/projects/two'
        $registry.companies = @($company); $registry.projects = @($projectA, $projectB); $registry.ignoredRepositories = @('github.test/acme/one','C:\Clones\Shared')
        [IO.File]::WriteAllText($registryPath, ($registry | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        ($health.Errors -join "`n") | Should Match 'LocalProvider.ps1|local alias.*duplicated|ignored.*conflicts'
    }

    It 'rejects a config junction before reading its external sentinel' {
        $config = Join-Path $script:root 'config'
        $original = Join-Path $script:root '.config-original'
        $external = Join-Path $env:TEMP ('engineering-health-external-' + [guid]::NewGuid().ToString('N'))
        Move-Item -LiteralPath $config -Destination $original
        New-Item -ItemType Directory -Path $external | Out-Null
        $sentinel = Join-Path $external 'sentinel.txt'
        [IO.File]::WriteAllText($sentinel, 'do-not-read-or-write', (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path $external 'settings.json'), '{"schemaVersion":999}', (New-Object Text.UTF8Encoding($false)))
        New-Item -ItemType Junction -Path $config -Target $external | Out-Null
        try {
            $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root
            $health.Success | Should Be $false
            ($health.Errors -join "`n") | Should Match 'reparse point'
            [IO.File]::ReadAllText($sentinel, [Text.Encoding]::UTF8) | Should Be 'do-not-read-or-write'
        } finally {
            if (Test-Path -LiteralPath $config) { [IO.Directory]::Delete($config) }
            Move-Item -LiteralPath $original -Destination $config
            Remove-Item -LiteralPath $external -Recurse -Force
        }
    }

    It 'rejects a company-directory junction before external company data can be read' {
        $repository = 'C:\Scratch\company-junction'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $companyPath = Join-Path $script:root 'companies\acme'
        $original = Join-Path $script:root '.company-acme-original'
        $external = Join-Path $env:TEMP ('engineering-health-company-' + [guid]::NewGuid().ToString('N'))
        $sentinel = Join-Path $external 'company.json'
        Move-Item -LiteralPath $companyPath -Destination $original
        New-Item -ItemType Directory -Path $external | Out-Null
        [IO.File]::WriteAllText($sentinel, '{"external":"do-not-read"}', (New-Object Text.UTF8Encoding($false)))
        New-Item -ItemType Junction -Path $companyPath -Target $external | Out-Null
        $sentinelBefore = Get-InstructionsBytes -Path $sentinel
        try {
            $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root
            $health.Success | Should Be $false
            ($health.Errors -join "`n") | Should Match 'mirror acme/product:.*reparse point'
            ($health.Errors -join "`n") | Should Not Match 'external.*do-not-read'
            (Get-InstructionsBytes -Path $sentinel) | Should Be $sentinelBefore
        } finally {
            if (Test-Path -LiteralPath $companyPath) { [IO.Directory]::Delete($companyPath) }
            Move-Item -LiteralPath $original -Destination $companyPath
            Remove-Item -LiteralPath $external -Recurse -Force
        }
    }

    It 'rejects an exact project mirror reparse file before that mirror can be read' {
        $repository = 'C:\Scratch\mirror-reparse'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $mirrorPath = Join-Path $script:root 'companies\acme\projects\product\project.json'
        $original = $mirrorPath + '.original'
        $external = Join-Path $env:TEMP ('engineering-health-mirror-' + [guid]::NewGuid().ToString('N'))
        Move-Item -LiteralPath $mirrorPath -Destination $original
        New-Item -ItemType Directory -Path $external | Out-Null
        $sentinel = Join-Path $external 'sentinel.json'
        [IO.File]::WriteAllText($sentinel, '{"external":"do-not-read"}', (New-Object Text.UTF8Encoding($false)))
        # Prefer the real file reparse point. Windows PowerShell 5 can require
        # elevation for it, so retain a junction fallback at the exact mirror
        # path; both must be rejected before the mirror is treated as a leaf.
        $directoryFallback = $false
        try { New-Item -ItemType SymbolicLink -Path $mirrorPath -Target $sentinel -ErrorAction Stop | Out-Null }
        catch { New-Item -ItemType Junction -Path $mirrorPath -Target $external -ErrorAction Stop | Out-Null; $directoryFallback = $true }
        $sentinelBefore = Get-InstructionsBytes -Path $sentinel
        try {
            $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root
            $health.Success | Should Be $false
            ($health.Errors -join "`n") | Should Match 'mirror acme/product:.*reparse point'
            (Get-InstructionsBytes -Path $sentinel) | Should Be $sentinelBefore
        } finally {
            if (Test-Path -LiteralPath $mirrorPath) { if ($directoryFallback) { [IO.Directory]::Delete($mirrorPath) } else { [IO.File]::Delete($mirrorPath) } }
            Move-Item -LiteralPath $original -Destination $mirrorPath
            Remove-Item -LiteralPath $external -Recurse -Force
        }
    }

    It 'rejects a state-directory junction and skips its external maintenance marker and probe' {
        $repository = 'C:\Scratch\state-junction'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $statePath = Join-Path $script:root 'companies\acme\projects\product\state'
        $original = $statePath + '.original'
        $external = Join-Path $env:TEMP ('engineering-health-state-' + [guid]::NewGuid().ToString('N'))
        $marker = Join-Path $external 'maintenance.json'
        Move-Item -LiteralPath $statePath -Destination $original
        New-Item -ItemType Directory -Path $external | Out-Null
        [IO.File]::WriteAllText($marker, '{"external":"do-not-read"}', (New-Object Text.UTF8Encoding($false)))
        New-Item -ItemType Junction -Path $statePath -Target $external | Out-Null
        $markerBefore = Get-InstructionsBytes -Path $marker
        try {
            $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root
            $health.Success | Should Be $false
            ($health.Errors -join "`n") | Should Match 'mirror acme/product:.*reparse point'
            ($health.Errors -join "`n") | Should Not Match 'maintenance marker'
            (Get-InstructionsBytes -Path $marker) | Should Be $markerBefore
            @((Get-ChildItem -LiteralPath $external -Filter '*.probe' -Force)).Count | Should Be 0
        } finally {
            if (Test-Path -LiteralPath $statePath) { [IO.Directory]::Delete($statePath) }
            Move-Item -LiteralPath $original -Destination $statePath
            Remove-Item -LiteralPath $external -Recurse -Force
        }
    }

    It 'short-circuits an ignored supplied repository before any company validator runs' {
        $registeredRepository = 'C:\Scratch\registered-other'
        $registeredInvoker = New-InstructionsCommandInvoker -RepositoryRoot $registeredRepository -RemoteUrl 'git@github.test:acme/other.git'
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId other -DisplayName Other -RepositoryPath $registeredRepository -Provider github -MemoryRoot $script:root -CommandInvoker $registeredInvoker | Out-Null
        $ignoredRepository = 'C:\Scratch\ignored-before-traversal'
        $ignoredInvoker = New-InstructionsCommandInvoker -RepositoryRoot $ignoredRepository -RemoteUrl 'git@github.test:ignored/early.git'
        Add-EngineeringIgnoredRepository -RepositoryPath $ignoredRepository -MemoryRoot $script:root -CommandInvoker $ignoredInvoker | Out-Null
        $global:Task11IgnoredTraversalCount = 0
        & (Get-Module EngineeringMemory) { Set-Variable -Scope Script -Name EngineeringHealthProjectRecordValidationInjector -Value { param($Project) $global:Task11IgnoredTraversalCount++; throw 'company traversal must not run for ignored repository' } }
        try {
            $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root -RepositoryPath $ignoredRepository -CommandInvoker $ignoredInvoker
            ($health.Warnings -join "`n") | Should Match 'repository: ignored'
            ($health.Errors -join "`n") | Should Not Match 'company traversal'
            $global:Task11IgnoredTraversalCount | Should Be 0
        } finally {
            & (Get-Module EngineeringMemory) { Set-Variable -Scope Script -Name EngineeringHealthProjectRecordValidationInjector -Value $null }
            Remove-Variable -Name Task11IgnoredTraversalCount -Scope Global -ErrorAction SilentlyContinue
        }
    }

    It 'attributes parseable semantic proposal and personal-learning corruption to every affected path' {
        $repository = 'C:\Scratch\semantic-corruption'
        $invoker = New-InstructionsCommandInvoker -RepositoryRoot $repository
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        Register-EngineeringProject -CompanyId acme -ProjectId product -DisplayName Product -RepositoryPath $repository -Provider github -MemoryRoot $script:root -CommandInvoker $invoker | Out-Null
        $project = Resolve-EngineeringProject -RepositoryPath $repository -MemoryRoot $script:root -CommandInvoker $invoker
        New-EngineeringTaskClaim -Project $project -TaskId 'ACME-99' -Title 'Semantic source' -Branch 'fix/semantic-source' -Worktree 'C:\Scratch\semantic-worktree' | Out-Null
        $proposalOne = New-EngineeringLearningProposal -Project $project -TaskId 'ACME-99' -Title 'Portable boundary rule' -Principle 'Keep checks at authoritative boundaries.' -WhyItGeneralizes 'The principle applies broadly.'
        $proposalTwo = New-EngineeringLearningProposal -Project $project -TaskId 'ACME-99' -Title 'Portable failure rule' -Principle 'Make failures explicit.' -WhyItGeneralizes 'The principle applies broadly.'
        $learningOne = Approve-EngineeringLearning -Project $project -ProposalId $proposalOne.Metadata.proposalId -Approved:$true -WhenToApply 'When protected state is changed.' -TradeOffs 'Requires clear boundaries.' -MemoryRoot $script:root
        $learningTwo = Approve-EngineeringLearning -Project $project -ProposalId $proposalTwo.Metadata.proposalId -Approved:$true -WhenToApply 'When failures are handled.' -TradeOffs 'Requires explicit handling.' -MemoryRoot $script:root
        [IO.File]::WriteAllText($proposalOne.Path, ([IO.File]::ReadAllText($proposalOne.Path, [Text.Encoding]::UTF8).Replace('# ' + $proposalOne.Metadata.proposalId + ': Portable boundary rule', '# ' + $proposalOne.Metadata.proposalId + ': wrong header')), (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($proposalTwo.Path, ([IO.File]::ReadAllText($proposalTwo.Path, [Text.Encoding]::UTF8).Replace('"learningId"', '"unexpected": "x",' + "`r`n" + '"learningId"')), (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($learningOne.Path, ([IO.File]::ReadAllText($learningOne.Path, [Text.Encoding]::UTF8).Replace('Keep checks at authoritative boundaries.', 'Acme Medical boundary.')), (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($learningTwo.Path, ([IO.File]::ReadAllText($learningTwo.Path, [Text.Encoding]::UTF8).Replace('"title"', '"companyId": "acme",' + "`r`n" + '"title"')), (New-Object Text.UTF8Encoding($false)))

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        foreach ($path in @($proposalOne.Path, $proposalTwo.Path, $learningOne.Path, $learningTwo.Path)) { ($health.Errors -join "`n") | Should Match ([regex]::Escape([IO.Path]::GetFileName($path))) }
    }

    It 'returns deterministic health errors for a registry project missing localAliases' {
        $registryPath = Join-Path $script:root 'config\registry.json'
        $registry = Get-Content -LiteralPath $registryPath -Raw | ConvertFrom-Json
        $registry.companies = @([pscustomobject]@{ companyId = 'acme'; displayName = 'Acme'; status = 'active'; createdAt = '2026-08-17T00:00:00Z'; updatedAt = '2026-08-17T00:00:00Z' })
        $registry.projects = @([pscustomobject]@{ companyId = 'acme'; projectId = 'bad'; displayName = 'Bad'; status = 'active'; provider = 'local'; remoteName = 'origin'; repositoryKey = 'github.test/acme/bad'; taskIdPattern = $null; vaultRelativePath = 'companies/acme/projects/bad'; createdAt = '2026-08-17T00:00:00Z'; updatedAt = '2026-08-17T00:00:00Z' })
        [IO.File]::WriteAllText($registryPath, ($registry | ConvertTo-Json -Depth 8), (New-Object Text.UTF8Encoding($false)))

        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root

        $health.Success | Should Be $false
        ($health.Errors -join "`n") | Should Match 'localAliases'
    }

    It 'rejects a company-only directory junction before reading its external company mirror' {
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        $companyPath = Join-Path $script:root 'companies\acme'; $original = Join-Path $script:root '.company-only-original'
        $external = Join-Path $env:TEMP ('engineering-health-company-only-' + [guid]::NewGuid().ToString('N')); $sentinel = Join-Path $external 'company.json'
        Move-Item -LiteralPath $companyPath -Destination $original; New-Item -ItemType Directory -Path $external | Out-Null
        [IO.File]::WriteAllText($sentinel, '{"external":"company-only"}', (New-Object Text.UTF8Encoding($false))); $before = Get-InstructionsBytes -Path $sentinel
        New-Item -ItemType Junction -Path $companyPath -Target $external | Out-Null
        try { $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root; $health.Success | Should Be $false; ($health.Errors -join "`n") | Should Match 'company acme:.*reparse point'; (Get-InstructionsBytes -Path $sentinel) | Should Be $before }
        finally { if(Test-Path -LiteralPath $companyPath){[IO.Directory]::Delete($companyPath)}; Move-Item -LiteralPath $original -Destination $companyPath; Remove-Item -LiteralPath $external -Recurse -Force }
    }

    It 'rejects a company-only company.json reparse point before reading its external sentinel' {
        Register-EngineeringCompany -CompanyId acme -DisplayName Acme -MemoryRoot $script:root | Out-Null
        $mirror = Join-Path $script:root 'companies\acme\company.json'; $original = $mirror + '.original'; $external = Join-Path $env:TEMP ('engineering-health-company-file-' + [guid]::NewGuid().ToString('N'))
        Move-Item -LiteralPath $mirror -Destination $original; New-Item -ItemType Directory -Path $external | Out-Null; $sentinel = Join-Path $external 'sentinel.json'; [IO.File]::WriteAllText($sentinel, '{"external":"company-file"}', (New-Object Text.UTF8Encoding($false))); $before = Get-InstructionsBytes -Path $sentinel
        $fallback=$false; try { New-Item -ItemType SymbolicLink -Path $mirror -Target $sentinel -ErrorAction Stop | Out-Null } catch { New-Item -ItemType Junction -Path $mirror -Target $external -ErrorAction Stop | Out-Null; $fallback=$true }
        try { $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root; $health.Success | Should Be $false; ($health.Errors -join "`n") | Should Match 'company acme:.*reparse point'; (Get-InstructionsBytes -Path $sentinel) | Should Be $before }
        finally { if(Test-Path -LiteralPath $mirror){if($fallback){[IO.Directory]::Delete($mirror)}else{[IO.File]::Delete($mirror)}}; Move-Item -LiteralPath $original -Destination $mirror; Remove-Item -LiteralPath $external -Recurse -Force }
    }

    It 'reports wrong-shaped companies with projects as a structured health error' {
        $registryPath=Join-Path $script:root 'config\registry.json'; $registry=Get-Content -LiteralPath $registryPath -Raw|ConvertFrom-Json
        $registry.companies='not-an-array'; $registry.projects=@([pscustomobject]@{companyId='acme';projectId='bad';displayName='Bad';status='active';provider='local';remoteName='origin';repositoryKey='github.test/acme/bad';localAliases=@('C:\Bad');taskIdPattern=$null;vaultRelativePath='companies/acme/projects/bad';createdAt='2026-08-17T00:00:00Z';updatedAt='2026-08-17T00:00:00Z'})
        [IO.File]::WriteAllText($registryPath,($registry|ConvertTo-Json -Depth 8),(New-Object Text.UTF8Encoding($false)))
        $health=Test-EngineeringMemoryHealth -MemoryRoot $script:root; $health.Success|Should Be $false; ($health.Errors -join "`n")|Should Match 'companies must be an array'
    }

    It 'reports archived projects with malformed localAliases' {
        $registryPath=Join-Path $script:root 'config\registry.json'; $registry=Get-Content -LiteralPath $registryPath -Raw|ConvertFrom-Json
        $registry.companies=@([pscustomobject]@{companyId='acme';displayName='Acme';status='active';createdAt='2026-08-17T00:00:00Z';updatedAt='2026-08-17T00:00:00Z'})
        $registry.projects=@([pscustomobject]@{companyId='acme';projectId='old';displayName='Old';status='archived';provider='local';remoteName='origin';repositoryKey='github.test/acme/old';localAliases='C:\Not-An-Array';taskIdPattern=$null;vaultRelativePath='companies/acme/projects/old';createdAt='2026-08-17T00:00:00Z';updatedAt='2026-08-17T00:00:00Z'})
        [IO.File]::WriteAllText($registryPath,($registry|ConvertTo-Json -Depth 8),(New-Object Text.UTF8Encoding($false)))
        $health=Test-EngineeringMemoryHealth -MemoryRoot $script:root; $health.Success|Should Be $false; ($health.Errors -join "`n")|Should Match 'localAliases must be an array'
    }
}
