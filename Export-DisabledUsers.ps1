# Active Directory PowerShell Script - Export Disabled Users
# Purpose: Generate a CSV report of all disabled Active Directory users
# Author: Joaquín Roldán
# Date: July 2026

# Import Active Directory Module
Import-Module ActiveDirectory

# Define CSV export path
$rutaCSV = "C:\Users\$env:USERNAME\Desktop\UsuariosDeshabilitados.csv"

# Get all disabled users and export to CSV
Get-ADUser -Filter 'Enabled -eq $false' `
    -Properties SamAccountName, Name, LastLogonDate |`
Select-Object SamAccountName, Name, LastLogonDate |`
Export-Csv -Path $rutaCSV -NoTypeInformation -Encoding UTF8

# Confirmation message
Write-Host "Report generated successfully!" -ForegroundColor Green
Write-Host "Location: $rutaCSV" -ForegroundColor Cyan