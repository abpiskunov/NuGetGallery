using '../main.bicep'

param environmentName = 'dev'
param galleryEnvironment = 'Development'
param siteRoot = 'https://nugetgallery-dev.example.org/'
param appServicePlanSku = 'S1'
param storageSku = 'Standard_LRS'
param enableKeyVaultPurgeProtection = false
