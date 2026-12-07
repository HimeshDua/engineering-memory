Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$script:EngineeringRegistryMirrorFailureInjector = $null

function Get-EngineeringRegistryPaths {
    param([AllowNull()][AllowEmptyString()][string] $MemoryRoot = $null)

    $root = Get-EngineeringMemoryRoot -OverrideRoot $MemoryRoot
    return [pscustomobject]@{
        Root = $root
        Settings = Join-EngineeringPath $root 'config\settings.json'
        Registry = Join-EngineeringPath $root 'config\registry.json'
        RegistryLock = Join-EngineeringPath $root 'state\registry.lock'
    }
}

function Get-EngineeringDefaultSettingsJson {
    return @'
{
  "schemaVersion": 1,
  "defaultRemote": "origin",
  "lockTimeoutSeconds": 10,
  "queryRemoteHeadsBeforeCheck": true,
  "personalLearningRequiresApproval": true,
  "activeStatuses": ["in_progress", "change_open", "closed_unmerged"],
  "terminalStatuses": ["completed", "cancelled", "superseded"],
  "supportedProviders": ["github", "local"]
}
'@
}

function Get-EngineeringDefaultRegistryJson {
    return @'
{
  "schemaVersion": 1,
  "companies": [],
  "projects": [],
  "ignoredRepositories": []
}
'@
}

function Read-EngineeringJsonFile {
    param(
        [Parameter(Mandatory = $true)][string] $Path,
        [Parameter(Mandatory = $true)][string] $Description
    )

    try {
        $value = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
    } catch {
        throw "Engineering-memory $Description JSON is invalid: $($_.Exception.Message)"
    }
    if ($null -eq $value) {
        throw "Engineering-memory $Description JSON is invalid: the document is empty."
    }
    return $value
}

function Test-EngineeringSettings {
    param([Parameter(Mandatory = $true)][pscustomobject] $Settings)

    $errors = New-Object System.Collections.Generic.List[string]
    foreach ($property in @('schemaVersion', 'defaultRemote', 'lockTimeoutSeconds', 'supportedProviders')) {
        if ($Settings.PSObject.Properties.Name -notcontains $property) {
            $errors.Add("Settings is missing '$property'.")
        }
    }
    if ($Settings.PSObject.Properties.Name -contains 'schemaVersion' -and [int]$Settings.schemaVersion -ne 1) {
        $errors.Add('Settings schemaVersion must be 1.')
    }
    if ($Settings.PSObject.Properties.Name -contains 'defaultRemote' -and [string]::IsNullOrWhiteSpace([string]$Settings.defaultRemote)) {
        $errors.Add('Settings defaultRemote is required.')
    }
    if ($Settings.PSObject.Properties.Name -contains 'lockTimeoutSeconds' -and [int]$Settings.lockTimeoutSeconds -lt 1) {
        $errors.Add('Settings lockTimeoutSeconds must be positive.')
    }
    if ($Settings.PSObject.Properties.Name -contains 'supportedProviders') {
        $providers = @($Settings.supportedProviders | Where-Object { $null -ne $_ })
        if ($providers.Count -eq 0 -or @($providers | Where-Object { [string]::IsNullOrWhiteSpace([string]$_) }).Count -gt 0) {
            $errors.Add('Settings supportedProviders must be a nonempty string array.')
        }
    }
    return @($errors)
}

