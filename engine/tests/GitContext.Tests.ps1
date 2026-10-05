$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$corePath = Join-Path $engineRoot 'lib\Core.ps1'
$gitContextPath = Join-Path $engineRoot 'lib\GitContext.ps1'

Describe 'Engineering Git repository context' {
    BeforeAll {
        . $corePath
        . $gitContextPath
    }

    It 'normalizes supported remote URL forms without provider-specific rules' {
        $remoteUrls = @(
            'git@github.com:Example/Product.git',
            'ssh://git@github.com/Example/Product.git',
            'https://github.com/Example/Product.git',
            'https://github.com/Example/Product/'
        )

        foreach ($remoteUrl in $remoteUrls) {
            ConvertTo-EngineeringRepositoryKey -RemoteUrl $remoteUrl | Should Be 'github.com/example/product'
        }
    }

    It 'parses porcelain worktree records without requiring paths to exist' {
        $worktrees = ConvertFrom-EngineeringWorktreePorcelain -Text @'
worktree C:\Projects\Product
HEAD 1111111111111111111111111111111111111111
branch refs/heads/main

worktree C:\Worktrees\Product-feature
HEAD 2222222222222222222222222222222222222222
branch refs/heads/feature/example
prunable maintenance

worktree C:\Worktrees\Product-detached
HEAD 3333333333333333333333333333333333333333
detached
'@

        $worktrees.Count | Should Be 3
        $worktrees[0].Worktree | Should Be 'C:\Projects\Product'
        $worktrees[0].Branch | Should Be 'main'
        $worktrees[1].Branch | Should Be 'feature/example'
        $worktrees[1].Prunable | Should Be 'maintenance'
        $worktrees[2].Detached | Should Be $true
    }

    It 'returns one repository identity for a base checkout and linked worktree' {
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            $command = $Arguments -join ' '
            $isLinkedWorktree = $WorkingDirectory -eq 'C:\Worktrees\Product-feature'
            switch ($command) {
                'rev-parse --show-toplevel' {
                    return [pscustomobject]@{ ExitCode = 0; StdOut = $(if ($isLinkedWorktree) { "C:\Worktrees\Product-feature`n" } else { "C:\Projects\Product`n" }); StdErr = '' }
                }
                'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "C:\Projects\Product\.git`n"; StdErr = '' } }
                'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = $(if ($isLinkedWorktree) { "feature/example`n" } else { "main`n" }); StdErr = '' } }
                'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "git@github.com:Example/Product.git`n"; StdErr = '' } }
                'worktree list --porcelain' {
                    return [pscustomobject]@{ ExitCode = 0; StdOut = @'
worktree C:\Projects\Product
HEAD 1111111111111111111111111111111111111111
branch refs/heads/main

worktree C:\Worktrees\Product-feature
HEAD 2222222222222222222222222222222222222222
branch refs/heads/feature/example
'@; StdErr = '' }
                }
                'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`nfeature/example`norigin/main`n"; StdErr = '' } }
                default { throw "Unexpected command: git $command" }
            }
        }

        $baseContext = Get-GitRepositoryContext -RepositoryPath 'C:\Projects\Product' -CommandInvoker $invoker
        $worktreeContext = Get-GitRepositoryContext -RepositoryPath 'C:\Worktrees\Product-feature' -CommandInvoker $invoker

        $baseContext.RepositoryKey | Should Be 'github.com/example/product'
        $worktreeContext.RepositoryKey | Should Be $baseContext.RepositoryKey
        $worktreeContext.GitCommonDirectory | Should Be $baseContext.GitCommonDirectory
        $baseContext.CurrentWorktree | Should Be 'C:\Projects\Product'
        $worktreeContext.CurrentWorktree | Should Be 'C:\Worktrees\Product-feature'
        $baseContext.CurrentBranch | Should Be 'main'
        $worktreeContext.CurrentBranch | Should Be 'feature/example'
        $worktreeContext.Branches | Should Be @('feature/example', 'main', 'origin/main')
    }

    It 'fails closed for a non-Git directory, missing remote, and detached HEAD' {
        $failureCases = @(
            [pscustomobject]@{ Name = 'non-Git directory'; Command = 'rev-parse --show-toplevel'; StdErr = 'fatal: not a git repository' },
            [pscustomobject]@{ Name = 'missing remote'; Command = 'remote get-url origin'; StdErr = "error: No such remote 'origin'" },
            [pscustomobject]@{ Name = 'detached HEAD'; Command = 'branch --show-current'; StdErr = '' }
        )

        foreach ($failureCase in $failureCases) {
            $invoker = {
                param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
                $command = $Arguments -join ' '
                if ($command -eq $failureCase.Command) {
                    $exitCode = if ($failureCase.Name -eq 'detached HEAD') { 0 } else { 128 }
                    return [pscustomobject]@{ ExitCode = $exitCode; StdOut = ''; StdErr = $failureCase.StdErr }
                }
                switch ($command) {
                    'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "C:\Projects\Product`n"; StdErr = '' } }
                    'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "C:\Projects\Product\.git`n"; StdErr = '' } }
                    'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
                    'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "git@github.com:Example/Product.git`n"; StdErr = '' } }
                    'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = "worktree C:\Projects\Product`nHEAD 111`nbranch refs/heads/main`n"; StdErr = '' } }
                    'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
                    default { throw "Unexpected command: git $command" }
                }
            }

            { Get-GitRepositoryContext -RepositoryPath 'C:\Projects\Product' -CommandInvoker $invoker } | Should Throw
        }
    }

    It 'reads remote heads without changing local Git state' {
        $context = [pscustomobject]@{ CurrentWorktree = 'C:\Projects\Product'; RemoteName = 'origin' }
        $capturedEnvironment = $null
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            $script:capturedEnvironment = $EnvironmentVariables
            $File | Should Be 'git' | Out-Null
            $Arguments | Should Be @('ls-remote', '--heads', 'origin') | Out-Null
            $WorkingDirectory | Should Be 'C:\Projects\Product' | Out-Null
            return [pscustomobject]@{ ExitCode = 0; StdOut = "bbbb refs/heads/zeta`naaaa refs/heads/alpha`nbbbb refs/heads/zeta`n"; StdErr = '' }
        }

        $heads = Get-EngineeringRemoteHeads -Context $context -CommandInvoker $invoker

        $heads | Should Be @('alpha', 'zeta')
        $script:capturedEnvironment['GIT_TERMINAL_PROMPT'] | Should Be '0'
    }
}
