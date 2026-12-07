$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$corePath = Join-Path $engineRoot 'lib\Core.ps1'
$providersPath = Join-Path $engineRoot 'lib\Providers.ps1'
$githubProviderPath = Join-Path $engineRoot 'providers\GitHubProvider.ps1'
$localProviderPath = Join-Path $engineRoot 'providers\LocalProvider.ps1'
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

Describe 'Engineering provider adapters' {
    BeforeAll {
        . $corePath
        . $providersPath
        . $githubProviderPath
        . $localProviderPath

        $script:expectedChangeProperties = @(
            'body',
            'closedAt',
            'id',
            'isDraft',
            'mergedAt',
            'provider',
            'sourceBranch',
            'state',
            'title',
            'updatedAt',
            'url'
        )
    }

    It 'accepts only complete adapters with the locked operation signatures' {
        $validAdapter = [pscustomobject]@{
            Name = 'example'
            VerifyAuthentication = { param($RepositoryKey) }
            ListOpenChanges = { param($RepositoryKey) }
            GetChangeById = { param($RepositoryKey, $ChangeId) }
            GetChangeByBranch = { param($RepositoryKey, $Branch) }
        }

        @(Test-EngineeringProviderAdapter -Adapter $validAdapter).Count | Should Be 0

        $invalidAdapter = [pscustomobject]@{
            Name = 'broken'
            VerifyAuthentication = 'not-a-scriptblock'
            GetChangeById = { param($ChangeId, $RepositoryKey) }
        }
        $errors = @(Test-EngineeringProviderAdapter -Adapter $invalidAdapter)

        $errors.Count | Should Be 4
        ($errors -join "`n") | Should Match 'VerifyAuthentication'
        ($errors -join "`n") | Should Match 'ListOpenChanges'
        ($errors -join "`n") | Should Match 'GetChangeById'
        ($errors -join "`n") | Should Match 'GetChangeByBranch'
    }

    It 'dispatches supported provider names case-insensitively and rejects unsupported names' {
        (Get-ProviderAdapter -Provider 'GitHub').Name | Should Be 'github'
        (Get-ProviderAdapter -Provider 'LOCAL').Name | Should Be 'local'

        $unsupportedError = $null
        try {
            Get-ProviderAdapter -Provider 'gitlab' | Out-Null
        } catch {
            $unsupportedError = $_.Exception.Message
        }
        $unsupportedError | Should Match "Unsupported engineering-memory provider 'gitlab'"
    }

    It 'exports only provider lookup and keeps provider implementation helpers private' {
        Remove-Module EngineeringMemory -ErrorAction SilentlyContinue
        $module = Import-Module $modulePath -Force -PassThru
        $exportedNames = @($module.ExportedFunctions.Keys)

        ($exportedNames -contains 'Get-ProviderAdapter') | Should Be $true
        ($exportedNames -contains 'Test-EngineeringProviderAdapter') | Should Be $false
        ($exportedNames -contains 'New-GitHubProviderAdapter') | Should Be $false
        ($exportedNames -contains 'New-LocalProviderAdapter') | Should Be $false
    }

    It 'scopes GitHub authentication to the repository host without exposing command output' {
        $script:providerCalls = New-Object System.Collections.ArrayList
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            [void] $script:providerCalls.Add([pscustomobject]@{ File = $File; Arguments = @($Arguments) })
            return [pscustomobject]@{ ExitCode = 0; StdOut = 'signed in as secret-account'; StdErr = '' }
        }
        $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
        $operation = $adapter.VerifyAuthentication

        $result = & $operation 'git.enterprise.test/owner/repository'

        $result.Success | Should Be $true
        $result.Error | Should Be $null
        $script:providerCalls.Count | Should Be 1
        $script:providerCalls[0].File | Should Be 'gh'
        $script:providerCalls[0].Arguments | Should Be @('auth', 'status', '--hostname', 'git.enterprise.test')
    }

    It 'fails closed when GitHub authentication fails and does not return sensitive output' {
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            return [pscustomobject]@{ ExitCode = 1; StdOut = 'token=top-secret'; StdErr = 'credential path C:\secret' }
        }
        $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
        $operation = $adapter.VerifyAuthentication

        $result = & $operation 'git.enterprise.test/owner/repository'

        $result.Success | Should Be $false
        $result.Error | Should Match 'authentication failed'
        $result.Error | Should Not Match 'top-secret'
        $result.Error | Should Not Match 'C:\\secret'
    }

    It 'preserves timestamp lexemes when PowerShell 7 has no DateKind parameter' {
        $json = @'
{"updatedAt":"2026-08-12T18:15:00Z","mergedAt":"2026-08-12T18:16:00.1234567+05:00","closedAt":null,"pages":[{"number":381,"draft":false}]}
'@

        $parsed = ConvertFrom-GitHubJson -Json $json -SupportsDateKind $false

        $parsed.updatedAt.GetType().FullName | Should Be 'System.String'
        $parsed.updatedAt | Should Be '2026-08-12T18:15:00Z'
        $parsed.mergedAt.GetType().FullName | Should Be 'System.String'
        $parsed.mergedAt | Should Be '2026-08-12T18:16:00.1234567+05:00'
        $parsed.closedAt | Should Be $null
        $parsed.pages.GetType().FullName | Should Be 'System.Object[]'
        $parsed.pages[0].number | Should Be 381
        $parsed.pages[0].draft | Should Be $false
    }

    It 'lists every slurped REST page and preserves exact normalized fields and bodies' {
        $pageJson = @'
[[{"number":101,"html_url":"https://git.enterprise.test/Owner Name/Repo#1/pull/101","state":"open","draft":true,"head":{"ref":"feature/draft-change"},"title":"Draft change","body":"  first line\nsecond \u2603 line  ","updated_at":"2026-08-12T18:15:00Z","merged_at":null,"closed_at":null}],[{"number":102,"html_url":"https://git.enterprise.test/Owner Name/Repo#1/pull/102","state":"open","draft":false,"head":{"ref":"feature/open-change"},"title":"Open change","body":"","updated_at":"2026-08-12T19:15:00Z","merged_at":null,"closed_at":null}]]
'@
        $snowman = [char] 0x2603
        $providerCalls = New-Object System.Collections.ArrayList
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            [void] $providerCalls.Add([pscustomobject]@{ File = $File; Arguments = @($Arguments) })
            return [pscustomobject]@{ ExitCode = 0; StdOut = $pageJson; StdErr = '' }
        }.GetNewClosure()
        $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
        $operation = $adapter.ListOpenChanges

        $changes = @(& $operation 'git.enterprise.test/Owner Name/Repo#1')

        $changes.Count | Should Be 2
        $providerCalls.Count | Should Be 1
        $providerCalls[0].Arguments | Should Be @(
            'api',
            '--hostname',
            'git.enterprise.test',
            '--paginate',
            '--slurp',
            'repos/Owner%20Name/Repo%231/pulls?state=open&per_page=100'
        )
        @($changes[0].PSObject.Properties.Name | Sort-Object) | Should Be $script:expectedChangeProperties
        $changes[0].provider | Should Be 'github'
        $changes[0].id | Should Be '101'
        $changes[0].state | Should Be 'draft'
        $changes[0].isDraft | Should Be $true
        $changes[0].sourceBranch | Should Be 'feature/draft-change'
        $changes[0].body | Should Be "  first line`r`nsecond $snowman line  "
        $changes[0].updatedAt | Should Be '2026-08-12T18:15:00Z'
        $changes[0].mergedAt | Should Be $null
        $changes[0].closedAt | Should Be $null
        $changes[1].state | Should Be 'open'
        $changes[1].updatedAt | Should Be '2026-08-12T19:15:00Z'
    }

    It 'looks up merged changes by ID with the exact repository scope and normalized shape' {
        $lookupJson = [ordered]@{
            number = 381
            url = 'https://code.example.test/acme/service/pull/381'
            state = 'MERGED'
            isDraft = $false
            headRefName = 'fix/exact-body'
            title = 'Fix exact body'
            body = " leading`nbody  "
            updatedAt = '2026-08-12T18:15:00.1234567+05:00'
            mergedAt = '2026-08-12T18:16:00Z'
            closedAt = '2026-08-12T18:16:00Z'
        } | ConvertTo-Json -Depth 5
        $providerCalls = New-Object System.Collections.ArrayList
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            [void] $providerCalls.Add([pscustomobject]@{ File = $File; Arguments = @($Arguments) })
            return [pscustomobject]@{ ExitCode = 0; StdOut = $lookupJson; StdErr = '' }
        }.GetNewClosure()
        $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
        $operation = $adapter.GetChangeById

        $change = & $operation 'code.example.test/acme/service' '381'

        $providerCalls[0].Arguments | Should Be @(
            'pr',
            'view',
            '381',
            '--repo',
            'code.example.test/acme/service',
            '--json',
            'number,url,state,isDraft,headRefName,title,body,updatedAt,mergedAt,closedAt'
        )
        @($change.PSObject.Properties.Name | Sort-Object) | Should Be $script:expectedChangeProperties
        $change.id | Should Be '381'
        $change.state | Should Be 'merged'
        $change.body | Should Be " leading`r`nbody  "
        $change.updatedAt | Should Be '2026-08-12T18:15:00.1234567+05:00'
        $change.mergedAt | Should Be '2026-08-12T18:16:00Z'
        $change.closedAt | Should Be '2026-08-12T18:16:00Z'
    }

    It 'looks up closed changes by branch without guessing from the current directory' {
        $lookupJson = [ordered]@{
            number = 400
            url = 'https://github.example/acme/service/pull/400'
            state = 'CLOSED'
            isDraft = $false
            headRefName = 'feature/branch lookup'
            title = 'Closed change'
            body = $null
            updatedAt = '2026-08-12T18:15:00Z'
            mergedAt = $null
            closedAt = '2026-08-12T18:16:00Z'
        } | ConvertTo-Json -Depth 5
        $providerCalls = New-Object System.Collections.ArrayList
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            [void] $providerCalls.Add([pscustomobject]@{ File = $File; Arguments = @($Arguments); WorkingDirectory = $WorkingDirectory })
            return [pscustomobject]@{ ExitCode = 0; StdOut = $lookupJson; StdErr = '' }
        }.GetNewClosure()
        $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
        $operation = $adapter.GetChangeByBranch

        $change = & $operation 'github.example/acme/service' 'feature/branch lookup'

        $change.state | Should Be 'closed'
        $change.body | Should Be ''
        $change.updatedAt | Should Be '2026-08-12T18:15:00Z'
        $change.mergedAt | Should Be $null
        $change.closedAt | Should Be '2026-08-12T18:16:00Z'
        $providerCalls[0].Arguments[2] | Should Be 'feature/branch lookup'
        $providerCalls[0].Arguments[4] | Should Be 'github.example/acme/service'
    }

    It 'maps a closed draft change to closed because GitHub keeps the draft flag after closing' {
        $lookupJson = [ordered]@{
            number = 401
            url = 'https://github.example/acme/service/pull/401'
            state = 'CLOSED'
            isDraft = $true
            headRefName = 'feature/umbrella'
            title = 'Closed draft change'
            body = $null
            updatedAt = '2026-08-12T18:15:00Z'
            mergedAt = $null
            closedAt = '2026-08-12T18:16:00Z'
        } | ConvertTo-Json -Depth 5
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            return [pscustomobject]@{ ExitCode = 0; StdOut = $lookupJson; StdErr = '' }
        }.GetNewClosure()
        $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
        $operation = $adapter.GetChangeByBranch

        $change = & $operation 'github.example/acme/service' 'feature/umbrella'

        $change.state | Should Be 'closed'
        $change.isDraft | Should Be $true
        $change.closedAt | Should Be '2026-08-12T18:16:00Z'
    }

    It 'fails closed for malformed JSON, missing changes, invalid repository keys, and nonzero commands without task writes' {
        $testRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('engineering-provider-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $testRoot | Out-Null
        $taskPath = Join-Path $testRoot 'TASK-1.md'
        [System.IO.File]::WriteAllText($taskPath, 'canonical task preimage', (New-Object System.Text.UTF8Encoding($false)))
        try {
            $cases = @(
                [pscustomobject]@{ Name = 'malformed JSON'; RepositoryKey = 'github.example/acme/service'; ExitCode = 0; StdOut = '{broken'; StdErr = ''; Expected = 'invalid JSON' },
                [pscustomobject]@{ Name = 'missing change'; RepositoryKey = 'github.example/acme/service'; ExitCode = 0; StdOut = 'null'; StdErr = ''; Expected = 'did not return a change' },
                [pscustomobject]@{ Name = 'nonzero command'; RepositoryKey = 'github.example/acme/service'; ExitCode = 1; StdOut = 'private body'; StdErr = 'not found'; Expected = 'lookup failed' },
                [pscustomobject]@{ Name = 'invalid repository key'; RepositoryKey = 'github.example/acme'; ExitCode = 0; StdOut = '{}'; StdErr = ''; Expected = 'repository key' }
            )

            foreach ($case in $cases) {
                $providerCalls = New-Object System.Collections.ArrayList
                $invoker = {
                    param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
                    [void] $providerCalls.Add($Arguments -join ' ')
                    return [pscustomobject]@{ ExitCode = $case.ExitCode; StdOut = $case.StdOut; StdErr = $case.StdErr }
                }.GetNewClosure()
                $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
                $operation = $adapter.GetChangeById

                $errorMessage = $null
                try {
                    & $operation $case.RepositoryKey '999' | Out-Null
                } catch {
                    $errorMessage = $_.Exception.Message
                }

                $errorMessage | Should Match $case.Expected
                [System.IO.File]::ReadAllText($taskPath) | Should Be 'canonical task preimage'
                if ($case.Name -eq 'invalid repository key') {
                    $providerCalls.Count | Should Be 0
                }
            }
        } finally {
            Remove-Item -LiteralPath $testRoot -Recurse -Force
        }
    }

    It 'fails closed when list JSON is malformed or a listed change is incomplete' {
        $cases = @(
            [pscustomobject]@{ ExitCode = 0; StdOut = '[broken'; Expected = 'invalid JSON' },
            [pscustomobject]@{ ExitCode = 0; StdOut = '[[{"number":12}]]'; Expected = 'missing required field' },
            [pscustomobject]@{ ExitCode = 1; StdOut = 'private body'; Expected = 'listing failed' }
        )
        foreach ($case in $cases) {
            $invoker = {
                param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
                return [pscustomobject]@{ ExitCode = $case.ExitCode; StdOut = $case.StdOut; StdErr = 'provider detail' }
            }.GetNewClosure()
            $adapter = Get-ProviderAdapter -Provider 'github' -CommandInvoker $invoker
            $operation = $adapter.ListOpenChanges

            $errorMessage = $null
            try {
                & $operation 'github.example/acme/service' | Out-Null
            } catch {
                $errorMessage = $_.Exception.Message
            }

            $errorMessage | Should Match $case.Expected
        }
    }

    It 'implements the local provider contract without invoking native commands' {
        $script:providerCalls = 0
        $invoker = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            $script:providerCalls++
            throw 'Local provider must not invoke a command.'
        }
        $adapter = Get-ProviderAdapter -Provider 'local' -CommandInvoker $invoker

        @(Test-EngineeringProviderAdapter -Adapter $adapter).Count | Should Be 0
        $verify = $adapter.VerifyAuthentication
        $list = $adapter.ListOpenChanges
        $byId = $adapter.GetChangeById
        $byBranch = $adapter.GetChangeByBranch
        $authentication = & $verify 'local/acme/service'
        $listed = & $list 'local/acme/service'
        $idError = $null
        $branchError = $null
        try {
            & $byId 'local/acme/service' '12' | Out-Null
        } catch {
            $idError = $_.Exception.Message
        }
        try {
            & $byBranch 'local/acme/service' 'feature/example' | Out-Null
        } catch {
            $branchError = $_.Exception.Message
        }

        $authentication.Success | Should Be $true
        $authentication.Error | Should Be $null
        $listed.GetType().FullName | Should Be 'System.Object[]'
        $listed.Count | Should Be 0
        $idError | Should Match 'no live change-request source'
        $branchError | Should Match 'no live change-request source'
        $script:providerCalls | Should Be 0
    }
}
