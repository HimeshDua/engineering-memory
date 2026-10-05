$engineRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$modulePath = Join-Path $engineRoot 'EngineeringMemory.psm1'
$corePath = Join-Path $engineRoot 'lib\Core.ps1'

function Invoke-CoreCapturingError {
    param([scriptblock] $Action)
    try { & $Action | Out-Null; return $null } catch { return $_.Exception }
}

Describe 'Engineering memory foundation' {
    BeforeAll {
        Import-Module $modulePath -Force
        . $corePath
    }

    It 'uses an explicit root before environment or profile defaults' {
        Get-EngineeringMemoryRoot -OverrideRoot 'C:\memory-test' | Should Be 'C:\memory-test'
    }

    It 'creates stable lower-case slugs' {
        ConvertTo-EngineeringSlug -Value 'Future Company Platform' | Should Be 'future-company-platform'
    }

    It 'rejects a slug with no letters or numbers' {
        { ConvertTo-EngineeringSlug -Value '---' } | Should Throw
    }

    It 'atomically replaces UTF-8 text without a byte-order mark' {
        $root = Join-Path $env:TEMP ('engineering-core-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        try {
            $path = Join-Path $root 'value.md'
            Write-EngineeringTextAtomic -Path $path -Content 'first'
            Write-EngineeringTextAtomic -Path $path -Content 'second'
            [System.IO.File]::ReadAllText($path) | Should Be 'second'
            ([System.IO.File]::ReadAllBytes($path)[0]) | Should Not Be 239
        } finally {
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'executes an action under one exclusive lock' {
        $root = Join-Path $env:TEMP ('engineering-lock-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        try {
            $result = Invoke-WithEngineeringLock -LockPath (Join-Path $root 'write.lock') -TimeoutSeconds 1 -Action { 'locked' }
            $result | Should Be 'locked'
        } finally {
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'times out without running the action when another writer owns the lock' {
        $root = Join-Path $env:TEMP ('engineering-lock-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        $lockPath = Join-Path $root 'write.lock'
        $owner = [System.IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
        try {
            $state = [pscustomobject]@{ Entered = $false }
            { Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds 1 -Action { $state.Entered = $true } } | Should Throw
            $state.Entered | Should Be $false
        } finally {
            $owner.Dispose()
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'captures native stdout, stderr, and exit code without throwing' {
        $result = Invoke-EngineeringNativeCommand -File 'cmd.exe' -Arguments @('/c', 'echo out& echo err 1>&2& exit 3') -WorkingDirectory $env:TEMP
        $result.ExitCode | Should Be 3
        $result.StdOut | Should Match 'out'
        $result.StdErr | Should Match 'err'
    }
}

Describe 'Engineering maintenance marker publication' {
    BeforeAll { . $corePath }

    It 'removes only its partially created maintenance marker after injected write flush and close failures' {
        foreach ($point in @('write', 'flush', 'close')) {
            $root = Join-Path $env:TEMP ('engineering-core-maintenance-' + [guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Path (Join-Path $root 'state') -Force | Out-Null
            $expectedPoint = $point
            $script:EngineeringMaintenanceMarkerFailureInjector = { param($actualPoint) if ($actualPoint -eq $expectedPoint) { throw "injected $actualPoint failure" } }.GetNewClosure()
            try {
                $error = Invoke-CoreCapturingError { New-EngineeringMaintenanceMarker -MemoryRoot $root }
                $error | Should Not BeNullOrEmpty
                $error.Data['ExitCategory'] | Should Be 5
                $error.Message | Should Match ("injected {0} failure" -f $point)
                (Test-Path -LiteralPath (Join-Path $root 'state\maintenance.json')) | Should Be $false
            } finally {
                $script:EngineeringMaintenanceMarkerFailureInjector = $null
                Remove-Item -LiteralPath $root -Recurse -Force
            }
        }
    }

    It 'leaves an existing maintenance collision byte-identical' {
        $root = Join-Path $env:TEMP ('engineering-core-maintenance-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path (Join-Path $root 'state') -Force | Out-Null
        $markerPath = Join-Path $root 'state\maintenance.json'
        $foreign = (New-Object Text.UTF8Encoding($false)).GetBytes('{"schemaVersion":1,"ownerId":"foreign-owner","operation":"migration","createdAt":"2026-08-17T10:00:00Z"}')
        [IO.File]::WriteAllBytes($markerPath, $foreign)
        try {
            $error = Invoke-CoreCapturingError { New-EngineeringMaintenanceMarker -MemoryRoot $root }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            [Convert]::ToBase64String([IO.File]::ReadAllBytes($markerPath)) | Should Be ([Convert]::ToBase64String($foreign))
        } finally { Remove-Item -LiteralPath $root -Recurse -Force }
    }

    It 'removes its owned marker when disposal closes the stream before reporting failure' {
        $root = Join-Path $env:TEMP ('engineering-core-maintenance-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path (Join-Path $root 'state') -Force | Out-Null
        $markerPath = Join-Path $root 'state\maintenance.json'
        $script:EngineeringMaintenanceMarkerFailureInjector = {
            param($point)
            if ($point -ne 'close') { return }
            $createdStream = (Get-Variable -Name stream -Scope 1).Value
            $createdStream.Dispose()
            throw 'injected disposal failure after close'
        }
        try {
            $error = Invoke-CoreCapturingError { New-EngineeringMaintenanceMarker -MemoryRoot $root }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Match 'injected disposal failure after close'
            $error.Message | Should Not Match 'compensation also failed'
            (Test-Path -LiteralPath $markerPath) | Should Be $false
        } finally {
            $script:EngineeringMaintenanceMarkerFailureInjector = $null
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }

    It 'preserves the marker publication failure when owned-marker compensation also fails' {
        $root = Join-Path $env:TEMP ('engineering-core-maintenance-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path (Join-Path $root 'state') -Force | Out-Null
        $script:EngineeringMaintenanceMarkerFailureInjector = {
            param($point)
            if ($point -eq 'close') { throw 'injected close failure' }
            if ($point -eq 'cleanup') { throw 'injected marker cleanup failure' }
        }
        try {
            $error = Invoke-CoreCapturingError { New-EngineeringMaintenanceMarker -MemoryRoot $root }
            $error | Should Not BeNullOrEmpty
            $error.Data['ExitCategory'] | Should Be 5
            $error.Message | Should Match 'injected close failure'
            $error.Message | Should Match 'injected marker cleanup failure'
            (Test-Path -LiteralPath (Join-Path $root 'state\maintenance.json') -PathType Leaf) | Should Be $true
        } finally {
            $script:EngineeringMaintenanceMarkerFailureInjector = $null
            Remove-Item -LiteralPath $root -Recurse -Force
        }
    }
}
