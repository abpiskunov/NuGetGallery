# Boot-time IIS configuration for the NuGetGallery Windows VM. Idempotent.
$SiteName = 'NuGetGallery'
$SitePath = 'C:\inetpub\NuGetGallery'
$AppPoolName = 'NuGetGallery'
$HttpPort = 80
$ErrorActionPreference = 'Stop'

$features = @(
    'Web-Server', 'Web-Asp-Net45', 'Web-Net-Ext45', 'Web-ISAPI-Ext', 'Web-ISAPI-Filter',
    'Web-Http-Redirect', 'Web-Http-Logging', 'Web-Request-Monitor', 'Web-Filtering',
    'Web-Stat-Compression', 'Web-Dyn-Compression', 'Web-Mgmt-Console'
)
Install-WindowsFeature -Name $features | Out-Null

Import-Module WebAdministration

New-Item -ItemType Directory -Force -Path $SitePath | Out-Null

if (-not (Test-Path "IIS:\AppPools\$AppPoolName")) {
    New-WebAppPool -Name $AppPoolName | Out-Null
}
Set-ItemProperty "IIS:\AppPools\$AppPoolName" -Name managedRuntimeVersion -Value 'v4.0'
Set-ItemProperty "IIS:\AppPools\$AppPoolName" -Name enable32BitAppOnWin64 -Value $false
Set-ItemProperty "IIS:\AppPools\$AppPoolName" -Name processModel.loadUserProfile -Value $true

if (-not (Get-Website -Name $SiteName)) {
    Get-Website -Name 'Default Web Site' -ErrorAction SilentlyContinue | Remove-Website
    New-Website -Name $SiteName -PhysicalPath $SitePath -ApplicationPool $AppPoolName -Port $HttpPort | Out-Null
}

New-NetFirewallRule -DisplayName "NuGetGallery HTTP $HttpPort" -Direction Inbound -Protocol TCP `
    -LocalPort $HttpPort -Action Allow -ErrorAction SilentlyContinue | Out-Null
