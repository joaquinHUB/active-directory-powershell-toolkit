# Active Directory PowerShell Script - Move Disabled Users
# Purpose: Automatically move disabled users to designated Organizational Units
# Author: Joaquín Roldán
# Date: July 2026

# Import Active Directory Module
Import-Module ActiveDirectory

# Define parameters
$searchYear = 2012
$targetOU = "OU=Logon_2012,DC=contoso,DC=local"  # Modify with your domain and OU

# Safety check - verify target OU exists
$OUExists = Get-ADOrganizationalUnit -Filter { DistinguishedName -eq $targetOU } -ErrorAction SilentlyContinue

if (-not $OUExists) {
    Write-Host "ERROR: Target OU does not exist: $targetOU" -ForegroundColor Red
    Write-Host "Please verify the OU path and try again." -ForegroundColor Yellow
    exit
}

# Get disabled users and move them
Get-ADUser -Filter 'Enabled -eq $false' `
    -Properties LastLogonDate |
Where-Object {
    $_.LastLogonDate.Year -eq $searchYear
} |
ForEach-Object {
    try {
        Move-ADObject `
            -Identity $_.DistinguishedName `
            -TargetPath $targetOU
        
        Write-Host "Moved: $($_.SamAccountName)" -ForegroundColor Green
    }
    catch {
        Write-Host "Error moving $($_.SamAccountName): $_" -ForegroundColor Red
    }
}

Write-Host "Operation completed!" -ForegroundColor Cyan