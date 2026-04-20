$Password = ConvertTo-SecureString "TempP@ssw0rd!" -AsPlainText -Force

New-LocalUser "MarcusV" -Password $Password -FullName "Marcus Vance" -Description "Senior Estimator"
New-LocalUser "ChloeR" -Password $Password -FullName "Chloe Rodriguez" -Description "Design Specialist"
New-LocalUser "BenC" -Password $Password -FullName "Ben Carter" -Description "Estimating Assistant"
New-LocalUser "SophieW" -Password $Password -FullName "Sophie Williams" -Description "Client Liaison"

New-LocalUser "DavidC" -Password $Password -FullName "David Chen" -Description "Head Bookkeeper"
New-LocalUser "PriyaS" -Password $Password -FullName "Priya Sharma" -Description "Payroll Administrator"
New-LocalUser "ArthurJ" -Password $Password -FullName "Arthur Jenkins" -Description "Office Manager"
New-LocalUser "ElenaP" -Password $Password -FullName "Elena Popa" -Description "Financial Assistant"

New-LocalUser "FrankR" -Password $Password -FullName "Frank Rossi" -Description "Operations Manager"
New-LocalUser "SarahB" -Password $Password -FullName "Sarah Blythe" -Description "Sales Lead"
New-LocalUser "LeoM" -Password $Password -FullName "Leo Mitchell" -Description "Inventory Specialist"
New-LocalUser "TashaG" -Password $Password -FullName "Tasha Green" -Description "Sales Support"

New-LocalUser "BobbyB" -Password $Password -FullName "Bobby Bojangles" -Description "IT Administrator"
Add-LocalGroupMember -Group "Administrators" -Member "BobbyB"


New-LocalGroup "Estimating"
New-LocalGroup "Finance"
New-LocalGroup "Operations"
New-LocalGroup "Sales"
New-LocalGroup "HR"
New-LocalGroup "IT_Admins"

Add-LocalGroupMember -Group "Estimating" -Member MarcusV,ChloeR,BenC,SophieW
Add-LocalGroupMember -Group "Finance" -Member DavidC,PriyaS,ArthurJ,ElenaP
Add-LocalGroupMember -Group "Operations" -Member FrankR,LeoM
Add-LocalGroupMember -Group "Sales" -Member SarahB,TashaG
Add-LocalGroupMember -Group "IT_Admins" -Member BobbyB


$BigManfolder = "C:\Users\SecurePro"

$Folders = @(
"1_Active_Jobs",
"1_Active_Jobs\2024_001_ElmSt_Mansion",
"1_Active_Jobs\2024_002_MapleAve_Condo",
"1_Active_Jobs\2024_003_OakDr_Retail",

"2_Company_Administration",
"2_Company_Administration\Finance",
"2_Company_Administration\Finance\Invoices_Outgoing",
"2_Company_Administration\Finance\Invoices_Incoming",
"2_Company_Administration\Finance\Payroll_Reports",

"2_Company_Administration\HR",
"2_Company_Administration\HR\Employee_Files",
"2_Company_Administration\HR\Policies",

"2_Company_Administration\Operations",
"2_Company_Administration\Operations\Crew_Schedules",
"2_Company_Administration\Operations\Vehicle_Maintenance",

"3_Sales_Marketing",
"3_Sales_Marketing\CRM_Exports",
"3_Sales_Marketing\Marketing_Materials",
"3_Sales_Marketing\Proposals_Templates",

"4_Resources",
"4_Resources\Material_Catalogs",
"4_Resources\Installation_Manuals",
"4_Resources\Safety_Protocols",

"5_Archives",
"5_Archives\Completed_Jobs_2023",
"5_Archives\Financial_Records_2023"
)

New-Item -ItemType Directory -Path $BigManfolder -Force | Out-Null

foreach ($Folder in $Folders) {
    $Path = Join-Path $BigManfolder $Folder
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
}


# 1 - Disable built-in Administrator account
Disable-LocalUser -Name "Administrator"

# 2 - Create local admin user
New-LocalUser "BobbyBojangles" -Password (Read-Host -AsSecureString)
Add-LocalGroupMember -Group "Administrators" -Member "BobbyBojangles"

# 3 - HR permissions (remove inheritance, grant HR full control)
icacls "D:\SecurePro\2_Company_Administration\HR" /inheritance:r
icacls "D:\SecurePro\2_Company_Administration\HR" /grant "HR:(OI)(CI)(F)"

# 4 - Finance + Active Jobs permissions
icacls "D:\SecurePro\2_Company_Administration\Finance" /grant "Finance:(OI)(CI)(F)"
icacls "D:\SecurePro\1_Active_Jobs" /grant "Estimating,Operations,Sales:(OI)(CI)(M)"

# 5 - Restrict anonymous enumeration
reg add HKLM\SYSTEM\CurrentControlSet\Control\Lsa /v RestrictAnonymous /t REG_DWORD /d 1 /f


# 6 - Disable Guest account
Disable-LocalUser -Name "Guest"

# 7 - Enforce password complexity
secedit /export /cfg C:\secpol.cfg
(Get-Content C:\secpol.cfg).replace("PasswordComplexity = 0","PasswordComplexity = 1") | Set-Content C:\secpol.cfg
secedit /configure /db secedit.sdb /cfg C:\secpol.cfg

# 8 - Set minimum password length
net accounts /minpwlen:14

# 9 - Enable Windows Firewall (all profiles)
Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True

# 10 - Disable SMBv1
Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart


# 12 - Set screen lock timeout (5 minutes)
reg add "HKCU\Control Panel\Desktop" /v ScreenSaveTimeOut /t REG_SZ /d 300 /f

# 13 - Configure Windows Update (auto download + notify)
reg add HKLM\Software\Policies\Microsoft\Windows\WindowsUpdate\AU /v AUOptions /t REG_DWORD /d 4 /f

# 14 - Disable Cortana
reg add HKLM\Software\Policies\Microsoft\Windows\Windows Search /v AllowCortana /t REG_DWORD /d 0 /f

# 15 - Disable OneDrive file sync
reg add HKLM\Software\Policies\Microsoft\Windows\OneDrive /v DisableFileSync /t REG_DWORD /d 1 /f

# 16 - Disable Remote Registry service
Set-Service RemoteRegistry -StartupType Disabled
Stop-Service RemoteRegistry -Force
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
