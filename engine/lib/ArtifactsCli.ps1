function Invoke-EngineeringArtifactCli {
    param([Parameter(Mandatory = $true)][string] $Root)

    if ([IO.Path]::DirectorySeparatorChar -ne '/') {
        throw (New-EngineeringCliException -Message 'Run archive commands with PowerShell 7 inside WSL.' -Category 5 -Reason 'archive-requires-wsl')
    }

    $verb = $Command.Substring('artifact-'.Length)
    $options = @{
        'init' = @()
        'import' = @('SourcePath','ArtifactCategory','Sensitivity','TaskId','RelatedTaskIds','RepositoryPath')
        'list' = @('ArtifactId','TaskId','RepositoryPath')
        'link' = @('ArtifactId','TaskId','RelatedTaskIds','RepositoryPath')
        'classify' = @('ArtifactId','Sensitivity')
        'verify' = @('ArtifactId','RepositoryPath')
        'review-downloads' = @('SourcePath')
        'rebuild' = @()
        'preview' = @('ArtifactId')
        'approve' = @('ArtifactId','ApprovalHash')
        'export' = @()
    }
    foreach ($name in @('SourcePath','ArtifactId','ArtifactCategory','Sensitivity','ApprovalHash','TaskId','RelatedTaskIds')) {
        if ($script:CliBoundParameters.ContainsKey($name) -and $name -notin $options[$verb]) {
            throw (New-EngineeringCliException -Message ("{0} is not supported by {1}." -f $name, $Command) -Category 5 -Reason 'unsupported-archive-option')
        }
    }

    $arguments = New-Object 'System.Collections.Generic.List[string]'
    $arguments.Add((Join-Path (Split-Path -Parent $PSScriptRoot) 'artifact-archive.py'))
    $arguments.Add('--memory-root'); $arguments.Add($Root)
    if (-not [string]::IsNullOrWhiteSpace($ArchiveRoot)) {
        $arguments.Add('--root'); $arguments.Add($ArchiveRoot)
    }
    $arguments.Add($verb)

    if ('RepositoryPath' -in $options[$verb] -and
        ($verb -eq 'link' -or $script:CliBoundParameters.ContainsKey('RepositoryPath') -or
         -not [string]::IsNullOrWhiteSpace($TaskId) -or
         ($script:CliBoundParameters.ContainsKey('RelatedTaskIds') -and @($RelatedTaskIds).Count -gt 0))) {
        $project = Resolve-EngineeringCliProject -Root $Root
        $arguments.Add('--scope')
        $arguments.Add(([string]$project.Company.companyId + '/' + [string]$project.Project.projectId))
    }

    foreach ($pair in @(
        @('SourcePath','--source'), @('ArtifactId','--id'),
        @('ArtifactCategory','--category'), @('Sensitivity','--sensitivity'),
        @('ApprovalHash','--approval-hash')
    )) {
        $name = [string]$pair[0]
        if ($script:CliBoundParameters.ContainsKey($name)) {
            $arguments.Add([string]$pair[1])
            $arguments.Add([string]$script:CliBoundParameters[$name])
        }
    }
    foreach ($ticket in @($TaskId) + @($RelatedTaskIds)) {
        if (-not [string]::IsNullOrWhiteSpace($ticket)) {
            $arguments.Add('--ticket'); $arguments.Add($ticket)
        }
    }

    $result = Invoke-EngineeringCliNativeCommand -File 'python3' -Arguments $arguments.ToArray() -WorkingDirectory (Split-Path -Parent $PSScriptRoot) -EnvironmentVariables @{ PYTHONDONTWRITEBYTECODE = '1' }
    if (-not [string]::IsNullOrWhiteSpace($result.StdOut)) { Write-Output $result.StdOut.TrimEnd() }
    if ($result.ExitCode -ne 0) {
        if (-not [string]::IsNullOrWhiteSpace($result.StdErr)) { Write-Output $result.StdErr.TrimEnd() }
        throw (New-EngineeringCliException -Message 'The archive command failed.' -Category 5 -Reason 'archive-command-failed')
    }
    $script:CliResultFields['action'] = $verb
}
