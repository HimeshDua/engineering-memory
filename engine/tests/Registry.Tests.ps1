$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-RegistryTestRoot {
    $root = Join-Path $env:TEMP ('engineering-registry-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # Initialization only needs the marker; tests must not invoke real Git.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-RegistryGitInvoker {
    param(
        [string] $RemoteUrl = 'git@github.com:Example/Product.git',
        [bool] $RemoteAvailable = $true,
        [string] $FailureCommand = $null,
        [string] $RepositoryRoot = $null
    )

    $resolvedRepositoryRoot = if ([string]::IsNullOrWhiteSpace($RepositoryRoot)) { $null } else { $RepositoryRoot }
    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
        $command = $Arguments -join ' '
        if (-not $RemoteAvailable -and $command -eq 'remote get-url origin') {
            return [pscustomobject]@{ ExitCode = 2; StdOut = ''; StdErr = 'remote unavailable' }
        }
        if ($command -eq $FailureCommand) {
            return [pscustomobject]@{ ExitCode = 128; StdOut = ''; StdErr = 'later Git context failure' }
        }
        switch ($command) {
            'rev-parse --show-toplevel' { $root = if ($null -eq $resolvedRepositoryRoot) { $WorkingDirectory } else { $resolvedRepositoryRoot }; return [pscustomobject]@{ ExitCode = 0; StdOut = "$root`n"; StdErr = '' } }
            'rev-parse --git-common-dir' { $root = if ($null -eq $resolvedRepositoryRoot) { $WorkingDirectory } else { $resolvedRepositoryRoot }; return [pscustomobject]@{ ExitCode = 0; StdOut = "$root\.git`n"; StdErr = '' } }
            'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
            'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
            'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = "worktree $WorkingDirectory`nHEAD 111`nbranch refs/heads/main`n"; StdErr = '' } }
            'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`norigin/main`n"; StdErr = '' } }
            default { throw "Unexpected command: git $command" }
        }
    }.GetNewClosure()
}

