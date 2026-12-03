$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'

function New-LearningsTestRoot {
    $root = Join-Path $env:TEMP ('engineering-learnings-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root | Out-Null
    # Initialization only needs the marker; tests must never invoke real Git.
    New-Item -ItemType Directory -Path (Join-Path $root '.git') | Out-Null
    return $root
}

function New-LearningsGitInvoker {
    param([string] $RepositoryRoot, [string] $RemoteUrl)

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
            default { throw "Unexpected command: $File $command" }
        }
    }.GetNewClosure()
}

function New-LearningsTestProject {
    param(
        [string] $MemoryRoot,
        [string] $CompanyId,
        [string] $CompanyName,
        [string] $ProjectId,
        [string] $ProjectName,
        [string] $RepositoryRoot,
        [string] $RemoteUrl
    )

    Register-EngineeringCompany -CompanyId $CompanyId -DisplayName $CompanyName -MemoryRoot $MemoryRoot | Out-Null
    $invoker = New-LearningsGitInvoker -RepositoryRoot $RepositoryRoot -RemoteUrl $RemoteUrl
    Register-EngineeringProject -CompanyId $CompanyId -ProjectId $ProjectId -DisplayName $ProjectName -RepositoryPath $RepositoryRoot -Provider github -MemoryRoot $MemoryRoot -CommandInvoker $invoker | Out-Null
    return Resolve-EngineeringProject -RepositoryPath $RepositoryRoot -MemoryRoot $MemoryRoot -CommandInvoker $invoker
}

function ConvertFrom-LearningsMetadata {
    param([string] $Content, [string] $Kind)

    $start = "<!-- engineering-memory:$Kind`:start"
    $end = "engineering-memory:$Kind`:end -->"
    $startIndex = $Content.IndexOf($start, [System.StringComparison]::Ordinal)
    $endIndex = $Content.IndexOf($end, [System.StringComparison]::Ordinal)
    if ($startIndex -lt 0 -or $endIndex -le $startIndex) { throw "Missing $Kind metadata markers." }
    $jsonStart = $startIndex + $start.Length
    return ($Content.Substring($jsonStart, $endIndex - $jsonStart).Trim() | ConvertFrom-Json)
}

function Invoke-LearningsCapturingError {
    param([scriptblock] $Action)
    try { & $Action | Out-Null; return $null } catch { return $_.Exception }
}

