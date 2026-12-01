# NuGetGallery .NET 10 upgrade: assessment sizing

Task `tsk_01M8RJQCMHT3B064XGD9GKDBEE`, work item `tsk_01M8RJQCMFVJQ6THKRJJAR4RJN`, repository `abpiskunov/NuGetGallery`, HEAD `8415738427c9768a275e8e32c9c583fd08c668fe`.

## Decision

- Target: .NET 10 (LTS), `net10.0`. Approved through `ask_user` key `target-framework` on 2026-12-01.
- Scope: all 143 .NET projects (80 under `src`, 62 under `tests`, 1 under `tools`), with no exclusions. `src/Stats.Warehouse/Stats.Warehouse.sqlproj` is an SSDT project with no TFM, so it is out of scope.

## Inventory

These counts are structural. They come from `get_project_graph` declarations, not an evaluated MSBuild build.

| TargetFramework(s) | Projects |
|---|---|
| net472 | 108 |
| net472;netstandard2.0 | 16 |
| net472;netstandard2.1 | 11 |
| net10.0 | 5 |
| net8.0 | 2 |
| net6.0 | 1 |

- Non-SDK projects: `src/NuGetGallery/NuGetGallery.csproj` (ASP.NET MVC/System.Web/OWIN) and `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj`.
- Shared build inputs:
  - `global.json` pins SDK 8.0.318 with `rollForward: latestMajor`.
  - Root `Directory.Packages.props` uses central package management.
  - Root `Directory.Build.targets` adds the MicroBuild, NetAnalyzers and SourceLink package references.
  - There is no `Directory.Build.props`.
- Solutions: `NuGetGallery.sln`, `NuGet.Jobs.sln`, `NuGet.Server.Common.sln`, `NuGetGallery.FunctionalTests.sln`, `NuGet.Jobs.FunctionalTests.sln` and `NuGetGallery.Aspire.slnx`. `build.ps1` and `test.ps1` drive the builds and tests.
- CI: `.pipelines/NuGetGallery-CI.yml`, `NuGetGallery-CI-dnceng.yml` and `Release-trigger.yml`.

## Coverage reuse

None. The earlier `../../assessment.md` came from another work item's scan tasks (`tsk_01M79K7FNN*`) at commit `29a88885`. Those assessments are not visible to this work item: `assessment_list` returns `not_found`. Also, 41 project or build files have changed since that commit. Use that document as context only.

## Assessment node: one assessment Stage with 6 scan Tasks and 1 synthesis Task

There is one scan per `get_project_graph` cluster. The lists are disjoint and together cover all 143 projects. Earlier scans of 47 or 48 projects timed out, so each scan takes one cluster of at most 25 projects. Paths are relative to the repository root.

### Scan c01 (25)
src/NuGet.Protocol.Catalog/NuGet.Protocol.Catalog.csproj; src/NuGet.Services.Build/NuGet.Services.Build.csproj; src/NuGet.Services.CatalogValidation/NuGet.Services.CatalogValidation.csproj; src/NuGet.Services.Configuration/NuGet.Services.Configuration.csproj; src/NuGet.Services.Contracts/NuGet.Services.Contracts.csproj; src/NuGet.Services.Cursor/NuGet.Services.Cursor.csproj; src/NuGet.Services.Entities/NuGet.Services.Entities.csproj; src/NuGet.Services.FeatureFlags/NuGet.Services.FeatureFlags.csproj; src/NuGet.Services.Incidents/NuGet.Services.Incidents.csproj; src/NuGet.Services.KeyVault/NuGet.Services.KeyVault.csproj; src/NuGet.Services.Licenses/NuGet.Services.Licenses.csproj; src/NuGet.Services.Logging/NuGet.Services.Logging.csproj; src/NuGet.Services.Messaging.Email/NuGet.Services.Messaging.Email.csproj; src/NuGet.Services.Messaging/NuGet.Services.Messaging.csproj; src/NuGet.Services.Owin/NuGet.Services.Owin.csproj; src/NuGet.Services.ServiceBus/NuGet.Services.ServiceBus.csproj; src/NuGet.Services.Sql/NuGet.Services.Sql.csproj; src/NuGet.Services.Status.Table/NuGet.Services.Status.Table.csproj; src/NuGet.Services.Status/NuGet.Services.Status.csproj; src/NuGet.Services.Storage/NuGet.Services.Storage.csproj; src/NuGet.Services.Testing.Entities/NuGet.Services.Testing.Entities.csproj; src/NuGet.Services.Validation.Issues/NuGet.Services.Validation.Issues.csproj; src/NuGet.Services.Validation/NuGet.Services.Validation.csproj; src/NuGetCDNRedirect/NuGetCDNRedirect.csproj; src/NuGetGallery.AppHost.Config/NuGetGallery.AppHost.Config.csproj

