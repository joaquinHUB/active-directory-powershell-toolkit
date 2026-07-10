# Active Directory PowerShell Automation Toolkit

**Professional collection of PowerShell scripts for automating Active Directory administration tasks.**

## Overview

This toolkit contains production-ready PowerShell scripts designed to automate common Active Directory administration tasks, including disabled user reporting, account auditing and Organizational Unit management.

These scripts enable optimization of repetitive identity administration tasks, improve account cleanup processes, and facilitate management of the user lifecycle within a Windows Server domain.

## Technologies Used

- **PowerShell** 5.0+
- **Active Directory Module**
- **Windows Server** 2016+
- **CSV Export** for reporting
- **Active Directory Users and Computers (ADUC)**

## Features

✅ Export disabled users to CSV reports  
✅ Identify inactive accounts by login year  
✅ Automatically move disabled users to designated OUs  
✅ Generate audit-ready documentation  
✅ Secure credential handling  

## Quick Start

### Prerequisites

- Windows Server with Active Directory installed
- PowerShell 5.0 or higher
- Administrator privileges on the domain
- Active Directory PowerShell module loaded

### Installation

1. Clone this repository:
```powershell
git clone https://github.com/joaquinHUB/active-directory-powershell-toolkit.git
cd active-directory-powershell-toolkit
```

2. Review the scripts before running (best practice)

3. Run with appropriate permissions

---

## Scripts Documentation

### 1. Export-DisabledUsers.ps1

**Objective**  
Generate a CSV report containing all disabled Active Directory users with relevant account information.

**Usage**
```powershell
.\Export-DisabledUsers.ps1
```

**Output**  
Creates `UsuariosDeshabilitados.csv` on your Desktop

**Technical Explanation**

- `Import-Module ActiveDirectory` - Loads the AD PowerShell module
- `Get-ADUser -Filter 'Enabled -eq $false'` - Retrieves disabled accounts
- `Properties` collected:
  - **SamAccountName** - User login name
  - **Name** - Full user name
  - **LastLogonDate** - Last recorded login
- `Export-Csv` - Exports data to CSV format

**Use Cases**
- Account cleanup audits
- Security reviews
- Identity lifecycle management
- Compliance reporting

---

### 2. Find-InactiveUsers.ps1

**Objective**  
Identify disabled users by their last login date. This script filters accounts by specific year to detect old or abandoned accounts.

**Usage**
```powershell
.\Find-InactiveUsers.ps1
```

**Output**  
Displays users disabled since a specific year (configurable)

**Technical Explanation**

- `Get-ADUser -Filter 'Enabled -eq $false'` - Retrieves all disabled users
- `Where-Object { $_.LastLogonDate.Year -eq 2012 }` - Filters by login year
- `Select-Object` - Displays relevant properties

**Use Cases**
- Identifying stale accounts
- Security audits
- Account lifecycle review
- Detection of abandoned user accounts

---

### 3. Move-DisabledUsers.ps1

**Objective**  
Automate Active Directory organization by moving disabled accounts into dedicated Organizational Units. Maintains a clean directory structure.

**Usage**
```powershell
.\Move-DisabledUsers.ps1
```

**Output**  
Moves disabled users to designated OU (e.g., "OU=Logon_2012")

**Technical Explanation**

- `Get-ADUser -Filter 'Enabled -eq $false'` - Gets disabled accounts
- `ForEach-Object { }` - Iterates through each user
- `Move-ADObject -Identity $_.DistinguishedName` - Moves user to target OU
- `-TargetPath "OU=Logon_2012"` - Destination organizational unit

**Use Cases**
- Organizing directory structure
- Facilitating administrative tasks
- Improving domain cleanliness
- Compliance with organizational policies

---

## Configuration

Before running scripts, edit the following variables in each script:

```powershell
# CSV Export Path
$rutaCSV = "C:\Users\YourUsername\Desktop\UsuariosDeshabilitados.csv"

# Target OU Path (modify as needed)
$targetOU = "OU=Logon_2012,DC=contoso,DC=local"

# Login Year Filter (change to desired year)
Where-Object { $_.LastLogonDate.Year -eq 2012 }
```

## Security Considerations

⚠️ **Important Security Notes:**

- Never hardcode credentials in scripts
- Always use service accounts with minimal required permissions
- Test scripts in a non-production environment first
- Enable PowerShell execution policy appropriately
- Maintain audit logs of script executions
- Replace example domain names (contoso.local) with your actual domain

```powershell
# Set execution policy (run as Administrator)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## Best Practices

✅ Always backup Active Directory before bulk operations  
✅ Test scripts on a small user subset first  
✅ Review CSV reports before moving users  
✅ Schedule scripts during maintenance windows  
✅ Log all administrative actions  
✅ Document any customizations made to scripts  

## Troubleshooting

### "Active Directory module not found"
```powershell
# Install RSAT (Remote Server Administration Tools)
Install-WindowsFeature RSAT-AD-PowerShell
```

### "Access Denied" errors
- Ensure you have Domain Admin or delegated AD permissions
- Run PowerShell as Administrator

### "OU path not found"
- Verify the target OU exists in your Active Directory
- Use Distinguished Name format: `OU=GroupName,DC=domain,DC=local`

## Documentation

- [Spanish Version](./README.es.md) - Versión en español

## License

MIT License - See LICENSE file for details

## Author

**Joaquín Roldán**  
IT Support Engineer | SysAdmin  
📧 joaquinrr1995@gmail.com  
🔗 [LinkedIn](https://linkedin.com/in/joaquin-roldan-it)

## Support

For issues, questions, or suggestions, please open an issue on GitHub.

---

*Last Updated: July 2026*