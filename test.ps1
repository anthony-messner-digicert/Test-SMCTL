# -------------------------------------------------------------
# Script Name: ExampleScript.ps1
# Description: Template PowerShell script
# Author: Your Name
# Date: (Insert Date)
# -------------------------------------------------------------

# --- Parameters ---
param (
    [string]$InputPath = "C:\Input",
    [string]$OutputPath = "C:\Output"
)

# --- Functions ---
function Write-Log {
    param (
        [string]$Message,
        [string]$Level = "INFO"
    )
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[$timestamp][$Level] $Message"
}

# --- Main Script ---
Write-Log "Script started."

# Example: Check if input folder exists
if (-Not (Test-Path $InputPath)) {
    Write-Log "Input path does not exist: $InputPath" "ERROR"
    exit 1
}

# Example: Process files
Write-Log "Processing files from $InputPath ..."
Get-ChildItem -Path $InputPath -File | ForEach-Object {
    Write-Log "Found file: $($_.FullName)"
    # Add your logic here
}

Write-Log "All tasks completed successfully."
