<#
.SYNOPSIS
Record installation process during baramundi deployment. Report steps and PC
.EXAMPLE
Send-SlackReport -Path "C:\Temp\AdobeLog.txt"

#>
# SlackLog.psm1

function Send-SlackReport {
    [CmdletBinding()]
    param(
    [parameter(Mandatory=$true)]
    [string]$Key,
    [parameter(Mandatory=$true)]
    [string]$Path,
    [parameter(Mandatory=$false)]
    [bool]$date = $true
    )
    $webhookUrl = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($key))
    $PCName = $env:COMPUTERNAME
    $loc = $Path
    $log = Get-Content -Path $loc -raw
    $filename = Split-Path -Path $loc -Leaf
    $slackText = "`n`n$log`n`n"
    if($date -eq $true) {
        $getDate = Get-Date -Format "dd/MM/yyyy HH:mm"
    }
    $message = @{
        PCName = "Report from $PCName log file name $($filename)"
        DEP_Start = "Deployment started at: $($getDate)"
        loginfo = $slackText
    } | ConvertTo-Json
    Invoke-RestMethod -Uri $webhookUrl -Method Post -Body $message -ContentType 'application/json'

}

