// NuGetGallery on Azure App Service (Windows, net472 retained).
// No secret values live here: secrets are Key Vault references to secrets the DB/secret owner populates.
// Setting names follow docs/AppServiceSettings.md.
targetScope = 'resourceGroup'

@description('Short environment name used in resource names, e.g. dev, stg, prod.')
param environmentName string

param location string = resourceGroup().location

@description('Base name for resources.')
@minLength(3)
@maxLength(12)
param baseName string = 'nugetgal'

@description('Value of Gallery.Environment.')
param galleryEnvironment string

@description('Public https URL of the gallery (Gallery.SiteRoot).')
param siteRoot string

param appServicePlanSku string = 'P1v3'
param appServiceCapacity int = 1
param storageSku string = 'Standard_GRS'
param keyVaultSku string = 'standard'
param enableKeyVaultPurgeProtection bool = true

@description('Name of the staging slot.')
param stagingSlotName string = 'staging'

@description('Name of the job-guard container (see job-guard.md).')
param jobGuardContainerName string = 'job-guard'

@description('Optional remote search URIs; leave empty to use Lucene under App_Data.')
param searchServiceUriPrimary string = ''
param searchServiceUriSecondary string = ''

@description('Optional Azure CDN host (Gallery.AzureCdnHost).')
param azureCdnHost string = ''

@description('Extra non-secret app settings merged over the defaults.')
param additionalAppSettings object = {}

@description('Key Vault secret names holding the SQLAzure connection strings, keyed by connection string name.')
param sqlConnectionSecretNames object = {
  'Gallery.SqlServer': 'Gallery-SqlServer'
  'Gallery.SupportRequestSqlServer': 'Gallery-SupportRequestSqlServer'
  'Gallery.ValidationSqlServer': 'Gallery-ValidationSqlServer'
}

@description('Key Vault secret names for machine key settings (must match the legacy host).')
param machineKeySecretNames object = {
  decryptionKey: 'Gallery-MachineKeyDecryptionKey'
  validationKey: 'Gallery-MachineKeyValidationKey'
}

var suffix = toLower('${baseName}-${environmentName}')
var uniq = uniqueString(resourceGroup().id)
var storageName = take('${replace(baseName, '-', '')}${environmentName}${uniq}', 24)
var jobGuardStorageName = take('${replace(baseName, '-', '')}jg${environmentName}${uniq}', 24)
var keyVaultName = take('kv-${suffix}-${uniq}', 24)

// Names match CoreConstants.Folders. The public ones are served as unsigned blob URIs
// (GalleryCloudBlobContainerInformationProvider.KnownPublicFolders).
var galleryContainers = [
  { name: 'auditing', isPublic: false }
  { name: 'user-certificates', isPublic: false }
  { name: 'content', isPublic: false }
  { name: 'packages', isPublic: true }
  { name: 'symbol-packages', isPublic: true }
  { name: 'v3-flatcontainer', isPublic: true }
  { name: 'package-backups', isPublic: false }
  { name: 'symbol-package-backups', isPublic: false }
  { name: 'readmes', isPublic: false }
  { name: 'packages-content', isPublic: false }
  { name: 'uploads', isPublic: false }
  { name: 'revalidation', isPublic: false }
  { name: 'validation', isPublic: false }
  // Read by CloudReportService, JsonAggregateStatsService and CloudDownloadCountService.
  // Created empty; it is populated only by the statistics producer jobs.
  { name: 'nuget-cdnstats', isPublic: false }
]

// Gallery.AzureStorage.<Name>.ConnectionString settings from docs/AppServiceSettings.md.
var storageSettingNames = [
  'Auditing'
  'UserCertificates'
  'Content'
  'Errors'
  'Packages'
  'FlatContainer'
  'Statistics'
  'Uploads'
  'Revalidation'
]

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: 'log-${suffix}'
  location: location
  properties: {
    sku: { name: 'PerGB2018' }
    retentionInDays: 30
  }
}

resource appInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: 'appi-${suffix}'
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logAnalytics.id
  }
}

resource storage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  kind: 'StorageV2'
  sku: { name: storageSku }
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: true // required for the public package containers
  }
}

resource storageBlob 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: storage
  name: 'default'
}

resource galleryContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = [for c in galleryContainers: {
  parent: storageBlob
  name: c.name
  properties: { publicAccess: c.isPublic ? 'Blob' : 'None' }
}]

resource jobGuardStorage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: jobGuardStorageName
  location: location
  kind: 'StorageV2'
  sku: { name: storageSku }
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
  }
}

resource jobGuardBlob 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: jobGuardStorage
  name: 'default'
}

resource jobGuardContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = {
  parent: jobGuardBlob
  name: jobGuardContainerName
  properties: { publicAccess: 'None' }
}

resource keyVault 'Microsoft.KeyVault/vaults@2023-07-01' = {
  name: keyVaultName
  location: location
  properties: {
    sku: { family: 'A', name: keyVaultSku }
    tenantId: subscription().tenantId
    enableRbacAuthorization: true
    enableSoftDelete: true
    softDeleteRetentionInDays: 90
    enablePurgeProtection: enableKeyVaultPurgeProtection ? true : null
  }
}

resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'asp-${suffix}'
  location: location
  sku: {
    name: appServicePlanSku
    capacity: appServiceCapacity
  }
}

var kvRefPrefix = '@Microsoft.KeyVault(VaultName=${keyVaultName};SecretName='

// Storage connection strings are Key Vault secrets populated after deployment; only references are here.
var storageSecretSettings = toObject(storageSettingNames, n => 'Gallery.AzureStorage.${n}.ConnectionString', n => '${kvRefPrefix}Gallery-AzureStorage-${n}-ConnectionString)')

var baseSettings = union({
  'Gallery.Environment': galleryEnvironment
  'Gallery.SiteRoot': siteRoot
  'Gallery.SupportEmailSiteRoot': siteRoot
  'Gallery.StorageType': 'AzureStorage'
  'Gallery.AzureStorage.Statistics.ConnectionString.Alternate': '${kvRefPrefix}Gallery-AzureStorage-Statistics-ConnectionString-Alternate)'
  'Gallery.AppInsightsInstrumentationKey': appInsights.properties.InstrumentationKey
  'Gallery.EnableMachineKeyConfiguration': 'true'
  'Gallery.MachineKeyDecryption': 'AES'
  'Gallery.MachineKeyDecryptionKey': '${kvRefPrefix}${machineKeySecretNames.decryptionKey})'
  'Gallery.MachineKeyValidationAlgorithm': 'HMACSHA256'
  'Gallery.MachineKeyValidationKey': '${kvRefPrefix}${machineKeySecretNames.validationKey})'
  'KeyVault.VaultName': keyVaultName
  'KeyVault.UseManagedIdentity': 'true'
  'Gallery.ForceSslExclusion': '/api/health-probe;/api/status'
  APPLICATIONINSIGHTS_CONNECTION_STRING: appInsights.properties.ConnectionString
  WEBSITE_SWAP_WARMUP_PING_PATH: '/api/health-probe'
  WEBSITE_SWAP_WARMUP_PING_STATUSES: '200'
}, storageSecretSettings)

var optionalSettings = union(
  empty(searchServiceUriPrimary) ? {} : { 'Gallery.SearchServiceUriPrimary': searchServiceUriPrimary },
  empty(searchServiceUriSecondary) ? {} : { 'Gallery.SearchServiceUriSecondary': searchServiceUriSecondary },
  empty(azureCdnHost) ? {} : { 'Gallery.AzureCdnHost': azureCdnHost }
)

var appSettings = union(baseSettings, optionalSettings, additionalAppSettings)

var connectionStrings = toObject(items(sqlConnectionSecretNames), i => i.key, i => {
  type: 'SQLAzure'
  value: '${kvRefPrefix}${i.value})'
})

var siteConfig = {
  alwaysOn: true
  netFrameworkVersion: 'v4.0'
  use32BitWorkerProcess: false
  ftpsState: 'Disabled'
  minTlsVersion: '1.2'
  http20Enabled: true
  healthCheckPath: '/api/health-probe'
}

resource webApp 'Microsoft.Web/sites@2023-12-01' = {
  name: 'app-${suffix}-${uniq}'
  location: location
  kind: 'app'
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    keyVaultReferenceIdentity: 'SystemAssigned'
    siteConfig: siteConfig
  }
}

resource stagingSlot 'Microsoft.Web/sites/slots@2023-12-01' = {
  parent: webApp
  name: stagingSlotName
  location: location
  kind: 'app'
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    keyVaultReferenceIdentity: 'SystemAssigned'
    siteConfig: siteConfig
  }
}

resource webAppSettings 'Microsoft.Web/sites/config@2023-12-01' = {
  parent: webApp
  name: 'appsettings'
  properties: appSettings
}

resource webAppConnStrings 'Microsoft.Web/sites/config@2023-12-01' = {
  parent: webApp
  name: 'connectionstrings'
  properties: connectionStrings
}

resource slotSettingsConfig 'Microsoft.Web/sites/slots/config@2023-12-01' = {
  parent: stagingSlot
  name: 'appsettings'
  properties: appSettings
}

resource slotConnStrings 'Microsoft.Web/sites/slots/config@2023-12-01' = {
  parent: stagingSlot
  name: 'connectionstrings'
  properties: connectionStrings
}

// Key Vault Secrets User
var kvSecretsUserRole = subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '4633458b-17de-408a-b874-0445c86b69e6')

resource webAppKvAccess 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  scope: keyVault
  name: guid(keyVault.id, webApp.id, kvSecretsUserRole)
  properties: {
    roleDefinitionId: kvSecretsUserRole
    principalId: webApp.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

resource slotKvAccess 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  scope: keyVault
  name: guid(keyVault.id, stagingSlot.id, kvSecretsUserRole)
  properties: {
    roleDefinitionId: kvSecretsUserRole
    principalId: stagingSlot.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

output webAppName string = webApp.name
output webAppHostName string = webApp.properties.defaultHostName
output stagingSlotHostName string = stagingSlot.properties.defaultHostName
output webAppPrincipalId string = webApp.identity.principalId
output keyVaultName string = keyVault.name
output storageAccountName string = storage.name
output jobGuardStorageAccountName string = jobGuardStorage.name
output jobGuardContainerName string = jobGuardContainer.name
output appInsightsName string = appInsights.name
