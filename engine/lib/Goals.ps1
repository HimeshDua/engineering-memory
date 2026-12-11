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
    # Returns the value when it is exactly a yyyy-MM-dd string, else $null. The JSON is parsed with dates kept as
    # strings, so a timestamp is rejected instead of shifting to another day.
    param([AllowNull()] $Value)
    if ($Value -isnot [string]) { return $null }
    $parsed = [datetime]::MinValue
    if ([datetime]::TryParseExact($Value, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$parsed)) { return $Value }
    return $null
}

function Test-EngineeringGoalsText {
    # Text fields become progress entries and context lines, so they must be one line with no record marker text.
    param([AllowNull()] $Value)
    if ($null -eq $Value) { return $true }
    if ($Value -isnot [string]) { return $false }
    return -not ($Value.Contains("`r") -or $Value.Contains("`n") -or $Value -match 'engineering-memory:')
}

function ConvertFrom-EngineeringGoalsJson {
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string] $Text)
    if (-not $Text.TrimStart().StartsWith('{', [StringComparison]::Ordinal)) { throw 'the file must hold one JSON object' }
    if ((Get-Command ConvertFrom-Json).Parameters.ContainsKey('DateKind')) { return ($Text | ConvertFrom-Json -DateKind String -ErrorAction Stop) }
    return ($Text | ConvertFrom-Json -ErrorAction Stop)
}

function Test-EngineeringGoalsData {
    # Returns an array of error strings; empty means valid.
    param([AllowNull()] $Data)

    $errors = New-Object 'System.Collections.Generic.List[string]'
    if ($null -eq $Data -or $Data -isnot [pscustomobject]) { return @('the file is not a JSON object') }
    # The field getter unwraps one-item lists, so check the raw values: only goals, parked and watch may be lists.
    $objects = @($Data) + @(@($Data.PSObject.Properties | Where-Object { $_.Name -in @('goals', 'parked', 'watch') } | ForEach-Object { @($_.Value) }) | Where-Object { $null -ne $_ })
    foreach ($object in $objects) {
        if ($object -isnot [pscustomobject]) { $errors.Add('every goal, parked and watch entry must be a JSON object'); continue }
        foreach ($property in $object.PSObject.Properties) {
            if ([object]::ReferenceEquals($object, $Data) -and $property.Name -in @('goals', 'parked', 'watch')) {
                if ($null -ne $property.Value -and $property.Value -isnot [array]) { $errors.Add("$($property.Name) must be a list") }
                continue
            }
            if ($property.Value -is [array]) { $errors.Add("$($property.Name) must be a single value, not a list") }
        }
    }
    if ([string](Get-EngineeringGoalsField $Data 'schemaVersion') -ne '1') { $errors.Add('schemaVersion must be 1') }
    $reviewed = Get-EngineeringGoalsField $Data 'reviewedOn'
    if ($null -ne $reviewed -and $null -eq (ConvertTo-EngineeringGoalsDateText $reviewed)) { $errors.Add('reviewedOn must be null or a yyyy-MM-dd date') }

    $ids = New-Object 'System.Collections.Generic.HashSet[string]'
    $active = 0
    foreach ($goal in @(Get-EngineeringGoalsField $Data 'goals')) {
        if ($null -eq $goal) { continue }
        $id = [string](Get-EngineeringGoalsField $goal 'id')
        if ($id -cnotmatch '\AG[0-9]+\z') { $errors.Add("goal id '$id' must look like G1"); continue }
        if (-not $ids.Add($id)) { $errors.Add("goal id $id is used twice") }
        foreach ($field in @('outcome', 'why')) {
            if ([string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $goal $field))) { $errors.Add("$id needs $field") }
        }
        foreach ($field in @('outcome', 'why', 'window')) {
            if (-not (Test-EngineeringGoalsText (Get-EngineeringGoalsField $goal $field))) { $errors.Add("$id $field must be one line of text") }
        }
        $by = Get-EngineeringGoalsField $goal 'by'
        if ($null -ne $by -and $null -eq (ConvertTo-EngineeringGoalsDateText $by)) { $errors.Add("$id by must be a yyyy-MM-dd date") }
        $rough = Get-EngineeringGoalsField $goal 'rough'
        if ($null -ne $rough -and $rough -isnot [bool]) { $errors.Add("$id rough must be true or false") }
        if ($rough -eq $true -and [string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $goal 'window'))) { $errors.Add("$id needs a window when rough is true") }
        $status = [string](Get-EngineeringGoalsField $goal 'status')
        if ($status -cnotin @('active', 'paused', 'done')) { $errors.Add("$id status must be active, paused or done") }
        elseif ($status -eq 'active') { $active++ }
    }
    if ($active -gt 5) { $errors.Add("at most 5 goals can be active, found $active") }

    foreach ($item in @(Get-EngineeringGoalsField $Data 'parked')) {
        if ($null -eq $item) { continue }
        if ([string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $item 'item'))) { $errors.Add('a parked entry needs item') }
        foreach ($field in @('item', 'note')) { if (-not (Test-EngineeringGoalsText (Get-EngineeringGoalsField $item $field))) { $errors.Add("a parked $field must be one line of text") } }
    }
    foreach ($item in @(Get-EngineeringGoalsField $Data 'watch')) {
        if ($null -eq $item) { continue }
        if ([string]::IsNullOrWhiteSpace([string](Get-EngineeringGoalsField $item 'item'))) { $errors.Add('a watch entry needs item') }
        $by = Get-EngineeringGoalsField $item 'by'
        if ($null -ne $by -and $null -eq (ConvertTo-EngineeringGoalsDateText $by)) { $errors.Add('a watch entry by must be a yyyy-MM-dd date') }
        $rough = Get-EngineeringGoalsField $item 'rough'
        if ($null -ne $rough -and $rough -isnot [bool]) { $errors.Add('a watch entry rough must be true or false') }
        foreach ($field in @('item', 'note')) { if (-not (Test-EngineeringGoalsText (Get-EngineeringGoalsField $item $field))) { $errors.Add("a watch $field must be one line of text") } }
    }
    return $errors.ToArray()
}