Describe 'Engineering reusable learnings' {
    BeforeEach {
        Remove-Module EngineeringMemory -Force -ErrorAction SilentlyContinue
        Import-Module $modulePath -Force
        $script:root = New-LearningsTestRoot
        Initialize-EngineeringMemory -MemoryRoot $script:root | Out-Null
        $script:projectA = New-LearningsTestProject -MemoryRoot $script:root -CompanyId 'acme-co' -CompanyName 'Acme Medical' -ProjectId 'patient-app' -ProjectName 'Patient Application' -RepositoryRoot 'C:\Clones\AcmePatient' -RemoteUrl 'git@github.test:acme/patient-app.git'
        $script:taskA = New-EngineeringTaskClaim -Project $script:projectA -TaskId 'ACME-123' -Title 'Generic task' -Branch 'fix/acme-123' -Worktree 'C:\Worktrees\Acme123'
        $script:projectB = New-LearningsTestProject -MemoryRoot $script:root -CompanyId 'other-co' -CompanyName 'Other Incorporated' -ProjectId 'billing-app' -ProjectName 'Billing Application' -RepositoryRoot 'C:\Clones\OtherBilling' -RemoteUrl 'git@github.test:other/billing-app.git'
        $script:taskB = New-EngineeringTaskClaim -Project $script:projectB -TaskId 'OTHER-456' -Title 'Other task' -Branch 'fix/other-456' -Worktree 'C:\Worktrees\Other456'
    }

    AfterEach {
        Remove-Module EngineeringMemory -Force -ErrorAction SilentlyContinue
        if (Test-Path -LiteralPath $script:root) { Remove-Item -LiteralPath $script:root -Recurse -Force }
    }

    It 'creates a pending proposal only inside the resolved source project' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Prefer explicit boundaries' -Principle 'Keep authorization at the data boundary.' -WhyItGeneralizes 'The rule applies to systems with protected data.'

        $proposal.Path | Should Match ([regex]::Escape((Join-Path $script:projectA.VaultPath 'learning-proposals')))
        (Test-Path -LiteralPath $proposal.Path -PathType Leaf) | Should Be $true
        @(Get-ChildItem -LiteralPath (Join-Path $script:projectB.VaultPath 'learning-proposals') -File -ErrorAction SilentlyContinue).Count | Should Be 0
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 0
        $metadata = ConvertFrom-LearningsMetadata -Content ([IO.File]::ReadAllText($proposal.Path)) -Kind 'learning-proposal'
        $metadata.companyId | Should Be 'acme-co'
        $metadata.projectId | Should Be 'patient-app'
        $metadata.sourceTaskId | Should Be 'ACME-123'
        $metadata.status | Should Be 'pending'
    }

    It 'requires an existing source task and nonblank proposal text' {
        (Invoke-LearningsCapturingError { New-EngineeringLearningProposal -Project $script:projectA -TaskId 'MISSING-999' -Title 'Title' -Principle 'Principle' -WhyItGeneralizes 'Reason' }) | Should Not BeNullOrEmpty
        (Invoke-LearningsCapturingError { New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title ' ' -Principle 'Principle' -WhyItGeneralizes 'Reason' }) | Should Not BeNullOrEmpty
        (Invoke-LearningsCapturingError { New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Title' -Principle ' ' -WhyItGeneralizes 'Reason' }) | Should Not BeNullOrEmpty
        (Invoke-LearningsCapturingError { New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Title' -Principle 'Principle' -WhyItGeneralizes ' ' }) | Should Not BeNullOrEmpty
    }

    It 'returns approval-required category 7 and writes no personal file when approval is false' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Prefer explicit boundaries' -Principle 'Keep authorization at the data boundary.' -WhyItGeneralizes 'The rule applies broadly.'
        $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$false -WhenToApply 'When data is protected.' -TradeOffs 'Adds a small amount of validation.' -MemoryRoot $script:root }

        $error | Should Not BeNullOrEmpty
        $error.Data['ExitCategory'] | Should Be 7
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 0
        (ConvertFrom-LearningsMetadata -Content ([IO.File]::ReadAllText($proposal.Path)) -Kind 'learning-proposal').status | Should Be 'pending'
    }

    It 'rejects source literals and conservative secret or traceability patterns' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Prefer explicit boundaries' -Principle 'Keep authorization at the data boundary.' -WhyItGeneralizes 'The rule applies broadly.'
        $blocked = @(
            'acme-co', 'Acme Medical', 'patient-app', 'Patient Application',
            'github.test/acme/patient-app', 'C:\Clones\AcmePatient', 'ACME-123',
            'fix/acme-123', 'C:\Worktrees\Acme123', 'SDEV-42',
            'https://example.test/pull/1', 'http://example.test', 'C:\Private\file.txt',
            '/Users/person/source', '/home/person/source', '/var/private/data', '/srv/product', '/opt/tool',
            ('```text' + "`nprivate`n" + '```'), 'person@example.test', 'token=abc', 'secret: abc',
            'password = abc', 'api_key: abc', 'api-key=abc', 'engineering-memory:metadata:start'
        )
        foreach ($value in $blocked) {
            $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply $value -TradeOffs 'Requires deliberate validation.' -MemoryRoot $script:root }
            $error | Should Not BeNullOrEmpty
        }
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 0
    }

    It 'rejects source identifiers embedded in the portable title or principle' {
        $titleProposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Acme Medical boundary' -Principle 'Use a generic invariant.' -WhyItGeneralizes 'It applies broadly.'
        (Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $titleProposal.Metadata.proposalId -Approved:$true -WhenToApply 'When a boundary matters.' -TradeOffs 'Requires deliberate validation.' -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
        $principleProposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Keep ACME-123 authorization central.' -WhyItGeneralizes 'It applies broadly.'
        (Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $principleProposal.Metadata.proposalId -Approved:$true -WhenToApply 'When a boundary matters.' -TradeOffs 'Requires deliberate validation.' -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
    }

    It 'creates one sanitized personal learning with portable-only metadata' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Place checks at authoritative boundaries' -Principle 'Enforce invariants where protected state is read or changed.' -WhyItGeneralizes 'The principle applies across service architectures.'
        $learning = Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'Apply when callers can influence access to protected state.' -TradeOffs 'Central checks can require carefully designed internal interfaces.' -MemoryRoot $script:root

        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 1
        (Test-Path -LiteralPath $learning.Path -PathType Leaf) | Should Be $true
        $content = [IO.File]::ReadAllText($learning.Path)
        $metadata = ConvertFrom-LearningsMetadata -Content $content -Kind 'reusable-learning'
        @($metadata.PSObject.Properties.Name) -join ',' | Should Be 'schemaVersion,learningId,title,createdAt,updatedAt'
        foreach ($secret in @('acme-co', 'Acme Medical', 'patient-app', 'Patient Application', 'github.test/acme/patient-app', 'ACME-123', 'C:\Clones\AcmePatient', 'fix/acme-123', 'C:\Worktrees\Acme123')) {
            $content.IndexOf($secret, [System.StringComparison]::OrdinalIgnoreCase) | Should Be -1
        }
        $localMetadata = ConvertFrom-LearningsMetadata -Content ([IO.File]::ReadAllText($proposal.Path)) -Kind 'learning-proposal'
        $localMetadata.status | Should Be 'approved'
        $localMetadata.learningId | Should Be $metadata.learningId
    }

    It 'passes the health check header rule for a learning the engine writes with CRLF lines' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Header check line endings' -Principle 'Compare a header without its line ending.' -WhyItGeneralizes 'Files written on Windows end lines with CRLF.'
        $learning = Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When a check reads a file line by line.' -TradeOffs 'A looser match also accepts a stray carriage return.' -MemoryRoot $script:root
        [IO.File]::ReadAllText($learning.Path).Contains("`r`n") | Should Be $true
        $health = Test-EngineeringMemoryHealth -MemoryRoot $script:root
        @($health.Errors | Where-Object { $_ -match 'header does not match' }).Count | Should Be 0
    }

    It 'requires nonblank approval applicability and trade-offs' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        (Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply ' ' -TradeOffs 'Requires care.' -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
        (Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs ' ' -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
    }

    It 'is idempotent when the same proposal is approved repeatedly' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $first = Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root
        $second = Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root

        $second.Metadata.learningId | Should Be $first.Metadata.learningId
        $second.Path | Should Be $first.Path
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 1
    }

    It 'cannot approve a proposal through a different company project' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        (Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectB -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 0
    }

    It 'rejects a personal learning directory junction without writing through it' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $personalDirectory = Join-Path $script:root 'personal\reusable-learnings'
        $safeRedirectTarget = Join-Path $script:root 'junction-target'
        New-Item -ItemType Directory -Path $safeRedirectTarget | Out-Null
        [System.IO.Directory]::Delete($personalDirectory)
        New-Item -ItemType Junction -Path $personalDirectory -Target $safeRedirectTarget | Out-Null
        try {
            $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }

            $error | Should Not BeNullOrEmpty
            @(Get-ChildItem -LiteralPath $safeRedirectTarget -File).Count | Should Be 0
        } finally {
            if (Test-Path -LiteralPath $personalDirectory) { [System.IO.Directory]::Delete($personalDirectory) }
            New-Item -ItemType Directory -Path $personalDirectory | Out-Null
        }
    }

    It 'keeps the portable learning when proposal persistence throws after its replacement commits' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        Mock -CommandName Write-EngineeringTextAtomic -ModuleName EngineeringMemory -MockWith {
            param($Path, $Content)
            [System.IO.File]::WriteAllText($Path, $Content, (New-Object System.Text.UTF8Encoding($false)))
            if ($Path -like '*learning-proposals*') { throw 'simulated post-commit cleanup failure' }
        }

        $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }

        $error | Should Not BeNullOrEmpty
        $proposalAfter = ConvertFrom-LearningsMetadata -Content ([IO.File]::ReadAllText($proposal.Path)) -Kind 'learning-proposal'
        $proposalAfter.status | Should Be 'approved'
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 1
    }

    It 'rolls back a newly created personal learning when proposal persistence fails before commit' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $before = [System.IO.File]::ReadAllBytes($proposal.Path)
        $proposalLock = [System.IO.File]::Open($proposal.Path, 'Open', 'Read', 'Read')
        try {
            $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }

            $error | Should Not BeNullOrEmpty
        } finally {
            $proposalLock.Dispose()
        }

        [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($proposal.Path)) | Should Be ([Convert]::ToBase64String($before))
        @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -File).Count | Should Be 0
    }

    It 'rejects an approved personal learning with nonportable metadata or body content' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $learning = Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root
        $content = [System.IO.File]::ReadAllText($learning.Path)
        $tampered = $content.Replace('"title":', '"companyId": "acme-co",' + "`r`n" + '"title":').Replace('Enforce invariants at authoritative boundaries.', 'Enforce Acme Medical invariant.')
        [System.IO.File]::WriteAllText($learning.Path, $tampered, (New-Object System.Text.UTF8Encoding($false)))

        (Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }) | Should Not BeNullOrEmpty
    }

    It 'retries a colliding personal learning ID without overwriting the concurrent record' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $collisionId = 'LEARN-20260817-ABCD'
        $replacementId = 'LEARN-20260817-BEEF'
        $collisionPath = Join-Path $script:root ('personal\reusable-learnings\' + $collisionId + '.md')
        $collisionContent = @"
<!-- engineering-memory:reusable-learning:start
{
  "schemaVersion": 1,
  "learningId": "$collisionId",
  "title": "Concurrent learning",
  "createdAt": "2026-08-17T10:00:00+05:00",
  "updatedAt": "2026-08-17T10:00:00+05:00"
}
engineering-memory:reusable-learning:end -->

# ${collisionId}: Concurrent learning

## Principle
Keep independent records isolated.

## When to apply
When concurrent writers share a folder.

## Trade-offs
Requires collision handling.
"@ -replace "`r?`n", "`r`n"
        [System.IO.File]::WriteAllText($collisionPath, $collisionContent, (New-Object System.Text.UTF8Encoding($false)))
        $before = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($collisionPath))
        $global:Task9LearningIdQueue = New-Object 'System.Collections.Generic.Queue[string]'
        $global:Task9LearningIdQueue.Enqueue($collisionId)
        $global:Task9LearningIdQueue.Enqueue($replacementId)
        Mock -CommandName New-EngineeringLearningIdentifier -ModuleName EngineeringMemory -MockWith {
            param($Prefix)
            if ($Prefix -eq 'LEARN') { return $global:Task9LearningIdQueue.Dequeue() }
            throw "Unexpected identifier prefix: $Prefix"
        }
        try {
            $learning = Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root

            $learning.Metadata.learningId | Should Be $replacementId
            [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($collisionPath)) | Should Be $before
            (Test-Path -LiteralPath (Join-Path $script:root ('personal\reusable-learnings\' + $replacementId + '.md')) -PathType Leaf) | Should Be $true
        } finally {
            Remove-Variable -Name Task9LearningIdQueue -Scope Global -ErrorAction SilentlyContinue
        }
    }

    It 'cleans a failed temporary portable write without publishing partial state' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $collisionId = 'LEARN-20260817-ABCD'
        $failureId = 'LEARN-20260817-BEEF'
        $collisionPath = Join-Path $script:root ('personal\reusable-learnings\' + $collisionId + '.md')
        $collisionBytes = [System.Text.Encoding]::UTF8.GetBytes('pre-existing concurrent portable learning')
        [System.IO.File]::WriteAllBytes($collisionPath, $collisionBytes)
        $beforeCollision = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($collisionPath))
        $global:Task9LearningIdQueue = New-Object 'System.Collections.Generic.Queue[string]'
        $global:Task9LearningIdQueue.Enqueue($collisionId)
        $global:Task9LearningIdQueue.Enqueue($failureId)
        Mock -CommandName New-EngineeringLearningIdentifier -ModuleName EngineeringMemory -MockWith {
            param($Prefix)
            if ($Prefix -eq 'LEARN') { return $global:Task9LearningIdQueue.Dequeue() }
            throw "Unexpected identifier prefix: $Prefix"
        }
        Mock -CommandName Write-EngineeringPersonalLearningTemporaryContent -ModuleName EngineeringMemory -MockWith {
            param($Stream, $Bytes)
            $Stream.Write($Bytes, 0, 1)
            throw 'simulated reusable-learning flush failure'
        }
        try {
            $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }

            $error | Should Not BeNullOrEmpty
            (ConvertFrom-LearningsMetadata -Content ([System.IO.File]::ReadAllText($proposal.Path)) -Kind 'learning-proposal').status | Should Be 'pending'
            [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($collisionPath)) | Should Be $beforeCollision
            (Test-Path -LiteralPath (Join-Path $script:root ('personal\reusable-learnings\' + $failureId + '.md')) -PathType Leaf) | Should Be $false
            @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -Force | Where-Object { $_.Name -like '.*.tmp' }).Count | Should Be 0
        } finally {
            Remove-Variable -Name Task9LearningIdQueue -Scope Global -ErrorAction SilentlyContinue
        }
    }

    It 'cleans an owned temporary portable file when close throws' {
        $proposal = New-EngineeringLearningProposal -Project $script:projectA -TaskId 'ACME-123' -Title 'Boundary placement' -Principle 'Enforce invariants at authoritative boundaries.' -WhyItGeneralizes 'It applies broadly.'
        $collisionId = 'LEARN-20260817-ABCD'
        $failureId = 'LEARN-20260817-CAFE'
        $collisionPath = Join-Path $script:root ('personal\reusable-learnings\' + $collisionId + '.md')
        $collisionBytes = [System.Text.Encoding]::UTF8.GetBytes('pre-existing concurrent portable learning')
        [System.IO.File]::WriteAllBytes($collisionPath, $collisionBytes)
        $beforeCollision = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($collisionPath))
        $global:Task9LearningIdQueue = New-Object 'System.Collections.Generic.Queue[string]'
        $global:Task9LearningIdQueue.Enqueue($collisionId)
        $global:Task9LearningIdQueue.Enqueue($failureId)
        Mock -CommandName New-EngineeringLearningIdentifier -ModuleName EngineeringMemory -MockWith {
            param($Prefix)
            if ($Prefix -eq 'LEARN') { return $global:Task9LearningIdQueue.Dequeue() }
            throw "Unexpected identifier prefix: $Prefix"
        }
        Mock -CommandName Close-EngineeringPersonalLearningTemporaryStream -ModuleName EngineeringMemory -MockWith {
            param($Stream)
            $Stream.Dispose()
            throw 'simulated reusable-learning close failure'
        }
        try {
            $error = Invoke-LearningsCapturingError { Approve-EngineeringLearning -Project $script:projectA -ProposalId $proposal.Metadata.proposalId -Approved:$true -WhenToApply 'When state is protected.' -TradeOffs 'Requires deliberate interface design.' -MemoryRoot $script:root }

            $error | Should Not BeNullOrEmpty
            $error.Message | Should Match 'simulated reusable-learning close failure'
            (ConvertFrom-LearningsMetadata -Content ([System.IO.File]::ReadAllText($proposal.Path)) -Kind 'learning-proposal').status | Should Be 'pending'
            [Convert]::ToBase64String([System.IO.File]::ReadAllBytes($collisionPath)) | Should Be $beforeCollision
            (Test-Path -LiteralPath (Join-Path $script:root ('personal\reusable-learnings\' + $failureId + '.md')) -PathType Leaf) | Should Be $false
            @(Get-ChildItem -LiteralPath (Join-Path $script:root 'personal\reusable-learnings') -Force | Where-Object { $_.Name -like '.*.tmp' }).Count | Should Be 0
        } finally {
            Remove-Variable -Name Task9LearningIdQueue -Scope Global -ErrorAction SilentlyContinue
        }
    }
}
