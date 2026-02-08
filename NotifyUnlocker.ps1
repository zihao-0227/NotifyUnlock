# NotifyUnlocker - Silent Elevation Script

# Function to check if running as administrator
function Test-Admin {
    $currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
    return $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Check current user context
Write-Output "Current user: $([Environment]::UserName)"
Write-Output "Running as administrator: $(Test-Admin)"

# Check for debug mode parameter
$debugMode = $false
if ($args -contains "-debug") {
    $debugMode = $true
    Write-Output "Running in debug mode - no auto-elevation"
}

# Elevate if not running as administrator and not in debug mode
if (-not (Test-Admin) -and -not $debugMode) {
    $arguments = "-ExecutionPolicy Bypass -NoExit -File `"$($MyInvocation.MyCommand.Path)`""
    Write-Output "Elevating script..."
    Start-Process powershell.exe -ArgumentList $arguments -Verb RunAs
    exit
}

# Check whether the sub-item and ShowInSettings exist,if not,output"Target not found"
$registryPath = "Registry::HKEY_CLASSES_ROOT\AppUserModelId\Sogou.Ime.SysToast.Biz"
$propertyName = "ShowInSettings"

# Debug: Check registry access
Write-Output "Checking registry path: $registryPath"

# Check if the registry key exists
$keyExists = Test-Path $registryPath
Write-Output "Registry key exists: $keyExists"

if (-not $keyExists) {
    Write-Output "Target not found"
} else {
    # Check if the property exists
    Write-Output "Checking property: $propertyName"
    $property = Get-ItemProperty -Path $registryPath -Name $propertyName -ErrorAction SilentlyContinue
    
    if (-not $property) {
        Write-Output "Target not found"
    } else {
        Write-Output "Target found: $registryPath\$propertyName = $($property.$propertyName)"
        # Delete the ShowInSettings value and Output the result.
        Remove-ItemProperty -Path $registryPath -Name $propertyName -Force
        Write-Output "Successfully deleted property: $propertyName"
    }
}
 
# Require the user to restart
Write-Output ""
Write-Output "Registry changes have been made. A system restart is recommended."

# Prompt user for restart confirmation
$restartChoice = Read-Host "Do you want to restart now? (Y/N)"

if ($restartChoice -eq "Y" -or $restartChoice -eq "y") {
    Write-Output "Restarting system in 5 seconds..."
    Start-Sleep -Seconds 5
    Restart-Computer -Force
} else {
    Write-Output "Please restart your system manually to apply the changes."
    
    # Keep window open after script completion
    Write-Output ""
    Write-Output "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}