function Read-EngineeringGoals {
    # Missing file: Exists=$false. Bad JSON or failed validation: Valid=$false with Error.
    param([Parameter(Mandatory = $true)][pscustomobject] $Project)

    $path = Get-EngineeringGoalsPath -Project $Project
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return [pscustomobject]@{ Exists = $false; Valid = $false; Error = $null; Data = $null; Path = $path } }
    $data = $null
    $text = [IO.File]::ReadAllText($path)
    try { $data = ConvertFrom-EngineeringGoalsJson -Text $text }
    catch { return [pscustomobject]@{ Exists = $true; Valid = $false; Error = 'the file is not one valid JSON object'; Data = $null; Path = $path; Text = $text } }
    $errors = @(Test-EngineeringGoalsData -Data $data)
    if ($errors.Count -gt 0) { return [pscustomobject]@{ Exists = $true; Valid = $false; Error = ($errors -join '; '); Data = $null; Path = $path; Text = $text } }
    return [pscustomobject]@{ Exists = $true; Valid = $true; Error = $null; Data = $data; Path = $path; Text = $text }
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
        $text = [string]$read.Text
        # Replace the value in place so the owner's formatting stays, then prove the top-level field is the one
        # that changed (a nested "reviewedOn" must not be stamped by mistake).
        $pattern = '("reviewedOn"\s*:\s*)(null|"[^"]*")'
        if ([regex]::Matches($text, $pattern).Count -ne 1) { throw 'goals.json must have exactly one reviewedOn field, at the top level.' }
        $updated = ([regex]::new($pattern)).Replace($text, [Text.RegularExpressions.MatchEvaluator]{ param($m) $m.Groups[1].Value + '"' + $stamp + '"' }, 1)
        $check = ConvertFrom-EngineeringGoalsJson -Text $updated
        $before = ConvertFrom-EngineeringGoalsJson -Text $text
        if ([string](Get-EngineeringGoalsField $check 'reviewedOn') -cne $stamp) { throw 'goals.json must have exactly one reviewedOn field, at the top level.' }
        $before.reviewedOn = $null; $check.reviewedOn = $null
        if (($before | ConvertTo-Json -Depth 20 -Compress) -cne ($check | ConvertTo-Json -Depth 20 -Compress)) { throw 'goals.json must have exactly one reviewedOn field, at the top level.' }
        Write-EngineeringTextAtomic -Path $read.Path -Content $updated
        return $stamp
    }
}

