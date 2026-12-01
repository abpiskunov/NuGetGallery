using 'main.bicep'

param environmentName = 'dev'
param vmCount = 1
param vmSize = 'Standard_D2s_v5'
param webSourceCidr = 'Internet'
param assignPublicIp = true
param rdpSourceCidr = ''
param keyVaultName = 'ng-dev-kv'
param sqlServerFqdn = 'ng-dev-sql.database.windows.net'
param storageAccountName = 'ngdevstorage'
param searchServiceName = 'ng-dev-search'
// adminPassword is supplied at deploy time: --parameters adminPassword=$env:VM_ADMIN_PASSWORD
param adminPassword = readEnvironmentVariable('VM_ADMIN_PASSWORD', '')