### Scan c02 (25)
src/ArchivePackages/ArchivePackages.csproj; src/Catalog/NuGet.Services.Metadata.Catalog.csproj; src/CopyAzureContainer/CopyAzureContainer.csproj; src/DatabaseMigrationTools/DatabaseMigrationTools.csproj; src/Gallery.CredentialExpiration/Gallery.CredentialExpiration.csproj; src/Gallery.Maintenance/Gallery.Maintenance.csproj; src/GalleryTools/GalleryTools.csproj; src/GitHubVulnerabilities2Db/GitHubVulnerabilities2Db.csproj; src/GitHubVulnerabilities2v3/GitHubVulnerabilities2V3.csproj; src/NuGet.Jobs.Common/NuGet.Jobs.Common.csproj; src/NuGet.Jobs.GitHubIndexer/NuGet.Jobs.GitHubIndexer.csproj; src/NuGet.Services.DatabaseMigration/NuGet.Services.DatabaseMigration.csproj; src/NuGet.Services.GitHub/NuGet.Services.GitHub.csproj; src/NuGet.Services.Metadata.Catalog.Monitoring/NuGet.Services.Metadata.Catalog.Monitoring.csproj; src/NuGet.SupportRequests.Notifications/NuGet.SupportRequests.Notifications.csproj; src/NuGetGallery.AppHost.Tools/NuGetGallery.AppHost.Tools.csproj; src/NuGetGallery.Core/NuGetGallery.Core.csproj; src/NuGetGallery.Services/NuGetGallery.Services.csproj; src/NuGetGallery/NuGetGallery.csproj; src/PackageLagMonitor/Monitoring.PackageLag.csproj; src/SnapshotAzureBlob/SnapshotAzureBlob.csproj; src/SplitLargeFiles/SplitLargeFiles.csproj; src/Stats.AzureCdnLogs.Common/Stats.AzureCdnLogs.Common.csproj; src/Stats.CDNLogsSanitizer/Stats.CDNLogsSanitizer.csproj; src/Stats.CollectAzureChinaCDNLogs/Stats.CollectAzureChinaCDNLogs.csproj

### Scan c03 (25)
src/AccountDeleter/AccountDeleter.csproj; src/Microsoft.PackageManagement.Search.Web/Microsoft.PackageManagement.Search.Web.csproj; src/Ng/Ng.csproj; src/NuGet.Jobs.Auxiliary2AzureSearch/NuGet.Jobs.Auxiliary2AzureSearch.csproj; src/NuGet.Jobs.Catalog2AzureSearch/NuGet.Jobs.Catalog2AzureSearch.csproj; src/NuGet.Jobs.Catalog2Registration/NuGet.Jobs.Catalog2Registration.csproj; src/NuGet.Jobs.Db2AzureSearch/NuGet.Jobs.Db2AzureSearch.csproj; src/NuGet.Services.AzureSearch/NuGet.Services.AzureSearch.csproj; src/NuGet.Services.Revalidate/NuGet.Services.Revalidate.csproj; src/NuGet.Services.SearchService.Core/NuGet.Services.SearchService.Core.csproj; src/NuGet.Services.V3/NuGet.Services.V3.csproj; src/NuGetGallery.AppHost/NuGetGallery.AppHost.csproj; src/PackageHash/PackageHash.csproj; src/Stats.AggregateCdnDownloadsInGallery/Stats.AggregateCdnDownloadsInGallery.csproj; src/Stats.CreateAzureCdnWarehouseReports/Stats.CreateAzureCdnWarehouseReports.csproj; src/Stats.PostProcessReports/Stats.PostProcessReports.csproj; src/StatusAggregator/StatusAggregator.csproj; src/UpdateBlobProperties/UpdateBlobProperties.csproj; src/Validation.Common.Job/Validation.Common.Job.csproj; src/Validation.ContentScan.Core/Validation.ContentScan.Core.csproj; src/Validation.PackageSigning.Core/Validation.PackageSigning.Core.csproj; src/Validation.PackageSigning.RevalidateCertificate/Validation.PackageSigning.RevalidateCertificate.csproj; src/Validation.PackageSigning.ValidateCertificate/Validation.PackageSigning.ValidateCertificate.csproj; src/Validation.ScanAndSign.Core/Validation.ScanAndSign.Core.csproj; src/Validation.Symbols.Core/Validation.Symbols.Core.csproj