function Get-EngineeringCanonicalPath {
    param([Parameter(Mandatory = $true)][string] $Path)
    $canonical = [System.IO.Path]::GetFullPath((ConvertTo-EngineeringPlatformPath -Path $Path)).TrimEnd([char[]]@('\', '/'))
    if ([string]::IsNullOrEmpty($canonical)) { return '/' }
    return $canonical
}

function ConvertTo-EngineeringIgnoredRepositoryIdentity {
    param([Parameter(Mandatory = $true)][string] $Identity)

    $value = ConvertTo-EngineeringPlatformPath -Path $Identity.Trim()
    if ([string]::IsNullOrWhiteSpace($value)) {
        throw 'Ignored repository identity is required.'
    }
    if ([System.IO.Path]::IsPathRooted($value)) {
        return Get-EngineeringCanonicalPath -Path $value
    }
    if ($value -notmatch '^[a-z0-9][a-z0-9.-]*/[a-z0-9._/-]+$') {
        throw "Ignored repository identity must be a normalized repository key or absolute path: '$Identity'."
    }
    return $value.ToLowerInvariant()
}

function Test-EngineeringRegistry {
    param(
        [Parameter(Mandatory = $true)][pscustomobject] $Registry,
        [Parameter(Mandatory = $true)][pscustomobject] $Settings
    )

    $errors = New-Object System.Collections.Generic.List[string]
    foreach ($property in @('schemaVersion', 'companies', 'projects', 'ignoredRepositories')) {
        if ($Registry.PSObject.Properties.Name -notcontains $property) {
            $errors.Add("Registry is missing '$property'.")
        }
    }
    if ($Registry.PSObject.Properties.Name -contains 'schemaVersion' -and [int]$Registry.schemaVersion -ne 1) {
        $errors.Add('Registry schemaVersion must be 1.')
    }
    $companies = if ($Registry.PSObject.Properties.Name -contains 'companies') { @($Registry.companies | Where-Object { $null -ne $_ }) } else { @() }
    $projects = if ($Registry.PSObject.Properties.Name -contains 'projects') { @($Registry.projects | Where-Object { $null -ne $_ }) } else { @() }
    $ignored = if ($Registry.PSObject.Properties.Name -contains 'ignoredRepositories') { @($Registry.ignoredRepositories | Where-Object { $null -ne $_ }) } else { @() }
    $companyIds = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($company in $companies) {
        if ($company.PSObject.Properties.Name -notcontains 'companyId') {
            $errors.Add('Company entry is missing companyId.')
            continue
        }
        $companyId = [string]$company.companyId
        try {
            if ((ConvertTo-EngineeringSlug -Value $companyId) -ne $companyId) { $errors.Add("Company '$companyId' is not a normalized slug.") }
        } catch { $errors.Add("Company '$companyId' has an invalid slug.") }
        if (-not $companyIds.Add($companyId)) { $errors.Add("Company '$companyId' is duplicated.") }
    }
    $activeRepositoryKeys = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($project in $projects) {
        $projectCompanyId = if ($project.PSObject.Properties.Name -contains 'companyId') { [string]$project.companyId } else { '' }
        $projectId = if ($project.PSObject.Properties.Name -contains 'projectId') { [string]$project.projectId } else { '' }
        $provider = if ($project.PSObject.Properties.Name -contains 'provider') { [string]$project.provider } else { '' }
        $repositoryKey = if ($project.PSObject.Properties.Name -contains 'repositoryKey') { [string]$project.repositoryKey } else { '' }
        $status = if ($project.PSObject.Properties.Name -contains 'status') { [string]$project.status } else { '' }
        foreach ($property in @('companyId', 'projectId', 'provider', 'repositoryKey', 'vaultRelativePath')) {
            if ($project.PSObject.Properties.Name -notcontains $property -or [string]::IsNullOrWhiteSpace([string]$project.$property)) {
                $errors.Add("Project entry is missing $property.")
            }
        }
        foreach ($slugProperty in @('companyId', 'projectId')) {
            if ($project.PSObject.Properties.Name -contains $slugProperty) {
                $slug = [string]$project.$slugProperty
                try { if ((ConvertTo-EngineeringSlug -Value $slug) -ne $slug) { $errors.Add("Project $slugProperty '$slug' is not a normalized slug.") } } catch { $errors.Add("Project $slugProperty '$slug' is invalid.") }
            }
        }
        if ($projectCompanyId -ne '' -and -not $companyIds.Contains($projectCompanyId)) {
            $errors.Add("Project '$projectId' references a nonexistent company.")
        }
        if ($provider -ne '' -and @($Settings.supportedProviders | Where-Object { [string]$_ -ieq $provider }).Count -eq 0) {
            $errors.Add("Project '$projectId' has an unsupported provider.")
        }
        if ($status -ieq 'active' -and -not [string]::IsNullOrWhiteSpace($repositoryKey)) {
            if (-not $activeRepositoryKeys.Add($repositoryKey.ToLowerInvariant())) { $errors.Add("Active repository key '$repositoryKey' is duplicated.") }
        }
    }
    $activeLocalAliases = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($project in $projects) {
        $projectId = if ($project.PSObject.Properties.Name -contains 'projectId') { [string]$project.projectId } else { '<unknown>' }
        if ($project.PSObject.Properties.Name -notcontains 'localAliases') { $errors.Add("Project '$projectId' is missing localAliases."); continue }
        $aliasesValue = $project.localAliases
        if ($aliasesValue -is [string] -or $aliasesValue -isnot [System.Collections.IEnumerable]) { $errors.Add("Project '$projectId' localAliases must be an array."); continue }
        if ([string]$project.status -ine 'active') { continue }
        foreach ($alias in @($aliasesValue | Where-Object { $null -ne $_ })) {
            try {
                $canonicalAlias = Get-EngineeringCanonicalPath -Path ([string]$alias)
                if (-not $activeLocalAliases.Add($canonicalAlias)) { $errors.Add("Active local alias '$canonicalAlias' is duplicated.") }
            } catch { $errors.Add("Project '$projectId' contains an invalid local alias.") }
        }
    }
    $ignoredIdentities = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($identity in $ignored) {
        try {
            $normalized = ConvertTo-EngineeringIgnoredRepositoryIdentity -Identity ([string]$identity)
            if ($normalized -cne [string]$identity) { $errors.Add("Ignored repository '$identity' is not normalized.") }
            if (-not $ignoredIdentities.Add($normalized)) { $errors.Add("Ignored repository '$identity' is duplicated.") }
            if ($activeRepositoryKeys.Contains($normalized) -or $activeLocalAliases.Contains($normalized)) { $errors.Add("Ignored repository '$identity' conflicts with an active repository identity.") }
        } catch { $errors.Add($_.Exception.Message) }
    }
    return @($errors)
}

function Assert-EngineeringRegistryIsValid {
    param([pscustomobject] $Registry, [pscustomobject] $Settings)
    $errors = @(Test-EngineeringRegistry -Registry $Registry -Settings $Settings)
    if ($errors.Count -gt 0) { throw "Engineering-memory registry validation failed: $($errors -join ' ')" }
}

function Initialize-EngineeringMemory {
    [CmdletBinding()]
    param([string] $MemoryRoot = $null)

    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    foreach ($directory in @($paths.Root, (Join-EngineeringPath $paths.Root 'engine'), (Join-EngineeringPath $paths.Root 'config'), (Join-EngineeringPath $paths.Root 'state'), (Join-EngineeringPath $paths.Root 'companies'), (Join-EngineeringPath $paths.Root 'personal\reusable-learnings'), (Join-EngineeringPath $paths.Root 'backups'), (Join-EngineeringPath $paths.Root 'exports'), (Join-EngineeringPath $paths.Root 'plans'), (Join-EngineeringPath $paths.Root 'designs'))) {
        if (-not (Test-Path -LiteralPath $directory -PathType Container)) { New-Item -ItemType Directory -Path $directory -Force | Out-Null }
    }
    if (-not (Test-Path -LiteralPath $paths.Settings -PathType Leaf)) { Write-EngineeringTextAtomic -Path $paths.Settings -Content (Get-EngineeringDefaultSettingsJson) }
    if (-not (Test-Path -LiteralPath $paths.Registry -PathType Leaf)) { Write-EngineeringTextAtomic -Path $paths.Registry -Content (Get-EngineeringDefaultRegistryJson) }
    if (-not (Test-Path -LiteralPath $paths.RegistryLock -PathType Leaf)) { New-Item -ItemType File -Path $paths.RegistryLock -Force | Out-Null }

    $settings = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'
    $settingsErrors = @(Test-EngineeringSettings -Settings $settings)
    if ($settingsErrors.Count -gt 0) { throw "Engineering-memory settings validation failed: $($settingsErrors -join ' ')" }
    $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
    Assert-EngineeringRegistryIsValid -Registry $registry -Settings $settings

    $warnings = @()
    $gitIgnorePath = Join-Path $paths.Root '.gitignore'
    $requiredIgnoreLines = @('state/', 'backups/', 'exports/')
    $existingIgnore = if (Test-Path -LiteralPath $gitIgnorePath -PathType Leaf) { Get-Content -LiteralPath $gitIgnorePath -Raw } else { '' }
    $missingIgnoreLines = @($requiredIgnoreLines | Where-Object { $existingIgnore -notmatch "(?m)^$([regex]::Escape($_))\s*$" })
    if ($missingIgnoreLines.Count -gt 0) {
        $separator = if ([string]::IsNullOrWhiteSpace($existingIgnore)) { '' } elseif ($existingIgnore.EndsWith("`n")) { '' } else { "`r`n" }
        Write-EngineeringTextAtomic -Path $gitIgnorePath -Content ($existingIgnore + $separator + (($missingIgnoreLines -join "`r`n") + "`r`n"))
    }
    if (-not (Test-Path -LiteralPath (Join-Path $paths.Root '.git'))) {
        try {
            $gitResult = Invoke-EngineeringNativeCommand -File 'git' -Arguments @('init') -WorkingDirectory $paths.Root
            if ([int]$gitResult.ExitCode -ne 0) { throw "git init exited $($gitResult.ExitCode): $([string]$gitResult.StdErr)" }
        } catch {
            $warnings += 'vault-versioning-unavailable'
        }
    }
    return [pscustomobject]@{ MemoryRoot = $paths.Root; Settings = $settings; Registry = $registry; Warnings = @($warnings) }
}

function Get-EngineeringMemorySettings {
    [CmdletBinding()]
    param([string] $MemoryRoot = $null)
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    Initialize-EngineeringMemory -MemoryRoot $paths.Root | Out-Null
    $settings = Read-EngineeringJsonFile -Path $paths.Settings -Description 'settings'
    $errors = @(Test-EngineeringSettings -Settings $settings)
    if ($errors.Count -gt 0) { throw "Engineering-memory settings validation failed: $($errors -join ' ')" }
    return $settings
}

function Get-EngineeringMemoryRegistry {
    [CmdletBinding()]
    param([string] $MemoryRoot = $null)
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
    Assert-EngineeringRegistryIsValid -Registry $registry -Settings $settings
    return $registry
}

function Invoke-WithEngineeringRegistryMutation {
    param(
        [Parameter(Mandatory = $true)][string] $MemoryRoot,
        [Parameter(Mandatory = $true)][scriptblock] $Mutation
    )

    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    return Invoke-WithEngineeringLock -LockPath $paths.RegistryLock -TimeoutSeconds ([int]$settings.lockTimeoutSeconds) -Action {
        Assert-EngineeringMaintenanceAvailableUnlocked -MemoryRoot $paths.Root
        $before = Get-Content -LiteralPath $paths.Registry -Raw
        $registry = Read-EngineeringJsonFile -Path $paths.Registry -Description 'registry'
        Assert-EngineeringRegistryIsValid -Registry $registry -Settings $settings
        $mutationResult = & $Mutation $registry
        if ($null -eq $mutationResult -or $mutationResult.PSObject.Properties.Name -notcontains 'Registry') { throw 'Registry mutation did not return a registry.' }
        Assert-EngineeringRegistryIsValid -Registry $mutationResult.Registry -Settings $settings
        Write-EngineeringTextAtomic -Path $paths.Registry -Content ($mutationResult.Registry | ConvertTo-Json -Depth 8)
        try {
            foreach ($mirror in @($mutationResult.Mirrors | Where-Object { $null -ne $_ })) { Invoke-EngineeringRegistryMirror -Mirror $mirror }
        } catch {
            Write-EngineeringTextAtomic -Path $paths.Registry -Content $before
            throw
        }
        return $mutationResult.Result
    }
}

function Invoke-EngineeringRegistryMirror {
    param([Parameter(Mandatory = $true)][pscustomobject] $Mirror)

    $mirrorParent = Split-Path -Parent $Mirror.Path
    $mirrorLeaf = Split-Path -Leaf $Mirror.Path
    $stagingPath = Join-Path $mirrorParent ('.' + $mirrorLeaf + '.' + [guid]::NewGuid().ToString('N') + '.staging')
    try {
        switch ([string]$Mirror.Kind) {
            'company' {
                New-Item -ItemType Directory -Path (Join-Path $stagingPath 'projects') -Force | Out-Null
                Write-EngineeringTextAtomic -Path (Join-Path $stagingPath 'company.json') -Content ($Mirror.Entry | ConvertTo-Json -Depth 4)
                break
            }
            'project' {
                foreach ($directory in @('active', 'completed', 'closed', 'learning-proposals', 'state')) { New-Item -ItemType Directory -Path (Join-Path $stagingPath $directory) -Force | Out-Null }
                Write-EngineeringTextAtomic -Path (Join-Path $stagingPath 'project.json') -Content ($Mirror.Entry | ConvertTo-Json -Depth 5)
                Invoke-EngineeringRegistryMirrorFailurePoint -Point 'after-project-json' -Mirror $Mirror
                Write-EngineeringTextAtomic -Path (Join-Path $stagingPath 'active-work.md') -Content ("# Active work: $($Mirror.Entry.displayName)`r`n`r`nNo active tasks.`r`n")
                break
            }
            default { throw "Unknown registry mirror kind '$($Mirror.Kind)'." }
        }
        Invoke-EngineeringRegistryMirrorFailurePoint -Point 'before-publish' -Mirror $Mirror
        if (Test-Path -LiteralPath $Mirror.Path) { throw "Registry mirror target already exists: $($Mirror.Path)" }
        [System.IO.Directory]::Move($stagingPath, $Mirror.Path)
    } finally {
        if (Test-Path -LiteralPath $stagingPath) { Remove-Item -LiteralPath $stagingPath -Recurse -Force }
    }
}

function Invoke-EngineeringRegistryMirrorFailurePoint {
    param(
        [Parameter(Mandatory = $true)][string] $Point,
        [Parameter(Mandatory = $true)][pscustomobject] $Mirror
    )

    if ($null -ne $script:EngineeringRegistryMirrorFailureInjector) {
        & $script:EngineeringRegistryMirrorFailureInjector $Point $Mirror
    }
}

function Register-EngineeringCompany {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $CompanyId,
        [Parameter(Mandatory = $true)][string] $DisplayName,
        [string] $MemoryRoot = $null
    )

    if ([string]::IsNullOrWhiteSpace($DisplayName)) { throw 'Company display name is required.' }
    $companySlug = ConvertTo-EngineeringSlug -Value $CompanyId
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    Initialize-EngineeringMemory -MemoryRoot $paths.Root | Out-Null
    return Invoke-WithEngineeringRegistryMutation -MemoryRoot $paths.Root -Mutation {
        param($registry)
        if (@($registry.companies | Where-Object { [string]$_.companyId -ieq $companySlug }).Count -gt 0) { throw "Company '$companySlug' is already registered." }
        $timestamp = Get-EngineeringTimestamp
        $entry = [pscustomobject]@{ companyId = $companySlug; displayName = $DisplayName.Trim(); status = 'active'; createdAt = $timestamp; updatedAt = $timestamp }
        $registry.companies = @($registry.companies) + $entry
        $companyPath = Join-Path $paths.Root (Join-Path 'companies' $companySlug)
        [pscustomobject]@{
            Registry = $registry
            Result = $entry
            Mirrors = @([pscustomobject]@{ Kind = 'company'; Path = $companyPath; Entry = $entry })
        }
    }
}

function Register-EngineeringProject {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $CompanyId,
        [Parameter(Mandatory = $true)][string] $ProjectId,
        [Parameter(Mandatory = $true)][string] $DisplayName,
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [Parameter(Mandatory = $true)][string] $Provider,
        [string] $RemoteName = 'origin',
        [string] $TaskIdPattern = $null,
        [string] $MemoryRoot = $null,
        [scriptblock] $CommandInvoker = $null
    )

    if ([string]::IsNullOrWhiteSpace($DisplayName)) { throw 'Project display name is required.' }
    if ([string]::IsNullOrWhiteSpace($RemoteName)) { throw 'RemoteName is required.' }
    $companySlug = ConvertTo-EngineeringSlug -Value $CompanyId
    $projectSlug = ConvertTo-EngineeringSlug -Value $ProjectId
    $normalizedPattern = $null
    if ($PSBoundParameters.ContainsKey('TaskIdPattern')) {
        $normalizedPattern = $TaskIdPattern.Trim()
        if ([string]::IsNullOrWhiteSpace($normalizedPattern)) { throw 'TaskIdPattern cannot be blank.' }
        try { [void][regex]::new($normalizedPattern) } catch { throw "TaskIdPattern is invalid: $($_.Exception.Message)" }
    }
    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    if (@($settings.supportedProviders | Where-Object { [string]$_ -ieq $Provider }).Count -eq 0) { throw "Provider '$Provider' is not supported." }
    $context = Get-GitRepositoryContext -RepositoryPath $RepositoryPath -RemoteName $RemoteName -CommandInvoker $CommandInvoker
    return Invoke-WithEngineeringRegistryMutation -MemoryRoot $paths.Root -Mutation {
        param($registry)
        $company = @($registry.companies | Where-Object { [string]$_.companyId -ieq $companySlug -and [string]$_.status -ieq 'active' }) | Select-Object -First 1
        if ($null -eq $company) { throw "Active company '$companySlug' is required before registering a project." }
        if (@($registry.projects | Where-Object { [string]$_.companyId -ieq $companySlug -and [string]$_.projectId -ieq $projectSlug }).Count -gt 0) { throw "Project '$companySlug/$projectSlug' is already registered." }
        if (@($registry.projects | Where-Object { [string]$_.status -ieq 'active' -and [string]$_.repositoryKey -ieq $context.RepositoryKey }).Count -gt 0) { throw "Active repository '$($context.RepositoryKey)' is already registered." }
        $timestamp = Get-EngineeringTimestamp
        $relativePath = ('companies/{0}/projects/{1}' -f $companySlug, $projectSlug)
        $entry = [pscustomobject]@{
            companyId = $companySlug; projectId = $projectSlug; displayName = $DisplayName.Trim(); status = 'active'; provider = $Provider.ToLowerInvariant(); remoteName = $RemoteName.Trim(); repositoryKey = $context.RepositoryKey; localAliases = @($context.RepositoryRoot); taskIdPattern = $normalizedPattern; vaultRelativePath = $relativePath; createdAt = $timestamp; updatedAt = $timestamp
        }
        $registry.projects = @($registry.projects) + $entry
        $projectPath = Join-Path $paths.Root $relativePath
        [pscustomobject]@{
            Registry = $registry
            Result = $entry
            Mirrors = @([pscustomobject]@{ Kind = 'project'; Path = $projectPath; Entry = $entry })
        }
    }
}

