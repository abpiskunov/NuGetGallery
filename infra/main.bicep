targetScope = 'resourceGroup'

@description('Short environment name, used in resource names.')
param environmentName string

param location string = resourceGroup().location

@description('Base name prefix for resources.')
param namePrefix string = 'nugetgallery'

@description('App Service plan SKU. Windows App Service is an owner-unconfirmed assumption; see infra/README.md.')
param appServicePlanSku string = 'P1v3'

@description('Public site root, e.g. https://gallery.contoso.com')
param siteRoot string

@description('Gallery.Environment value.')
param galleryEnvironment string = environmentName

@description('Existing SQL server FQDN (shared with the legacy host). Not created here.')
param sqlServerFqdn string

@description('Existing database names (shared with the legacy host). Not created or migrated here.')
param galleryDbName string
param supportRequestDbName string
param validationDbName string

@description('Storage account SKU.')
param storageSku string = 'Standard_GRS'

@description('Blob containers created in the packages account.')
param packageContainers array = [
  'packages'
  'uploads'
  'validation'
  'content'
  'flatcontainer'
  'statistics'
  'auditing'
  'revalidation'
  'usercertificates'
  'errors'
]

@description('Key Vault secret names holding connection strings and keys. Values are set out-of-band, never in source.')
param kvSecretNames object = {
  sqlGallery: 'Gallery-SqlServer'
  sqlSupport: 'Gallery-SupportRequestSqlServer'
  sqlValidation: 'Gallery-ValidationSqlServer'
  storage: 'Gallery-AzureStorage-ConnectionString'
  machineKeyDecryptionKey: 'Gallery-MachineKeyDecryptionKey'
  machineKeyValidationKey: 'Gallery-MachineKeyValidationKey'
}

@description('Machine key algorithms (not secret). Must match the legacy host.')
param machineKeyDecryption string = 'AES'
param machineKeyValidationAlgorithm string = 'HMACSHA256'

@description('Key Vault secret name holding JOB_GUARD_STORAGE (duplicate-execution guard storage connection).')
param jobGuardSecretName string = 'JOB-GUARD-STORAGE'

@description('WebJob setting JOB_ARGS (non-secret arguments passed to jobs).')
param jobArgs string = ''

@description('Object IDs granted Key Vault Secrets Officer (to populate secrets).')
param keyVaultAdminObjectIds array = []

@description('Log retention in days.')
param logRetentionDays int = 90

var suffix = toLower(uniqueString(resourceGroup().id, namePrefix, environmentName))
var planName = '${namePrefix}-${environmentName}-plan'
var webAppName = '${namePrefix}-${environmentName}-${take(suffix, 6)}'
var kvName = take('${namePrefix}${environmentName}${suffix}', 24)
var storageName = take(toLower('${namePrefix}${environmentName}${suffix}'), 24)
var jobStorageName = take(toLower('${take(namePrefix, 8)}job${environmentName}${suffix}'), 24)
var lawName = '${namePrefix}-${environmentName}-law'
var aiName = '${namePrefix}-${environmentName}-ai'

var kvSecretsUserRoleId = '4633458b-17de-40b2-b1c2-4d5e2dbd0dcb'
var kvSecretsOfficerRoleId = 'b86a8fe4-44ce-4948-aee5-eccb2c155cd7'

resource law 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: lawName
  location: location
  properties: {
    sku: { name: 'PerGB2018' }
    retentionInDays: logRetentionDays
  }
}

resource ai 'Microsoft.Insights/components@2020-02-02' = {
  name: aiName
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: law.id
  }
}

resource storage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  sku: { name: storageSku }
  kind: 'StorageV2'
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
  }
}

resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: storage
  name: 'default'
}

resource containers 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = [for c in packageContainers: {
  parent: blobService
  name: c
  properties: { publicAccess: 'None' }
}]

// Separate account for the WebJob duplicate-execution blob lease guard.
resource jobStorage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: jobStorageName
  location: location
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
  }
}

resource jobBlobService 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: jobStorage
  name: 'default'
}

resource jobGuardContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = {
  parent: jobBlobService
  name: 'job-guard'
}

resource kv 'Microsoft.KeyVault/vaults@2023-07-01' = {
  name: kvName
  location: location
  properties: {
    tenantId: subscription().tenantId
    sku: { family: 'A', name: 'standard' }
    enableRbacAuthorization: true
    enableSoftDelete: true
    softDeleteRetentionInDays: 90
    enablePurgeProtection: true
  }
}

resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: planName
  location: location
  sku: { name: appServicePlanSku }
  properties: {
    reserved: false // Windows
  }
}

var kvRef = '@Microsoft.KeyVault(VaultName=${kv.name};SecretName='

