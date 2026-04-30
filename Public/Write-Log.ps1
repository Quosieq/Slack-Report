<#
.SYNOPSIS
    Writes a message to the active log file created by New-Log.

.DESCRIPTION
    The Write-Log function appends a timestamped message to the currently active log file.
    The log file must first be created using New-Log. Messages can be written with different
    severity levels, with ERROR messages displayed in red in the console.

.PARAMETER Message
    The message text to write to the log file. This is the primary content of the log entry.

.PARAMETER Level
    The severity level of the log message. Default is "INFO". Valid values are any string,
    but commonly used levels are INFO, WARNING, ERROR, DEBUG. ERROR level messages are
    displayed in red in the console.

.EXAMPLE
    Write-Log "Application started successfully"
    Writes an INFO level message to the log.

.EXAMPLE
    Write-Log "Failed to connect to database" "ERROR"
    Writes an ERROR level message to the log, displayed in red.

.EXAMPLE
    Write-Log "Processing user data" "DEBUG"
    Writes a DEBUG level message to the log.

#>
function Write-Log {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, Position=0)]
        [string]$Message,
        
        [Parameter(Position=1)]
        [string]$Level = "INFO"
    )
    
    # Check if log path exists
    if (-not $script:LogPath) {
        throw "No log path set. Run New-Log first to create a log file."
    }
    
    # Create log entry
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "$timestamp [$Level] $Message"
    
    # Write to log file
    $logEntry | Out-File -FilePath $script:LogPath -Append -Encoding utf8
    
    # Console output with colors
    if ($Level -eq "ERROR") {
        Write-Host $logEntry -ForegroundColor Red
    } else {
        Write-Host $logEntry
    }
}
