# Run once in the module folder
New-ModuleManifest `
    -Path .\SlackLog.psd1 `
    -RootModule 'SlackLog.psm1' `
    -ModuleVersion '1.0.0' `
    -GUID (New-Guid).Guid `
    -Author 'Malgorzata Blinowska' `
    -Description 'create and/or Send log/report files to Slack during baramundi or other deployments' `
    -PowerShellVersion '5.1' `
    -CmdletsToExport @() `
    -VariablesToExport @() `
    -AliasesToExport @() `
    -FunctionsToExport @(
        'New-Log',
        'Write-Log',
        'Send-SlackReport'
    )