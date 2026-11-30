using 'main.bicep'

param environmentName = 'dev'
param siteRoot = 'https://nugetgallery-dev.example.com/'
param appServicePlanSku = 'P1v3'
param sqlServerFqdn = 'REPLACE-existing-sql.database.windows.net'
param galleryDbName = 'NuGetGallery'
param supportRequestDbName = 'NuGetGallerySupportRequest'
param validationDbName = 'NuGetGalleryValidation'
param storageSku = 'Standard_LRS'
param jobArgs = ''
param keyVaultAdminObjectIds = []