function New-EngineeringProjectResolutionException {
    param([Parameter(Mandatory = $true)][string] $Reason)
    $exception = New-Object System.InvalidOperationException("Project resolution failed: $Reason")
    $exception.Data['ExitCategory'] = 6
    $exception.Data['Reason'] = $Reason
    return $exception
}

function Get-EngineeringRepositoryResolutionContext {
    param([string] $RepositoryPath, [pscustomobject] $Settings, [scriptblock] $CommandInvoker)
    $absolutePath = Get-EngineeringCanonicalPath -Path $RepositoryPath

    $repositoryRootResult = Invoke-EngineeringGitCommand -Arguments @('rev-parse', '--show-toplevel') -WorkingDirectory $absolutePath -CommandInvoker $CommandInvoker
    $repositoryRoot = ConvertTo-EngineeringGitAbsolutePath -Path ([string]$repositoryRootResult.StdOut).Trim() -BasePath $absolutePath
    try {
        $remoteResult = Invoke-EngineeringGitCommand -Arguments @('remote', 'get-url', [string]$Settings.defaultRemote) -WorkingDirectory $absolutePath -CommandInvoker $CommandInvoker
    } catch {
        return [pscustomobject]@{ Context = [pscustomobject]@{ RepositoryRoot = $repositoryRoot; RepositoryKey = $null; RemoteName = [string]$Settings.defaultRemote; DiscoveryError = $_.Exception.Message }; RemoteAvailable = $false; AbsolutePath = $absolutePath }
    }
    [void](ConvertTo-EngineeringRepositoryKey -RemoteUrl ([string]$remoteResult.StdOut).Trim())
    $context = Get-GitRepositoryContext -RepositoryPath $absolutePath -RemoteName ([string]$Settings.defaultRemote) -CommandInvoker $CommandInvoker
    return [pscustomobject]@{ Context = $context; RemoteAvailable = $true; AbsolutePath = $absolutePath }
}

