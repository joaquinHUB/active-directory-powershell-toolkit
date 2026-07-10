# Active Directory PowerShell Script - Find Inactive Users
# Purpose: Identify disabled users by their last login year
# Author: Joaquín Roldán
# Date: July 2026

# Import Active Directory Module
Import-Module ActiveDirectory

# Define the year to search for
$searchYear = 2012

# Get disabled users filtered by login year
Get-ADUser -Filter 'Enabled -eq $false' `
    -Properties LastLogonDate |
Where-Object {
    $_.LastLogonDate.Year -eq $searchYear
} |
Select-Object SamAccountName, Name, LastLogonDate |`
Format-Table -AutoSize

# Confirmation message
$count = (Get-ADUser -Filter 'Enabled -eq $false' -Properties LastLogonDate | Where-Object { $_.LastLogonDate.Year -eq $searchYear } | Measure-Object).Count
Write-Host "Found $count disabled users with last login in year $searchYear" -ForegroundColor Cyan