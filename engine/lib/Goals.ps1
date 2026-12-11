Set-StrictMode -Version 2.0

# Per-project goals: a hand-written goals.json beside project.json. Agents read it; only the owner edits it.

function Get-EngineeringGoalsPath {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)
    return Join-Path ([string]$Project.VaultPath) 'goals.json'
}

function Get-EngineeringGoalsField {
    param([Parameter(Mandatory = $true)] $Object, [Parameter(Mandatory = $true)][string] $Name)
    if ($null -ne $Object -and $Object.PSObject.Properties.Name -contains $Name) { return $Object.$Name }
    return $null
}

function ConvertTo-EngineeringGoalsDateText {
    # ConvertFrom-Json turns date-like strings into DateTime; take them back to yyyy-MM-dd. Returns $null when not a date.
    param([AllowNull()] $Value)
    if ($Value -is [datetime]) { return $Value.ToString('yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture) }
    if ($Value -isnot [string]) { return $null }
    $parsed = [datetime]::MinValue
    if ([datetime]::TryParseExact($Value, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$parsed)) { return $Value }
    return $null
}

function Test-EngineeringGoalsData {
    # Returns an array of error strings; empty means valid.
    param([AllowNull()] $Data)

    $errors = New-Object 'System.Collections.Generic.List[string]'
    if ($null -eq $Data -or $Data -isnot [pscustomobject]) { return @('the file is not a JSON object') }
    if ([string](Get-EngineeringGoalsField $Data 'schemaVersion') -ne '1') { $errors.Add('schemaVersion must be 1') }
    $reviewed = Get-EngineeringGoalsField $Data 'reviewedOn'
    if ($null -ne $reviewed -and $null -eq (ConvertTo-EngineeringGoalsDateText $reviewed)) { $errors.Add('reviewedOn must be null or a yyyy-MM-dd date') }

    $ids = New-Object 'System.Collections.Generic.HashSet[string]'
    $active = 0
    foreach ($goal in @(Get-EngineeringGoalsField $Data 'goals')) {
        if ($null -eq $goal) { continue }
        $id = [string](Get-EngineeringGoalsField $goal 'id')
        if ($id -notmatch '^G[0-9]+$') { $errors.Add("goal id '$id' must look like G1"); continue }
        if (-not $ids.Add($id)) { $errors.Add("goal id $id is used twice") }
        foreach ($field in @('outcome', 'why')) {
            if ([string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $goal $field))) { $errors.Add("$id needs $field") }
        }
        $by = Get-EngineeringGoalsField $goal 'by'
        if ($null -ne $by -and $null -eq (ConvertTo-EngineeringGoalsDateText $by)) { $errors.Add("$id by must be a yyyy-MM-dd date") }
        $rough = Get-EngineeringGoalsField $goal 'rough'
        if ($null -ne $rough -and $rough -isnot [bool]) { $errors.Add("$id rough must be true or false") }
        if ($rough -eq $true -and [string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $goal 'window'))) { $errors.Add("$id needs a window when rough is true") }
        $status = [string](Get-EngineeringGoalsField $goal 'status')
        if ($status -notin @('active', 'paused', 'done')) { $errors.Add("$id status must be active, paused or done") }
        elseif ($status -eq 'active') { $active++ }
    }
    if ($active -gt 3) { $errors.Add("at most 3 goals can be active, found $active") }

    foreach ($item in @(Get-EngineeringGoalsField $Data 'parked')) {
        if ($null -ne $item -and [string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $item 'item'))) { $errors.Add('a parked entry needs item') }
    }
    foreach ($item in @(Get-EngineeringGoalsField $Data 'watch')) {
        if ($null -eq $item) { continue }
        if ([string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $item 'item'))) { $errors.Add('a watch entry needs item') }
        $by = Get-EngineeringGoalsField $item 'by'
        if ($null -ne $by -and $null -eq (ConvertTo-EngineeringGoalsDateText $by)) { $errors.Add('a watch entry by must be a yyyy-MM-dd date') }
    }
    return $errors.ToArray()
}

function Read-EngineeringGoals {
    # Missing file: Exists=$false. Bad JSON or failed validation: Valid=$false with Error.
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $path = Get-EngineeringGoalsPath -Project $Project
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return [pscustomobject]@{ Exists = $false; Valid = $false; Error = $null; Data = $null; Path = $path } }
    $data = $null
    try { $data = [IO.File]::ReadAllText($path) | ConvertFrom-Json -ErrorAction Stop }
    catch { return [pscustomobject]@{ Exists = $true; Valid = $false; Error = 'the file is not valid JSON'; Data = $null; Path = $path } }
    $errors = @(Test-EngineeringGoalsData -Data $data)
    if ($errors.Count -gt 0) { return [pscustomobject]@{ Exists = $true; Valid = $false; Error = ($errors -join '; '); Data = $null; Path = $path } }
    return [pscustomobject]@{ Exists = $true; Valid = $true; Error = $null; Data = $data; Path = $path }
}