function Resolve-EngineeringProject {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [string] $MemoryRoot = $null,
        [scriptblock] $CommandInvoker = $null
    )

    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    $registry = Get-EngineeringMemoryRegistry -MemoryRoot $paths.Root
    $discovery = Get-EngineeringRepositoryResolutionContext -RepositoryPath $RepositoryPath -Settings $settings -CommandInvoker $CommandInvoker
    $ignored = @($registry.ignoredRepositories | Where-Object { [string]$_ -ieq [string]$discovery.Context.RepositoryKey -or [string]$_ -ieq [string]$discovery.Context.RepositoryRoot })
    if ($ignored.Count -gt 0) { throw (New-EngineeringProjectResolutionException -Reason 'ignored') }
    $activeProjects = @($registry.projects | Where-Object { [string]$_.status -ieq 'active' })
    $matches = @(if ($discovery.RemoteAvailable) {
        @($activeProjects | Where-Object { [string]$_.repositoryKey -ieq [string]$discovery.Context.RepositoryKey })
    } else {
        @($activeProjects | Where-Object { @($_.localAliases | Where-Object { [string]$_ -ieq [string]$discovery.Context.RepositoryRoot }).Count -gt 0 })
    })
    if ($matches.Count -eq 0) { throw (New-EngineeringProjectResolutionException -Reason 'unregistered') }
    if ($matches.Count -gt 1) { throw (New-EngineeringProjectResolutionException -Reason 'ambiguous') }
    $project = $matches[0]
    $company = @($registry.companies | Where-Object { [string]$_.companyId -ieq [string]$project.companyId }) | Select-Object -First 1
    return [pscustomobject]@{ Company = $company; Project = $project; MemoryRoot = $paths.Root; VaultPath = Join-Path $paths.Root ([string]$project.vaultRelativePath); Settings = $settings; RegistryEntry = $project; GitContext = $discovery.Context }
}

