function Get-GitHubRepositoryCoordinates {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][string] $RepositoryKey)

    $segments = @($RepositoryKey -split '/')
    if ($segments.Count -ne 3 -or @($segments | Where-Object { [string]::IsNullOrWhiteSpace($_) }).Count -gt 0) {
        throw "GitHub repository key must contain exactly '<host>/<owner>/<repository>'."
    }
    return [pscustomobject]@{
        Host = $segments[0]
        Owner = $segments[1]
        Repository = $segments[2]
        RepositoryKey = $RepositoryKey
    }
}

function ConvertFrom-GitHubJsonElement {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][object] $Element)

    $valueKind = [string] $Element.ValueKind
    switch ($valueKind) {
        'Object' {
            $result = [ordered]@{}
            foreach ($property in $Element.EnumerateObject()) {
                $propertyElement = $property.Value
                $value = ConvertFrom-GitHubJsonElement -Element $propertyElement
                if ([string] $propertyElement.ValueKind -eq 'Array') {
                    $value = @($value)
                }
                $result[[string] $property.Name] = $value
            }
            return [pscustomobject] $result
        }
        'Array' {
            $items = New-Object System.Collections.Generic.List[object]
            foreach ($itemElement in $Element.EnumerateArray()) {
                $value = ConvertFrom-GitHubJsonElement -Element $itemElement
                if ([string] $itemElement.ValueKind -eq 'Array') {
                    $value = @($value)
                }
                $items.Add($value)
            }
            return ,$items.ToArray()
        }
        'String' { return $Element.GetString() }
        'Number' {
            $rawNumber = $Element.GetRawText()
            $integer = [long] 0
            if ([long]::TryParse(
                $rawNumber,
                [Globalization.NumberStyles]::Integer,
                [Globalization.CultureInfo]::InvariantCulture,
                [ref] $integer
            )) {
                return $integer
            }
            return [double]::Parse(
                $rawNumber,
                [Globalization.NumberStyles]::Float,
                [Globalization.CultureInfo]::InvariantCulture
            )
        }
        'True' { return $true }
        'False' { return $false }
        'Null' { return $null }
        default { throw "Unsupported JSON value kind '$valueKind'." }
    }
}

function ConvertFrom-GitHubJsonWithoutDateKind {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][string] $Json)

    $document = [System.Text.Json.JsonDocument]::Parse($Json)
    try {
        return ConvertFrom-GitHubJsonElement -Element $document.RootElement
    } finally {
        $document.Dispose()
    }
}

function ConvertFrom-GitHubJson {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $Json,
        [AllowNull()][object] $SupportsDateKind = $null
    )

    $dateKindAvailable = (Get-Command ConvertFrom-Json).Parameters.ContainsKey('DateKind')
    if ($null -ne $SupportsDateKind) {
        $dateKindAvailable = [bool] $SupportsDateKind
    }
    if ($dateKindAvailable) {
        return ConvertFrom-Json -InputObject $Json -DateKind String
    }
    if ($PSVersionTable.PSEdition -eq 'Core') {
        return ConvertFrom-GitHubJsonWithoutDateKind -Json $Json
    }
    return ConvertFrom-Json -InputObject $Json
}

function ConvertTo-GitHubNormalizedBody {
    [CmdletBinding()]
    param([AllowNull()][object] $Body)

    if ($null -eq $Body) {
        return ''
    }
    return ([string] $Body) -replace "`r`n|`n|`r", "`r`n"
}

function Get-GitHubNullableString {
    [CmdletBinding()]
    param([AllowNull()][object] $Value)

    if ($null -eq $Value) {
        return $null
    }
    return [string] $Value
}

function Assert-GitHubChangeFields {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][psobject] $Change,
        [Parameter(Mandatory = $true)][string[]] $RequiredFields
    )

    foreach ($field in $RequiredFields) {
        if ($null -eq $Change.PSObject.Properties[$field]) {
            throw "GitHub change is missing required field '$field'."
        }
    }
}

function ConvertTo-GitHubChangeState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $State,
        [Parameter(Mandatory = $true)][bool] $IsDraft,
        [AllowNull()][object] $MergedAt
    )

    if ($null -ne $MergedAt -and -not [string]::IsNullOrWhiteSpace([string] $MergedAt)) {
        return 'merged'
    }
    # GitHub keeps the draft flag on a closed pull request, so the closed state wins over it.
    switch ($State.ToLowerInvariant()) {
        'open' { if ($IsDraft) { return 'draft' } else { return 'open' } }
        'closed' { return 'closed' }
        'merged' { return 'merged' }
        default { throw "GitHub returned unsupported change state '$State'." }
    }
}