### Scan c04 (25)
src/NuGet.Services.Validation.Orchestrator/NuGet.Services.Validation.Orchestrator.csproj; src/Validation.PackageSigning.ProcessSignature/Validation.PackageSigning.ProcessSignature.csproj; src/Validation.Symbols/Validation.Symbols.Job.csproj; src/VerifyGitHubVulnerabilities/VerifyGitHubVulnerabilities.csproj; src/VerifyMicrosoftPackage/VerifyMicrosoftPackage.csproj; tests/BasicSearchTests.FunctionalTests.Core/BasicSearchTests.FunctionalTests.Core.csproj; tests/CatalogMetadataTests/CatalogMetadataTests.csproj; tests/GitHubVulnerabilities2v3.Facts/GitHubVulnerabilities2v3.Facts.csproj; tests/NgTests/NgTests.csproj; tests/NuGet.Jobs.GitHubIndexer.Tests/NuGet.Jobs.GitHubIndexer.Tests.csproj; tests/NuGet.Protocol.Catalog.Tests/NuGet.Protocol.Catalog.Tests.csproj; tests/NuGet.Services.AzureSearch.FunctionalTests/NuGet.Services.AzureSearch.FunctionalTests.csproj; tests/NuGet.Services.Build.Tests/NuGet.Services.Build.Tests.csproj; tests/NuGet.Services.Configuration.Tests/NuGet.Services.Configuration.Tests.csproj; tests/NuGet.Services.Contracts.Tests/NuGet.Services.Contracts.Tests.csproj; tests/NuGet.Services.Cursor.Tests/NuGet.Services.Cursor.Tests.csproj; tests/NuGet.Services.DatabaseMigration.Facts/NuGet.Services.DatabaseMigration.Facts.csproj; tests/NuGet.Services.Entities.Tests/NuGet.Services.Entities.Tests.csproj; tests/NuGet.Services.FeatureFlags.Tests/NuGet.Services.FeatureFlags.Tests.csproj; tests/NuGet.Services.KeyVault.Tests/NuGet.Services.KeyVault.Tests.csproj; tests/NuGet.Services.Licenses.Tests/NuGet.Services.Licenses.Tests.csproj; tests/NuGet.Services.Logging.Tests/NuGet.Services.Logging.Tests.csproj; tests/NuGet.Services.Messaging.Email.Tests/NuGet.Services.Messaging.Email.Tests.csproj; tests/NuGet.Services.Messaging.Tests/NuGet.Services.Messaging.Tests.csproj; tests/NuGet.Services.Owin.Tests/NuGet.Services.Owin.Tests.csproj