function Add-EngineeringIgnoredRepository {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $RepositoryPath,
        [string] $MemoryRoot = $null,
        [scriptblock] $CommandInvoker = $null
    )

    $paths = Get-EngineeringRegistryPaths -MemoryRoot $MemoryRoot
    $settings = Get-EngineeringMemorySettings -MemoryRoot $paths.Root
    $discovery = Get-EngineeringRepositoryResolutionContext -RepositoryPath $RepositoryPath -Settings $settings -CommandInvoker $CommandInvoker
    $identity = if ($discovery.RemoteAvailable) { [string]$discovery.Context.RepositoryKey } else { [string]$discovery.Context.RepositoryRoot }
    $identity = ConvertTo-EngineeringIgnoredRepositoryIdentity -Identity $identity
    return Invoke-WithEngineeringRegistryMutation -MemoryRoot $paths.Root -Mutation {
        param($registry)
        $activeProjects = @($registry.projects | Where-Object { [string]$_.status -ieq 'active' })
        $activeMatch = @(if ($discovery.RemoteAvailable) {
            @($activeProjects | Where-Object { [string]$_.repositoryKey -ieq $identity })
        } else {
            @($activeProjects | Where-Object { @($_.localAliases | Where-Object { [string]$_ -ieq $identity }).Count -gt 0 })
        })
        if ($activeMatch.Count -gt 0) { throw "Repository '$identity' is already registered as an active project." }
        $existing = @($registry.ignoredRepositories | Where-Object { [string]$_ -ieq $identity }) | Select-Object -First 1
        if ($null -eq $existing) { $registry.ignoredRepositories = @($registry.ignoredRepositories) + $identity }
        [pscustomobject]@{ Registry = $registry; Result = [pscustomobject]@{ Identity = if ($null -eq $existing) { $identity } else { [string]$existing } }; Mirrors = @() }
    }
}