function Get-RegistryTreeSnapshot {
    param([string] $Root)

    return @(
        Get-ChildItem -LiteralPath $Root -Force -Recurse |
            Sort-Object FullName |
            ForEach-Object {
                $relativePath = $_.FullName.Substring($Root.Length).TrimStart([char[]]@('\', '/'))
                if ($_.PSIsContainer) {
                    "D|$relativePath"
                } else {
                    "F|$relativePath|$([Convert]::ToBase64String([System.IO.File]::ReadAllBytes($_.FullName)))"
                }
            }
    )
}

function Set-RegistryMirrorFailureInjector {
    param([scriptblock] $Injector)

    $module = Get-Module EngineeringMemory
    & $module {
        param($Value)
        $script:EngineeringRegistryMirrorFailureInjector = $Value
    } $Injector
}

Describe 'Engineering memory registry' {
    BeforeAll {
        Import-Module $modulePath -Force
    }

    BeforeEach {
        $script:memoryRoot = New-RegistryTestRoot
    }

    AfterEach {
        Remove-Item -LiteralPath $script:memoryRoot -Recurse -Force
    }

    It 'initializes idempotently without replacing existing configuration' {
        $first = Initialize-EngineeringMemory -MemoryRoot $script:memoryRoot
        $second = Initialize-EngineeringMemory -MemoryRoot $script:memoryRoot

        $first.MemoryRoot | Should Be $script:memoryRoot
        $second.MemoryRoot | Should Be $script:memoryRoot
        (Get-EngineeringMemoryRegistry -MemoryRoot $script:memoryRoot).companies.Count | Should Be 0
    }

    It 'isolates same project ids beneath different companies' {
        Register-EngineeringCompany -CompanyId 'Company A' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringCompany -CompanyId 'Company B' -DisplayName 'Company B' -MemoryRoot $script:memoryRoot | Out-Null
        $invoker = New-RegistryGitInvoker

        $first = Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product A' -RepositoryPath 'C:\Clones\ProductA' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker $invoker
        $second = Register-EngineeringProject -CompanyId 'company-b' -ProjectId 'product' -DisplayName 'Product B' -RepositoryPath 'C:\Clones\ProductB' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'git@github.com:Example/ProductB.git')

        $first.vaultRelativePath | Should Not Be $second.vaultRelativePath
        (Test-Path -LiteralPath (Join-Path $script:memoryRoot $first.vaultRelativePath)) | Should Be $true
        (Test-Path -LiteralPath (Join-Path $script:memoryRoot $second.vaultRelativePath)) | Should Be $true
    }

    It 'resolves clones and linked worktrees through their normalized remote identity' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null

        $clone = Resolve-EngineeringProject -RepositoryPath 'C:\OtherClone\Product' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'https://github.com/Example/Product.git')
        $worktree = Resolve-EngineeringProject -RepositoryPath 'C:\Worktrees\Not-The-Product-Name' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'ssh://git@github.com/Example/Product.git')

        $clone.MemoryRoot | Should Be $script:memoryRoot
        $worktree.MemoryRoot | Should Be $script:memoryRoot
        $clone.Project.projectId | Should Be 'product'
        $worktree.Project.projectId | Should Be 'product'
    }

    It 'rejects an unregistered remote and duplicate active repository key' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product-a' -DisplayName 'Product A' -RepositoryPath 'C:\Clones\ProductA' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null

        { Resolve-EngineeringProject -RepositoryPath 'C:\Elsewhere\Different' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'git@github.com:Example/Different.git') } | Should Throw
        { Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product-b' -DisplayName 'Product B' -RepositoryPath 'C:\Clones\ProductB' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) } | Should Throw
    }

    It 'rejects a project whose company is not registered' {
        { Register-EngineeringProject -CompanyId 'missing-company' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) } | Should Throw
    }

    It 'ignores archived projects during normal resolution' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null
        $registryPath = Join-Path $script:memoryRoot 'config\registry.json'
        $registry = Get-Content -Raw -LiteralPath $registryPath | ConvertFrom-Json
        $registry.projects[0].status = 'archived'
        $registry | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $registryPath -Encoding UTF8

        { Resolve-EngineeringProject -RepositoryPath 'C:\Clones\Product' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) } | Should Throw
    }

    It 'uses a single local alias only when remote discovery is unavailable' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null

        $resolved = Resolve-EngineeringProject -RepositoryPath 'C:\Clones\Product' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteAvailable $false)

        $resolved.Project.projectId | Should Be 'product'
    }

    It 'uses a registered repository-root alias when remote discovery fails from a nested directory' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null

        $resolved = Resolve-EngineeringProject -RepositoryPath 'C:\Clones\Product\src\nested' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteAvailable $false -RepositoryRoot 'C:\Clones\Product')

        $resolved.Project.projectId | Should Be 'product'
    }

    It 'treats an ignored repository root as ignored when remote discovery fails from a nested directory' {
        Add-EngineeringIgnoredRepository -RepositoryPath 'C:\Ignored\Repository' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteAvailable $false -RepositoryRoot 'C:\Ignored\Repository') | Out-Null

        $thrown = $null
        try {
            Resolve-EngineeringProject -RepositoryPath 'C:\Ignored\Repository\packages\feature' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteAvailable $false -RepositoryRoot 'C:\Ignored\Repository') | Out-Null
        } catch {
            $thrown = $_.Exception
        }

        $thrown.Data['ExitCategory'] | Should Be 6
        $thrown.Data['Reason'] | Should Be 'ignored'
    }

    It 'does not use an alias after remote identity succeeds but later Git context collection fails' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null

        { Resolve-EngineeringProject -RepositoryPath 'C:\Clones\Product' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'git@github.com:Example/Different.git' -FailureCommand 'branch --show-current') } | Should Throw
    }

    It 'returns ignored category six and never auto-registers an ignored repository' {
        Add-EngineeringIgnoredRepository -RepositoryPath 'C:\Ignored\Repository' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'git@github.com:Example/Ignored.git') | Out-Null

        $thrown = $null
        try {
            Resolve-EngineeringProject -RepositoryPath 'C:\Ignored\Repository' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteUrl 'https://github.com/Example/Ignored.git') | Out-Null
        } catch {
            $thrown = $_.Exception
        }

        $thrown.Data['ExitCategory'] | Should Be 6
        $thrown.Data['Reason'] | Should Be 'ignored'
        (Get-EngineeringMemoryRegistry -MemoryRoot $script:memoryRoot).projects.Count | Should Be 0
    }

    It 'adds ignored repositories idempotently and blocks active registrations from being ignored' {
        $first = Add-EngineeringIgnoredRepository -RepositoryPath 'C:\Ignored\Repository' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteAvailable $false)
        $second = Add-EngineeringIgnoredRepository -RepositoryPath 'C:\Ignored\Repository' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker -RemoteAvailable $false)
        $first.Identity | Should Be $second.Identity
        (Get-EngineeringMemoryRegistry -MemoryRoot $script:memoryRoot).ignoredRepositories.Count | Should Be 1

        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) | Out-Null
        { Add-EngineeringIgnoredRepository -RepositoryPath 'C:\Elsewhere\Product' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) } | Should Throw
    }

    It 'restores the registry and company mirror tree when staged company publishing fails' {
        Initialize-EngineeringMemory -MemoryRoot $script:memoryRoot | Out-Null
        $before = Get-RegistryTreeSnapshot -Root $script:memoryRoot
        Set-RegistryMirrorFailureInjector -Injector { param($Point, $Mirror) if ($Point -eq 'before-publish' -and $Mirror.Kind -eq 'company') { throw 'injected company mirror failure' } }
        try {
            { Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot } | Should Throw
        } finally {
            Set-RegistryMirrorFailureInjector -Injector $null
        }

        (Get-RegistryTreeSnapshot -Root $script:memoryRoot) | Should Be $before
    }

    It 'restores the registry and project mirror tree when index creation fails' {
        Register-EngineeringCompany -CompanyId 'company-a' -DisplayName 'Company A' -MemoryRoot $script:memoryRoot | Out-Null
        $before = Get-RegistryTreeSnapshot -Root $script:memoryRoot
        Set-RegistryMirrorFailureInjector -Injector { param($Point, $Mirror) if ($Point -eq 'after-project-json') { throw 'injected index failure' } }
        try {
            { Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'product' -DisplayName 'Product' -RepositoryPath 'C:\Clones\Product' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RegistryGitInvoker) } | Should Throw
        } finally {
            Set-RegistryMirrorFailureInjector -Injector $null
        }

        (Get-RegistryTreeSnapshot -Root $script:memoryRoot) | Should Be $before
    }
}
