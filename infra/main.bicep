// Windows Server + IIS hosting for the NuGetGallery (net472) web app and jobs.
// Existing SQL, storage and search are referenced via parameters, not provisioned.
targetScope = 'resourceGroup'

@description('Short environment name, e.g. dev, prod.')
param environmentName string
param location string = resourceGroup().location
param vmCount int = 1
param vmSize string = 'Standard_D4s_v5'
param adminUsername string = 'galleryadmin'
@secure()
@description('Local admin password; supply at deploy time, never commit.')
param adminPassword string
param vnetAddressPrefix string = '10.20.0.0/16'
param subnetAddressPrefix string = '10.20.1.0/24'
@description('Source (CIDR or service tag, e.g. Internet) allowed to reach HTTP/HTTPS. Empty disables the web rule.')
param webSourceCidr string = ''
@description('Attach a public IP to each VM.')
param assignPublicIp bool = false
@description('CIDR allowed to reach RDP (3389). Empty disables the rule.')
param rdpSourceCidr string = ''
param windowsImageSku string = '2022-datacenter-azure-edition'

@description('Existing Key Vault name holding gallery secrets.')
param keyVaultName string
param keyVaultResourceGroup string = resourceGroup().name

@description('Existing resources the app connects to (referenced, not provisioned).')
param sqlServerFqdn string
param storageAccountName string
param searchServiceName string

param tags object = {
  workload: 'nuget-gallery'
  environment: environmentName
}

var prefix = 'ng-${environmentName}'

resource nsg 'Microsoft.Network/networkSecurityGroups@2023-11-01' = {
  name: '${prefix}-nsg'
  location: location
  tags: tags
  properties: {
    securityRules: concat(empty(webSourceCidr) ? [] : [
      {
        name: 'allow-http-https'
        properties: {
          priority: 100
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRanges: [ '80', '443' ]
          sourceAddressPrefix: webSourceCidr
          destinationAddressPrefix: '*'
        }
      }
    ], empty(rdpSourceCidr) ? [] : [
      {
        name: 'allow-rdp'
        properties: {
          priority: 200
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '3389'
          sourceAddressPrefix: rdpSourceCidr
          destinationAddressPrefix: '*'
        }
      }
    ])
  }
}

resource vnet 'Microsoft.Network/virtualNetworks@2023-11-01' = {
  name: '${prefix}-vnet'
  location: location
  tags: tags
  properties: {
    addressSpace: { addressPrefixes: [ vnetAddressPrefix ] }
    subnets: [
      {
        name: 'web'
        properties: {
          addressPrefix: subnetAddressPrefix
          networkSecurityGroup: { id: nsg.id }
        }
      }
    ]
  }
}

resource logs 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: '${prefix}-law'
  location: location
  tags: tags
  properties: {
    sku: { name: 'PerGB2018' }
    retentionInDays: 30
  }
}

resource appInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: '${prefix}-appi'
  location: location
  kind: 'web'
  tags: tags
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logs.id
  }
}

resource pips 'Microsoft.Network/publicIPAddresses@2023-11-01' = [for i in range(0, vmCount): if (assignPublicIp) {
  name: '${prefix}-vm${i}-pip'
  location: location
  tags: tags
  sku: { name: 'Standard' }
  properties: { publicIPAllocationMethod: 'Static' }
}]

resource nics 'Microsoft.Network/networkInterfaces@2023-11-01' = [for i in range(0, vmCount): {
  name: '${prefix}-vm${i}-nic'
  location: location
  tags: tags
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          subnet: { id: '${vnet.id}/subnets/web' }
          publicIPAddress: assignPublicIp ? { id: pips[i].id } : null
        }
      }
    ]
  }
}]

resource vms 'Microsoft.Compute/virtualMachines@2024-03-01' = [for i in range(0, vmCount): {
  name: '${prefix}-vm${i}'
  location: location
  tags: tags
  identity: { type: 'SystemAssigned' }
  properties: {
    hardwareProfile: { vmSize: vmSize }
    osProfile: {
      computerName: take('ng${environmentName}${i}', 15)
      adminUsername: adminUsername
      adminPassword: adminPassword
      windowsConfiguration: { enableAutomaticUpdates: true, provisionVMAgent: true }
    }
    storageProfile: {
      imageReference: {
        publisher: 'MicrosoftWindowsServer'
        offer: 'WindowsServer'
        sku: windowsImageSku
        version: 'latest'
      }
      osDisk: {
        createOption: 'FromImage'
        managedDisk: { storageAccountType: 'Premium_LRS' }
      }
    }
    networkProfile: { networkInterfaces: [ { id: nics[i].id } ] }
  }
}]

var iisScriptB64 = base64(loadTextContent('scripts/configure-iis.ps1'))

resource iisExt 'Microsoft.Compute/virtualMachines/extensions@2024-03-01' = [for i in range(0, vmCount): {
  parent: vms[i]
  name: 'ConfigureIIS'
  location: location
  properties: {
    publisher: 'Microsoft.Compute'
    type: 'CustomScriptExtension'
    typeHandlerVersion: '1.10'
    autoUpgradeMinorVersion: true
    settings: {}
    protectedSettings: {
      commandToExecute: 'powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([Text.Encoding]::UTF8.GetString([Convert]::FromBase64String(\'${iisScriptB64}\')))"'
    }
  }
}]

resource amaExt 'Microsoft.Compute/virtualMachines/extensions@2024-03-01' = [for i in range(0, vmCount): {
  parent: vms[i]
  name: 'AzureMonitorWindowsAgent'
  location: location
  dependsOn: [ iisExt[i] ]
  properties: {
    publisher: 'Microsoft.Azure.Monitor'
    type: 'AzureMonitorWindowsAgent'
    typeHandlerVersion: '1.0'
    autoUpgradeMinorVersion: true
    enableAutomaticUpgrade: true
  }
}]

module kvAccess 'modules/kvAccess.bicep' = [for i in range(0, vmCount): {
  name: 'kvAccess-${i}'
  scope: resourceGroup(keyVaultResourceGroup)
  params: {
    keyVaultName: keyVaultName
    principalId: vms[i].identity.principalId
  }
}]

output vmNames array = [for i in range(0, vmCount): vms[i].name]
output publicIps array = [for i in range(0, vmCount): assignPublicIp ? pips[i].properties.ipAddress : '']
output principalIds array = [for i in range(0, vmCount): vms[i].identity.principalId]
output appInsightsConnectionString string = appInsights.properties.ConnectionString
output logAnalyticsWorkspaceId string = logs.id
output referencedResources object = {
  sqlServerFqdn: sqlServerFqdn
  storageAccountName: storageAccountName
  searchServiceName: searchServiceName
  keyVaultName: keyVaultName
}


