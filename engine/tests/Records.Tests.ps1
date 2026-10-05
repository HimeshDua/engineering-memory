$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-RecordsTestRoot {
    $root = Join-Path $env:TEMP ('engineering-records-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # Initialization only needs the marker; tests must not invoke real Git.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-RecordsGitInvoker {
    param(
        [string] $RemoteUrl = 'git@github.com:Example/Product.git',
        [string] $RepositoryRoot = 'C:\Clones\Product'
    )

    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
        $command = $Arguments -join ' '
        switch ($command) {
            'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
            'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot\.git`n"; StdErr = '' } }
            'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`n"; StdErr = '' } }
            'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
            'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = "worktree $RepositoryRoot`nHEAD 111`nbranch refs/heads/main`n"; StdErr = '' } }
            'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "main`norigin/main`n"; StdErr = '' } }
            default { throw "Unexpected command: git $command" }
        }
    }.GetNewClosure()
}

function New-RecordsResumeGitInvoker {
    param(
        [string] $RepositoryRoot,
        [string] $CurrentBranch,
        [string] $WorktreeList,
        [string] $RemoteUrl = 'git@github.com:Example/Product.git'
    )

    return {
        param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
        $command = $Arguments -join ' '
        switch ($command) {
            'rev-parse --show-toplevel' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RepositoryRoot`n"; StdErr = '' } }
            'rev-parse --git-common-dir' { return [pscustomobject]@{ ExitCode = 0; StdOut = "C:\Clones\Product\.git`n"; StdErr = '' } }
            'branch --show-current' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$CurrentBranch`n"; StdErr = '' } }
            'remote get-url origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$RemoteUrl`n"; StdErr = '' } }
            'worktree list --porcelain' { return [pscustomobject]@{ ExitCode = 0; StdOut = $WorktreeList; StdErr = '' } }
            'for-each-ref --format=%(refname:short) refs/heads refs/remotes/origin' { return [pscustomobject]@{ ExitCode = 0; StdOut = "$CurrentBranch`norigin/$CurrentBranch`n"; StdErr = '' } }
            default { throw "Unexpected command: git $command" }
        }
    }.GetNewClosure()
}

function New-RecordsTestProject {
    param(
        [string] $MemoryRoot,
        [string] $CompanyId = 'company-a',
        [string] $ProjectId = 'product',
        [string] $RepositoryPath = 'C:\Clones\Product',
        [string] $RemoteUrl = 'git@github.com:Example/Product.git',
        [string] $TaskIdPattern = $null
    )

    Register-EngineeringCompany -CompanyId $CompanyId -DisplayName $CompanyId -MemoryRoot $MemoryRoot | Out-Null
    $registerParameters = @{
        CompanyId = $CompanyId
        ProjectId = $ProjectId
        DisplayName = $ProjectId
        RepositoryPath = $RepositoryPath
        Provider = 'github'
        MemoryRoot = $MemoryRoot
        CommandInvoker = (New-RecordsGitInvoker -RemoteUrl $RemoteUrl -RepositoryRoot $RepositoryPath)
    }
    if (-not [string]::IsNullOrWhiteSpace($TaskIdPattern)) { $registerParameters.TaskIdPattern = $TaskIdPattern }
    Register-EngineeringProject @registerParameters | Out-Null
    return Resolve-EngineeringProject -RepositoryPath $RepositoryPath -MemoryRoot $MemoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl $RemoteUrl -RepositoryRoot $RepositoryPath)
}

function Read-RecordsPrivate {
    param([string] $Path, [pscustomobject] $Project)
    return & (Get-Module EngineeringMemory) { param($RecordPath, $ResolvedProject) Read-EngineeringTaskRecord -Path $RecordPath -Project $ResolvedProject } $Path $Project
}

function Test-RecordsPrivate {
    param([pscustomobject] $Record, [pscustomobject] $Project)
    return @(& (Get-Module EngineeringMemory) { param($TaskRecord, $ResolvedProject) Test-EngineeringTaskRecord -Record $TaskRecord -Project $ResolvedProject } $Record $Project)
}

function Search-RecordsPrivate {
    param([pscustomobject] $Project)
    return & (Get-Module EngineeringMemory) { param($ResolvedProject) Get-EngineeringTaskIdentityUsage -Project $ResolvedProject } $Project
}

function Write-RecordsPrivate {
    param([pscustomobject] $Record, [pscustomobject] $Project)
    return & (Get-Module EngineeringMemory) { param($TaskRecord, $ResolvedProject) Write-EngineeringTaskRecordUnlocked -Record $TaskRecord -Project $ResolvedProject } $Record $Project
}

function Set-RecordsMetadataContent {
    param([string] $Content, [pscustomobject] $Metadata)

    $startMarker = '<!-- engineering-memory:metadata:start'
    $endMarker = 'engineering-memory:metadata:end -->'
    $start = $Content.IndexOf($startMarker, [System.StringComparison]::Ordinal)
    $jsonStart = $start + $startMarker.Length
    if ($Content.Substring($jsonStart, 2) -eq "`r`n") { $jsonStart += 2 } else { $jsonStart += 1 }
    $end = $Content.IndexOf($endMarker, $jsonStart, [System.StringComparison]::Ordinal)
    $before = $Content.Substring(0, $jsonStart)
    $after = $Content.Substring($end)
    return $before + ($Metadata | ConvertTo-Json -Depth 10) + "`r`n" + $after
}

function Move-RecordsTaskToLifecycle {
    param(
        [pscustomobject] $Record,
        [pscustomobject] $Project,
        [ValidateSet('completed', 'cancelled', 'superseded')][string] $Status,
        [string] $Year = '2026'
    )

    $metadata = $Record.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
    $metadata.status = $Status
    $metadata.completedAt = "$Year-08-14T10:00:00+05:00"
    $metadata.updatedAt = $metadata.completedAt
    $content = Set-RecordsMetadataContent -Content $Record.Content -Metadata $metadata
    $folder = if ($Status -eq 'completed') { 'completed' } else { 'closed' }
    $targetDirectory = Join-Path $Project.VaultPath (Join-Path $folder $Year)
    New-Item -ItemType Directory -Path $targetDirectory -Force | Out-Null
    $target = Join-Path $targetDirectory ([string]$metadata.taskId + '.md')
    [System.IO.File]::WriteAllText($target, $content, (New-Object System.Text.UTF8Encoding($false)))
    Remove-Item -LiteralPath $Record.Path -Force
    return Read-RecordsPrivate -Path $target -Project $Project
}