function Resolve-EngineeringGoalsProject {
    # Read-only project lookup for the goals verb, which session hooks run in every repository. It never
    # initializes the store, takes no lock, and needs no branch (a detached worktree still gets its goals).
    # Returns $null for an uninitialized store, an ignored or unregistered repository, or any git failure.
    param([Parameter(Mandatory = $true)][string] $MemoryRoot, [Parameter(Mandatory = $true)][string] $RepositoryPath, [scriptblock] $CommandInvoker = $null)

    $registryPath = Join-Path (Join-Path $MemoryRoot 'config') 'registry.json'
    if (-not (Test-Path -LiteralPath $registryPath -PathType Leaf)) { return $null }
    $registry = [IO.File]::ReadAllText($registryPath) | ConvertFrom-Json -ErrorAction Stop
    $remoteName = 'origin'
    $settingsPath = Join-Path (Join-Path $MemoryRoot 'config') 'settings.json'
    if (Test-Path -LiteralPath $settingsPath -PathType Leaf) {
        $settings = [IO.File]::ReadAllText($settingsPath) | ConvertFrom-Json -ErrorAction Stop
        $configured = [string](Get-EngineeringGoalsField $settings 'defaultRemote')
        if (-not [string]::IsNullOrWhiteSpace($configured)) { $remoteName = $configured }
    }
    $absolutePath = Get-EngineeringCanonicalPath -Path $RepositoryPath
    try {
        $top = Invoke-EngineeringGitCommand -Arguments @('rev-parse', '--show-toplevel') -WorkingDirectory $absolutePath -CommandInvoker $CommandInvoker
    } catch { return $null }
    $repositoryRoot = ConvertTo-EngineeringGitAbsolutePath -Path ([string]$top.StdOut).Trim() -BasePath $absolutePath
    $repositoryKey = $null
    $remote = $null
    try { $remote = Invoke-EngineeringGitCommand -Arguments @('remote', 'get-url', $remoteName) -WorkingDirectory $absolutePath -CommandInvoker $CommandInvoker } catch { $remote = $null }
    if ($null -ne $remote) {
        # The normal lookup rejects a remote it cannot turn into a key, so this does too.
        try { $repositoryKey = ConvertTo-EngineeringRepositoryKey -RemoteUrl ([string]$remote.StdOut).Trim() } catch { return $null }
    }

    $ignored = @(@(Get-EngineeringGoalsField $registry 'ignoredRepositories') | Where-Object { $null -ne $_ -and ([string]$_ -ieq [string]$repositoryKey -or [string]$_ -ieq [string]$repositoryRoot) })
    if ($ignored.Count -gt 0) { return $null }
    $active = @(@(Get-EngineeringGoalsField $registry 'projects') | Where-Object { $null -ne $_ -and [string]$_.status -ieq 'active' })
    $matches = @(if ($null -ne $repositoryKey) {
        @($active | Where-Object { [string]$_.repositoryKey -ieq [string]$repositoryKey })
    } else {
        @($active | Where-Object { @(@(Get-EngineeringGoalsField $_ 'localAliases') | Where-Object { [string]$_ -ieq [string]$repositoryRoot }).Count -gt 0 })
    })
    if ($matches.Count -ne 1) { return $null }
    $project = $matches[0]
    return [pscustomobject]@{ VaultPath = Join-Path $MemoryRoot ([string]$project.vaultRelativePath); RegistryEntry = $project; CompanyId = [string]$project.companyId; ProjectId = [string]$project.projectId }
}
