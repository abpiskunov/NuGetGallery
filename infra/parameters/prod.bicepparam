using '../main.bicep'

param environmentName = 'prod'
param galleryEnvironment = 'Production'
param siteRoot = 'https://nugetgallery.example.org/'
param appServicePlanSku = 'P2v3'
param appServiceCapacity = 2
param storageSku = 'Standard_GRS'