var appSettings = [
  { name: 'Gallery.Environment', value: galleryEnvironment }
  { name: 'Gallery.SiteRoot', value: siteRoot }
  { name: 'Gallery.SupportEmailSiteRoot', value: siteRoot }
  { name: 'Gallery.StorageType', value: 'AzureStorage' }
  { name: 'Gallery.AppInsightsInstrumentationKey', value: ai.properties.InstrumentationKey }
  { name: 'APPLICATIONINSIGHTS_CONNECTION_STRING', value: ai.properties.ConnectionString }
  { name: 'Gallery.EnableMachineKeyConfiguration', value: 'true' }
  { name: 'Gallery.MachineKeyDecryption', value: machineKeyDecryption }
  { name: 'Gallery.MachineKeyValidationAlgorithm', value: machineKeyValidationAlgorithm }
  { name: 'Gallery.MachineKeyDecryptionKey', value: '${kvRef}${kvSecretNames.machineKeyDecryptionKey})' }
  { name: 'Gallery.MachineKeyValidationKey', value: '${kvRef}${kvSecretNames.machineKeyValidationKey})' }
  { name: 'Gallery.AzureStorage.Auditing.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.UserCertificates.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Content.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Errors.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Packages.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.FlatContainer.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Statistics.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Statistics.ConnectionString.Alternate', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Uploads.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'Gallery.AzureStorage.Revalidation.ConnectionString', value: '${kvRef}${kvSecretNames.storage})' }
  { name: 'KeyVault.VaultName', value: kv.name }
  { name: 'KeyVault.UseManagedIdentity', value: 'true' }
  { name: 'WEBSITE_SWAP_WARMUP_PING_PATH', value: '/api/health-probe' }
  { name: 'WEBSITE_SWAP_WARMUP_PING_STATUSES', value: '200' }
  { name: 'JOB_GUARD_STORAGE', value: '${kvRef}${jobGuardSecretName})' }
  { name: 'JOB_ARGS', value: jobArgs }
]

var connectionStrings = [
  { name: 'Gallery.SqlServer', connectionString: '${kvRef}${kvSecretNames.sqlGallery})', type: 'SQLAzure' }
  { name: 'Gallery.SupportRequestSqlServer', connectionString: '${kvRef}${kvSecretNames.sqlSupport})', type: 'SQLAzure' }
  { name: 'Gallery.ValidationSqlServer', connectionString: '${kvRef}${kvSecretNames.sqlValidation})', type: 'SQLAzure' }
]

resource web 'Microsoft.Web/sites@2023-12-01' = {
  name: webAppName
  location: location
  kind: 'app'
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    keyVaultReferenceIdentity: 'SystemAssigned'
    siteConfig: {
      alwaysOn: true
      http20Enabled: true
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'
      netFrameworkVersion: 'v4.0'
      healthCheckPath: '/api/health-probe'
      appSettings: appSettings
      connectionStrings: connectionStrings
    }
  }
}

resource staging 'Microsoft.Web/sites/slots@2023-12-01' = {
  parent: web
  name: 'staging'
  location: location
  kind: 'app'
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    keyVaultReferenceIdentity: 'SystemAssigned'
    siteConfig: {
      alwaysOn: true
      http20Enabled: true
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'
      netFrameworkVersion: 'v4.0'
      healthCheckPath: '/api/health-probe'
      appSettings: appSettings
      connectionStrings: connectionStrings
    }
  }
}

resource webDiag 'Microsoft.Insights/diagnosticSettings@2021-05-01-preview' = {
  name: 'to-law'
  scope: web
  properties: {
    workspaceId: law.id
    logs: [
      { category: 'AppServiceHTTPLogs', enabled: true }
      { category: 'AppServiceConsoleLogs', enabled: true }
      { category: 'AppServiceAppLogs', enabled: true }
    ]
    metrics: [
      { category: 'AllMetrics', enabled: true }
    ]
  }
}

resource kvUserWeb 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  scope: kv
  name: guid(kv.id, web.id, kvSecretsUserRoleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', kvSecretsUserRoleId)
    principalId: web.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

resource kvUserStaging 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  scope: kv
  name: guid(kv.id, staging.id, kvSecretsUserRoleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', kvSecretsUserRoleId)
    principalId: staging.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

resource kvAdmins 'Microsoft.Authorization/roleAssignments@2022-04-01' = [for oid in keyVaultAdminObjectIds: {
  scope: kv
  name: guid(kv.id, oid, kvSecretsOfficerRoleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', kvSecretsOfficerRoleId)
    principalId: oid
  }
}]

output webAppName string = web.name
output stagingSlotName string = staging.name
output webAppHostName string = web.properties.defaultHostName
output keyVaultName string = kv.name
output storageAccountName string = storage.name
output jobGuardStorageAccountName string = jobStorage.name
output appInsightsName string = ai.name
output sqlGalleryTarget string = '${sqlServerFqdn}/${galleryDbName}'
output sqlSupportTarget string = '${sqlServerFqdn}/${supportRequestDbName}'
output sqlValidationTarget string = '${sqlServerFqdn}/${validationDbName}'
