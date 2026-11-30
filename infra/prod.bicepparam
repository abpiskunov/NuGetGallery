using 'main.bicep'

param environmentName = 'prod'
param siteRoot = 'https://nugetgallery.example.com/'
param appServicePlanSku = 'P2v3'
param sqlServerFqdn = 'REPLACE-existing-sql.database.windows.net'
param galleryDbName = 'NuGetGallery'
param supportRequestDbName = 'NuGetGallerySupportRequest'
param validationDbName = 'NuGetGalleryValidation'
param storageSku = 'Standard_GRS'
param jobArgs = ''
param keyVaultAdminObjectIds = []