function ConvertFrom-GitHubRestChange {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][psobject] $Change)

    Assert-GitHubChangeFields -Change $Change -RequiredFields @(
        'number', 'html_url', 'state', 'draft', 'head', 'title', 'body',
        'updated_at', 'merged_at', 'closed_at'
    )
    if ($null -eq $Change.head -or $null -eq $Change.head.PSObject.Properties['ref']) {
        throw "GitHub change is missing required field 'head.ref'."
    }

    $id = [string] $Change.number
    $url = [string] $Change.html_url
    $rawState = [string] $Change.state
    $sourceBranch = [string] $Change.head.ref
    $title = [string] $Change.title
    $updatedAt = [string] $Change.updated_at
    if ([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($url) -or
        [string]::IsNullOrWhiteSpace($rawState) -or [string]::IsNullOrWhiteSpace($sourceBranch) -or
        [string]::IsNullOrWhiteSpace($title) -or [string]::IsNullOrWhiteSpace($updatedAt)) {
        throw 'GitHub change contains a blank required field.'
    }
    $isDraft = [bool] $Change.draft
    $mergedAt = Get-GitHubNullableString -Value $Change.merged_at
    $closedAt = Get-GitHubNullableString -Value $Change.closed_at

    return [pscustomobject][ordered]@{
        provider = 'github'
        id = $id
        url = $url
        state = ConvertTo-GitHubChangeState -State $rawState -IsDraft $isDraft -MergedAt $mergedAt
        isDraft = $isDraft
        sourceBranch = $sourceBranch
        title = $title
        body = ConvertTo-GitHubNormalizedBody -Body $Change.body
        updatedAt = $updatedAt
        mergedAt = $mergedAt
        closedAt = $closedAt
    }
}

function ConvertFrom-GitHubViewChange {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][psobject] $Change)

    Assert-GitHubChangeFields -Change $Change -RequiredFields @(
        'number', 'url', 'state', 'isDraft', 'headRefName', 'title', 'body',
        'updatedAt', 'mergedAt', 'closedAt'
    )

    $id = [string] $Change.number
    $url = [string] $Change.url
    $rawState = [string] $Change.state
    $sourceBranch = [string] $Change.headRefName
    $title = [string] $Change.title
    $updatedAt = [string] $Change.updatedAt
    if ([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($url) -or
        [string]::IsNullOrWhiteSpace($rawState) -or [string]::IsNullOrWhiteSpace($sourceBranch) -or
        [string]::IsNullOrWhiteSpace($title) -or [string]::IsNullOrWhiteSpace($updatedAt)) {
        throw 'GitHub change contains a blank required field.'
    }
    $isDraft = [bool] $Change.isDraft
    $mergedAt = Get-GitHubNullableString -Value $Change.mergedAt
    $closedAt = Get-GitHubNullableString -Value $Change.closedAt

    return [pscustomobject][ordered]@{
        provider = 'github'
        id = $id
        url = $url
        state = ConvertTo-GitHubChangeState -State $rawState -IsDraft $isDraft -MergedAt $mergedAt
        isDraft = $isDraft
        sourceBranch = $sourceBranch
        title = $title
        body = ConvertTo-GitHubNormalizedBody -Body $Change.body
        updatedAt = $updatedAt
        mergedAt = $mergedAt
        closedAt = $closedAt
    }
}

function New-GitHubAuthenticationResult {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][bool] $Success,
        [AllowNull()] $ErrorMessage
    )

    return [pscustomobject][ordered]@{ Success = $Success; Error = $ErrorMessage }
}

function Invoke-GitHubChangeLookup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $RepositoryKey,
        [Parameter(Mandatory = $true)][string] $Identifier,
        [Parameter(Mandatory = $true)][scriptblock] $CommandInvoker,
        [Parameter(Mandatory = $true)][string] $WorkingDirectory
    )

    try {
        $coordinates = Get-GitHubRepositoryCoordinates -RepositoryKey $RepositoryKey
    } catch {
        throw $_.Exception.Message
    }
    try {
        $arguments = @(
            'pr', 'view', $Identifier,
            '--repo', $coordinates.RepositoryKey,
            '--json', 'number,url,state,isDraft,headRefName,title,body,updatedAt,mergedAt,closedAt'
        )
        $commandResult = & $CommandInvoker -File 'gh' -Arguments $arguments -WorkingDirectory $WorkingDirectory -EnvironmentVariables @{}
    } catch {
        throw "GitHub change lookup failed for repository '$RepositoryKey'."
    }
    if ($null -eq $commandResult -or $null -eq $commandResult.PSObject.Properties['ExitCode'] -or $commandResult.ExitCode -ne 0) {
        throw "GitHub change lookup failed for repository '$RepositoryKey'."
    }
    try {
        $parsed = ConvertFrom-GitHubJson -Json ([string] $commandResult.StdOut)
    } catch {
        throw "GitHub change lookup returned invalid JSON for repository '$RepositoryKey'."
    }
    if ($null -eq $parsed -or $parsed -is [System.Array]) {
        throw "GitHub change lookup did not return a change for repository '$RepositoryKey'."
    }
    return ConvertFrom-GitHubViewChange -Change $parsed
}

