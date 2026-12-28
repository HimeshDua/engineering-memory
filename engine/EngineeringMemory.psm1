Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$implementationFiles = @(
    'lib/Core.ps1',
    'lib/GitContext.ps1',
    'lib/Providers.ps1',
    'providers/GitHubProvider.ps1',
    'providers/LocalProvider.ps1',
    'lib/Registry.ps1',
    'lib/Records.ps1',
    'lib/Overlap.ps1',
    'lib/Reconciliation.ps1',
    'lib/Learnings.ps1',
    'lib/Lifecycle.ps1',
    'lib/Instructions.ps1',
    'lib/Goals.ps1'
)
foreach ($relativePath in $implementationFiles) {
    . (Join-Path $PSScriptRoot $relativePath)
}

Export-ModuleMember -Function Get-EngineeringMemoryRoot, Initialize-EngineeringMemory, Get-EngineeringMemorySettings, Get-EngineeringMemoryRegistry, Register-EngineeringCompany, Register-EngineeringProject, Resolve-EngineeringProject, Add-EngineeringIgnoredRepository, Get-GitRepositoryContext, Get-ProviderAdapter, Find-EngineeringOverlap, New-EngineeringTaskClaim, Resume-EngineeringTask, Get-EngineeringTasks, Test-EngineeringSupersededWorktreeTakeover, Set-EngineeringTaskSection, Add-EngineeringTaskItem, Set-EngineeringChangeRequest, Invoke-EngineeringReconciliation, Update-EngineeringFinishedChangeRequest, Close-EngineeringTask, Write-EngineeringActiveIndex, New-EngineeringLearningProposal, Approve-EngineeringLearning, Get-EngineeringInventory, Disable-EngineeringProject, Invoke-EngineeringCompanyOffboarding, Invoke-EngineeringStoreMigration, Install-EngineeringMemoryInstructions, Test-EngineeringMemoryHealth, Get-EngineeringGoalsPath, Test-EngineeringGoalsData, Read-EngineeringGoals, Format-EngineeringGoalsBlock, Get-EngineeringGoalsText, Set-EngineeringGoalsReviewed, Resolve-EngineeringGoalsProject
