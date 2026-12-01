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
$result = Install-WindowsFeature -Name $features
if (-not $result.Success) { throw 'Install-WindowsFeature failed: ' + ($result | Out-String) }

# Web.config uses <rewrite>; IIS URL Rewrite is not an in-box feature.
if (-not (Test-Path "$env:windir\System32\inetsrv\rewrite.dll")) {
    $msi = Join-Path $env:TEMP 'rewrite_amd64_en-US.msi'
    Invoke-WebRequest -UseBasicParsing -Uri 'https://download.microsoft.com/download/1/2/8/128E2E22-C1B9-44A4-BE2A-5859ED1D4592/rewrite_amd64_en-US.msi' -OutFile $msi
    $sig = Get-AuthenticodeSignature $msi
    if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notlike '*Microsoft Corporation*') { throw 'URL Rewrite installer signature invalid.' }
    $p = Start-Process msiexec.exe -ArgumentList '/i', $msi, '/qn', '/norestart' -Wait -PassThru
    if ($p.ExitCode -notin 0, 3010) { throw "URL Rewrite install failed: $($p.ExitCode)" }
    if (-not (Test-Path "$env:windir\System32\inetsrv\rewrite.dll")) { throw 'URL Rewrite module not found after install.' }
}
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

$ruleName = "NuGetGallery HTTP $HttpPort"
if (-not (Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue)) {
    New-NetFirewallRule -Name 'NuGetGallery-HTTP' -DisplayName $ruleName -Direction Inbound -Protocol TCP -LocalPort $HttpPort -Action Allow | Out-Null
}
