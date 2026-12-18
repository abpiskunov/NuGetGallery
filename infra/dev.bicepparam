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
// adminPassword is read from the VM_ADMIN_PASSWORD environment variable at deploy time.
param adminPassword = readEnvironmentVariable('VM_ADMIN_PASSWORD', '')

