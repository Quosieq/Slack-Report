<#
.SYNOPSIS
    Creates a new log file and sets it as the active log for the session.

.DESCRIPTION
    The New-Log function creates a new log file at the specified path. It creates the necessary directory structure if it doesn't exist,
    adds a formatted header with timestamp information, and sets this log file as the active log for subsequent Write-Log calls.
    This function must be called before using Write-Log.

.PARAMETER Path
    The full path where the log file will be created. This includes the filename and extension (typically .log or .txt).
    The directory structure will be created automatically if it doesn't exist.

.EXAMPLE
    New-Log -Path "C:\Logs\adobe.txt"
    Creates a new log file at C:\Logs\adobe.txt" and sets it as the active log.

#>

function New-Log {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Path
    )
    
    # Create log directory if it doesn't exist
    $logDirectory = Split-Path $Path -Parent
    if ($logDirectory -and !(Test-Path $logDirectory)) {
        New-Item -Path $logDirectory -ItemType Directory -Force | Out-Null
    }
    
    New-Item -Path $Path -ItemType File -Force | Out-Null
    
    # Store the log path in module scope
    $script:LogPath = $Path
    
    Write-Host "Log created: $Path" -ForegroundColor Green
}