function Format-EngineeringGoalsBlock {
    param(
        [Parameter(Mandatory = $true)] $Data,
        [Parameter(Mandatory = $true)][string] $DisplayName,
        [datetime] $Today = (Get-Date).Date
    )

    $culture = [Globalization.CultureInfo]::InvariantCulture
    $today = $Today.Date
    $reviewedText = ConvertTo-EngineeringGoalsDateText (Get-EngineeringGoalsField $Data 'reviewedOn')
    $header = if ($null -eq $reviewedText) { "Goals for $DisplayName (draft, not reviewed by the owner, treat as hints):" }
    else {
        $age = [int]($today - [datetime]::ParseExact($reviewedText, 'yyyy-MM-dd', $culture)).TotalDays
        if ($age -gt 14) { "Goals for $DisplayName (last reviewed $reviewedText, $age days ago, treat as hints):" } else { "Goals for $DisplayName (reviewed $reviewedText):" }
    }
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add($header)
    $paused = New-Object 'System.Collections.Generic.List[string]'
    foreach ($goal in @(Get-EngineeringGoalsField $Data 'goals')) {
        if ($null -eq $goal) { continue }
        $status = [string]$goal.status
        if ($status -eq 'done') { continue }
        if ($status -eq 'paused') { $paused.Add(([string]$goal.id + ' ' + [string]$goal.outcome)); continue }
        $by = ConvertTo-EngineeringGoalsDateText (Get-EngineeringGoalsField $goal 'by')
        $window = [string](Get-EngineeringGoalsField $goal 'window')
        $when = 'no date'
        if ($null -ne $by) {
            $when = "by $by"
            if ($true -eq (Get-EngineeringGoalsField $goal 'rough')) { $when += " (rough: $window)" }
            if ([datetime]::ParseExact($by, 'yyyy-MM-dd', $culture) -lt $today) { $when += ', overdue' }
        } elseif (-not [string]::IsNullOrWhiteSpace($window)) {
            $when = "rough: $window"
        }
        $lines.Add("- $([string]$goal.id), ${when}: $([string]$goal.outcome). Why: $([string]$goal.why)")
    }
    if ($paused.Count -gt 0) { $lines.Add('Paused: ' + ($paused -join '; ')) }
    $parked = @(Get-EngineeringGoalsField $Data 'parked' | Where-Object { $null -ne $_ } | ForEach-Object {
        $note = [string](Get-EngineeringGoalsField $_ 'note')
        if ([string]::IsNullOrWhiteSpace($note)) { [string]$_.item } else { "$([string]$_.item) ($note)" }
    })
    if ($parked.Count -gt 0) { $lines.Add('Parked, do not start or raise: ' + ($parked -join '; ')) }
    $watch = @(Get-EngineeringGoalsField $Data 'watch' | Where-Object { $null -ne $_ } | ForEach-Object {
        $text = [string]$_.item
        $extras = New-Object 'System.Collections.Generic.List[string]'
        $by = ConvertTo-EngineeringGoalsDateText (Get-EngineeringGoalsField $_ 'by')
        if ($null -ne $by) {
            $text += " by $by"
            if ($true -eq (Get-EngineeringGoalsField $_ 'rough')) { $extras.Add('rough') }
            if ([datetime]::ParseExact($by, 'yyyy-MM-dd', $culture) -lt $today) { $text += ', overdue' }
        }
        $note = [string](Get-EngineeringGoalsField $_ 'note')
        if (-not [string]::IsNullOrWhiteSpace($note)) { $extras.Add($note) }
        if ($extras.Count -gt 0) { $text += ' (' + ($extras -join '; ') + ')' }
        $text
    })
    if ($watch.Count -gt 0) { $lines.Add('Watch: ' + ($watch -join '; ')) }
    $lines.Add('A direct ask from the owner beats these goals. Goals set defaults, never refusals.')
    return ($lines.ToArray() -join "`n")
}

function Get-EngineeringGoalsText {
    # The text for the CLI: the block, an "invalid" line, or $null when there is no file. Never throws.
    param([Parameter(Mandatory = $true)][pscustomobject] $Project, [datetime] $Today = (Get-Date).Date)

    try {
        $read = Read-EngineeringGoals -Project $Project
        if (-not $read.Exists) { return $null }
        $name = [string]$Project.RegistryEntry.displayName
        if (-not $read.Valid) { return [pscustomobject]@{ Text = "Goals file for $name is invalid: $($read.Error). Ask the owner to fix it."; Invalid = $true } }
        return [pscustomobject]@{ Text = (Format-EngineeringGoalsBlock -Data $read.Data -DisplayName $name -Today $Today); Invalid = $false }
    } catch {
        return [pscustomobject]@{ Text = "Goals file for $([string]$Project.RegistryEntry.displayName) is invalid: $($_.Exception.Message). Ask the owner to fix it."; Invalid = $true }
    }
}

function Set-EngineeringGoalsReviewed {
    param([Parameter(Mandatory = $true)][pscustomobject] $Project, [datetime] $Today = (Get-Date).Date)

    $lockPath = Get-EngineeringProjectTaskLockPath -Project $Project
    return Invoke-WithEngineeringLock -LockPath $lockPath -TimeoutSeconds ([int]$Project.Settings.lockTimeoutSeconds) -Action {
        $read = Read-EngineeringGoals -Project $Project
        if (-not $read.Exists) { throw 'goals.json was not found for this project.' }
        if (-not $read.Valid) { throw "goals.json is invalid: $($read.Error)." }
        $stamp = $Today.ToString('yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
        $text = [IO.File]::ReadAllText($read.Path)
        # Replace the value in place so the owner's formatting stays.
        $pattern = '("reviewedOn"\s*:\s*)(null|"[^"]*")'
        if (-not [regex]::IsMatch($text, $pattern)) { throw 'goals.json has no reviewedOn field to update.' }
        $updated = ([regex]::new($pattern)).Replace($text, [Text.RegularExpressions.MatchEvaluator]{ param($m) $m.Groups[1].Value + '"' + $stamp + '"' }, 1)
        Write-EngineeringTextAtomic -Path $read.Path -Content $updated
        return $stamp
    }
}
