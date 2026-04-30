# Get all function files
$PublicFunctions = Get-ChildItem -Path $PSScriptRoot\Public\*.ps1 -ErrorAction SilentlyContinue
$PrivateFunctions = Get-ChildItem -Path $PSScriptRoot\Private\*.ps1 -ErrorAction SilentlyContinue

# Dot source private functions first (if any)
foreach ($function in $PrivateFunctions) {
    . $function.FullName
}

# Then dot source public functions
foreach ($function in $PublicFunctions) {
    . $function.FullName
}

# Export public functions
Export-ModuleMember -Function @($PublicFunctions.BaseName)