### Scan c05 (25)
tests/AccountDeleter.Facts/AccountDeleter.Facts.csproj; tests/CatalogTests/CatalogTests.csproj; tests/GitHubVulnerabilities2Db.Facts/GitHubVulnerabilities2Db.Facts.csproj; tests/NuGet.Jobs.Catalog2Registration.Tests/NuGet.Jobs.Catalog2Registration.Tests.csproj; tests/NuGet.Services.AzureSearch.Tests/NuGet.Services.AzureSearch.Tests.csproj; tests/NuGet.Services.SearchService.Core.Tests/NuGet.Services.SearchService.Core.Tests.csproj; tests/NuGet.Services.ServiceBus.Tests/NuGet.Services.ServiceBus.Tests.csproj; tests/NuGet.Services.Sql.Tests/NuGet.Services.Sql.Tests.csproj; tests/NuGet.Services.Status.Tests/NuGet.Services.Status.Tests.csproj; tests/NuGet.Services.Storage.Tests/NuGet.Services.Storage.Tests.csproj; tests/NuGet.Services.V3.Tests/NuGet.Services.V3.Tests.csproj; tests/NuGet.Services.Validation.Issues.Tests/NuGet.Services.Validation.Issues.Tests.csproj; tests/NuGet.Services.Validation.Tests/NuGet.Services.Validation.Tests.csproj; tests/NuGetGallery.Core.Facts/NuGetGallery.Core.Facts.csproj; tests/NuGetGallery.Facts/NuGetGallery.Facts.csproj; tests/NuGetGallery.FunctionalTests.Core/NuGetGallery.FunctionalTests.Core.csproj; tests/NuGetGallery.FunctionalTests/NuGetGallery.FunctionalTests.csproj; tests/Stats.PostProcessReports.Tests/Stats.PostProcessReports.Tests.csproj; tests/StatusAggregator.Tests/StatusAggregator.Tests.csproj; tests/Tests.CredentialExpiration/Tests.CredentialExpiration.csproj; tests/Tests.Gallery.Maintenance/Tests.Gallery.Maintenance.csproj; tests/Tests.Stats.AggregateCdnDownloadsInGallery/Tests.Stats.AggregateCdnDownloadsInGallery.csproj; tests/Tests.Stats.AzureCdnLogs.Common/Tests.Stats.AzureCdnLogs.Common.csproj; tests/Tests.Stats.CDNLogsSanitizer/Tests.Stats.CDNLogsSanitizer.csproj; tests/Tests.Stats.CollectAzureChinaCDNLogs/Tests.Stats.CollectAzureChinaCDNLogs.csproj

### Scan c06 (18)
tests/Monitoring.PackageLag.Tests/Monitoring.PackageLag.Tests.csproj; tests/NuGet.Jobs.Common.Tests/NuGet.Jobs.Common.Tests.csproj; tests/NuGet.Services.Revalidate.Tests/NuGet.Services.Revalidate.Tests.csproj; tests/NuGet.Services.Validation.Orchestrator.Tests/NuGet.Services.Validation.Orchestrator.Tests.csproj; tests/SplitLargeFiles.Tests/SplitLargeFiles.Tests.csproj; tests/TestUtil/TestUtil.csproj; tests/Validation.Common.Job.Tests/Validation.Common.Job.Tests.csproj; tests/Validation.ContentScan.tests/Validation.ContentScan.Tests.csproj; tests/Validation.PackageSigning.Core.Tests/Validation.PackageSigning.Core.Tests.csproj; tests/Validation.PackageSigning.Helpers/Tests.ContextHelpers.csproj; tests/Validation.PackageSigning.ProcessSignature.Tests/Validation.PackageSigning.ProcessSignature.Tests.csproj; tests/Validation.PackageSigning.RevalidateCertificate.Tests/Validation.PackageSigning.RevalidateCertificate.Tests.csproj; tests/Validation.PackageSigning.ScanAndSign.Tests/Validation.PackageSigning.ScanAndSign.Tests.csproj; tests/Validation.PackageSigning.ValidateCertificate.Tests/Validation.PackageSigning.ValidateCertificate.Tests.csproj; tests/Validation.Symbols.Core.Tests/Validation.Symbols.Core.Tests.csproj; tests/Validation.Symbols.Tests/Validation.Symbols.Tests.csproj; tests/VerifyMicrosoftPackage.Facts/VerifyMicrosoftPackage.Facts.csproj; tools/AzureSqlConnectionTest/AzureSqlConnectionTest.csproj

## Known risks to carry forward

These come from the earlier assessment and from reading the project files. The new scans must confirm them.

- Hosting strategy: `NuGetGallery` (classic ASP.NET MVC, non-SDK) and `NuGetCDNRedirect` need a decision on whether and how to port them. `GalleryTools`, `DatabaseMigrationTools`, `NuGetGallery.Facts` and `GitHubVulnerabilities2Db.Facts` depend on `NuGetGallery`.
- Data access: the code uses `System.Data.SqlClient` and Entity Framework 6.
- Libraries that multi-target `net472` with `netstandard2.0`/`netstandard2.1` need a policy for which frameworks to keep.
- `global.json` and the pipeline SDK settings must move to .NET 10. Installed SDKs are 8.0.428, 10.0.203/300/302/404 and 11.0 rc.1, and 10.0.404 is the newest stable one.
- Some `.csproj` files now contain WebJob packaging lines added by the azure-migrate tasks.