function New-GitHubProviderAdapter {
    [CmdletBinding()]
    param([scriptblock] $CommandInvoker = $null)

    $invokeCommand = $CommandInvoker
    if ($null -eq $invokeCommand) {
        $invokeCommand = {
            param([string] $File, [string[]] $Arguments, [string] $WorkingDirectory, [hashtable] $EnvironmentVariables)
            Invoke-EngineeringNativeCommand -File $File -Arguments $Arguments -WorkingDirectory $WorkingDirectory -EnvironmentVariables $EnvironmentVariables
        }
    }
    $workingDirectory = [System.IO.Path]::GetTempPath()
    $getRepositoryCoordinates = ${function:Get-GitHubRepositoryCoordinates}
    $newAuthenticationResult = ${function:New-GitHubAuthenticationResult}
    $invokeChangeLookup = ${function:Invoke-GitHubChangeLookup}
    $convertJson = ${function:ConvertFrom-GitHubJson}
    $convertRestChange = ${function:ConvertFrom-GitHubRestChange}

    $verifyAuthentication = {
        param($RepositoryKey)

        try {
            $coordinates = & $getRepositoryCoordinates -RepositoryKey $RepositoryKey
            $commandResult = & $invokeCommand -File 'gh' -Arguments @('auth', 'status', '--hostname', $coordinates.Host) -WorkingDirectory $workingDirectory -EnvironmentVariables @{}
        } catch {
            return & $newAuthenticationResult -Success $false -ErrorMessage "GitHub authentication failed for the repository host."
        }
        if ($null -eq $commandResult -or $null -eq $commandResult.PSObject.Properties['ExitCode'] -or $commandResult.ExitCode -ne 0) {
            return & $newAuthenticationResult -Success $false -ErrorMessage "GitHub authentication failed for host '$($coordinates.Host)'."
        }
        return & $newAuthenticationResult -Success $true -ErrorMessage $null
    }.GetNewClosure()

    $listOpenChanges = {
        param($RepositoryKey)

        try {
            $coordinates = & $getRepositoryCoordinates -RepositoryKey $RepositoryKey
        } catch {
            throw $_.Exception.Message
        }
        $escapedOwner = [Uri]::EscapeDataString($coordinates.Owner)
        $escapedRepository = [Uri]::EscapeDataString($coordinates.Repository)
        $endpoint = "repos/$escapedOwner/$escapedRepository/pulls?state=open&per_page=100"
        try {
            $arguments = @('api', '--hostname', $coordinates.Host, '--paginate', '--slurp', $endpoint)
            $commandResult = & $invokeCommand -File 'gh' -Arguments $arguments -WorkingDirectory $workingDirectory -EnvironmentVariables @{}
        } catch {
            throw "GitHub open change listing failed for repository '$RepositoryKey'."
        }
        if ($null -eq $commandResult -or $null -eq $commandResult.PSObject.Properties['ExitCode'] -or $commandResult.ExitCode -ne 0) {
            throw "GitHub open change listing failed for repository '$RepositoryKey'."
        }
        try {
            $pages = & $convertJson -Json ([string] $commandResult.StdOut)
        } catch {
            throw "GitHub open change listing returned invalid JSON for repository '$RepositoryKey'."
        }

        $changes = New-Object System.Collections.Generic.List[object]
        try {
            foreach ($page in @($pages)) {
                foreach ($rawChange in @($page)) {
                    if ($null -eq $rawChange -or $rawChange -is [string] -or $rawChange -is [ValueType]) {
                        throw 'GitHub open change listing returned an invalid page item.'
                    }
                    $changes.Add((& $convertRestChange -Change $rawChange))
                }
            }
        } catch {
            throw $_.Exception.Message
        }
        if ($changes.Count -eq 0) {
            return ,@()
        }
        return $changes.ToArray()
    }.GetNewClosure()

    $getChangeById = {
        param($RepositoryKey, $ChangeId)
        return & $invokeChangeLookup -RepositoryKey $RepositoryKey -Identifier ([string] $ChangeId) -CommandInvoker $invokeCommand -WorkingDirectory $workingDirectory
    }.GetNewClosure()

    $getChangeByBranch = {
        param($RepositoryKey, $Branch)
        return & $invokeChangeLookup -RepositoryKey $RepositoryKey -Identifier ([string] $Branch) -CommandInvoker $invokeCommand -WorkingDirectory $workingDirectory
    }.GetNewClosure()

    return [pscustomobject][ordered]@{
        Name = 'github'
        VerifyAuthentication = $verifyAuthentication
        ListOpenChanges = $listOpenChanges
        GetChangeById = $getChangeById
        GetChangeByBranch = $getChangeByBranch
    }
}