function Write-RecordsMalformedFixture {
    param([pscustomobject] $Project, [string] $Name, [string] $Content)

    $path = Join-Path $Project.VaultPath (Join-Path 'active' ($Name + '.md'))
    [System.IO.File]::WriteAllText($path, $Content, (New-Object System.Text.UTF8Encoding($false)))
    return $path
}

function Get-RecordsTreeSnapshot {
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

Describe 'Engineering task records' {
    BeforeAll {
        Import-Module $modulePath -Force
    }

    BeforeEach {
        $script:memoryRoot = New-RecordsTestRoot
        $script:project = New-RecordsTestProject -MemoryRoot $script:memoryRoot
        Get-Command New-EngineeringTaskClaim -ErrorAction Stop | Out-Null
    }

    AfterEach {
        & (Get-Module EngineeringMemory) {
            $script:EngineeringIndexWriteFailureInjector = $null
            $script:EngineeringTaskMoveFailureInjector = $null
            $script:EngineeringRepairMoveFailureInjector = $null
        }
        Remove-Item -LiteralPath $script:memoryRoot -Recurse -Force
    }

    It 'creates one canonical active record with normalized project identity' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'work-123' -Title 'Prevent stale portal data' -Branch 'fix/work-123' -Worktree 'C:\Worktrees\work-123'

        $record.Metadata.taskId | Should Be 'WORK-123'
        $record.Metadata.companyId | Should Be $script:project.Company.companyId
        $record.Metadata.projectId | Should Be $script:project.Project.projectId
        $record.Metadata.status | Should Be 'in_progress'
        $record.Metadata.fixCount | Should Be 0
        Test-Path -LiteralPath (Join-Path $script:project.VaultPath 'active\WORK-123.md') | Should Be $true
        @(Get-ChildItem -LiteralPath $script:project.VaultPath -Filter '*.md' -File -Recurse | Where-Object { $_.Name -ne 'active-work.md' }).Count | Should Be 1
    }

    It 'generates the locked local task id for a blank explicit id' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId '  ' -Title 'Local maintenance' -Branch 'chore/local-maintenance' -Worktree 'C:\Worktrees\local-maintenance'

        $record.Metadata.taskId | Should Match '^LOCAL-\d{8}-\d{6}-[0-9A-F]{4}$'
    }

    It 'enforces the registered full task id pattern only for explicit ids' {
        $patternRoot = New-RecordsTestRoot
        try {
            $patternProject = New-RecordsTestProject -MemoryRoot $patternRoot -RepositoryPath 'C:\Clones\PatternProduct' -RemoteUrl 'git@github.com:Example/PatternProduct.git' -TaskIdPattern 'WORK-\d+'
            (New-EngineeringTaskClaim -Project $patternProject -TaskId 'work-123' -Title 'Matching task' -Branch 'fix/work-123' -Worktree 'C:\Worktrees\pattern-work-123').Metadata.taskId | Should Be 'WORK-123'
            { New-EngineeringTaskClaim -Project $patternProject -TaskId 'OTHER-123' -Title 'Wrong task' -Branch 'fix/other-123' -Worktree 'C:\Worktrees\pattern-other-123' } | Should Throw
        } finally {
            Remove-Item -LiteralPath $patternRoot -Recurse -Force
        }
    }

    It 'rejects primary and related identity reuse across every lifecycle folder' {
        $active = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-100' -Title 'Active work' -Branch 'fix/work-100' -Worktree 'C:\Worktrees\work-100' -RelatedTaskIds @('work-101')
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-101' -Title 'Related collision' -Branch 'fix/work-101' -Worktree 'C:\Worktrees\work-101' } | Should Throw

        $completed = Move-RecordsTaskToLifecycle -Record $active -Project $script:project -Status completed
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-100' -Title 'Completed collision' -Branch 'fix/work-100-new' -Worktree 'C:\Worktrees\work-100-new' } | Should Throw
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-102' -Title 'Incoming related collision' -Branch 'fix/work-102' -Worktree 'C:\Worktrees\work-102' -RelatedTaskIds @('work-101') } | Should Throw

        $closedSource = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-200' -Title 'Closed work' -Branch 'fix/work-200' -Worktree 'C:\Worktrees\work-200' -RelatedTaskIds @('work-201')
        Move-RecordsTaskToLifecycle -Record $closedSource -Project $script:project -Status cancelled | Out-Null
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-201' -Title 'Closed related collision' -Branch 'fix/work-201' -Worktree 'C:\Worktrees\work-201' } | Should Throw
    }

    It 'rejects duplicate related ids and the primary id inside one claim' {
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-300' -Title 'Duplicate related' -Branch 'fix/work-300' -Worktree 'C:\Worktrees\work-300' -RelatedTaskIds @('work-301', 'WORK-301') } | Should Throw
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-300' -Title 'Primary related' -Branch 'fix/work-300' -Worktree 'C:\Worktrees\work-300' -RelatedTaskIds @('work-300') } | Should Throw
    }

    It 'rejects duplicate active branch and normalized worktree under the project lock' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-400' -Title 'First claim' -Branch 'fix/work-400' -Worktree 'C:\Worktrees\work-400' | Out-Null

        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-401' -Title 'Branch collision' -Branch 'FIX/WORK-400' -Worktree 'C:\Worktrees\work-401' } | Should Throw
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-402' -Title 'Worktree collision' -Branch 'fix/work-402' -Worktree 'c:\worktrees\work-400\.' } | Should Throw
    }

    It 'validates nested lifecycle records before branch and worktree collision checks' {
        $existing = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-430' -Title 'Nested invalid record' -Branch 'fix/work-430' -Worktree 'C:\Worktrees\work-430'
        $nestedDirectory = Join-Path $script:project.VaultPath 'active\nested'
        New-Item -ItemType Directory -Path $nestedDirectory | Out-Null
        $nestedPath = Join-Path $nestedDirectory 'WORK-430.md'
        [System.IO.File]::Move($existing.Path, $nestedPath)

        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-431' -Title 'Must be blocked' -Branch 'fix/work-430' -Worktree 'C:\Worktrees\work-430' } | Should Throw
        Test-Path -LiteralPath (Join-Path $script:project.VaultPath 'active\WORK-431.md') | Should Be $false
    }

    It 'uses the project write lock before creating a claim' {
        $lockPath = Join-Path $script:project.VaultPath 'state\write.lock'
        $script:project.Settings.lockTimeoutSeconds = 1
        $stream = [System.IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
        try {
            { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-450' -Title 'Locked claim' -Branch 'fix/work-450' -Worktree 'C:\Worktrees\work-450' } | Should Throw
        } finally {
            $stream.Dispose()
        }
        Test-Path -LiteralPath (Join-Path $script:project.VaultPath 'active\WORK-450.md') | Should Be $false
    }

    It 'isolates identical task ids in different project vaults' {
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'other-product' -DisplayName 'other-product' -RepositoryPath 'C:\Clones\OtherProduct' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl 'git@github.com:Example/OtherProduct.git' -RepositoryRoot 'C:\Clones\OtherProduct') | Out-Null
        $otherProject = Resolve-EngineeringProject -RepositoryPath 'C:\Clones\OtherProduct' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl 'git@github.com:Example/OtherProduct.git' -RepositoryRoot 'C:\Clones\OtherProduct')

        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-500' -Title 'First project' -Branch 'fix/work-500' -Worktree 'C:\Worktrees\product-work-500' | Out-Null
        $other = New-EngineeringTaskClaim -Project $otherProject -TaskId 'WORK-500' -Title 'Other project' -Branch 'fix/work-500' -Worktree 'C:\Worktrees\other-work-500'

        $other.Metadata.taskId | Should Be 'WORK-500'
        Test-Path -LiteralPath (Join-Path $script:project.VaultPath 'active\WORK-500.md') | Should Be $true
        Test-Path -LiteralPath (Join-Path $otherProject.VaultPath 'active\WORK-500.md') | Should Be $true
    }

    It 'fails closed for claim read and search when a lifecycle directory is a junction to another project' {
        Register-EngineeringProject -CompanyId 'company-a' -ProjectId 'junction-target' -DisplayName 'junction-target' -RepositoryPath 'C:\Clones\JunctionTarget' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl 'git@github.com:Example/JunctionTarget.git' -RepositoryRoot 'C:\Clones\JunctionTarget') | Out-Null
        $targetProject = Resolve-EngineeringProject -RepositoryPath 'C:\Clones\JunctionTarget' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl 'git@github.com:Example/JunctionTarget.git' -RepositoryRoot 'C:\Clones\JunctionTarget')
        $targetRecord = New-EngineeringTaskClaim -Project $targetProject -TaskId 'TARGET-501' -Title 'Target project record' -Branch 'fix/target-501' -Worktree 'C:\Worktrees\target-501'
        $sourceActive = Join-Path $script:project.VaultPath 'active'
        [System.IO.Directory]::Delete($sourceActive)
        New-Item -ItemType Junction -Path $sourceActive -Target (Join-Path $targetProject.VaultPath 'active') | Out-Null
        $targetLock = [System.IO.File]::Open((Join-Path $targetProject.VaultPath 'state\write.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
        try {
            { Read-RecordsPrivate -Path (Join-Path $sourceActive 'TARGET-501.md') -Project $script:project } | Should Throw
            { Search-RecordsPrivate -Project $script:project } | Should Throw
            { New-EngineeringTaskClaim -Project $script:project -TaskId 'SOURCE-502' -Title 'Must not cross vaults' -Branch 'fix/source-502' -Worktree 'C:\Worktrees\source-502' } | Should Throw
            Test-Path -LiteralPath (Join-Path $targetProject.VaultPath 'active\SOURCE-502.md') | Should Be $false
            Test-Path -LiteralPath $targetRecord.Path | Should Be $true
        } finally {
            $targetLock.Dispose()
            if (Test-Path -LiteralPath $sourceActive) { [System.IO.Directory]::Delete($sourceActive) }
            New-Item -ItemType Directory -Path $sourceActive | Out-Null
        }
    }

    It 'fails a resolved project claim when a parent above VaultPath is a junction to another company' {
        Register-EngineeringCompany -CompanyId 'company-b' -DisplayName 'company-b' -MemoryRoot $script:memoryRoot | Out-Null
        Register-EngineeringProject -CompanyId 'company-b' -ProjectId 'product' -DisplayName 'product-b' -RepositoryPath 'C:\Clones\CompanyBProduct' -Provider 'github' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl 'git@github.com:Example/CompanyBProduct.git' -RepositoryRoot 'C:\Clones\CompanyBProduct') | Out-Null
        $sourceProject = Resolve-EngineeringProject -RepositoryPath 'C:\Clones\Product' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker)
        $targetProject = Resolve-EngineeringProject -RepositoryPath 'C:\Clones\CompanyBProduct' -MemoryRoot $script:memoryRoot -CommandInvoker (New-RecordsGitInvoker -RemoteUrl 'git@github.com:Example/CompanyBProduct.git' -RepositoryRoot 'C:\Clones\CompanyBProduct')
        $targetBefore = Get-RecordsTreeSnapshot -Root $targetProject.VaultPath
        $sourceCompanyPath = Join-Path $script:memoryRoot 'companies\company-a'
        [System.IO.Directory]::Delete($sourceCompanyPath, $true)
        New-Item -ItemType Junction -Path $sourceCompanyPath -Target (Join-Path $script:memoryRoot 'companies\company-b') | Out-Null
        try {
            { New-EngineeringTaskClaim -Project $sourceProject -TaskId 'SOURCE-503' -Title 'Must fail above vault junction' -Branch 'fix/source-503' -Worktree 'C:\Worktrees\source-503' } | Should Throw
            (Get-RecordsTreeSnapshot -Root $targetProject.VaultPath) | Should Be $targetBefore
            Test-Path -LiteralPath (Join-Path $targetProject.VaultPath 'active\SOURCE-503.md') | Should Be $false
        } finally {
            if (Test-Path -LiteralPath $sourceCompanyPath) { [System.IO.Directory]::Delete($sourceCompanyPath) }
        }
    }

    It 'fails closed on invalid metadata JSON without changing its bytes' {
        $content = "<!-- engineering-memory:metadata:start`r`n{broken json`r`nengineering-memory:metadata:end -->"
        $path = Write-RecordsMalformedFixture -Project $script:project -Name 'BROKEN-JSON' -Content $content
        $before = [System.IO.File]::ReadAllBytes($path)

        { Read-RecordsPrivate -Path $path -Project $script:project } | Should Throw
        [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($path)) | Should Be ([Convert]::ToBase64String($before))
    }

    It 'fails closed on duplicate or missing metadata markers' {
        $valid = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-600' -Title 'Valid record' -Branch 'fix/work-600' -Worktree 'C:\Worktrees\work-600'
        $duplicatePath = Write-RecordsMalformedFixture -Project $script:project -Name 'DUPLICATE-MARKER' -Content ($valid.Content + "`r`n<!-- engineering-memory:metadata:start")
        $missingPath = Write-RecordsMalformedFixture -Project $script:project -Name 'MISSING-MARKER' -Content ($valid.Content.Replace('engineering-memory:metadata:end -->', ''))

        { Read-RecordsPrivate -Path $duplicatePath -Project $script:project } | Should Throw
        { Read-RecordsPrivate -Path $missingPath -Project $script:project } | Should Throw
    }

    It 'rejects candidate content whose embedded metadata differs and preserves the existing file' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-650' -Title 'Authoritative metadata target' -Branch 'fix/work-650' -Worktree 'C:\Worktrees\work-650'
        $before = [System.IO.File]::ReadAllBytes($record.Path)
        $embeddedMetadata = $record.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $embeddedMetadata.title = 'Altered only inside content'
        $candidate = [pscustomobject]@{
            Path = $record.Path
            Content = Set-RecordsMetadataContent -Content $record.Content -Metadata $embeddedMetadata
            Metadata = $record.Metadata
        }

        $thrown = $null
        try { Write-RecordsPrivate -Record $candidate -Project $script:project | Out-Null } catch { $thrown = $_.Exception }

        ($null -ne $thrown) | Should Be $true
        [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($record.Path)) | Should Be ([Convert]::ToBase64String($before))
    }

    It 'accepts structurally equal candidate metadata regardless of property insertion order' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-651' -Title 'Structural equality target' -Branch 'fix/work-651' -Worktree 'C:\Worktrees\work-651'
        $propertyNames = @($record.Metadata.PSObject.Properties.Name)
        [array]::Reverse($propertyNames)
        $reordered = [ordered]@{}
        foreach ($propertyName in $propertyNames) { $reordered[$propertyName] = $record.Metadata.$propertyName }
        $candidate = [pscustomobject]@{ Path = $record.Path; Content = $record.Content; Metadata = [pscustomobject]$reordered }

        $written = Write-RecordsPrivate -Record $candidate -Project $script:project

        $written.Metadata.taskId | Should Be 'WORK-651'
    }

    It 'reports identity status marker and fix-count validation errors together' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-700' -Title 'Validation target' -Branch 'fix/work-700' -Worktree 'C:\Worktrees\work-700'
        $metadata = $record.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $metadata.companyId = 'wrong-company'
        $metadata.projectId = 'wrong-project'
        $metadata.repositoryKey = 'github.com/wrong/project'
        $metadata.status = 'unknown'
        $metadata.fixCount = 0
        $content = Set-RecordsMetadataContent -Content $record.Content -Metadata $metadata
        $content = $content.Replace('No fixes recorded yet.', "1. First fix`r`n2. Second fix")
        $content = $content.Replace('<!-- engineering-memory:summary:end -->', '')
        $invalid = [pscustomobject]@{ Path = $record.Path; Content = $content; Metadata = $metadata }

        $errors = Test-RecordsPrivate -Record $invalid -Project $script:project

        ($errors -join ' | ') | Should Match 'company'
        ($errors -join ' | ') | Should Match 'project'
        ($errors -join ' | ') | Should Match 'repository'
        ($errors -join ' | ') | Should Match 'status'
        ($errors -join ' | ') | Should Match 'summary'
        ($errors -join ' | ') | Should Match 'fixCount'
    }

    It 'rejects incomplete change-request metadata and a duplicated body property' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-800' -Title 'Change request target' -Branch 'fix/work-800' -Worktree 'C:\Worktrees\work-800'
        $metadata = $record.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $metadata.changeRequest = [pscustomobject]@{ provider = 'github'; id = '1'; body = 'must not be stored here' }
        $content = Set-RecordsMetadataContent -Content $record.Content -Metadata $metadata
        $content = $content.Replace('Not created yet.', 'Canonical body')
        $invalid = [pscustomobject]@{ Path = $record.Path; Content = $content; Metadata = $metadata }

        $errors = Test-RecordsPrivate -Record $invalid -Project $script:project

        ($errors -join ' | ') | Should Match 'changeRequest'
        ($errors -join ' | ') | Should Match 'body'
    }

    It 'returns validation errors for malformed metadata types instead of throwing' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-850' -Title 'Malformed metadata target' -Branch 'fix/work-850' -Worktree 'C:\Worktrees\work-850'
        $metadata = $record.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $metadata.schemaVersion = 'not-a-number'
        $metadata.fixCount = 'not-a-number'
        $metadata.relatedTaskIds = 'WORK-851'
        $metadataWithoutStatus = $metadata | Select-Object -Property * -ExcludeProperty status
        $content = Set-RecordsMetadataContent -Content $record.Content -Metadata $metadataWithoutStatus
        $invalid = [pscustomobject]@{ Path = $record.Path; Content = $content; Metadata = $metadataWithoutStatus }

        $errors = Test-RecordsPrivate -Record $invalid -Project $script:project

        ($errors -join ' | ') | Should Match 'schemaVersion'
        ($errors -join ' | ') | Should Match 'fixCount'
        ($errors -join ' | ') | Should Match 'relatedTaskIds'
        ($errors -join ' | ') | Should Match 'status'
    }

    It 'requires the canonical filename and terminal year to match metadata' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-860' -Title 'Lifecycle target' -Branch 'fix/work-860' -Worktree 'C:\Worktrees\work-860'
        $wrongName = [pscustomobject]@{ Path = (Join-Path $script:project.VaultPath 'active\WRONG-NAME.md'); Content = $record.Content; Metadata = $record.Metadata }
        (Test-RecordsPrivate -Record $wrongName -Project $script:project) -join ' | ' | Should Match 'filename'

        $completed = Move-RecordsTaskToLifecycle -Record $record -Project $script:project -Status completed -Year '2025'
        $completedMetadata = $completed.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $completedMetadata.completedAt = '2026-08-14T10:00:00+05:00'
        $completedContent = Set-RecordsMetadataContent -Content $completed.Content -Metadata $completedMetadata
        $wrongYear = [pscustomobject]@{ Path = $completed.Path; Content = $completedContent; Metadata = $completedMetadata }

        (Test-RecordsPrivate -Record $wrongYear -Project $script:project) -join ' | ' | Should Match 'year'
    }

    It 'requires locked section pairs to remain in their canonical global order' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-870' -Title 'Section order target' -Branch 'fix/work-870' -Worktree 'C:\Worktrees\work-870'
        $summaryIndex = $record.Content.IndexOf('## Summary', [System.StringComparison]::Ordinal)
        $problemIndex = $record.Content.IndexOf('## Problem', [System.StringComparison]::Ordinal)
        $rootCauseIndex = $record.Content.IndexOf('## Root cause', [System.StringComparison]::Ordinal)
        $prefix = $record.Content.Substring(0, $summaryIndex)
        $summaryBlock = $record.Content.Substring($summaryIndex, $problemIndex - $summaryIndex)
        $problemBlock = $record.Content.Substring($problemIndex, $rootCauseIndex - $problemIndex)
        $reordered = $prefix + $problemBlock + $summaryBlock + $record.Content.Substring($rootCauseIndex)
        $invalid = [pscustomobject]@{ Path = $record.Path; Content = $reordered; Metadata = $record.Metadata }

        (Test-RecordsPrivate -Record $invalid -Project $script:project) -join ' | ' | Should Match 'order'
    }

    It 'requires exact locked marker lines rather than marker prefixes' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-875' -Title 'Exact marker target' -Branch 'fix/work-875' -Worktree 'C:\Worktrees\work-875'
        $content = $record.Content.Replace('<!-- engineering-memory:summary:start -->', '<!-- engineering-memory:summary:start --> trailing-text')
        $invalid = [pscustomobject]@{ Path = $record.Path; Content = $content; Metadata = $record.Metadata }

        (Test-RecordsPrivate -Record $invalid -Project $script:project) -join ' | ' | Should Match 'summary.*exactly one start marker'
    }

    It 'preserves template-token text inside caller supplied values' {
        $record = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-880' -Title 'Preserve {{STARTED_AT}} and {{TASK_ID}}' -Branch 'fix/work-880' -Worktree 'C:\Worktrees\work-880' -OverlapDecision 'Keep {{TITLE}} literal'

        $record.Metadata.title | Should Be 'Preserve {{STARTED_AT}} and {{TASK_ID}}'
        $record.Metadata.overlapDecision | Should Be 'Keep {{TITLE}} literal'
        $record.Content | Should Match '# WORK-880: Preserve \{\{STARTED_AT\}\} and \{\{TASK_ID\}\}'
    }

    It 'rejects noncanonical branch names and relative worktree paths' {
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-890' -Title 'Invalid branch' -Branch '@' -Worktree 'C:\Worktrees\work-890' } | Should Throw
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-891' -Title 'Relative worktree' -Branch 'fix/work-891' -Worktree 'relative\worktree' } | Should Throw
    }

    It 'rejects marker text in task values and unsafe task paths before persistence' {
        { New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-900' -Title 'engineering-memory:summary:end' -Branch 'fix/work-900' -Worktree 'C:\Worktrees\work-900' } | Should Throw
        { New-EngineeringTaskClaim -Project $script:project -TaskId '..\ESCAPE' -Title 'Unsafe path' -Branch 'fix/escape' -Worktree 'C:\Worktrees\escape' } | Should Throw

        @(Get-ChildItem -LiteralPath $script:project.VaultPath -Filter '*.md' -File -Recurse | Where-Object { $_.Name -ne 'active-work.md' }).Count | Should Be 0
    }

    It 'updates scalar sections without changing bytes outside the section and updatedAt value' {
        $claimed = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-910' -Title 'Semantic target' -Branch 'fix/work-910' -Worktree 'C:\Worktrees\work-910'
        $sentinelContent = $claimed.Content + "`r`nOUTSIDE-SENTINEL`r`n"
        [System.IO.File]::WriteAllText($claimed.Path, $sentinelContent, (New-Object System.Text.UTF8Encoding($false)))
        $before = Read-RecordsPrivate -Path $claimed.Path -Project $script:project

        $after = Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-910' -Section 'summary' -Value "First line`nSecond line"

        $outsidePattern = '(?s)<!-- engineering-memory:(?:metadata|summary):start.*?(?:engineering-memory:metadata:end -->|<!-- engineering-memory:summary:end -->)'
        ([regex]::Replace($after.Content, $outsidePattern, '<CONTROLLED>')) | Should Be ([regex]::Replace($before.Content, $outsidePattern, '<CONTROLLED>'))
        $after.Content | Should Match 'First line\r\nSecond line'
        $after.Content | Should Match 'OUTSIDE-SENTINEL'
        { Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-910' -Section 'summary' -Value ' ' } | Should Throw
        { Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-910' -Section 'summary' -Value '<!-- engineering-memory:summary:end -->' } | Should Throw
        { Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-910' -Section 'fixes' -Value 'not scalar' } | Should Throw
    }

    It 'preserves change-description Unicode and whitespace while normalizing only line endings' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-915' -Title 'Exact change body' -Branch 'fix/work-915' -Worktree 'C:\Worktrees\work-915' | Out-Null
        $alpha = [char]0x03B1
        $value = "  Lead $alpha  `n`tIndented  `rTrailing space   "
        $expected = "  Lead $alpha  `r`n`tIndented  `r`nTrailing space   "

        $record = Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-915' -Section 'change-description' -Value $value

        $start = '<!-- engineering-memory:change-description:start -->' + "`r`n"
        $end = "`r`n" + '<!-- engineering-memory:change-description:end -->'
        $valueStart = $record.Content.IndexOf($start, [System.StringComparison]::Ordinal) + $start.Length
        $valueEnd = $record.Content.IndexOf($end, $valueStart, [System.StringComparison]::Ordinal)
        $stored = $record.Content.Substring($valueStart, $valueEnd - $valueStart)
        $stored | Should Be $expected
        { Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-915' -Section 'change-description' -Value " `r`n`t " } | Should Throw
    }

    It 'appends semantic list items replaces defaults and derives the fix count' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-920' -Title 'List target' -Branch 'fix/work-920' -Worktree 'C:\Worktrees\work-920' | Out-Null
        $record = Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-920' -Section 'problem' -Value 'Navigation can reveal stale data.'
        $record = Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-920' -Section 'root-cause' -Value 'The cache survives route changes.'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'fixes' -Value 'Refresh data after navigation.'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'fixes' -Value 'Invalidate the stale cache entry.'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'decisions' -Value 'Keep invalidation server-authoritative.'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'affected' -Value 'src/cache.ts'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'verification' -Value 'Focused regression passed.'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'progress' -Value 'Ready for review.'

        $record.Metadata.fixCount | Should Be 2
        $record.Content | Should Match '1\. Refresh data after navigation\.'
        $record.Content | Should Match '2\. Invalidate the stale cache entry\.'
        $record.Content | Should Match '- Keep invalidation server-authoritative\.'
        $record.Content | Should Match '- src/cache\.ts'
        $record.Content | Should Match '- Focused regression passed\.'
        $record.Content | Should Match '- \d{4}-\d{2}-\d{2}T[^\r\n]+.+Ready for review\.'
        $record.Content | Should Not Match 'No fixes recorded yet\.'
        $record.Content | Should Not Match '- None recorded\.'
        $record.Content | Should Not Match '- None performed yet\.'

        $preDuplicate = $record.Content
        $duplicate = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'fixes' -Value 'Invalidate the stale cache entry.'
        $duplicate.Content | Should Be $preDuplicate
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'progress' -Value 'Not Ready.'
        $record = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'progress' -Value 'Ready.'
        ([regex]::Matches($record.Content, 'Ready\.')).Count | Should Be 2
        { Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'fixes' -Value '' } | Should Throw
        { Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'affected' -Value 'engineering-memory:affected:end' } | Should Throw
        { Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-920' -Section 'summary' -Value 'not a list' } | Should Throw
    }

    It 'rejects every multiline list item without writes and preserves later accepted items' {
        $claimed = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-925' -Title 'Single-line list contract' -Branch 'fix/work-925' -Worktree 'C:\Worktrees\work-925'
        $first = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-925' -Section 'fixes' -Value 'First accepted fix.'
        $beforeTree = Get-RecordsTreeSnapshot -Root $script:project.VaultPath
        $beforeBytes = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($claimed.Path))

        foreach ($invalidValue in @("Line one`nLine two", "Line one`rLine two", "Line one`r`nLine two")) {
            { Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-925' -Section 'fixes' -Value $invalidValue } | Should Throw
            [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($claimed.Path)) | Should Be $beforeBytes
            (Get-RecordsTreeSnapshot -Root $script:project.VaultPath) -join "`n" | Should Be ($beforeTree -join "`n")
        }

        $later = Add-EngineeringTaskItem -Project $script:project -TaskId 'WORK-925' -Section 'fixes' -Value 'Second accepted fix.'
        $later.Content | Should Match '1\. First accepted fix\.'
        $later.Content | Should Match '2\. Second accepted fix\.'
        $later.Metadata.fixCount | Should Be 2
    }

    It 'lists only supported lifecycle locations validates records sorts deterministically and performs no writes' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-932' -Title 'Earlier task' -Branch 'fix/work-932' -Worktree 'C:\Worktrees\work-932' | Out-Null
        Start-Sleep -Milliseconds 20
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-931' -Title 'Later task' -Branch 'fix/work-931' -Worktree 'C:\Worktrees\work-931' | Out-Null
        $before = Get-RecordsTreeSnapshot -Root $script:project.VaultPath

        $active = @(Get-EngineeringTasks -Project $script:project -Location active)
        $all = @(Get-EngineeringTasks -Project $script:project -Location all)

        $active.Count | Should Be 2
        $active[0].Metadata.taskId | Should Be 'WORK-931'
        $active[1].Metadata.taskId | Should Be 'WORK-932'
        $all.Count | Should Be 2
        (Get-RecordsTreeSnapshot -Root $script:project.VaultPath) -join "`n" | Should Be ($before -join "`n")
        { Get-EngineeringTasks -Project $script:project -Location pending } | Should Throw

        $malformedPath = Write-RecordsMalformedFixture -Project $script:project -Name 'WORK-933' -Content 'malformed'
        { Get-EngineeringTasks -Project $script:project -Location active } | Should Throw
        Test-Path -LiteralPath $malformedPath | Should Be $true
    }

    It 'generates a project-only active index in updated order and is byte-idempotent' {
        $otherProject = New-RecordsTestProject -MemoryRoot $script:memoryRoot -CompanyId 'company-b' -ProjectId 'other' -RepositoryPath 'C:\Clones\Other' -RemoteUrl 'git@github.com:Example/Other.git'
        New-EngineeringTaskClaim -Project $otherProject -TaskId 'OTHER-100' -Title 'Other project secret' -Branch 'fix/other-100' -Worktree 'C:\Worktrees\other-100' | Out-Null
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-941' -Title 'Older task' -Branch 'fix/work-941' -Worktree 'C:\Worktrees\work-941' | Out-Null
        Start-Sleep -Milliseconds 20
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-942' -Title 'Newer task' -Branch 'fix/work-942' -Worktree 'C:\Worktrees\work-942' | Out-Null

        Write-EngineeringActiveIndex -Project $script:project
        $indexPath = Join-Path $script:project.VaultPath 'active-work.md'
        $firstBytes = [System.IO.File]::ReadAllBytes($indexPath)
        $content = [System.IO.File]::ReadAllText($indexPath, [System.Text.Encoding]::UTF8)
        $content.IndexOf('WORK-942') -lt $content.IndexOf('WORK-941') | Should Be $true
        $content | Should Match '# Active Work . product'
        $content | Should Match 'Fixes recorded: 0'
        $content | Should Not Match 'OTHER-100|Other project secret'

        Write-EngineeringActiveIndex -Project $script:project
        [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($indexPath)) | Should Be ([Convert]::ToBase64String($firstBytes))
    }

    It 'keeps canonical mutation success and emits one stale-index warning after two index failures' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-950' -Title 'Index failure target' -Branch 'fix/work-950' -Worktree 'C:\Worktrees\work-950' | Out-Null
        & (Get-Module EngineeringMemory) { $script:EngineeringIndexWriteFailureInjector = { throw 'simulated index failure' } }
        $warnings = @()

        $record = Set-EngineeringTaskSection -Project $script:project -TaskId 'WORK-950' -Section 'summary' -Value 'Canonical content remains authoritative.' -WarningVariable warnings

        $record.Content | Should Match 'Canonical content remains authoritative\.'
        @($warnings).Count | Should Be 1
        [string]$warnings[0] | Should Match 'index-stale'
        (Read-RecordsPrivate -Path $record.Path -Project $script:project).Content | Should Be $record.Content
    }

    It 'resumes only the recorded branch and worktree and does not duplicate the resume event' {
        $worktree = 'C:\Worktrees\work-960'
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-960' -Title 'Resume target' -Branch 'fix/work-960' -Worktree $worktree | Out-Null
        $porcelain = "worktree $worktree`nHEAD 111`nbranch refs/heads/fix/work-960`n"
        $invoker = New-RecordsResumeGitInvoker -RepositoryRoot $worktree -CurrentBranch 'fix/work-960' -WorktreeList $porcelain

        $first = Resume-EngineeringTask -Project $script:project -TaskId 'WORK-960' -RepositoryPath $worktree -CommandInvoker $invoker
        $second = Resume-EngineeringTask -Project $script:project -TaskId 'WORK-960' -RepositoryPath $worktree -CommandInvoker $invoker

        ([regex]::Matches($second.Content, 'Task resumed\.')).Count | Should Be 1
        $second.Metadata.updatedAt | Should Be $first.Metadata.updatedAt
        $wrongInvoker = New-RecordsResumeGitInvoker -RepositoryRoot $worktree -CurrentBranch 'fix/other' -WorktreeList $porcelain
        { Resume-EngineeringTask -Project $script:project -TaskId 'WORK-960' -RepositoryPath $worktree -CommandInvoker $wrongInvoker } | Should Throw
    }

    It 'rebinds an absent worktree only with explicit approval and a recorded reason' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-970' -Title 'Rebind target' -Branch 'fix/work-970' -Worktree 'C:\Worktrees\missing' | Out-Null
        $current = 'C:\Worktrees\replacement'
        $porcelain = "worktree $current`nHEAD 222`nbranch refs/heads/fix/work-970`n"
        $invoker = New-RecordsResumeGitInvoker -RepositoryRoot $current -CurrentBranch 'fix/work-970' -WorktreeList $porcelain

        { Resume-EngineeringTask -Project $script:project -TaskId 'WORK-970' -RepositoryPath $current -CommandInvoker $invoker } | Should Throw
        { Resume-EngineeringTask -Project $script:project -TaskId 'WORK-970' -RepositoryPath $current -AllowRebind $true -CommandInvoker $invoker } | Should Throw
        $rebound = Resume-EngineeringTask -Project $script:project -TaskId 'WORK-970' -RepositoryPath $current -AllowRebind $true -RebindReason 'Old worktree was removed.' -CommandInvoker $invoker

        $rebound.Metadata.worktree | Should Be $current
        $rebound.Metadata.branch | Should Be 'fix/work-970'
        $rebound.Content | Should Match 'Old worktree was removed\.'
    }

    It 'requires an absent old branch before an approved branch rebind' {
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-975' -Title 'Branch rebind target' -Branch 'fix/work-975-old' -Worktree 'C:\Worktrees\missing-old' | Out-Null
        $current = 'C:\Worktrees\replacement-new'
        $occupied = "worktree C:\Worktrees\still-old`nHEAD 111`nbranch refs/heads/fix/work-975-old`n`nworktree $current`nHEAD 222`nbranch refs/heads/fix/work-975-new`n"
        $occupiedInvoker = New-RecordsResumeGitInvoker -RepositoryRoot $current -CurrentBranch 'fix/work-975-new' -WorktreeList $occupied
        { Resume-EngineeringTask -Project $script:project -TaskId 'WORK-975' -RepositoryPath $current -AllowRebind $true -RebindReason 'Switch branch.' -CommandInvoker $occupiedInvoker } | Should Throw

        $available = "worktree $current`nHEAD 222`nbranch refs/heads/fix/work-975-new`n"
        $availableInvoker = New-RecordsResumeGitInvoker -RepositoryRoot $current -CurrentBranch 'fix/work-975-new' -WorktreeList $available
        $rebound = Resume-EngineeringTask -Project $script:project -TaskId 'WORK-975' -RepositoryPath $current -AllowRebind $true -RebindReason 'Old branch and worktree were removed.' -CommandInvoker $availableInvoker
        $rebound.Metadata.branch | Should Be 'fix/work-975-new'
    }

    It 'archives terminal outcomes to the correct year without leaving active duplicates' {
        foreach ($case in @(
            [pscustomobject]@{ TaskId = 'WORK-981'; Outcome = 'completed'; Folder = 'completed' },
            [pscustomobject]@{ TaskId = 'WORK-982'; Outcome = 'cancelled'; Folder = 'closed' },
            [pscustomobject]@{ TaskId = 'WORK-983'; Outcome = 'superseded'; Folder = 'closed' }
        )) {
            New-EngineeringTaskClaim -Project $script:project -TaskId $case.TaskId -Title $case.Outcome -Branch ("fix/" + $case.TaskId.ToLowerInvariant()) -Worktree ("C:\Worktrees\" + $case.TaskId.ToLowerInvariant()) | Out-Null
            $closed = Close-EngineeringTask -Project $script:project -TaskId $case.TaskId -Outcome $case.Outcome -Reason 'Terminal decision recorded.' -CompletedAt ([DateTimeOffset]'2026-08-14T10:00:00+05:00')
            $expectedPath = Join-Path $script:project.VaultPath (Join-Path $case.Folder (Join-Path '2026' ($case.TaskId + '.md')))
            $closed.Path | Should Be $expectedPath
            Test-Path -LiteralPath $expectedPath | Should Be $true
            Test-Path -LiteralPath (Join-Path $script:project.VaultPath (Join-Path 'active' ($case.TaskId + '.md'))) | Should Be $false
            $closedAgain = Close-EngineeringTask -Project $script:project -TaskId $case.TaskId -Outcome $case.Outcome -Reason 'ignored on idempotent retry' -CompletedAt ([DateTimeOffset]'2027-01-01T00:00:00Z')
            $closedAgain.Content | Should Be $closed.Content
        }
        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-984' -Title 'Reason target' -Branch 'fix/work-984' -Worktree 'C:\Worktrees\work-984' | Out-Null
        { Close-EngineeringTask -Project $script:project -TaskId 'WORK-984' -Outcome completed -Reason '' } | Should Throw
    }

    It 'restores the exact active preimage when the same-volume destination move fails' {
        $claimed = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-990' -Title 'Rollback target' -Branch 'fix/work-990' -Worktree 'C:\Worktrees\work-990'
        $preimage = [System.IO.File]::ReadAllBytes($claimed.Path)
        & (Get-Module EngineeringMemory) { $script:EngineeringTaskMoveFailureInjector = { throw 'simulated destination move failure' } }

        $thrown = $null
        try {
            Close-EngineeringTask -Project $script:project -TaskId 'WORK-990' -Outcome completed -Reason 'Close after verification.' | Out-Null
        } catch {
            $thrown = $_.Exception.Message
        }
        $thrown | Should Match 'simulated destination move failure'

        Test-Path -LiteralPath $claimed.Path | Should Be $true
        [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($claimed.Path)) | Should Be ([Convert]::ToBase64String($preimage))
        @(Get-ChildItem -LiteralPath (Join-Path $script:project.VaultPath 'completed') -Filter 'WORK-990.md' -File -Recurse).Count | Should Be 0
    }

    It 'repairs a terminal record stranded in active before the next mutation' {
        $claimed = New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-995' -Title 'Interrupted move' -Branch 'fix/work-995' -Worktree 'C:\Worktrees\work-995'
        $metadata = $claimed.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $metadata.status = 'completed'
        $metadata.completedAt = '2026-08-14T10:00:00+05:00'
        $metadata.updatedAt = $metadata.completedAt
        $terminalContent = Set-RecordsMetadataContent -Content $claimed.Content -Metadata $metadata
        [System.IO.File]::WriteAllText($claimed.Path, $terminalContent, (New-Object System.Text.UTF8Encoding($false)))

        New-EngineeringTaskClaim -Project $script:project -TaskId 'WORK-996' -Title 'Next mutation' -Branch 'fix/work-996' -Worktree 'C:\Worktrees\work-996' | Out-Null

        $destination = Join-Path $script:project.VaultPath 'completed\2026\WORK-995.md'
        Test-Path -LiteralPath $claimed.Path | Should Be $false
        Test-Path -LiteralPath $destination | Should Be $true
        (Read-RecordsPrivate -Path $destination -Project $script:project).Metadata.status | Should Be 'completed'
    }

    It 'preflights all interrupted repairs before moving any record' {
        $valid = New-EngineeringTaskClaim -Project $script:project -TaskId 'AAA-100' -Title 'Valid stranded record' -Branch 'fix/aaa-100' -Worktree 'C:\Worktrees\aaa-100'
        $malformed = New-EngineeringTaskClaim -Project $script:project -TaskId 'ZZZ-100' -Title 'Malformed stranded record' -Branch 'fix/zzz-100' -Worktree 'C:\Worktrees\zzz-100'
        $validMetadata = $valid.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $validMetadata.status = 'completed'
        $validMetadata.completedAt = '2026-08-14T10:00:00+05:00'
        $validMetadata.updatedAt = $validMetadata.completedAt
        [System.IO.File]::WriteAllText($valid.Path, (Set-RecordsMetadataContent -Content $valid.Content -Metadata $validMetadata), (New-Object System.Text.UTF8Encoding($false)))
        $malformedMetadata = $malformed.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
        $malformedMetadata.status = 'completed'
        $malformedMetadata.updatedAt = '2026-08-14T10:01:00+05:00'
        [System.IO.File]::WriteAllText($malformed.Path, (Set-RecordsMetadataContent -Content $malformed.Content -Metadata $malformedMetadata), (New-Object System.Text.UTF8Encoding($false)))
        $before = Get-RecordsTreeSnapshot -Root $script:project.VaultPath

        { New-EngineeringTaskClaim -Project $script:project -TaskId 'NEXT-100' -Title 'Trigger repair' -Branch 'fix/next-100' -Worktree 'C:\Worktrees\next-100' } | Should Throw

        (Get-RecordsTreeSnapshot -Root $script:project.VaultPath) -join "`n" | Should Be ($before -join "`n")
        Test-Path -LiteralPath $valid.Path | Should Be $true
        Test-Path -LiteralPath (Join-Path $script:project.VaultPath 'completed\2026\AAA-100.md') | Should Be $false
    }

    It 'rolls back earlier interrupted repairs when a later move fails' {
        $first = New-EngineeringTaskClaim -Project $script:project -TaskId 'AAA-200' -Title 'First stranded record' -Branch 'fix/aaa-200' -Worktree 'C:\Worktrees\aaa-200'
        $second = New-EngineeringTaskClaim -Project $script:project -TaskId 'BBB-200' -Title 'Second stranded record' -Branch 'fix/bbb-200' -Worktree 'C:\Worktrees\bbb-200'
        foreach ($record in @($first, $second)) {
            $metadata = $record.Metadata | ConvertTo-Json -Depth 10 | ConvertFrom-Json
            $metadata.status = 'completed'
            $metadata.completedAt = '2026-08-14T10:00:00+05:00'
            $metadata.updatedAt = $metadata.completedAt
            [System.IO.File]::WriteAllText($record.Path, (Set-RecordsMetadataContent -Content $record.Content -Metadata $metadata), (New-Object System.Text.UTF8Encoding($false)))
        }
        $before = Get-RecordsTreeSnapshot -Root $script:project.VaultPath
        & (Get-Module EngineeringMemory) {
            $script:EngineeringRepairMoveAttempt = 0
            $script:EngineeringRepairMoveFailureInjector = {
                $script:EngineeringRepairMoveAttempt++
                if ($script:EngineeringRepairMoveAttempt -eq 2) { throw 'simulated second repair move failure' }
            }
        }

        $thrown = $null
        try {
            New-EngineeringTaskClaim -Project $script:project -TaskId 'NEXT-200' -Title 'Trigger repair rollback' -Branch 'fix/next-200' -Worktree 'C:\Worktrees\next-200' | Out-Null
        } catch {
            $thrown = $_.Exception.Message
        }

        $thrown | Should Match 'simulated second repair move failure'
        (Get-RecordsTreeSnapshot -Root $script:project.VaultPath) -join "`n" | Should Be ($before -join "`n")
        Test-Path -LiteralPath $first.Path | Should Be $true
        Test-Path -LiteralPath $second.Path | Should Be $true
    }
}
