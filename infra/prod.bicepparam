using 'main.bicep'

param environmentName = 'prod'
param vmCount = 2
param vmSize = 'Standard_D4s_v5'
param webSourceCidr = 'Internet'
param assignPublicIp = true
param rdpSourceCidr = ''
param keyVaultName = 'ng-prod-kv'
param sqlServerFqdn = 'ng-prod-sql.database.windows.net'
param storageAccountName = 'ngprodstorage'
param searchServiceName = 'ng-prod-search'
param adminPassword = readEnvironmentVariable('VM_ADMIN_PASSWORD', '')

