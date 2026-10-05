function New-LocalProviderAdapter {
    [CmdletBinding()]
    param()

    $verifyAuthentication = {
        param($RepositoryKey)
        return [pscustomobject][ordered]@{ Success = $true; Error = $null }
    }
    $listOpenChanges = {
        param($RepositoryKey)
        return ,@()
    }
    $getChangeById = {
        param($RepositoryKey, $ChangeId)
        throw 'The local provider has no live change-request source.'
    }
    $getChangeByBranch = {
        param($RepositoryKey, $Branch)
        throw 'The local provider has no live change-request source.'
    }

    return [pscustomobject][ordered]@{
        Name = 'local'
        VerifyAuthentication = $verifyAuthentication
        ListOpenChanges = $listOpenChanges
        GetChangeById = $getChangeById
        GetChangeByBranch = $getChangeByBranch
    }
}
