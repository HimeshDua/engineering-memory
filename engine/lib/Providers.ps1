function Get-EngineeringScriptBlockParameterNames {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][scriptblock] $ScriptBlock)

    if ($null -eq $ScriptBlock.Ast.ParamBlock) {
        return @()
    }
    return @($ScriptBlock.Ast.ParamBlock.Parameters | ForEach-Object {
        $_.Name.VariablePath.UserPath
    })
}

function Test-EngineeringProviderAdapter {
    [CmdletBinding()]
    param([Parameter(Mandatory = $true)][AllowNull()][pscustomobject] $Adapter)

    $errors = New-Object System.Collections.Generic.List[string]
    if ($null -eq $Adapter) {
        $errors.Add('Provider adapter is required.')
        return $errors.ToArray()
    }

    $nameProperty = $Adapter.PSObject.Properties['Name']
    if ($null -eq $nameProperty -or -not ($nameProperty.Value -is [string]) -or [string]::IsNullOrWhiteSpace([string] $nameProperty.Value)) {
        $errors.Add("Provider adapter property 'Name' must be a nonblank string.")
    }

    $operationSignatures = [ordered]@{
        VerifyAuthentication = @('RepositoryKey')
        ListOpenChanges = @('RepositoryKey')
        GetChangeById = @('RepositoryKey', 'ChangeId')
        GetChangeByBranch = @('RepositoryKey', 'Branch')
    }
    foreach ($operationName in $operationSignatures.Keys) {
        $operationProperty = $Adapter.PSObject.Properties[$operationName]
        if ($null -eq $operationProperty) {
            $errors.Add("Provider adapter is missing operation '$operationName'.")
            continue
        }
        if (-not ($operationProperty.Value -is [scriptblock])) {
            $errors.Add("Provider adapter operation '$operationName' must be a scriptblock.")
            continue
        }

        $actualParameters = @(Get-EngineeringScriptBlockParameterNames -ScriptBlock $operationProperty.Value)
        $expectedParameters = @($operationSignatures[$operationName])
        if (($actualParameters.Count -ne $expectedParameters.Count) -or
            (($actualParameters -join '|').ToLowerInvariant() -ne ($expectedParameters -join '|').ToLowerInvariant())) {
            $errors.Add("Provider adapter operation '$operationName' must declare parameters ($($expectedParameters -join ', ')) in that order.")
        }
    }

    return $errors.ToArray()
}

function Get-ProviderAdapter {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string] $Provider,
        [scriptblock] $CommandInvoker = $null
    )

    $normalizedProvider = $Provider.ToLowerInvariant()
    switch ($normalizedProvider) {
        'github' { $adapter = New-GitHubProviderAdapter -CommandInvoker $CommandInvoker }
        'local' { $adapter = New-LocalProviderAdapter }
        default { throw "Unsupported engineering-memory provider '$Provider'." }
    }

    $errors = @(Test-EngineeringProviderAdapter -Adapter $adapter)
    if ($errors.Count -gt 0) {
        throw "Invalid '$normalizedProvider' provider adapter: $($errors -join ' ')"
    }
    return $adapter
}
